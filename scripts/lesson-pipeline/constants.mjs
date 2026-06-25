/** @typedef {"exam_relevance"|"key_takeaways"|"how_it_works"|"real_world_scenario"|"exam_trap"|"common_mistakes"|"remember"} SectionKey */

export const SCHEMA_VERSION = "2.0";
export const BEFARING_SCHEMA_VERSION = "3.0";

export const BEFARING_CASE_MIN = 1;
export const BEFARING_CASE_MAX = 3;
export const BEFARING_TAKEAWAY_MIN = 2;
export const BEFARING_TAKEAWAY_MAX = 5;
export const BEFARING_TOTAL_WORD_MIN = 150;
export const BEFARING_TOTAL_WORD_MAX = 350;

/** @type {readonly SectionKey[]} */
export const SECTION_KEYS = [
  "exam_relevance",
  "key_takeaways",
  "how_it_works",
  "real_world_scenario",
  "exam_trap",
  "common_mistakes",
  "remember",
];

/** @type {Record<SectionKey, string>} */
export const SECTION_TITLES = {
  exam_relevance: "Hvorfor dette kommer på eksamen",
  key_takeaways: "Det viktigste du må kunne",
  how_it_works: "Slik fungerer det",
  real_world_scenario: "Scenario fra virkeligheten",
  exam_trap: "Vanlig eksamensfelle",
  common_mistakes: "Vanlige feil",
  remember: "Husk dette",
};

/** @type {Record<SectionKey, number>} Max words per section (V2) */
export const SECTION_WORD_LIMITS = {
  exam_relevance: 45,
  key_takeaways: 65,
  how_it_works: 90,
  real_world_scenario: 100,
  exam_trap: 60,
  common_mistakes: 55,
  remember: 40,
};

export const TOTAL_WORD_MIN = 300;
export const TOTAL_WORD_MAX = 500;

export const FORBIDDEN_PATTERNS = [
  { id: "markdown_heading", pattern: /^#{1,6}\s/m, message: "Markdown overskrift (##)" },
  { id: "markdown_bold", pattern: /\*\*/, message: "Markdown fet skrift (**)" },
  { id: "markdown_table", pattern: /\|.+\|/, message: "Markdown tabell (|)" },
  { id: "markdown_blockquote", pattern: /^>\s/m, message: "Markdown blockquote (>)" },
  { id: "markdown_code", pattern: /`[^`]+`/, message: "Markdown kode (`)" },
  { id: "competence_code", pattern: /\bK(?:0[1-9]|1[0-5])\b/, message: "Kompetansekode (K01–K15)" },
  { id: "competence_word", pattern: /kompetansemål/i, message: "Ord «kompetansemål»" },
  { id: "module_boundary", pattern: /hører til .+modul/i, message: "Modulgrense" },
  { id: "phase_ref", pattern: /\bPhase\s*[12]\b/i, message: "Phase-referanse" },
  { id: "theory_ref", pattern: /THEORY_/i, message: "THEORY_-referanse" },
  { id: "seed_ref", pattern: /\bseed\b/i, message: "Seed-referanse" },
  {
    id: "doc_language",
    pattern: /i henhold til|kandidaten skal|demonstrere forståelse/i,
    message: "Dokumentasjonsspråk",
  },
  { id: "paragraph_ref", pattern: /§\s*\d/, message: "§-henvisning" },
];

export const BLOCK_TYPES = new Set(["paragraph", "bullet_list", "callout", "media"]);
export const CALLOUT_VARIANTS = new Set(["warning", "tip", "info"]);
