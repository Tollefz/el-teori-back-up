#!/usr/bin/env node
/** Merge Sprint G batches → scripts/quiz_explanations_v3_data.mjs */

import fs from "fs";
import path from "path";
import { fileURLToPath } from "url";
import { BATCH as B1 } from "./_v3_batch_01.mjs";
import { BATCH as B2 } from "./_v3_batch_02.mjs";
import { BATCH as B3 } from "./_v3_batch_03.mjs";
import { BATCH as B4 } from "./_v3_batch_04.mjs";

const __dirname = path.dirname(fileURLToPath(import.meta.url));
const OUT = path.join(__dirname, "quiz_explanations_v3_data.mjs");

const DEEP = { ...B1, ...B2, ...B3, ...B4 };
const ids = Object.keys(DEEP).map(Number).sort((a, b) => a - b);

if (ids.length !== 100 || ids[0] !== 1 || ids[99] !== 100) {
  console.error("Expected keys 1–100, got:", ids.join(", "));
  process.exit(1);
}

const EXAM_PREFIX = "⚠️ **Typisk eksamensfelle:**";
for (const id of ids) {
  const entry = DEEP[id];
  for (const field of ["whyCorrect", "concept", "practical", "examTrap", "rule"]) {
    if (!entry[field]?.trim()) {
      console.error(`Missing ${field} on question ${id}`);
      process.exit(1);
    }
  }
  if (!entry.examTrap.startsWith(EXAM_PREFIX)) {
    console.error(`Question ${id}: examTrap missing prefix`);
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

const body = ids.map((id) => serializeEntry(id, DEEP[id])).join(",\n");

const file = `/** Sprint G — pedagogisk oppgradert mikroleksjon-data for Phase 1 (spørsmål 1–100) */

export const DEEP = {
${body},
};
`;

fs.writeFileSync(OUT, file, "utf8");
console.log(`Wrote ${OUT} (${ids.length} entries)`);
