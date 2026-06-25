#!/usr/bin/env node
/** Pedagogical audit — QUIZ_EXPLANATIONS_BELYSNING_V1.md */

import fs from "fs";
import path from "path";
import { fileURLToPath } from "url";

const __dirname = path.dirname(fileURLToPath(import.meta.url));
const ROOT = path.resolve(__dirname, "..");
const IN_PATH = process.argv[2]
  ? path.resolve(process.argv[2])
  : path.join(ROOT, "docs", "QUIZ_EXPLANATIONS_BELYSNING_V1.md");
const QUIZ_PATH = path.join(ROOT, "docs", "QUIZ_DRAFT_BELYSNING_v1.0.1.md");

function wc(s) {
  return s.split(/\s+/).filter(Boolean).length;
}

function parseQuizMeta(text) {
  const map = {};
  const chunks = text.replace(/\r\n/g, "\n").split(/^### Spørsmål (BL\d+)/m).slice(1);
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
  const blocks = text.replace(/\r\n/g, "\n").split(/^### Spørsmål (BL\d+)/m).slice(1);
  const out = [];
  for (let i = 0; i < blocks.length; i += 2) {
    const id = blocks[i];
    const body = blocks[i + 1];
    const get = (re) => body.match(re)?.[1]?.trim() ?? "";
    const sections = {
      s1: get(/#### 1\. Riktig svar\n\n([\s\S]*?)\n\n#### 2\./),
      s2: get(/#### 2\. Hva spørsmålet tester\n\n([\s\S]*?)\n\n#### 3\./),
      s3: get(/#### 3\. Faglig forklaring\n\n([\s\S]*?)\n\n#### 4\./),
      s4: get(/#### 4\. Praktisk montørscenario\n\n([\s\S]*?)\n\n#### 5\./),
      s5: get(/#### 5\.[\s\S]*?\n\n([\s\S]*?)\n\n#### 6\./),
      s6: get(/#### 6\. Hvorfor de andre alternativene er feil\n\n([\s\S]*?)\n\n#### 7\./),
      s7: get(/#### 7\. Huskeregel\n\n([\s\S]*?)\n\n#### 8\./),
      s8: get(/#### 8\. Hvordan tenke på eksamen\n\n([\s\S]*?)\n\n#### 9\./),
      s9: get(/#### 9\. Koble til teori\n\n([\s\S]*?)\n\n---/),
    };
    out.push({ id, sections });
  }
  return out;
}

const GENERIC_ENDINGS = [
  "har hørt regelen halvt",
  "er distraktor fra",
  "modulgrense-distraktor uten",
  "tester om kandidaten",
  "er feil fordi det ikke",
];

function scoreQuestion(q, quiz) {
  const s = q.sections;
  const issues = [];
  const body278 = [s.s2, s.s3, s.s4, s.s5, s.s6, s.s7, s.s8].join(" ");
  const words278 = wc(body278);

  if (!s.s1) issues.push("Mangler §1");
  if (!s.s2) issues.push("Mangler §2");
  if (!s.s3) issues.push("Mangler §3");
  if (!s.s4) issues.push("Mangler §4");
  if (!s.s5) issues.push("Mangler §5");
  if (!s.s6) issues.push("Mangler §6");
  if (!s.s7) issues.push("Mangler §7");
  if (!s.s8) issues.push("Mangler §8");
  if (!s.s9) issues.push("Mangler §9");
  if (words278 < 200) issues.push(`Under 200 ord §2–8: ${words278}`);
  if (!s.s5.includes("⚠️")) issues.push("Mangler ⚠️ §5");
  if (!/montør|lærling|kandidat|eier|formann|facility|installatør|elektriker/i.test(s.s4))
    issues.push("§4 mangler felt-kontekst");

  const wrongLines = s.s6.split("\n").filter((l) => l.startsWith("- "));
  if (wrongLines.length !== 3) issues.push(`§6 har ${wrongLines.length} distraktorer (forventet 3)`);
  for (const line of wrongLines) {
    if (!line.includes("**") || !line.includes(" — "))
      issues.push("§6 mangler full alternativtekst (bold + —)");
  }

  const km = s.s9.match(/\*\*Kompetansemål:\*\* (K\d+)/)?.[1];
  if (quiz?.km && km && km !== quiz.km) issues.push(`KM mismatch: ${km} vs quiz ${quiz.km}`);

  for (const key of ["Hva kandidaten bør se etter", "Ord som avslører", "Distraktorer", "Slik eliminerer"]) {
    if (!s.s8.includes(key)) issues.push(`§8 mangler: ${key}`);
  }
  if (wc(s.s7) > 80) issues.push(`§7 uvanlig lang (${wc(s.s7)} ord) — kan ligne §8`);
  if (wc(s.s7) < 4) issues.push("§7 for kort");

  const letterBody = s.s2 + s.s3 + s.s4 + s.s5 + s.s7 + s.s8;
  if (/\bAlternativ [A-D]\b/.test(letterBody)) issues.push("«Alternativ X» i brødtekst");
  if (/\bVelg modulgrense [A-D]\b|\bStrikk [A-D]\b|\bVelg [A-D]\.\s*$/.test(s.s8))
    issues.push("Bokstav i §8 eliminering");
  if (/\b[A-D]\) /.test(letterBody)) issues.push("Bokstavparentes i brødtekst");

  if (body278.includes("<!--")) issues.push("HTML-kommentar i brødtekst");

  const vernPatterns = [
    /NEK 400 kap\. 43/,
    /feil vern gir tripping/,
    /113 før frigjøring/,
    /offer #2 alltid/,
  ];
  for (const p of vernPatterns) {
    if (p.test(body278)) issues.push(`Vern-style boilerplate: ${p}`);
  }

  let status = "PASS";
  let score = 10;
  if (issues.some((i) => i.includes("Under 200") || i.includes("Mangler §1") || i.includes("Mangler §7") || i.includes("Mangler §8"))) {
    status = "REJECT";
    score = 4;
  } else if (issues.length >= 2 || issues.some((i) => i.includes("KM mismatch"))) {
    status = "REVIEW";
    score = 7;
  } else if (issues.length === 1) {
    status = "REVIEW";
    score = issues[0].includes("§7 uvanlig lang") ? 8.5 : 8.5;
  }

  return { status, score, issues, words278, s7Words: wc(s.s7) };
}

const text = fs.readFileSync(IN_PATH, "utf8");
const quizMeta = parseQuizMeta(fs.readFileSync(QUIZ_PATH, "utf8"));
const blocks = parseBlocks(text);

const results = blocks.map((b) => {
  const r = scoreQuestion(b, quizMeta[b.id]);
  return { ...b, ...r };
});

// Distractor ending analysis
const endingMap = {};
for (const r of results) {
  const lines = r.sections.s6.split("\n").filter((l) => l.startsWith("- "));
  for (const line of lines) {
    const tail = line.split(" — ").slice(1).join(" — ").trim().slice(-60);
    endingMap[tail] = (endingMap[tail] || 0) + 1;
  }
}
const duplicateEndings = Object.entries(endingMap).filter(([, c]) => c >= 3);

const pass = results.filter((r) => r.status === "PASS").length;
const review = results.filter((r) => r.status === "REVIEW").length;
const reject = results.filter((r) => r.status === "REJECT").length;
const avgScore = results.reduce((a, r) => a + r.score, 0) / results.length;
const words = results.map((r) => r.words278);
const kmCounts = { K05: 0, K06: 0, K08: 0 };
for (const r of results) {
  const km = r.sections.s9.match(/\*\*Kompetansemål:\*\* (K\d+)/)?.[1];
  if (km) kmCounts[km]++;
}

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
      maxWords: Math.max(...words),
      minId: results.find((r) => r.words278 === Math.min(...words))?.id,
      maxId: results.find((r) => r.words278 === Math.max(...words))?.id,
      below200: results.filter((r) => r.words278 < 200).map((r) => r.id),
      kmCounts,
      kmMismatch: results.filter((r) => r.issues.some((i) => i.includes("KM mismatch"))).map((r) => r.id),
      reviewItems: results
        .filter((r) => r.status !== "PASS")
        .map((r) => ({ id: r.id, status: r.status, score: r.score, issues: r.issues, words: r.words278 })),
      longS7: results.filter((r) => r.s7Words > 80).map((r) => ({ id: r.id, words: r.s7Words })),
      duplicateEndings: duplicateEndings.slice(0, 10),
      metaCount: (text.match(/modulgrense|vekselstrøm|installasjon|måling-modul|DIALux|Phase 1|Phase 2/gi) || []).length,
      strongest: [...results].sort((a, b) => b.words278 - a.words278).slice(0, 8).map((r) => ({ id: r.id, words: r.words278, score: r.score })),
      weakest: [...results].sort((a, b) => a.words278 - b.words278).slice(0, 8).map((r) => ({ id: r.id, words: r.words278, score: r.score, issues: r.issues })),
      all: results.map((r) => ({ id: r.id, status: r.status, score: r.score, words: r.words278, s7Words: r.s7Words, issues: r.issues })),
    },
    null,
    2
  )
);
