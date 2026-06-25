/** Phase 2 Kretsskjemaer — micro-lesson payloads for DB seed */

import fs from "fs";
import path from "path";
import { fileURLToPath } from "url";
import { buildWrongOptions, parseExplanationsV1 } from "./parse_explanations_kretsskjema_v1.mjs";

const ROOT = path.resolve(path.dirname(fileURLToPath(import.meta.url)), "..");
const EXPLANATIONS_PATH = path.join(ROOT, "docs", "QUIZ_EXPLANATIONS_KRETSSKJEMA_V1.md");

export const CONTENT_VERSION = "1.0.1";
export const EXPLANATION_VERSION = "1.0.0";
export const MODULE_SLUG = "kretsskjemaer-symboler";

export const LESSON_META = {
  "kretsskjemaer-symboler/enlinjeskjema": {
    title: "Enlinjeskjema",
    theory: "THEORY_KRETSSKJEMA_PHASE2.md § L1",
  },
  "kretsskjemaer-symboler/kursfortegnelse-dokumentasjon": {
    title: "Kursfortegnelse og dokumentasjon",
    theory: "THEORY_KRETSSKJEMA_PHASE2.md § L2",
  },
  "kretsskjemaer-symboler/elektriske-symboler": {
    title: "Elektriske symboler",
    theory: "THEORY_KRETSSKJEMA_PHASE2.md § L3",
  },
  "kretsskjemaer-symboler/styrestromsskjema": {
    title: "Styrestrømsskjema",
    theory: "THEORY_KRETSSKJEMA_PHASE2.md § L4",
  },
  "kretsskjemaer-symboler/feilsoking-skjema": {
    title: "Feilsøking ved hjelp av skjema",
    theory: "THEORY_KRETSSKJEMA_PHASE2.md § L5",
  },
  "kretsskjemaer-symboler/tegning-eksamen": {
    title: "Eksamensoppgaver og typiske feil",
    theory: "THEORY_KRETSSKJEMA_PHASE2.md § L6",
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

  const correctText = q.opts[q.correct];
  const wrongOptions = buildWrongOptions(q, raw);
  const exam = raw.examStrategy ?? {};
  const inverted = /hvilken.*feil|hører IKKE hjemme|hører ikke hjemme|annen modul/i.test(q.question);
  const wrongSectionTitle =
    raw.section6Title ??
    (inverted
      ? "Hvorfor du ikke velger de andre (korrekte påstander er ikke oppgavens svar)"
      : "Hvorfor de andre svarene er feil");

  const microLesson = {
    correct_answer: correctText,
    why_correct: raw.whyCorrect,
    concept: raw.concept,
    practical: raw.practical,
    exam_trap: raw.examTrap,
    wrong_section_title: wrongSectionTitle,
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
    "Hvorfor riktig svar er riktig",
    microLesson.why_correct,
    "",
    "Hva konseptet betyr",
    microLesson.concept,
    "",
    "Praktisk eksempel fra elektrikerfaget",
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
    "Hvordan tenke på teoriprøven",
    examBlock,
    "",
    "Teorikobling",
    `${microLesson.theory.lesson_title} (${microLesson.theory.lesson_slug})`,
    microLesson.theory.theory_ref,
  ].join("\n");
}
