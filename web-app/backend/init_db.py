"""One-off schema initialization and reference-data seeding on Azure SQL."""

from sqlmodel import Session, SQLModel, select
from main import Center, Specialty, get_engine

CENTERS = ["Clínica Bilbao"]
SPECIALTIES = [
    "Medicina General", "Cardiología", "Dermatología", "Traumatología", "Pediatría"
]


def main():
    engine = get_engine()
    SQLModel.metadata.create_all(engine)
    with Session(engine) as session:
        for name in CENTERS:
            if session.exec(select(Center).where(Center.name == name)).first() is None:
                session.add(Center(name=name))
        for name in SPECIALTIES:
            if session.exec(select(Specialty).where(Specialty.name == name)).first() is None:
                session.add(Specialty(name=name))
        session.commit()
    print("Azure SQL: tablas y catálogos preparados")


if __name__ == "__main__":
    main()
