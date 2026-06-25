import type { MicroLesson, MicroLessonWrongOption } from "@/features/quiz/types";

function asString(value: unknown): string {
  return typeof value === "string" ? value : "";
}

function parseWrongOptions(value: unknown): MicroLessonWrongOption[] {
  if (!Array.isArray(value)) return [];

  return value
    .map((entry) => {
      if (!entry || typeof entry !== "object") return null;
      const row = entry as Record<string, unknown>;
      const optionText = asString(row.option_text);
      const reason = asString(row.reason);
      if (!optionText && !reason) return null;
      return { optionText, reason };
    })
    .filter((item): item is MicroLessonWrongOption => item !== null);
}

function mapMicroLessonRecord(ml: Record<string, unknown>): MicroLesson | null {
  const theoryRaw =
    ml.theory && typeof ml.theory === "object"
      ? (ml.theory as Record<string, unknown>)
      : {};

  const correctAnswer = asString(ml.correct_answer);
  const whyCorrect = asString(ml.why_correct);

  if (!correctAnswer && !whyCorrect) return null;

  return {
    correctAnswer,
    whyCorrect,
    concept: asString(ml.concept),
    practical: asString(ml.practical),
    examTrap: asString(ml.exam_trap),
    wrongOptions: parseWrongOptions(ml.wrong_options),
    rule: asString(ml.rule),
    theory: {
      lessonSlug: asString(theoryRaw.lesson_slug),
      lessonTitle: asString(theoryRaw.lesson_title),
      theoryRef: asString(theoryRaw.theory_ref),
      competenceRef: asString(theoryRaw.competence_ref),
    },
  };
}

export function parseMicroLesson(metadata: unknown): MicroLesson | null {
  if (!metadata || typeof metadata !== "object") return null;

  const root = metadata as Record<string, unknown>;
  const raw = root.micro_lesson;

  if (!raw || typeof raw !== "object") return null;

  return mapMicroLessonRecord(raw as Record<string, unknown>);
}

const EXPLANATION_SECTIONS = [
  { field: "whyCorrect", title: "Hvorfor riktig svar er riktig" },
  { field: "concept", title: "Hva konseptet betyr" },
  { field: "practical", title: "Praktisk eksempel fra elektrikerfaget" },
  { field: "examTrap", title: "⚠️ Typisk eksamensfelle", fallbackTitle: "Typisk eksamensfelle" },
  { field: "wrongOptions", title: "Hvorfor de andre svarene er feil" },
  { field: "rule", title: "Huskeregel" },
  { field: "theory", title: "Teorikobling" },
] as const;

function extractSection(text: string, title: string, nextTitles: string[]): string {
  const start = text.indexOf(title);
  if (start === -1) return "";

  const contentStart = start + title.length;
  let contentEnd = text.length;

  for (const next of nextTitles) {
    const nextIndex = text.indexOf(next, contentStart);
    if (nextIndex !== -1 && nextIndex < contentEnd) {
      contentEnd = nextIndex;
    }
  }

  return text.slice(contentStart, contentEnd).trim();
}

function parseWrongOptionsFromText(block: string): MicroLessonWrongOption[] {
  return block
    .split(/\r?\n/)
    .map((line) => line.trim())
    .filter((line) => line.startsWith("•"))
    .map((line) => {
      const body = line.replace(/^•\s*/, "");
      const splitIndex = body.indexOf(" — ");
      if (splitIndex === -1) {
        return { optionText: body, reason: "" };
      }
      return {
        optionText: body.slice(0, splitIndex).trim(),
        reason: body.slice(splitIndex + 3).trim(),
      };
    })
    .filter((item) => item.optionText || item.reason);
}

/** Fallback when metadata.micro_lesson is missing but explanation has Sprint F section headers */
export function parseMicroLessonFromExplanationText(
  explanation: string,
): MicroLesson | null {
  if (!explanation.includes("Hvorfor riktig svar er riktig")) return null;

  const correctMatch = explanation.match(/^Riktig svar:\s*(.+)$/m);
  const correctAnswer = correctMatch?.[1]?.trim() ?? "";
  const sectionTitles = EXPLANATION_SECTIONS.map((section) => section.title);

  const sections = Object.fromEntries(
    EXPLANATION_SECTIONS.map((section, index) => {
      const nextTitles = sectionTitles.slice(index + 1);
      let content = extractSection(explanation, section.title, nextTitles);
      if (!content && "fallbackTitle" in section && section.fallbackTitle) {
        content = extractSection(explanation, section.fallbackTitle, nextTitles);
      }
      return [section.field, content];
    }),
  ) as Record<(typeof EXPLANATION_SECTIONS)[number]["field"], string>;

  const whyCorrect = sections.whyCorrect ?? "";
  if (!correctAnswer && !whyCorrect) return null;

  const theoryLines = (sections.theory ?? "")
    .split(/\r?\n/)
    .map((line) => line.trim())
    .filter(Boolean);

  const lessonLine = theoryLines[0] ?? "";
  const lessonMatch = lessonLine.match(/^(.+?)\s*\(([^)]+)\)\s*$/);

  return {
    correctAnswer,
    whyCorrect,
    concept: sections.concept ?? "",
    practical: sections.practical ?? "",
    examTrap: sections.examTrap ?? "",
    wrongOptions: parseWrongOptionsFromText(sections.wrongOptions ?? ""),
    rule: sections.rule ?? "",
    theory: {
      lessonTitle: lessonMatch?.[1]?.trim() ?? lessonLine,
      lessonSlug: lessonMatch?.[2]?.trim() ?? "",
      theoryRef: theoryLines[1] ?? "",
      competenceRef: "",
    },
  };
}

/** Prefer structured metadata; fall back to Sprint F plain-text explanation */
export function resolveMicroLesson(
  metadata: unknown,
  explanation: string | null,
): MicroLesson | null {
  const fromMetadata = parseMicroLesson(metadata);
  if (fromMetadata) return fromMetadata;
  if (!explanation) return null;
  return parseMicroLessonFromExplanationText(explanation);
}

/** Strip simple markdown bold markers for plain Text rendering */
export function stripSimpleMarkdown(text: string): string {
  return text.replace(/\*\*/g, "");
}
