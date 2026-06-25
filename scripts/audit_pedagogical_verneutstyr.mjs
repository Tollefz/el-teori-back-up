#!/usr/bin/env node
/** Pedagogical audit — QUIZ_EXPLANATIONS_VERNEUTSTYR_FORSTEHJELP_V1.md */

import fs from "fs";
import path from "path";
import { fileURLToPath } from "url";

const __dirname = path.dirname(fileURLToPath(import.meta.url));
const ROOT = path.resolve(__dirname, "..");
const IN_PATH = process.argv[2]
  ? path.resolve(process.argv[2])
  : path.join(ROOT, "docs", "QUIZ_EXPLANATIONS_VERNEUTSTYR_FORSTEHJELP_V1.md");
const QUIZ_PATH = path.join(ROOT, "docs", "QUIZ_DRAFT_VERNEUTSTYR_FORSTEHJELP_v1.0.2.md");

const GENERIC_PATTERNS = [
  /har hørt regelen halvt/gi,
  /blander Phase 1-intro med Phase 2-dybde/gi,
  /Alternativet frister kandidater som/gi,
  /Alternativet svarer ikke på det spørsmålet tester/gi,
];

const VERN_BOILERPLATE = [
  /På ELE3030 \(K05\) skal kandidaten begrunne vernvalg/gi,
  /NEK 400 kap\. 43 og FEL § 23/gi,
  /Montøren dokumenterer valg og konsekvens i rapport og kan forklare det muntlig ved sluttkontroll/gi,
  /feil vern gir tripping, kabelskade eller unødvendig total utkobling/gi,
];

function wc(s) {
  return s.split(/\s+/).filter(Boolean).length;
}

