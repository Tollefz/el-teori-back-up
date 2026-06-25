#!/usr/bin/env node
/** Generate phase1_lessons_content.sql, QUIZ_DRAFT_PHASE1.md from approved theory. */

import fs from "fs";
import path from "path";
import { fileURLToPath } from "url";

const __dirname = path.dirname(fileURLToPath(import.meta.url));
const ROOT = path.resolve(__dirname, "..");
const THEORY_PATH = path.join(ROOT, "docs", "THEORY_CONTENT_DRAFT.md");
const SQL_OUT = path.join(ROOT, "supabase", "seed", "phase1_lessons_content.sql");
const QUIZ_OUT = path.join(ROOT, "docs", "QUIZ_DRAFT_PHASE1.md");
const COVERAGE_OUT = path.join(ROOT, "docs", "CONTENT_COVERAGE.md");

const MODULES = [
  {
    slug: "grunnleggende-elektrisitet",
    title: "Grunnleggende elektrisitet",
    competence: ["foundation"],
    obsolete_slugs: ["intro"],
  },
  {
    slug: "sikkerhet",
    title: "Sikkerhet",
    competence: ["K01", "K02", "K03", "K04"],
    obsolete_slugs: ["ppe"],
  },
  {
    slug: "fel-forskrifter",
    title: "FEL og forskrifter",
    competence: ["K01", "K02"],
    obsolete_slugs: [],
  },
  {
    slug: "maleteknikk",
    title: "Måleteknikk",
    competence: ["K14", "K15"],
    obsolete_slugs: [],
  },
  {
    slug: "installasjon",
    title: "Fordeling og installasjon",
    competence: ["K05"],
    obsolete_slugs: [],
  },
];

const LESSONS = [
  ["grunnleggende-elektrisitet", 1, "elektriske-storrelser", "Elektriske størrelser og enheter", 10],
  ["grunnleggende-elektrisitet", 2, "ohms-lov", "Ohms lov", 10],
  ["grunnleggende-elektrisitet", 3, "effekt-energi", "Effekt og energi", 10],
  ["grunnleggende-elektrisitet", 4, "serie-parallell", "Seriekobling og parallellkobling", 10],
  ["grunnleggende-elektrisitet", 5, "kretsskjema-grunnlag", "Grunnleggende kretsskjemaer", 10],
  ["sikkerhet", 1, "risikovurdering", "Risikovurdering", 10],
  ["sikkerhet", 2, "arbeid-ved-spenning", "Arbeid ved spenning vs. spenningsløst", 10],
  ["sikkerhet", 3, "internkontroll-hms", "Internkontroll og HMS", 10],
  ["sikkerhet", 4, "verneutstyr", "Personlig verneutstyr", 8],
  ["sikkerhet", 5, "forstehjelp-strom", "Førstehjelp ved strømgjennomgang", 8],
  ["fel-forskrifter", 1, "fel-innledning", "FEL — virkeområde og definisjoner", 12],
  ["fel-forskrifter", 2, "beskyttelse-sjokk", "Beskyttelse mot elektrisk sjokk", 12],
  ["fel-forskrifter", 3, "overstrom-beskyttelse", "Overstrømsbeskyttelse", 10],
  ["fel-forskrifter", 4, "jordfeil-rcd", "Jordfeil og RCD", 10],
  ["fel-forskrifter", 5, "rom-soner-ip", "Rom, soner og IP-grad", 10],
  ["maleteknikk", 1, "maleinstrumenter", "Måleinstrumenter og valg", 10],
  ["maleteknikk", 2, "male-spenning-strom", "Måling av spenning og strøm", 10],
  ["maleteknikk", 3, "isolasjonsmotstand", "Isolasjonsmotstand", 10],
  ["maleteknikk", 4, "jordingsmotstand", "Jordingsmotstand", 10],
  ["maleteknikk", 5, "sikker-maling", "Sikker måleteknikk", 8],
  ["installasjon", 1, "fordelingstavle", "Fordelingstavle og oppbygging", 10],
  ["installasjon", 2, "inntak-kurser", "Inntak og kurser", 10],
  ["installasjon", 3, "jording-potential", "Jording og potentialutjevning", 10],
  ["installasjon", 4, "kabel-dimensjonering", "Kabel og dimensjonering (grunnlag)", 12],
  ["installasjon", 5, "vern-selektivitet", "Vern og selektivitet (intro)", 10],
];

