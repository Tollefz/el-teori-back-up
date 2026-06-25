import type { Json } from "@/infrastructure/supabase/types/database.types";

import type {
  LessonBlock,
  LessonDocument,
  LessonSection,
  LessonSectionKey,
} from "../types/lesson-document.types";

const SECTION_KEYS = new Set<LessonSectionKey>([
  "exam_relevance",
  "key_takeaways",
  "how_it_works",
  "real_world_scenario",
  "exam_trap",
  "common_mistakes",
  "remember",
]);

function isRecord(value: unknown): value is Record<string, unknown> {
  return typeof value === "object" && value !== null && !Array.isArray(value);
}

function parseBlock(value: unknown): LessonBlock | null {
  if (!isRecord(value) || typeof value.type !== "string") return null;

  if (value.type === "paragraph" && typeof value.text === "string") {
    return { type: "paragraph", text: value.text };
  }

  if (value.type === "bullet_list" && Array.isArray(value.items)) {
    const items = value.items.filter((item): item is string => typeof item === "string");
    if (items.length === 0) return null;
    return { type: "bullet_list", items };
  }

  if (
    value.type === "callout" &&
    typeof value.title === "string" &&
    typeof value.text === "string"
  ) {
    const variant =
      value.variant === "warning" || value.variant === "tip" || value.variant === "info"
        ? value.variant
        : undefined;
    return { type: "callout", variant, title: value.title, text: value.text };
  }

  if (value.type === "media" && typeof value.asset_id === "string") {
    return {
      type: "media",
      asset_id: value.asset_id,
      caption: typeof value.caption === "string" ? value.caption : undefined,
      alt: typeof value.alt === "string" ? value.alt : undefined,
    };
  }

  return null;
}

function parseSection(value: unknown): LessonSection | null {
  if (!isRecord(value) || typeof value.key !== "string" || typeof value.title !== "string") {
    return null;
  }

  if (!SECTION_KEYS.has(value.key as LessonSectionKey)) return null;
  if (!Array.isArray(value.blocks)) return null;

  const blocks = value.blocks
    .map(parseBlock)
    .filter((block): block is LessonBlock => block !== null);

  if (blocks.length === 0) return null;

  return {
    key: value.key as LessonSectionKey,
    title: value.title,
    blocks,
  };
}

export function parseLessonDocument(value: Json | null | undefined): LessonDocument | null {
  if (!isRecord(value) || !Array.isArray(value.sections)) return null;

  const sections = value.sections
    .map(parseSection)
    .filter((section): section is LessonSection => section !== null);

  if (sections.length === 0) return null;

  return {
    schema_version: typeof value.schema_version === "string" ? value.schema_version : "2.0",
    locale: typeof value.locale === "string" ? value.locale : "nb-NO",
    sections,
  };
}

export function extractKeyTakeaways(document: LessonDocument): string[] {
  const section = document.sections.find((item) => item.key === "key_takeaways");
  if (!section) return [];

  return section.blocks.flatMap((block) =>
    block.type === "bullet_list" ? block.items : [],
  );
}
