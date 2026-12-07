"""Deterministic gate for the staging baseline."""

from greeting import greeting


def test_greeting_is_unchanged() -> None:
    assert greeting() == "hello", greeting()


if __name__ == "__main__":
    test_greeting_is_unchanged()
    print("tests passed")
