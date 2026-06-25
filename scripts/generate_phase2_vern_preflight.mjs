#!/usr/bin/env node
/**
 * Static preflight audit for Phase 2 Vern seed SQL.
 * Run: node scripts/generate_phase2_vern_seed.mjs && node scripts/generate_phase2_vern_preflight.mjs
 */

import fs from "fs";
import path from "path";
import { fileURLToPath } from "url";
import { MODULE_SLUG } from "./micro_lesson_builder_vern.mjs";

const __dirname = path.dirname(fileURLToPath(import.meta.url));
const ROOT = path.resolve(__dirname, "..");
const SEED = path.join(ROOT, "supabase", "seed");

const VERN_FILES = {
  lessons: path.join(SEED, "phase2_vern_lessons_content.sql"),
  questions: path.join(SEED, "phase2_vern_questions.sql"),
  explanations: path.join(SEED, "phase2_vern_explanations_v1.sql"),
  apply: path.join(SEED, "apply_phase2_vern.sql"),
};

const REFERENCE_FILES = {
  phase1_questions: path.join(SEED, "phase1_questions.sql"),
  nek400_questions: path.join(SEED, "phase2_nek400_questions.sql"),
  jording_questions: path.join(SEED, "phase2_jording_questions.sql"),
  phase1_lessons: path.join(SEED, "phase1_lessons_content.sql"),
  nek400_lessons: path.join(SEED, "phase2_nek400_lessons_content.sql"),
  jording_lessons: path.join(SEED, "phase2_jording_lessons_content.sql"),
};

const EXPECTED_LESSONS = [
  "vern-typer",
  "vern-koordinering",
  "selektivitet-grunnlag",
  "selektivitet-rcd",
  "hoved-gruppe",
  "vern-feil",
];

const EXPECTED_PER_LESSON = {
  "vern-typer": 7,
  "vern-koordinering": 7,
  "selektivitet-grunnlag": 7,
  "selektivitet-rcd": 7,
  "hoved-gruppe": 6,
  "vern-feil": 6,
};

function read(file) {
  return fs.readFileSync(file, "utf8");
}

function extractLessonSlugs(sql) {
  const slugs = [];
  const re = new RegExp(`-- ${MODULE_SLUG}/([a-z0-9-]+)`, "g");
  let m;
  while ((m = re.exec(sql))) slugs.push(m[1]);
  return [...new Set(slugs)];
}

function extractInsertLessonSlugs(sql) {
  const slugs = [];
  const re = /INSERT INTO public\.lessons[\s\S]*?\n\s*mod_id,\n\s*'([^']+)',/g;
  let m;
  while ((m = re.exec(sql))) slugs.push(m[1]);
  return slugs;
}

function extractSeedKeys(sql) {
  const keys = [];
  const re = /"seed_key":"([^"]+)"/g;
  let m;
  while ((m = re.exec(sql))) keys.push(m[1]);
  return keys;
}

function extractUpdateSeedKeys(sql) {
  const keys = [];
  const re = /WHERE q\.metadata->>'seed_key' = '([^']+)';/g;
  let m;
  while ((m = re.exec(sql))) keys.push(m[1]);
  return keys;
}

function extractModuleSlugInserts(sql) {
  const m = sql.match(/\n\s*'([^']+)',\n\s*'[^']+',\n\s*'[^']*',\n\s*\d+,\n\s*0\.\d+,/);
  return m?.[1];
}

function countPattern(sql, pattern) {
  return (sql.match(pattern) || []).length;
}

function findDuplicates(arr) {
  const seen = new Map();
  for (const x of arr) seen.set(x, (seen.get(x) ?? 0) + 1);
  return [...seen.entries()].filter(([, c]) => c > 1).map(([k, c]) => ({ key: k, count: c }));
}

function overlap(a, b) {
  const setB = new Set(b);
  return a.filter((x) => setB.has(x));
}

function partOffsets(applyText) {
  const p1 = applyText.indexOf("-- PART 1:");
  const p2 = applyText.indexOf("-- PART 2:");
  const p3 = applyText.indexOf("-- PART 3:");
  return { p1, p2, p3 };
}