function parseQuizMeta(text) {
  const map = {};
  const chunks = text.replace(/\r\n/g, "\n").split(/^### Spørsmål (VF\d+)/m).slice(1);
  for (let i = 0; i < chunks.length; i += 2) {
    const id = chunks[i];
    const body = chunks[i + 1];
    map[id] = {
      lesson: body.match(/\*\*Leksjon-ID:\*\* `([^`]+)`/)?.[1] ?? "",
      km: body.match(/\*\*Kompetansemål:\*\* (K\d+)/)?.[1] ?? "",
      correct: body.match(/\*\*Riktig svar:\*\* ([A-D])/)?.[1] ?? "",
    };
  }
  return map;
}

function parseBlocks(text) {
  const blocks = text.replace(/\r\n/g, "\n").split(/^### Spørsmål (VF\d+)/m).slice(1);
  const out = [];
  for (let i = 0; i < blocks.length; i += 2) {
    const id = blocks[i];
    const body = blocks[i + 1];
    const get = (re) => body.match(re)?.[1]?.trim() ?? "";
    const sections = {
      s1: get(/#### 1\. Riktig svar\n\n([\s\S]*?)\n\n#### 2\./),
      s2: get(/#### 2\. Hva spørsmålet[\s\S]*?\n\n([\s\S]*?)\n\n#### 3\./),
      s3: get(/#### 3\. Faglig forklaring\n\n([\s\S]*?)\n\n#### 4\./),
      s4: get(/#### 4\. Praktisk montørscenario\n\n([\s\S]*?)\n\n#### 5\./),
      s5: get(/#### 5\.[\s\S]*?\n\n([\s\S]*?)\n\n#### 6\./),
      s6: get(/#### 6\. Hvorfor[\s\S]*?\n\n([\s\S]*?)\n\n#### 7\./),
      s7: get(/#### 7\. Huskeregel\n\n([\s\S]*?)\n\n#### 8\./),
      s8: get(/#### 8\. Hvordan[\s\S]*?\n\n([\s\S]*?)\n\n#### 9\./),
      s9: get(/#### 9\. Koble til teori\n\n([\s\S]*?)\n\n---/),
    };
    out.push({ id, sections });
  }
  return out;
}

function scoreQuestion(q, quiz) {
  const s = q.sections;
  const issues = [];
  const body278 = [s.s2, s.s3, s.s4, s.s5, s.s6, s.s7, s.s8].join(" ");
  const words278 = wc(body278);

  for (let i = 1; i <= 9; i++) {
    if (!s[`s${i}`]) issues.push(`Mangler §${i}`);
  }
  if (words278 < 200) issues.push(`Under 200 ord §2–8: ${words278}`);
  if (!s.s5.includes("⚠️")) issues.push("Mangler ⚠️ §5");
  if (!/montør|lærling|kandidat|eier|formann|kollega|virksomhet|vaktmester/i.test(s.s4))
    issues.push("§4 mangler felt-kontekst");

  const wrongLines = s.s6.split("\n").filter((l) => l.startsWith("- "));
  if (wrongLines.length !== 3) issues.push(`§6 har ${wrongLines.length} distraktorer (forventet 3)`);

  for (const line of wrongLines) {
    if (!line.includes("**") || !line.includes(" — ")) issues.push("§6 mangler full alternativtekst");
  }

  let genericCount = 0;
  for (const pat of GENERIC_PATTERNS) {
    genericCount += (s.s6.match(pat) || []).length;
  }
  if (genericCount >= 2) issues.push(`Generisk §6-avslutning (${genericCount})`);

  for (const pat of VERN_BOILERPLATE) {
    if (pat.test(body278)) issues.push(`Vern-boilerplate: ${pat.source.slice(0, 40)}`);
  }

  const km = s.s9.match(/\*\*Kompetansemål:\*\* (K\d+)/)?.[1];
  if (quiz?.km && km && km !== quiz.km) issues.push(`KM mismatch: ${km} vs quiz ${quiz.km}`);

  for (const key of ["Hva kandidaten bør se etter", "Ord som avslører", "Distraktorer", "Slik eliminerer"]) {
    if (!s.s8.includes(key)) issues.push(`§8 mangler: ${key}`);
  }
  if (wc(s.s7) < 4) issues.push("§7 for kort");

  const letterBody = s.s2 + s.s3 + s.s4 + s.s5 + s.s7 + s.s8;
  if (/\bAlternativ [A-D]\b/.test(letterBody)) issues.push("«Alternativ X» i brødtekst");
  if (/\b[A-D]\)\b/.test(letterBody)) issues.push("Bokstavparentes A) i brødtekst");
  if (/\bVelg [A-D]\.\s*$|\bStrikk [A-D]\b/.test(s.s8)) issues.push("Bokstav i §8 eliminering");

  let status = "PASS";
  let score = 10;
  if (issues.some((i) => i.includes("Under 200") || i.startsWith("Mangler §"))) {
    status = "REJECT";
    score = 4;
  } else if (issues.length >= 2 || genericCount === 3) {
    status = "REVIEW";
    score = 7;
  } else if (issues.length === 1) {
    status = "REVIEW";
    score = 8.5;
  } else if (genericCount === 1) score = 9;

  return { status, score, issues, words278, genericCount };
}

const text = fs.readFileSync(IN_PATH, "utf8");
const quizMeta = parseQuizMeta(fs.readFileSync(QUIZ_PATH, "utf8"));
const blocks = parseBlocks(text);

const results = blocks.map((b) => {
  const r = scoreQuestion(b, quizMeta[b.id]);
  return { ...b, ...r };
});

const pass = results.filter((r) => r.status === "PASS").length;
const review = results.filter((r) => r.status === "REVIEW").length;
const reject = results.filter((r) => r.status === "REJECT").length;
const avgScore = results.reduce((a, r) => a + r.score, 0) / results.length;
const words = results.map((r) => r.words278);
const k05 = results.filter((r) => r.sections.s9.includes("K05")).length;
const k08 = results.filter((r) => r.sections.s9.includes("K08")).length;
const kmMismatch = results.filter((r) => r.issues.some((i) => i.includes("KM mismatch")));

// identical §6 endings
const endings = {};
for (const r of results) {
  for (const line of r.sections.s6.split("\n").filter((l) => l.startsWith("- "))) {
    const tail = line.split(" — ").slice(1).join(" — ").trim();
    if (tail.length > 30) endings[tail] = (endings[tail] || []).concat(r.id);
  }
}
const dupEndings = Object.entries(endings).filter(([, ids]) => ids.length >= 3);

console.log(
  JSON.stringify(
    {
      total: results.length,
      pass,
      review,
      reject,
      avgScore: Math.round(avgScore * 10) / 10,
      avgWords: Math.round(words.reduce((a, b) => a + b, 0) / words.length),
      minWords: Math.min(...words),
      minId: results.find((r) => r.words278 === Math.min(...words))?.id,
      below200: results.filter((r) => r.words278 < 200).map((r) => r.id),
      k05,
      k08,
      kmMismatch: kmMismatch.map((r) => ({ id: r.id, issues: r.issues })),
      genericTotal: results.reduce((a, r) => a + r.genericCount, 0),
      dupEndings: dupEndings.map(([t, ids]) => ({ text: t.slice(0, 80), count: ids.length, ids: ids.slice(0, 5) })),
      vernBoilerplate: VERN_BOILERPLATE.map((p) => ({
        pattern: p.source.slice(0, 50),
        count: (text.match(p) || []).length,
      })),
      reviewItems: results.filter((r) => r.status === "REVIEW").map((r) => ({ id: r.id, score: r.score, issues: r.issues, words: r.words278 })),
      rejectItems: results.filter((r) => r.status === "REJECT").map((r) => ({ id: r.id, issues: r.issues })),
      strongest: [...results].sort((a, b) => b.words278 - a.words278).slice(0, 8).map((r) => ({ id: r.id, words: r.words278, score: r.score })),
      weakest: [...results].sort((a, b) => a.words278 - b.words278).slice(0, 8).map((r) => ({ id: r.id, words: r.words278, score: r.score, issues: r.issues })),
      all: results.map((r) => ({ id: r.id, status: r.status, score: r.score, words: r.words278, issues: r.issues })),
    },
    null,
    2
  )
);
