"""MediCore demo API. Persistent data lives exclusively in Azure SQL Database."""

import os
import struct
from datetime import date, datetime, time, timedelta
from enum import Enum
from functools import lru_cache
from typing import Annotated
from zoneinfo import ZoneInfo

from azure.identity import DefaultAzureCredential
from fastapi import Depends, FastAPI, HTTPException, Query, status
from pydantic import field_validator
from sqlalchemy import UniqueConstraint, event, text
from sqlalchemy.engine import URL
from sqlalchemy.exc import IntegrityError
from sqlmodel import Field, Session, SQLModel, create_engine, select


# 1. Azure SQL: Entra ID authentication (Azure Managed Identity or local Azure CLI).
CLINIC_TIMEZONE = ZoneInfo("Europe/Madrid")
SQL_ACCESS_TOKEN_ATTRIBUTE = 1256
SQL_SCOPE = "https://database.windows.net/.default"
OPEN_SLOTS = [time(hour, minute) for hour in range(9, 19) for minute in (0, 30)]


@lru_cache
def get_engine():
    server = os.getenv("AZURE_SQL_SERVER", "").strip()
    database = os.getenv("AZURE_SQL_DATABASE", "").strip()
    if not server.endswith(".database.windows.net") or not database:
        raise RuntimeError("Define AZURE_SQL_SERVER y AZURE_SQL_DATABASE (Azure SQL Database).")

    url = URL.create(
        "mssql+pyodbc",
        host=server,
        port=1433,
        database=database,
        query={
            "driver": "ODBC Driver 18 for SQL Server",
            "Encrypt": "yes",
            "TrustServerCertificate": "no",
        },
    )
    engine = create_engine(url, pool_pre_ping=True, pool_recycle=1800)
    credentials = DefaultAzureCredential(exclude_interactive_browser_credential=True)

    @event.listens_for(engine, "do_connect")
    def add_azure_sql_token(dialect, conn_record, args, kwargs):
        # ODBC access tokens cannot be combined with Trusted_Connection/UID/PWD.
        args[0] = args[0].replace(";Trusted_Connection=Yes", "")
        token_bytes = credentials.get_token(SQL_SCOPE).token.encode("utf-16-le")
        kwargs["attrs_before"] = {
            SQL_ACCESS_TOKEN_ATTRIBUTE: struct.pack(
                f"<I{len(token_bytes)}s", len(token_bytes), token_bytes
            )
        }

    return engine


# 2. Azure SQL tables.
class Center(SQLModel, table=True):
    __tablename__ = "centers"
    id: int | None = Field(default=None, primary_key=True)
    name: str = Field(max_length=100, index=True)


class Specialty(SQLModel, table=True):
    __tablename__ = "specialties"
    id: int | None = Field(default=None, primary_key=True)
    name: str = Field(max_length=100, index=True)


class Modality(str, Enum):
    PRESENTIAL = "PRESENTIAL"
    PHONE = "PHONE"
    VIDEO = "VIDEO"


class Appointment(SQLModel, table=True):
    __tablename__ = "appointments"
    __table_args__ = (
        UniqueConstraint(
            "center_id", "specialty_id", "modality", "appointment_date",
            "appointment_time", name="uq_appointments_timeslot"
        ),
    )
    id: int | None = Field(default=None, primary_key=True)
    patient_name: str = Field(max_length=100)
    center_id: int = Field(foreign_key="centers.id", index=True)
    specialty_id: int = Field(foreign_key="specialties.id", index=True)
    modality: str = Field(max_length=12)
    appointment_date: date = Field(index=True)
    appointment_time: time
    status: str = Field(default="BOOKED", max_length=12)


# 3. Request/response models (no SQLite).
class AppointmentCreate(SQLModel):
    patient_name: str = Field(min_length=2, max_length=100)
    center_id: int
    specialty_id: int
    modality: Modality
    appointment_date: date
    appointment_time: time

    @field_validator("patient_name")
    @classmethod
    def validate_patient_name(cls, value: str) -> str:
        value = value.strip()
        if len(value) < 2:
            raise ValueError("El nombre debe contener al menos dos caracteres")
        return value


class AppointmentPublic(AppointmentCreate):
    id: int
    status: str


class AppointmentSummary(SQLModel):
    """List appointments without exposing patient names in a public demo."""
    id: int
    center_id: int
    specialty_id: int
    modality: str
    appointment_date: date
    appointment_time: time
    status: str


# 4. Database session per request.
def get_session():
    with Session(get_engine()) as session:
        yield session


