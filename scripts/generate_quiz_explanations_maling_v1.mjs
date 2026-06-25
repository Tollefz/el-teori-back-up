#!/usr/bin/env node
/** Phase 2 Måling v1 — generates docs/QUIZ_EXPLANATIONS_MAALING_V1.md */

import fs from "fs";
import path from "path";
import { fileURLToPath } from "url";
import { EXPLANATIONS } from "./quiz_explanations_maling_data.mjs";

const __dirname = path.dirname(fileURLToPath(import.meta.url));
const ROOT = path.resolve(__dirname, "..");
const QUIZ_PATH = path.join(ROOT, "docs", "QUIZ_DRAFT_MAALING.md");
const OUT_PATH = path.join(ROOT, "docs", "QUIZ_EXPLANATIONS_MAALING_V1.md");

const LESSONS = {
  "maaling-feilsoking/multimeter-u-i-r": {
    title: "Multimeter — spenning, strøm og motstand",
    theory: "[THEORY_MAALING_PHASE2.md](./THEORY_MAALING_PHASE2.md) § L1",
  },
  "maaling-feilsoking/stromtang-belastning": {
    title: "Strømtang og belastningsmåling",
    theory: "[THEORY_MAALING_PHASE2.md](./THEORY_MAALING_PHASE2.md) § L2",
  },
  "maaling-feilsoking/kontinuitet-pe": {
    title: "Kontinuitetsmåling og PE-kontroll",
    theory: "[THEORY_MAALING_PHASE2.md](./THEORY_MAALING_PHASE2.md) § L3",
  },
  "maaling-feilsoking/isolasjon-feilsoking": {
    title: "Isolasjonsmåling og feilsøking",
    theory: "[THEORY_MAALING_PHASE2.md](./THEORY_MAALING_PHASE2.md) § L4",
  },
  "maaling-feilsoking/systematisk-feilsoking": {
    title: "Systematisk feilsøking",
    theory: "[THEORY_MAALING_PHASE2.md](./THEORY_MAALING_PHASE2.md) § L5",
  },
  "maaling-feilsoking/malefeil-eksamen": {
    title: "Målefeil og eksamensfeller",
    theory: "[THEORY_MAALING_PHASE2.md](./THEORY_MAALING_PHASE2.md) § L6",
  },
};

