#!/usr/bin/env node
/**
 * Sprint G — generates docs/QUIZ_EXPLANATIONS_PHASE1_V3.md (pedagogisk oppgradert)
 * Run: node scripts/generate_quiz_explanations_v3.mjs
 */

import fs from "fs";
import path from "path";
import { fileURLToPath } from "url";
import { DEEP } from "./quiz_explanations_v3_data.mjs";

const __dirname = path.dirname(fileURLToPath(import.meta.url));
const ROOT = path.resolve(__dirname, "..");
const QUIZ_PATH = path.join(ROOT, "docs", "QUIZ_DRAFT_PHASE1.md");
const OUT_PATH = path.join(ROOT, "docs", "QUIZ_EXPLANATIONS_PHASE1_V3.md");

const LESSONS = {
  "grunnleggende-elektrisitet/elektriske-storrelser": {
    title: "Elektriske størrelser og enheter",
    theory: "[THEORY_EXPANDED_PHASE1_BATCH2.md](./THEORY_EXPANDED_PHASE1_BATCH2.md) § elektriske-storrelser",
    km: "foundation",
  },
  "grunnleggende-elektrisitet/ohms-lov": {
    title: "Ohms lov",
    theory: "[THEORY_EXPANDED_PHASE1.md](./THEORY_EXPANDED_PHASE1.md) § ohms-lov",
    km: "foundation",
  },
  "grunnleggende-elektrisitet/effekt-energi": {
    title: "Effekt og energi",
    theory: "[THEORY_EXPANDED_PHASE1.md](./THEORY_EXPANDED_PHASE1.md) § effekt-energi",
    km: "foundation",
  },
  "grunnleggende-elektrisitet/serie-parallell": {
    title: "Seriekobling og parallellkobling",
    theory: "Leksjon *serie-parallell* + grunnleggende kretsteori",
    km: "foundation",
  },
  "grunnleggende-elektrisitet/kretsskjema-grunnlag": {
    title: "Grunnleggende kretsskjemaer",
    theory: "Leksjon *kretsskjema-grunnlag*",
    km: "foundation",
  },
  "sikkerhet/risikovurdering": {
    title: "Risikovurdering",
    theory: "[THEORY_EXPANDED_PHASE1_BATCH2.md](./THEORY_EXPANDED_PHASE1_BATCH2.md) § risikovurdering",
    km: "K01",
  },
  "sikkerhet/arbeid-ved-spenning": {
    title: "Arbeid ved spenning vs. spenningsløst",
    theory: "FSE + leksjon *arbeid-ved-spenning*",
    km: "K03",
  },
  "sikkerhet/internkontroll-hms": {
    title: "Internkontroll og HMS",
    theory: "[THEORY_EXPANDED_PHASE1.md](./THEORY_EXPANDED_PHASE1.md) § internkontroll-hms",
    km: "K01",
  },
  "sikkerhet/verneutstyr": {
    title: "Personlig verneutstyr",
    theory: "Leksjon *verneutstyr*",
    km: "K04",
  },
  "sikkerhet/forstehjelp-strom": {
    title: "Førstehjelp ved strømgjennomgang",
    theory: "Leksjon *forstehjelp-strom*",
    km: "K03",
  },
  "fel-forskrifter/fel-innledning": {
    title: "FEL — virkeområde og definisjoner",
    theory: "[THEORY_EXPANDED_PHASE1_BATCH2.md](./THEORY_EXPANDED_PHASE1_BATCH2.md) § fel-innledning",
    km: "K02",
  },
  "fel-forskrifter/beskyttelse-sjokk": {
    title: "Beskyttelse mot elektrisk sjokk",
    theory: "[THEORY_EXPANDED_PHASE1.md](./THEORY_EXPANDED_PHASE1.md) § beskyttelse-sjokk",
    km: "K02",
  },
  "fel-forskrifter/overstrom-beskyttelse": {
    title: "Overstrømsbeskyttelse",
    theory: "[THEORY_EXPANDED_PHASE1.md](./THEORY_EXPANDED_PHASE1.md) § overstrom-beskyttelse",
    km: "K02",
  },
  "fel-forskrifter/jordfeil-rcd": {
    title: "Jordfeil og RCD",
    theory: "[THEORY_EXPANDED_PHASE1.md](./THEORY_EXPANDED_PHASE1.md) § jordfeil-rcd",
    km: "K02",
  },
  "fel-forskrifter/rom-soner-ip": {
    title: "Rom, soner og IP-grad",
    theory: "[THEORY_EXPANDED_PHASE1.md](./THEORY_EXPANDED_PHASE1.md) § rom-soner-ip",
    km: "K02",
  },
  "maleteknikk/maleinstrumenter": {
    title: "Måleinstrumenter og valg",
    theory: "[THEORY_EXPANDED_PHASE1_BATCH2.md](./THEORY_EXPANDED_PHASE1_BATCH2.md) § maleinstrumenter",
    km: "K14",
  },
  "maleteknikk/male-spenning-strom": {
    title: "Måling av spenning og strøm",
    theory: "Leksjon *male-spenning-strom*",
    km: "K14",
  },
  "maleteknikk/isolasjonsmotstand": {
    title: "Isolasjonsmotstand",
    theory: "[THEORY_EXPANDED_PHASE1_BATCH2.md](./THEORY_EXPANDED_PHASE1_BATCH2.md) § isolasjonsmotstand",
    km: "K14",
  },
  "maleteknikk/jordingsmotstand": {
    title: "Jordingsmotstand",
    theory: "Leksjon *jordingsmotstand*",
    km: "K14",
  },
  "maleteknikk/sikker-maling": {
    title: "Sikker måleteknikk",
    theory: "Leksjon *sikker-maling* + FSE",
    km: "K14",
  },
  "installasjon/fordelingstavle": {
    title: "Fordelingstavle og oppbygging",
    theory: "Leksjon *fordelingstavle*",
    km: "K05",
  },
  "installasjon/inntak-kurser": {
    title: "Inntak og kurser",
    theory: "[THEORY_EXPANDED_PHASE1_BATCH2.md](./THEORY_EXPANDED_PHASE1_BATCH2.md) § inntak-kurser",
    km: "K05",
  },
  "installasjon/jording-potential": {
    title: "Jording og potentialutjevning",
    theory: "[THEORY_EXPANDED_PHASE1.md](./THEORY_EXPANDED_PHASE1.md) § jording-potential",
    km: "K05",
  },
  "installasjon/kabel-dimensjonering": {
    title: "Kabel og dimensjonering (grunnlag)",
    theory: "[THEORY_EXPANDED_PHASE1.md](./THEORY_EXPANDED_PHASE1.md) § kabel-dimensjonering",
    km: "K05",
  },
  "installasjon/vern-selektivitet": {
    title: "Vern og selektivitet (intro)",
    theory: "[THEORY_EXPANDED_PHASE1.md](./THEORY_EXPANDED_PHASE1.md) § vern-selektivitet",
    km: "K05",
  },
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
    const km = body.match(/\*\*Kompetansemål:\*\* ([^\n]+)/)?.[1];
    questions.push({ id, question, opts, correct, lesson, km });
  }
  return questions;
}

