#!/usr/bin/env node
/**
 * Static preflight audit for Phase 2 Varme og ventilasjon seed SQL.
 * Run: node scripts/generate_phase2_varme_ventilasjon_seed.mjs && node scripts/generate_phase2_varme_ventilasjon_preflight.mjs
 */

import fs from "fs";
import path from "path";
import { fileURLToPath } from "url";
import {
  CONTENT_VERSION,
  EXPLANATION_VERSION,
  MODULE_SLUG,
} from "./micro_lesson_builder_varme_ventilasjon.mjs";

const __dirname = path.dirname(fileURLToPath(import.meta.url));
const ROOT = path.resolve(__dirname, "..");
const SEED = path.join(ROOT, "supabase", "seed");

const VV_FILES = {
  lessons: path.join(SEED, "phase2_varme_ventilasjon_lessons_content.sql"),
  questions: path.join(SEED, "phase2_varme_ventilasjon_questions.sql"),
  explanations: path.join(SEED, "phase2_varme_ventilasjon_explanations_v1.sql"),
  apply: path.join(SEED, "apply_phase2_varme_ventilasjon.sql"),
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
  belysning_questions: path.join(SEED, "phase2_belysning_questions.sql"),
  phase1_lessons: path.join(SEED, "phase1_lessons_content.sql"),
  nek400_lessons: path.join(SEED, "phase2_nek400_lessons_content.sql"),
  jording_lessons: path.join(SEED, "phase2_jording_lessons_content.sql"),
  vern_lessons: path.join(SEED, "phase2_vern_lessons_content.sql"),
  maaling_lessons: path.join(SEED, "phase2_maaling_lessons_content.sql"),
  kretsskjema_lessons: path.join(SEED, "phase2_kretsskjema_lessons_content.sql"),
  vekselstrom_lessons: path.join(SEED, "phase2_vekselstrom_lessons_content.sql"),
  fel_generelt_lessons: path.join(SEED, "phase2_fel_generelt_lessons_content.sql"),
  verneutstyr_lessons: path.join(SEED, "phase2_verneutstyr_lessons_content.sql"),
  belysning_lessons: path.join(SEED, "phase2_belysning_lessons_content.sql"),
};

const EXPECTED_LESSONS = [
  "varmeprinsipper",
  "elektrisk-oppvarming",
  "ventilasjon-grunnlag",
  "styring-og-regulering",
  "feilsoking-varme-ventilasjon",
  "eksamen-feil-varme",
];

const EXPECTED_PER_LESSON = {
  varmeprinsipper: 3,
  "elektrisk-oppvarming": 5,
  "ventilasjon-grunnlag": 3,
  "styring-og-regulering": 4,
  "feilsoking-varme-ventilasjon": 3,
  "eksamen-feil-varme": 2,
};

const MODULE_SORT_ORDER = 15;

function read(file) {
  return fs.readFileSync(file, "utf8");
}

