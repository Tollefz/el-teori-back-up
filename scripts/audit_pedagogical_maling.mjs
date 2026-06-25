#!/usr/bin/env node
/** Pedagogical audit — QUIZ_EXPLANATIONS_MAALING_V2.md */

import fs from "fs";
import path from "path";
import { fileURLToPath } from "url";

const __dirname = path.dirname(fileURLToPath(import.meta.url));
const ROOT = path.resolve(__dirname, "..");
const IN_PATH = path.join(ROOT, "docs", "QUIZ_EXPLANATIONS_MAALING_V2.md");
const QUIZ_PATH = path.join(ROOT, "docs", "QUIZ_DRAFT_MAALING_v1.0.1.md");

const BOILERPLATE_PATTERNS = [
  "Phase 2 tester",
  "Phase 1",
  "modulgrense",
  "L6 #",
  "L6 topp",
  "L5-tabell",
  "Alternativet frister kandidater som har hørt regelen halvt",
];

function wc(s) {
  return s.split(/\s+/).filter(Boolean).length;
}

function parseQuizLessons(text) {
  const map = {};
  const chunks = text.replace(/\r\n/g, "\n").split(/^### Spørsmål (M\d+)/m).slice(1);
  for (let i = 0; i < chunks.length; i += 2) {
    const id = chunks[i];
    const body = chunks[i + 1];
    map[id] = body.match(/\*\*Leksjon-ID:\*\* `([^`]+)`/)?.[1] ?? "";
  }
  return map;
}

function parseBlocks(text) {
  const blocks = text.replace(/\r\n/g, "\n").split(/^### Spørsmål (M\d+)/m).slice(1);
  const out = [];
  for (let i = 0; i < blocks.length; i += 2) {
    const id = blocks[i];
    const body = blocks[i + 1];
    const get = (re) => body.match(re)?.[1]?.trim() ?? "";
    const question = get(/^\*\*Spørsmål:\*\* ([\s\S]*?)\n\n\*\*Alternativer:\*\*/);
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
    out.push({ id, question, sections });
  }
  return out;
}

function scoreQuestion(q, quizLesson) {
  const s = q.sections;
  const issues = [];
  const strengths = [];

  const body278 = [s.s2, s.s3, s.s4, s.s5, s.s6, s.s7, s.s8].join(" ");
  const words278 = wc(body278);

  if (!s.s1) issues.push("Mangler riktig svar (§1)");
  if (words278 < 200) issues.push(`Under 200 ord i pedagogisk innhold (§2–8): ${words278}`);
  if (!s.s5.includes("⚠️")) issues.push("Mangler eksamensfelle-markør (§5)");

  const hasPractical =
    /montør|lærling|kandidat|inspektør|eier|montøren|lærlingen|kollega/i.test(s.s4);
  if (!hasPractical) issues.push("Praktisk eksempel mangler felt-kontekst (§4)");

  const wrongLines = s.s6.split("\n").filter((l) => l.startsWith("- "));
  if (wrongLines.length !== 3) issues.push(`§6 har ${wrongLines.length} feil-alternativ (forventet 3)`);

  const genericTail = "Alternativet frister kandidater som har hørt regelen halvt";
  const genericCount = (s.s6.match(/har hørt regelen halvt/g) || []).length;
  if (genericCount >= 2) issues.push(`Repeterende generisk distraktor-tekst (${genericCount}/3 i §6)`);

  const lessonMatch = s.s9.match(/`([^`]+)`/)?.[1];
  if (quizLesson && lessonMatch !== quizLesson)
    issues.push(`Feil leksjon: ${lessonMatch} vs quiz ${quizLesson}`);

  for (const key of ["Hva kandidaten bør se etter", "Ord som avslører", "Distraktorer", "Slik eliminerer"]) {
    if (!s.s8.includes(key)) issues.push(`§8 mangler: ${key}`);
  }

  if (wc(s.s7) < 4) issues.push("Huskeregel for kort");
  if (wc(s.s7) > 25) issues.push("Huskeregel for lang");

  const letterBody = s.s2 + s.s3 + s.s4 + s.s5 + s.s7 + s.s8;
  if (/\bAlternativ [A-D]\b/.test(letterBody)) issues.push("Bokstavreferanse «Alternativ X» i brødtekst");
  if (/\bStrikk [A-D]\b/.test(s.s8)) issues.push("Bokstavreferanse «Strikk X» i §8 eliminering");

  const inverted =
    /hvilken er feil|hvilken påstand|hører ikke hjemme|hører IKKE hjemme/i.test(q.question);
  if (inverted) {
    const korrektCount = (s.s6.match(/hører hjemme|korrekt påstand|ikke «hører ikke hjemme»|kjernemetode — hører hjemme/gi) || [])
      .length;
    if (korrektCount >= 2 && !s.s6.includes("oppgaven ber om"))
      issues.push("Invertert spørsmål: §6 bør tydeliggjøre hvorfor korrekte påstander ikke er svaret");
  }

  let status = "PASS";
  let score = 10;
  if (issues.some((i) => i.includes("Under 200") || i.includes("Mangler riktig"))) {
    status = "REJECT";
    score = 4;
  } else if (issues.length >= 2 || genericCount === 3) {
    status = "REVIEW";
    score = 7;
  } else if (issues.length === 1) {
    status = "REVIEW";
    score = 8;
  } else if (genericCount === 1) {
    score = 9;
  }

  if (words278 >= 250) strengths.push("god dybde");
  if (genericCount === 0) strengths.push("unike distraktor-forklaringer");
  if (/Montøren|montøren/.test(s.s4)) strengths.push("konkret montør-scenario");

  return {
    id: q.id,
    status,
    score,
    words278,
    genericCount,
    issues,
    strengths,
    lesson: lessonMatch,
    boilerplate: BOILERPLATE_PATTERNS.filter((p) => (s.s2 + s.s3 + s.s4).includes(p)),
  };
}

function main() {
  const text = fs.readFileSync(IN_PATH, "utf8");
  const quiz = fs.readFileSync(QUIZ_PATH, "utf8");
  const quizLessons = parseQuizLessons(quiz);
  const blocks = parseBlocks(text);
  const results = blocks.map((q) => scoreQuestion(q, quizLessons[q.id]));

  const pass = results.filter((r) => r.status === "PASS");
  const review = results.filter((r) => r.status === "REVIEW");
  const reject = results.filter((r) => r.status === "REJECT");
  const avg = results.reduce((a, r) => a + r.score, 0) / results.length;
  const under200 = results.filter((r) => r.words278 < 200);
  const withBoiler = results.filter((r) => r.boilerplate.length > 0);

  console.log(
    JSON.stringify(
      {
        total: results.length,
        pass: pass.length,
        review: review.length,
        reject: reject.length,
        avgScore: avg.toFixed(1),
        under200: under200.map((r) => r.id),
        withBoilerplate: withBoiler.length,
        reviewIds: review.map((r) => ({ id: r.id, issues: r.issues, score: r.score })),
      },
      null,
      2
    )
  );
}

main();
