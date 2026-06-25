import crypto from "crypto";
import fs from "fs";
import path from "path";

import {
  BEFARING_CASE_MAX,
  BEFARING_CASE_MIN,
  BEFARING_SCHEMA_VERSION,
  BEFARING_TAKEAWAY_MAX,
  BEFARING_TAKEAWAY_MIN,
  BEFARING_TOTAL_WORD_MAX,
  BEFARING_TOTAL_WORD_MIN,
  BLOCK_TYPES,
  CALLOUT_VARIANTS,
  FORBIDDEN_PATTERNS,
  SCHEMA_VERSION,
  SECTION_KEYS,
  SECTION_TITLES,
  SECTION_WORD_LIMITS,
  TOTAL_WORD_MAX,
  TOTAL_WORD_MIN,
} from "./constants.mjs";

/**
 * @param {string} text
 */
export function countWords(text) {
  return text
    .trim()
    .split(/\s+/)
    .filter(Boolean).length;
}

/**
 * @param {unknown} blocks
 * @returns {string[]}
 */
export function extractBlockTexts(blocks) {
  if (!Array.isArray(blocks)) return [];

  /** @type {string[]} */
  const texts = [];

  for (const block of blocks) {
    if (!block || typeof block !== "object") continue;

    if (block.type === "paragraph" && typeof block.text === "string") {
      texts.push(block.text);
    }

    if (block.type === "bullet_list" && Array.isArray(block.items)) {
      for (const item of block.items) {
        if (typeof item === "string") texts.push(item);
      }
    }

    if (block.type === "callout") {
      if (typeof block.title === "string") texts.push(block.title);
      if (typeof block.text === "string") texts.push(block.text);
    }

    if (block.type === "media") {
      if (typeof block.caption === "string") texts.push(block.caption);
      if (typeof block.alt === "string") texts.push(block.alt);
    }
  }

  return texts;
}

/**
 * @param {import("./constants.mjs").SectionKey} key
 * @param {unknown} blocks
 */
export function sectionWordCount(key, blocks) {
  return extractBlockTexts(blocks).reduce((sum, text) => sum + countWords(text), 0);
}

/**
 * @param {unknown} document
 */
export function buildSearchText(document) {
  if (!document || typeof document !== "object") {
    return "";
  }

  if (document.format === "befaring" || Array.isArray(document.cases)) {
    return buildSearchTextFromBefaring(document);
  }

  if (!Array.isArray(document.sections)) {
    return "";
  }

  return document.sections
    .flatMap((section) => {
      if (!section || typeof section !== "object") return [];
      const title = typeof section.title === "string" ? section.title : "";
      const body = extractBlockTexts(section.blocks).join(" ");
      return [title, body];
    })
    .filter(Boolean)
    .join("\n")
    .trim();
}

/**
 * @param {unknown} document
 */
function buildSearchTextFromBefaring(document) {
  if (!document || typeof document !== "object") return "";

  /** @type {string[]} */
  const parts = [];

  if (typeof document.hook === "string") parts.push(document.hook);

  if (Array.isArray(document.cases)) {
    for (const item of document.cases) {
      if (!item || typeof item !== "object") continue;
      for (const field of ["tag", "situation", "wrong_thought", "montor_says"]) {
        if (typeof item[field] === "string") parts.push(item[field]);
      }
      if (typeof item.learner_prompt === "string") parts.push(item.learner_prompt);
      if (item.exam_trap && typeof item.exam_trap === "object") {
        if (typeof item.exam_trap.title === "string") parts.push(item.exam_trap.title);
        if (typeof item.exam_trap.text === "string") parts.push(item.exam_trap.text);
      }
    }
  }

  if (Array.isArray(document.takeaway)) {
    for (const item of document.takeaway) {
      if (typeof item === "string") parts.push(item);
    }
  }

  return parts.filter(Boolean).join("\n").trim();
}

/**
 * @param {unknown} document
 */
export function contentHash(document) {
  return crypto.createHash("sha256").update(JSON.stringify(document)).digest("hex");
}

/**
 * @param {string} targetPath
 */
export function loadLessonFile(targetPath) {
  const raw = fs.readFileSync(targetPath, "utf8");
  return JSON.parse(raw);
}

