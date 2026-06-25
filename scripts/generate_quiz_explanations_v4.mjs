#!/usr/bin/env node
/**
 * Sprint H3 — generates docs/QUIZ_EXPLANATIONS_PHASE1_V4.md
 * Run: node scripts/generate_quiz_explanations_v4.mjs
 */

import fs from "fs";
import path from "path";
import { fileURLToPath } from "url";
import { DEEP, V4_UPGRADED_IDS } from "./quiz_explanations_v4_data.mjs";

const __dirname = path.dirname(fileURLToPath(import.meta.url));
const ROOT = path.resolve(__dirname, "..");
const QUIZ_PATH = path.join(ROOT, "docs", "QUIZ_DRAFT_PHASE1.md");
const OUT_PATH = path.join(ROOT, "docs", "QUIZ_EXPLANATIONS_PHASE1_V4.md");

const UPGRADED = new Set(V4_UPGRADED_IDS);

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
  const v4Tag = UPGRADED.has(q.id) ? " *(Sprint H2 oppgradert)*" : "";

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
    `#### 8. Hvordan tenke på teoriprøven`,
    "",
    ...(d.examStrategy
      ? [
          `- **Hva kandidaten bør se etter:** ${d.examStrategy.lookFor}`,
          `- **Ord som avslører riktig svar:** ${d.examStrategy.keywords}`,
          `- **Distraktorer som ofte lurer:** ${d.examStrategy.traps}`,
          `- **Slik eliminerer du feil svar:** ${d.examStrategy.elimination}`,
        ]
      : [
          `- **Hva kandidaten bør se etter:** Identifiser hva spørsmålet faktisk tester — ikke hva som høres faglig relevant ut.`,
          `- **Ord som avslører riktig svar:** Les nøkkelord i spørsmålsteksten og match dem mot riktig alternativtekst.`,
          `- **Distraktorer som ofte lurer:** Se ⚠️ eksamensfelle over — distraktorene er valgt fordi de ligner på riktig svar.`,
          `- **Slik eliminerer du feil svar:** Styrk bort alternativer som svarer på et annet spørsmål enn det som stilles.`,
        ]),
    "",
    `#### 9. Kobling til teori-leksjon`,
    "",
    `**Leksjon:** \`${q.lesson}\` — ${lesson.title}`,
    `**Utvidet teori:** ${lesson.theory}`,
    `**Kompetansemål:** ${lesson.km ?? q.km ?? "—"}`,
    `**Stilguide:** [EXPLANATION_STYLE_GUIDE.md](./EXPLANATION_STYLE_GUIDE.md)`,
    `**Forrige versjon:** [QUIZ_EXPLANATIONS_PHASE1_V3.md](./QUIZ_EXPLANATIONS_PHASE1_V3.md) § spørsmål ${q.id}${v4Tag}`,
  ].join("\n");

  return [
    `### Spørsmål ${q.id}${v4Tag}`,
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

  const header = [
    "# El-Teori — Quiz-forklaringer Phase 1 v4 (Sprint H3)",
    "",
    "**Versjon:** 4.1.0  ",
    "**Dato:** 2026-06-14  ",
    "**Sprint:** H3 — Teoriprøve-fokus (ELE3030)  ",
    "**Kilde:** [QUIZ_DRAFT_PHASE1.md](./QUIZ_DRAFT_PHASE1.md) (100 spørsmål, ingen nye)  ",
    "**Audit:** [PEDAGOGICAL_AUDIT.md](./PEDAGOGICAL_AUDIT.md)  ",
    "**Eksamstrategi:** [EXAM_STRATEGY_REVIEW.md](./EXAM_STRATEGY_REVIEW.md)  ",
    "**Forrige versjon:** [QUIZ_EXPLANATIONS_PHASE1_V3.md](./QUIZ_EXPLANATIONS_PHASE1_V3.md) (Sprint G)  ",
    "",
    "---",
    "",
    "## Om v4.1",
    "",
    "Sprint H3 legger til seksjon **«Hvordan tenke på teoriprøven»** på alle 100 spørsmål — rettet mot å bestå ELE3030, ikke bare å lære faget.",
    "",
    "Hver forklaring har nå 9 seksjoner. Nytt i H3 (§8):",
    "",
    "- Hva kandidaten bør se etter i spørsmålet",
    "- Ord som avslører riktig svar",
    "- Distraktorer som ofte lurer",
    "- Hvordan eliminere feil svar",
    "",
    "Sprint H2 (v4.0) oppgraderte de 30 svakeste forklaringene. De øvrige 70 er uendret fra v3 bortsett fra ny eksamstrategi-seksjon.",
    "",
    "**Oppgraderte spørsmål (H2):** " +
      V4_UPGRADED_IDS.join(", ") +
    "",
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
  console.log(`Questions: ${questions.length}, upgraded: ${UPGRADED.size}`);
  console.log(`Avg words: ${Math.round(counts.reduce((s, c) => s + c.wc, 0) / counts.length)}`);
  if (under.length) {
    console.error(`Under 150 words: ${under.map((c) => `#${c.id}(${c.wc})`).join(", ")}`);
    process.exit(1);
  }
}

main();
