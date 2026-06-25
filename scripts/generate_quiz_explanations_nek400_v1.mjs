#!/usr/bin/env node
/**
 * Phase 2 NEK 400 — generates docs/QUIZ_EXPLANATIONS_NEK400_V1.md
 * Run: node scripts/generate_quiz_explanations_nek400_v1.mjs
 */

import fs from "fs";
import path from "path";
import { fileURLToPath } from "url";
import { EXPLANATIONS } from "./quiz_explanations_nek400_data.mjs";

const __dirname = path.dirname(fileURLToPath(import.meta.url));
const ROOT = path.resolve(__dirname, "..");
const QUIZ_PATH = path.join(ROOT, "docs", "QUIZ_DRAFT_NEK400.md");
const OUT_PATH = path.join(ROOT, "docs", "QUIZ_EXPLANATIONS_NEK400_V1.md");

const LESSONS = {
  "nek-400-normer/fel-nek-forhold": {
    title: "FEL og NEK 400 — forhold og hierarki",
    theory: "[THEORY_NEK400_PHASE2.md](./THEORY_NEK400_PHASE2.md) § L1",
  },
  "nek-400-normer/nek-struktur": {
    title: "NEK 400 — struktur og kapitteloversikt",
    theory: "[THEORY_NEK400_PHASE2.md](./THEORY_NEK400_PHASE2.md) § L2",
  },
  "nek-400-normer/normkrav-praksis": {
    title: "Normkrav i praksis — hva er obligatorisk?",
    theory: "[THEORY_NEK400_PHASE2.md](./THEORY_NEK400_PHASE2.md) § L3",
  },
  "nek-400-normer/tabelloppslag-iz": {
    title: "Tabelloppslag — strømtålighet Iz (intro)",
    theory: "[THEORY_NEK400_PHASE2.md](./THEORY_NEK400_PHASE2.md) § L4",
  },
  "nek-400-normer/forlegning-faktorer": {
    title: "Forlegning og derating (intro)",
    theory: "[THEORY_NEK400_PHASE2.md](./THEORY_NEK400_PHASE2.md) § L5",
  },
  "nek-400-normer/nek-eksamen": {
    title: "NEK 400 på teoriprøven — typiske oppgavetyper",
    theory: "[THEORY_NEK400_PHASE2.md](./THEORY_NEK400_PHASE2.md) § L6",
  },
};

function parseQuestions(text) {
  const normalized = text.replace(/\r\n/g, "\n");
  const chunks = normalized.split(/^### Spørsmål (N\d+)[^\n]*\n\n/m).slice(1);
  const questions = [];
  for (let i = 0; i < chunks.length; i += 2) {
    const id = chunks[i];
    const body = chunks[i + 1].replace(/\n---\n[\s\S]*$/, "").trim();
    const qEnd = body.indexOf("\n\nA) ");
    const question = qEnd >= 0 ? body.slice(0, qEnd).trim() : body.split("\n\nA)")[0].trim();
    const opts = {};
    const optMatch = body.match(/\n\n([ABCD]\)[\s\S]*?)\n\n\*\*Riktig svar:\*\*/);
    if (optMatch) {
      for (const line of optMatch[1].trim().split("\n")) {
        const om = line.match(/^([ABCD])\) (.*)$/);
        if (om) opts[om[1]] = om[2].trim();
      }
    }
    const correct = body.match(/\*\*Riktig svar:\*\* ([ABCD])/)?.[1];
    const lesson = body.match(/\*\*Leksjon-ID:\*\* `([^`]+)`/)?.[1];
    const km = body.match(/\*\*Kompetansemål:\*\* ([^\n]+)/)?.[1]?.trim();
    questions.push({ id, question, opts, correct, lesson, km });
  }
  return questions;
}

function wordCount(text) {
  return text
    .replace(/[#*`_\[\]()⚠️]/g, " ")
    .split(/\s+/)
    .filter(Boolean).length;
}