function wordCount(text) {
  return text
    .replace(/[#*`_\[\]()⚠️]/g, " ")
    .split(/\s+/)
    .filter(Boolean).length;
}

function buildMicroLesson(q) {
  const d = DEEP[q.id];
  if (!d) throw new Error(`Missing DEEP data for question ${q.id}`);
  const lesson = LESSONS[q.lesson] ?? { title: q.lesson, theory: "Se leksjonstekst", km: q.km };

  const wrongLines = ["A", "B", "C", "D"]
    .filter((l) => l !== q.correct)
    .map((l) => {
      const w = d.wrong?.[l] ?? `Dette alternativet dekker ikke det spørsmålet tester.`;
      return `- **${l}) ${q.opts[l]}** — ${w}`;
    })
    .join("\n");

  const body = [
    `#### 2. Hvorfor riktig svar er riktig`,
    "",
    d.whyCorrect,
    "",
    `#### 3. Hva konseptet betyr`,
    "",
    d.concept,
    "",
    `#### 4. Praktisk eksempel fra elektrikerfaget`,
    "",
    d.practical,
    "",
    `#### 5. ⚠️ Typisk eksamensfelle`,
    "",
    d.examTrap,
    "",
    `#### 6. Hvorfor de andre svarene er feil`,
    "",
    wrongLines,
    "",
    `#### 7. Huskeregel`,
    "",
    d.rule,
    "",
    `#### 8. Kobling til teori-leksjon`,
    "",
    `**Leksjon:** \`${q.lesson}\` — ${lesson.title}`,
    `**Utvidet teori:** ${lesson.theory}`,
    `**Kompetansemål:** ${lesson.km ?? q.km ?? "—"}`,
    `**Stilguide:** [EXPLANATION_STYLE_GUIDE.md](./EXPLANATION_STYLE_GUIDE.md)`,
    `**Forrige versjon:** [QUIZ_EXPLANATIONS_PHASE1_V2.md](./QUIZ_EXPLANATIONS_PHASE1_V2.md) § spørsmål ${q.id}`,
  ].join("\n");

  return [
    `### Spørsmål ${q.id}`,
    "",
    `**Spørsmål:** ${q.question}`,
    "",
    `**Alternativer:**`,
    ...["A", "B", "C", "D"].map((l) => `- **${l})** ${q.opts[l]}`),
    "",
    `#### 1. Riktig svar`,
    "",
    `**${q.correct}) ${q.opts[q.correct]}**`,
    "",
    body,
    "",
    "---",
    "",
  ].join("\n");
}

function main() {
  const text = fs.readFileSync(QUIZ_PATH, "utf8");
  const questions = parseQuestions(text);
  if (questions.length !== 100) {
    console.error(`Expected 100 questions, got ${questions.length}`);
    process.exit(1);
  }

  const missing = questions.filter((q) => !DEEP[q.id]);
  if (missing.length) {
    console.error(`Missing DEEP entries: ${missing.map((q) => q.id).join(", ")}`);
    process.exit(1);
  }

  const header = [
    "# El-Teori — Quiz-forklaringer Phase 1 v3 (Sprint G)",
    "",
    "**Versjon:** 3.0.0  ",
    "**Dato:** 2026-06-14  ",
    "**Sprint:** G — Pedagogical Upgrade  ",
    "**Kilde:** [QUIZ_DRAFT_PHASE1.md](./QUIZ_DRAFT_PHASE1.md) (100 spørsmål, ingen nye)  ",
    "**Standard:** [EXPLANATION_STYLE_GUIDE.md](./EXPLANATION_STYLE_GUIDE.md)  ",
    "**Forrige versjon:** [QUIZ_EXPLANATIONS_PHASE1_V2.md](./QUIZ_EXPLANATIONS_PHASE1_V2.md) (Sprint D)  ",
    "",
    "---",
    "",
    "## Om v3 — lære å bestå, ikke bare vite fasit",
    "",
    "Sprint G oppgraderer Sprint D-mikroleksjonene pedagogisk. Samme 8 seksjoner, samme 100 spørsmål — men forklaringene er skrevet for å hjelpe kandidaten **forstå hvorfor det betyr noe**, **hvordan det brukes i praksis**, og **hva som skjer hvis du tar feil**.",
    "",
    "Endringer fra v2:",
    "",
    "- Enklere, mer naturlig språk",
    "- Tydeligere «hvorfor bør du bry deg»-perspektiv",
    "- Konkrete eksempler fra bolig, sikringsskap, komfyrkurs, jordfeil, måling og feilsøking",
    "- Konsekvenser av feil forståelse",
    "- ⚠️ merket eksamensfelle-seksjon",
    "- Handlingsorienterte huskeregler («Hvis du…»)",
    "",
    "**Merk:** Alternativer kan stokkes i appen. Bruk **alternativtekst** som primærnøkkel.",
    "",
    "---",
    "",
  ].join("\n");

  const parts = questions.map(buildMicroLesson);
  fs.writeFileSync(OUT_PATH, header + parts.join("\n"), "utf8");

  const counts = questions.map((q) => {
    const block = buildMicroLesson(q);
    const wc = wordCount(
      block.replace(/^### Spørsmål[\s\S]*?#### 1\. Riktig svar\n\n\*\*[ABCD]\)[^\n]+\*\*\n\n/, ""),
    );
    return { id: q.id, wc };
  });
  const under = counts.filter((c) => c.wc < 150);
  console.log(`Wrote ${OUT_PATH}`);
  console.log(`Questions: ${questions.length}`);
  console.log(`Avg words: ${Math.round(counts.reduce((s, c) => s + c.wc, 0) / counts.length)}`);
  if (under.length) {
    console.error(`Under 150 words: ${under.map((c) => `#${c.id}(${c.wc})`).join(", ")}`);
    process.exit(1);
  }
}

main();
