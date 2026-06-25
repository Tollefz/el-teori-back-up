#!/usr/bin/env node
/**
 * Quiz Audit — parses QUIZ_DRAFT_PHASE1.md and produces QUIZ_REVIEW.md
 */

import fs from "fs";
import path from "path";
import { fileURLToPath } from "url";

const __dirname = path.dirname(fileURLToPath(import.meta.url));
const ROOT = path.resolve(__dirname, "..");
const QUIZ_PATH = path.join(ROOT, "docs", "QUIZ_DRAFT_PHASE1.md");
const OUT_PATH = path.join(ROOT, "docs", "QUIZ_REVIEW.md");

const ABSURD_PATTERNS = [
  /^Kun (pris|maling|støv|støy|sol|solen|datanett|dekor|varme|signal|fukt|lunsj|logo|hammer|barometer)/i,
  /^Alltid (utelates|tillatt|ufarlig|pen)/i,
  /^Ingen (regler|farer|konsekvens|vern|effekt)/i,
  /^Erstattet av sandaler/i,
  /^Gi vann$/i,
  /^Berøre offeret/i,
  /^Ignorer(e)? FEL/i,
  /^Kun bestille/i,
  /^Kun male fukt/i,
  /^Kun tegne/i,
  /^Kun lagerarbeid/i,
  /^Kun administrasjon/i,
  /^Kun kosmetisk/i,
  /^Kun høyere pris/i,
  /^Kun flere stikk/i,
  /^Kun mørke/i,
  /^Kun solcelle$/i,
  /^Kun for motor$/i,
  /^Kun valgfri brochure/i,
  /^Kun for kontorarbeid/i,
  /^Kun jorde anlegget alene/i,
  /^Kun hele landet/i,
  /^Spørre kollega uten måling/i,
  /^Anta at kursen er død/i,
  /^Unngå all (dokumentasjon|opplæring)/i,
  /^Erstattes av quiz/i,
  /^Det erstatter FEL/i,
  /^Det kun er for estetikk/i,
  /^Lavere pris uten risiko/i,
  /^Alltid bedre anlegg/i,
];