function buildMicroLesson(q) {
  const d = EXPLANATIONS[q.id];
  if (!d) throw new Error(`Missing EXPLANATIONS data for ${q.id}`);
  const lesson = LESSONS[q.lesson] ?? { title: q.lesson, theory: "Se THEORY_NEK400_PHASE2.md" };

  const wrongLines = ["A", "B", "C", "D"]
    .filter((l) => l !== q.correct)
    .map((l) => {
      const w = d.wrong?.[l] ?? `Alternativet svarer ikke på det spørsmålet tester.`;
      return `- **${l}) ${q.opts[l]}** — ${w}`;
    })
    .join("\n");

  const exam = d.examStrategy ?? {};

  return [
    `### Spørsmål ${q.id}`,
    "",
    `**Spørsmål:** ${q.question}`,
    "",
    `**Alternativer:**`,
    ...["A", "B", "C", "D"].map((l) => `- **${l})** ${q.opts[l]}`),
    "",
    `#### 1. Riktig svar`,
    "",
    `**${q.correct}) ${q.opts[q.correct]}**`,
    "",
    `#### 2. Hvorfor riktig svar er riktig`,
    "",
    d.whyCorrect,
    "",
    `#### 3. Hva konseptet betyr`,
    "",
    d.concept,
    "",
    `#### 4. Praktisk eksempel fra elektrikerfaget`,
    "",
    d.practical,
    "",
    `#### 5. ⚠️ Typisk eksamensfelle`,
    "",
    d.examTrap.startsWith("⚠️") ? d.examTrap : `⚠️ **Typisk eksamensfelle:** ${d.examTrap}`,
    "",
    `#### 6. Hvorfor de andre svarene er feil`,
    "",
    wrongLines,
    "",
    `#### 7. Huskeregel`,
    "",
    d.rule,
    "",
    `#### 8. Hvordan tenke på teoriprøven`,
    "",
    `- **Hva kandidaten bør se etter:** ${exam.lookFor ?? "Identifiser hva spørsmålet tester — hierarki, kapittel, tabell eller scenario."}`,
    `- **Ord som avslører riktig svar:** ${exam.keywords ?? "Nøkkelord i spørsmålsteksten og riktig alternativtekst."}`,
    `- **Distraktorer som ofte lurer:** ${exam.traps ?? "Alternativer som blander FEL/NEK, feil kapittel eller «bestefar-regler»."}`,
    `- **Slik eliminerer du feil svar:** ${exam.elimination ?? "Styrk bort alternativer som svarer på et annet spørsmål enn det som stilles."}`,
    "",
    `#### 9. Kobling til teori-leksjon`,
    "",
    `**Leksjon:** \`${q.lesson}\` — ${lesson.title}`,
    `**Utvidet teori:** ${lesson.theory}`,
    `**Kompetansemål:** ${q.km ?? "—"}`,
    `**Stilguide:** [EXPLANATION_STYLE_GUIDE.md](./EXPLANATION_STYLE_GUIDE.md)`,
    `**Quiz-kilde:** [QUIZ_DRAFT_NEK400.md](./QUIZ_DRAFT_NEK400.md) v1.0.1`,
    "",
    "---",
    "",
  ].join("\n");
}

function main() {
  const text = fs.readFileSync(QUIZ_PATH, "utf8");
  const questions = parseQuestions(text);
  if (questions.length !== 40) {
    console.error(`Expected 40 questions, got ${questions.length}: ${questions.map((q) => q.id).join(", ")}`);
    process.exit(1);
  }

  const header = [
    "# El-Teori — Quiz-forklaringer NEK 400-modulen v1",
    "",
    "**Versjon:** 1.0.0  ",
    "**Dato:** 2026-06-14  ",
    "**Sprint:** Phase 2 — NEK 400 Micro Lessons  ",
    "**Kilde:** [QUIZ_DRAFT_NEK400.md](./QUIZ_DRAFT_NEK400.md) v1.0.1 (40 spørsmål)  ",
    "**Teori:** [THEORY_NEK400_PHASE2.md](./THEORY_NEK400_PHASE2.md) v1.0.1  ",
    "**Review:** [QUIZ_REVIEW_NEK400_v2.md](./QUIZ_REVIEW_NEK400_v2.md)  ",
    "",
    "---",
    "",
    "## Om v1",
    "",
    "Mikroleksjoner for alle 40 NEK 400-spørsmål — samme 9-seksjons struktur som Phase 1 v3/v4.",
    "",
    "| # | Seksjon |",
    "|---|---------|",
    "| 1 | Riktig svar |",
    "| 2 | Hvorfor riktig svar er riktig |",
    "| 3 | Hva konseptet betyr |",
    "| 4 | Praktisk eksempel fra elektrikerfaget |",
    "| 5 | ⚠️ Typisk eksamensfelle |",
    "| 6 | Hvorfor de andre svarene er feil |",
    "| 7 | Huskeregel |",
    "| 8 | Hvordan tenke på teoriprøven |",
    "| 9 | Kobling til teori-leksjon |",
    "",
    "**Merk:** Alternativer kan stokkes i appen. Bruk **alternativtekst** som primærnøkkel.",
    "",
    "---",
    "",
  ].join("\n");

  const parts = questions.map(buildMicroLesson);
  fs.writeFileSync(OUT_PATH, header + parts.join("\n"), "utf8");

  const counts = questions.map((q) => {
    const block = buildMicroLesson(q);
    const wc = wordCount(
      block.replace(/^### Spørsmål[\s\S]*?#### 1\. Riktig svar\n\n\*\*[ABCD]\)[^\n]+\*\*\n\n/, ""),
    );
    return { id: q.id, wc };
  });
  const under = counts.filter((c) => c.wc < 150);
  console.log(`Wrote ${OUT_PATH}`);
  console.log(`Questions: ${questions.length}`);
  console.log(`Avg words: ${Math.round(counts.reduce((s, c) => s + c.wc, 0) / counts.length)}`);
  if (under.length) {
    console.error(`Under 150 words: ${under.map((c) => `${c.id}(${c.wc})`).join(", ")}`);
    process.exit(1);
  }
}

main();
