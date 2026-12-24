import yaml
import random
import json

from pathlib import Path
from datetime import datetime, timezone

BASE_DIR = Path(__file__).resolve().parent


def load_faults():
    with open(BASE_DIR / "faults.yaml", encoding="utf-8") as file:
        return yaml.safe_load(file)["faults"]


def select_fault(faults):
    return random.choice(faults)


def record_results(fault):
    results = BASE_DIR / "results"
    results.mkdir(exist_ok=True)

    data = {
        "timestamp": datetime.now(timezone.utc).isoformat(),
        "fault": fault,
        "status": "selected"
    }

    with open(results / "experiment.json", "w") as file:
        json.dump(data, file, indent=4)


def main():
    faults = load_faults()
    fault = select_fault(faults)
    record_results(fault)

    print("Fault selected successfully.")


if __name__ == "__main__":
    main()
