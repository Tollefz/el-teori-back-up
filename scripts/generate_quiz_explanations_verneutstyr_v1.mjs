#!/usr/bin/env node
/** Phase 2 Verneutstyr og førstehjelp — generates docs/QUIZ_EXPLANATIONS_VERNEUTSTYR_FORSTEHJELP_V1.md */

import fs from "fs";
import path from "path";
import { fileURLToPath } from "url";
import { EXPLANATIONS } from "./quiz_explanations_verneutstyr_data.mjs";

const __dirname = path.dirname(fileURLToPath(import.meta.url));
const ROOT = path.resolve(__dirname, "..");
const QUIZ_PATH = path.join(ROOT, "docs", "QUIZ_DRAFT_VERNEUTSTYR_FORSTEHJELP_v1.0.1.md");
const OUT_PATH = path.join(ROOT, "docs", "QUIZ_EXPLANATIONS_VERNEUTSTYR_FORSTEHJELP_V1.md");

const LESSONS = {
  "verneutstyr-forstehjelp/personlig-verneutstyr": {
    title: "Personlig verneutstyr (PVU)",
    theory: "[THEORY_VERNEUTSTYR_FORSTEHJELP_PHASE2.md](./THEORY_VERNEUTSTYR_FORSTEHJELP_PHASE2.md) § L1",
  },
  "verneutstyr-forstehjelp/arbeidsplass-sikring": {
    title: "Sikring av arbeidsplass",
    theory: "[THEORY_VERNEUTSTYR_FORSTEHJELP_PHASE2.md](./THEORY_VERNEUTSTYR_FORSTEHJELP_PHASE2.md) § L2",
  },
  "verneutstyr-forstehjelp/stromskader": {
    title: "Strømskader og skadevirkning",
    theory: "[THEORY_VERNEUTSTYR_FORSTEHJELP_PHASE2.md](./THEORY_VERNEUTSTYR_FORSTEHJELP_PHASE2.md) § L3",
  },
  "verneutstyr-forstehjelp/forstehjelp-elulykker": {
    title: "Førstehjelp ved elulykker",
    theory: "[THEORY_VERNEUTSTYR_FORSTEHJELP_PHASE2.md](./THEORY_VERNEUTSTYR_FORSTEHJELP_PHASE2.md) § L4",
  },
  "verneutstyr-forstehjelp/beredskap-varsling": {
    title: "Beredskap, varsling og rapportering",
    theory: "[THEORY_VERNEUTSTYR_FORSTEHJELP_PHASE2.md](./THEORY_VERNEUTSTYR_FORSTEHJELP_PHASE2.md) § L5",
  },
  "verneutstyr-forstehjelp/eksamen-feil-verneutstyr": {
    title: "Typiske eksamensoppgaver og feil",
    theory: "[THEORY_VERNEUTSTYR_FORSTEHJELP_PHASE2.md](./THEORY_VERNEUTSTYR_FORSTEHJELP_PHASE2.md) § L6",
  },
};

