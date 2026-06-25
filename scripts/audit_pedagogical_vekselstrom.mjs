#!/usr/bin/env node
/** Pedagogical audit — QUIZ_EXPLANATIONS_VEKSELSTROM_V1.md */

import fs from "fs";
import path from "path";
import { fileURLToPath } from "url";

const __dirname = path.dirname(fileURLToPath(import.meta.url));
const ROOT = path.resolve(__dirname, "..");
const IN_PATH = path.join(ROOT, "docs", "QUIZ_EXPLANATIONS_VEKSELSTROM_V2.md");
const QUIZ_PATH = path.join(ROOT, "docs", "QUIZ_DRAFT_VEKSELSTROM_v1.0.1.md");

const BOILERPLATE_PATTERNS = [
  "Alternativet frister kandidater som har hørt regelen halvt",
  "Phase 2 tester",
  "Phase 1 intro",
  "modulgrense",
  "L6 top 10",
  "L6 #",
  "modulscope",
  "måling-modul",
  "jording-modul",
  "vern-modul",
  "kretsskjema-modul",
  "NEK/kabel-modul",
];

const LESSON_SLUG = {
  L1: "vekselstrom-effekt/strom-spenning-effekt",
  L2: "vekselstrom-effekt/ohms-lov-praksis",
  L3: "vekselstrom-effekt/effekt-energi-virkningsgrad",
  L4: "vekselstrom-effekt/enfase-trefase",
  L5: "vekselstrom-effekt/cos-fi-reaktiv-effekt",
  L6: "vekselstrom-effekt/eksamen-feil",
};

function wc(s) {
  return s.split(/\s+/).filter(Boolean).length;
}

