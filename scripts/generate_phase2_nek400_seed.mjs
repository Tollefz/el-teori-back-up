#!/usr/bin/env node
/**
 * Generate Phase 2 NEK 400 Supabase seed SQL + import docs.
 * Run: node scripts/generate_phase2_nek400_seed.mjs
 */

import fs from "fs";
import path from "path";
import { fileURLToPath } from "url";
import {
  buildMicroLessonPayload,
  CONTENT_VERSION,
  EXPLANATION_VERSION,
  MODULE_SLUG,
  LESSON_META,
} from "./micro_lesson_builder_nek400.mjs";

const __dirname = path.dirname(fileURLToPath(import.meta.url));
const ROOT = path.resolve(__dirname, "..");
const SEED = path.join(ROOT, "supabase", "seed");
const THEORY_PATH = path.join(ROOT, "docs", "THEORY_NEK400_PHASE2.md");
const QUIZ_PATH = path.join(ROOT, "docs", "QUIZ_DRAFT_NEK400.md");

const MODULE = {
  slug: MODULE_SLUG,
  title: "NEK 400 og installasjonsnormer",
  description:
    "Forholdet mellom FEL og NEK 400, normstruktur, tabelloppslag og praktisk anvendelse av installasjonsnormen i typiske elektrikeroppgaver.",
  sort_order: 6,
  exam_weight: 0.1,
};

const LESSONS = [
  {
    slug: "fel-nek-forhold",
    title: "FEL og NEK 400 — forhold og hierarki",
    summary: "FEL setter minstekrav; NEK 400 viser anerkjent praksis — hierarki og § 10.",
    sort_order: 1,
    estimated_minutes: 12,
    competence: ["K01", "K02"],
  },
  {
    slug: "nek-struktur",
    title: "NEK 400 — struktur og kapitteloversikt",
    summary: "Navigere i NEK 400s kapittelstruktur og finne krav om beskyttelse og dimensjonering.",
    sort_order: 2,
    estimated_minutes: 12,
    competence: ["K01"],
  },
  {
    slug: "normkrav-praksis",
    title: "Normkrav i praksis — hva er obligatorisk?",
    summary: "Skille NEK-krav, FEL-minimum og internkontroll — «skal»-formuleringer i normtekst.",
    sort_order: 3,
    estimated_minutes: 10,
    competence: ["K01", "K02"],
  },
  {
    slug: "tabelloppslag-iz",
    title: "Tabelloppslag — strømtålighet Iz (intro)",
    summary: "Slå opp Iz, skille Iz/In/Ib og unngå vanlige tabellfeil på eksamen.",
    sort_order: 4,
    estimated_minutes: 12,
    competence: ["K02"],
  },
  {
    slug: "forlegning-faktorer",
    title: "Forlegning og derating (intro)",
    summary: "Referansemetoder, omgivelsestemperatur og reduksjon ved gruppering av kabler.",
    sort_order: 5,
    estimated_minutes: 10,
    competence: ["K02"],
  },
  {
    slug: "nek-eksamen",
    title: "NEK 400 på teoriprøven — typiske oppgavetyper",
    summary: "Gjenkjenne oppgavetyper som krever normforståelse uten full tabell på ELE3030.",
    sort_order: 6,
    estimated_minutes: 10,
    competence: ["K01", "K02"],
  },
];

function sqlQuote(s) {
  return s.replace(/'/g, "''");
}

function optionSort(label) {
  return label.charCodeAt(0) - 64;
}

function parseQuestions(text) {
  const normalized = text.replace(/\r\n/g, "\n");
  const chunks = normalized.split(/^### Spørsmål (N\d+)[^\n]*\n\n/m).slice(1);
  const questions = [];
  for (let i = 0; i < chunks.length; i += 2) {
    const id = chunks[i];
    const body = chunks[i + 1].replace(/\n---\n[\s\S]*$/, "").trim();
    const qEnd = body.indexOf("\n\nA) ");
    const question = qEnd >= 0 ? body.slice(0, qEnd).trim() : body.split("\n\nA)")[0].trim();
    const opts = {};
    const optMatch = body.match(/\n\n([ABCD]\)[\s\S]*?)\n\n\*\*Riktig svar:\*\*/);
    if (optMatch) {
      for (const line of optMatch[1].trim().split("\n")) {
        const om = line.match(/^([ABCD])\) (.*)$/);
        if (om) opts[om[1]] = om[2].trim();
      }
    }
    const correct = body.match(/\*\*Riktig svar:\*\* ([ABCD])/)?.[1];
    const lesson = body.match(/\*\*Leksjon-ID:\*\* `([^`]+)`/)?.[1];
    const km = body.match(/\*\*Kompetansemål:\*\* ([^\n]+)/)?.[1]?.trim();
    const shortExplanation = body.match(/\*\*Forklaring:\*\* ([^\n]+)/)?.[1]?.trim() ?? "";
    questions.push({ id, question, opts, correct, lesson, km, shortExplanation });
  }
  return questions;
}

function extractSection(block, heading) {
  const re = new RegExp(`### ${heading}\\n\\n([\\s\\S]*?)(?=\\n### |\\n---\\n|$)`);
  const m = block.match(re);
  return m ? m[1].trim() : "";
}

