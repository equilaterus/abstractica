import { type ReactNode, useState } from "react";

interface TokenCardProps {
  name: string;
  color?: `#${string}`;
  children?: ReactNode;
}

export function TokenCard({
  name,
  color = "#569CD6",
  children,
}: TokenCardProps) {
  const [active, setActive] = useState<boolean>(false);

  return (
    <article className="token-card" data-active={active}>
      <button type="button" onClick={() => setActive((value) => !value)}>
        <span style={{ color }}>{name} hola</span>
      </button>
      {active && <div>{children ?? "No description"}</div>}
    </article>
  );
}
