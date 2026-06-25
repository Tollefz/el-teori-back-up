/** Sprint H — build micro-lesson payloads for DB seed (v3 pedagogical content) */

import { DEEP } from "./quiz_explanations_v3_data.mjs";

export const CONTENT_VERSION = "3.0.0";
export const EXPLANATION_VERSION = "3.0.0";

export const LESSON_META = {
  "grunnleggende-elektrisitet/elektriske-storrelser": {
    title: "Elektriske størrelser og enheter",
    theory: "THEORY_EXPANDED_PHASE1_BATCH2.md § elektriske-storrelser",
  },
  "grunnleggende-elektrisitet/ohms-lov": {
    title: "Ohms lov",
    theory: "THEORY_EXPANDED_PHASE1.md § ohms-lov",
  },
  "grunnleggende-elektrisitet/effekt-energi": {
    title: "Effekt og energi",
    theory: "THEORY_EXPANDED_PHASE1.md § effekt-energi",
  },
  "grunnleggende-elektrisitet/serie-parallell": {
    title: "Seriekobling og parallellkobling",
    theory: "Leksjon serie-parallell",
  },
  "grunnleggende-elektrisitet/kretsskjema-grunnlag": {
    title: "Grunnleggende kretsskjemaer",
    theory: "Leksjon kretsskjema-grunnlag",
  },
  "sikkerhet/risikovurdering": {
    title: "Risikovurdering",
    theory: "THEORY_EXPANDED_PHASE1_BATCH2.md § risikovurdering",
  },
  "sikkerhet/arbeid-ved-spenning": {
    title: "Arbeid ved spenning vs. spenningsløst",
    theory: "FSE + leksjon arbeid-ved-spenning",
  },
  "sikkerhet/internkontroll-hms": {
    title: "Internkontroll og HMS",
    theory: "THEORY_EXPANDED_PHASE1.md § internkontroll-hms",
  },
  "sikkerhet/verneutstyr": {
    title: "Personlig verneutstyr",
    theory: "Leksjon verneutstyr",
  },
  "sikkerhet/forstehjelp-strom": {
    title: "Førstehjelp ved strømgjennomgang",
    theory: "Leksjon forstehjelp-strom",
  },
  "fel-forskrifter/fel-innledning": {
    title: "FEL — virkeområde og definisjoner",
    theory: "THEORY_EXPANDED_PHASE1_BATCH2.md § fel-innledning",
  },
  "fel-forskrifter/beskyttelse-sjokk": {
    title: "Beskyttelse mot elektrisk sjokk",
    theory: "THEORY_EXPANDED_PHASE1.md § beskyttelse-sjokk",
  },
  "fel-forskrifter/overstrom-beskyttelse": {
    title: "Overstrømsbeskyttelse",
    theory: "THEORY_EXPANDED_PHASE1.md § overstrom-beskyttelse",
  },
  "fel-forskrifter/jordfeil-rcd": {
    title: "Jordfeil og RCD",
    theory: "THEORY_EXPANDED_PHASE1.md § jordfeil-rcd",
  },
  "fel-forskrifter/rom-soner-ip": {
    title: "Rom, soner og IP-grad",
    theory: "THEORY_EXPANDED_PHASE1.md § rom-soner-ip",
  },
  "maleteknikk/maleinstrumenter": {
    title: "Måleinstrumenter og valg",
    theory: "THEORY_EXPANDED_PHASE1_BATCH2.md § maleinstrumenter",
  },
  "maleteknikk/male-spenning-strom": {
    title: "Måling av spenning og strøm",
    theory: "Leksjon male-spenning-strom",
  },
  "maleteknikk/isolasjonsmotstand": {
    title: "Isolasjonsmotstand",
    theory: "THEORY_EXPANDED_PHASE1_BATCH2.md § isolasjonsmotstand",
  },
  "maleteknikk/jordingsmotstand": {
    title: "Jordingsmotstand",
    theory: "Leksjon jordingsmotstand",
  },
  "maleteknikk/sikker-maling": {
    title: "Sikker måleteknikk",
    theory: "Leksjon sikker-maling + FSE",
  },
  "installasjon/fordelingstavle": {
    title: "Fordelingstavle og oppbygging",
    theory: "Leksjon fordelingstavle",
  },
  "installasjon/inntak-kurser": {
    title: "Inntak og kurser",
    theory: "THEORY_EXPANDED_PHASE1_BATCH2.md § inntak-kurser",
  },
  "installasjon/jording-potential": {
    title: "Jording og potentialutjevning",
    theory: "THEORY_EXPANDED_PHASE1.md § jording-potential",
  },
  "installasjon/kabel-dimensjonering": {
    title: "Kabel og dimensjonering (grunnlag)",
    theory: "THEORY_EXPANDED_PHASE1.md § kabel-dimensjonering",
  },
  "installasjon/vern-selektivitet": {
    title: "Vern og selektivitet (intro)",
    theory: "THEORY_EXPANDED_PHASE1.md § vern-selektivitet",
  },
};

const OPTION_KEYS = { A: "a", B: "b", C: "c", D: "d" };

/**
 * @param {number} questionNum 1–100 global Phase 1 index
 * @param {object} item QUIZ_BANK item
 * @param {string} moduleSlug
 * @param {string} lessonSlug
 */
export function buildMicroLessonPayload(questionNum, item, moduleSlug, lessonSlug) {
  const deep = DEEP[questionNum];
  if (!deep) {
    throw new Error(`Missing DEEP entry for question ${questionNum}`);
  }

  const lessonKey = `${moduleSlug}/${lessonSlug}`;
  const lessonMeta = LESSON_META[lessonKey] ?? {
    title: lessonSlug,
    theory: `Leksjon ${lessonSlug}`,
  };

  const correctLetter = item.correct;
  const correctKey = OPTION_KEYS[correctLetter];
  const correctAnswer = item[correctKey];

  const wrongOptions = ["A", "B", "C", "D"]
    .filter((letter) => letter !== correctLetter)
    .map((letter) => ({
      option_text: item[OPTION_KEYS[letter]],
      reason: deep.wrong?.[letter] ?? "",
    }));

  const microLesson = {
    correct_answer: correctAnswer,
    why_correct: deep.whyCorrect,
    concept: deep.concept,
    practical: deep.practical,
    exam_trap: deep.examTrap,
    wrong_options: wrongOptions,
    rule: deep.rule,
    theory: {
      lesson_slug: lessonKey,
      lesson_title: lessonMeta.title,
      theory_ref: lessonMeta.theory,
      competence_ref: item.km,
    },
  };

  const explanationText = formatExplanationPlainText(microLesson);

  return { microLesson, explanationText };
}

function stripExamTrapPrefix(text) {
  return text.replace(/^⚠️\s*\*\*Typisk eksamensfelle:\*\*\s*/, "");
}

export function formatExplanationPlainText(microLesson) {
  const wrongBlock = microLesson.wrong_options
    .map((w) => `• ${w.option_text} — ${w.reason}`)
    .join("\n");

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
    stripExamTrapPrefix(microLesson.exam_trap),
    "",
    "Hvorfor de andre svarene er feil",
    wrongBlock,
    "",
    "Huskeregel",
    microLesson.rule,
    "",
    "Teorikobling",
    `${microLesson.theory.lesson_title} (${microLesson.theory.lesson_slug})`,
    microLesson.theory.theory_ref,
  ].join("\n");
}
