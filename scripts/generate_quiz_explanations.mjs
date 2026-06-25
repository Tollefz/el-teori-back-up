#!/usr/bin/env node
/**
 * Sprint C — generates docs/QUIZ_EXPLANATIONS_PHASE1.md from QUIZ_DRAFT_PHASE1.md
 */

import fs from "fs";
import path from "path";
import { fileURLToPath } from "url";
import { EXPL } from "./quiz_explanations_data.mjs";

const __dirname = path.dirname(fileURLToPath(import.meta.url));
const ROOT = path.resolve(__dirname, "..");
const QUIZ_PATH = path.join(ROOT, "docs", "QUIZ_DRAFT_PHASE1.md");
const OUT_PATH = path.join(ROOT, "docs", "QUIZ_EXPLANATIONS_PHASE1.md");

/** Theory source per lesson slug */
const THEORY = {
  "grunnleggende-elektrisitet/elektriske-storrelser":
    "Grunnleggende størrelser (U, I, R, P) — se leksjon og `THEORY_EXPANDED_PHASE1_BATCH2.md` § elektriske-storrelser",
  "grunnleggende-elektrisitet/ohms-lov":
    "Ohms lov U = I × R — se `THEORY_EXPANDED_PHASE1.md` § ohms-lov",
  "grunnleggende-elektrisitet/effekt-energi":
    "Effekt P = U × I og energi E = P × t — se `THEORY_EXPANDED_PHASE1.md` § effekt-energi",
  "grunnleggende-elektrisitet/serie-parallell":
    "Serie- og parallellkobling — leksjon serie-parallell (Kirchhoff, R_total)",
  "grunnleggende-elektrisitet/kretsskjema-grunnlag":
    "Kretsskjema og enlinjeskjema — leksjon kretsskjema-grunnlag",
  "sikkerhet/risikovurdering":
    "Risikovurdering (sannsynlighet × konsekvens) — se `THEORY_EXPANDED_PHASE1_BATCH2.md` § risikovurdering",
  "sikkerhet/arbeid-ved-spenning":
    "Spenningsløst arbeid og fem-stegs-regelen — FSE/FEL + leksjon arbeid-ved-spenning",
  "sikkerhet/internkontroll-hms":
    "Internkontroll og HMS — se `THEORY_EXPANDED_PHASE1.md` § internkontroll-hms",
  "sikkerhet/verneutstyr": "Personlig verneutstyr (PPE) — leksjon verneutstyr, K04",
  "sikkerhet/forstehjelp-strom": "Førstehjelp ved strømgjennomgang — leksjon forstehjelp-strom, K03",
  "fel-forskrifter/fel-innledning":
    "FEL virkeområde, NEK 400, samsvar — se `THEORY_EXPANDED_PHASE1_BATCH2.md` § fel-innledning",
  "fel-forskrifter/beskyttelse-sjokk":
    "Grunnleggende/feilbeskyttelse, SELV/PELV — se `THEORY_EXPANDED_PHASE1.md` § beskyttelse-sjokk",
  "fel-forskrifter/overstrom-beskyttelse":
    "Overstrømsvern (In, kurve B/C) — se `THEORY_EXPANDED_PHASE1.md` § overstrom-beskyttelse",
  "fel-forskrifter/jordfeil-rcd":
    "Jordfeil og RCD/HI — se `THEORY_EXPANDED_PHASE1.md` § jordfeil-rcd",
  "fel-forskrifter/rom-soner-ip":
    "Rom, soner og IP — se `THEORY_EXPANDED_PHASE1.md` § rom-soner-ip",
  "maleteknikk/maleinstrumenter":
    "Måleinstrumenter (multimeter, megger, spenningsprøver) — `THEORY_EXPANDED_PHASE1_BATCH2.md` § maleinstrumenter",
  "maleteknikk/male-spenning-strom": "Måling av spenning (parallelt) og strøm (serie/tang) — leksjon male-spenning-strom",
  "maleteknikk/isolasjonsmotstand":
    "Isolasjonsmotstand i MΩ — `THEORY_EXPANDED_PHASE1_BATCH2.md` § isolasjonsmotstand",
  "maleteknikk/jordingsmotstand": "Jordingsmotstand og loop impedance — leksjon jordingsmotstand, K05/K14",
  "maleteknikk/sikker-maling": "Sikker måleteknikk, LOTO, spenningsprøver — leksjon sikker-maling",
  "installasjon/fordelingstavle": "Fordelingstavle og vern — leksjon fordelingstavle, K05",
  "installasjon/inntak-kurser":
    "Inntak, kurser, Ib — se `THEORY_EXPANDED_PHASE1_BATCH2.md` § inntak-kurser",
  "installasjon/jording-potential":
    "Jording og potentialutjevning — se `THEORY_EXPANDED_PHASE1.md` § jording-potential",
  "installasjon/kabel-dimensjonering":
    "Kabeldimensjonering Iz ≥ In ≥ Ib — se `THEORY_EXPANDED_PHASE1.md` § kabel-dimensjonering",
  "installasjon/vern-selektivitet":
    "Selektivitet og vernhierarki — se `THEORY_EXPANDED_PHASE1.md` § vern-selektivitet",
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
    const opts = {};
    const optBlock = body.match(/\n\n([ABCD]\)[\s\S]*?)\n\n\*\*Riktig svar:\*\*/);
    if (optBlock) {
      for (const line of optBlock[1].trim().split("\n")) {
        const m = line.match(/^([ABCD])\) (.*)$/);
        if (m) opts[m[1]] = m[2].trim();
      }
    }
    const correct = body.match(/\*\*Riktig svar:\*\* ([ABCD])/)?.[1];
    const lesson = body.match(/\*\*Leksjon-ID:\*\* `([^`]+)`/)?.[1];
    questions.push({ id, question, opts, correct, lesson });
  }
  return questions;
}

function wrongText(q, letter, exp) {
  if (letter === q.correct) return null;
  let body =
    exp?.wrong?.[letter] ??
    `Ikke riktig svar — dette alternativet tester at du skiller nærliggende begreper i leksjonen \`${q.lesson}\`.`;
  // Unngå dobbel omtale av alternativtekst i forklaringen
  body = body.replace(/^\*\*[^*]+\*\*\s*[-—]?\s*/, "");
  return `**${letter}) ${q.opts[letter]}** — ${body}`;
}