/**
 * @param {string} moduleDir
 */
export function loadModuleMeta(moduleDir) {
  const metaPath = path.join(moduleDir, "module.meta.json");
  if (!fs.existsSync(metaPath)) {
    throw new Error(`Missing module.meta.json in ${moduleDir}`);
  }
  return JSON.parse(fs.readFileSync(metaPath, "utf8"));
}

/**
 * @param {unknown} source
 */
export function validateLessonSource(source) {
  if (!source || typeof source !== "object") {
    return { document: {}, lesson: {}, errors: ["Root must be an object"], warnings: [] };
  }

  if (source.format === "befaring" || source.schema_version === BEFARING_SCHEMA_VERSION) {
    return validateBefaringSource(source);
  }

  return validateSectionLessonSource(source);
}

/**
 * @param {unknown} source
 */
function validateBefaringSource(source) {
  /** @type {string[]} */
  const errors = [];
  /** @type {string[]} */
  const warnings = [];

  if (source.schema_version !== BEFARING_SCHEMA_VERSION) {
    errors.push(
      `schema_version must be "${BEFARING_SCHEMA_VERSION}" (got ${String(source.schema_version)})`,
    );
  }

  if (source.locale !== "nb-NO") {
    errors.push(`locale must be "nb-NO" (got ${String(source.locale)})`);
  }

  if (source.format !== "befaring") {
    errors.push(`format must be "befaring" (got ${String(source.format)})`);
  }

  const lesson = source.lesson;
  if (!lesson || typeof lesson !== "object") {
    errors.push("Missing lesson object");
    return { document: {}, lesson: {}, errors, warnings };
  }

  for (const field of ["slug", "title", "summary"]) {
    if (typeof lesson[field] !== "string" || !lesson[field].trim()) {
      errors.push(`lesson.${field} is required`);
    }
  }

  if (typeof lesson.sort_order !== "number" || lesson.sort_order < 1) {
    errors.push("lesson.sort_order must be a positive number");
  }

  if (
    typeof lesson.estimated_minutes !== "number" ||
    lesson.estimated_minutes < 1 ||
    lesson.estimated_minutes > 10
  ) {
    errors.push("lesson.estimated_minutes must be between 1 and 10");
  }

  if (typeof source.hook === "string" && source.hook.trim()) {
    validateForbiddenText(source.hook, "hook", errors);
  }

  if (!Array.isArray(source.cases)) {
    errors.push("cases must be an array");
    return { document: {}, lesson, errors, warnings };
  }

  if (source.cases.length < BEFARING_CASE_MIN || source.cases.length > BEFARING_CASE_MAX) {
    errors.push(
      `cases must contain ${BEFARING_CASE_MIN}–${BEFARING_CASE_MAX} entries (got ${source.cases.length})`,
    );
  }

  let totalWords = typeof source.hook === "string" ? countWords(source.hook) : 0;

  source.cases.forEach((item, index) => {
    if (!item || typeof item !== "object") {
      errors.push(`cases[${index}] must be an object`);
      return;
    }

    const prefix = `cases[${index}]`;
    const isCompact = item.compact === true;

    for (const field of ["situation", "montor_says"]) {
      if (typeof item[field] !== "string" || !item[field].trim()) {
        errors.push(`${prefix}.${field} is required`);
      } else {
        totalWords += countWords(item[field]);
        validateForbiddenText(item[field], prefix, errors);
      }
    }

    if (typeof item.tag === "string" && item.tag.trim()) {
      totalWords += countWords(item.tag);
    }

    if (typeof item.learner_prompt === "string" && item.learner_prompt.trim()) {
      totalWords += countWords(item.learner_prompt);
      validateForbiddenText(item.learner_prompt, prefix, errors);
    }

    if (!isCompact) {
      if (typeof item.wrong_thought !== "string" || !item.wrong_thought.trim()) {
        errors.push(`${prefix}.wrong_thought is required unless compact is true`);
      } else {
        totalWords += countWords(item.wrong_thought);
        validateForbiddenText(item.wrong_thought, prefix, errors);
      }

      if (!item.exam_trap || typeof item.exam_trap !== "object") {
        errors.push(`${prefix}.exam_trap is required unless compact is true`);
      } else {
        if (typeof item.exam_trap.title !== "string" || !item.exam_trap.title.trim()) {
          errors.push(`${prefix}.exam_trap.title is required`);
        } else {
          totalWords += countWords(item.exam_trap.title);
          validateForbiddenText(item.exam_trap.title, prefix, errors);
        }
        if (typeof item.exam_trap.text !== "string" || !item.exam_trap.text.trim()) {
          errors.push(`${prefix}.exam_trap.text is required`);
        } else {
          totalWords += countWords(item.exam_trap.text);
          validateForbiddenText(item.exam_trap.text, prefix, errors);
        }
      }
    }
  });

  if (!Array.isArray(source.takeaway)) {
    errors.push("takeaway must be an array");
  } else {
    const items = source.takeaway.filter((item) => typeof item === "string" && item.trim());
    if (items.length < BEFARING_TAKEAWAY_MIN || items.length > BEFARING_TAKEAWAY_MAX) {
      errors.push(
        `takeaway must have ${BEFARING_TAKEAWAY_MIN}–${BEFARING_TAKEAWAY_MAX} items (got ${items.length})`,
      );
    }
    for (const item of items) {
      totalWords += countWords(item);
      validateForbiddenText(item, "takeaway", errors);
    }
  }

  if (totalWords < BEFARING_TOTAL_WORD_MIN || totalWords > BEFARING_TOTAL_WORD_MAX) {
    errors.push(
      `Total word count must be ${BEFARING_TOTAL_WORD_MIN}–${BEFARING_TOTAL_WORD_MAX} (got ${totalWords})`,
    );
  }

  const document = {
    schema_version: BEFARING_SCHEMA_VERSION,
    locale: source.locale,
    format: "befaring",
    hook: typeof source.hook === "string" && source.hook.trim() ? source.hook.trim() : undefined,
    cases: source.cases.map((item) => {
      /** @type {Record<string, unknown>} */
      const mapped = {
        situation: item.situation.trim(),
        montor_says: item.montor_says.trim(),
      };
      if (typeof item.tag === "string" && item.tag.trim()) mapped.tag = item.tag.trim();
      if (typeof item.quiz_ref === "string" && item.quiz_ref.trim()) {
        mapped.quiz_ref = item.quiz_ref.trim();
      }
      if (typeof item.learner_prompt === "string" && item.learner_prompt.trim()) {
        mapped.learner_prompt = item.learner_prompt.trim();
      }
      if (item.compact === true) mapped.compact = true;
      if (typeof item.wrong_thought === "string" && item.wrong_thought.trim()) {
        mapped.wrong_thought = item.wrong_thought.trim();
      }
      if (item.exam_trap && typeof item.exam_trap === "object") {
        mapped.exam_trap = {
          title: item.exam_trap.title.trim(),
          text: item.exam_trap.text.trim(),
        };
      }
      return mapped;
    }),
    takeaway: source.takeaway
      .filter((item) => typeof item === "string" && item.trim())
      .map((item) => item.trim()),
  };

  return {
    document,
    lesson,
    errors,
    warnings,
    totalWords,
    contentFormat: "befaring_v3",
  };
}

