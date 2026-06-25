/** Phase 2 NEK 400 — micro-lesson payloads for DB seed (v2 content, v1.0.0 versions) */

import { EXPLANATIONS } from "./quiz_explanations_nek400_data.mjs";
import { applyV2Patches } from "./nek400_explanation_v2_utils.mjs";

export const CONTENT_VERSION = "1.0.0";
export const EXPLANATION_VERSION = "1.0.0";
export const MODULE_SLUG = "nek-400-normer";

export const LESSON_META = {
  "nek-400-normer/fel-nek-forhold": {
    title: "FEL og NEK 400 — forhold og hierarki",
    theory: "THEORY_NEK400_PHASE2.md § L1",
  },
  "nek-400-normer/nek-struktur": {
    title: "NEK 400 — struktur og kapitteloversikt",
    theory: "THEORY_NEK400_PHASE2.md § L2",
  },
  "nek-400-normer/normkrav-praksis": {
    title: "Normkrav i praksis — hva er obligatorisk?",
    theory: "THEORY_NEK400_PHASE2.md § L3",
  },
  "nek-400-normer/tabelloppslag-iz": {
    title: "Tabelloppslag — strømtålighet Iz (intro)",
    theory: "THEORY_NEK400_PHASE2.md § L4",
  },
  "nek-400-normer/forlegning-faktorer": {
    title: "Forlegning og derating (intro)",
    theory: "THEORY_NEK400_PHASE2.md § L5",
  },
  "nek-400-normer/nek-eksamen": {
    title: "NEK 400 på teoriprøven — typiske oppgavetyper",
    theory: "THEORY_NEK400_PHASE2.md § L6",
  },
};

/**
 * @param {object} q Parsed question { id, question, opts, correct, lesson, km, shortExplanation? }
 */
export function buildMicroLessonPayload(q) {
  const raw = EXPLANATIONS[q.id];
  if (!raw) throw new Error(`Missing EXPLANATIONS data for ${q.id}`);

  const d = applyV2Patches(q.id, raw, q);
  const lessonMeta = LESSON_META[q.lesson] ?? {
    title: q.lesson,
    theory: "THEORY_NEK400_PHASE2.md",
  };

  const correctText = q.opts[q.correct];
  const wrongOptions = ["A", "B", "C", "D"]
    .filter((letter) => letter !== q.correct)
    .map((letter) => ({
      option_text: q.opts[letter],
      reason: d.wrong?.[letter] ?? "Alternativet svarer ikke på det spørsmålet tester.",
    }));

  const exam = d.examStrategy ?? {};

  const microLesson = {
    correct_answer: correctText,
    why_correct: d.whyCorrect,
    concept: d.concept,
    practical: d.practical,
    exam_trap: d.examTrap.replace(/^⚠️\s*\*\*Typisk eksamensfelle:\*\*\s*/, ""),
    wrong_options: wrongOptions,
    rule: d.rule,
    exam_strategy: {
      look_for: exam.lookFor ?? "",
      keywords: exam.keywords ?? "",
      traps: exam.traps ?? "",
      elimination: exam.elimination ?? "",
    },
    theory: {
      lesson_slug: q.lesson,
      lesson_title: lessonMeta.title,
      theory_ref: lessonMeta.theory,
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
    "Hvorfor de andre svarene er feil",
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
