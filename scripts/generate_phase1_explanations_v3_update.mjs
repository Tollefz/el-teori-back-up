#!/usr/bin/env node
/** Generate UPDATE-only SQL for Sprint H v3 micro-lessons (preserves question UUIDs) */

import fs from "fs";
import path from "path";
import { fileURLToPath } from "url";
import {
  buildMicroLessonPayload,
  CONTENT_VERSION,
  EXPLANATION_VERSION,
} from "./micro_lesson_builder.mjs";

const __dirname = path.dirname(fileURLToPath(import.meta.url));
const ROOT = path.resolve(__dirname, "..");
const PY_PATH = path.join(__dirname, "generate_phase1_content.py");
const OUT_PATH = path.join(ROOT, "supabase", "seed", "phase1_explanations_v3_update.sql");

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

function generateSql(bank) {
  const lines = [
    `-- Phase 1 micro-lesson UPDATE (Sprint H v${CONTENT_VERSION})`,
    "-- Run in Supabase SQL Editor AFTER apply_all.sql + phase1 lessons exist.",
    "-- Preserves existing question UUIDs (safe when user_answers reference questions).",
    "-- Regenerate: node scripts/generate_phase1_explanations_v3_update.mjs",
    "-- Source: docs/QUIZ_EXPLANATIONS_PHASE1_V3.md / quiz_explanations_v3_data.mjs",
    "",
    "DO $$",
    "DECLARE",
    "  updated_count INTEGER := 0;",
    "BEGIN",
  ];

  let qNum = 0;
  for (const [moduleSlug, lessonSlug] of LESSONS) {
    const items = bank[lessonSlug];
    if (!items || items.length !== 4) {
      throw new Error(`Expected 4 questions for ${lessonSlug}, got ${items?.length ?? 0}`);
    }

    items.forEach((item, idx) => {
      qNum += 1;
      const seedKey = `${moduleSlug}/${lessonSlug}/q${idx + 1}`;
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
        "  UPDATE public.questions q",
        "  SET",
        `    explanation = '${sqlQuote(explanationText)}',`,
        `    metadata = '${sqlQuote(meta)}'::jsonb,`,
        "    updated_at = NOW()",
        "  FROM public.lessons l",
        "  JOIN public.modules m ON m.id = l.module_id",
        "  WHERE q.lesson_id = l.id",
        `    AND m.slug = '${moduleSlug}'`,
        `    AND l.slug = '${lessonSlug}'`,
        `    AND q.stem = '${sqlQuote(item.q)}';`,
        "",
        "  GET DIAGNOSTICS updated_count = ROW_COUNT;",
        "  IF updated_count = 0 THEN",
        `    RAISE WARNING 'No row updated for ${seedKey}: ${sqlQuote(item.q).slice(0, 60)}...';`,
        "  END IF;",
        "",
      );
    });
  }

  lines.push(
    "END $$;",
    "",
    "-- Verification (expected: 100)",
    `SELECT COUNT(*) FROM public.questions WHERE metadata->>'content_version' = '${CONTENT_VERSION}';`,
    "SELECT COUNT(*) AS with_micro_lesson FROM public.questions WHERE metadata->'micro_lesson' IS NOT NULL;",
    "SELECT id, LEFT(stem, 50) AS stem, LENGTH(explanation) AS explanation_len, metadata->>'content_version' AS cv",
    "FROM public.questions",
    "WHERE metadata->>'phase' = '1'",
    "ORDER BY metadata->>'seed_key'",
    "LIMIT 5;",
  );

  if (qNum !== 100) throw new Error(`Expected 100 updates, generated ${qNum}`);
  return lines.join("\n");
}

const bank = loadQuizBank();
const sql = generateSql(bank);
fs.mkdirSync(path.dirname(OUT_PATH), { recursive: true });
fs.writeFileSync(OUT_PATH, sql, "utf8");
console.log(`Wrote ${OUT_PATH} (${sql.length} bytes, 100 UPDATE statements)`);