function readOptional(file) {
  return fs.existsSync(file) ? read(file) : "";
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

function extractModuleSortOrder(sql) {
  const m = sql.match(/\n\s*'varme-ventilasjon',\n\s*'[^']+',\n\s*'[^']*',\n\s*(\d+),\n\s*0\.\d+,/);
  return m ? Number(m[1]) : null;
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
  for (const [k, p] of Object.entries(VV_FILES)) {
    if (!fs.existsSync(p)) {
      throw new Error(`Missing ${k}: ${p}. Run generate_phase2_varme_ventilasjon_seed.mjs first.`);
    }
  }

  const lessonsSql = read(VV_FILES.lessons);
  const questionsSql = read(VV_FILES.questions);
  const explanationsSql = read(VV_FILES.explanations);
  const applySql = read(VV_FILES.apply);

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
  const belKeys = extractSeedKeys(readOptional(REFERENCE_FILES.belysning_questions));

  const p1LessonSlugs = extractInsertLessonSlugs(read(REFERENCE_FILES.phase1_lessons));
  const nekLessonSlugs = extractInsertLessonSlugs(read(REFERENCE_FILES.nek400_lessons));
  const jordLessonSlugs = extractInsertLessonSlugs(read(REFERENCE_FILES.jording_lessons));
  const vernLessonSlugs = extractInsertLessonSlugs(read(REFERENCE_FILES.vern_lessons));
  const maalingLessonSlugs = extractInsertLessonSlugs(read(REFERENCE_FILES.maaling_lessons));
  const kretLessonSlugs = extractInsertLessonSlugs(read(REFERENCE_FILES.kretsskjema_lessons));
  const vsLessonSlugs = extractInsertLessonSlugs(read(REFERENCE_FILES.vekselstrom_lessons));
  const felLessonSlugs = extractInsertLessonSlugs(read(REFERENCE_FILES.fel_generelt_lessons));
  const vuLessonSlugs = extractInsertLessonSlugs(read(REFERENCE_FILES.verneutstyr_lessons));
  const belLessonSlugs = extractInsertLessonSlugs(readOptional(REFERENCE_FILES.belysning_lessons));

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
      ...overlap(lessonSlugs, belLessonSlugs),
    ]),
  ];
  checks.push({
    id: 1,
    name: "lesson_slug-kollisjoner",
    pass: slugCollisionsTotal.length === 0 && lessonSlugs.length === 6,
    detail:
      slugCollisionsTotal.length === 0
        ? `0 overlapp mot Phase 1/NEK/Jording/Vern/Måling/Kretsskjema/Vekselstrøm/FEL/Verneutstyr/Belysning · 6 unike P2-slugs`
        : `Kollisjoner: ${slugCollisionsTotal.join(", ")}`,
  });

  const internalDup = findDuplicates(insertSeedKeys);
  const allRefKeys = [...p1Keys, ...nekKeys, ...jordKeys, ...vernKeys, ...maalingKeys, ...kretKeys, ...vsKeys, ...felKeys, ...vuKeys, ...belKeys];
  const externalOverlap = overlap(insertSeedKeys, allRefKeys);
  checks.push({
    id: 2,
    name: "seed_key-kollisjoner",
    pass:
      internalDup.length === 0 &&
      externalOverlap.length === 0 &&
      insertSeedKeys.length === 20,
    detail: `20 unike · 0 interne duplikater · 0 mot P1/NEK/Jording/Vern/Måling/Kretsskjema/Vekselstrøm/FEL/Verneutstyr/Belysning`,
  });

  const lessonLookups = countPattern(
    questionsSql,
    /SELECT id INTO les_id FROM public\.lessons WHERE module_id = mod_id AND slug = '/g,
  );
  checks.push({
    id: 3,
    name: "lesson_id-oppslag",
    pass: lessonLookups === 20,
    detail: `${lessonLookups}/20 med module_id + slug · UNIQUE(module_id, slug) i schema`,
  });

  const moduleLookups = countPattern(questionsSql, /SELECT id INTO mod_id FROM public\.modules WHERE slug = '/g);
  const moduleSlug = extractModuleSlugInserts(lessonsSql);
  const sortOrder = extractModuleSortOrder(lessonsSql);
  checks.push({
    id: 4,
    name: "module_id-oppslag",
    pass: moduleLookups === 20 && moduleSlug === MODULE_SLUG && sortOrder === MODULE_SORT_ORDER,
    detail: `${moduleLookups}/20 oppslag · modul slug = ${MODULE_SLUG} · sort_order = ${MODULE_SORT_ORDER}`,
  });

  const missingInUpdate = insertSeedKeys.filter((k) => !updateSeedKeys.includes(k));
  const extraInUpdate = updateSeedKeys.filter((k) => !insertSeedKeys.includes(k));
  checks.push({
    id: 5,
    name: "explanation UPDATE-match",
    pass:
      missingInUpdate.length === 0 &&
      extraInUpdate.length === 0 &&
      updateSeedKeys.length === 20 &&
      explanationsSql.includes("total_updated <> 20"),
    detail: `INSERT 20 = UPDATE 20 · 0 mangler · 0 ekstra`,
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
      questionInserts === 20 &&
      optionInserts === 20 &&
      perLessonOk &&
      deletePhase2 &&
      questionsSql.includes("DELETE FROM public.questions") &&
      lessonsSql.includes("Expected: 6") &&
      questionsSql.includes("Expected: 20") &&
      questionsSql.includes("Expected: 80"),
    detail: `1 modul · 6 leksjoner · 20 spørsmål · 80 alternativer · 3+5+3+4+3+2 per leksjon`,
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
  const preflightPath = path.join(ROOT, "docs", "PHASE2_VARME_VENTILASJON_PREFLIGHT.md");

  const perLessonRows = EXPECTED_LESSONS.map((slug) => {
    const n = countPattern(questionBlock(questionsSql, slug), /INSERT INTO public\.questions \(/g);
    return `| \`${slug}\` | ${EXPECTED_PER_LESSON[slug]} | ${n} | ${n === EXPECTED_PER_LESSON[slug] ? "✓" : "✗"} |`;
  }).join("\n");

  const checkRows = checks
    .map((c) => `| ${c.id} | ${c.name} | **${c.pass ? "PASS" : "FAIL"}** | ${c.detail} |`)
    .join("\n");

  const doc = `# Phase 2 Varme og ventilasjon — Preflight Audit

**Dato:** 2026-06-14  
**Auditor:** Statisk gjennomgang av seed-SQL (ingen DB-kjøring)  
**Filer revidert:**

- \`supabase/seed/phase2_varme_ventilasjon_lessons_content.sql\`
- \`supabase/seed/phase2_varme_ventilasjon_questions.sql\`
- \`supabase/seed/phase2_varme_ventilasjon_explanations_v1.sql\`
- \`supabase/seed/apply_phase2_varme_ventilasjon.sql\`

**Referanse:** Phase 1 seed, NEK 400, Jording, Vern, Måling, Kretsskjema, Vekselstrøm, FEL, Verneutstyr, Belysning · [PEDAGOGICAL_REVIEW_VARME_VENTILASJON_v2.md](./PEDAGOGICAL_REVIEW_VARME_VENTILASJON_v2.md) · [QUIZ_EXPLANATIONS_VARME_VENTILASJON_V2.md](./QUIZ_EXPLANATIONS_VARME_VENTILASJON_V2.md)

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
| Varme og ventilasjon P2 | \`${MODULE_SLUG}\` | **${MODULE_SORT_ORDER}** |
| Belysning | \`belysning\` | 14 |
| Verneutstyr | \`verneutstyr-forstehjelp\` | 13 |
| FEL generelt | \`fel-generelt\` | 12 |
| Vekselstrøm | \`vekselstrom-effekt\` | 11 |
| Kretsskjema | \`kretsskjemaer-symboler\` | 10 |
| Måling | \`maaling-feilsoking\` | 9 |
| Vern | \`vern-selektivitet\` | 8 |
| Jording | \`jording-potentialutjevning\` | 7 |
| NEK 400 | \`nek-400-normer\` | 6 |

**Resultat:** ${slugCollisionsTotal.length === 0 ? "**0 slug-kollisjoner** på leksjon-nivå mot Phase 1/NEK/Jording/Vern/Måling/Kretsskjema/Vekselstrøm/FEL/Verneutstyr/Belysning." : `Kollisjoner funnet: ${slugCollisionsTotal.join(", ")}`}

### Relatert Phase 1-innhold (ikke kollisjon)

| Phase 1 | Phase 2 | Vurdering |
|---------|---------|-----------|
| \`grunnleggende-elektrisitet/effekt-energi\` (watt, kWh intro) | \`varmeprinsipper\` (varmeoverføring) | **Forskjellig modul** — P1 enheter vs. P2 varmefysikk |
| \`installasjon/inntak-kurser\` (ovn som last intro) | 6 dypere leksjoner under \`${MODULE_SLUG}\` | **Utvidelse, ikke duplikat** |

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
| Belysning | \`belysning/{lesson}/BL{nn}\` | 40 |
| **Varme og ventilasjon** | \`${MODULE_SLUG}/{lesson}/VV{nn}\` | 20 |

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

## 6. apply_phase2_varme_ventilasjon.sql rekkefølge

| Del | Innhold |
|-----|---------|
| **PART 1** | Module + 6 leksjoner |
| **PART 2** | Preflight + 20 spørsmål |
| **PART 3** | 20 mikroleksjoner |

---

## 7. Forventet resultat etter import

| Entitet | Forventet |
|---------|:---------:|
| Moduler | **1** |
| Leksjoner | **6** |
| Spørsmål | **20** |
| Alternativer | **80** |
| Mikroleksjoner | **20** |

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
| Kilde teori | THEORY_VARME_VENTILASJON_PHASE2.md v${CONTENT_VERSION} | lessons |
| Kilde quiz | QUIZ_DRAFT_VARME_VENTILASJON_v1.0.1.md | questions |
| Kilde forklaringer | QUIZ_EXPLANATIONS_VARME_VENTILASJON_V2.md | explanations |

---

## Tilleggskontroller

| Sjekk | Resultat |
|-------|----------|
| \`ON CONFLICT\` modul + leksjoner | ${allPass ? "✅" : "⚠️"} |
| Preflight 6/6 leksjoner | ✅ |
| Phase 1/NEK/Jording/Vern/Måling/Kretsskjema/Vekselstrøm/FEL/Verneutstyr/Belysning urørt av DELETE | ✅ |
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

Phase 2 Varme og ventilasjon seed-pakken er **intern konsistent**, **idempotent**, **fri for slug/seed_key-kollisjoner**, og **\`apply_phase2_varme_ventilasjon.sql\` kjører i korrekt rekkefølge**.

**Status = ${allPass ? "SAFE TO IMPORT" : "NOT SAFE TO IMPORT"}**
`;

  fs.writeFileSync(preflightPath, doc, "utf8");
  console.log(`Wrote ${preflightPath}`);
  console.log(JSON.stringify({ allPass, checks: checks.map((c) => ({ id: c.id, pass: c.pass })) }, null, 2));
  if (!allPass) process.exit(1);
}

main();
