/** Phase 2 Vern — micro-lesson payloads for DB seed */

import { EXPLANATIONS } from "./quiz_explanations_vern_data.mjs";

export const CONTENT_VERSION = "1.0.0";
export const EXPLANATION_VERSION = "1.0.0";
export const MODULE_SLUG = "vern-selektivitet";

export const LESSON_META = {
  "vern-selektivitet/vern-typer": {
    title: "Overstrømsvern — typer og karakteristikker",
    theory: "THEORY_VERN_PHASE2.md § L1",
  },
  "vern-selektivitet/vern-koordinering": {
    title: "Koordinering In, Iz og Ib",
    theory: "THEORY_VERN_PHASE2.md § L2",
  },
  "vern-selektivitet/selektivitet-grunnlag": {
    title: "Selektivitet — grunnprinsipp",
    theory: "THEORY_VERN_PHASE2.md § L3",
  },
  "vern-selektivitet/selektivitet-rcd": {
    title: "Selektivitet mellom RCD-er",
    theory: "THEORY_VERN_PHASE2.md § L4",
  },
  "vern-selektivitet/hoved-gruppe": {
    title: "Hovedvern vs. gruppevern",
    theory: "THEORY_VERN_PHASE2.md § L5",
  },
  "vern-selektivitet/vern-feil": {
    title: "Feil vernvalg — konsekvenser og eksamen",
    theory: "THEORY_VERN_PHASE2.md § L6",
  },
};

/**
 * @param {object} q Parsed question { id, question, opts, correct, lesson, km }
 */
export function buildMicroLessonPayload(q) {
  const raw = EXPLANATIONS[q.id];
  if (!raw) throw new Error(`Missing EXPLANATIONS data for ${q.id}`);

  const lessonMeta = LESSON_META[q.lesson] ?? {
    title: q.lesson,
    theory: "THEORY_VERN_PHASE2.md",
  };

  const correctText = q.opts[q.correct];
  const wrongOptions = ["A", "B", "C", "D"]
    .filter((letter) => letter !== q.correct)
    .map((letter) => ({
      option_text: q.opts[letter],
      reason: raw.wrong?.[letter] ?? "Alternativet svarer ikke på det spørsmålet tester.",
    }));

  const exam = raw.examStrategy ?? {};
  const wrongSectionTitle = raw.section6Title ?? "Hvorfor de andre svarene er feil";

  const microLesson = {
    correct_answer: correctText,
    why_correct: raw.whyCorrect,
    concept: raw.concept,
    practical: raw.practical,
    exam_trap: raw.examTrap.replace(/^⚠️\s*\*\*Typisk eksamensfelle:\*\*\s*/, ""),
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
