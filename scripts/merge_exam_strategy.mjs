#!/usr/bin/env node
/** Sprint H3 — Merge exam strategy batches into quiz_explanations_v4_data.mjs */

import fs from "fs";
import path from "path";
import { fileURLToPath } from "url";
import { DEEP, V4_UPGRADED_IDS } from "./quiz_explanations_v4_data.mjs";
import { EXAM_STRATEGY as B1 } from "./_exam_strategy_batch_01.mjs";
import { EXAM_STRATEGY as B2 } from "./_exam_strategy_batch_02.mjs";
import { EXAM_STRATEGY as B3 } from "./_exam_strategy_batch_03.mjs";
import { EXAM_STRATEGY as B4 } from "./_exam_strategy_batch_04.mjs";

const __dirname = path.dirname(fileURLToPath(import.meta.url));
const OUT = path.join(__dirname, "quiz_explanations_v4_data.mjs");

const STRATEGY = { ...B1, ...B2, ...B3, ...B4 };
const ids = Object.keys(STRATEGY).map(Number).sort((a, b) => a - b);

if (ids.length !== 100) {
  console.error(`Expected 100 exam strategies, got ${ids.length}`);
  process.exit(1);
}

const REQUIRED = ["lookFor", "keywords", "traps", "elimination"];
for (const id of ids) {
  const s = STRATEGY[id];
  for (const key of REQUIRED) {
    if (!s[key]?.trim()) {
      console.error(`Q${id}: missing or empty ${key}`);
      process.exit(1);
    }
  }
}

const MERGED = {};
for (const id of Object.keys(DEEP).map(Number).sort((a, b) => a - b)) {
  MERGED[id] = { ...DEEP[id], examStrategy: STRATEGY[id] };
}

function serializeEntry(id, entry) {
  const wrongLines = Object.entries(entry.wrong)
    .map(([k, v]) => `      ${k}: ${JSON.stringify(v)},`)
    .join("\n");

  const es = entry.examStrategy;
  const esBlock = `    examStrategy: {
      lookFor: ${JSON.stringify(es.lookFor)},
      keywords: ${JSON.stringify(es.keywords)},
      traps: ${JSON.stringify(es.traps)},
      elimination: ${JSON.stringify(es.elimination)},
    },`;

  return `  ${id}: {
    whyCorrect: ${JSON.stringify(entry.whyCorrect)},
    concept: ${JSON.stringify(entry.concept)},
    practical: ${JSON.stringify(entry.practical)},
    examTrap: ${JSON.stringify(entry.examTrap)},
    wrong: {
${wrongLines}
    },
    rule: ${JSON.stringify(entry.rule)},
${esBlock}
  }`;
}

const body = Object.keys(MERGED)
  .map(Number)
  .sort((a, b) => a - b)
  .map((id) => serializeEntry(id, MERGED[id]))
  .join(",\n");

const file = `/** Sprint H3 — V4 data + ELE3030 exam strategy (content_version 4.1.0) */

export const DEEP = {
${body},
};

/** Question IDs upgraded in Sprint H2 (weakest 30 per PEDAGOGICAL_AUDIT.md) */
export const V4_UPGRADED_IDS = ${JSON.stringify(V4_UPGRADED_IDS)};
`;

fs.writeFileSync(OUT, file, "utf8");
console.log(`Wrote ${OUT} with examStrategy on ${ids.length} entries`);