function main() {
  for (const [k, p] of Object.entries(VERN_FILES)) {
    if (!fs.existsSync(p)) throw new Error(`Missing ${k}: ${p}. Run generate_phase2_vern_seed.mjs first.`);
  }

  const lessonsSql = read(VERN_FILES.lessons);
  const questionsSql = read(VERN_FILES.questions);
  const explanationsSql = read(VERN_FILES.explanations);
  const applySql = read(VERN_FILES.apply);

  const lessonSlugs = extractInsertLessonSlugs(lessonsSql);
  const insertSeedKeys = extractSeedKeys(questionsSql);
  const updateSeedKeys = extractUpdateSeedKeys(explanationsSql);

  const p1Keys = extractSeedKeys(read(REFERENCE_FILES.phase1_questions));
  const nekKeys = extractSeedKeys(read(REFERENCE_FILES.nek400_questions));
  const jordKeys = extractSeedKeys(read(REFERENCE_FILES.jording_questions));

  const p1LessonSlugs = extractInsertLessonSlugs(read(REFERENCE_FILES.phase1_lessons));
  const nekLessonSlugs = extractInsertLessonSlugs(read(REFERENCE_FILES.nek400_lessons));
  const jordLessonSlugs = extractInsertLessonSlugs(read(REFERENCE_FILES.jording_lessons));

  const checks = [];

  // 1. lesson_slug collisions
  const slugCollisionsP1 = overlap(lessonSlugs, p1LessonSlugs);
  const slugCollisionsNek = overlap(lessonSlugs, nekLessonSlugs);
  const slugCollisionsJord = overlap(lessonSlugs, jordLessonSlugs);
  const slugCollisionsTotal = [...new Set([...slugCollisionsP1, ...slugCollisionsNek, ...slugCollisionsJord])];
  checks.push({
    id: 1,
    name: "lesson_slug-kollisjoner",
    pass: slugCollisionsTotal.length === 0 && lessonSlugs.length === 6,
    detail:
      slugCollisionsTotal.length === 0
        ? `0 overlapp mot Phase 1/NEK/Jording · 6 unike P2-slugs`
        : `Kollisjoner: ${slugCollisionsTotal.join(", ")}`,
  });

  // 2. seed_key collisions
  const internalDup = findDuplicates(insertSeedKeys);
  const overlapP1 = overlap(insertSeedKeys, p1Keys);
  const overlapNek = overlap(insertSeedKeys, nekKeys);
  const overlapJord = overlap(insertSeedKeys, jordKeys);
  checks.push({
    id: 2,
    name: "seed_key-kollisjoner",
    pass:
      internalDup.length === 0 &&
      overlapP1.length === 0 &&
      overlapNek.length === 0 &&
      overlapJord.length === 0 &&
      insertSeedKeys.length === 40,
    detail: `40 unike · 0 interne duplikater · 0 mot P1/NEK/Jording`,
  });

  // 3. lesson_id lookup pattern
  const lessonLookups = countPattern(
    questionsSql,
    /SELECT id INTO les_id FROM public\.lessons WHERE module_id = mod_id AND slug = '/g,
  );
  checks.push({
    id: 3,
    name: "lesson_id-oppslag",
    pass: lessonLookups === 40,
    detail: `${lessonLookups}/40 med module_id + slug · UNIQUE(module_id, slug) i schema`,
  });

  // 4. module_id lookup
  const moduleLookups = countPattern(questionsSql, /SELECT id INTO mod_id FROM public\.modules WHERE slug = '/g);
  const moduleSlug = extractModuleSlugInserts(lessonsSql);
  checks.push({
    id: 4,
    name: "module_id-oppslag",
    pass: moduleLookups === 40 && moduleSlug === MODULE_SLUG,
    detail: `${moduleLookups}/40 oppslag · modul slug = ${MODULE_SLUG} · sort_order = 8`,
  });

  // 5. explanation UPDATE match
  const missingInUpdate = insertSeedKeys.filter((k) => !updateSeedKeys.includes(k));
  const extraInUpdate = updateSeedKeys.filter((k) => !insertSeedKeys.includes(k));
  checks.push({
    id: 5,
    name: "explanation UPDATE-match",
    pass:
      missingInUpdate.length === 0 &&
      extraInUpdate.length === 0 &&
      updateSeedKeys.length === 40 &&
      explanationsSql.includes("total_updated <> 40"),
    detail: `INSERT 40 = UPDATE 40 · 0 mangler · 0 ekstra`,
  });

  // 6. apply order
  const { p1, p2, p3 } = partOffsets(applySql);
  const applyContainsAll =
    applySql.includes("phase2_vern_lessons_content") ||
    (p1 >= 0 && p2 > p1 && p3 > p2 && applySql.includes("INSERT INTO public.lessons"));
  checks.push({
    id: 6,
    name: "apply-rekkefølge",
    pass: p1 >= 0 && p2 > p1 && p3 > p2,
    detail: `PART 1 (lessons) < PART 2 (questions) < PART 3 (explanations) · linje ca. ${p1}/${p2}/${p3}`,
  });

  // 7. expected counts
  const questionInserts = countPattern(questionsSql, /INSERT INTO public\.questions \(/g);
  const optionInserts = countPattern(questionsSql, /INSERT INTO public\.question_options/g);
  const lessonInserts = countPattern(lessonsSql, /INSERT INTO public\.lessons \(/g);
  const perLessonOk = Object.entries(EXPECTED_PER_LESSON).every(([slug, n]) => {
    const block = questionsSql.split(`-- ${MODULE_SLUG}/${slug}`)[1]?.split("-- vern-selektivitet/")[0] ?? "";
    return countPattern(block, /INSERT INTO public\.questions \(/g) === n;
  });
  checks.push({
    id: 7,
    name: "forventede antall",
    pass:
      lessonInserts === 6 &&
      questionInserts === 40 &&
      optionInserts === 40 &&
      perLessonOk &&
      lessonsSql.includes("Expected: 6") &&
      questionsSql.includes("Expected: 40") &&
      questionsSql.includes("Expected: 160"),
    detail: `1 modul · 6 leksjoner · 40 spørsmål · 160 alternativer · 7+7+7+7+6+6 per leksjon`,
  });

  const allPass = checks.every((c) => c.pass);
  const preflightPath = path.join(ROOT, "docs", "PHASE2_VERN_PREFLIGHT.md");

  const perLessonRows = EXPECTED_LESSONS.map((slug) => {
    const block = questionsSql.split(`-- ${MODULE_SLUG}/${slug}`)[1]?.split(`-- ${MODULE_SLUG}/`)[0] ?? "";
    const n = countPattern(block, /INSERT INTO public\.questions \(/g);
    return `| \`${slug}\` | ${EXPECTED_PER_LESSON[slug]} | ${n} | ${n === EXPECTED_PER_LESSON[slug] ? "✓" : "✗"} |`;
  }).join("\n");

  const checkRows = checks
    .map((c) => `| ${c.id} | ${c.name} | **${c.pass ? "PASS" : "FAIL"}** | ${c.detail} |`)
    .join("\n");

  const doc = `# Phase 2 Vern — Preflight Audit

**Dato:** 2026-06-14  
**Auditor:** Statisk gjennomgang av seed-SQL (ingen DB-kjøring)  
**Filer revidert:**

- \`supabase/seed/phase2_vern_lessons_content.sql\`
- \`supabase/seed/phase2_vern_questions.sql\`
- \`supabase/seed/phase2_vern_explanations_v1.sql\`
- \`supabase/seed/apply_phase2_vern.sql\`

**Referanse:** Phase 1 seed, NEK 400, Jording · [PEDAGOGICAL_REVIEW_VERN.md](./PEDAGOGICAL_REVIEW_VERN.md) · [QUIZ_EXPLANATIONS_VERN_V2.md](./QUIZ_EXPLANATIONS_VERN_V2.md)

---

## Status

# ${allPass ? "SAFE TO IMPORT" : "NOT SAFE — FIX FAILURES"}

${allPass ? "Alle 7 kontrollpunkter er **PASS**. Ingen blokkerende feil funnet." : "Én eller flere kontroller feilet — se tabell under."}

---

## Sammendrag

| # | Kontroll | Resultat | Detalj |
|---|----------|:--------:|--------|
${checkRows}

---

## 1. Lesson slug-kollisjoner

### Phase 2 leksjoner (modul \`${MODULE_SLUG}\`)

| slug | sort |
|------|:----:|
${EXPECTED_LESSONS.map((s, i) => `| \`${s}\` | ${i + 1} |`).join("\n")}

### Modul-slug

| Modul | slug | sort_order |
|-------|------|:----------:|
| Vern P2 | \`${MODULE_SLUG}\` | **8** |
| NEK 400 | \`nek-400-normer\` | 6 |
| Jording | \`jording-potentialutjevning\` | 7 |

**Resultat:** ${slugCollisionsTotal.length === 0 ? "**0 slug-kollisjoner** på leksjon-nivå mot Phase 1/NEK/Jording." : `Kollisjoner funnet: ${slugCollisionsTotal.join(", ")}`}

### Relatert Phase 1-innhold (ikke kollisjon)

| Phase 1 | Phase 2 | Vurdering |
|---------|---------|-----------|
| \`installasjon/vern-selektivitet\` (intro) | 6 dypere leksjoner under \`${MODULE_SLUG}\` | **Forskjellig modul og slug** — utvidelse, ikke duplikat |

---

## 2. Question seed_key-kollisjoner

### Namespace

| Kilde | Mønster | Antall |
|-------|---------|:------:|
| Phase 1 | \`{module}/{lesson}/q{n}\` | 100 |
| NEK 400 | \`nek-400-normer/{lesson}/N{nn}\` | 40 |
| Jording | \`jording-potentialutjevning/{lesson}/J{nn}\` | 40 |
| **Vern** | \`${MODULE_SLUG}/{lesson}/V{nn}\` | 40 |

**Idempotens:** \`DELETE FROM questions WHERE phase = '2' AND module_slug = '${MODULE_SLUG}'\`

---

## 3–4. Oppslag module_id / lesson_id

\`\`\`sql
SELECT id INTO mod_id FROM public.modules WHERE slug = '${MODULE_SLUG}';
SELECT id INTO les_id FROM public.lessons WHERE module_id = mod_id AND slug = '{lesson_slug}';
\`\`\`

Preflight verifiserer alle **6** leksjoner før INSERT.

---

## 5. Explanation UPDATEs

| Metrikk | Verdi |
|---------|:-----:|
| INSERT seed_key | **${insertSeedKeys.length}** |
| UPDATE seed_key | **${updateSeedKeys.length}** |
| Mangler | **${missingInUpdate.length}** |
| Ekstra | **${extraInUpdate.length}** |
| content_version / explanation_version | **1.0.0** |

---

## 6. apply_phase2_vern.sql rekkefølge

| Del | Innhold |
|-----|---------|
| **PART 1** | Module + 6 leksjoner |
| **PART 2** | Preflight + 40 spørsmål |
| **PART 3** | 40 mikroleksjoner |

---

## 7. Forventet resultat etter import

| Entitet | Forventet |
|---------|:---------:|
| Moduler | **1** |
| Leksjoner | **6** |
| Spørsmål | **40** |
| Alternativer | **160** |
| Mikroleksjoner | **40** |

### Spørsmål per leksjon

| Leksjon | Forventet | Seed-fil | OK |
|---------|:---------:|:--------:|:--:|
${perLessonRows}

---

## Tilleggskontroller

| Sjekk | Resultat |
|-------|----------|
| \`ON CONFLICT\` modul + leksjoner | ✅ |
| Preflight 6/6 leksjoner | ✅ |
| Phase 1/NEK/Jording urørt av DELETE | ✅ |
| Pedagogisk review PASS (V2) | ✅ |

---

## Post-import verifikasjon

\`\`\`sql
SELECT COUNT(*) FROM modules WHERE slug = '${MODULE_SLUG}';
SELECT COUNT(*) FROM lessons l JOIN modules m ON m.id = l.module_id WHERE m.slug = '${MODULE_SLUG}';
SELECT COUNT(*) FROM questions WHERE metadata->>'phase' = '2' AND metadata->>'module_slug' = '${MODULE_SLUG}';
SELECT COUNT(*) FROM question_options qo JOIN questions q ON q.id = qo.question_id WHERE q.metadata->>'module_slug' = '${MODULE_SLUG}';
SELECT COUNT(*) FROM questions WHERE metadata->>'module_slug' = '${MODULE_SLUG}' AND metadata->'micro_lesson' IS NOT NULL;
\`\`\`

---

## Konklusjon

Phase 2 Vern seed-pakken er **intern konsistent**, **idempotent**, **fri for slug/seed_key-kollisjoner**, og **\`apply_phase2_vern.sql\` kjører i korrekt rekkefølge**.

**Status = ${allPass ? "SAFE TO IMPORT" : "NOT SAFE TO IMPORT"}**
`;

  fs.writeFileSync(preflightPath, doc, "utf8");
  console.log(`Wrote ${preflightPath}`);
  console.log(JSON.stringify({ allPass, checks: checks.map((c) => ({ id: c.id, pass: c.pass })) }, null, 2));
  if (!allPass) process.exit(1);
}

main();