function parseQuestions(text) {
  const normalized = text.replace(/\r\n/g, "\n");
  const chunks = normalized.split(/^### Spørsmål (VF\d+)[^\n]*\n\n/m).slice(1);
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

function wordCount(text) {
  return text.split(/\s+/).filter(Boolean).length;
}

function buildMicroLesson(q) {
  const raw = EXPLANATIONS[q.id];
  if (!raw) throw new Error(`Missing EXPLANATIONS data for ${q.id}`);
  const lesson = LESSONS[q.lesson] ?? { title: q.lesson, theory: "THEORY_VERNEUTSTYR_FORSTEHJELP_PHASE2.md" };
  const correctText = boldIfPlain(q.opts[q.correct].replace(/^\*\*|\*\*$/g, ""));

  const wrongLines = ["A", "B", "C", "D"]
    .filter((l) => l !== q.correct)
    .map((l) => {
      const w = raw.wrong?.[l] ?? `Alternativet svarer ikke på det spørsmålet tester.`;
      return `- ${boldIfPlain(q.opts[l])} — ${w}`;
    })
    .join("\n");

  const exam = raw.examStrategy ?? {};
  const body238 = [raw.whyCorrect, raw.concept, raw.practical, raw.examTrap, wrongLines, raw.rule, exam.lookFor, exam.keywords, exam.traps, exam.elimination].join(" ");

  return {
    text: [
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
      `#### 2. Hva spørsmålet egentlig tester`,
      "",
      raw.whyCorrect,
      "",
      `#### 3. Faglig forklaring`,
      "",
      raw.concept,
      "",
      `#### 4. Praktisk montørscenario`,
      "",
      raw.practical,
      "",
      `#### 5. ⚠️ Typisk eksamensfelle`,
      "",
      raw.examTrap.startsWith("⚠️") ? raw.examTrap : `⚠️ **Typisk eksamensfelle:** ${raw.examTrap}`,
      "",
      `#### 6. Hvorfor de andre alternativene er feil`,
      "",
      wrongLines,
      "",
      `#### 7. Huskeregel`,
      "",
      raw.rule,
      "",
      `#### 8. Hvordan tenke på eksamen`,
      "",
      `- **Hva kandidaten bør se etter:** ${exam.lookFor ?? "Identifiser hva spørsmålet tester."}`,
      `- **Ord som avslører riktig svar:** ${exam.keywords ?? "Nøkkelord i spørsmålsteksten."}`,
      `- **Distraktorer som ofte lurer:** ${exam.traps ?? "Vanlige feilalternativer."}`,
      `- **Slik eliminerer du feil svar:** ${exam.elimination ?? "Styrk bort alternativer som svarer på feil spørsmål."}`,
      "",
      `#### 9. Koble til teori`,
      "",
      `**Leksjon:** \`${q.lesson}\` — ${lesson.title}`,
      `**Utvidet teori:** ${lesson.theory}`,
      `**Kompetansemål:** ${q.km ?? "K05"}`,
      `**Quiz-kilde:** [QUIZ_DRAFT_VERNEUTSTYR_FORSTEHJELP_v1.0.1.md](./QUIZ_DRAFT_VERNEUTSTYR_FORSTEHJELP_v1.0.1.md)`,
      "",
      "---",
      "",
    ].join("\n"),
    words238: wordCount(body238),
    lesson: q.lesson.split("/")[1] ?? q.lesson,
  };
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

  const built = questions.map(buildMicroLesson);
  const lessonCounts = {};
  let totalWords = 0;
  let under200 = 0;
  let k05 = 0;
  let k08 = 0;
  for (let i = 0; i < built.length; i++) {
    const b = built[i];
    totalWords += b.words238;
    if (b.words238 < 200) under200++;
    lessonCounts[b.lesson] = (lessonCounts[b.lesson] ?? 0) + 1;
    const km = questions[i].km ?? "";
    if (km.includes("K05")) k05++;
    if (km.includes("K08")) k08++;
  }

  const header = [
    "# El-Teori — Quiz-forklaringer Verneutstyr og førstehjelp v1",
    "",
    "**Versjon:** 1.0.0  ",
    "**Dato:** 2026-06-14  ",
    "**Sprint:** Phase 2 — Verneutstyr og førstehjelp Pedagogical Explanations  ",
    "**Kilde:** [QUIZ_DRAFT_VERNEUTSTYR_FORSTEHJELP_v1.0.1.md](./QUIZ_DRAFT_VERNEUTSTYR_FORSTEHJELP_v1.0.1.md) (40 spørsmål)  ",
    "**Teori:** [THEORY_VERNEUTSTYR_FORSTEHJELP_PHASE2.md](./THEORY_VERNEUTSTYR_FORSTEHJELP_PHASE2.md) v1.0.1  ",
    "**Review:** [QUIZ_REVIEW_VERNEUTSTYR_FORSTEHJELP_v2.md](./QUIZ_REVIEW_VERNEUTSTYR_FORSTEHJELP_v2.md)  ",
    "",
    "---",
    "",
    "## Mikroleksjonsformat (9 seksjoner)",
    "",
    "| # | Seksjon |",
    "|---|---------|",
    "| 1 | Riktig svar (alternativtekst) |",
    "| 2 | Hva spørsmålet egentlig tester |",
    "| 3 | Faglig forklaring |",
    "| 4 | Praktisk montørscenario |",
    "| 5 | ⚠️ Typisk eksamensfelle |",
    "| 6 | Hvorfor de andre alternativene er feil |",
    "| 7 | Huskeregel |",
    "| 8 | Hvordan tenke på eksamen |",
    "| 9 | Koble til teori |",
    "",
    "---",
    "",
  ].join("\n");

  const footer = [
    "",
    "## Kvalitetskontroll (generert)",
    "",
    "| Metrikk | Verdi |",
    "|---------|-------|",
    `| Mikroleksjoner | **${built.length}** (VF01–VF40) |`,
    `| Snitt ord §2–§8 | **${Math.round(totalWords / built.length)}** |`,
    `| Min ord §2–§8 | **${Math.min(...built.map((b) => b.words238))}** |`,
    `| Under 200 ord §2–§8 | **${under200}** |`,
    `| K05 / K08 (quiz-tagger) | **${k05}** / **${k08}** |`,
    "",
    "### Leksjonsfordeling",
    "",
    "| Leksjon | Antall |",
    "|---------|:------:|",
    ...Object.entries(lessonCounts)
      .sort()
      .map(([k, v]) => `| \`${k}\` | ${v} |`),
    "",
  ].join("\n");

  fs.writeFileSync(OUT_PATH, header + built.map((b) => b.text).join("\n") + footer, "utf8");
  console.log(`Wrote ${OUT_PATH} (${built.length} micro-lessons, avg ${Math.round(totalWords / built.length)} words §2-§8)`);
  if (under200) console.warn(`Warning: ${under200} lessons under 200 words §2-§8`);
}

main();