const OBJECTIVES = {
  "elektriske-storrelser": [
    "Navngi de fire grunnleggende elektriske størrelsene",
    "Bruke riktige enheter (V, A, Ω, W)",
    "Forklare hva spenning og strøm betyr i praksis",
    "Skille mellom likestrøm (DC) og vekselstrøm (AC) på oversiktsnivå",
  ],
  "ohms-lov": [
    "Formulere Ohms lov (U = I × R)",
    "Beregne spenning gitt strøm og motstand",
    "Beregne strøm gitt spenning og motstand",
    "Beregne motstand gitt spenning og strøm",
  ],
  "effekt-energi": [
    "Forklare forskjellen mellom effekt og energi",
    "Beregne effekt med P = U × I",
    "Omregne mellom watt, kilowatt og kilowattimer",
    "Vurdere effektbehov for en enkel belastning",
  ],
  "serie-parallell": [
    "Beskrive seriekobling og totalmotstand",
    "Beskrive parallellkobling og totalmotstand",
    "Forklare at strømmen er lik i serie",
    "Forklare at spenningen er lik i parallell",
  ],
  "kretsskjema-grunnlag": [
    "Tolke et enkelt kretsskjema",
    "Kjenne symboler for spenningskilde, motstand og bryter",
    "Identifisere serie og parallell i et skjema",
    "Relatere skjema til praktisk kobling",
  ],
  risikovurdering: [
    "Forklare formålet med risikovurdering",
    "Identifisere typiske farer i elektroarbeid",
    "Skille mellom lav, medium og høy risiko",
    "Dokumentere risikovurdering i tråd med internkontroll",
  ],
  "arbeid-ved-spenning": [
    "Forklare hovedregelen om spenningsløst arbeid",
    "Kjenne unntak for arbeid ved spenning",
    "Beskrive rutiner for avspenning og sikring",
    "Vurdere når arbeid ved spenning er forsvarlig",
  ],
  "internkontroll-hms": [
    "Forklare hva internkontroll innebærer",
    "Kjenne bedriftens ansvar for HMS",
    "Beskrive dokumentasjonskrav ved arbeidsoppdrag",
    "Relatere internkontroll til FEL og arbeidsmiljøloven",
  ],
  verneutstyr: [
    "Velge egnet verneutstyr til oppdraget",
    "Kjenne kategorier verneutstyr for elektrisk arbeid",
    "Inspektere verneutstyr før bruk",
    "Forklare når spesialverneutstyr kreves",
  ],
  "forstehjelp-strom": [
    "Beskrive første tiltak ved strømgjennomgang",
    "Forklare viktigheten av å frakoble strøm først",
    "Kjenne grunnleggende HLR-rutiner",
    "Vurdere når profesjonell hjelp må tilkalles",
  ],
  "fel-innledning": [
    "Forklare FELs virkeområde (lavspenning)",
    "Skille mellom faglig og ukyndig arbeid",
    "Kjenne plikter for installatør og bruker",
    "Tolke sentrale definisjoner i FEL",
  ],
  "beskyttelse-sjokk": [
    "Forklare beskyttelse ved automatisk utkobling av strømforsyningen",
    "Skille dobbel/isolert beskyttelse og SELV/PELV",
    "Velge riktig beskyttelsestiltak for situasjonen",
    "Kjenne krav til beskyttelse i ulike rom og soner",
  ],
  "overstrom-beskyttelse": [
    "Forklare formålet med overstrømsbeskyttelse",
    "Skille mellom overlast og kortslutning",
    "Velge vern etter belastning og type",
    "Tolke merking på automatsikringer",
  ],
  "jordfeil-rcd": [
    "Forklare hva en jordfeil er",
    "Beskrive funksjonen til RCD/HI",
    "Kjenne når jordfeilvern er påkrevd",
    "Tolke utløsestrøm og testkrav",
  ],
  "rom-soner-ip": [
    "Forklare IP-grad og hva sifrene betyr",
    "Kjenne soner i våtrom (sone 0, 1, 2)",
    "Velge utstyr etter ytre påvirkning",
    "Vurdere beskyttelse mot vann og støv",
  ],
  maleinstrumenter: [
    "Velge riktig instrument for måleoppgaven",
    "Skille multimeter, isolasjonstester og jordingsmåler",
    "Kjenne krav til kalibrering og kontroll",
    "Vurdere målernes begrensninger",
  ],
  "male-spenning-strom": [
    "Måle spenning sikkert med multimeter",
    "Forklare hvordan strøm måles (serie)",
    "Velge riktig måleområde",
    "Unngå farer ved feil bruk av instrument",
  ],
  isolasjonsmotstand: [
    "Forklare hva isolasjonsmotstand måler",
    "Gjennomføre isolasjonsmåling sikkert",
    "Tolke minimumskrav for isolasjon",
    "Dokumentere måleresultater",
  ],
  jordingsmotstand: [
    "Forklare formålet med jordingsmåling",
    "Kjenne typiske krav til jordingsmotstand",
    "Gjennomføre enkel jordingsmåling",
    "Vurdere om jordingsanlegg er tilfredsstillende",
  ],
  "sikker-maling": [
    "Følge sikker målerutine (avspenning, verifisering, måling)",
    "Bruke riktig verneutstyr ved måling",
    "Identifisere typiske målefeil",
    "Vurdere når anlegg er sikkert å måle i",
  ],
  fordelingstavle: [
    "Beskrive hovedkomponenter i en fordelingstavle",
    "Skille hovedbryter, gruppevern og kurser",
    "Forklare funksjonen til overspenningsvern",
    "Kjenne krav til merking og oversikt",
  ],
  "inntak-kurser": [
    "Beskrive oppbygging fra inntak til belastning",
    "Forklare plassering av måler og hovedsikring",
    "Dimensjonere enkel kurs (grunnleggende)",
    "Kjenne krav til kursbetegnelser",
  ],
  "jording-potential": [
    "Forklare formål med jording og potentialutjevning",
    "Skille TN/TT/IT-systemer (oversikt)",
    "Kjenne krav til potentialutjevning i fordelingstavle",
    "Identifisere jord- og nøytralleder",
  ],
  "kabel-dimensjonering": [
    "Velge kabeldimensjon etter belastning (intro)",
    "Kjenne faktorer som påvirker dimensjonering",
    "Tolke kabelmerking (f.eks. PFSP)",
    "Forklare sammenhengen mellom strøm, kabel og vern",
  ],
  "vern-selektivitet": [
    "Forklare formålet med selektivitet",
    "Skille mellom hovedvern og gruppevern",
    "Vurdere enkel koordinering av vern",
    "Kjenne konsekvenser av feil vernvalg",
  ],
};

