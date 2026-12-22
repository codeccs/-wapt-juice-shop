#!/usr/bin/env bun
// Busca primitivas en index.json por término (clase, nombre o tag).
// Uso: node search.ts <término>   (Node >= 22.18) o bun search.ts <término>
import { readFileSync } from "node:fs";
import { dirname, join } from "node:path";
import { fileURLToPath } from "node:url";

type Primitive = {
  slug: string;
  name: string;
  class: string;
  tags?: string[];
  path: string;
  summary?: string;
};

const term = (process.argv[2] ?? "").toLowerCase();
const indexPath = join(dirname(fileURLToPath(import.meta.url)), "index.json");

let data: { primitives: Primitive[] };
try {
  data = JSON.parse(readFileSync(indexPath, "utf8"));
} catch (e) {
  console.error(`No pude leer ${indexPath}: ${(e as Error).message}`);
  process.exit(1);
}

const all = data.primitives ?? [];
if (!term) {
  console.log(`${all.length} primitiva(s). Pasa un término para filtrar.`);
  for (const p of all) console.log(`  [${p.class}] ${p.name} — ${p.path}`);
  process.exit(0);
}

const hits = all.filter((p) =>
  [p.name, p.class, p.summary ?? "", ...(p.tags ?? [])]
    .join(" ")
    .toLowerCase()
    .includes(term)
);

if (hits.length === 0) {
  console.log(`Sin resultados para "${term}".`);
} else {
  for (const p of hits) {
    console.log(`[${p.class}] ${p.name}\n  ${p.summary ?? ""}\n  ${p.path}\n`);
  }
}
