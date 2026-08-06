import React, { useMemo, useState } from "react";

const DEFAULT_ITEMS = ["keywords", "strings", "comments"];

export function PalettePreview({ title = "Abstractica", items = DEFAULT_ITEMS }) {
  const [selected, setSelected] = useState(null);
  const total = useMemo(() => items.length, [items]);

  return (
    <section className="palette" aria-label={title}>
      <h1>{title}</h1>
      <p>{total} token groups</p>
      <ul>
        {items.map((item, index) => (
          <li key={item} data-active={selected === item}>
            <button type="button" onClick={() => setSelected(item)}>
              {index + 1}. {item}
            </button>
          </li>
        ))}
      </ul>
    </section>
  );
}