function buildExplanation(q) {
  const exp = EXPL[q.id];
  const theory = THEORY[q.lesson] ?? `Leksjon \`${q.lesson}\``;
  const why =
    exp?.why ??
    `**${q.opts[q.correct]}** er riktig svar fordi det stemmer med definisjonen og kravene i leksjonen \`${q.lesson}\`. Se utvidet teori for full kontekst og eksamenseksempler.`;

  const lines = [
    `### Spørsmål ${q.id}`,
    "",
    `**Spørsmål:** ${q.question}`,
    "",
    `**Alternativer:**`,
    ...["A", "B", "C", "D"].map((l) => `- **${l})** ${q.opts[l]}`),
    "",
    `**Riktig svar:** ${q.correct} — ${q.opts[q.correct]}`,
    "",
    `**Leksjon:** \`${q.lesson}\``,
    "",
    "#### 1. Hvorfor riktig svar er riktig",
    "",
    why,
    "",
    "#### 2. Hvilken teori spørsmålet tester",
    "",
    theory,
    "",
    "#### 3. Hvorfor alternativ A er feil",
    "",
    q.correct === "A"
      ? "*(Dette er riktig svar — se punkt 1.)*"
      : wrongText(q, "A", exp),
    "",
    "#### 4. Hvorfor alternativ B er feil",
    "",
    q.correct === "B"
      ? "*(Dette er riktig svar — se punkt 1.)*"
      : wrongText(q, "B", exp),
    "",
    "#### 5. Hvorfor alternativ C er feil",
    "",
    q.correct === "C"
      ? "*(Dette er riktig svar — se punkt 1.)*"
      : wrongText(q, "C", exp),
    "",
    "#### 6. Hvorfor alternativ D er feil",
    "",
    q.correct === "D"
      ? "*(Dette er riktig svar — se punkt 1.)*"
      : wrongText(q, "D", exp),
    "",
    "#### 7. Huskeregel",
    "",
    exp?.rule ?? `Knapp dette spørsmålet til én setning fra leksjonen \`${q.lesson}\` og repeter den før eksamen.`,
    "",
    "---",
    "",
  ];
  return lines.join("\n");
}

function main() {
  const text = fs.readFileSync(QUIZ_PATH, "utf8");
  const questions = parseQuestions(text);
  if (questions.length !== 100) {
    console.error(`Expected 100 questions, got ${questions.length}`);
    process.exit(1);
  }

  const header = [
    "# El-Teori — Quiz-forklaringer Phase 1 (Sprint C)",
    "",
    "**Versjon:** 1.0.0  ",
    "**Dato:** 2026-06-14  ",
    "**Sprint:** C — Explanation System  ",
    "**Kilde:** [QUIZ_DRAFT_PHASE1.md](./QUIZ_DRAFT_PHASE1.md) (100 spørsmål, ingen nye)  ",
    "**Status:** Klar for import til quiz-UI / CMS",
    "",
    "---",
    "",
    "## Om dette dokumentet",
    "",
    "For **hvert eksisterende Phase 1-spørsmål** (100 stk) finnes en forklaring med:",
    "",
    "1. Hvorfor riktig svar er riktig",
    "2. Hvilken teori spørsmålet tester",
    "3–6. Hvorfor alternativ A, B, C og D er feil",
    "7. Huskeregel",
    "",
    "**Merk:** Alternativer kan stokkes i appen — bruk **alternativtekst**, ikke bare bokstav.",
    "",
    "**Teorikilder:**",
    "- [THEORY_EXPANDED_PHASE1.md](./THEORY_EXPANDED_PHASE1.md) (Sprint A)",
    "- [THEORY_EXPANDED_PHASE1_BATCH2.md](./THEORY_EXPANDED_PHASE1_BATCH2.md) (Sprint B)",
    "- Leksjonstekst i `supabase/seed/phase1_lessons_content.sql`",
    "",
    "---",
    "",
  ].join("\n");

  const body = questions.map(buildExplanation).join("\n");
  fs.writeFileSync(OUT_PATH, header + body, "utf8");
  const withCustom = questions.filter((q) => EXPL[q.id]).length;
  console.log(`Wrote ${OUT_PATH}`);
  console.log(`Custom explanations: ${withCustom}/100`);
}

main();