function parseQuizLessons(text) {
  const map = {};
  const chunks = text.replace(/\r\n/g, "\n").split(/^### Spørsmål (VS\d+)/m).slice(1);
  for (let i = 0; i < chunks.length; i += 2) {
    const id = chunks[i];
    const body = chunks[i + 1];
    map[id] = body.match(/\*\*Leksjon-ID:\*\* `([^`]+)`/)?.[1] ?? "";
  }
  return map;
}

function parseBlocks(text) {
  const blocks = text.replace(/\r\n/g, "\n").split(/^### Spørsmål (VS\d+)/m).slice(1);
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

function inferLesson(id) {
  const n = parseInt(id.slice(2), 10);
  if (n <= 7) return "L1";
  if (n <= 14) return "L2";
  if (n <= 21) return "L3";
  if (n <= 28) return "L4";
  if (n <= 34) return "L5";
  return "L6";
}

function inferType(question) {
  if (/hvilken påstand|hva er|hvilken er feil|hører ikke|typisk distraktor/i.test(question))
    return "anvendt";
  if (/\d+\s*(W|kW|V|A|Ω|m\b|kWh)/i.test(question)) return "scenario";
  return "anvendt";
}

function scoreQuestion(q, quizLesson) {
  const s = q.sections;
  const issues = [];
  const strengths = [];

  const body278 = [s.s2, s.s3, s.s4, s.s5, s.s6, s.s7, s.s8].join(" ");
  const words278 = wc(body278);
  const words26 = wc([s.s2, s.s3, s.s4, s.s5, s.s6].join(" "));

  if (!s.s1) issues.push("Mangler riktig svar (§1)");
  if (!s.s7) issues.push("Mangler §7 Huskeregel");
  if (!s.s8) issues.push("Mangler §8 Hvordan tenke på teoriprøven");
  if (words278 < 200) issues.push(`Under 200 ord i pedagogisk innhold (§2–8): ${words278}`);
  if (!s.s5.includes("⚠️")) issues.push("Mangler eksamensfelle-markør (§5)");

  const hasPractical =
    /montør|lærling|kandidat|inspektør|eier|montøren|lærlingen|kollega/i.test(s.s4);
  if (!hasPractical) issues.push("Praktisk eksempel mangler felt-kontekst (§4)");

  const wrongLines = s.s6.split("\n").filter((l) => l.startsWith("- "));
  if (wrongLines.length !== 3) issues.push(`§6 har ${wrongLines.length} feil-alternativ (forventet 3)`);

  const genericCount = (s.s6.match(/har hørt regelen halvt/g) || []).length;
  if (genericCount >= 2) issues.push(`Repeterende generisk distraktor-tekst (${genericCount}/3 i §6)`);

  const lessonMatch = s.s9.match(/`([^`]+)`/)?.[1];
  if (!lessonMatch) issues.push("Mangler leksjon (§9)");
  if (quizLesson && lessonMatch !== quizLesson)
    issues.push(`Feil leksjon: ${lessonMatch} vs quiz ${quizLesson}`);

  const expectedSlug = LESSON_SLUG[inferLesson(q.id)];
  if (lessonMatch && expectedSlug && lessonMatch !== expectedSlug)
    issues.push(`Feil leksjon-slug: ${lessonMatch} vs forventet ${expectedSlug}`);

  if (s.s8) {
    for (const key of [
      "Hva kandidaten bør se etter",
      "Ord som avslører",
      "Distraktorer",
      "Slik eliminerer",
    ]) {
      if (!s.s8.includes(key)) issues.push(`§8 mangler: ${key}`);
    }
  }

  if (s.s7 && wc(s.s7) < 4) issues.push("Huskeregel for kort");

  const letterBody = s.s2 + s.s3 + s.s4 + s.s5 + s.s7 + s.s8;
  if (/\bAlternativ [A-D]\b/.test(letterBody)) issues.push("Bokstavreferanse «Alternativ X» i brødtekst");
  if (/\bStrikk [A-D]\b/.test(s.s8)) issues.push("Bokstavreferanse «Strikk X» i §8 eliminering");

  const inverted =
    /hvilken er feil|hvilken påstand|hører ikke hjemme|typisk distraktor|feil distraktor/i.test(
      q.question
    );
  if (inverted && !s.s6.includes("oppgaven") && !s.s6.includes("distraktor"))
    issues.push("Invertert/meta-spørsmål: §6 bør tydeliggjøre oppgavetype");

  let status = "PASS";
  let score = 10;
  if (
    issues.some(
      (i) =>
        i.includes("Under 200") ||
        i.includes("Mangler riktig") ||
        i.includes("Mangler §7") ||
        i.includes("Mangler §8")
    )
  ) {
    if (issues.some((i) => i.includes("Mangler §7") || i.includes("Mangler §8"))) {
      status = "REVIEW";
      score = 7;
    } else {
      status = "REJECT";
      score = 4;
    }
  } else if (issues.length >= 2 || genericCount === 3) {
    status = "REVIEW";
    score = 7;
  } else if (issues.length === 1) {
    status = "REVIEW";
    score = 8;
  } else if (genericCount === 1) {
    score = 9;
  }

  if (words278 >= 280) strengths.push("god dybde");
  if (genericCount === 0) strengths.push("unike distraktor-forklaringer");
  if (/Montøren|montøren/.test(s.s4)) strengths.push("konkret montør-scenario");

  const boilerplate = BOILERPLATE_PATTERNS.filter((p) =>
    (s.s2 + s.s3 + s.s4 + s.s5 + s.s6 + s.s8).includes(p)
  );

  return {
    id: q.id,
    status,
    score,
    words278,
    words26,
    genericCount,
    issues,
    strengths,
    lesson: lessonMatch,
    lessonNum: inferLesson(q.id),
    type: inferType(q.question),
    boilerplate,
    question: q.question.slice(0, 55),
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
  const words = results.map((r) => r.words278);

  const boilerCounts = {};
  for (const r of results) {
    for (const p of r.boilerplate) {
      boilerCounts[p] = (boilerCounts[p] || 0) + 1;
    }
  }

  console.log(
    JSON.stringify(
      {
        total: results.length,
        pass: pass.length,
        review: review.length,
        reject: reject.length,
        avgScore: avg.toFixed(1),
        avgWords278: Math.round(words.reduce((a, b) => a + b, 0) / words.length),
        minWords278: Math.min(...words),
        maxWords278: Math.max(...words),
        under200: results.filter((r) => r.words278 < 200).map((r) => r.id),
        reviewIds: review.map((r) => ({ id: r.id, issues: r.issues, score: r.score, words: r.words278 })),
        rejectIds: reject.map((r) => ({ id: r.id, issues: r.issues })),
        boilerCounts,
        perLesson: ["L1", "L2", "L3", "L4", "L5", "L6"].map((L) => {
          const lr = results.filter((r) => r.lessonNum === L);
          return {
            L,
            count: lr.length,
            pass: lr.filter((r) => r.status === "PASS").length,
            review: lr.filter((r) => r.status === "REVIEW").length,
            avgScore: (lr.reduce((a, r) => a + r.score, 0) / lr.length).toFixed(1),
            avgWords: Math.round(lr.reduce((a, r) => a + r.words278, 0) / lr.length),
          };
        }),
        strongest: results
          .filter((r) => r.strengths.length >= 2 && r.words278 >= 300)
          .sort((a, b) => b.words278 - a.words278)
          .slice(0, 8)
          .map((r) => ({ id: r.id, words: r.words278, lesson: r.lessonNum, strengths: r.strengths })),
        weakest: results
          .sort((a, b) => a.words278 - b.words278)
          .slice(0, 6)
          .map((r) => ({ id: r.id, words: r.words278, status: r.status, issues: r.issues })),
        allResults: results.map((r) => ({
          id: r.id,
          status: r.status,
          score: r.score,
          words: r.words278,
          words26: r.words26,
          type: r.type,
          lesson: r.lessonNum,
          issues: r.issues,
        })),
      },
      null,
      2
    )
  );
}

main();
