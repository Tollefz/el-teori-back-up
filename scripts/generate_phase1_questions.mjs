#!/usr/bin/env node
/** Generate supabase/seed/phase1_questions.sql — Sprint H: Sprint G micro-lessons v3.0.0 */

import fs from "fs";
import path from "path";
import { fileURLToPath } from "url";
import { buildMicroLessonPayload, CONTENT_VERSION, EXPLANATION_VERSION } from "./micro_lesson_builder.mjs";

const __dirname = path.dirname(fileURLToPath(import.meta.url));
const ROOT = path.resolve(__dirname, "..");
const PY_PATH = path.join(__dirname, "generate_phase1_content.py");
const OUT_PATH = path.join(ROOT, "supabase", "seed", "phase1_questions.sql");

const LESSONS = [
  ["grunnleggende-elektrisitet", "elektriske-storrelser"],
  ["grunnleggende-elektrisitet", "ohms-lov"],
  ["grunnleggende-elektrisitet", "effekt-energi"],
  ["grunnleggende-elektrisitet", "serie-parallell"],
  ["grunnleggende-elektrisitet", "kretsskjema-grunnlag"],
  ["sikkerhet", "risikovurdering"],
  ["sikkerhet", "arbeid-ved-spenning"],
  ["sikkerhet", "internkontroll-hms"],
  ["sikkerhet", "verneutstyr"],
  ["sikkerhet", "forstehjelp-strom"],
  ["fel-forskrifter", "fel-innledning"],
  ["fel-forskrifter", "beskyttelse-sjokk"],
  ["fel-forskrifter", "overstrom-beskyttelse"],
  ["fel-forskrifter", "jordfeil-rcd"],
  ["fel-forskrifter", "rom-soner-ip"],
  ["maleteknikk", "maleinstrumenter"],
  ["maleteknikk", "male-spenning-strom"],
  ["maleteknikk", "isolasjonsmotstand"],
  ["maleteknikk", "jordingsmotstand"],
  ["maleteknikk", "sikker-maling"],
  ["installasjon", "fordelingstavle"],
  ["installasjon", "inntak-kurser"],
  ["installasjon", "jording-potential"],
  ["installasjon", "kabel-dimensjonering"],
  ["installasjon", "vern-selektivitet"],
];

function loadQuizBank() {
  const py = fs.readFileSync(PY_PATH, "utf8");
  const marker = "QUIZ_BANK: dict[str, list[dict]] = ";
  const start = py.indexOf(marker);
  if (start === -1) throw new Error("QUIZ_BANK not found");
  let i = start + marker.length;
  let depth = 0;
  for (let j = i; j < py.length; j++) {
    if (py[j] === "{") depth++;
    else if (py[j] === "}") {
      depth--;
      if (depth === 0) {
        const raw = py.slice(i, j + 1).replace(/,\s*([}\]])/g, "$1");
        return JSON.parse(raw);
      }
    }
  }
  throw new Error("QUIZ_BANK parse failed");
}