function parseTheorySections(text) {
  const normalized = text.replace(/\r\n/g, "\n");
  const blocks = normalized.split(/\n## L\d+ — /);
  const lessons = {};
  for (const block of blocks.slice(1)) {
    const modMatch = block.match(/\*\*Modul:\*\* `nek-400-normer\/([^`]+)`/);
    if (!modMatch) continue;
    const slug = modMatch[1];
    const minutesMatch = block.match(/\*\*Varighet:\*\* (\d+) min/);
    const objectivesRaw = extractSection(block, "Hva må kandidaten kunne\\?");
    const objectives = objectivesRaw
      .split("\n")
      .filter((l) => l.startsWith("- "))
      .map((l) => l.replace(/^- /, "").replace(/\*\*/g, "").trim());

    const teori = extractSection(block, "Faglig teori(?: — oppgavetyper på ELE3030)?");
    const hvorfor = extractSection(block, "Hvorfor regelen finnes i praksis");
    const eksempel =
      extractSection(block, "Praktisk eksempel(?: — Eksamensscenario)?") ||
      extractSection(block, "Regneeksempel — Varmtvannsbereder");
    const typiskeFeil =
      extractSection(block, "Typiske feil på teoriprøven(?: \\(moduloppsummert\\))?") ||
      extractSection(block, "Typiske feil på teoriprøven");
    const eksamensfeller =
      extractSection(block, "Eksamensfeller(?: — topp 10 NEK-modulen)?") ||
      extractSection(block, "Eksamensfeller");
    const huskeregler =
      extractSection(block, "Huskeregler(?: — eksamensdag)?") || extractSection(block, "Huskeregler");
    const oppsummering = extractSection(block, "Oppsummering");

    lessons[slug] = {
      objectives,
      minutes: minutesMatch ? Number(minutesMatch[1]) : null,
      content: buildLessonContent({
        objectivesRaw,
        teori,
        hvorfor,
        eksempel,
        typiskeFeil,
        eksamensfeller,
        huskeregler,
        oppsummering,
      }),
    };
  }
  return lessons;
}

function buildLessonContent(sections) {
  const parts = [];
  if (sections.objectivesRaw) {
    parts.push("## Introduksjon\n\n" + sections.objectivesRaw);
  }
  if (sections.teori) parts.push("## Teori\n\n" + sections.teori);
  const fork = [sections.hvorfor, sections.eksempel].filter(Boolean).join("\n\n");
  if (fork) parts.push("## Forklaring\n\n" + fork);
  const begreper = [sections.typiskeFeil, sections.eksamensfeller].filter(Boolean).join("\n\n");
  if (begreper) parts.push("## Viktige begreper\n\n" + begreper);
  if (sections.huskeregler) parts.push("## Huskeregler\n\n" + sections.huskeregler);
  if (sections.oppsummering) parts.push("## Oppsummering\n\n" + sections.oppsummering);
  return parts.join("\n\n");
}

function lessonSlugFromId(lessonId) {
  return lessonId.replace(`${MODULE_SLUG}/`, "");
}

function seedKey(lessonId, questionId) {
  return `${lessonSlugFromId(lessonId)}/${questionId}`.replace(
    /^([^/]+)\//,
    `${MODULE_SLUG}/$1/`,
  );
}

function generateLessonsSql(theory) {
  const lines = [
    "-- Phase 2 NEK 400 — module + lesson content",
    "-- Run after apply_all.sql / dev_content.sql (learning_goal teoriprove-elektriker must exist)",
    `-- Source: docs/THEORY_NEK400_PHASE2.md v1.0.1 · content_version ${CONTENT_VERSION}`,
    "-- Regenerate: node scripts/generate_phase2_nek400_seed.mjs",
    "",
    "DO $$",
    "DECLARE",
    "  goal_id UUID;",
    "  mod_id UUID;",
    "BEGIN",
    "  SELECT id INTO goal_id FROM public.learning_goals WHERE slug = 'teoriprove-elektriker';",
    "  IF goal_id IS NULL THEN",
    "    RAISE EXCEPTION 'Learning goal not found: teoriprove-elektriker. Run dev_content.sql first.';",
    "  END IF;",
    "",
    "  INSERT INTO public.modules (",
    "    learning_goal_id, slug, title, description, sort_order, exam_weight, is_required, is_active, metadata",
    "  ) VALUES (",
    "    goal_id,",
    `    '${MODULE.slug}',`,
    `    '${sqlQuote(MODULE.title)}',`,
    `    '${sqlQuote(MODULE.description)}',`,
    `    ${MODULE.sort_order},`,
    `    ${MODULE.exam_weight.toFixed(4)},`,
    "    TRUE,",
    "    TRUE,",
    `    '{"phase":2,"competence_refs":["K01","K02"],"content_version":"${CONTENT_VERSION}","review_status":"approved"}'::jsonb`,
    "  )",
    "  ON CONFLICT (learning_goal_id, slug) DO UPDATE SET",
    "    title = EXCLUDED.title,",
    "    description = EXCLUDED.description,",
    "    sort_order = EXCLUDED.sort_order,",
    "    exam_weight = EXCLUDED.exam_weight,",
    "    is_required = EXCLUDED.is_required,",
    "    is_active = EXCLUDED.is_active,",
    "    metadata = EXCLUDED.metadata;",
    "",
    `  SELECT id INTO mod_id FROM public.modules WHERE slug = '${MODULE.slug}';`,
    "",
  ];

  for (const lesson of LESSONS) {
    const t = theory[lesson.slug];
    if (!t) throw new Error(`Missing theory for lesson ${lesson.slug}`);
    const objectives = t.objectives.length ? t.objectives : [];
    const meta = JSON.stringify({
      learning_objectives: objectives,
      competence_refs: lesson.competence,
      phase: 2,
      review_status: "approved",
      content_version: CONTENT_VERSION,
    });

    lines.push(`  -- ${MODULE.slug}/${lesson.slug}`);
    lines.push("  INSERT INTO public.lessons (");
    lines.push(
      "    module_id, slug, title, summary, content, estimated_minutes, sort_order, is_active, metadata",
    );
    lines.push("  ) VALUES (");
    lines.push("    mod_id,");
    lines.push(`    '${lesson.slug}',`);
    lines.push(`    '${sqlQuote(lesson.title)}',`);
    lines.push(`    '${sqlQuote(lesson.summary)}',`);
    lines.push(`    '${sqlQuote(t.content)}',`);
    lines.push(`    ${lesson.estimated_minutes},`);
    lines.push(`    ${lesson.sort_order},`);
    lines.push("    TRUE,");
    lines.push(`    '${sqlQuote(meta)}'::jsonb`);
    lines.push("  )");
    lines.push("  ON CONFLICT (module_id, slug) DO UPDATE SET");
    lines.push("    title = EXCLUDED.title,");
    lines.push("    summary = EXCLUDED.summary,");
    lines.push("    content = EXCLUDED.content,");
    lines.push("    estimated_minutes = EXCLUDED.estimated_minutes,");
    lines.push("    sort_order = EXCLUDED.sort_order,");
    lines.push("    is_active = EXCLUDED.is_active,");
    lines.push("    metadata = EXCLUDED.metadata;");
    lines.push("");
  }

  lines.push(
    "END $$;",
    "",
    "-- Verification",
    `SELECT slug, title FROM public.modules WHERE slug = '${MODULE.slug}';`,
    "",
    `SELECT l.slug, l.title, l.estimated_minutes,`,
    `       (l.metadata->>'content_version') AS content_version`,
    `FROM public.lessons l`,
    `JOIN public.modules m ON m.id = l.module_id`,
    `WHERE m.slug = '${MODULE.slug}'`,
    `ORDER BY l.sort_order;`,
    "",
    `SELECT COUNT(*) AS nek400_lessons`,
    `FROM public.lessons l`,
    `JOIN public.modules m ON m.id = l.module_id`,
    `WHERE m.slug = '${MODULE.slug}';`,
    "-- Expected: 6",
  );

  return lines.join("\n");
}

function generatePreflightSql() {
  const rows = LESSONS.map((l) => `    ('${MODULE.slug}', '${l.slug}')`).join(",\n");
  return [
    "-- Preflight: fail fast if Phase 2 NEK 400 lessons are missing",
    "DO $$",
    "DECLARE",
    "  missing TEXT;",
    "BEGIN",
    "  SELECT string_agg(expected.module_slug || '/' || expected.lesson_slug, ', ' ORDER BY expected.lesson_slug)",
    "  INTO missing",
    "  FROM (VALUES",
    rows,
    "  ) AS expected(module_slug, lesson_slug)",
    "  LEFT JOIN public.modules m ON m.slug = expected.module_slug",
    "  LEFT JOIN public.lessons l ON l.module_id = m.id AND l.slug = expected.lesson_slug",
    "  WHERE l.id IS NULL;",
    "",
    "  IF missing IS NOT NULL THEN",
    "    RAISE EXCEPTION 'Phase 2 NEK 400 lessons missing: %. Run phase2_nek400_lessons_content.sql first.', missing;",
    "  END IF;",
    "END $$;",
    "",
  ].join("\n");
}

function generateQuestionsSql(questions) {
  const lines = [
    "-- Phase 2 NEK 400 quiz questions",
    `-- Source: docs/QUIZ_DRAFT_NEK400.md v1.0.1 · content_version ${CONTENT_VERSION}`,
    "-- Run after phase2_nek400_lessons_content.sql",
    "-- 40 questions × 4 options = 160 question_options",
    "-- Full micro-lessons applied in phase2_nek400_explanations_v1.sql",
    "-- Regenerate: node scripts/generate_phase2_nek400_seed.mjs",
    "",
    generatePreflightSql(),
    "DO $$",
    "DECLARE",
    "  q_id UUID;",
    "  mod_id UUID;",
    "  les_id UUID;",
    "BEGIN",
    "  -- Idempotent: remove prior Phase 2 NEK 400 seed questions",
    "  DELETE FROM public.questions",
    `  WHERE metadata->>'phase' = '2'`,
    `    AND metadata->>'module_slug' = '${MODULE.slug}';`,
    "",
  ];

  const byLesson = {};
  for (const q of questions) {
    const lslug = lessonSlugFromId(q.lesson);
    if (!byLesson[lslug]) byLesson[lslug] = [];
    byLesson[lslug].push(q);
  }

  for (const lesson of LESSONS) {
    const items = byLesson[lesson.slug];
    if (!items?.length) throw new Error(`No questions for lesson ${lesson.slug}`);

    lines.push(`  -- ${MODULE.slug}/${lesson.slug} (${items.length} questions)`);

    items.forEach((item, idx) => {
      const sk = seedKey(item.lesson, item.id);
      const difficulty = 2 + (idx % 2);
      const meta = JSON.stringify({
        phase: 2,
        module_slug: MODULE.slug,
        content_version: CONTENT_VERSION,
        explanation_version: EXPLANATION_VERSION,
        explanation_format: "micro_lesson",
        competence_ref: item.km,
        seed_key: sk,
        sort_in_lesson: idx + 1,
        question_id: item.id,
      });

      lines.push(
        `  SELECT id INTO mod_id FROM public.modules WHERE slug = '${MODULE.slug}';`,
        "  IF mod_id IS NULL THEN",
        `    RAISE EXCEPTION 'Module not found: ${MODULE.slug}. Run phase2_nek400_lessons_content.sql first.';`,
        "  END IF;",
        `  SELECT id INTO les_id FROM public.lessons WHERE module_id = mod_id AND slug = '${lesson.slug}';`,
        "  IF les_id IS NULL THEN",
        `    RAISE EXCEPTION 'Lesson not found: ${MODULE.slug}/${lesson.slug}';`,
        "  END IF;",
        "  INSERT INTO public.questions (",
        "    module_id, lesson_id, stem, explanation, difficulty, is_active, metadata",
        "  ) VALUES (",
        "    mod_id,",
        "    les_id,",
        `    '${sqlQuote(item.question)}',`,
        `    '${sqlQuote(item.shortExplanation || "Se mikroleksjon etter quiz.")}',`,
        `    ${difficulty},`,
        "    TRUE,",
        `    '${sqlQuote(meta)}'::jsonb`,
        "  ) RETURNING id INTO q_id;",
        "  INSERT INTO public.question_options (question_id, label, option_text, is_correct, sort_order)",
        "  VALUES",
        `    (q_id, 'A', '${sqlQuote(item.opts.A)}', ${item.correct === "A"}, ${optionSort("A")}),`,
        `    (q_id, 'B', '${sqlQuote(item.opts.B)}', ${item.correct === "B"}, ${optionSort("B")}),`,
        `    (q_id, 'C', '${sqlQuote(item.opts.C)}', ${item.correct === "C"}, ${optionSort("C")}),`,
        `    (q_id, 'D', '${sqlQuote(item.opts.D)}', ${item.correct === "D"}, ${optionSort("D")});`,
        "",
      );
    });
  }

  lines.push(
    "END $$;",
    "",
    "-- Verification",
    `SELECT l.slug AS lesson_slug, COUNT(q.id) AS question_count`,
    `FROM public.modules m`,
    `JOIN public.lessons l ON l.module_id = m.id`,
    `LEFT JOIN public.questions q ON q.lesson_id = l.id AND q.metadata->>'phase' = '2'`,
    `WHERE m.slug = '${MODULE.slug}'`,
    `GROUP BY l.slug, l.sort_order`,
    `ORDER BY l.sort_order;`,
    "",
    `SELECT COUNT(*) AS total_questions FROM public.questions`,
    `WHERE metadata->>'phase' = '2' AND metadata->>'module_slug' = '${MODULE.slug}';`,
    "-- Expected: 40",
    "",
    `SELECT COUNT(*) AS total_options`,
    `FROM public.question_options qo`,
    `JOIN public.questions q ON q.id = qo.question_id`,
    `WHERE q.metadata->>'phase' = '2' AND q.metadata->>'module_slug' = '${MODULE.slug}';`,
    "-- Expected: 160",
  );

  return lines.join("\n");
}

function generateExplanationsSql(questions) {
  const lines = [
    `-- Phase 2 NEK 400 micro-lesson explanations v${EXPLANATION_VERSION}`,
    "-- Run AFTER phase2_nek400_questions.sql",
    "-- Source: docs/QUIZ_EXPLANATIONS_NEK400_V2.md (approved 40/40 PASS)",
    "-- Regenerate: node scripts/generate_phase2_nek400_seed.mjs",
    "",
    "DO $$",
    "DECLARE",
    "  updated_count INTEGER := 0;",
    "  total_updated INTEGER := 0;",
    "BEGIN",
  ];

  for (const q of questions) {
    const sk = seedKey(q.lesson, q.id);
    const { microLesson, explanationText } = buildMicroLessonPayload(q);
    const meta = JSON.stringify({
      phase: 2,
      module_slug: MODULE.slug,
      content_version: CONTENT_VERSION,
      explanation_version: EXPLANATION_VERSION,
      explanation_format: "micro_lesson",
      competence_ref: q.km,
      seed_key: sk,
      sort_in_lesson: questions.filter((x) => x.lesson === q.lesson).indexOf(q) + 1,
      question_id: q.id,
      micro_lesson: microLesson,
    });

    lines.push(
      `  -- ${sk}`,
      "  UPDATE public.questions q",
      "  SET",
      `    explanation = '${sqlQuote(explanationText)}',`,
      `    metadata = '${sqlQuote(meta)}'::jsonb,`,
      "    updated_at = NOW()",
      `  WHERE q.metadata->>'seed_key' = '${sk}';`,
      "",
      "  GET DIAGNOSTICS updated_count = ROW_COUNT;",
      "  total_updated := total_updated + updated_count;",
      "  IF updated_count = 0 THEN",
      `    RAISE WARNING 'No row updated for seed_key ${sk} (${q.id})';`,
      "  END IF;",
      "",
    );
  }

  lines.push(
    "  IF total_updated <> 40 THEN",
    "    RAISE WARNING 'Expected 40 explanation updates, got %', total_updated;",
    "  END IF;",
    "END $$;",
    "",
    "-- Verification",
    `SELECT COUNT(*) AS with_micro_lesson`,
    `FROM public.questions`,
    `WHERE metadata->>'phase' = '2'`,
    `  AND metadata->>'module_slug' = '${MODULE.slug}'`,
    `  AND metadata->'micro_lesson' IS NOT NULL;`,
    "-- Expected: 40",
    "",
    `SELECT COUNT(*) AS explanation_v1`,
    `FROM public.questions`,
    `WHERE metadata->>'explanation_version' = '${EXPLANATION_VERSION}'`,
    `  AND metadata->>'module_slug' = '${MODULE.slug}';`,
    "-- Expected: 40",
    "",
    `SELECT metadata->>'seed_key' AS seed_key,`,
    `       LENGTH(explanation) AS explanation_len,`,
    `       metadata->>'explanation_version' AS ev`,
    `FROM public.questions`,
    `WHERE metadata->>'module_slug' = '${MODULE.slug}'`,
    `ORDER BY metadata->>'seed_key'`,
    `LIMIT 5;`,
  );

  return lines.join("\n");
}

function generateApplySql(lessonsSql, questionsSql, explanationsSql) {
  const header = `-- Phase 2 NEK 400 seed (module + lessons + questions + explanations)
-- Run in Supabase SQL Editor AFTER apply_all.sql (or dev_content.sql)
-- Generated by scripts/generate_phase2_nek400_seed.mjs — do not edit by hand
--
-- Order enforced in this file:
--   1. phase2_nek400_lessons_content.sql  (1 module, 6 lessons)
--   2. phase2_nek400_questions.sql        (40 questions, preflight-checked)
--   3. phase2_nek400_explanations_v1.sql (40 micro-lessons, explanation_version ${EXPLANATION_VERSION})

`;

  return `${header}-- =============================================================================
-- PART 1: Module + lessons
-- =============================================================================

${lessonsSql}

-- =============================================================================
-- PART 2: Questions
-- =============================================================================

${questionsSql}

-- =============================================================================
-- PART 3: Explanations
-- =============================================================================

${explanationsSql}`;
}

function countByLesson(questions) {
  const counts = {};
  for (const q of questions) {
    const s = lessonSlugFromId(q.lesson);
    counts[s] = (counts[s] ?? 0) + 1;
  }
  return counts;
}

function generateImportDoc(questions) {
  const perLesson = countByLesson(questions);
  const lessonRows = LESSONS.map(
    (l) => `| ${l.slug} | ${l.title} | ${perLesson[l.slug] ?? 0} |`,
  ).join("\n");

  return `# Phase 2 NEK 400 — Importguide

**Versjon:** 1.0.0  
**Dato:** 2026-06-14  
**Modul:** \`${MODULE.slug}\`  
**Learning goal:** \`teoriprove-elektriker\`  
**Kilder:** [THEORY_NEK400_PHASE2.md](./THEORY_NEK400_PHASE2.md) v1.0.1 · [QUIZ_DRAFT_NEK400.md](./QUIZ_DRAFT_NEK400.md) v1.0.1 · [QUIZ_EXPLANATIONS_NEK400_V2.md](./QUIZ_EXPLANATIONS_NEK400_V2.md) (40/40 PASS)

---

## Forventede antall

| Entitet | Antall |
|---------|:------:|
| Moduler | **1** (\`${MODULE.slug}\`) |
| Leksjoner | **6** |
| Spørsmål | **40** |
| Svaralternativer | **160** (40 × 4) |
| Mikroleksjoner (forklaringer) | **40** |

### Spørsmål per leksjon

| Leksjon-slug | Tittel | Spørsmål |
|--------------|--------|:--------:|
${lessonRows}

**Kompetansemål:** K01 = 14 spørsmål · K02 = 26 spørsmål

**Versjoner i metadata:**
- \`content_version\` = \`"${CONTENT_VERSION}"\`
- \`explanation_version\` = \`"${EXPLANATION_VERSION}"\`

---

## Importrekkefølge

Kjør **etter** \`supabase/apply_all.sql\` (eller \`dev_content.sql\`) og **etter** Phase 1 (\`apply_phase1.sql\`) hvis du bruker full MVP-1-innhold.

### Anbefalt (én fil)

\`\`\`
supabase/seed/apply_phase2_nek400.sql
\`\`\`

### Alternativ (tre filer, samme rekkefølge)

1. \`supabase/seed/phase2_nek400_lessons_content.sql\` — modul + 6 leksjoner
2. \`supabase/seed/phase2_nek400_questions.sql\` — 40 spørsmål + alternativer
3. \`supabase/seed/phase2_nek400_explanations_v1.sql\` — mikroleksjoner (UPDATE)

\`phase2_nek400_questions.sql\` har preflight-sjekk: hvis leksjoner mangler, feiler den med liste over manglende \`module/lesson\`.

### Idempotens

| Fil | Strategi |
|-----|----------|
| \`phase2_nek400_lessons_content.sql\` | \`ON CONFLICT (learning_goal_id, slug)\` på modul; \`ON CONFLICT (module_id, slug)\` på leksjoner |
| \`phase2_nek400_questions.sql\` | \`DELETE WHERE metadata->>'phase' = '2' AND module_slug = 'nek-400-normer'\` før INSERT |
| \`phase2_nek400_explanations_v1.sql\` | \`UPDATE ... WHERE metadata->>'seed_key' = '...'\` (40 rader) |

**Seed-nøkler:** \`nek-400-normer/{lesson_slug}/N01\` … \`N40\`

---

## Full seed-kjede (nytt miljø)

1. \`supabase/apply_all.sql\` — schema + Phase 1 moduler + dev_content
2. \`supabase/seed/apply_phase1.sql\` — 25 leksjoner + 100 spørsmål (MVP-1)
3. \`supabase/seed/apply_phase2_nek400.sql\` — NEK 400-modulen

Regenerer seed-filer lokalt:

\`\`\`bash
node scripts/generate_phase2_nek400_seed.mjs
\`\`\`

---

## Verifikasjonsspørringer

### Learning goal og modul

\`\`\`sql
SELECT lg.slug AS learning_goal, m.slug AS module_slug, m.title, m.sort_order
FROM public.modules m
JOIN public.learning_goals lg ON lg.id = m.learning_goal_id
WHERE m.slug = 'nek-400-normer';
-- Forventet: 1 rad, learning_goal = teoriprove-elektriker
\`\`\`

### Leksjoner (forventet: 6)

\`\`\`sql
SELECT l.slug, l.title, l.estimated_minutes, l.metadata->>'content_version' AS cv
FROM public.lessons l
JOIN public.modules m ON m.id = l.module_id
WHERE m.slug = 'nek-400-normer'
ORDER BY l.sort_order;
\`\`\`

\`\`\`sql
SELECT COUNT(*) AS nek400_lessons
FROM public.lessons l
JOIN public.modules m ON m.id = l.module_id
WHERE m.slug = 'nek-400-normer';
-- Forventet: 6
\`\`\`

### Spørsmål (forventet: 40)

\`\`\`sql
SELECT COUNT(*) AS phase2_nek_questions
FROM public.questions
WHERE metadata->>'phase' = '2'
  AND metadata->>'module_slug' = 'nek-400-normer';
-- Forventet: 40
\`\`\`

\`\`\`sql
SELECT l.slug AS lesson_slug, COUNT(q.id) AS questions
FROM public.modules m
JOIN public.lessons l ON l.module_id = m.id
LEFT JOIN public.questions q ON q.lesson_id = l.id
  AND q.metadata->>'phase' = '2'
WHERE m.slug = 'nek-400-normer'
GROUP BY l.slug, l.sort_order
ORDER BY l.sort_order;
-- Forventet: fel-nek-forhold=6, nek-struktur=6, normkrav-praksis=6,
--            tabelloppslag-iz=8, forlegning-faktorer=8, nek-eksamen=6
\`\`\`

### Svaralternativer (forventet: 160)

\`\`\`sql
SELECT COUNT(*) AS phase2_nek_options
FROM public.question_options qo
JOIN public.questions q ON q.id = qo.question_id
WHERE q.metadata->>'phase' = '2'
  AND q.metadata->>'module_slug' = 'nek-400-normer';
-- Forventet: 160
\`\`\`

### Mikroleksjoner / forklaringer (forventet: 40)

\`\`\`sql
SELECT COUNT(*) AS with_micro_lesson
FROM public.questions
WHERE metadata->>'module_slug' = 'nek-400-normer'
  AND metadata->'micro_lesson' IS NOT NULL;
-- Forventet: 40
\`\`\`

\`\`\`sql
SELECT COUNT(*) AS explanation_v1
FROM public.questions
WHERE metadata->>'module_slug' = 'nek-400-normer'
  AND metadata->>'explanation_version' = '${EXPLANATION_VERSION}';
-- Forventet: 40
\`\`\`

### Duplikatkontroll

\`\`\`sql
SELECT metadata->>'seed_key' AS seed_key, COUNT(*) AS cnt
FROM public.questions
WHERE metadata->>'module_slug' = 'nek-400-normer'
GROUP BY metadata->>'seed_key'
HAVING COUNT(*) > 1;
-- Forventet: 0 rader
\`\`\`

\`\`\`sql
SELECT q.stem, COUNT(*) AS cnt
FROM public.questions q
JOIN public.modules m ON m.id = q.module_id
WHERE m.slug = 'nek-400-normer'
GROUP BY q.stem
HAVING COUNT(*) > 1;
-- Forventet: 0 rader
\`\`\`

---

## Feilsøking

| Feil | Årsak | Løsning |
|------|-------|---------|
| \`Learning goal not found: teoriprove-elektriker\` | dev_content ikke kjørt | Kjør \`apply_all.sql\` eller \`dev_content.sql\` |
| \`Phase 2 NEK 400 lessons missing\` | lessons_content ikke kjørt | Kjør \`phase2_nek400_lessons_content.sql\` først |
| \`No row updated for seed_key\` | questions.sql ikke kjørt | Kjør \`phase2_nek400_questions.sql\` før explanations |
| \`Expected 40 explanation updates, got N\` | delvis import | Kjør questions + explanations på nytt |

---

## Relatert dokumentasjon

- [PHASE2_CONTENT_ARCHITECTURE.md](./PHASE2_CONTENT_ARCHITECTURE.md) — P2-01 NEK 400
- [QUIZ_EXPLANATIONS_NEK400_REVIEW_V2.md](./QUIZ_EXPLANATIONS_NEK400_REVIEW_V2.md) — 40 PASS audit
- [SEED_IMPORT.md](./SEED_IMPORT.md) — Phase 1 import (samme mønster)
`;
}

function main() {
  const theoryText = fs.readFileSync(THEORY_PATH, "utf8");
  const quizText = fs.readFileSync(QUIZ_PATH, "utf8");
  const theory = parseTheorySections(theoryText);
  const questions = parseQuestions(quizText);

  if (questions.length !== 40) {
    throw new Error(`Expected 40 questions, got ${questions.length}`);
  }

  for (const lesson of LESSONS) {
    if (!theory[lesson.slug]) throw new Error(`Theory missing for ${lesson.slug}`);
  }

  for (const q of questions) {
    buildMicroLessonPayload(q);
    if (!q.lesson?.startsWith(`${MODULE.slug}/`)) {
      throw new Error(`${q.id}: unexpected lesson ${q.lesson}`);
    }
  }

  const lessonsSql = generateLessonsSql(theory);
  const questionsSql = generateQuestionsSql(questions);
  const explanationsSql = generateExplanationsSql(questions);
  const applySql = generateApplySql(lessonsSql, questionsSql, explanationsSql);
  const importDoc = generateImportDoc(questions);

  fs.mkdirSync(SEED, { recursive: true });
  const paths = {
    lessons: path.join(SEED, "phase2_nek400_lessons_content.sql"),
    questions: path.join(SEED, "phase2_nek400_questions.sql"),
    explanations: path.join(SEED, "phase2_nek400_explanations_v1.sql"),
    apply: path.join(SEED, "apply_phase2_nek400.sql"),
    doc: path.join(ROOT, "docs", "PHASE2_NEK400_IMPORT.md"),
  };

  fs.writeFileSync(paths.lessons, lessonsSql, "utf8");
  fs.writeFileSync(paths.questions, questionsSql, "utf8");
  fs.writeFileSync(paths.explanations, explanationsSql, "utf8");
  fs.writeFileSync(paths.apply, applySql, "utf8");
  fs.writeFileSync(paths.doc, importDoc, "utf8");

  console.log("Phase 2 NEK 400 seed generated:");
  for (const [k, p] of Object.entries(paths)) {
    console.log(`  ${k}: ${p} (${fs.statSync(p).size} bytes)`);
  }
  console.log(`  questions: ${questions.length}, lessons: ${LESSONS.length}`);
  console.log(`  content_version=${CONTENT_VERSION}, explanation_version=${EXPLANATION_VERSION}`);
}

main();
