"""Lesson 16.02 - JSON (and TOML) in Python (twin of 02_json_and_yaml.rb).

Python's standard library has json and tomllib (read-only TOML) but no YAML;
YAML needs 'pip install pyyaml'. Ruby ships YAML (Psych) out of the box.
"""

import json
import tomllib

BOOK = {"title": "The Ruby Way", "year": 2006, "tags": ["ruby", "classic"], "in_print": False}


def roundtrip_json(data: dict) -> dict:
    return json.loads(json.dumps(data))


def main() -> None:
    text = json.dumps(BOOK)
    print(text)
    print(json.dumps(BOOK, indent=2))
    parsed = json.loads(text)
    print(f"parsed['tags'] => {parsed['tags']}")
    print(f"roundtrip equal? {roundtrip_json(BOOK) == BOOK}")
    try:
        json.loads("{bad json}")
    except json.JSONDecodeError as e:
        print(f"JSONDecodeError: {e}")
    config = tomllib.loads('title = "The Ruby Way"\nyear = 2006\ntags = ["ruby", "classic"]\n')
    print(f"TOML: {config}")


if __name__ == "__main__":
    main()