const SUMMARIES = {
  "elektriske-storrelser":
    "Grunnleggende begreper: spenning, strøm, motstand og effekt med riktige enheter.",
  "ohms-lov": "Sammenhengen mellom spenning, strøm og motstand — grunnleggende beregninger.",
  "effekt-energi": "Effekt (W), energi (Wh/kWh) og sammenhengen med strøm og spenning.",
  "serie-parallell":
    "Hvordan motstand og strøm oppfører seg i serie- og parallellkoblede kretser.",
  "kretsskjema-grunnlag": "Lesing av enkle kretsskjemaer og gjenkjenning av vanlige komponenter.",
  risikovurdering:
    "Systematisk identifisering og vurdering av farer før arbeid i elektriske anlegg.",
  "arbeid-ved-spenning":
    "Når og hvordan arbeid kan utføres ved spenning, og rutiner for spenningsløst arbeid.",
  "internkontroll-hms": "Bedriftens internkontrollsystem og HMS-rutiner for elektroarbeid.",
  verneutstyr: "Valg og bruk av personlig verneutstyr (PPE) ved elektroarbeid.",
  "forstehjelp-strom": "Livreddende førstehjelp ved elektrisk ulykke og strømgjennomgang.",
  "fel-innledning": "Forskrift om elektriske lavspenningsanlegg — hvem, hva og hvorfor.",
  "beskyttelse-sjokk":
    "Beskyttelsestiltak mot elektrisk sjokk etter FEL — dobbel beskyttelse og isolasjon.",
  "overstrom-beskyttelse": "Vern mot overlast og kortslutning — automatisk utkobling.",
  "jordfeil-rcd": "Jordfeilvern (RCD/HI) og beskyttelse mot jordfeilstrøm.",
  "rom-soner-ip": "Ytre påvirkninger, IP-klassifisering og krav i våtrom og utendørs.",
  maleinstrumenter: "Oversikt over vanlige måleinstrumenter og når de brukes.",
  "male-spenning-strom": "Sikker måling av spenning og strøm i lavspenningsanlegg.",
  isolasjonsmotstand: "Måling av isolasjonsmotstand og vurdering av resultater.",
  jordingsmotstand: "Måling av jordingsmotstand og krav til jordingsanlegg.",
  "sikker-maling": "Rutiner for sikker måling — rekkefølge, PPE og feil som må unngås.",
  fordelingstavle: "Oppbygging av fordelingstavle — hovedbryter, vern, kursfordeling.",
  "inntak-kurser": "Fra nettinntak til kurser — måler, inntakskabel og kursfordeling.",
  "jording-potential":
    "Beskyttelsesjording, potentialutjevning og PEN-leder i fordelingssystem.",
  "kabel-dimensjonering": "Grunnleggende kabeldimensjonering etter belastning og forlegning.",
  "vern-selektivitet": "Koordinering av vern og grunnleggende selektivitet.",
};