/**
 * @param {unknown} source
 */
function validateSectionLessonSource(source) {
  /** @type {string[]} */
  const errors = [];
  /** @type {string[]} */
  const warnings = [];

  if (!source || typeof source !== "object") {
    return { document: {}, lesson: {}, errors: ["Root must be an object"], warnings };
  }

  if (source.schema_version !== SCHEMA_VERSION) {
    errors.push(`schema_version must be "${SCHEMA_VERSION}" (got ${String(source.schema_version)})`);
  }

  if (source.locale !== "nb-NO") {
    errors.push(`locale must be "nb-NO" (got ${String(source.locale)})`);
  }

  const lesson = source.lesson;
  if (!lesson || typeof lesson !== "object") {
    errors.push("Missing lesson object");
    return { document: {}, lesson: {}, errors, warnings };
  }

  for (const field of ["slug", "title", "summary"]) {
    if (typeof lesson[field] !== "string" || !lesson[field].trim()) {
      errors.push(`lesson.${field} is required`);
    }
  }

  if (typeof lesson.sort_order !== "number" || lesson.sort_order < 1) {
    errors.push("lesson.sort_order must be a positive number");
  }

  if (
    typeof lesson.estimated_minutes !== "number" ||
    lesson.estimated_minutes < 1 ||
    lesson.estimated_minutes > 10
  ) {
    errors.push("lesson.estimated_minutes must be between 1 and 10");
  }

  if (!Array.isArray(source.sections)) {
    errors.push("sections must be an array");
    return { document: {}, lesson, errors, warnings };
  }

  if (source.sections.length !== SECTION_KEYS.length) {
    errors.push(`sections must contain exactly ${SECTION_KEYS.length} entries`);
  }

  /** @type {Set<string>} */
  const seenKeys = new Set();
  let totalWords = 0;

  source.sections.forEach((section, index) => {
    if (!section || typeof section !== "object") {
      errors.push(`sections[${index}] must be an object`);
      return;
    }

    const expectedKey = SECTION_KEYS[index];
    if (section.key !== expectedKey) {
      errors.push(
        `sections[${index}].key must be "${expectedKey}" (got ${String(section.key)})`,
      );
    }

    if (typeof section.key === "string") {
      seenKeys.add(section.key);
    }

    const expectedTitle = SECTION_TITLES[expectedKey];
    if (section.title !== expectedTitle) {
      errors.push(
        `sections[${index}].title must be "${expectedTitle}" (got ${String(section.title)})`,
      );
    }

    if (!Array.isArray(section.blocks) || section.blocks.length === 0) {
      errors.push(`sections[${index}] must have at least one block`);
      return;
    }

    validateBlocks(section.blocks, `sections[${index}].blocks`, errors);

    const words = sectionWordCount(expectedKey, section.blocks);
    totalWords += words;

    const limit = SECTION_WORD_LIMITS[expectedKey];
    if (words > limit) {
      errors.push(
        `sections[${index}] (${expectedKey}) exceeds ${limit} words (got ${words})`,
      );
    }

    if (expectedKey === "key_takeaways") {
      const items = getBulletItems(section.blocks);
      if (items.length < 3 || items.length > 5) {
        errors.push(`key_takeaways must have 3–5 bullet items (got ${items.length})`);
      }
    }

    if (expectedKey === "exam_trap") {
      const callouts = section.blocks.filter((b) => b?.type === "callout");
      if (callouts.length < 1 || callouts.length > 2) {
        errors.push(`exam_trap must have 1–2 callout blocks (got ${callouts.length})`);
      }
    }

    if (expectedKey === "common_mistakes") {
      const items = getBulletItems(section.blocks);
      if (items.length < 2 || items.length > 4) {
        errors.push(`common_mistakes must have 2–4 bullet items (got ${items.length})`);
      }
    }

    if (expectedKey === "remember") {
      const items = getBulletItems(section.blocks);
      if (items.length < 2 || items.length > 3) {
        errors.push(`remember must have 2–3 bullet items (got ${items.length})`);
      }
    }

    for (const text of extractBlockTexts(section.blocks)) {
      validateForbiddenText(text, `sections[${index}]`, errors);
      if (countWords(text) > 20) {
        warnings.push(`Long sentence (>20 words) in sections[${index}]: "${truncate(text, 60)}"`);
      }
    }
  });

  for (const key of SECTION_KEYS) {
    if (!seenKeys.has(key)) {
      errors.push(`Missing section key: ${key}`);
    }
  }

  if (totalWords < TOTAL_WORD_MIN || totalWords > TOTAL_WORD_MAX) {
    errors.push(
      `Total word count must be ${TOTAL_WORD_MIN}–${TOTAL_WORD_MAX} (got ${totalWords})`,
    );
  }

  const document = {
    schema_version: SCHEMA_VERSION,
    locale: source.locale,
    sections: source.sections.map(({ key, title, blocks }) => ({ key, title, blocks })),
  };

  return {
    document,
    lesson,
    errors,
    warnings,
    totalWords,
    contentFormat: "document_v2",
  };
}

