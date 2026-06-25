/** Phase 2 Verneutstyr og førstehjelp — micro-lesson payloads for DB seed */

import fs from "fs";
import path from "path";
import { fileURLToPath } from "url";
import { buildWrongOptions, parseExplanationsV1 } from "./parse_explanations_verneutstyr_v1.mjs";

const ROOT = path.resolve(path.dirname(fileURLToPath(import.meta.url)), "..");
const EXPLANATIONS_PATH = path.join(
  ROOT,
  "docs",
  "QUIZ_EXPLANATIONS_VERNEUTSTYR_FORSTEHJELP_V1.md",
);

export const CONTENT_VERSION = "1.0.1";
export const EXPLANATION_VERSION = "1.0.0";
export const MODULE_SLUG = "verneutstyr-forstehjelp";

export const LESSON_META = {
  "verneutstyr-forstehjelp/personlig-verneutstyr": {
    title: "Personlig verneutstyr (PVU)",
    theory: "THEORY_VERNEUTSTYR_FORSTEHJELP_PHASE2.md § L1",
  },
  "verneutstyr-forstehjelp/arbeidsplass-sikring": {
    title: "Sikring av arbeidsplass",
    theory: "THEORY_VERNEUTSTYR_FORSTEHJELP_PHASE2.md § L2",
  },
  "verneutstyr-forstehjelp/stromskader": {
    title: "Strømskader og skadevirkning",
    theory: "THEORY_VERNEUTSTYR_FORSTEHJELP_PHASE2.md § L3",
  },
  "verneutstyr-forstehjelp/forstehjelp-elulykker": {
    title: "Førstehjelp ved elulykker",
    theory: "THEORY_VERNEUTSTYR_FORSTEHJELP_PHASE2.md § L4",
  },
  "verneutstyr-forstehjelp/beredskap-varsling": {
    title: "Beredskap, varsling og rapportering",
    theory: "THEORY_VERNEUTSTYR_FORSTEHJELP_PHASE2.md § L5",
  },
  "verneutstyr-forstehjelp/eksamen-feil-verneutstyr": {
    title: "Typiske eksamensoppgaver og feil",
    theory: "THEORY_VERNEUTSTYR_FORSTEHJELP_PHASE2.md § L6",
  },
};

let _explanationsCache = null;

export function loadExplanations() {
  if (!_explanationsCache) {
    _explanationsCache = parseExplanationsV1(fs.readFileSync(EXPLANATIONS_PATH, "utf8"));
  }
  return _explanationsCache;
}

/**
 * @param {object} q Parsed question { id, question, opts, correct, lesson, km }
 */
export function buildMicroLessonPayload(q) {
  const EXPLANATIONS = loadExplanations();
  const raw = EXPLANATIONS[q.id];
  if (!raw) throw new Error(`Missing EXPLANATIONS V1 data for ${q.id}`);

  const lessonMeta = LESSON_META[q.lesson] ?? {
    title: q.lesson,
    theory: raw.theorySection,
  };

  const correctText = q.opts[q.correct].replace(/^\*\*|\*\*$/g, "");
  const wrongOptions = buildWrongOptions(q, raw);
  const exam = raw.examStrategy ?? {};

  const microLesson = {
    correct_answer: correctText,
    why_correct: raw.whyCorrect,
    concept: raw.concept,
    practical: raw.practical,
    exam_trap: raw.examTrap,
    wrong_section_title: raw.section6Title,
    wrong_options: wrongOptions,
    rule: raw.rule,
    exam_strategy: {
      look_for: exam.lookFor ?? "",
      keywords: exam.keywords ?? "",
      traps: exam.traps ?? "",
      elimination: exam.elimination ?? "",
    },
    theory: {
      lesson_slug: q.lesson,
      lesson_title: lessonMeta.title,
      theory_ref: lessonMeta.theory || raw.theorySection,
      competence_ref: q.km,
    },
  };

  return { microLesson, explanationText: formatExplanationPlainText(microLesson) };
}

export function formatExplanationPlainText(microLesson) {
  const wrongBlock = microLesson.wrong_options
    .map((w) => `• ${w.option_text} — ${w.reason}`)
    .join("\n");

  const exam = microLesson.exam_strategy;
  const examBlock = [
    `• Hva kandidaten bør se etter: ${exam.look_for}`,
    `• Ord som avslører riktig svar: ${exam.keywords}`,
    `• Distraktorer som ofte lurer: ${exam.traps}`,
    `• Slik eliminerer du feil svar: ${exam.elimination}`,
  ].join("\n");

  return [
    `Riktig svar: ${microLesson.correct_answer}`,
    "",
    "Hva spørsmålet egentlig tester",
    microLesson.why_correct,
    "",
    "Faglig forklaring",
    microLesson.concept,
    "",
    "Praktisk montørscenario",
    microLesson.practical,
    "",
    "⚠️ Typisk eksamensfelle",
    microLesson.exam_trap,
    "",
    microLesson.wrong_section_title,
    wrongBlock,
    "",
    "Huskeregel",
    microLesson.rule,
    "",
    "Hvordan tenke på eksamen",
    examBlock,
    "",
    "Teorikobling",
    `${microLesson.theory.lesson_title} (${microLesson.theory.lesson_slug})`,
    microLesson.theory.theory_ref,
  ].join("\n");
}
