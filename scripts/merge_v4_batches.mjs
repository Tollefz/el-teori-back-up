#!/usr/bin/env node
/** Merge V3 base + H2 upgrades → quiz_explanations_v4_data.mjs */

import fs from "fs";
import path from "path";
import { fileURLToPath } from "url";
import { DEEP as V3 } from "./quiz_explanations_v3_data.mjs";
import { BATCH as B1 } from "./_v4_batch_01.mjs";
import { BATCH as B2 } from "./_v4_batch_02.mjs";
import { BATCH as B3 } from "./_v4_batch_03.mjs";

const __dirname = path.dirname(fileURLToPath(import.meta.url));
const OUT = path.join(__dirname, "quiz_explanations_v4_data.mjs");

const UPGRADED = new Set([
  ...Object.keys(B1),
  ...Object.keys(B2),
  ...Object.keys(B3),
].map(Number));

if (UPGRADED.size !== 30) {
  console.error(`Expected 30 upgraded IDs, got ${UPGRADED.size}`);
  process.exit(1);
}

const DEEP = { ...V3 };
for (const id of UPGRADED) {
  const entry = B1[id] ?? B2[id] ?? B3[id];
  if (!entry) {
    console.error(`Missing batch entry for ${id}`);
    process.exit(1);
  }
  DEEP[id] = entry;
}

const EXAM_PREFIX = "⚠️ **Typisk eksamensfelle:**";
for (const id of UPGRADED) {
  const entry = DEEP[id];
  if (!entry.examTrap.startsWith(EXAM_PREFIX)) {
    console.error(`Q${id}: examTrap missing prefix`);
    process.exit(1);
  }
  if (!entry.rule.trim().toLowerCase().startsWith("hvis du")) {
    console.error(`Q${id}: rule must start with Hvis du`);
    process.exit(1);
  }
}

function serializeEntry(id, entry) {
  const wrongLines = Object.entries(entry.wrong)
    .map(([k, v]) => `      ${k}: ${JSON.stringify(v)},`)
    .join("\n");

  return `  ${id}: {
    whyCorrect: ${JSON.stringify(entry.whyCorrect)},
    concept: ${JSON.stringify(entry.concept)},
    practical: ${JSON.stringify(entry.practical)},
    examTrap: ${JSON.stringify(entry.examTrap)},
    wrong: {
${wrongLines}
    },
    rule: ${JSON.stringify(entry.rule)},
  }`;
}

const ids = Object.keys(DEEP)
  .map(Number)
  .sort((a, b) => a - b);
if (ids.length !== 100) {
  console.error(`Expected 100 entries, got ${ids.length}`);
  process.exit(1);
}

const body = ids.map((id) => serializeEntry(id, DEEP[id])).join(",\n");

const file = `/** Sprint H2 — V4 data: V3 base + 30 audit-driven upgrades (content_version 4.0.0) */

export const DEEP = {
${body},
};

/** Question IDs upgraded in Sprint H2 (weakest 30 per PEDAGOGICAL_AUDIT.md) */
export const V4_UPGRADED_IDS = ${JSON.stringify([...UPGRADED].sort((a, b) => a - b))};
`;

fs.writeFileSync(OUT, file, "utf8");
console.log(`Wrote ${OUT} (${UPGRADED.size} upgraded, ${ids.length} total)`);
