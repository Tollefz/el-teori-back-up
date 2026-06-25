/** Phase 2 Varme og ventilasjon — micro-lesson payloads for DB seed */

import fs from "fs";
import path from "path";
import { fileURLToPath } from "url";
import {
  buildAllOptions,
  buildWrongOptions,
  parseExplanationsV2,
} from "./parse_explanations_varme_ventilasjon_v2.mjs";

const ROOT = path.resolve(path.dirname(fileURLToPath(import.meta.url)), "..");
const EXPLANATIONS_PATH = path.join(ROOT, "docs", "QUIZ_EXPLANATIONS_VARME_VENTILASJON_V2.md");

export const CONTENT_VERSION = "1.0.2";
export const EXPLANATION_VERSION = "2.0.0";
export const MODULE_SLUG = "varme-ventilasjon";

export const LESSON_META = {
  "varme-ventilasjon/varmeprinsipper": {
    title: "Varmeprinsipper og energi i bygg",
    theory: "THEORY_VARME_VENTILASJON_PHASE2.md § L1",
  },
  "varme-ventilasjon/elektrisk-oppvarming": {
    title: "Elektrisk oppvarming — panelovn, varmekabel og gulvvarme",
    theory: "THEORY_VARME_VENTILASJON_PHASE2.md § L2",
  },
  "varme-ventilasjon/ventilasjon-grunnlag": {
    title: "Ventilasjon — tilluft, avtrekk og inneklima",
    theory: "THEORY_VARME_VENTILASJON_PHASE2.md § L3",
  },
  "varme-ventilasjon/styring-og-regulering": {
    title: "Styring, termostat og energiøkonomi",
    theory: "THEORY_VARME_VENTILASJON_PHASE2.md § L4",
  },
  "varme-ventilasjon/feilsoking-varme-ventilasjon": {
    title: "Feilsøking i varme- og ventilasjonsinstallasjoner",
    theory: "THEORY_VARME_VENTILASJON_PHASE2.md § L5",
  },
  "varme-ventilasjon/eksamen-feil-varme": {
    title: "Typiske eksamensoppgaver og feil",
    theory: "THEORY_VARME_VENTILASJON_PHASE2.md § L6",
  },
};

let _explanationsCache = null;

export function loadExplanations() {
  if (!_explanationsCache) {
    _explanationsCache = parseExplanationsV2(fs.readFileSync(EXPLANATIONS_PATH, "utf8"));
  }
  return _explanationsCache;
}

/**
 * @param {object} q Parsed question { id, question, opts, correct, lesson, km }
 */
export function buildMicroLessonPayload(q) {
  const EXPLANATIONS = loadExplanations();
  const raw = EXPLANATIONS[q.id];
  if (!raw) throw new Error(`Missing EXPLANATIONS V2 data for ${q.id}`);

  const lessonMeta = LESSON_META[q.lesson] ?? {
    title: q.lesson,
    theory: raw.theorySection,
  };

  const correctText = q.opts[q.correct];
  const allOptions = buildAllOptions(q, raw);
  const wrongOptions = buildWrongOptions(q, raw);
  const exam = raw.examStrategy ?? {};
  const inverted = /hvilken.*feil|hvilken påstand.*feil/i.test(q.question);

  const microLesson = {
    question_focus: raw.questionFocus,
    correct_answer: correctText,
    concept: raw.concept,
    why_correct: raw.whyCorrect,
    practical: raw.practical,
    exam_trap: raw.examTrap,
    options_section_title: raw.section6Title,
    all_options: allOptions,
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
    inverted_question: inverted,
  };

  return { microLesson, explanationText: formatExplanationPlainText(microLesson) };
}

export function formatExplanationPlainText(microLesson) {
  const optionsBlock = microLesson.all_options
    .map((o) => `• ${o.option_text} — ${o.reason}`)
    .join("\n");

  const exam = microLesson.exam_strategy;
  const examBlock = [
    `• Hva kandidaten bør se etter: ${exam.look_for}`,
    `• Ord som avslører riktig svar: ${exam.keywords}`,
    `• Distraktorer som ofte lurer: ${exam.traps}`,
    `• Slik eliminerer du feil svar: ${exam.elimination}`,
  ].join("\n");

  return [
    "Spørsmål",
    microLesson.question_focus,
    "",
    "Faglig forklaring",
    microLesson.concept,
    "",
    "Hvorfor riktig svar er riktig",
    microLesson.why_correct,
    "",
    "Praktisk montørperspektiv",
    microLesson.practical,
    "",
    "⚠️ Typisk eksamensfelle",
    microLesson.exam_trap,
    "",
    microLesson.options_section_title,
    optionsBlock,
    "",
    "Huskeregel",
    microLesson.rule,
    "",
    "Hvordan tenke på prøven",
    examBlock,
    "",
    "Teorikobling",
    `${microLesson.theory.lesson_title} (${microLesson.theory.lesson_slug})`,
    microLesson.theory.theory_ref,
  ].join("\n");
}
