#!/usr/bin/env node
/**
 * Sprint H3 — generates docs/EXAM_STRATEGY_REVIEW.md
 * Run: node scripts/generate_exam_strategy_review.mjs
 */

import fs from "fs";
import path from "path";
import { fileURLToPath } from "url";
import { DEEP } from "./quiz_explanations_v4_data.mjs";

const __dirname = path.dirname(fileURLToPath(import.meta.url));
const ROOT = path.resolve(__dirname, "..");
const QUIZ_PATH = path.join(ROOT, "docs", "QUIZ_DRAFT_PHASE1.md");
const OUT_PATH = path.join(ROOT, "docs", "EXAM_STRATEGY_REVIEW.md");

const TOPIC_MAP = {
  1: "Enheter", 2: "Enheter", 3: "Enheter", 4: "Enheter",
  5: "Ohms lov", 6: "Ohms lov", 7: "Ohms lov", 8: "Ohms lov", 9: "Ohms lov", 10: "Ohms lov",
  11: "Effekt", 12: "Effekt", 13: "Serie/parallell", 14: "Serie/parallell", 15: "Serie/parallell", 16: "Serie/parallell",
  17: "Skjema", 18: "Skjema", 19: "Skjema", 20: "Skjema",
  21: "HMS/risiko", 22: "HMS/risiko", 23: "HMS/risiko", 24: "HMS/risiko", 25: "HMS/risiko",
  26: "FSE/spenning", 27: "FSE/spenning", 28: "FSE/spenning", 29: "FSE/spenning", 30: "HMS/internkontroll",
  31: "HMS/internkontroll", 32: "HMS/internkontroll", 33: "HMS/internkontroll", 34: "HMS/internkontroll", 35: "HMS/internkontroll",
  36: "Verneutstyr", 37: "Verneutstyr", 38: "Verneutstyr", 39: "Verneutstyr", 40: "Førstehjelp",
  41: "FEL", 42: "FEL", 43: "FEL", 44: "FEL", 45: "FEL/sjokk", 46: "FEL/sjokk", 47: "FEL/sjokk", 48: "FEL/sjokk",
  49: "FEL/sjokk", 50: "FEL/sjokk", 51: "Overstrøm", 52: "Overstrøm", 53: "Overstrøm", 54: "Overstrøm",
  55: "Jordfeil/RCD", 56: "Jordfeil/RCD", 57: "Jordfeil/RCD", 58: "Rom/soner", 59: "Rom/soner", 60: "Rom/soner",
  61: "Måling", 62: "Måling", 63: "Måling", 64: "Måling", 65: "Måling",
  66: "Måling", 67: "Måling", 68: "Måling", 69: "Måling", 70: "Måling",
  71: "Måling", 72: "Måling", 73: "Måling", 74: "Måling", 75: "Måling",
  76: "Sikker måling/FSE", 77: "Sikker måling/FSE", 78: "Sikker måling/FSE", 79: "Sikker måling/FSE", 80: "Sikker måling/FSE",
  81: "Tavle/installasjon", 82: "Tavle/installasjon", 83: "Tavle/installasjon", 84: "Tavle/installasjon", 85: "Tavle/installasjon",
  86: "Inntak/kurser", 87: "Inntak/kurser", 88: "Inntak/kurser", 89: "Jording", 90: "Jording",
  91: "Jording", 92: "Kabel", 93: "Kabel", 94: "Kabel", 95: "Kabel", 96: "Kabel",
  97: "Vern/selektivitet", 98: "Vern/selektivitet", 99: "Vern/selektivitet", 100: "Vern/selektivitet",
};