function sqlQuote(s) {
  return s.replace(/'/g, "''");
}

function optionSort(label) {
  return label.charCodeAt(0) - 64;
}

function generatePreflightSql() {
  const rows = LESSONS.map(
    ([moduleSlug, lessonSlug]) => `    ('${moduleSlug}', '${lessonSlug}')`,
  ).join(",\n");
  return [
    "-- Preflight: fail fast if Phase 1 lessons are missing",
    "DO $$",
    "DECLARE",
    "  missing TEXT;",
    "BEGIN",
    "  SELECT string_agg(expected.module_slug || '/' || expected.lesson_slug, ', ' ORDER BY expected.module_slug, expected.lesson_slug)",
    "  INTO missing",
    "  FROM (VALUES",
    rows,
    "  ) AS expected(module_slug, lesson_slug)",
    "  LEFT JOIN public.modules m ON m.slug = expected.module_slug",
    "  LEFT JOIN public.lessons l ON l.module_id = m.id AND l.slug = expected.lesson_slug",
    "  WHERE l.id IS NULL;",
    "",
    "  IF missing IS NOT NULL THEN",
    "    RAISE EXCEPTION 'Phase 1 lessons missing: %. Run supabase/seed/phase1_lessons_content.sql (or apply_phase1.sql) before phase1_questions.sql.', missing;",
    "  END IF;",
    "END $$;",
    "",
  ].join("\n");
}

function generateSql(bank) {
  const lines = [
    `-- Phase 1 quiz questions (MVP-1) — Sprint H: micro-lesson explanations v${CONTENT_VERSION}`,
    "-- Run after phase1_lessons_content.sql in Supabase SQL Editor",
    "-- Or run combined: supabase/seed/apply_phase1.sql",
    "-- 100 questions × 4 options = 400 question_options",
    "",
    generatePreflightSql(),
    "DO $$",
    "DECLARE",
    "  q_id UUID;",
    "  mod_id UUID;",
    "  les_id UUID;",
    "BEGIN",
    "  -- Remove prior Phase 1 seed questions (idempotent re-run)",
    "  DELETE FROM public.questions",
    "  WHERE metadata->>'phase' = '1';",
    "",
    "  -- Remove legacy dev questions on obsolete lessons",
    "  DELETE FROM public.questions",
    "  WHERE lesson_id IN (",
    "    SELECT l.id FROM public.lessons l",
    "    JOIN public.modules m ON m.id = l.module_id",
    "    WHERE (m.slug = 'grunnleggende-elektrisitet' AND l.slug = 'intro')",
    "       OR (m.slug = 'sikkerhet' AND l.slug = 'ppe')",
    "  );",
    "",
  ];

  let qNum = 0;
  for (const [moduleSlug, lessonSlug] of LESSONS) {
    const items = bank[lessonSlug];
    if (!items || items.length !== 4) {
      throw new Error(`Expected 4 questions for ${lessonSlug}, got ${items?.length ?? 0}`);
    }

    lines.push(`  -- ${moduleSlug}/${lessonSlug}`);

    items.forEach((item, idx) => {
      qNum += 1;
      const seedKey = `${moduleSlug}/${lessonSlug}/q${idx + 1}`;
      const difficulty = 2 + (idx % 2);
      const { microLesson, explanationText } = buildMicroLessonPayload(
        qNum,
        item,
        moduleSlug,
        lessonSlug,
      );

      const meta = JSON.stringify({
        phase: 1,
        content_version: CONTENT_VERSION,
        explanation_version: EXPLANATION_VERSION,
        explanation_format: "micro_lesson",
        competence_ref: item.km,
        seed_key: seedKey,
        sort_in_lesson: idx + 1,
        micro_lesson: microLesson,
      });

      lines.push(
        `  SELECT id INTO mod_id FROM public.modules WHERE slug = '${moduleSlug}';`,
        "  IF mod_id IS NULL THEN",
        `    RAISE EXCEPTION 'Module not found: ${moduleSlug}';`,
        "  END IF;",
        `  SELECT id INTO les_id FROM public.lessons WHERE module_id = mod_id AND slug = '${lessonSlug}';`,
        "  IF les_id IS NULL THEN",
        `    RAISE EXCEPTION 'Lesson not found: ${moduleSlug}/${lessonSlug}';`,
        "  END IF;",
        "  INSERT INTO public.questions (",
        "    module_id, lesson_id, stem, explanation, difficulty, is_active, metadata",
        "  ) VALUES (",
        "    mod_id,",
        "    les_id,",
        `    '${sqlQuote(item.q)}',`,
        `    '${sqlQuote(explanationText)}',`,
        `    ${difficulty},`,
        "    TRUE,",
        `    '${sqlQuote(meta)}'::jsonb`,
        "  ) RETURNING id INTO q_id;",
        "  INSERT INTO public.question_options (question_id, label, option_text, is_correct, sort_order)",
        "  VALUES",
        `    (q_id, 'A', '${sqlQuote(item.a)}', ${item.correct === "A"}, ${optionSort("A")}),`,
        `    (q_id, 'B', '${sqlQuote(item.b)}', ${item.correct === "B"}, ${optionSort("B")}),`,
        `    (q_id, 'C', '${sqlQuote(item.c)}', ${item.correct === "C"}, ${optionSort("C")}),`,
        `    (q_id, 'D', '${sqlQuote(item.d)}', ${item.correct === "D"}, ${optionSort("D")});`,
        "",
      );
    });
  }

  lines.push(
    "END $$;",
    "",
    "-- Verification",
    "SELECT m.slug AS module_slug, l.slug AS lesson_slug, COUNT(q.id) AS question_count",
    "FROM public.modules m",
    "JOIN public.lessons l ON l.module_id = m.id",
    "LEFT JOIN public.questions q ON q.lesson_id = l.id AND q.is_active = TRUE",
    "WHERE m.slug IN (",
    "  'grunnleggende-elektrisitet', 'sikkerhet', 'fel-forskrifter',",
    "  'maleteknikk', 'installasjon'",
    ")",
    "GROUP BY m.slug, l.slug, m.sort_order, l.sort_order",
    "ORDER BY m.sort_order, l.sort_order;",
    "",
    "SELECT COUNT(*) AS total_questions FROM public.questions WHERE metadata->>'phase' = '1';",
    `SELECT COUNT(*) AS v3_questions FROM public.questions WHERE metadata->>'content_version' = '${CONTENT_VERSION}';`,
    "SELECT COUNT(*) AS total_options",
    "FROM public.question_options qo",
    "JOIN public.questions q ON q.id = qo.question_id",
    "WHERE q.metadata->>'phase' = '1';",
  );

  if (qNum !== 100) throw new Error(`Expected 100 questions, generated ${qNum}`);
  return lines.join("\n");
}

const bank = loadQuizBank();
const sql = generateSql(bank);
fs.mkdirSync(path.dirname(OUT_PATH), { recursive: true });
fs.writeFileSync(OUT_PATH, sql, "utf8");
console.log(`Wrote ${OUT_PATH} (${sql.length} bytes, 100 questions, content_version ${CONTENT_VERSION})`);
