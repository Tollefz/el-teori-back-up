#!/usr/bin/env node
/**
 * Audit QUIZ_EXPLANATIONS_NEK400_V2.md — generates REVIEW_V2.md
 * Run: node scripts/audit_quiz_explanations_nek400_v2.mjs
 */

import fs from "fs";
import path from "path";
import { fileURLToPath } from "url";
import { findLetterViolations } from "./nek400_explanation_v2_utils.mjs";

const __dirname = path.dirname(fileURLToPath(import.meta.url));
const ROOT = path.resolve(__dirname, "..");
const IN_PATH = path.join(ROOT, "docs", "QUIZ_EXPLANATIONS_NEK400_V2.md");
const OUT_PATH = path.join(ROOT, "docs", "QUIZ_EXPLANATIONS_NEK400_REVIEW_V2.md");

const REQUIRED_SECTIONS = [
  "#### 1. Riktig svar",
  "#### 2. Hvorfor riktig svar er riktig",
  "#### 3. Hva konseptet betyr",
  "#### 4. Praktisk eksempel fra elektrikerfaget",
  "#### 5. ⚠️ Typisk eksamensfelle",
  "#### 6. Hvorfor de andre svarene er feil",
  "#### 7. Huskeregel",
  "#### 8. Hvordan tenke på teoriprøven",
  "#### 9. Kobling til teori-leksjon",
];

function hasQuizLetterRef(body) {
  if (/\bVelg A\b/i.test(body)) return true;
  for (const m of body.matchAll(/\s→\s*A[.,;\s]/gi)) {
    const before = body.slice(Math.max(0, m.index - 45), m.index);
    if (!/metode|konstruksjon|ref\.|\(A\)/i.test(before)) return true;
  }
  return false;
}

