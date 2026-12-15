"""Lesson 18.03 - __getattr__ / __setattr__ (Python twin of 03_method_missing.rb).

Python cannot add methods to built-in types like str (no open classes or refinements).
"""


class Config:
    def __init__(self, **data: object) -> None:
        object.__setattr__(self, "_data", dict(data))

    def __getattr__(self, name: str) -> object:  # called only when normal lookup fails
        try:
            return self._data[name]
        except KeyError:
            raise AttributeError(name) from None

    def __setattr__(self, name: str, value: object) -> None:
        self._data[name] = value


def shout(text: str) -> str:  # a plain function is the Python answer to refinements
    return f"{text.upper()}!"


def main() -> None:
    cfg = Config(db_host="localhost", port=5432)
    print(f"cfg.db_host={cfg.db_host} cfg.port={cfg.port}")
    cfg.debug = True
    print(f"cfg.debug={cfg.debug} hasattr(cfg, 'port')={hasattr(cfg, 'port')}")
    try:
        cfg.nope
    except AttributeError as e:
        print(f"AttributeError: {e}")
    print(shout("refinement"))


if __name__ == "__main__":
    main()