SessionDep = Annotated[Session, Depends(get_session)]


# 5. Application and health endpoints.
app = FastAPI(title="MediCore Health API", version="2.0.0")


@app.get("/health")
def health_check():
    """Liveness: for Application Gateway; does not test the database."""
    return {"status": "ok"}


@app.get("/ready")
def readiness(session: SessionDep):
    """Readiness: confirms Azure SQL is reachable and credentials are valid."""
    session.exec(text("SELECT 1")).first()
    return {"status": "ready", "database": "azure-sql"}


# 6. Dropdown data are retrieved from Azure SQL (initialized by init_db.py).
@app.get("/api/centers")
def get_centers(session: SessionDep):
    centers = session.exec(select(Center).order_by(Center.name)).all()
    return {"centers": centers}


@app.get("/api/specialties")
def get_specialties(session: SessionDep):
    specialties = session.exec(select(Specialty).order_by(Specialty.name)).all()
    return {"specialties": specialties}


@app.get("/api/modalities")
def get_modalities():
    return {"modalities": [item.value for item in Modality]}


def validate_filters(session: Session, center_id: int, specialty_id: int):
    if session.get(Center, center_id) is None:
        raise HTTPException(status_code=404, detail="Centro inexistente")
    if session.get(Specialty, specialty_id) is None:
        raise HTTPException(status_code=404, detail="Especialidad inexistente")


def free_slots(session: Session, center_id: int, specialty_id: int,
               modality: Modality, day: date) -> list[time]:
    now = datetime.now(CLINIC_TIMEZONE)
    if day.weekday() == 6 or day < now.date():  # Sunday / past days
        return []

    booked = set(session.exec(
        select(Appointment.appointment_time).where(
            Appointment.center_id == center_id,
            Appointment.specialty_id == specialty_id,
            Appointment.modality == modality.value,
            Appointment.appointment_date == day,
            Appointment.status == "BOOKED",
        )
    ).all())

    return [slot for slot in OPEN_SLOTS
            if slot not in booked
            and datetime.combine(day, slot, tzinfo=CLINIC_TIMEZONE) > now]


# 7. Seven-day calendar and selectable hours.
@app.get("/api/availability/days")
def availability_days(
    session: SessionDep,
    center_id: int,
    specialty_id: int,
    modality: Modality,
    start_date: date | None = None,
    days: int = Query(default=7, ge=1, le=28),
):
    validate_filters(session, center_id, specialty_id)
    first_day = start_date or datetime.now(CLINIC_TIMEZONE).date()
    result = []
    for offset in range(days):
        day = first_day + timedelta(days=offset)
        slots = free_slots(session, center_id, specialty_id, modality, day)
        result.append({
            "date": day.isoformat(),
            "available": bool(slots),
            "available_count": len(slots),
        })
    return {"days": result}


@app.get("/api/availability/slots")
def availability_slots(
    session: SessionDep,
    center_id: int,
    specialty_id: int,
    modality: Modality,
    day: date = Query(alias="date"),
):
    validate_filters(session, center_id, specialty_id)
    slots = free_slots(session, center_id, specialty_id, modality, day)
    return {"date": day.isoformat(), "slots": [s.strftime("%H:%M") for s in slots]}


# 8. Book an appointment. SQL UNIQUE prevents concurrent double bookings.
@app.post("/api/appointments", response_model=AppointmentPublic,
          status_code=status.HTTP_201_CREATED)
def create_appointment(appointment: AppointmentCreate, session: SessionDep):
    validate_filters(session, appointment.center_id, appointment.specialty_id)
    if appointment.appointment_time not in free_slots(
        session, appointment.center_id, appointment.specialty_id,
        appointment.modality, appointment.appointment_date
    ):
        raise HTTPException(status_code=409, detail="Fecha u hora no disponible")

    record = Appointment(
        patient_name=appointment.patient_name.strip(),
        center_id=appointment.center_id,
        specialty_id=appointment.specialty_id,
        modality=appointment.modality.value,
        appointment_date=appointment.appointment_date,
        appointment_time=appointment.appointment_time,
        status="BOOKED",
    )
    try:
        session.add(record)
        session.commit()
        session.refresh(record)
    except IntegrityError:
        session.rollback()
        raise HTTPException(status_code=409, detail="Horario ya reservado") from None
    return record


# 9. Development-only listing: no patient identifiers are exposed.
@app.get("/api/appointments", response_model=list[AppointmentSummary])
def get_appointments(session: SessionDep):
    return session.exec(select(Appointment).order_by(Appointment.id.desc()).limit(50)).all()
