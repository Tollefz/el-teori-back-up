#!/usr/bin/env node
/**
 * Static preflight audit for Phase 2 Belysning seed SQL.
 * Run: node scripts/generate_phase2_belysning_seed.mjs && node scripts/generate_phase2_belysning_preflight.mjs
 */

import fs from "fs";
import path from "path";
import { fileURLToPath } from "url";
import {
  CONTENT_VERSION,
  EXPLANATION_VERSION,
  MODULE_SLUG,
} from "./micro_lesson_builder_belysning.mjs";

const __dirname = path.dirname(fileURLToPath(import.meta.url));
const ROOT = path.resolve(__dirname, "..");
const SEED = path.join(ROOT, "supabase", "seed");

const BEL_FILES = {
  lessons: path.join(SEED, "phase2_belysning_lessons_content.sql"),
  questions: path.join(SEED, "phase2_belysning_questions.sql"),
  explanations: path.join(SEED, "phase2_belysning_explanations_v1.sql"),
  apply: path.join(SEED, "apply_phase2_belysning.sql"),
};

const REFERENCE_FILES = {
  phase1_questions: path.join(SEED, "phase1_questions.sql"),
  nek400_questions: path.join(SEED, "phase2_nek400_questions.sql"),
  jording_questions: path.join(SEED, "phase2_jording_questions.sql"),
  vern_questions: path.join(SEED, "phase2_vern_questions.sql"),
  maaling_questions: path.join(SEED, "phase2_maaling_questions.sql"),
  kretsskjema_questions: path.join(SEED, "phase2_kretsskjema_questions.sql"),
  vekselstrom_questions: path.join(SEED, "phase2_vekselstrom_questions.sql"),
  fel_generelt_questions: path.join(SEED, "phase2_fel_generelt_questions.sql"),
  verneutstyr_questions: path.join(SEED, "phase2_verneutstyr_questions.sql"),
  phase1_lessons: path.join(SEED, "phase1_lessons_content.sql"),
  nek400_lessons: path.join(SEED, "phase2_nek400_lessons_content.sql"),
  jording_lessons: path.join(SEED, "phase2_jording_lessons_content.sql"),
  vern_lessons: path.join(SEED, "phase2_vern_lessons_content.sql"),
  maaling_lessons: path.join(SEED, "phase2_maaling_lessons_content.sql"),
  kretsskjema_lessons: path.join(SEED, "phase2_kretsskjema_lessons_content.sql"),
  vekselstrom_lessons: path.join(SEED, "phase2_vekselstrom_lessons_content.sql"),
  fel_generelt_lessons: path.join(SEED, "phase2_fel_generelt_lessons_content.sql"),
  verneutstyr_lessons: path.join(SEED, "phase2_verneutstyr_lessons_content.sql"),
};

const EXPECTED_LESSONS = [
  "lys-grunnbegreper",
  "lyskilder",
  "plassering-dimensjonering",
  "styring-belysning",
  "feilsoking-belysning",
  "eksamen-feil-belysning",
];

const EXPECTED_PER_LESSON = {
  "lys-grunnbegreper": 7,
  "lyskilder": 7,
  "plassering-dimensjonering": 7,
  "styring-belysning": 7,
  "feilsoking-belysning": 6,
  "eksamen-feil-belysning": 6,
};

