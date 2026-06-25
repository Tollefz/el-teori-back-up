#!/usr/bin/env python3
"""Generate phase1_lessons_content.sql, QUIZ_DRAFT_PHASE1.md from approved theory."""

from __future__ import annotations

import json
import re
from pathlib import Path

ROOT = Path(__file__).resolve().parents[1]
THEORY_PATH = ROOT / "docs" / "THEORY_CONTENT_DRAFT.md"
STRUCTURE_PATH = ROOT / "docs" / "LESSON_STRUCTURE.md"
SQL_OUT = ROOT / "supabase" / "seed" / "phase1_lessons_content.sql"
QUIZ_OUT = ROOT / "docs" / "QUIZ_DRAFT_PHASE1.md"
COVERAGE_OUT = ROOT / "docs" / "CONTENT_COVERAGE.md"

MODULES = [
    {
        "key": "M01",
        "slug": "grunnleggende-elektrisitet",
        "title": "Grunnleggende elektrisitet",
        "competence": ["foundation"],
        "obsolete_slugs": ["intro"],
    },
    {
        "key": "M02",
        "slug": "sikkerhet",
        "title": "Sikkerhet",
        "competence": ["K01", "K02", "K03", "K04"],
        "obsolete_slugs": ["ppe"],
    },
    {
        "key": "M03",
        "slug": "fel-forskrifter",
        "title": "FEL og forskrifter",
        "competence": ["K01", "K02"],
        "obsolete_slugs": [],
    },
    {
        "key": "M04",
        "slug": "maleteknikk",
        "title": "Måleteknikk",
        "competence": ["K14", "K15"],
        "obsolete_slugs": [],
    },
    {
        "key": "M05",
        "slug": "installasjon",
        "title": "Fordeling og installasjon",
        "competence": ["K05"],
        "obsolete_slugs": [],
    },
]

LESSONS = [
    # M01
    ("grunnleggende-elektrisitet", 1, "elektriske-storrelser", "Elektriske størrelser og enheter", 10),
    ("grunnleggende-elektrisitet", 2, "ohms-lov", "Ohms lov", 10),
    ("grunnleggende-elektrisitet", 3, "effekt-energi", "Effekt og energi", 10),
    ("grunnleggende-elektrisitet", 4, "serie-parallell", "Seriekobling og parallellkobling", 10),
    ("grunnleggende-elektrisitet", 5, "kretsskjema-grunnlag", "Grunnleggende kretsskjemaer", 10),
    # M02
    ("sikkerhet", 1, "risikovurdering", "Risikovurdering", 10),
    ("sikkerhet", 2, "arbeid-ved-spenning", "Arbeid ved spenning vs. spenningsløst", 10),
    ("sikkerhet", 3, "internkontroll-hms", "Internkontroll og HMS", 10),
    ("sikkerhet", 4, "verneutstyr", "Personlig verneutstyr", 8),
    ("sikkerhet", 5, "forstehjelp-strom", "Førstehjelp ved strømgjennomgang", 8),
    # M03
    ("fel-forskrifter", 1, "fel-innledning", "FEL — virkeområde og definisjoner", 12),
    ("fel-forskrifter", 2, "beskyttelse-sjokk", "Beskyttelse mot elektrisk sjokk", 12),
    ("fel-forskrifter", 3, "overstrom-beskyttelse", "Overstrømsbeskyttelse", 10),
    ("fel-forskrifter", 4, "jordfeil-rcd", "Jordfeil og RCD", 10),
    ("fel-forskrifter", 5, "rom-soner-ip", "Rom, soner og IP-grad", 10),
    # M04
    ("maleteknikk", 1, "maleinstrumenter", "Måleinstrumenter og valg", 10),
    ("maleteknikk", 2, "male-spenning-strom", "Måling av spenning og strøm", 10),
    ("maleteknikk", 3, "isolasjonsmotstand", "Isolasjonsmotstand", 10),
    ("maleteknikk", 4, "jordingsmotstand", "Jordingsmotstand", 10),
    ("maleteknikk", 5, "sikker-maling", "Sikker måleteknikk", 8),
    # M05
    ("installasjon", 1, "fordelingstavle", "Fordelingstavle og oppbygging", 10),
    ("installasjon", 2, "inntak-kurser", "Inntak og kurser", 10),
    ("installasjon", 3, "jording-potential", "Jording og potentialutjevning", 10),
    ("installasjon", 4, "kabel-dimensjonering", "Kabel og dimensjonering (grunnlag)", 12),
    ("installasjon", 5, "vern-selektivitet", "Vern og selektivitet (intro)", 10),
]