function parseQuestions(text) {
  const normalized = text.replace(/\r\n/g, "\n");
  const chunks = normalized.split(/^### Spørsmål (M\d+)[^\n]*\n\n/m).slice(1);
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
  return text.split(/\s+/).filter(Boolean).length;
}

function buildMicroLesson(q) {
  const raw = EXPLANATIONS[q.id];
  if (!raw) throw new Error(`Missing EXPLANATIONS data for ${q.id}`);
  const lesson = LESSONS[q.lesson] ?? { title: q.lesson, theory: "THEORY_MAALING_PHASE2.md" };
  const correctText = q.opts[q.correct];

  const wrongLines = ["A", "B", "C", "D"]
    .filter((l) => l !== q.correct)
    .map((l) => {
      const w = raw.wrong?.[l] ?? `Alternativet svarer ikke på det spørsmålet tester.`;
      return `- **${q.opts[l]}** — ${w}`;
    })
    .join("\n");

  const exam = raw.examStrategy ?? {};
  const faglig =
    raw.whyCorrect +
    raw.concept +
    raw.practical +
    raw.examTrap +
    Object.values(raw.wrong ?? {}).join("") +
    raw.rule +
    (exam.lookFor ?? "") +
    (exam.keywords ?? "") +
    (exam.traps ?? "") +
    (exam.elimination ?? "");

  if (wordCount(faglig) < 200) {
    console.warn(`Warning: ${q.id} has only ${wordCount(faglig)} faglig words (min 200)`);
  }

  return [
    `### Spørsmål ${q.id}`,
    "",
    `**Spørsmål:** ${q.question}`,
    "",
    `**Alternativer:**`,
    ...["A", "B", "C", "D"].map((l) => `- ${q.opts[l]}`),
    "",
    `#### 1. Riktig svar`,
    "",
    correctText,
    "",
    `#### 2. Hvorfor riktig svar er riktig`,
    "",
    raw.whyCorrect,
    "",
    `#### 3. Hva konseptet betyr`,
    "",
    raw.concept,
    "",
    `#### 4. Praktisk eksempel fra elektrikerfaget`,
    "",
    raw.practical,
    "",
    `#### 5. ⚠️ Typisk eksamensfelle`,
    "",
    raw.examTrap.startsWith("⚠️") ? raw.examTrap : `⚠️ **Typisk eksamensfelle:** ${raw.examTrap}`,
    "",
    `#### 6. Hvorfor de andre svarene er feil`,
    "",
    wrongLines,
    "",
    `#### 7. Huskeregel`,
    "",
    raw.rule,
    "",
    `#### 8. Hvordan tenke på teoriprøven`,
    "",
    `- **Hva kandidaten bør se etter:** ${exam.lookFor ?? "Identifiser hva spørsmålet tester."}`,
    `- **Ord som avslører riktig svar:** ${exam.keywords ?? "Nøkkelord i spørsmålsteksten."}`,
    `- **Distraktorer som ofte lurer:** ${exam.traps ?? "Vanlige feilalternativer."}`,
    `- **Slik eliminerer du feil svar:** ${exam.elimination ?? "Styrk bort alternativer som svarer på feil spørsmål."}`,
    "",
    `#### 9. Kobling til teori-leksjon`,
    "",
    `**Leksjon:** \`${q.lesson}\` — ${lesson.title}`,
    `**Utvidet teori:** ${lesson.theory}`,
    `**Kompetansemål:** ${q.km ?? "K05"}`,
    `**Quiz-kilde:** [QUIZ_DRAFT_MAALING.md](./QUIZ_DRAFT_MAALING.md) v1.0.0`,
    "",
    "---",
    "",
  ].join("\n");
}

function main() {
  const text = fs.readFileSync(QUIZ_PATH, "utf8");
  const questions = parseQuestions(text);
  if (questions.length !== 40) {
    console.error(`Expected 40 questions, got ${questions.length}`);
    process.exit(1);
  }

  const header = [
    "# El-Teori — Quiz-forklaringer Måling og feilsøking v1",
    "",
    "**Versjon:** 1.0.0  ",
    "**Dato:** 2026-06-14  ",
    "**Sprint:** Phase 2 — Måling Micro Lessons  ",
    "**Kilde:** [QUIZ_DRAFT_MAALING.md](./QUIZ_DRAFT_MAALING.md) v1.0.0 (40 spørsmål)  ",
    "**Teori:** [THEORY_MAALING_PHASE2.md](./THEORY_MAALING_PHASE2.md) v1.0.0  ",
    "**Review:** [QUIZ_REVIEW_MAALING.md](./QUIZ_REVIEW_MAALING.md)  ",
    "",
    "---",
    "",
    "## Mikroleksjonsformat (9 seksjoner)",
    "",
    "| # | Seksjon |",
    "|---|---------|",
    "| 1 | Riktig svar (alternativtekst) |",
    "| 2 | Hvorfor riktig svar er riktig |",
    "| 3 | Hva konseptet betyr |",
    "| 4 | Praktisk eksempel fra elektrikerfaget |",
    "| 5 | ⚠️ Typisk eksamensfelle |",
    "| 6 | Hvorfor de andre svarene er feil |",
    "| 7 | Huskeregel |",
    "| 8 | Hvordan tenke på teoriprøven |",
    "| 9 | Kobling til teori-leksjon |",
    "",
    "---",
    "",
  ].join("\n");

  const body = questions.map(buildMicroLesson).join("");
  fs.writeFileSync(OUT_PATH, header + body, "utf8");
  console.log(`Wrote ${OUT_PATH} (${questions.length} questions)`);
}

main();
