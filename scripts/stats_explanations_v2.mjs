#!/usr/bin/env node
import fs from "fs";
import path from "path";
import { fileURLToPath } from "url";

const ROOT = path.resolve(path.dirname(fileURLToPath(import.meta.url)), "..");
const text = fs.readFileSync(path.join(ROOT, "docs", "QUIZ_EXPLANATIONS_MAALING_V2.md"), "utf8");

const wc = (s) => s.split(/\s+/).filter(Boolean).length;

function parseBlocks(text) {
  const blocks = text.replace(/\r\n/g, "\n").split(/^### Spørsmål (M\d+)/m).slice(1);
  const out = [];
  for (let i = 0; i < blocks.length; i += 2) {
    const id = blocks[i];
    const body = blocks[i + 1];
    const get = (re) => body.match(re)?.[1]?.trim() ?? "";
    const sections = {
      s2: get(/#### 2\. Hvorfor[\s\S]*?\n\n([\s\S]*?)\n\n#### 3\./),
      s3: get(/#### 3\. Hva[\s\S]*?\n\n([\s\S]*?)\n\n#### 4\./),
      s4: get(/#### 4\. Praktisk[\s\S]*?\n\n([\s\S]*?)\n\n#### 5\./),
      s5: get(/#### 5\.[\s\S]*?\n\n([\s\S]*?)\n\n#### 6\./),
      s6: get(/#### 6\. Hvorfor[\s\S]*?\n\n([\s\S]*?)\n\n#### 7\./),
      s7: get(/#### 7\. Huskeregel\n\n([\s\S]*?)\n\n#### 8\./),
      s8: get(/#### 8\. Hvordan[\s\S]*?\n\n([\s\S]*?)\n\n#### 9\./),
      s9: get(/#### 9\. Kobling[\s\S]*?\n\n([\s\S]*?)\n\n---/),
    };
    const w278 = wc([sections.s2, sections.s3, sections.s4, sections.s5, sections.s6, sections.s7, sections.s8].join(" "));
    const w246 = wc([sections.s2, sections.s3, sections.s4, sections.s6].join(" "));
    const lesson = sections.s9.match(/`([^`]+)`/)?.[1] ?? "";
    out.push({ id, w278, w246, lesson });
  }
  return out;
}

const blocks = parseBlocks(text);
const w278s = blocks.map((b) => b.w278);
console.log(JSON.stringify({ min278: Math.min(...w278s), avg278: Math.round(w278s.reduce((a, b) => a + b, 0) / 40), min246: Math.min(...blocks.map((b) => b.w246)), avg246: Math.round(blocks.map((b) => b.w246).reduce((a, b) => a + b, 0) / 40) }, null, 2));
