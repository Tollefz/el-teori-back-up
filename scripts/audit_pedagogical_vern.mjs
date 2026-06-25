#!/usr/bin/env node
/** Pedagogical audit — QUIZ_EXPLANATIONS_VERN_V1.md */

import fs from "fs";
import path from "path";
import { fileURLToPath } from "url";

const __dirname = path.dirname(fileURLToPath(import.meta.url));
const ROOT = path.resolve(__dirname, "..");
const IN_PATH = process.argv[2]
  ? path.resolve(process.argv[2])
  : path.join(ROOT, "docs", "QUIZ_EXPLANATIONS_VERN_V2.md");
const QUIZ_PATH = path.join(ROOT, "docs", "QUIZ_DRAFT_VERN_v1.0.1.md");

const GENERIC_TAIL =
  "Alternativet frister kandidater som har hørt regelen halvt eller blander Phase 1-intro med Phase 2-dybde.";

function wc(s) {
  return s.split(/\s+/).filter(Boolean).length;
}

function parseQuizLessons(text) {
  const map = {};
  const chunks = text.replace(/\r\n/g, "\n").split(/^### Spørsmål (V\d+)/m).slice(1);
  for (let i = 0; i < chunks.length; i += 2) {
    const id = chunks[i];
    const body = chunks[i + 1];
    map[id] = body.match(/\*\*Leksjon-ID:\*\* `([^`]+)`/)?.[1] ?? "";
  }
  return map;
}

function parseBlocks(text) {
  const blocks = text.replace(/\r\n/g, "\n").split(/^### Spørsmål (V\d+)/m).slice(1);
  const out = [];
  for (let i = 0; i < blocks.length; i += 2) {
    const id = blocks[i];
    const body = blocks[i + 1];
    const get = (re) => body.match(re)?.[1]?.trim() ?? "";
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
    out.push({ id, sections });
  }
  return out;
}

function scoreQuestion(q, quizLesson) {
  const s = q.sections;
  const issues = [];
  const strengths = [];

  const body278 = [s.s2, s.s3, s.s4, s.s5, s.s6, s.s7, s.s8].join(" ");
  const words278 = wc(body278);
  const words246 = wc([s.s2, s.s3, s.s4, s.s6].join(" "));

  if (!s.s1) issues.push("Mangler riktig svar (§1)");
  if (words246 < 200) issues.push(`Under 200 ord i kjerne-seksjoner (§2–4+6): ${words246}`);
  if (!s.s5.includes("⚠️")) issues.push("Mangler eksamensfelle-markør (§5)");
  if (!s.s4.toLowerCase().includes("montør") && !s.s4.includes("Montør"))
    issues.push("Praktisk eksempel mangler montør-kontekst (§4)");

  const wrongLines = s.s6.split("\n").filter((l) => l.startsWith("- "));
  if (wrongLines.length !== 3) issues.push(`§6 har ${wrongLines.length} feil-alternativ (forventet 3)`);

  const genericCount = (s.s6.match(/har hørt regelen halvt/g) || []).length;
  if (genericCount >= 2) issues.push(`Repeterende generisk distraktor-tekst (${genericCount}/3 i §6)`);
  if (genericCount === 3) issues.push("Alle feilalternativer har identisk generisk avslutning");

  const lessonMatch = s.s9.match(/`([^`]+)`/)?.[1];
  if (quizLesson && lessonMatch !== quizLesson)
    issues.push(`Feil leksjon: ${lessonMatch} vs quiz ${quizLesson}`);

  const exam8 = s.s8;
  for (const key of ["Hva kandidaten bør se etter", "Ord som avslører", "Distraktorer", "Slik eliminerer"]) {
    if (!exam8.includes(key)) issues.push(`§8 mangler: ${key}`);
  }

  if (wc(s.s7) < 4) issues.push("Huskeregel for kort");
  if (s.s7.length > 120) issues.push("Huskeregel for lang");

  // Letter refs in explanation body (not option text in s6)
  const letterBody = s.s2 + s.s3 + s.s4 + s.s5 + s.s7;
  if (/\bAlternativ [A-D]\b/.test(letterBody)) issues.push("Bokstavreferanse i brødtekst");

  if (words278 >= 250) strengths.push("god dybde");
  if (genericCount === 0) strengths.push("unike distraktor-forklaringer");
  if (s.s4.includes("Montøren") || s.s4.includes("montøren")) strengths.push("konkret montør-scenario");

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

  return { id: q.id, status, score, words246, words278, genericCount, issues, strengths, lesson: lessonMatch };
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
  const totalGeneric = results.reduce((a, r) => a + r.genericCount, 0);

  console.log(JSON.stringify({ total: results.length, pass: pass.length, review: review.length, reject: reject.length, avgScore: avg.toFixed(1), totalGenericTail: totalGeneric }, null, 2));
  if (review.length) console.log("\nREVIEW:", review.map((r) => ({ id: r.id, issues: r.issues })));
  if (reject.length) console.log("\nREJECT:", reject.map((r) => ({ id: r.id, issues: r.issues })));
}

main();
