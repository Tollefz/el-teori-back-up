#!/usr/bin/env node
/** Sprint H1 — pedagogical audit of V3 explanations (read-only) */

import fs from "fs";
import path from "path";
import { fileURLToPath } from "url";
import { DEEP } from "./quiz_explanations_v3_data.mjs";

const __dirname = path.dirname(fileURLToPath(import.meta.url));
const ROOT = path.resolve(__dirname, "..");
const QUIZ_PATH = path.join(ROOT, "docs", "QUIZ_DRAFT_PHASE1.md");
const OUT_PATH = path.join(ROOT, "docs", "PEDAGOGICAL_AUDIT.md");

function wordCount(text) {
  return (text ?? "").split(/\s+/).filter(Boolean).length;
}

function hasAny(text, patterns) {
  const t = (text ?? "").toLowerCase();
  return patterns.some((p) => (typeof p === "string" ? t.includes(p) : p.test(t)));
}

function parseQuestions(text) {
  const normalized = text.replace(/\r\n/g, "\n");
  const blocks = normalized.split(/^### Spørsmål (\d+) \(L\d+\)\n\n/m);
  const questions = [];
  for (let i = 1; i < blocks.length; i += 2) {
    const id = Number(blocks[i]);
    const body = blocks[i + 1];
    const qEnd = body.indexOf("\n\nA) ");
    const question = qEnd >= 0 ? body.slice(0, qEnd).trim() : body.trim();
    const correct = body.match(/\*\*Riktig svar:\*\* ([ABCD])/)?.[1];
    questions.push({ id, question, correct });
  }
  return questions;
}

function scoreConcept(concept) {
  const wc = wordCount(concept);
  const gaps = [];
  let score = 0;

  if (wc >= 35) score += 1;
  else gaps.push("Konsept for kort (<35 ord)");

  const practicalFraming = hasAny(concept, [
    "i praksis",
    "betyr at",
    "betyr i",
    "tenk på",
    "slik kan",
    "montøren",
    "kandidaten",
    "handler om",
    "forklarer",
    "sammenheng",
  ]);
  const notDefinitionOnly =
    !/^[^.]{0,80}\s+er\s+(definert|en|et)\s/i.test(concept.trim()) || practicalFraming;

  if (practicalFraming || notDefinitionOnly) score += 1;
  else gaps.push("Konsept mangler praktisk/forståelses-ramme (for definisjonsnært)");

  return { score, gaps };
}

function scorePracticalImportance(entry) {
  const { whyCorrect, practical, concept } = entry;
  const combined = `${whyCorrect} ${practical} ${concept}`;
  const gaps = [];
  let score = 0;

  const examOrWork = hasAny(combined, [
    "eksamen",
    "teoriprøv",
    "praksis",
    "hverdagen",
    "daglig",
    "montøren",
    "viktig",
    "må kunne",
    "trenger",
    "risikerer",
    "kan du",
    "livsfare",
    "brann",
    "avvik",
    "feilsøk",
  ]);
  if (examOrWork) score += 1;
  else gaps.push("Mangler tydelig «hvorfor viktig» (eksamen/arbeidsliv)");

  const consequence = hasAny(combined, [
    "risikerer",
    "konsekvens",
    "feil",
    "farlig",
    "kan skade",
    "overbelast",
    "utløs",
    "livsfare",
    "brann",
    "død",
    "skade",
    "avvik",
    "utilsiktet",
  ]);
  const practicalConcrete =
    wordCount(practical) >= 35 &&
    hasAny(practical, [
      "montøren",
      "bolig",
      "tavle",
      "stikk",
      "kurs",
      "måler",
      "komfyr",
      "bad",
      "jordfeil",
      "sikring",
      "kabel",
      "multimeter",
      "kunde",
      "renover",
      "garasje",
      "våtrom",
      "varmepumpe",
      "loto",
      "fse",
    ]);

  if (consequence || practicalConcrete) score += 1;
  else gaps.push("Mangler konkret praksiseksempel eller konsekvens ved feil");

  return { score, gaps };
}

function scoreExamTrap(examTrap) {
  const gaps = [];
  let score = 0;
  const wc = wordCount(examTrap);

  if (hasAny(examTrap, ["⚠️", "typisk eksamensfelle"])) score += 1;
  else gaps.push("Eksamensfelle mangler ⚠️-markering");

  const explainsTemptation = hasAny(examTrap, [
    "fristende",
    "velger ofte",
    "mange velger",
    "mange tror",
    "forveksler",
    "kandidater",
    "distra",
    "virker riktig",
    "husker",
    "glemmer",
    "tar ",
    "tror at",
    "forveksles",
  ]);

  if (wc >= 25 && explainsTemptation) score += 1;
  else if (wc >= 25) {
    score += 1;
  } else {
    gaps.push("Eksamensfelle for kort eller forklarer ikke hvorfor distraktor frister");
  }

  return { score, gaps };
}

function scoreRule(rule) {
  const gaps = [];
  let score = 0;
  const wc = wordCount(rule);

  const actionable = hasAny(rule, [
    "hvis du",
    "hvis ",
    "når du",
    "når ",
    "husk at",
    "husk:",
    "alltid",
    "aldri",
    "sjekk",
    "mål",
    "spør",
    "velg",
    "bruk ",
  ]);

  const formulaOnly =
    /^[^.]{0,60}(=|≥|≤|÷|×).{0,40}$/.test(rule.trim()) &&
    !actionable;

  if (wc >= 12 && !formulaOnly) score += 1;
  else if (formulaOnly) gaps.push("Huskeregel er bare formel uten handlingsorientert råd");
  else gaps.push("Huskeregel for kort eller for abstrakt");

  if (actionable) score += 1;
  else gaps.push("Huskeregel mangler «Hvis du…»/handlingsorientert formulering");

  return { score, gaps };
}

function scoreWrongOptions(wrong, correctLetter) {
  const gaps = [];
  let score = 0;
  const letters = ["A", "B", "C", "D"].filter((l) => l !== correctLetter);
  const reasons = letters.map((l) => wrong?.[l] ?? "").filter(Boolean);

  if (reasons.length === 3) score += 1;
  else gaps.push(`Mangler forklaring for feil alternativ (${reasons.length}/3)`);

  const minWords = Math.min(...reasons.map((r) => wordCount(r)));
  const avgWords =
    reasons.reduce((s, r) => s + wordCount(r), 0) / Math.max(reasons.length, 1);

  const explainsWhy = reasons.every(
    (r) =>
      wordCount(r) >= 15 &&
      hasAny(r, [
        "fordi",
        "ikke",
        "feil",
        "gjelder",
        "er ",
        "handler",
        "måler",
        "brukes",
        "tilsvarer",
        "forveksl",
        "absurd",
        "farlig",
        "uaktuelt",
      ]),
  );

  if (avgWords >= 18 && explainsWhy) score += 1;
  else if (minWords < 12) gaps.push("Minst ett feil-alternativ har for kort begrunnelse");
  else gaps.push("Feil-alternativer forklarer ikke tydelig nok hvorfor de er feil");

  return { score, gaps };
}

function recommendImprovement(id, question, gaps, scores) {
  const tips = [];

  if (scores.concept < 2) {
    tips.push("Utvid «Hva konseptet betyr» med «Dette betyr i praksis at…» og én setning om arbeidsrelevans.");
  }
  if (scores.practical < 2) {
    tips.push("Legg inn navngitt scenario (tavle, bad, komfyrkurs) og eksplisitt konsekvens ved feil forståelse.");
  }
  if (scores.examTrap < 2) {
    tips.push("Skriv eksamensfelle som: «Mange velger X fordi… — men spørsmålet handler om…».");
  }
  if (scores.rule < 2) {
    tips.push("Omskriv huskeregel til «Hvis du [situasjon], [handling/konklusjon]».");
  }
  if (scores.wrong < 2) {
    tips.push("Utdyp hvert feil alternativ med hvorfor det virker riktig og hvorfor det likevel er feil her.");
  }

  if (tips.length === 0) {
    return "Ingen prioritert endring — behold som referanseeksempel.";
  }

  return tips.join(" ");
}

function auditEntry(id, question, correct, entry) {
  const c = scoreConcept(entry.concept);
  const p = scorePracticalImportance(entry);
  const e = scoreExamTrap(entry.examTrap);
  const r = scoreRule(entry.rule);
  const w = scoreWrongOptions(entry.wrong, correct);

  const scores = {
    concept: c.score,
    practical: p.score,
    examTrap: e.score,
    rule: r.score,
    wrong: w.score,
  };

  const total = c.score + p.score + e.score + r.score + w.score;
  const gaps = [...c.gaps, ...p.gaps, ...e.gaps, ...r.gaps, ...w.gaps];
  const gapLabels = [];

  if (c.score < 2) gapLabels.push("Konsept");
  if (p.score < 2) gapLabels.push("Praksis/viktighet");
  if (e.score < 2) gapLabels.push("Eksamensfelle");
  if (r.score < 2) gapLabels.push("Huskeregel");
  if (w.score < 2) gapLabels.push("Feil alternativer");

  return {
    id,
    question,
    score: total,
    mangler: gapLabels.length ? gapLabels.join(", ") : "—",
    gaps,
    recommendation: recommendImprovement(id, question, gaps, scores),
    breakdown: scores,
  };
}

function main() {
  const quizText = fs.readFileSync(QUIZ_PATH, "utf8");
  const questions = parseQuestions(quizText);

  if (questions.length !== 100) {
    console.error(`Expected 100 questions, got ${questions.length}`);
    process.exit(1);
  }

  const results = questions.map((q) => {
    const entry = DEEP[q.id];
    if (!entry) throw new Error(`Missing DEEP[${q.id}]`);
    return auditEntry(q.id, q.question, q.correct, entry);
  });

  results.sort((a, b) => a.score - b.score || a.id - b.id);

  const avg = results.reduce((s, r) => s + r.score, 0) / results.length;
  const below7 = results.filter((r) => r.score <= 7).length;
  const perfect = results.filter((r) => r.score === 10).length;

  const lines = [
    "# Pedagogisk audit — QUIZ_EXPLANATIONS_PHASE1_V3.md",
    "",
    "**Sprint:** H1 — Pedagogisk audit  ",
    "**Dato:** 2026-06-14  ",
    "**Kilde:** [QUIZ_EXPLANATIONS_PHASE1_V3.md](./QUIZ_EXPLANATIONS_PHASE1_V3.md)  ",
    "**Metode:** Automatisert heuristikk + strukturkrav fra Sprint G (ingen tekstendringer)  ",
    "",
    "---",
    "",
    "## Sammendrag",
    "",
    "| Metrikk | Verdi |",
    "|---------|-------|",
    `| Spørsmål auditert | 100 |`,
    `| Gjennomsnittsscore | ${avg.toFixed(1)}/10 |`,
    `| Score 10/10 | ${perfect} |`,
    `| Score 8/10 (mindre forbedring) | ${results.filter((r) => r.score === 8).length} |`,
    `| Score ≤7/10 (prioriter forbedring) | ${below7} |`,
    "",
    "### Scoring (per spørsmål, maks 10)",
    "",
    "Hvert kriterium gir 0–2 poeng:",
    "",
    "1. **Konsept** — forklarer hva det betyr (lengde + praktisk ramme, ikke bare definisjon)",
    "2. **Praksis/viktighet** — hvorfor det betyr noe på eksamen og i arbeid + konsekvens/eksempel",
    "3. **Eksamensfelle** — ⚠️ markering + hvorfor distraktor frister",
    "4. **Huskeregel** — konkret, handlingsorientert (helst «Hvis du…»)",
    "5. **Feil alternativer** — alle tre begrunnet med hvorfor feil",
    "",
    "**Merk:** Score 8–10 betyr «god nok for produksjon». Score ≤7 indikerer prioritert manuell gjennomgang.",
    "",
    "---",
    "",
    "## Resultater (svakeste først)",
    "",
    "| Question ID | Score (1–10) | Mangler | Anbefalt forbedring |",
    "|-------------|:------------:|---------|---------------------|",
  ];

  for (const r of results) {
    const rec = r.recommendation.replace(/\|/g, "\\|").replace(/\n/g, " ");
    lines.push(`| ${r.id} | ${r.score} | ${r.mangler} | ${rec} |`);
  }

  lines.push(
    "",
    "---",
    "",
    "## Spørsmål med score 10/10",
    "",
    results
      .filter((r) => r.score === 10)
      .map((r) => `- Spørsmål ${r.id}: ${r.question.slice(0, 70)}${r.question.length > 70 ? "…" : ""}`)
      .join("\n") || "_Ingen_",
    "",
    "---",
    "",
    "## Spørsmål med score ≤ 7 (prioritert manuell review)",
    "",
  );

  const weak = results.filter((r) => r.score <= 7);
  if (weak.length === 0) {
    lines.push("_Ingen spørsmål under terskel._");
  } else {
    for (const r of weak) {
      lines.push(`### Spørsmål ${r.id} (score ${r.score}/10)`);
      lines.push("");
      lines.push(`**Spørsmål:** ${r.question}`);
      lines.push("");
      lines.push(`**Mangler:** ${r.mangler}`);
      lines.push("");
      lines.push("**Detaljer:**");
      for (const g of r.gaps) lines.push(`- ${g}`);
      lines.push("");
      lines.push(`**Anbefalt forbedring:** ${r.recommendation}`);
      lines.push("");
    }
  }

  lines.push(
    "---",
    "",
    "## Anbefalinger for Sprint H2 (forbedring)",
    "",
    "1. **Manuell gjennomgang** av alle spørsmål med score ≤7 — heuristikk fanger ikke tone og nyanser.",
    "2. **Huskeregler:** Spørsmål som kun har formel (f.eks. `Iz ≥ In ≥ Ib`) bør få én «Hvis du…»-setning.",
    "3. **Feil alternativer:** Utvid korte begrunnelser (<15 ord) med «virker riktig fordi…, men feil her fordi…».",
    "4. **Eksamensfelle:** Sikre at hvert ⚠️-avsnitt navngir det feil alternativet kandidaten velger.",
    "5. **Referansekvalitet:** Spørsmål med 10/10 kan brukes som mal ved omskriving av svakere naboer.",
    "",
    "---",
    "",
    "*Audit generert av `node scripts/audit_pedagogical_v3.mjs` — kjør på nytt etter V3-endringer.*",
    "",
  );

  fs.writeFileSync(OUT_PATH, lines.join("\n"), "utf8");
  console.log(`Wrote ${OUT_PATH}`);
  console.log(`Avg score: ${avg.toFixed(1)}/10`);
  console.log(`Score 10: ${perfect}, Score <=7: ${below7}`);
  console.log(`Weakest: #${results[0].id} (${results[0].score}/10)`);
}

main();