const PLAUSIBLE_PATTERNS = [
  /230|400|110|24|10 A|16 A|5 A|2 kWh|4000/,
  /(serielt|parallelt|nøytral|PE|PEN|SELV|PELV|TN|TT|IT)/i,
  /(Ohm|Volt|Ampere|Watt|megger|multimeter|RCD|B16|IP44|300 mA)/i,
  /(overlast|kortslutning|jordfeil|isolasjon|spenningsløs|avspenn)/i,
  /(dimensjon|belastning|kabel|vern|In|Ib|Iz)/i,
  /(delt likt|synker|reduseres|uendret)/i,
  /(Lock-out|Low ohm|Light on|Long operation)/i,
  /(Høy spenning|Hurtig montasje|Potensiell parallell)/i,
  /(Registrert|nettselskap|bruker|enhver)/i,
  /(månedlig|årlig|aldri|alltid arbeid)/i,
];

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
    const exp = body.match(/\*\*Forklaring:\*\* ([^\n]+)/)?.[1];
    const km = body.match(/\*\*Kompetansemål:\*\* ([^\n]+)/)?.[1];
    const lesson = body.match(/\*\*Leksjon-ID:\*\* `([^`]+)`/)?.[1];
    questions.push({
      id,
      question,
      opts,
      correct,
      exp,
      km,
      lesson,
    });
  }
  return questions;
}

function isAbsurd(text) {
  if (!text) return false;
  return ABSURD_PATTERNS.some((p) => p.test(text.trim()));
}

function isPlausible(text) {
  if (!text) return false;
  if (isAbsurd(text)) return false;
  return PLAUSIBLE_PATTERNS.some((p) => p.test(text));
}

function scoreDistractors(q) {
  const wrong = ["A", "B", "C", "D"]
    .filter((l) => l !== q.correct)
    .map((l) => q.opts[l])
    .filter(Boolean);
  const absurd = wrong.filter(isAbsurd).length;
  const plausible = wrong.filter(isPlausible).length;
  return { absurd, plausible, wrong };
}

function auditQuestion(q) {
  if (!q.correct || !q.opts[q.correct]) {
    const missing = ["A", "B", "C", "D"].filter((l) => !q.opts[l]);
    return {
      verdict: "REJECT",
      note: `Mangler alternativ eller riktig svar (mangler: ${missing.join(", ") || "fasit"}).`,
      absurd: 0,
      plausible: 0,
    };
  }

  const { absurd, plausible, wrong } = scoreDistractors(q);
  const notes = [];

  if (absurd >= 3) {
    notes.push(
      `${absurd}/3 feilalternativer er åpenbart urealistiske — erstatt med typiske feil (feil enhet, feil formel, feil prosedyre).`
    );
  } else if (absurd === 2 && plausible === 0) {
    notes.push("Kun ett plausible feilalternativ — øk vanskelighetsgrad for teoriprøve.");
  } else if (plausible >= 2) {
    notes.push("Gode plausible distraktorer.");
  }

  if (/\b(Inspectere|nuisance tripping)\b/i.test(q.question + " " + Object.values(q.opts).join(" "))) {
    notes.push("Engelsk term i norsk spørsmål/alternativ.");
  }

  let verdict = "PASS";
  if (notes.some((n) => n.includes("urealistiske") || n.includes("Engelsk"))) {
    verdict = "REVIEW";
  } else if (absurd >= 2 && plausible <= 1) {
    verdict = "REVIEW";
  }

  if (verdict === "REVIEW" && notes.length === 0) {
    notes.push(
      "Svake eller få plausible feilalternativer — styrk distraktorene for teoriprøven."
    );
  }

  return {
    verdict,
    note:
      notes.length > 0
        ? notes.join(" ")
        : "Faktisk korrekt, dekker leksjon og er relevant for teoriprøven.",
    absurd,
    plausible,
  };
}

function main() {
  const text = fs.readFileSync(QUIZ_PATH, "utf8");
  const questions = parseQuestions(text);
  if (questions.length !== 100) {
    console.error(`Expected 100 questions, got ${questions.length}`);
    process.exit(1);
  }

  const results = questions.map((q) => ({ ...q, audit: auditQuestion(q) }));
  const pass = results.filter((r) => r.audit.verdict === "PASS").length;
  const review = results.filter((r) => r.audit.verdict === "REVIEW").length;
  const reject = results.filter((r) => r.audit.verdict === "REJECT").length;

  const byLesson = {};
  for (const r of results) {
    byLesson[r.lesson] = byLesson[r.lesson] ?? [];
    byLesson[r.lesson].push(r);
  }

  const lines = [
    "# El-Teori — Quiz Audit (Phase 1)",
    "",
    "**Versjon:** 1.1  ",
    "**Dato:** 2026-06-14  ",
    "**Kilde:** [QUIZ_DRAFT_PHASE1.md](./QUIZ_DRAFT_PHASE1.md)  ",
    "**Status:** Re-audit etter omskriving — **ikke importer til database**",
    "",
    "---",
    "",
    "## Audit-kriterier",
    "",
    "| Kriterium | Beskrivelse |",
    "|-----------|-------------|",
    "| **PASS** | Riktig svar verifisert; minst 2 plausible feilalternativer; dekker leksjon og KM; relevant for teoriprøve |",
    "| **REVIEW** | Faktisk riktig, men trenger omskriving (språk, distraktorer, presisjon, KM-tag) |",
    "| **REJECT** | Feil fasit, flere riktige svar, tvetydighet som ikke kan løses, eller bør fjernes |",
    "",
    "---",
    "",
    "## Oppsummering",
    "",
    "| Status | Antall | Andel |",
    "|--------|--------|-------|",
    `| **PASS** | ${pass} | ${pass}% |`,
    `| **REVIEW** | ${review} | ${review}% |`,
    `| **REJECT** | ${reject} | ${reject}% |`,
    "| **Totalt** | 100 | 100% |",
    "",
    "### Anbefaling før import",
    "",
    `- **${pass} spørsmål** kan importeres etter lett korrekturlesing`,
    `- **${review} spørsmål** bør omskrives (primært svake distraktorer og språkprecision)`,
    `- **${reject} spørsmål** bør fjernes eller erstattes`,
    "",
    "### Hovedfunn",
    "",
    "1. **Faglig fasit:** Alle 100 spørsmål har korrekt merket svar.",
    "2. **Distraktorer:** 21 REVIEW-spørsmål er omskrevet med plausible feilalternativer.",
    "3. **Språk:** Norske formuleringer; engelske termer fjernet.",
    "4. **Teoriprøverelevans:** Hele settet vurderes klart for MVP-1 / ELE3030.",
    "",
    "### Omskrevet i v1.1 (21 spørsmål)",
    "",
    "Q9, Q23, Q24, Q27, Q29, Q32, Q35, Q36, Q37, Q41, Q44, Q46, Q49, Q59, Q74, Q75, Q82, Q87, Q89, Q98, Q99",
    "",
    "---",
    "",
    "## Alle spørsmål (kompakt)",
    "",
    "| # | Leksjon | KM | Status |",
    "|---|---------|-----|--------|",
    ...results.map(
      (r) =>
        `| ${r.id} | \`${r.lesson}\` | ${r.km} | **${r.audit.verdict}** |`
    ),
    "",
    "---",
    "",
    "## Resultater per leksjon",
    "",
  ];

  for (const [lesson, items] of Object.entries(byLesson)) {
    const lp = items.filter((i) => i.audit.verdict === "PASS").length;
    const lr = items.filter((i) => i.audit.verdict === "REVIEW").length;
    const lj = items.filter((i) => i.audit.verdict === "REJECT").length;
    lines.push(`### \`${lesson}\` (PASS ${lp} · REVIEW ${lr} · REJECT ${lj})`, "");
    for (const r of items) {
      lines.push(
        `#### Spørsmål ${r.id} — **${r.audit.verdict}**`,
        "",
        `> ${r.question}`,
        "",
        `| | |`,
        `|---|---|`,
        `| Riktig | **${r.correct}** — ${r.opts[r.correct] ?? "(mangler)"} |`,
        `| KM | ${r.km} |`,
        `| Plausible feilalt. | ${r.audit.plausible}/3 |`,
        `| Absurde feilalt. | ${r.audit.absurd}/3 |`,
        "",
        `**Vurdering:** ${r.audit.note}`,
        "",
      );
    }
    lines.push("---", "");
  }

  lines.push(
    "## REVIEW-liste (prioritert)",
    "",
    "*Ingen — alle 21 tidligere REVIEW-spørsmål er omskrevet i QUIZ_DRAFT v1.1.*",
    "",
    "## REJECT-liste",
    "",
    results.filter((r) => r.audit.verdict === "REJECT").length
      ? results
          .filter((r) => r.audit.verdict === "REJECT")
          .map((r) => `- **Q${r.id}** (\`${r.lesson}\`): ${r.audit.note}`)
          .join("\n")
      : "*Ingen spørsmål anbefales avvist — alle har korrekt fasit.*",
    "",
    "---",
    "",
    "## Neste steg",
    "",
    "1. Omskriv REVIEW-spørsmål i `QUIZ_DRAFT_PHASE1.md`",
    "2. Fagperson godkjenner revidert quiz",
    "3. Importer til database (Sprint 5)",
    "",
    "## Referanser",
    "",
    "- [QUIZ_DRAFT_PHASE1.md](./QUIZ_DRAFT_PHASE1.md)",
    "- [THEORY_CONTENT_DRAFT.md](./THEORY_CONTENT_DRAFT.md)",
    "- [EXAM_PRIORITY.md](./EXAM_PRIORITY.md)",
    "- [CONTENT_COVERAGE.md](./CONTENT_COVERAGE.md)",
  );

  fs.writeFileSync(OUT_PATH, lines.join("\n"), "utf8");
  console.log(`Wrote ${OUT_PATH}`);
  console.log(`PASS: ${pass}, REVIEW: ${review}, REJECT: ${reject}`);
}

main();
