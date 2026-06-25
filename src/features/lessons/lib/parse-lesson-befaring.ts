import type { Json } from "@/infrastructure/supabase/types/database.types";

import type {
  LessonAssignment,
  LessonBefaring,
  LessonExamTrap,
} from "../types/lesson-befaring.types";
import type { LessonDocument } from "../types/lesson-document.types";

function isRecord(value: unknown): value is Record<string, unknown> {
  return typeof value === "object" && value !== null && !Array.isArray(value);
}

function parseExamTrap(value: unknown): LessonExamTrap | undefined {
  if (!isRecord(value)) return undefined;
  if (typeof value.title !== "string" || typeof value.text !== "string") return undefined;
  if (!value.title.trim() || !value.text.trim()) return undefined;
  return { title: value.title.trim(), text: value.text.trim() };
}

function parseAssignment(value: unknown): LessonAssignment | null {
  if (!isRecord(value) || typeof value.situation !== "string" || typeof value.montor_says !== "string") {
    return null;
  }
  if (!value.situation.trim() || !value.montor_says.trim()) return null;

  return {
    tag: typeof value.tag === "string" ? value.tag.trim() : undefined,
    quiz_ref:
      typeof value.quiz_ref === "string" && value.quiz_ref.trim()
        ? value.quiz_ref.trim()
        : undefined,
    compact: value.compact === true,
    situation: value.situation.trim(),
    learner_prompt:
      typeof value.learner_prompt === "string" && value.learner_prompt.trim()
        ? value.learner_prompt.trim()
        : undefined,
    wrong_thought:
      typeof value.wrong_thought === "string" && value.wrong_thought.trim()
        ? value.wrong_thought.trim()
        : undefined,
    montor_says: value.montor_says.trim(),
    exam_trap: parseExamTrap(value.exam_trap),
  };
}

function parseNativeBefaring(value: Record<string, unknown>): LessonBefaring | null {
  if (!Array.isArray(value.cases)) return null;

  const cases = value.cases
    .map(parseAssignment)
    .filter((item): item is LessonAssignment => item !== null);

  if (cases.length === 0) return null;

  const takeaway = Array.isArray(value.takeaway)
    ? value.takeaway
        .filter((item): item is string => typeof item === "string" && item.trim().length > 0)
        .map((s) => s.trim())
    : [];

  if (takeaway.length === 0) return null;

  return {
    schema_version: typeof value.schema_version === "string" ? value.schema_version : "3.0",
    locale: typeof value.locale === "string" ? value.locale : "nb-NO",
    hook: typeof value.hook === "string" && value.hook.trim() ? value.hook.trim() : undefined,
    cases,
    takeaway,
  };
}

function getSectionText(document: LessonDocument, key: string): string[] {
  const section = document.sections.find((item) => item.key === key);
  if (!section) return [];

  return section.blocks.flatMap((block) => {
    if (block.type === "paragraph") return [block.text];
    if (block.type === "bullet_list") return block.items;
    if (block.type === "callout") return [block.title, block.text];
    return [];
  });
}

function getCallouts(document: LessonDocument, key: string): LessonExamTrap[] {
  const section = document.sections.find((item) => item.key === key);
  if (!section) return [];

  return section.blocks.flatMap((block) => {
    if (block.type !== "callout") return [];
    return [{ title: block.title, text: block.text }];
  });
}

function beforeArrow(text: string): string {
  const idx = text.indexOf("→");
  return (idx >= 0 ? text.slice(0, idx) : text).replace(/^•\s*/, "").trim();
}

/** Maps legacy 7-section pilot content to Befaring (varmeprinsipper only). */
export function mapVarmeprinsipperSectionsToBefaring(document: LessonDocument): LessonBefaring | null {
  const scenarioBlocks =
    document.sections.find((s) => s.key === "real_world_scenario")?.blocks ?? [];
  const scenarioParas = scenarioBlocks
    .filter((b) => b.type === "paragraph")
    .map((b) => b.text);

  const mistakes = getSectionText(document, "common_mistakes");
  const callouts = getCallouts(document, "exam_trap");
  const remember = getSectionText(document, "remember");
  const hook = getSectionText(document, "exam_relevance")[0];
  const howItWorks = getSectionText(document, "how_it_works");

  if (scenarioParas.length < 2 || remember.length === 0) return null;

  const cases: LessonAssignment[] = [
    {
      tag: "Stue · panelovn",
      situation:
        "«2000 W panelovn midt i stua, full effekt — men jeg fryser ved vinduet.»",
      wrong_thought: mistakes[0] ? beforeArrow(mistakes[0]) : "«Da trenger du større ovn.»",
      montor_says:
        scenarioParas[1] ??
        "Ovnen varmer lufta, men vinduet slipper varme fortere ut. Større ovn alene hjelper ikke.",
      exam_trap: callouts[0],
    },
    {
      tag: "Gulvvarme vs panelovn",
      situation: "«Hvorfor føles gulvvarme annerledes enn panelovn?»",
      montor_says:
        howItWorks[0] ??
        "Gulvvarme varmer gjennom gulv og flis — ledning. Panelovn varmer lufta — konveksjon.",
      exam_trap: callouts[1],
    },
    {
      tag: "Varmetap",
      compact: true,
      situation: "Dør eller vindu står åpent. Panelovn på full effekt.",
      montor_says:
        remember.find((line) => line.toLowerCase().includes("vindu")) ??
        "Steng dør og vindu før du skrur opp mer — ellers kaster du varme rett ut.",
    },
  ];

  return {
    schema_version: "3.0",
    locale: document.locale,
    hook,
    cases,
    takeaway: remember,
  };
}

export function parseLessonBefaring(
  value: Json | null | undefined,
  lessonSlug?: string,
  legacyDocument?: LessonDocument | null,
): LessonBefaring | null {
  if (isRecord(value)) {
    if (value.format === "befaring" || Array.isArray(value.cases)) {
      const native = parseNativeBefaring(value);
      if (native) return native;
    }
  }

  if (lessonSlug === "varmeprinsipper" && legacyDocument) {
    return mapVarmeprinsipperSectionsToBefaring(legacyDocument);
  }

  return null;
}
