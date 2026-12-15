"""Lesson 10.01 - Dict basics (Python twin of 01_hash_basics.rb)."""


def main() -> None:
    # --- 1. String keys are the norm ---
    person = {"name": "Abhi", "age": 25, "langs": ["ruby", "python"]}
    print(person)
    capitals = {"India": "New Delhi", "Japan": "Tokyo"}
    print(capitals["India"])
    # --- 3. [] RAISES KeyError; .get() is Ruby's [] / fetch with default ---
    print(f"person.get('email') => {person.get('email')}")
    print(f"person.get('email', 'n/a') => {person.get('email', 'n/a')}")
    try:
        person["email"]
    except KeyError as e:
        print(f"[] on a missing key: KeyError {e}")
    # --- 4. Add, update, delete ---
    person["city"] = "Pune"
    person["age"] += 1
    removed = person.pop("langs")
    print(f"{person} (removed {removed})")
    # --- 5. Questions and views ---
    print(f"'city' in person={'city' in person} 'Pune' in values={'Pune' in person.values()} len={len(person)}")
    print(f"keys={list(person)} values={list(person.values())}")
    # --- 6. Merge with | (3.9+); no dig, chain .get() ---
    defaults = {"theme": "dark", "font": 12}
    print(defaults | {"font": 14})
    config = {"db": {"primary": {"host": "localhost"}}}
    print(f"nested get => {config.get('db', {}).get('primary', {}).get('host')}")
    print(f"missing => {config.get('db', {}).get('replica', {}).get('host')}")
    # --- 7. Dicts keep insertion order (3.7+) ---
    print(list({"b": 2, "a": 1}))


if __name__ == "__main__":
    main()