function loadQuizBank() {
  const py = fs.readFileSync(path.join(__dirname, "generate_phase1_content.py"), "utf8");
  const marker = "QUIZ_BANK: dict[str, list[dict]] = ";
  const start = py.indexOf(marker);
  if (start === -1) throw new Error("QUIZ_BANK not found in generate_phase1_content.py");
  let i = start + marker.length;
  if (py[i] !== "{") throw new Error("QUIZ_BANK parse error");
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
  throw new Error("QUIZ_BANK unclosed brace");
}

const QUIZ_BANK = loadQuizBank();

function parseTheorySections(text) {
  const normalized = text.replace(/\r\n/g, "\n");
  const lessons = {};
  const blocks = normalized.split(/\n## L\d+ — /);
  for (const block of blocks.slice(1)) {
    const slugMatch = block.match(/\*\*Slug:\*\* `([^`]+)`/);
    if (!slugMatch) continue;
    const slug = slugMatch[1];
    const sections = {};
    for (const name of [
      "Introduksjon",
      "Teori",
      "Forklaring",
      "Viktige begreper",
      "Huskeregler",
      "Oppsummering",
    ]) {
      const re = new RegExp(
        `### ${name}\\n\\n([\\s\\S]*?)(?=\\n### |\\n---|$)`
      );
      const m = block.match(re);
      if (m) sections[name.toLowerCase()] = m[1].trim();
    }
    lessons[slug] = sections;
  }
  return lessons;
}

function buildContent(sections) {
  const parts = [];
  if (sections.introduksjon) parts.push("## Introduksjon\n\n" + sections.introduksjon);
  if (sections.teori) parts.push("## Teori\n\n" + sections.teori);
  if (sections.forklaring) parts.push("## Forklaring\n\n" + sections.forklaring);
  if (sections["viktige begreper"]) parts.push("## Viktige begreper\n\n" + sections["viktige begreper"]);
  if (sections.huskeregler) parts.push("## Huskeregler\n\n" + sections.huskeregler);
  return parts.join("\n\n");
}

