export type LessonSectionKey =
  | "exam_relevance"
  | "key_takeaways"
  | "how_it_works"
  | "real_world_scenario"
  | "exam_trap"
  | "common_mistakes"
  | "remember";

export type LessonBlock =
  | { type: "paragraph"; text: string }
  | { type: "bullet_list"; items: string[] }
  | {
      type: "callout";
      variant?: "warning" | "tip" | "info";
      title: string;
      text: string;
    }
  | {
      type: "media";
      asset_id: string;
      caption?: string;
      alt?: string;
    };

export type LessonSection = {
  key: LessonSectionKey;
  title: string;
  blocks: LessonBlock[];
};

export type LessonDocument = {
  schema_version: string;
  locale: string;
  sections: LessonSection[];
};

export const SECTION_ICONS: Record<LessonSectionKey, string> = {
  exam_relevance: "🎯",
  key_takeaways: "✓",
  how_it_works: "⚡",
  real_world_scenario: "🏠",
  exam_trap: "⚠️",
  common_mistakes: "✗",
  remember: "💡",
};
