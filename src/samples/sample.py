from dataclasses import dataclass
from pathlib import Path

MAX_RETRIES = 3


@dataclass(frozen=True)
class Theme:
    name: str
    colors: dict[str, str]

    def resolve(self, token: str, fallback: str = "#AAAEB3") -> str:
        """Return a configured token color."""
        return self.colors.get(token, fallback)


def load_theme(path: Path | None = None) -> Theme:
    palette = {"keyword": "#DC7C57", "string": "#CF8E6D"}
    if path is not None and path.exists():
        print(f"Loading {path.name!r}")
    return Theme(name="Abstractica", colors=palette)


theme = load_theme()
assert theme.resolve("keyword") == "#DC7C57"
print(theme.name, len(theme.colors), MAX_RETRIES)