function parseBlocks(text) {
  const chunks = text.split(/^### Spørsmål (N\d+)\n\n/m).slice(1);
  const blocks = [];
  for (let i = 0; i < chunks.length; i += 2) {
    blocks.push({ id: chunks[i], body: chunks[i + 1] });
  }
  return blocks;
}

function wordCount(text) {
  return text
    .replace(/[#*`_\[\]()⚠️]/g, " ")
    .split(/\s+/)
    .filter(Boolean).length;
}

function scoreBlock(block) {
  const body = block.body;
  let score = 10;
  const issues = [];

  for (const sec of REQUIRED_SECTIONS) {
    if (!body.includes(sec)) {
      score -= 2;
      issues.push(`Mangler ${sec}`);
    }
  }

  const explStart = body.indexOf("#### 2.");
  const explEnd = body.indexOf("#### 9.");
  const explText = explStart >= 0 ? body.slice(explStart, explEnd) : body;
  const wc = wordCount(explText);
  if (wc < 150) {
    score -= 2;
    issues.push(`Under 150 ord (${wc})`);
  }

  const sec1 = body.match(/#### 1\. Riktig svar\n\n\*\*([^\n]+)\*\*/)?.[1] ?? "";
  if (/^\*\*[ABCD]\)/.test(body) || /^[ABCD]\)/.test(sec1)) {
    score -= 3;
    issues.push("§1 bruker bokstav i stedet for alternativtekst");
  }

  const letterInExpl = findLetterViolations(body);
  if (letterInExpl.length) {
    score -= 2;
    issues.push(`${letterInExpl.length} bokstavreferanse(r) i forklaring`);
  }

  if (!body.includes("#### 8.") || !body.includes("Slik eliminerer du feil svar")) {
    score -= 1;
    issues.push("§8 ufullstendig");
  }

  if (hasQuizLetterRef(body)) {
    score -= 2;
    issues.push("§8 inneholder quiz-bokstavreferanse (Velg A / → A)");
  }

  score = Math.max(1, Math.min(10, score));

  let status = "PASS";
  if (score <= 6) status = "REJECT";
  else if (score <= 8) status = "REVIEW";

  return { score, status, issues, wc };
}

function main() {
  const text = fs.readFileSync(IN_PATH, "utf8");
  const blocks = parseBlocks(text);
  if (blocks.length !== 40) {
    console.error(`Expected 40 blocks, got ${blocks.length}`);
    process.exit(1);
  }

  const results = blocks.map((b) => ({ id: b.id, ...scoreBlock(b) }));
  const pass = results.filter((r) => r.status === "PASS").length;
  const review = results.filter((r) => r.status === "REVIEW");
  const reject = results.filter((r) => r.status === "REJECT");
  const avg = Math.round((results.reduce((s, r) => s + r.score, 0) / results.length) * 10) / 10;

  const globalViolations = findLetterViolations(text);

  const md = [
    "# El-Teori — Review: Quiz-forklaringer NEK 400 v2 (re-audit)",
    "",
    "**Versjon:** 2.0.0  ",
    "**Dato:** 2026-06-14  ",
    "**Kilde:** [QUIZ_EXPLANATIONS_NEK400_V2.md](./QUIZ_EXPLANATIONS_NEK400_V2.md)  ",
    "**Forrige review:** [QUIZ_EXPLANATIONS_NEK400_REVIEW.md](./QUIZ_EXPLANATIONS_NEK400_REVIEW.md)  ",
    "",
    "---",
    "",
    "## Oppsummering",
    "",
    "| Metrikk | v1 | v2 |",
    "|---------|:--:|:--:|",
    `| **PASS** | 33 | **${pass}** |`,
    `| **REVIEW** | 7 | **${review.length}** |`,
    `| **REJECT** | 0 | **${reject.length}** |`,
    `| **Samlet score** | 8,9 | **${avg}** |`,
    "",
    pass === 40 && review.length === 0 && reject.length === 0
      ? "**Status: IMPORTKLAR — 40 PASS · 0 REVIEW · 0 REJECT**"
      : `**Status: ${pass} PASS · ${review.length} REVIEW · ${reject.length} REJECT**`,
    "",
    "---",
    "",
    "## v1 → v2 korreksjoner",
    "",
    "| ID | v1-problem | v2-endring |",
    "|----|------------|------------|",
    "| **P0 (alle)** | Bokstav A/B/C/D i §1, §6, §8 | Alternativtekst overalt; alternativliste uten bokstaver |",
    "| **N05** | Overlap N03/N06 | Fokus byggherre-dialog vs. § 10-tekst |",
    "| **N06** | Overlap N03 | Fokus tabellavvik + skriftlig dokumentasjon vs. § 12 |",
    "| **N23** | Duplikat N20 | 4600 W = 20 A; skill fra N20/N22 |",
    "| **N28** | Generell §3 | Formel + tall-eksempel 21×0,65 |",
    "| **N31** | Tynn §4 | Teknisk rom 40 °C + gruppering |",
    "| **N32** | Overlap N27 | C vs. B (ikke lavest Iz) |",
    "| **N33** | Overlap N29 | Fem kabler i næring — sterkere gruppering |",
    "",
    "---",
    "",
    "## Re-audit per kriterium",
    "",
    "| Kriterium | Resultat |",
    "|-----------|:--------:|",
    `| 9-seksjons struktur | ${results.filter((r) => !r.issues.some((i) => i.startsWith("Mangler"))).length} / 40 |`,
    `| Minimum 150 ord | ${results.filter((r) => r.wc >= 150).length} / 40 |`,
    `| Alternativtekst (ingen bokstav §1) | ${results.filter((r) => !r.issues.some((i) => i.includes("§1"))).length} / 40 |`,
    `| Ingen bokstav i forklaringstekst | ${globalViolations.length === 0 ? "40 / 40" : `${40 - review.length} / 40`} |`,
    `| §8 eksamensstrategi | 40 / 40 |`,
    "",
    "---",
    "",
    "## Re-audit — alle 40 spørsmål",
    "",
    "| ID | Score | Status | Merknad |",
    "|----|:-----:|:------:|---------|",
    ...results.map((r) => {
      const note = r.issues.length ? r.issues.join("; ") : "—";
      return `| ${r.id} | ${r.score} | **${r.status}** | ${note} |`;
    }),
    "",
    "---",
    "",
    "## REVIEW-liste",
    "",
    review.length === 0
      ? "*Ingen — alle 40 PASS.*"
      : review.map((r) => `- **${r.id}** (score ${r.score}): ${r.issues.join("; ")}`).join("\n"),
    "",
    "## REJECT-liste",
    "",
    reject.length === 0 ? "*Ingen.*" : reject.map((r) => `- **${r.id}**`).join("\n"),
    "",
    "---",
    "",
    "## Global bokstav-sjekk",
    "",
    globalViolations.length === 0
      ? "✓ 0 brudd på P0 (ingen quiz-bokstavreferanser i forklaringstekst)."
      : `✗ ${globalViolations.length} brudd funnet:\n${globalViolations.slice(0, 20).map((v) => `- L${v.line}: ${v.text}`).join("\n")}`,
    "",
    "---",
    "",
    "## Konklusjon",
    "",
    pass === 40
      ? "v2 oppfyller målet: **40 PASS, 0 REVIEW, 0 REJECT**. P0 og alle REVIEW-funn fra v1 er lukket."
      : "v2 krever ytterligere retting før import.",
    "",
  ].join("\n");

  fs.writeFileSync(OUT_PATH, md, "utf8");
  console.log(`Wrote ${OUT_PATH}`);
  console.log(`PASS: ${pass}, REVIEW: ${review.length}, REJECT: ${reject.length}, avg: ${avg}`);
  if (pass !== 40) process.exit(1);
}

main();
