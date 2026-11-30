import argparse
import sqlite3
from datetime import date
from pathlib import Path

ROOT = Path(__file__).resolve().parent


def scorecard(as_of):
    db = sqlite3.connect(":memory:")
    try:
        db.executescript((ROOT / "demo.sql").read_text())
        return db.execute((ROOT / "scorecard.sql").read_text(),
                          {"as_of": as_of.isoformat()}).fetchall()
    finally:
        db.close()


if __name__ == "__main__":
    parser = argparse.ArgumentParser()
    parser.add_argument("as_of", type=date.fromisoformat)
    args = parser.parse_args()
    print("Carrier | On time | Late | Overdue | Pending")
    for row in scorecard(args.as_of):
        print(" | ".join(map(str, row)))
