import { readFile } from "node:fs/promises";

const DEFAULT_COLOR = "#AAAEB3";
let requestCount = 0;

export class ThemeLoader {
  constructor(options = {}) {
    this.path = options.path ?? "./theme.json";
  }

  async load() {
    requestCount += 1;
    const source = await readFile(this.path, "utf8");
    return JSON.parse(source);
  }
}

export const normalizeColor = (value) =>
  /^#[0-9a-f]{6}$/i.test(value) ? value.toUpperCase() : DEFAULT_COLOR;

console.log(normalizeColor("#dc7c57"), requestCount);