/**
 * @param {unknown[]} blocks
 * @param {string} pathPrefix
 * @param {string[]} errors
 */
function validateBlocks(blocks, pathPrefix, errors) {
  blocks.forEach((block, index) => {
    const prefix = `${pathPrefix}[${index}]`;

    if (!block || typeof block !== "object") {
      errors.push(`${prefix} must be an object`);
      return;
    }

    if (!BLOCK_TYPES.has(block.type)) {
      errors.push(`${prefix}.type must be one of: ${[...BLOCK_TYPES].join(", ")}`);
      return;
    }

    if (block.type === "paragraph") {
      if (typeof block.text !== "string" || !block.text.trim()) {
        errors.push(`${prefix}.text is required for paragraph`);
      }
    }

    if (block.type === "bullet_list") {
      if (!Array.isArray(block.items) || block.items.length === 0) {
        errors.push(`${prefix}.items must be a non-empty array`);
      } else {
        block.items.forEach((item, itemIndex) => {
          if (typeof item !== "string" || !item.trim()) {
            errors.push(`${prefix}.items[${itemIndex}] must be a non-empty string`);
          }
        });
      }
    }

    if (block.type === "callout") {
      if (typeof block.title !== "string" || !block.title.trim()) {
        errors.push(`${prefix}.title is required for callout`);
      }
      if (typeof block.text !== "string" || !block.text.trim()) {
        errors.push(`${prefix}.text is required for callout`);
      }
      if (block.variant && !CALLOUT_VARIANTS.has(block.variant)) {
        errors.push(`${prefix}.variant must be one of: ${[...CALLOUT_VARIANTS].join(", ")}`);
      }
    }

    if (block.type === "media") {
      if (typeof block.asset_id !== "string" || !block.asset_id.trim()) {
        errors.push(`${prefix}.asset_id is required for media`);
      }
    }
  });
}

