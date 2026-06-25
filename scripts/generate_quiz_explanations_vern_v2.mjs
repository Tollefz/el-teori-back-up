#!/usr/bin/env node
/** Phase 2 Vern v2 — generates docs/QUIZ_EXPLANATIONS_VERN_V2.md */

import fs from "fs";
import path from "path";
import { fileURLToPath } from "url";
import { EXPLANATIONS } from "./quiz_explanations_vern_data.mjs";

const __dirname = path.dirname(fileURLToPath(import.meta.url));
const ROOT = path.resolve(__dirname, "..");
const QUIZ_PATH = path.join(ROOT, "docs", "QUIZ_DRAFT_VERN_v1.0.1.md");
const OUT_PATH = path.join(ROOT, "docs", "QUIZ_EXPLANATIONS_VERN_V2.md");

const LESSONS = {
  "vern-selektivitet/vern-typer": {
    title: "Overstrømsvern — typer og karakteristikker",
    theory: "[THEORY_VERN_PHASE2.md](./THEORY_VERN_PHASE2.md) § L1",
  },
  "vern-selektivitet/vern-koordinering": {
    title: "Koordinering In, Iz og Ib",
    theory: "[THEORY_VERN_PHASE2.md](./THEORY_VERN_PHASE2.md) § L2",
  },
  "vern-selektivitet/selektivitet-grunnlag": {
    title: "Selektivitet — grunnprinsipp",
    theory: "[THEORY_VERN_PHASE2.md](./THEORY_VERN_PHASE2.md) § L3",
  },
  "vern-selektivitet/selektivitet-rcd": {
    title: "Selektivitet mellom RCD-er",
    theory: "[THEORY_VERN_PHASE2.md](./THEORY_VERN_PHASE2.md) § L4",
  },
  "vern-selektivitet/hoved-gruppe": {
    title: "Hovedvern vs. gruppevern",
    theory: "[THEORY_VERN_PHASE2.md](./THEORY_VERN_PHASE2.md) § L5",
  },
  "vern-selektivitet/vern-feil": {
    title: "Feil vernvalg — konsekvenser og eksamen",
    theory: "[THEORY_VERN_PHASE2.md](./THEORY_VERN_PHASE2.md) § L6",
  },
};

function parseQuestions(text) {
  const normalized = text.replace(/\r\n/g, "\n");
  const chunks = normalized.split(/^### Spørsmål (V\d+)[^\n]*\n\n/m).slice(1);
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

function boldIfPlain(text) {
  return text.includes("**") ? text : `**${text}**`;
}

function buildMicroLesson(q) {
  const raw = EXPLANATIONS[q.id];
  if (!raw) throw new Error(`Missing EXPLANATIONS data for ${q.id}`);
  const lesson = LESSONS[q.lesson] ?? { title: q.lesson, theory: "THEORY_VERN_PHASE2.md" };
  const correctText = boldIfPlain(q.opts[q.correct]);
  const section6Title = raw.section6Title ?? "Hvorfor de andre svarene er feil";

  const wrongLines = ["A", "B", "C", "D"]
    .filter((l) => l !== q.correct)
    .map((l) => {
      const w = raw.wrong?.[l] ?? `Alternativet svarer ikke på det spørsmålet tester.`;
      return `- ${boldIfPlain(q.opts[l])} — ${w}`;
    })
    .join("\n");

  const exam = raw.examStrategy ?? {};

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
    `#### 6. ${section6Title}`,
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
    `**Quiz-kilde:** [QUIZ_DRAFT_VERN_v1.0.1.md](./QUIZ_DRAFT_VERN_v1.0.1.md)`,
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

  const missing = questions.filter((q) => !EXPLANATIONS[q.id]);
  if (missing.length) {
    console.error(`Missing EXPLANATIONS for: ${missing.map((q) => q.id).join(", ")}`);
    process.exit(1);
  }

  const header = [
    "# El-Teori — Quiz-forklaringer Vern-modulen v2",
    "",
    "**Versjon:** 2.0.0  ",
    "**Dato:** 2026-06-14  ",
    "**Sprint:** Phase 2 — Vern Pedagogical Corrections  ",
    "**Kilde:** [QUIZ_DRAFT_VERN_v1.0.1.md](./QUIZ_DRAFT_VERN_v1.0.1.md) (40 spørsmål)  ",
    "**Teori:** [THEORY_VERN_PHASE2.md](./THEORY_VERN_PHASE2.md) v1.0.1  ",
    "**Forrige versjon:** [QUIZ_EXPLANATIONS_VERN_V1.md](./QUIZ_EXPLANATIONS_VERN_V1.md)  ",
    "**Review:** [PEDAGOGICAL_REVIEW_VERN.md](./PEDAGOGICAL_REVIEW_VERN.md) — 17 REVIEW rettet (V20, V25–V40)  ",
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

  fs.writeFileSync(OUT_PATH, header + questions.map(buildMicroLesson).join("\n"), "utf8");
  console.log(`Wrote ${OUT_PATH} (${questions.length} micro-lessons)`);
}

main();