function sqlQuote(s) {
  return s.replace(/'/g, "''");
}

function generateSql(theory) {
  const lines = [
    "-- Phase 1 lesson content (MVP-1)",
    "-- Run after dev_content.sql in Supabase SQL Editor",
    "-- Fills: lessons.content, lessons.summary, metadata.learning_objectives",
    "",
    "DO $$",
    "DECLARE",
    "  mod_id UUID;",
    "BEGIN",
  ];

  for (const mod of MODULES) {
    lines.push(`  -- Module: ${mod.title}`);
    lines.push(`  SELECT id INTO mod_id FROM public.modules WHERE slug = '${mod.slug}';`);
    lines.push("  IF mod_id IS NULL THEN");
    lines.push(`    RAISE EXCEPTION 'Module not found: ${mod.slug}. Run dev_content.sql first.';`);
    lines.push("  END IF;");
    if (mod.obsolete_slugs.length) {
      const slugs = mod.obsolete_slugs.map((s) => `'${s}'`).join(", ");
      lines.push(
        "  DELETE FROM public.questions WHERE lesson_id IN (",
        "    SELECT id FROM public.lessons WHERE module_id = mod_id AND slug IN (" + slugs + ")",
        "  );",
        "  DELETE FROM public.lessons WHERE module_id = mod_id AND slug IN (" + slugs + ");"
      );
    }
  }

  lines.push("");
  for (const [moduleSlug, sortOrder, slug, title, minutes] of LESSONS) {
    const sections = theory[slug] || {};
    const summary = SUMMARIES[slug];
    const content = buildContent(sections);
    const objectives = OBJECTIVES[slug];
    const mod = MODULES.find((m) => m.slug === moduleSlug);
    const metadata = {
      learning_objectives: objectives,
      competence_refs: mod.competence,
      phase: 1,
      review_status: "approved",
      content_version: "1.0.0",
    };
    const metaJson = JSON.stringify(metadata);
    lines.push(
      `  -- ${moduleSlug}/${slug}`,
      "  INSERT INTO public.lessons (",
      "    module_id, slug, title, summary, content, estimated_minutes, sort_order, is_active, metadata",
      "  )",
      "  SELECT",
      `    (SELECT id FROM public.modules WHERE slug = '${moduleSlug}'),`,
      `    '${slug}',`,
      `    '${sqlQuote(title)}',`,
      `    '${sqlQuote(summary)}',`,
      `    '${sqlQuote(content)}',`,
      `    ${minutes},`,
      `    ${sortOrder},`,
      "    TRUE,",
      `    '${sqlQuote(metaJson)}'::jsonb`,
      "  ON CONFLICT (module_id, slug) DO UPDATE SET",
      "    title = EXCLUDED.title,",
      "    summary = EXCLUDED.summary,",
      "    content = EXCLUDED.content,",
      "    estimated_minutes = EXCLUDED.estimated_minutes,",
      "    sort_order = EXCLUDED.sort_order,",
      "    is_active = EXCLUDED.is_active,",
      "    metadata = EXCLUDED.metadata;",
      ""
    );
  }

  lines.push(
    "END $$;",
    "",
    "-- Verification",
    "SELECT m.slug AS module_slug, l.slug AS lesson_slug, l.title,",
    "       length(l.content) AS content_length,",
    "       l.metadata->'learning_objectives' AS objectives",
    "FROM public.lessons l",
    "JOIN public.modules m ON m.id = l.module_id",
    "WHERE m.slug IN (",
    "  'grunnleggende-elektrisitet', 'sikkerhet', 'fel-forskrifter',",
    "  'maleteknikk', 'installasjon'",
    ")",
    "ORDER BY m.sort_order, l.sort_order;"
  );
  return lines.join("\n");
}

function lessonId(moduleSlug, lessonSlug) {
  return `${moduleSlug}/${lessonSlug}`;
}

function generateQuizMd() {
  const lines = [
    "# El-Teori — Quiz-utkast Phase 1 (MVP-1)",
    "",
    "**Versjon:** 1.1  ",
    "**Dato:** 2026-06-14  ",
    "**Sprint:** 4 — MVP Content Production  ",
    "**Status:** `DRAFT_QUIZ` — revidert etter audit, ikke importert til database  ",
    "",
    "**Omfang:** 25 leksjoner × 4 spørsmål = **100 spørsmål**",
    "",
    "**Leksjon-ID:** `{module_slug}/{lesson_slug}` — løses til database-UUID ved import.",
    "",
    "---",
    "",
  ];
  let qnum = 1;
  for (const [moduleSlug, , slug, title] of LESSONS) {
    const modTitle = MODULES.find((m) => m.slug === moduleSlug).title;
    lines.push(`## ${modTitle} — ${title}`, "", `**Leksjon-ID:** \`${lessonId(moduleSlug, slug)}\``, "");
    for (let i = 0; i < QUIZ_BANK[slug].length; i++) {
      const item = QUIZ_BANK[slug][i];
      lines.push(
        `### Spørsmål ${qnum} (L${i + 1})`,
        "",
        item.q,
        "",
        `A) ${item.a}`,
        `B) ${item.b}`,
        `C) ${item.c}`,
        `D) ${item.d}`,
        "",
        `**Riktig svar:** ${item.correct}`,
        "",
        `**Forklaring:** ${item.exp}`,
        "",
        `**Kompetansemål:** ${item.km}`,
        "",
        `**Leksjon-ID:** \`${lessonId(moduleSlug, slug)}\``,
        "",
        "---",
        ""
      );
      qnum++;
    }
  }
  return lines.join("\n");
}

function generateCoverageMd() {
  const notCovered = [
    "K06 — Lys, varme, energieffektivisering (MVP-2)",
    "K07 — Ekom og nettverk (MVP-3)",
    "K08 — Motor og styring (MVP-3)",
    "K09 — Lokal energiproduksjon (MVP-3)",
    "K10 — Nød/reservestrøm (MVP-3)",
    "K11 — Brannalarm (MVP-3)",
    "K12 — Føringsvei (MVP-3)",
    "K13 — Skjøting (MVP-3)",
    "K16–K19 — YFL/refleksjon (utenfor MVP)",
    "K20 — Dokumentasjon/FDV (MVP-2)",
  ];
  const lessonList = LESSONS.map(
    ([m, , s, t]) => `- \`${lessonId(m, s)}\` — ${t}`
  ).join("\n");
  return `# El-Teori — Innholdsdekning (MVP-1)

**Versjon:** 1.0  
**Dato:** 2026-06-14  
**Sprint:** 4 — MVP Content Production

---

## Oppsummering

| Metrikk | Mål | Status |
|---------|-----|--------|
| Moduler | 5 | ✅ |
| Leksjoner | 25 | ✅ |
| Leksjoner med teori (\`content\`) | 25 | ✅ (seed klar) |
| Quiz-spørsmål (utkast) | 100 | ✅ (QUIZ_DRAFT) |
| Quiz importert | 0 | ⏳ Neste steg |

---

## Moduler MVP-1

| Modul | Slug | Leksjoner | Quiz |
|-------|------|-----------|------|
| Grunnleggende elektrisitet | \`grunnleggende-elektrisitet\` | 5 | 20 |
| Sikkerhet | \`sikkerhet\` | 5 | 20 |
| FEL og forskrifter | \`fel-forskrifter\` | 5 | 20 |
| Måleteknikk | \`maleteknikk\` | 5 | 20 |
| Fordeling og installasjon | \`installasjon\` | 5 | 20 |
| **Sum** | | **25** | **100** |

---

## Kompetansemål dekkes (MVP-1)

| KM | Dekningsgrad | Moduler / leksjoner |
|----|--------------|---------------------|
| K01 | ✅ Delvis–god | sikkerhet, internkontroll-hms, fel-innledning |
| K02 | ✅ God | risikovurdering, fel-* (5 leksjoner), sikkerhet |
| K03 | ✅ God | arbeid-ved-spenning, forstehjelp-strom, sikkerhet |
| K04 | ✅ Delvis | verneutstyr, sikkerhet |
| K05 | ✅ Delvis–god | installasjon (5 leksjoner), overstrom-beskyttelse |
| K14 | ✅ God | maleteknikk (5 leksjoner) |
| K15 | ⚠️ Delvis | isolasjonsmotstand, jordingsmotstand |
| foundation | ✅ God | grunnleggende-elektrisitet (5 leksjoner) |

**Estimat:** 6 av 20 offisielle kompetansemål dekkes **delvis eller godt** i MVP-1.

---

## Kompetansemål dekkes IKKE (MVP-1)

${notCovered.map((x) => `- ${x}`).join("\n")}

---

## Leksjonsliste

${lessonList}

---

## Neste steg

1. Kjør \`supabase/seed/phase1_lessons_content.sql\` i Supabase SQL Editor
2. Faglig review av \`QUIZ_DRAFT_PHASE1.md\`
3. Importer quiz via \`phase1_questions.sql\` (Sprint 5)

---

## Referanser

- [THEORY_CONTENT_DRAFT.md](./THEORY_CONTENT_DRAFT.md)
- [EXAM_PRIORITY.md](./EXAM_PRIORITY.md)
- [QUIZ_DRAFT_PHASE1.md](./QUIZ_DRAFT_PHASE1.md)
- [supabase/seed/phase1_lessons_content.sql](../supabase/seed/phase1_lessons_content.sql)
`;
}

const theoryText = fs.readFileSync(THEORY_PATH, "utf8");
const theory = parseTheorySections(theoryText);
const missing = LESSONS.map(([, , slug]) => slug).filter((slug) => !theory[slug]);
if (missing.length) {
  console.error("Missing theory for slugs:", missing);
  process.exit(1);
}

const sql = generateSql(theory);
fs.mkdirSync(path.dirname(SQL_OUT), { recursive: true });
fs.writeFileSync(SQL_OUT, sql, "utf8");
fs.writeFileSync(QUIZ_OUT, generateQuizMd(), "utf8");
fs.writeFileSync(COVERAGE_OUT, generateCoverageMd(), "utf8");

const quizCount = LESSONS.reduce((n, [, , slug]) => n + QUIZ_BANK[slug].length, 0);
console.log(`Wrote ${SQL_OUT} (${sql.length} bytes)`);
console.log(`Wrote ${QUIZ_OUT}`);
console.log(`Wrote ${COVERAGE_OUT}`);
console.log(`Lessons: ${LESSONS.length}, Quiz items: ${quizCount}`);
