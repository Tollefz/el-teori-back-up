#!/usr/bin/env node
import fs from "fs";
import path from "path";
import { fileURLToPath } from "url";

const ROOT = path.resolve(path.dirname(fileURLToPath(import.meta.url)), "..");
const QUIZ_PATH = path.join(ROOT, "docs", "QUIZ_DRAFT_MAALING_v1.0.1.md");
const EXP_PATH = path.join(ROOT, "docs", "QUIZ_EXPLANATIONS_MAALING_V2.md");

function norm(s) {
  return s.replace(/\*\*/g, "").replace(/\s+/g, " ").trim();
}

function parseQuiz(text) {
  const map = {};
  const chunks = text.replace(/\r\n/g, "\n").split(/^### Spørsmål (M\d+)/m).slice(1);
  for (let i = 0; i < chunks.length; i += 2) {
    const id = chunks[i];
    const body = chunks[i + 1];
    const question = body.match(/\n\n([\s\S]*?)\nA\) /)?.[1]?.trim() ?? "";
    const opts = {};
    for (const letter of ["A", "B", "C", "D"]) {
      const re = new RegExp(
        `${letter}\\) ([\\s\\S]*?)(?=\\n[A-D]\\)|\\n\\n\\*\\*Riktig|\\n\\n---|$)`
      );
      opts[letter] = body.match(re)?.[1]?.trim().replace(/\n/g, " ") ?? "";
    }
    const correct = body.match(/\*\*Riktig svar:\*\* ([A-D])/)?.[1] ?? "";
    map[id] = { question, opts, correct };
  }
  return map;
}

const quiz = parseQuiz(fs.readFileSync(QUIZ_PATH, "utf8"));
const expT = fs.readFileSync(EXP_PATH, "utf8");
const chunks = expT.replace(/\r\n/g, "\n").split(/^### Spørsmål (M\d+)/m).slice(1);
const issues = [];

for (let i = 0; i < chunks.length; i += 2) {
  const id = chunks[i];
  const body = chunks[i + 1];
  const qz = quiz[id];
  const eq = body.match(/\*\*Spørsmål:\*\* ([\s\S]*?)\n\n\*\*Alternativer:\*\*/)?.[1]?.trim();
  const s1 = body.match(/#### 1\. Riktig svar\n\n([\s\S]*?)\n\n#### 2\./)?.[1]?.trim();
  const altBlock = body.match(/\*\*Alternativer:\*\*\n([\s\S]*?)\n\n#### 1\./)?.[1] ?? "";
  const alts = altBlock.split("\n").filter((l) => l.startsWith("- ")).map((l) => l.slice(2));

  if (norm(eq) !== norm(qz.question)) issues.push(`${id}: question mismatch`);
  if (norm(s1) !== norm(qz.opts[qz.correct])) {
    issues.push(`${id}: s1 mismatch\n  exp: ${norm(s1).slice(0, 80)}\n  quiz: ${norm(qz.opts[qz.correct]).slice(0, 80)}`);
  }
  for (let j = 0; j < 4; j++) {
    const letter = "ABCD"[j];
    if (alts[j] && norm(alts[j]) !== norm(qz.opts[letter])) {
      issues.push(`${id}: alt ${letter} mismatch`);
    }
  }
  const s6 = body.match(/#### 6\.[\s\S]*?\n\n([\s\S]*?)\n\n#### 7\./)?.[1] ?? "";
  const wrongCount = s6.split("\n").filter((l) => l.startsWith("- ")).length;
  if (wrongCount !== 3) issues.push(`${id}: s6 has ${wrongCount} bullets (expected 3)`);

  const check = body.split("#### 9.")[0];
  if (/\bAlternativ [A-D]\b/.test(check)) issues.push(`${id}: Alternativ X ref`);
  if (/\bStrikk [A-D]\b/.test(check)) issues.push(`${id}: Strikk X ref`);
}

console.log(JSON.stringify({ questions: chunks.length / 2, issues }, null, 2));
process.exit(issues.length ? 1 : 0);
