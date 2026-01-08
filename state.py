import json
from pathlib import Path

STATE_FILE = Path("state.json")

def get_last_timestamp(table):
    if not STATE_FILE.exists():
        return "1970-01-01"

    with open(STATE_FILE) as f:
        state = json.load(f)

    return state.get(table, "1970-01-01")


def save_last_timestamp(table, value):
    state = {}
    if STATE_FILE.exists():
        with open(STATE_FILE) as f:
            state = json.load(f)

    state[table] = value

    with open(STATE_FILE, "w") as f:
        json.dump(state, f, indent=2)
