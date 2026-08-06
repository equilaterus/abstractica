type HexColor = `#${string}`;

interface Palette {
  readonly name: string;
  colors: Record<string, HexColor>;
}

enum TokenKind {
  Keyword = "keyword",
  String = "string",
}

const FALLBACK_COLOR: HexColor = "#AAAEB3";

export class ThemeRegistry<T extends Palette> {
  #themes = new Map<string, T>();

  register(theme: T): void {
    this.#themes.set(theme.name, theme);
  }

  resolve(name: string, token: TokenKind): HexColor {
    return this.#themes.get(name)?.colors[token] ?? FALLBACK_COLOR;
  }
}

const registry = new ThemeRegistry<Palette>();
console.log(registry.resolve("Abstractica", TokenKind.Keyword));