/**
 * @param {unknown[]} blocks
 */
function getBulletItems(blocks) {
  return blocks
    .filter((block) => block?.type === "bullet_list" && Array.isArray(block.items))
    .flatMap((block) => block.items.filter((item) => typeof item === "string"));
}

/**
 * @param {string} text
 * @param {string} context
 * @param {string[]} errors
 */
function validateForbiddenText(text, context, errors) {
  for (const rule of FORBIDDEN_PATTERNS) {
    if (rule.pattern.test(text)) {
      errors.push(`${context}: ${rule.message}`);
    }
  }
}

/**
 * @param {string} text
 * @param {number} max
 */
function truncate(text, max) {
  return text.length <= max ? text : `${text.slice(0, max)}…`;
}

/**
 * @param {string} contentRoot
 * @param {{ module?: string, lesson?: string }} filters
 */
export function discoverLessonFiles(contentRoot, filters = {}) {
  /** @type {{ lessonPath: string, moduleDir: string, moduleSlug: string, lessonSlug: string }[]} */
  const files = [];

  if (!fs.existsSync(contentRoot)) {
    return files;
  }

  for (const moduleSlug of fs.readdirSync(contentRoot)) {
    if (filters.module && moduleSlug !== filters.module) continue;

    const moduleDir = path.join(contentRoot, moduleSlug);
    if (!fs.statSync(moduleDir).isDirectory()) continue;

    for (const fileName of fs.readdirSync(moduleDir)) {
      if (!fileName.endsWith(".lesson.json")) continue;

      const lessonSlug = fileName.replace(/\.lesson\.json$/, "");
      if (filters.lesson && lessonSlug !== filters.lesson) continue;

      files.push({
        lessonPath: path.join(moduleDir, fileName),
        moduleDir,
        moduleSlug,
        lessonSlug,
      });
    }
  }

  return files.sort((a, b) => a.lessonPath.localeCompare(b.lessonPath));
}

/**
 * @param {unknown} value
 */
export function toSqlJson(value) {
  return `'${JSON.stringify(value).replace(/'/g, "''")}'::jsonb`;
}

/**
 * @param {string | null | undefined} value
 */
export function toSqlText(value) {
  if (value == null) return "NULL";
  return `'${String(value).replace(/'/g, "''")}'`;
}
