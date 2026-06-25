#!/usr/bin/env node
/** Runtime diagnosis: what Supabase actually returns for quiz explanations */

import fs from "fs";
import path from "path";
import { fileURLToPath } from "url";
import { createClient } from "@supabase/supabase-js";

const __dirname = path.dirname(fileURLToPath(import.meta.url));
const ROOT = path.resolve(__dirname, "..");

function loadEnv() {
  const envPath = path.join(ROOT, ".env");
  if (!fs.existsSync(envPath)) {
    console.error("Missing .env");
    process.exit(1);
  }
  for (const line of fs.readFileSync(envPath, "utf8").split(/\r?\n/)) {
    const trimmed = line.trim();
    if (!trimmed || trimmed.startsWith("#")) continue;
    const eq = trimmed.indexOf("=");
    if (eq === -1) continue;
    const key = trimmed.slice(0, eq).trim();
    let val = trimmed.slice(eq + 1).trim();
    if (
      (val.startsWith('"') && val.endsWith('"')) ||
      (val.startsWith("'") && val.endsWith("'"))
    ) {
      val = val.slice(1, -1);
    }
    process.env[key] = val;
  }
}

loadEnv();

const url = process.env.EXPO_PUBLIC_SUPABASE_URL;
const anonKey = process.env.EXPO_PUBLIC_SUPABASE_ANON_KEY;
const serviceKey = process.env.SUPABASE_SERVICE_ROLE_KEY;

if (!url || !anonKey) {
  console.error("Missing EXPO_PUBLIC_SUPABASE_URL or EXPO_PUBLIC_SUPABASE_ANON_KEY");
  process.exit(1);
}

console.log("Supabase URL:", url);
console.log(
  "Auth mode:",
  serviceKey ? "service_role (bypasses RLS)" : "anon (RLS: 0 rows without login)",
);

const sb = createClient(url, serviceKey ?? anonKey);

const { data, error, count } = await sb
  .from("questions")
  .select("id, stem, explanation, metadata", { count: "exact" })
  .eq("is_active", true)
  .limit(10);

if (error) {
  console.error("Query error:", error);
  process.exit(1);
}

console.log("\n=== Sample questions (max 10) ===\n");

if ((data ?? []).length === 0) {
  console.log(
    "No rows returned. Likely causes:\n" +
      "  • RLS requires authenticated user (app uses login; this script uses anon)\n" +
      "  • Phase 1 seed not applied (run supabase/seed/apply_phase1.sql)\n" +
      "  • Set SUPABASE_SERVICE_ROLE_KEY in .env for admin diagnosis\n",
  );
}

for (const q of data ?? []) {
  const md = q.metadata && typeof q.metadata === "object" ? q.metadata : {};
  const ml = md.micro_lesson;
  const parseOk =
    ml && typeof ml === "object" && (ml.correct_answer || ml.why_correct);
  const textFallback =
    !parseOk &&
    typeof q.explanation === "string" &&
    q.explanation.includes("Hvorfor riktig svar er riktig");

  console.log(
    JSON.stringify(
      {
        id: q.id,
        stem: q.stem?.slice(0, 50) + "...",
        explanation_length: (q.explanation ?? "").length,
        explanation_preview: (q.explanation ?? "").slice(0, 80),
        content_version: md.content_version ?? null,
        explanation_format: md.explanation_format ?? null,
        has_micro_lesson: md.micro_lesson != null,
        parseMicroLesson_ok: !!parseOk,
        textFallbackPossible: textFallback,
        uiPanel: parseOk || textFallback ? "MicroLessonPanel" : "ExplanationPanel",
        seed_key: md.seed_key ?? null,
      },
      null,
      2,
    ),
  );
  console.log("---");
}

const { count: totalCount } = await sb
  .from("questions")
  .select("*", { count: "exact", head: true })
  .eq("is_active", true);

const { count: v3Count } = await sb
  .from("questions")
  .select("*", { count: "exact", head: true })
  .eq("metadata->>content_version", "3.0.0");

const { count: v2Count } = await sb
  .from("questions")
  .select("*", { count: "exact", head: true })
  .eq("metadata->>content_version", "2.0.0");

const { count: withMicro } = await sb
  .from("questions")
  .select("*", { count: "exact", head: true })
  .not("metadata->micro_lesson", "is", null);

const { count: phase1Count } = await sb
  .from("questions")
  .select("*", { count: "exact", head: true })
  .eq("metadata->>phase", "1");

console.log("\n=== Totals ===");
console.log("Active questions:", totalCount ?? count ?? 0);
console.log("phase=1 questions:", phase1Count ?? 0);
console.log("content_version 3.0.0:", v3Count ?? 0);
console.log("content_version 2.0.0 (legacy):", v2Count ?? 0);
console.log("has metadata.micro_lesson:", withMicro ?? 0);

if ((v3Count ?? 0) === 0 && (phase1Count ?? 0) > 0) {
  console.log(
    "\n⚠ Phase 1 questions exist but none are v3.0.0 — run:\n" +
      "   supabase/seed/phase1_explanations_v3_update.sql\n" +
      "   (or full re-seed: supabase/seed/apply_phase1.sql)",
  );
}