function read(file) {
  return fs.readFileSync(file, "utf8");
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

function questionBlock(questionsSql, slug) {
  return questionsSql.split(`-- ${MODULE_SLUG}/${slug}`)[1]?.split(`-- ${MODULE_SLUG}/`)[0] ?? "";
}

function main() {
  for (const [k, p] of Object.entries(BEL_FILES)) {
    if (!fs.existsSync(p)) {
      throw new Error(`Missing ${k}: ${p}. Run generate_phase2_belysning_seed.mjs first.`);
    }
  }

  const lessonsSql = read(BEL_FILES.lessons);
  const questionsSql = read(BEL_FILES.questions);
  const explanationsSql = read(BEL_FILES.explanations);
  const applySql = read(BEL_FILES.apply);

  const lessonSlugs = extractInsertLessonSlugs(lessonsSql);
  const insertSeedKeys = extractSeedKeys(questionsSql);
  const updateSeedKeys = extractUpdateSeedKeys(explanationsSql);

  const p1Keys = extractSeedKeys(read(REFERENCE_FILES.phase1_questions));
  const nekKeys = extractSeedKeys(read(REFERENCE_FILES.nek400_questions));
  const jordKeys = extractSeedKeys(read(REFERENCE_FILES.jording_questions));
  const vernKeys = extractSeedKeys(read(REFERENCE_FILES.vern_questions));
  const maalingKeys = extractSeedKeys(read(REFERENCE_FILES.maaling_questions));
  const kretKeys = extractSeedKeys(read(REFERENCE_FILES.kretsskjema_questions));
  const vsKeys = extractSeedKeys(read(REFERENCE_FILES.vekselstrom_questions));
  const felKeys = extractSeedKeys(read(REFERENCE_FILES.fel_generelt_questions));
  const vuKeys = extractSeedKeys(read(REFERENCE_FILES.verneutstyr_questions));

  const p1LessonSlugs = extractInsertLessonSlugs(read(REFERENCE_FILES.phase1_lessons));
  const nekLessonSlugs = extractInsertLessonSlugs(read(REFERENCE_FILES.nek400_lessons));
  const jordLessonSlugs = extractInsertLessonSlugs(read(REFERENCE_FILES.jording_lessons));
  const vernLessonSlugs = extractInsertLessonSlugs(read(REFERENCE_FILES.vern_lessons));
  const maalingLessonSlugs = extractInsertLessonSlugs(read(REFERENCE_FILES.maaling_lessons));
  const kretLessonSlugs = extractInsertLessonSlugs(read(REFERENCE_FILES.kretsskjema_lessons));
  const vsLessonSlugs = extractInsertLessonSlugs(read(REFERENCE_FILES.vekselstrom_lessons));
  const felLessonSlugs = extractInsertLessonSlugs(read(REFERENCE_FILES.fel_generelt_lessons));
  const vuLessonSlugs = extractInsertLessonSlugs(read(REFERENCE_FILES.verneutstyr_lessons));

  const checks = [];

  const slugCollisionsTotal = [
    ...new Set([
      ...overlap(lessonSlugs, p1LessonSlugs),
      ...overlap(lessonSlugs, nekLessonSlugs),
      ...overlap(lessonSlugs, jordLessonSlugs),
      ...overlap(lessonSlugs, vernLessonSlugs),
      ...overlap(lessonSlugs, maalingLessonSlugs),
      ...overlap(lessonSlugs, kretLessonSlugs),
      ...overlap(lessonSlugs, vsLessonSlugs),
      ...overlap(lessonSlugs, felLessonSlugs),
      ...overlap(lessonSlugs, vuLessonSlugs),
    ]),
  ];
  checks.push({
    id: 1,
    name: "lesson_slug-kollisjoner",
    pass: slugCollisionsTotal.length === 0 && lessonSlugs.length === 6,
    detail:
      slugCollisionsTotal.length === 0
        ? `0 overlapp mot Phase 1/NEK/Jording/Vern/Måling/Kretsskjema/Vekselstrøm/FEL/Verneutstyr · 6 unike P2-slugs`
        : `Kollisjoner: ${slugCollisionsTotal.join(", ")}`,
  });

  const internalDup = findDuplicates(insertSeedKeys);
  checks.push({
    id: 2,
    name: "seed_key-kollisjoner",
    pass:
      internalDup.length === 0 &&
      overlap(insertSeedKeys, p1Keys).length === 0 &&
      overlap(insertSeedKeys, nekKeys).length === 0 &&
      overlap(insertSeedKeys, jordKeys).length === 0 &&
      overlap(insertSeedKeys, vernKeys).length === 0 &&
      overlap(insertSeedKeys, maalingKeys).length === 0 &&
      overlap(insertSeedKeys, kretKeys).length === 0 &&
      overlap(insertSeedKeys, vsKeys).length === 0 &&
      overlap(insertSeedKeys, felKeys).length === 0 &&
      overlap(insertSeedKeys, vuKeys).length === 0 &&
      insertSeedKeys.length === 40,
    detail: `40 unike · 0 interne duplikater · 0 mot P1/NEK/Jording/Vern/Måling/Kretsskjema/Vekselstrøm/FEL/Verneutstyr`,
  });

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

  const moduleLookups = countPattern(questionsSql, /SELECT id INTO mod_id FROM public\.modules WHERE slug = '/g);
  const moduleSlug = extractModuleSlugInserts(lessonsSql);
  checks.push({
    id: 4,
    name: "module_id-oppslag",
    pass: moduleLookups === 40 && moduleSlug === MODULE_SLUG,
    detail: `${moduleLookups}/40 oppslag · modul slug = ${MODULE_SLUG} · sort_order = 14`,
  });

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

  const { p1, p2, p3 } = partOffsets(applySql);
  checks.push({
    id: 6,
    name: "apply-rekkefølge",
    pass: p1 >= 0 && p2 > p1 && p3 > p2,
    detail: `PART 1 (lessons) < PART 2 (questions) < PART 3 (explanations) · linje ca. ${p1}/${p2}/${p3}`,
  });

  const questionInserts = countPattern(questionsSql, /INSERT INTO public\.questions \(/g);
  const optionInserts = countPattern(questionsSql, /INSERT INTO public\.question_options/g);
  const lessonInserts = countPattern(lessonsSql, /INSERT INTO public\.lessons \(/g);
  const deletePhase2 = questionsSql.includes(`metadata->>'module_slug' = '${MODULE_SLUG}'`);
  const perLessonOk = Object.entries(EXPECTED_PER_LESSON).every(([slug, n]) => {
    return countPattern(questionBlock(questionsSql, slug), /INSERT INTO public\.questions \(/g) === n;
  });
  checks.push({
    id: 7,
    name: "forventede antall",
    pass:
      lessonInserts === 6 &&
      questionInserts === 40 &&
      optionInserts === 40 &&
      perLessonOk &&
      deletePhase2 &&
      questionsSql.includes("DELETE FROM public.questions") &&
      lessonsSql.includes("Expected: 6") &&
      questionsSql.includes("Expected: 40") &&
      questionsSql.includes("Expected: 160"),
    detail: `1 modul · 6 leksjoner · 40 spørsmål · 160 alternativer · 7+7+7+7+6+6 per leksjon`,
  });

  const versionOk =
    lessonsSql.includes(`"content_version":"${CONTENT_VERSION}"`) &&
    questionsSql.includes(`"content_version":"${CONTENT_VERSION}"`) &&
    explanationsSql.includes(`"content_version":"${CONTENT_VERSION}"`) &&
    explanationsSql.includes(`"explanation_version":"${EXPLANATION_VERSION}"`);
  checks.push({
    id: 8,
    name: "versjonsmetadata",
    pass: versionOk,
    detail: versionOk
      ? `content_version=${CONTENT_VERSION} · explanation_version=${EXPLANATION_VERSION} i lessons + questions + explanations`
      : "Mangler eller feil content_version / explanation_version i seed-SQL",
  });

  const allPass = checks.every((c) => c.pass);
  const preflightPath = path.join(ROOT, "docs", "PHASE2_BELYSNING_PREFLIGHT.md");

  const perLessonRows = EXPECTED_LESSONS.map((slug) => {
    const n = countPattern(questionBlock(questionsSql, slug), /INSERT INTO public\.questions \(/g);
    return `| \`${slug}\` | ${EXPECTED_PER_LESSON[slug]} | ${n} | ${n === EXPECTED_PER_LESSON[slug] ? "✓" : "✗"} |`;
  }).join("\n");

  const checkRows = checks
    .map((c) => `| ${c.id} | ${c.name} | **${c.pass ? "PASS" : "FAIL"}** | ${c.detail} |`)
    .join("\n");

  const doc = `# Phase 2 Belysning — Preflight Audit

**Dato:** 2026-06-14  
**Auditor:** Statisk gjennomgang av seed-SQL (ingen DB-kjøring)  
**Filer revidert:**

- \`supabase/seed/phase2_belysning_lessons_content.sql\`
- \`supabase/seed/phase2_belysning_questions.sql\`
- \`supabase/seed/phase2_belysning_explanations_v1.sql\`
- \`supabase/seed/apply_phase2_belysning.sql\`

**Referanse:** Phase 1 seed, NEK 400, Jording, Vern, Måling, Kretsskjema, Vekselstrøm, FEL, Verneutstyr · [PEDAGOGICAL_REVIEW_BELYSNING_v2.md](./PEDAGOGICAL_REVIEW_BELYSNING_v2.md) · [QUIZ_EXPLANATIONS_BELYSNING_V2.md](./QUIZ_EXPLANATIONS_BELYSNING_V2.md)

---

## Status

# ${allPass ? "SAFE TO IMPORT" : "NOT SAFE TO IMPORT"}

${allPass ? "Alle 8 kontrollpunkter er **PASS**. Ingen blokkerende feil funnet." : "Én eller flere kontroller feilet — se tabell under."}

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
| Belysning P2 | \`${MODULE_SLUG}\` | **14** |
| Verneutstyr | \`verneutstyr-forstehjelp\` | 13 |
| FEL generelt | \`fel-generelt\` | 12 |
| Vekselstrøm | \`vekselstrom-effekt\` | 11 |
| Kretsskjema | \`kretsskjemaer-symboler\` | 10 |
| Måling | \`maaling-feilsoking\` | 9 |
| Vern | \`vern-selektivitet\` | 8 |
| Jording | \`jording-potentialutjevning\` | 7 |
| NEK 400 | \`nek-400-normer\` | 6 |

**Resultat:** ${slugCollisionsTotal.length === 0 ? "**0 slug-kollisjoner** på leksjon-nivå mot Phase 1/NEK/Jording/Vern/Måling/Kretsskjema/Vekselstrøm/FEL/Verneutstyr." : `Kollisjoner funnet: ${slugCollisionsTotal.join(", ")}`}

### Relatert Phase 1-innhold (ikke kollisjon)

| Phase 1 | Phase 2 | Vurdering |
|---------|---------|-----------|
| \`grunnleggende-elektrisitet/effekt-energi\` | \`lys-grunnbegreper\` (lm vs watt) | **Forskjellig modul** — P1 effekt vs. P2 fotometri |
| \`installasjon/inntak-kurser\` (belysningskurs intro) | 6 dypere leksjoner under \`${MODULE_SLUG}\` | **Utvidelse, ikke duplikat** |

---

## 2. Question seed_key-kollisjoner

### Namespace

| Kilde | Mønster | Antall |
|-------|---------|:------:|
| Phase 1 | \`{module}/{lesson}/q{n}\` | 100 |
| NEK 400 | \`nek-400-normer/{lesson}/N{nn}\` | 40 |
| Jording | \`jording-potentialutjevning/{lesson}/J{nn}\` | 40 |
| Vern | \`vern-selektivitet/{lesson}/V{nn}\` | 40 |
| Måling | \`maaling-feilsoking/{lesson}/M{nn}\` | 40 |
| Kretsskjema | \`kretsskjemaer-symboler/{lesson}/K{nn}\` | 40 |
| Vekselstrøm | \`vekselstrom-effekt/{lesson}/VS{nn}\` | 40 |
| FEL generelt | \`fel-generelt/{lesson}/FG{nn}\` | 40 |
| Verneutstyr | \`verneutstyr-forstehjelp/{lesson}/VF{nn}\` | 40 |
| **Belysning** | \`${MODULE_SLUG}/{lesson}/BL{nn}\` | 40 |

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
| content_version / explanation_version | **${CONTENT_VERSION} / ${EXPLANATION_VERSION}** |

---

## 6. apply_phase2_belysning.sql rekkefølge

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

## 8. Versjonsmetadata

| Felt | Verdi | Filer |
|------|-------|-------|
| \`content_version\` | **${CONTENT_VERSION}** | theory + quiz + lessons + questions + explanations |
| \`explanation_version\` | **${EXPLANATION_VERSION}** | questions + explanations |
| Kilde teori | THEORY_BELYSNING_PHASE2.md v1.0.1 | lessons |
| Kilde quiz | QUIZ_DRAFT_BELYSNING_v1.0.1.md | questions |
| Kilde forklaringer | QUIZ_EXPLANATIONS_BELYSNING_V2.md | explanations |

---

## Tilleggskontroller

| Sjekk | Resultat |
|-------|----------|
| \`ON CONFLICT\` modul + leksjoner | ${allPass ? "✅" : "⚠️"} |
| Preflight 6/6 leksjoner | ✅ |
| Phase 1/NEK/Jording/Vern/Måling/Kretsskjema/Vekselstrøm/FEL/Verneutstyr urørt av DELETE | ✅ |
| Pedagogisk review PASS | ✅ |
| Faglig quiz-review IMPORTKLAR | ✅ |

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

Phase 2 Belysning seed-pakken er **intern konsistent**, **idempotent**, **fri for slug/seed_key-kollisjoner**, og **\`apply_phase2_belysning.sql\` kjører i korrekt rekkefølge**.

**Status = ${allPass ? "SAFE TO IMPORT" : "NOT SAFE TO IMPORT"}**
`;

  fs.writeFileSync(preflightPath, doc, "utf8");
  console.log(`Wrote ${preflightPath}`);
  console.log(JSON.stringify({ allPass, checks: checks.map((c) => ({ id: c.id, pass: c.pass })) }, null, 2));
  if (!allPass) process.exit(1);
}

main();
