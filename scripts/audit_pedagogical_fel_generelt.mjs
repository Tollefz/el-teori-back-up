#!/usr/bin/env node
/** Pedagogical audit — QUIZ_EXPLANATIONS_FEL_GENERELT_V1.md */

import fs from "fs";
import path from "path";
import { fileURLToPath } from "url";

const __dirname = path.dirname(fileURLToPath(import.meta.url));
const ROOT = path.resolve(__dirname, "..");
const IN_PATH = process.argv[2]
  ? path.resolve(process.argv[2])
  : path.join(ROOT, "docs", "QUIZ_EXPLANATIONS_FEL_GENERELT_V2.md");
const QUIZ_PATH = path.join(ROOT, "docs", "QUIZ_DRAFT_FEL_GENERELT_v1.0.1.md");

function wc(s) {
  return s.split(/\s+/).filter(Boolean).length;
}

function parseQuizMeta(text) {
  const map = {};
  const chunks = text.replace(/\r\n/g, "\n").split(/^### Spørsmål (FG\d+)/m).slice(1);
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
  const blocks = text.replace(/\r\n/g, "\n").split(/^### Spørsmål (FG\d+)/m).slice(1);
  const out = [];
  for (let i = 0; i < blocks.length; i += 2) {
    const id = blocks[i];
    const body = blocks[i + 1];
    const get = (re) => body.match(re)?.[1]?.trim() ?? "";
    const question = get(/^\*\*Spørsmål:\*\* ([\s\S]*?)\n\n\*\*Alternativer:\*\*/);
    const alts = [...body.matchAll(/^- (.+)$/gm)]
      .map((m) => m[1])
      .filter((_, idx, arr) => {
        const start = body.indexOf("**Alternativer:**");
        const end = body.indexOf("#### 1.");
        const pos = body.indexOf("- " + arr[idx]);
        return pos > start && pos < end;
      });
    const sections = {
      s1: get(/#### 1\. Riktig svar\n\n([\s\S]*?)\n\n#### 2\./),
      s2: get(/#### 2\. Hvorfor[\s\S]*?\n\n([\s\S]*?)\n\n#### 3\./),
      s3: get(/#### 3\. Hva[\s\S]*?\n\n([\s\S]*?)\n\n#### 4\./),
      s4: get(/#### 4\. Praktisk[\s\S]*?\n\n([\s\S]*?)\n\n#### 5\./),
      s5: get(/#### 5\.[\s\S]*?\n\n([\s\S]*?)\n\n#### 6\./),
      s6: get(/#### 6\. Hvorfor[\s\S]*?\n\n([\s\S]*?)\n\n#### 7\./),
      s7: get(/#### 7\. Huskeregel\n\n([\s\S]*?)\n\n#### 8\./),
      s8: get(/#### 8\. Hvordan[\s\S]*?\n\n([\s\S]*?)\n\n#### 9\./),
      s9: get(/#### 9\. Kobling[\s\S]*?\n\n([\s\S]*?)\n\n---/),
    };
    out.push({ id, question, alts, sections });
  }
  return out;
}

function scoreQuestion(q, quiz) {
  const s = q.sections;
  const issues = [];
  const body278 = [s.s2, s.s3, s.s4, s.s5, s.s6, s.s7, s.s8].join(" ");
  const words278 = wc(body278);

  if (!s.s1) issues.push("Mangler §1");
  if (words278 < 200) issues.push(`Under 200 ord §2–8: ${words278}`);
  if (!s.s5.includes("⚠️")) issues.push("Mangler ⚠️ §5");
  if (!/montør|lærling|kandidat|eier|formann|virksomhet|installatør/i.test(s.s4))
    issues.push("§4 mangler felt-kontekst");

  const wrongLines = s.s6.split("\n").filter((l) => l.startsWith("- "));
  if (wrongLines.length !== 3) issues.push(`§6 har ${wrongLines.length} distraktorer (forventet 3)`);

  const genericCount = (s.s6.match(/har hørt regelen halvt/g) || []).length;
  if (genericCount >= 2) issues.push(`Generisk §6-avslutning (${genericCount})`);

  const km = s.s9.match(/\*\*Kompetansemål:\*\* (K\d+)/)?.[1];
  if (quiz?.km && km && km !== quiz.km) issues.push(`KM mismatch: ${km} vs quiz ${quiz.km}`);

  for (const key of ["Hva kandidaten bør se etter", "Ord som avslører", "Distraktorer", "Slik eliminerer"]) {
    if (!s.s8.includes(key)) issues.push(`§8 mangler: ${key}`);
  }
  if (wc(s.s7) < 4) issues.push("§7 for kort");

  const letterBody = s.s2 + s.s3 + s.s4 + s.s5 + s.s7 + s.s8;
  if (/\bAlternativ [A-D]\b/.test(letterBody)) issues.push("«Alternativ X» i brødtekst §2–5/7/8");
  if (/\bVelg modulgrense [A-D]\b|\bStrikk [A-D]\b|\bVelg [A-D]\.\s*$/.test(s.s8))
    issues.push("Bokstav i §8 eliminering");

  if (body278.includes("<!--")) issues.push("HTML-kommentar i brødtekst");

  let status = "PASS";
  let score = 10;
  if (issues.some((i) => i.includes("Under 200") || i.includes("Mangler §1"))) {
    status = "REJECT";
    score = 4;
  } else if (issues.length >= 2 || genericCount === 3) {
    status = "REVIEW";
    score = 7;
  } else if (issues.length === 1) {
    status = "REVIEW";
    score = 8.5;
  } else if (genericCount === 1) score = 9;

  return { status, score, issues, words278 };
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
const minW = Math.min(...words);
const minId = results.find((r) => r.words278 === minW)?.id;

console.log(JSON.stringify({
  total: results.length,
  pass,
  review,
  reject,
  avgScore: Math.round(avgScore * 10) / 10,
  avgWords: Math.round(words.reduce((a, b) => a + b, 0) / words.length),
  minWords: minW,
  minId,
  below200: results.filter((r) => r.words278 < 200).map((r) => r.id),
  reviewItems: results.filter((r) => r.status === "REVIEW").map((r) => ({ id: r.id, score: r.score, issues: r.issues, words: r.words278 })),
  htmlComments: (text.match(/<!--/g) || []).length,
  metaCount: (text.match(/modulgrense|måling-modul|vern-modul|fel-forskrifter|kretsskjemaer|Phase 1|Phase 2/gi) || []).length,
  strongest: [...results].sort((a, b) => b.words278 - a.words278).slice(0, 8).map((r) => ({ id: r.id, words: r.words278, score: r.score })),
  weakest: [...results].sort((a, b) => a.words278 - b.words278).slice(0, 5).map((r) => ({ id: r.id, words: r.words278, score: r.score, issues: r.issues })),
  all: results.map((r) => ({ id: r.id, status: r.status, score: r.score, words: r.words278, issues: r.issues })),
}, null, 2));