function parseQuestions(text) {
  const normalized = text.replace(/\r\n/g, "\n");
  const blocks = normalized.split(/^### Spørsmål (\d+) \(L\d+\)\n\n/m);
  const questions = [];
  for (let i = 1; i < blocks.length; i += 2) {
    const id = Number(blocks[i]);
    const body = blocks[i + 1];
    const qEnd = body.indexOf("\n\nA) ");
    const question = qEnd >= 0 ? body.slice(0, qEnd).trim() : body.trim();
    questions.push({ id, question });
  }
  return questions;
}

function countByTopic(ids) {
  const counts = {};
  for (const id of ids) {
    const t = TOPIC_MAP[id] ?? "Annet";
    counts[t] = (counts[t] ?? 0) + 1;
  }
  return counts;
}

function main() {
  const questions = parseQuestions(fs.readFileSync(QUIZ_PATH, "utf8"));
  const ids = questions.map((q) => q.id).sort((a, b) => a - b);
  const missing = ids.filter((id) => !DEEP[id]?.examStrategy);
  if (missing.length) {
    console.error(`Missing examStrategy for: ${missing.join(", ")}`);
    process.exit(1);
  }

  const topicCounts = countByTopic(ids);
  const examples = [1, 7, 17, 30, 58, 77, 98].map((id) => {
    const q = questions.find((x) => x.id === id);
    const es = DEEP[id].examStrategy;
    return { id, question: q.question, ...es };
  });

  const lines = [
    "# Exam Strategy Review — Sprint H3 (ELE3030)",
    "",
    "**Versjon:** 4.1.0  ",
    "**Dato:** 2026-06-14  ",
    "**Sprint:** H3 — Teoriprøve-fokus  ",
    "**Eksamen:** ELE3030 (teoriprøve elektrikerfaget)  ",
    "**Kilde:** [QUIZ_EXPLANATIONS_PHASE1_V4.md](./QUIZ_EXPLANATIONS_PHASE1_V4.md)  ",
    "",
    "---",
    "",
    "## Sammendrag",
    "",
    "Sprint H3 legger til seksjon **«Hvordan tenke på teoriprøven»** (§8) på alle 100 mikroleksjoner. Målet er eksamenstaktikk — ikke bare faglig forståelse.",
    "",
    "| Metrikk | Verdi |",
    "|---------|-------|",
    `| Spørsmål med eksamstrategi | ${ids.length}/100 |`,
    "| Seksjoner per mikroleksjon | 9 (var 8) |",
    "| Content version | 4.1.0 |",
    "",
    "Hver eksamstrategi har fire deler:",
    "",
    "1. **Hva kandidaten bør se etter** — spørsmålstype og testpunkt",
    "2. **Ord som avslører riktig svar** — nøkkelord i spørsmål og alternativer",
    "3. **Distraktorer som ofte lurer** — typiske ELE3030-feller",
    "4. **Slik eliminerer du feil svar** — stegvis eliminering",
    "",
    "---",
    "",
    "## Dekning per tema",
    "",
    "| Tema | Antall spørsmål |",
    "|------|:---------------:|",
    ...Object.entries(topicCounts)
      .sort((a, b) => b[1] - a[1])
      .map(([t, n]) => `| ${t} | ${n} |`),
    "",
    "---",
    "",
    "## Eksamensmønstre på ELE3030",
    "",
    "Gjennomgang av alle 100 spørsmål viser disse gjentakende mønstrene:",
    "",
    "### 1. Enhetsforveksling (spørsmål 1–4, 11–12)",
    "",
    "ELE3030 blander volt, ampere, ohm og watt i samme spørsmålsblokk. Kandidaten må lese *hvilken størrelse* spørsmålet ber om — ikke hva som «høres elektrisk» ut.",
    "",
    "**Taktikk:** Match spørsmålsord (spenning/strøm/motstand/effekt) direkte mot riktig SI-enhet før du leser alternativene.",
    "",
    "### 2. Formelfeller (spørsmål 5–10, 11–12)",
    "",
    "Ohms lov (U = I × R) og effektformelen (P = U × I) står side om side som distraktorer. Eksamen tester om kandidaten kan skille *hvilken størrelse* formelen inneholder.",
    "",
    "**Taktikk:** Ser du R i formelen → Ohms lov. Ser du P → effekt. Regn alltid med norske standardverdier (230 V, 50 Hz).",
    "",
    "### 3. «Virker riktig fordi det er elektrisk» (spørsmål 22, 45, 83)",
    "",
    "Distraktorer velges fra samme fagområde men svarer på et *annet* spørsmål. Eksempel: spenning/strøm som svar på risikomodell, eller overlast som svar på overspenning.",
    "",
    "**Taktikk:** Spør «Svarer dette alternativet på det spørsmålet faktisk stiller?» — ikke «Er dette et ekte fagbegrep?»",
    "",
    "### 4. Norsk vs. utenlandsk standard (spørsmål 2, 4)",
    "",
    "110 V (USA), 24 V (SELV) og 400 V (fase–fase) brukes som distraktorer mot 230 V fase–nøytral.",
    "",
    "**Taktikk:** Les presis *hvilken spenning* og *hvilke ledere* spørsmålet angir.",
    "",
    "### 5. Hierarki og rekkefølge (spørsmål 21, 98–100)",
    "",
    "ELE3030 tester om kandidaten kjenner *rekkefølge* (risikovurdering før arbeid) og *hierarki* (gruppe-RCD før hoved-RCD, gruppevern før hovedvern).",
    "",
    "**Taktikk:** «Hvem reagerer først?» og «Hva gjøres før arbeid starter?» — disse spørsmålene har ett klart riktig svar.",
    "",
    "### 6. FSE og spenningsløst arbeid (spørsmål 26–29, 76–80)",
    "",
    "Høy frekvens på ELE3030. Distraktorer: «det går raskere ved spenning», «bryteren er nok», «kollega sa det var trygt».",
    "",
    "**Taktikk:** Hovedregel alltid spenningsløst + verifisert. Unntak krever navngitt prosedyre — ikke magefølelse.",
    "",
    "### 7. Målemetode og instrument (spørsmål 61–75)",
    "",
    "Eksamen skiller spenning, strøm, isolasjon, loop og jordingsmotstand — og hvilket instrument som brukes.",
    "",
    "**Taktikk:** Koble måletype → riktig instrument → riktig kategori (CAT).",
    "",
    "---",
    "",
    "## Eksempler (representative spørsmål)",
    "",
  ];

  for (const ex of examples) {
    lines.push(
      `### Spørsmål ${ex.id}`,
      "",
      `**Spørsmål:** ${ex.question}`,
      "",
      `- **Se etter:** ${ex.lookFor}`,
      `- **Nøkkelord:** ${ex.keywords}`,
      `- **Feller:** ${ex.traps}`,
      `- **Eliminering:** ${ex.elimination}`,
      "",
      "---",
      "",
    );
  }

  lines.push(
    "## Full oversikt",
    "",
    "| ID | Tema | Spørsmål (kort) |",
    "|:--:|------|-----------------|",
    ...questions.map((q) => {
      const short = q.question.length > 55 ? q.question.slice(0, 52) + "…" : q.question;
      return `| ${q.id} | ${TOPIC_MAP[q.id] ?? "—"} | ${short.replace(/\|/g, "/")} |`;
    }),
    "",
    "---",
    "",
    "## Filstruktur",
    "",
    "| Fil | Rolle |",
    "|-----|-------|",
    "| `docs/QUIZ_EXPLANATIONS_PHASE1_V4.md` | 100 mikroleksjoner med §8 eksamstrategi |",
    "| `scripts/quiz_explanations_v4_data.mjs` | Strukturert data inkl. `examStrategy` |",
    "| `scripts/merge_exam_strategy.mjs` | Slår sammen strategi-batcher til datafil |",
    "| `scripts/generate_quiz_explanations_v4.mjs` | Regenererer markdown |",
    "",
    "Regenerer: `node scripts/merge_exam_strategy.mjs && node scripts/generate_quiz_explanations_v4.mjs && node scripts/generate_exam_strategy_review.mjs`",
    "",
    "---",
    "",
    "## Anbefalinger for kandidaten",
    "",
    "1. **Les spørsmålet to ganger** — første gang for å finne spørsmålstype (enhet, formel, prosedyre, vern, måling).",
    "2. **Eliminer først** — stryk alternativer som svarer på feil dimensjon (feil enhet, feil vern-type, feil dokument).",
    "3. **Bruk §8 etter feil svar** — eksamstrategien er skrevet for læring, ikke bare oppslag.",
    "4. **Øv på mønstre, ikke bare fakta** — ELE3030 gjentar samme distraktortyper på tvers av tema.",
    "",
  );

  fs.writeFileSync(OUT_PATH, lines.join("\n"), "utf8");
  console.log(`Wrote ${OUT_PATH}`);
}

main();