OBJECTIVES: dict[str, list[str]] = {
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
    "risikovurdering": [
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
    "verneutstyr": [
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
    "maleinstrumenter": [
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
    "isolasjonsmotstand": [
        "Forklare hva isolasjonsmotstand måler",
        "Gjennomføre isolasjonsmåling sikkert",
        "Tolke minimumskrav for isolasjon",
        "Dokumentere måleresultater",
    ],
    "jordingsmotstand": [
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
    "fordelingstavle": [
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
}

SUMMARIES: dict[str, str] = {
    "elektriske-storrelser": "Grunnleggende begreper: spenning, strøm, motstand og effekt med riktige enheter.",
    "ohms-lov": "Sammenhengen mellom spenning, strøm og motstand — grunnleggende beregninger.",
    "effekt-energi": "Effekt (W), energi (Wh/kWh) og sammenhengen med strøm og spenning.",
    "serie-parallell": "Hvordan motstand og strøm oppfører seg i serie- og parallellkoblede kretser.",
    "kretsskjema-grunnlag": "Lesing av enkle kretsskjemaer og gjenkjenning av vanlige komponenter.",
    "risikovurdering": "Systematisk identifisering og vurdering av farer før arbeid i elektriske anlegg.",
    "arbeid-ved-spenning": "Når og hvordan arbeid kan utføres ved spenning, og rutiner for spenningsløst arbeid.",
    "internkontroll-hms": "Bedriftens internkontrollsystem og HMS-rutiner for elektroarbeid.",
    "verneutstyr": "Valg og bruk av personlig verneutstyr (PPE) ved elektroarbeid.",
    "forstehjelp-strom": "Livreddende førstehjelp ved elektrisk ulykke og strømgjennomgang.",
    "fel-innledning": "Forskrift om elektriske lavspenningsanlegg — hvem, hva og hvorfor.",
    "beskyttelse-sjokk": "Beskyttelsestiltak mot elektrisk sjokk etter FEL — dobbel beskyttelse og isolasjon.",
    "overstrom-beskyttelse": "Vern mot overlast og kortslutning — automatisk utkobling.",
    "jordfeil-rcd": "Jordfeilvern (RCD/HI) og beskyttelse mot jordfeilstrøm.",
    "rom-soner-ip": "Ytre påvirkninger, IP-klassifisering og krav i våtrom og utendørs.",
    "maleinstrumenter": "Oversikt over vanlige måleinstrumenter og når de brukes.",
    "male-spenning-strom": "Sikker måling av spenning og strøm i lavspenningsanlegg.",
    "isolasjonsmotstand": "Måling av isolasjonsmotstand og vurdering av resultater.",
    "jordingsmotstand": "Måling av jordingsmotstand og krav til jordingsanlegg.",
    "sikker-maling": "Rutiner for sikker måling — rekkefølge, PPE og feil som må unngås.",
    "fordelingstavle": "Oppbygging av fordelingstavle — hovedbryter, vern, kursfordeling.",
    "inntak-kurser": "Fra nettinntak til kurser — måler, inntakskabel og kursfordeling.",
    "jording-potential": "Beskyttelsesjording, potentialutjevning og PEN-leder i fordelingssystem.",
    "kabel-dimensjonering": "Grunnleggende kabeldimensjonering etter belastning og forlegning.",
    "vern-selektivitet": "Koordinering av vern og grunnleggende selektivitet.",
}


def parse_theory_sections(text: str) -> dict[str, dict[str, str]]:
    lessons: dict[str, dict[str, str]] = {}
    normalized = text.replace("\r\n", "\n")
    blocks = re.split(r"\n## L\d+ — ", normalized)
    for block in blocks[1:]:
        slug_match = re.search(r"\*\*Slug:\*\* `([^`]+)`", block)
        if not slug_match:
            continue
        slug = slug_match.group(1)
        sections = {}
        for name in [
            "Introduksjon",
            "Teori",
            "Forklaring",
            "Viktige begreper",
            "Huskeregler",
            "Oppsummering",
        ]:
            pattern = rf"### {name}\n\n(.*?)(?=\n### |\n---|$)"
            m = re.search(pattern, block, re.DOTALL)
            if m:
                sections[name.lower()] = m.group(1).strip()
        lessons[slug] = sections
    return lessons


def build_content(sections: dict[str, str]) -> str:
    parts = []
    if sections.get("introduksjon"):
        parts.append("## Introduksjon\n\n" + sections["introduksjon"])
    if sections.get("teori"):
        parts.append("## Teori\n\n" + sections["teori"])
    if sections.get("forklaring"):
        parts.append("## Forklaring\n\n" + sections["forklaring"])
    if sections.get("viktige begreper"):
        parts.append("## Viktige begreper\n\n" + sections["viktige begreper"])
    if sections.get("huskeregler"):
        parts.append("## Huskeregler\n\n" + sections["huskeregler"])
    return "\n\n".join(parts)


def sql_quote(s: str) -> str:
    return s.replace("'", "''")


def generate_sql(theory: dict[str, dict[str, str]]) -> str:
    lines = [
        "-- Phase 1 lesson content (MVP-1)",
        "-- Run after dev_content.sql in Supabase SQL Editor",
        "-- Fills: lessons.content, lessons.summary, metadata.learning_objectives",
        "",
        "DO $$",
        "DECLARE",
        "  mod_id UUID;",
        "BEGIN",
    ]

    for mod in MODULES:
        lines.append(f"  -- Module: {mod['title']}")
        lines.append(
            f"  SELECT id INTO mod_id FROM public.modules WHERE slug = '{mod['slug']}';"
        )
        lines.append("  IF mod_id IS NULL THEN")
        lines.append(
            f"    RAISE EXCEPTION 'Module not found: {mod['slug']}. Run dev_content.sql first.';"
        )
        lines.append("  END IF;")
        if mod["obsolete_slugs"]:
            slugs = ", ".join(f"'{s}'" for s in mod["obsolete_slugs"])
            lines.extend(
                [
                    f"  DELETE FROM public.questions WHERE lesson_id IN (",
                    f"    SELECT id FROM public.lessons WHERE module_id = mod_id AND slug IN ({slugs})",
                    "  );",
                    f"  DELETE FROM public.lessons WHERE module_id = mod_id AND slug IN ({slugs});",
                ]
            )

    lines.append("")
    for module_slug, sort_order, slug, title, minutes in LESSONS:
        sections = theory.get(slug, {})
        summary = SUMMARIES[slug]
        content = build_content(sections)
        objectives = OBJECTIVES[slug]
        mod = next(m for m in MODULES if m["slug"] == module_slug)
        metadata = {
            "learning_objectives": objectives,
            "competence_refs": mod["competence"],
            "phase": 1,
            "review_status": "approved",
            "content_version": "1.0.0",
        }
        meta_json = json.dumps(metadata, ensure_ascii=False)
        lines.extend(
            [
                f"  -- {module_slug}/{slug}",
                "  INSERT INTO public.lessons (",
                "    module_id, slug, title, summary, content, estimated_minutes, sort_order, is_active, metadata",
                "  )",
                "  SELECT",
                f"    (SELECT id FROM public.modules WHERE slug = '{module_slug}'),",
                f"    '{slug}',",
                f"    '{sql_quote(title)}',",
                f"    '{sql_quote(summary)}',",
                f"    '{sql_quote(content)}',",
                f"    {minutes},",
                f"    {sort_order},",
                "    TRUE,",
                f"    '{sql_quote(meta_json)}'::jsonb",
                "  ON CONFLICT (module_id, slug) DO UPDATE SET",
                "    title = EXCLUDED.title,",
                "    summary = EXCLUDED.summary,",
                "    content = EXCLUDED.content,",
                "    estimated_minutes = EXCLUDED.estimated_minutes,",
                "    sort_order = EXCLUDED.sort_order,",
                "    is_active = EXCLUDED.is_active,",
                "    metadata = EXCLUDED.metadata;",
                "",
            ]
        )

    lines.extend(
        [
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
            "ORDER BY m.sort_order, l.sort_order;",
        ]
    )
    return "\n".join(lines)


# Quiz bank: 4 questions per lesson slug
QUIZ_BANK: dict[str, list[dict]] = {
    "elektriske-storrelser": [
        {
            "q": "Hva er enheten for elektrisk spenning?",
            "a": "Volt (V)", "b": "Ampere (A)", "c": "Ohm (Ω)", "d": "Watt (W)",
            "correct": "A", "exp": "Spenning måles i volt (V).", "km": "foundation",
        },
        {
            "q": "Hvilken spenning er normal fase–nøytral i norske boliganlegg?",
            "a": "230 V", "b": "400 V", "c": "110 V", "d": "24 V",
            "correct": "A", "exp": "Standard nettspenning fase–nøytral er 230 V AC.", "km": "foundation",
        },
        {
            "q": "Hva måles i ampere (A)?",
            "a": "Strøm", "b": "Spenning", "c": "Motstand", "d": "Effekt",
            "correct": "A", "exp": "Strøm (I) måles i ampere.", "km": "foundation",
        },
        {
            "q": "Hvilken type strøm leverer det norske fordelingsnettet?",
            "a": "Vekselstrøm (AC)", "b": "Likestrøm (DC)", "c": "Pulsstrøm", "d": "Ingen av delene",
            "correct": "A", "exp": "Norsk lavspenning er vekselstrøm.", "km": "foundation",
        },
    ],
    "ohms-lov": [
        {
            "q": "Ohms lov er:",
            "a": "U = I × R", "b": "P = U × I", "c": "R = P × I", "d": "I = P × R",
            "correct": "A", "exp": "Ohms lov: spenning = strøm × motstand.", "km": "foundation",
        },
        {
            "q": "En last har R = 23 Ω og U = 230 V. Hva er strømmen?",
            "a": "10 A", "b": "5 A", "c": "23 A", "d": "230 A",
            "correct": "A", "exp": "I = U/R = 230/23 = 10 A.", "km": "foundation",
        },
        {
            "q": "Hva skjer med strømmen hvis motstanden reduseres og spenningen er uendret?",
            "a": "Strømmen øker", "b": "Strømmen reduseres", "c": "Strømmen er uendret", "d": "Strømmen blir null",
            "correct": "A", "exp": "I = U/R — lavere R gir høyere I.", "km": "foundation",
        },
        {
            "q": "Kortslutning innebærer typisk:",
            "a": "Svært lav motstand og høy strøm", "b": "Høy motstand og lav strøm", "c": "Ingen strøm", "d": "Konstant effekt",
            "correct": "A", "exp": "Kortslutning gir nær 0 Ω og farlig høy strøm.", "km": "foundation",
        },
    ],
    "effekt-energi": [
        {
            "q": "Hva er grunnformelen for effekt ved resistiv belastning?",
            "a": "P = U × I", "b": "P = U / I", "c": "P = R × I", "d": "P = U² × R",
            "correct": "A", "exp": "P = U × I gjelder for resistiv belastning (DC og resistiv AC).", "km": "foundation",
        },
        {
            "q": "2000 W i 2 timer gir energiforbruk på:",
            "a": "4 kWh", "b": "2 kWh", "c": "4000 kWh", "d": "1 kWh",
            "correct": "A", "exp": "E = P × t = 2 kW × 2 h = 4 kWh.", "km": "foundation",
        },
        {
            "q": "Effekt måles i:",
            "a": "Watt (W)", "b": "Wattime (Wh)", "c": "Joule per time", "d": "Voltampere time",
            "correct": "A", "exp": "Effekt er W; energi er Wh/kWh.", "km": "foundation",
        },
        {
            "q": "230 V og 10 A gir effekt:",
            "a": "2300 W", "b": "23 W", "c": "230 W", "d": "0,043 W",
            "correct": "A", "exp": "P = U × I = 230 × 10 = 2300 W.", "km": "foundation",
        },
    ],
    "serie-parallell": [
        {
            "q": "I seriekobling er strømmen:",
            "a": "Lik gjennom alle elementer", "b": "Delt likt", "c": "Alltid null", "d": "Avhengig av spenning alene",
            "correct": "A", "exp": "Serie: samme strøm i hele kretsen.", "km": "foundation",
        },
        {
            "q": "I parallellkobling er spenningen over hver gren:",
            "a": "Den samme", "b": "Delt likt", "c": "Alltid 0 V", "d": "Summen av alle spenninger",
            "correct": "A", "exp": "Parallell: lik spenning over grener.", "km": "foundation",
        },
        {
            "q": "Boligkurser er normalt koblet:",
            "a": "Parallelt", "b": "Serielt", "c": "Blandet serie kun", "d": "Utelukkende i serie",
            "correct": "A", "exp": "Hver kurs får 230 V parallelt.", "km": "foundation",
        },
        {
            "q": "Totalmotstand i serie:",
            "a": "Øker (sum av motstander)", "b": "Synker", "c": "Er alltid 0", "d": "Er uavhengig av antall",
            "correct": "A", "exp": "R_total = R1 + R2 + ... i serie.", "km": "foundation",
        },
    ],
    "kretsskjema-grunnlag": [
        {
            "q": "Enlinjeskjema viser:",
            "a": "Oversikt over kretser og komponenter", "b": "Kun fysisk plassering", "c": "Kun jordingsmotstand", "d": "Kun priser",
            "correct": "A", "exp": "Enlinjeskjema er oversikt over elektrisk sammenheng.", "km": "foundation",
        },
        {
            "q": "Hovedstrømvei i en enkel krets går fra:",
            "a": "Fase (L) via last til nøytral (N)", "b": "N til PE uten last", "c": "PE til L direkte", "d": "Jord til jord",
            "correct": "A", "exp": "Normal strømvei: L → last → N.", "km": "foundation",
        },
        {
            "q": "Bryter skal normalt plasseres i:",
            "a": "Faseleder (L)", "b": "Nøytralleder (N) alene", "c": "PE", "d": "PEN etter splitt",
            "correct": "A", "exp": "Bryter bryter fase — aldri kun nøytral.", "km": "foundation",
        },
        {
            "q": "Kretsskjema viser:",
            "a": "Elektrisk sammenheng, ikke nødvendigvis fysisk plassering", "b": "Kun romplassering", "c": "Kun kabelpris", "d": "Kun arbeidstid",
            "correct": "A", "exp": "Skjema ≠ fysisk layout.", "km": "foundation",
        },
    ],
    "risikovurdering": [
        {
            "q": "Formålet med risikovurdering er å:",
            "a": "Identifisere farer og velge tiltak før arbeid", "b": "Unngå all dokumentasjon", "c": "Alltid arbeide ved spenning", "d": "Erstatte vern i tavle",
            "correct": "A", "exp": "Risikovurdering forebygger skader.", "km": "K01",
        },
        {
            "q": "Risiko vurderes som kombinasjon av:",
            "a": "Sannsynlighet og konsekvens", "b": "Spenning og strøm", "c": "Kabel og vern", "d": "Pris og tid",
            "correct": "A", "exp": "Risiko = sannsynlighet × konsekvens.", "km": "K01",
        },
        {
            "q": "Typisk fare i elektroarbeid inkluderer:",
            "a": "Elektrisk sjokk og brann", "b": "Kun ergonomiske belastninger uten elektrisk risiko", "c": "Kun administrative forsinkelser", "d": "Kun kosmetiske skader på utstyr",
            "correct": "A", "exp": "Sjokk, brann og lysbue er typiske farer ved elektroarbeid.", "km": "K02",
        },
        {
            "q": "Risikovurdering skal:",
            "a": "Dokumenteres", "b": "Kun gjøres muntlig uten etterprøvbarhet", "c": "Erstattes av vern i fordelingstavle", "d": "Utelates ved rutineoppgaver",
            "correct": "A", "exp": "Dokumentasjon er del av internkontroll (K01).", "km": "K01",
        },
    ],
    "arbeid-ved-spenning": [
        {
            "q": "Hovedregelen for arbeid i elektriske anlegg er:",
            "a": "Spenningsløst arbeid", "b": "Alltid arbeid ved spenning", "c": "Arbeid uten verktøy", "d": "Arbeid uten HMS",
            "correct": "A", "exp": "Spenningsløst er hovedregelen.", "km": "K03",
        },
        {
            "q": "Før berøring av ledere skal du:",
            "a": "Avspenne, sikre og verifisere spenningsløst", "b": "Kun slå av lysbryter", "c": "Anta at kursen er død", "d": "Måle isolasjon først uten avspenning",
            "correct": "A", "exp": "Fem steg-regelen inkluderer verifikasjon med spenningsprøver.", "km": "K03",
        },
        {
            "q": "Arbeid ved spenning er:",
            "a": "Unntak med særskilte rutiner", "b": "Standard uten krav", "c": "Tillatt for alle med isolerte verktøy", "d": "Normal praksis uten risikovurdering",
            "correct": "A", "exp": "Unntak krever rutiner, risikovurdering og kompetanse.", "km": "K03",
        },
        {
            "q": "Bryter i stue garanterer ikke alltid:",
            "a": "At anlegget er spenningsløst", "b": "At lyset er av", "c": "At rommet er mørkt", "d": "At bryteren ser pen ut",
            "correct": "A", "exp": "Kontaktfeil eller feil kobling kan gi spenning likevel.", "km": "K03",
        },
    ],
    "internkontroll-hms": [
        {
            "q": "Internkontroll innebærer at bedriften skal:",
            "a": "Systematisk kartlegge farer og ha rutiner", "b": "Kun dokumentere etter ulykker", "c": "Overlate all HMS til den enkelte montør", "d": "Kun følge leverandørmanualer uten egne rutiner",
            "correct": "A", "exp": "Internkontroll = systematisk HMS-arbeid.", "km": "K01",
        },
        {
            "q": "FEL sier hva som skal oppfylles; internkontroll sier:",
            "a": "Hvordan bedriften gjør det i praksis", "b": "Kun pris", "c": "Kun farge på verktøy", "d": "Ingenting",
            "correct": "A", "exp": "Internkontroll implementerer krav.", "km": "K01",
        },
        {
            "q": "HMS står for:",
            "a": "Helse, miljø og sikkerhet", "b": "Høy spenning og motstand", "c": "Hurtig montasje standard", "d": "Hovedsikring og måler",
            "correct": "A", "exp": "HMS = helse, miljø og sikkerhet.", "km": "K01",
        },
        {
            "q": "Dokumentasjon av arbeidsoppdrag er viktig fordi:",
            "a": "Det viser at rutiner er fulgt", "b": "Det erstatter behov for opplæring", "c": "Det gjør FEL-krav overflødige", "d": "Det kun er et salgsargument",
            "correct": "A", "exp": "Dokumentasjon underbygger K01/K20.", "km": "K01",
        },
    ],
    "verneutstyr": [
        {
            "q": "PPE står for:",
            "a": "Personlig verneutstyr", "b": "Potensiell parallell effekt", "c": "Primær parallell enhet", "d": "Permanent pen jording",
            "correct": "A", "exp": "PPE = personal protective equipment.", "km": "K04",
        },
        {
            "q": "Vanlige arbeidshansker beskytter:",
            "a": "Mot kutt — ikke primært mot elektrisk sjokk", "b": "Mot all høyspenning", "c": "Mot alt", "d": "Ikke noe",
            "correct": "A", "exp": "PPE erstatter ikke spenningsløst arbeid.", "km": "K04",
        },
        {
            "q": "Før bruk av verneutstyr skal du:",
            "a": "Inspisere tilstand og gyldighet", "b": "Bruke det uten kontroll hvis det ser rent ut", "c": "Dele med kollega uten merking", "d": "Lagre det sammen med skarpe verktøy",
            "correct": "A", "exp": "Inspeksjon før hver bruk.", "km": "K04",
        },
        {
            "q": "Vernesko på byggeplass er:",
            "a": "Grunnleggende PPE", "b": "Valgfritt for korte oppdrag", "c": "Kun nødvendig ved høyspenning", "d": "Erstattet av vanlige joggesko utendørs",
            "correct": "A", "exp": "Vernesko er minimum på anlegg.", "km": "K04",
        },
    ],
    "forstehjelp-strom": [
        {
            "q": "Første tiltak ved strømgjennomgang er:",
            "a": "Slå av strømmen / skille offeret fra spenning", "b": "Gi vann for å «lade ut» kroppen", "c": "Berøre offeret for å vurdere puls", "d": "Flytte offeret umiddelbart uten å sikre strøm",
            "correct": "A", "exp": "Frakoble spenning uten å bli offer selv.", "km": "K03",
        },
        {
            "q": "Ved strømgjennomgang skal du ringe:",
            "a": "113", "b": "110", "c": "1881", "d": "Ingen",
            "correct": "A", "exp": "113 ved akutt medisinsk nødsituasjon.", "km": "K03",
        },
        {
            "q": "Person som har fått strømgjennomgang skal:",
            "a": "Alltid vurderes av helsepersonell", "b": "Aldri til lege", "c": "Kun sendes hjem uten kontroll", "d": "Ignoreres hvis de kan gå",
            "correct": "A", "exp": "Indre skader kan komme senere.", "km": "K03",
        },
        {
            "q": "HLR skal startes når:",
            "a": "Personen ikke puster normalt", "b": "Personen har smerter i finger", "c": "Personen er trøtt", "d": "Personen ber om det uten nød",
            "correct": "A", "exp": "HLR ved fravær av normal pust.", "km": "K03",
        },
    ],
    "fel-innledning": [
        {
            "q": "FEL gjelder for:",
            "a": "Elektriske lavspenningsanlegg", "b": "Kun høyspenningsanlegg over 22 kV", "c": "Kun tele- og datanett uten strøm", "d": "Kun mobile batterianlegg",
            "correct": "A", "exp": "FEL = forskrift om elektriske lavspenningsanlegg.", "km": "K02",
        },
        {
            "q": "Faglig arbeid på elektriske anlegg skal utføres av:",
            "a": "Registrert elvirksomhet", "b": "Enhver uten krav", "c": "Kun bruker", "d": "Kun nettselskap",
            "correct": "A", "exp": "Faglig vs. ukyndig arbeid — K01/K02.", "km": "K01",
        },
        {
            "q": "Samsvarserklæring dokumenterer at:",
            "a": "Anlegg oppfyller krav", "b": "Anlegg er gratis", "c": "Anlegg er gammelt", "d": "Anlegg ikke trenger vedlikehold",
            "correct": "A", "exp": "Samsvarserklæring ved ferdigstillelse/endring.", "km": "K01",
        },
        {
            "q": "NEK 400 er:",
            "a": "Norm som viser hvordan FEL oppfylles praktisk", "b": "Erstatning for arbeidsmiljøloven", "c": "Valgfri veiledning uten teknisk status", "d": "Norm kun for industrielle motoranlegg",
            "correct": "A", "exp": "FEL = krav; NEK 400 = metode/norm.", "km": "K02",
        },
    ],
    "beskyttelse-sjokk": [
        {
            "q": "Grunnleggende beskyttelse mot sjokk inkluderer:",
            "a": "Isolasjon og kapsling", "b": "Kun maling", "c": "Kun merking", "d": "Ingen tiltak",
            "correct": "A", "exp": "Grunnleggende = isolasjon; feilbeskyttelse = utkobling.", "km": "K02",
        },
        {
            "q": "Feilbeskyttelse i TN-anlegg omfatter blant annet typisk:",
            "a": "Automatisk utkobling ved jordfeil", "b": "Kun synlig advarselsmerking", "c": "Kun bruk av 230 V i alle soner", "d": "Kun ekstra tykk kabel uten vern",
            "correct": "A", "exp": "Jordfeilvern og rask utkobling er sentral feilbeskyttelse.", "km": "K02",
        },
        {
            "q": "SELV er:",
            "a": "Sikker ekstra lav spenning", "b": "Alltid 230 V", "c": "Samme som PEN", "d": "Kun for motor",
            "correct": "A", "exp": "SELV/PELV er beskyttelsestiltak.", "km": "K02",
        },
        {
            "q": "Dobbelt eller forsterket isolasjon er:",
            "a": "Beskyttelsestiltak", "b": "Kun dekor", "c": "Kun for høyspenning uten regler", "d": "Forbudt",
            "correct": "A", "exp": "Dobbelt isolasjon som feilbeskyttelse/konstruksjon.", "km": "K02",
        },
    ],
    "overstrom-beskyttelse": [
        {
            "q": "Overstrømsvern skal beskytte mot:",
            "a": "Overlast og kortslutning", "b": "Kun overspenning fra lyn", "c": "Kun jordfeil uten overstrøm", "d": "Kun spenningsfall i lange kurser",
            "correct": "A", "exp": "Overstrøm = for høy strøm over tid eller kortslutning.", "km": "K02",
        },
        {
            "q": "B16 på automatsikring betyr typisk:",
            "a": "Kurve B, 16 A nominell strøm", "b": "16 kW", "c": "16 V", "d": "16 mm kabel alltid",
            "correct": "A", "exp": "B = utløsekarakteristikk; 16 = In.", "km": "K02",
        },
        {
            "q": "Kortslutning gir:",
            "a": "Svært høy strøm på kort tid", "b": "Ingen strøm", "c": "Kun lav strøm over lang tid", "d": "Kun høy spenning uten strøm",
            "correct": "A", "exp": "Kortslutning krever rask magnetisk utløsning.", "km": "K02",
        },
        {
            "q": "Vern skal dimensjoneres i forhold til:",
            "a": "Kabel og belastning", "b": "Kun farge", "c": "Kun merke på verktøy", "d": "Kun romstørrelse",
            "correct": "A", "exp": "Koordinering vern-kabel-belastning (K05).", "km": "K05",
        },
    ],
    "jordfeil-rcd": [
        {
            "q": "RCD/HI måler:",
            "a": "Differansestrøm (lekkasje)", "b": "Kun total strøm uten differanse", "c": "Kun temperatur", "d": "Kun luftfuktighet",
            "correct": "A", "exp": "Jordfeilvern reagerer på lekkasjestrøm.", "km": "K02",
        },
        {
            "q": "Typisk personvern i bolig er RCD med:",
            "a": "30 mA", "b": "300 A", "c": "30 A", "d": "3000 mA",
            "correct": "A", "exp": "30 mA er standard personbeskyttelse.", "km": "K02",
        },
        {
            "q": "Jordfeil oppstår når strøm:",
            "a": "Lekker til jord via feil", "b": "Kun går i nøytral planlagt", "c": "Alltid er null", "d": "Kun er DC",
            "correct": "A", "exp": "Uønsket strømvei til jord.", "km": "K02",
        },
        {
            "q": "RCD testknapp skal brukes:",
            "a": "Regelmessig (typisk månedlig av bruker)", "b": "Aldri", "c": "Kun ved installasjon uten videre", "d": "Kun når vernet er defekt",
            "correct": "A", "exp": "Test av mekanisme — ikke full funksjonstest alene.", "km": "K02",
        },
    ],
    "rom-soner-ip": [
        {
            "q": "IP-grad angir beskyttelse mot:",
            "a": "Faste partikler og vann", "b": "Kun pris", "c": "Kun spenning", "d": "Kun strøm",
            "correct": "A", "exp": "IP = ingress protection.", "km": "K02",
        },
        {
            "q": "I våtrom sone 0 gjelder:",
            "a": "230 V er forbudt — kun SELV ≤ 12 V AC", "b": "Alle stikk uten krav", "c": "Ingen regler", "d": "Kun høyspenning",
            "correct": "A", "exp": "Sone 0 har strengest krav.", "km": "K02",
        },
        {
            "q": "IP44 betyr blant annet beskyttelse mot:",
            "a": "Sprut fra alle retninger", "b": "Nedsenking i vann (IPX7)", "c": "Kun støv uten vannbeskyttelse", "d": "Eksplosive atmosfærer (ATEX)",
            "correct": "A", "exp": "Andre siffer = vannbeskyttelse mot sprut.", "km": "K02",
        },
        {
            "q": "Utendørs utstyr bør typisk ha:",
            "a": "Høyere IP-grad enn innendørs tørt rom", "b": "Lavere IP enn innendørs", "c": "IP00", "d": "Ingen kapsling",
            "correct": "A", "exp": "Ytre påvirkninger krever høyere IP.", "km": "K02",
        },
    ],
    "maleinstrumenter": [
        {
            "q": "For isolasjonsmåling brukes typisk:",
            "a": "Isolasjonstester (megger)", "b": "Kun ohmmeter på live kurs", "c": "Kun termometer", "d": "Kun barometer",
            "correct": "A", "exp": "Megger bruker høy DC testspenning på avspent kurs.", "km": "K14",
        },
        {
            "q": "Multimeter brukes blant annet til:",
            "a": "Spenning, strøm og motstand", "b": "Kun jordingsmotstand uten riktig instrument", "c": "Kun fukt", "d": "Kun trykk",
            "correct": "A", "exp": "Multimeter er allround — velg riktig modus.", "km": "K14",
        },
        {
            "q": "Spenningsprøver brukes til:",
            "a": "Verifisere spenningsløs tilstand", "b": "Måle isolasjon", "c": "Skjøte kabel", "d": "Male tavle",
            "correct": "A", "exp": "Dedikert instrument for sikker avspenningskontroll.", "km": "K14",
        },
        {
            "q": "Måleinstrumenter skal:",
            "a": "Være egnet for målepunkt (CAT) og kalibrert/kontrollert", "b": "Aldri kontrolleres", "c": "Deles uten merking", "d": "Brukes i ohms-modus på live kurs",
            "correct": "A", "exp": "CAT-kategori og kalibrering.", "km": "K14",
        },
    ],
    "male-spenning-strom": [
        {
            "q": "Spenning måles:",
            "a": "Parallelt med kretsen", "b": "Serielt i kretsen", "c": "Kun med megger på live", "d": "Kun med hammer",
            "correct": "A", "exp": "Spenning parallellelt; strøm serie/tang.", "km": "K14",
        },
        {
            "q": "Strøm måles best med strømtang ved:",
            "a": "Én leder om gangen", "b": "Hele kabelen med begge ledere", "c": "Kun PE", "d": "Kun jordspyd uten leder",
            "correct": "A", "exp": "Tang krever enkeltleder for riktig avlesning.", "km": "K14",
        },
        {
            "q": "Feil modus på multimeter ved spenning kan:",
            "a": "Gi farlig feil eller kortslutning", "b": "Alltid være ufarlig", "c": "Gi bedre resultat", "d": "Ikke ha betydning",
            "correct": "A", "exp": "Alltid bekreft modus og område.", "km": "K14",
        },
        {
            "q": "0 V målt kan bety:",
            "a": "Spenningsløst eller åpen krets — må tolkes i sammenheng", "b": "Alltid trygt å berøre", "c": "Alltid kortslutning", "d": "Alltid jordfeil",
            "correct": "A", "exp": "Kontekst og flere målinger nødvendig.", "km": "K14",
        },
    ],
    "isolasjonsmotstand": [
        {
            "q": "Isolasjonsmotstand måles typisk i:",
            "a": "MΩ (megohm)", "b": "kW", "c": "km", "d": "Hz",
            "correct": "A", "exp": "Høy isolasjon = høy MΩ.", "km": "K14",
        },
        {
            "q": "Isolasjonsmåling utføres på:",
            "a": "Avspent kurs uten tilkoblet elektronikk", "b": "Live anlegg med alt tilkoblet", "c": "Kun under regn", "d": "Kun med spenning på",
            "correct": "A", "exp": "Avspenn og isoler fra sensitive utstyr.", "km": "K14",
        },
        {
            "q": "Lav isolasjonsmotstand indikerer:",
            "a": "Mulig feil i isolasjon — fare for jordfeil", "b": "Perfekt anlegg alltid", "c": "Kun kosmetisk feil", "d": "Ingen betydning",
            "correct": "A", "exp": "Lav MΩ krever feilsøk før idrift.", "km": "K15",
        },
        {
            "q": "Resultat av isolasjonsmåling skal:",
            "a": "Dokumenteres", "b": "Glemmes", "c": "Aldri noteres", "d": "Kun sies muntlig uten logg",
            "correct": "A", "exp": "Verifikasjon krever dokumentasjon (K14/K20).", "km": "K14",
        },
    ],
    "jordingsmotstand": [
        {
            "q": "Formålet med jordingsmåling er å verifisere:",
            "a": "At feilstrøm har vei til jord slik at vern utløser", "b": "Kun spenning på fase", "c": "Kun effektforbruk", "d": "Kun belysningsnivå",
            "correct": "A", "exp": "Lav loop impedance / god jord er nødvendig.", "km": "K14",
        },
        {
            "q": "PE-leder er:",
            "a": "Beskyttelsesjord", "b": "Faseleder", "c": "Nøytralleder som bærer arbeidstrøm", "d": "Signalleder for styring",
            "correct": "A", "exp": "PE = protective earth.", "km": "K05",
        },
        {
            "q": "Jordingsmåling er del av:",
            "a": "Verifikasjon ved ferdigstillelse/feilsøking", "b": "Kun visuell kontroll av kabel farge", "c": "Kun prosjekteringsfase uten feltmåling", "d": "Kun intern revisjon uten teknisk måling",
            "correct": "A", "exp": "K14/K15 verifikasjon.", "km": "K14",
        },
        {
            "q": "Dårlig jordforbindelse kan gi:",
            "a": "At feilbeskyttelse ikke fungerer tilstrekkelig raskt", "b": "Lavere regning alltid", "c": "Bedre isolasjon", "d": "Ingen konsekvens",
            "correct": "A", "exp": "Feilstrøm må være tilstrekkelig høy for utløsning.", "km": "K05",
        },
    ],
    "sikker-maling": [
        {
            "q": "Før berøring av anlegg etter avspenning skal du:",
            "a": "Verifisere spenningsløst med spenningsprøver", "b": "Anta spenningsløst", "c": "Kun se på bryter", "d": "Spørre kollega uten måling",
            "correct": "A", "exp": "Spenningsprøver er obligatorisk steg.", "km": "K14",
        },
        {
            "q": "Sikker målerutine inkluderer:",
            "a": "Planlegge, avspenne, verifisere, måle, dokumentere", "b": "Kun måle live", "c": "Kun dokumentere uten måling", "d": "Hoppe over verifikasjon",
            "correct": "A", "exp": "Strukturert prosess reduserer risiko.", "km": "K14",
        },
        {
            "q": "Ohm-modus på multimeter på live kurs er:",
            "a": "Farlig og feil", "b": "Anbefalt alltid", "c": "Påkrevd", "d": "Ufarlig alltid",
            "correct": "A", "exp": "Kan kortslutte og skade meter/person.", "km": "K14",
        },
        {
            "q": "LOTO står for:",
            "a": "Lock-out tag-out (lås og merk)", "b": "Low ohm test only", "c": "Light on terminal open", "d": "Long operation time out",
            "correct": "A", "exp": "Sikring mot gjeninnkobling.", "km": "K03",
        },
    ],
    "fordelingstavle": [
        {
            "q": "Hovedbryterens hovedfunksjon er å:",
            "a": "Kunne frakoble hele fordelingen", "b": "Kun måle spenning", "c": "Kun merke kurser", "d": "Kun jorde anlegget alene",
            "correct": "A", "exp": "Hovedbryter/vern for hele tavle.", "km": "K05",
        },
        {
            "q": "Gruppevern beskytter:",
            "a": "Enkeltkurs", "b": "Hele inntaket uten unntak", "c": "Kun overspenningsvern for hele bygget", "d": "Kun jordspydet utenfor tavle",
            "correct": "A", "exp": "MCB per kurs.", "km": "K05",
        },
        {
            "q": "Overspenningsvern (OV) beskytter mot:",
            "a": "Transienter/overspenning", "b": "Kun overlast langsomt", "c": "Kun jordfeil", "d": "Kun mørke",
            "correct": "A", "exp": "Lyn og bryteroperasjoner kan gi overspenning.", "km": "K05",
        },
        {
            "q": "Kursfortegnelse i tavle skal:",
            "a": "Være tydelig og oppdatert", "b": "Manglers alltid", "c": "Kun være muntlig", "d": "Skjules",
            "correct": "A", "exp": "Merking og oversikt er krav.", "km": "K05",
        },
    ],
    "inntak-kurser": [
        {
            "q": "Typisk rekkefølge fra nett er:",
            "a": "Inntak → måler → hovedvern → kurser", "b": "Kurs → inntak → sol", "c": "Kun kurs uten inntak", "d": "PE → L direkte",
            "correct": "A", "exp": "Standard fordelingskjede.", "km": "K05",
        },
        {
            "q": "Komfyr har typisk:",
            "a": "Egen kurs med høyere vern/dimensjon", "b": "Delt kurs med 10 lamper", "c": "Ingen vern", "d": "Kun 6 A vern alltid",
            "correct": "A", "exp": "Store laster krever dedikert kurs.", "km": "K05",
        },
        {
            "q": "Belastningsstrøm Ib brukes til:",
            "a": "Dimensjonere vern og kabel", "b": "Bestemme farge på kabelisolasjon", "c": "Beregne målerens visuelle plassering", "d": "Fastsette antall stikk uten belastning",
            "correct": "A", "exp": "Ib fra P/U og samtidighet.", "km": "K05",
        },
        {
            "q": "TN-C-S innebærer at PEN splittes til N og PE i:",
            "a": "Fordelingstavle", "b": "Hver stikkontakt", "c": "Kun solcelle", "d": "Aldri",
            "correct": "A", "exp": "Typisk norsk inntakssystem.", "km": "K05",
        },
    ],
    "jording-potential": [
        {
            "q": "Formål med jording (PE) er:",
            "a": "Feilstrømvei og beskyttelse mot farlig spenning på kapsling", "b": "Øke spenningen i nøytralleder", "c": "Erstatte jordfeilvern fullt ut", "d": "Redusere kabeldimensjon uten beregning",
            "correct": "A", "exp": "PE fører feilstrøm og utjevner potensial.", "km": "K05",
        },
        {
            "q": "Potentialutjevning kobler:",
            "a": "Ledende deler for å unngå potensialforskjell", "b": "Kun fase og fase", "c": "Kun N og L", "d": "Ingenting",
            "correct": "A", "exp": "Utjevning ved feil.", "km": "K05",
        },
        {
            "q": "I TN-system kommer jord tilbake via:",
            "a": "PE/PEN til transformator", "b": "Kun luft", "c": "Kun isolasjon", "d": "Kun batteri",
            "correct": "A", "exp": "TN = jordet nøytralpunkt.", "km": "K05",
        },
        {
            "q": "PE-leder skal:",
            "a": "Aldri brytes for å «fikse» jordfeil", "b": "Alltid fjernes", "c": "Byttes med N", "d": "Kun brukes som fase",
            "correct": "A", "exp": "Brudd i PE er livsfarlig.", "km": "K05",
        },
    ],
    "kabel-dimensjonering": [
        {
            "q": "Kabeldimensjon velges blant annet etter:",
            "a": "Belastning og forlegning", "b": "Kun farge", "c": "Kun merke på verktøy", "d": "Kun lengde uten strøm",
            "correct": "A", "exp": "Iz fra tabell etter installasjonsmetode.", "km": "K05",
        },
        {
            "q": "3G2,5 betyr:",
            "a": "3 ledere, 2,5 mm²", "b": "3 kW, 2,5 timer", "c": "3 V, 2,5 A", "d": "3 kurs, 2,5 m",
            "correct": "A", "exp": "Standard kabelmerking.", "km": "K05",
        },
        {
            "q": "Grunnregel for dimensjonering:",
            "a": "Iz ≥ In ≥ Ib (forenklet)", "b": "Kabel alltid minst mulig", "c": "Vern alltid størst mulig uten kontroll", "d": "Ingen regler",
            "correct": "A", "exp": "Koordinert valg vern-kabel.", "km": "K05",
        },
        {
            "q": "For liten kabel ved høy strøm gir:",
            "a": "Overoppheting og brannfare", "b": "Lavere risiko", "c": "Bedre isolasjon alltid", "d": "Ingen effekt",
            "correct": "A", "exp": "Termisk grense for leder.", "km": "K05",
        },
    ],
    "vern-selektivitet": [
        {
            "q": "Selektivitet betyr at:",
            "a": "Vern nærmest feilen løser ut først", "b": "Hele anlegget alltid slås ut", "c": "Ingen vern noensinne løser ut", "d": "Kun hovedvern brukes",
            "correct": "A", "exp": "Lokal utkobling minimerer påvirkning.", "km": "K05",
        },
        {
            "q": "Typisk selektivt opplegg med 30 mA gruppe-RCD og 300 mA hoved-RCD gir ved jordfeil på kurs at:",
            "a": "30 mA bør løse ut først", "b": "300 mA alltid slår ut alle kurser uten unntak", "c": "Ingen av vernene skal løse ut", "d": "Begge vernene permanent deaktiveres",
            "correct": "A", "exp": "Selektivitet i jordfeilvern — lokal utkobling først.", "km": "K05",
        },
        {
            "q": "Feil vernvalg kan gi:",
            "a": "Brann, utilsiktede utløsninger eller dårlig beskyttelse", "b": "Alltid lavere energiforbruk", "c": "Automatisk bedre selektivitet", "d": "Unngåelse av all termisk belastning",
            "correct": "A", "exp": "Koordinering er nødvendig.", "km": "K05",
        },
        {
            "q": "Hovedvern vs gruppevern — hovedvern:",
            "a": "Beskytter hele tavle/inntak", "b": "Kun én lampe", "c": "Kun PE", "d": "Kun data",
            "correct": "A", "exp": "Hierarki i vern.", "km": "K05",
        },
    ],
}


def lesson_id(module_slug: str, lesson_slug: str) -> str:
    return f"{module_slug}/{lesson_slug}"


def generate_quiz_md() -> str:
    lines = [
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
    ]
    qnum = 1
    for module_slug, sort_order, slug, title, _ in LESSONS:
        mod_title = next(m["title"] for m in MODULES if m["slug"] == module_slug)
        lines.extend([f"## {mod_title} — {title}", "", f"**Leksjon-ID:** `{lesson_id(module_slug, slug)}`", ""])
        for i, item in enumerate(QUIZ_BANK[slug], 1):
            lines.extend(
                [
                    f"### Spørsmål {qnum} (L{i})",
                    "",
                    item["q"],
                    "",
                    f"A) {item['a']}",
                    f"B) {item['b']}",
                    f"C) {item['c']}",
                    f"D) {item['d']}",
                    "",
                    f"**Riktig svar:** {item['correct']}",
                    "",
                    f"**Forklaring:** {item['exp']}",
                    "",
                    f"**Kompetansemål:** {item['km']}",
                    "",
                    f"**Leksjon-ID:** `{lesson_id(module_slug, slug)}`",
                    "",
                    "---",
                    "",
                ]
            )
            qnum += 1
    return "\n".join(lines)


def generate_coverage_md() -> str:
    covered = {
        "K01": "sikkerhet, internkontroll-hms, fel-innledning",
        "K02": "risikovurdering, fel-* (5 leksjoner), sikkerhet",
        "K03": "arbeid-ved-spenning, forstehjelp-strom, verneutstyr, sikkerhet",
        "K04": "verneutstyr, sikkerhet",
        "K05": "installasjon (5 leksjoner), overstrom-beskyttelse",
        "K14": "maleteknikk (5 leksjoner)",
        "K15": "isolasjonsmotstand, jordingsmotstand (delvis)",
        "foundation": "grunnleggende-elektrisitet (5 leksjoner)",
    }
    not_covered = [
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
    ]
    return f"""# El-Teori — Innholdsdekning (MVP-1)

**Versjon:** 1.1  
**Dato:** 2026-06-14  
**Sprint:** 4 — revidert etter quiz-audit

---

## Oppsummering

| Metrikk | Mål | Status |
|---------|-----|--------|
| Moduler | 5 | ✅ |
| Leksjoner | 25 | ✅ |
| Leksjoner med teori (`content`) | 25 | ✅ (seed klar) |
| Quiz-spørsmål (utkast) | 100 | ✅ (QUIZ_DRAFT) |
| Quiz importert | 0 | ⏳ Neste steg |

---

## Moduler MVP-1

| Modul | Slug | Leksjoner | Quiz |
|-------|------|-----------|------|
| Grunnleggende elektrisitet | `grunnleggende-elektrisitet` | 5 | 20 |
| Sikkerhet | `sikkerhet` | 5 | 20 |
| FEL og forskrifter | `fel-forskrifter` | 5 | 20 |
| Måleteknikk | `maleteknikk` | 5 | 20 |
| Fordeling og installasjon | `installasjon` | 5 | 20 |
| **Sum** | | **25** | **100** |

---

## Kompetansemål dekkes (MVP-1)

| KM | Dekningsgrad | Moduler / leksjoner |
|----|--------------|---------------------|
| K01 | ✅ Delvis–god | {covered['K01']} |
| K02 | ✅ God | {covered['K02']} |
| K03 | ✅ God | {covered['K03']} |
| K04 | ✅ Delvis | {covered['K04']} |
| K05 | ✅ Delvis–god | {covered['K05']} |
| K14 | ✅ God | {covered['K14']} |
| K15 | ⚠️ Delvis | {covered['K15']} |
| foundation | ✅ God | {covered['foundation']} |

**Estimat:** 6 av 20 offisielle kompetansemål dekkes **delvis eller godt** i MVP-1.

---

## Kompetansemål dekkes IKKE (MVP-1)

{chr(10).join(f'- {x}' for x in not_covered)}

---

## Leksjonsliste

{chr(10).join(f'- `{lesson_id(m, s)}` — {t}' for m, _, s, t, _ in LESSONS)}

---

## Neste steg

1. Kjør `supabase/seed/phase1_lessons_content.sql` i Supabase SQL Editor
2. Faglig review av `QUIZ_DRAFT_PHASE1.md`
3. Importer quiz via `phase1_questions.sql` (Sprint 5)

---

## Referanser

- [THEORY_CONTENT_DRAFT.md](./THEORY_CONTENT_DRAFT.md)
- [EXAM_PRIORITY.md](./EXAM_PRIORITY.md)
- [QUIZ_DRAFT_PHASE1.md](./QUIZ_DRAFT_PHASE1.md)
- [supabase/seed/phase1_lessons_content.sql](../supabase/seed/phase1_lessons_content.sql)
"""


def main() -> None:
    theory_text = THEORY_PATH.read_text(encoding="utf-8")
    theory = parse_theory_sections(theory_text)
    missing = [slug for _, _, slug, _, _ in LESSONS if slug not in theory]
    if missing:
        raise SystemExit(f"Missing theory for slugs: {missing}")

    sql = generate_sql(theory)
    SQL_OUT.write_text(sql, encoding="utf-8")
    QUIZ_OUT.write_text(generate_quiz_md(), encoding="utf-8")
    COVERAGE_OUT.write_text(generate_coverage_md(), encoding="utf-8")
    print(f"Wrote {SQL_OUT} ({len(sql)} bytes)")
    print(f"Wrote {QUIZ_OUT}")
    print(f"Wrote {COVERAGE_OUT}")
    print(f"Lessons: {len(LESSONS)}, Quiz items: {sum(len(QUIZ_BANK[s]) for _,_,s,_,_ in LESSONS)}")


if __name__ == "__main__":
    main()
