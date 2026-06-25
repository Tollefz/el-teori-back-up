#!/usr/bin/env node
/** Pedagogical audit — QUIZ_EXPLANATIONS_VARME_VENTILASJON_V1.md */

import fs from "fs";
import path from "path";
import { fileURLToPath } from "url";

const __dirname = path.dirname(fileURLToPath(import.meta.url));
const ROOT = path.resolve(__dirname, "..");
const IN_PATH = process.argv[2]
  ? path.resolve(process.argv[2])
  : path.join(ROOT, "docs", "QUIZ_EXPLANATIONS_VARME_VENTILASJON_V1.md");
const QUIZ_PATH = path.join(ROOT, "docs", "QUIZ_DRAFT_VARME_VENTILASJON_v1.0.1.md");

const GENERIC_PATTERNS = [
  /har hørt regelen halvt/gi,
  /blander Phase 1-intro med Phase 2-dybde/gi,
  /Alternativet frister kandidater som/gi,
  /Alternativet svarer ikke på det spørsmålet tester/gi,
  /Dette er riktig svar — se §3\./g,
];

const VERN_BOILERPLATE = [
  /På ELE3030 \(K05\) skal kandidaten begrunne vernvalg/gi,
  /NEK 400 kap\. 43 og FEL § 23/gi,
  /Montøren dokumenterer valg og konsekvens i rapport og kan forklare det muntlig ved sluttkontroll/gi,
  /feil vern gir tripping, kabelskade eller unødvendig total utkobling/gi,
  /113\/112|offer nummer to|frigjøring før 113/gi,
];

const EXPECTED_LESSON = {
  VV01: "varme-ventilasjon/varmeprinsipper",
  VV02: "varme-ventilasjon/varmeprinsipper",
  VV03: "varme-ventilasjon/varmeprinsipper",
  VV04: "varme-ventilasjon/elektrisk-oppvarming",
  VV05: "varme-ventilasjon/elektrisk-oppvarming",
  VV06: "varme-ventilasjon/elektrisk-oppvarming",
  VV07: "varme-ventilasjon/elektrisk-oppvarming",
  VV08: "varme-ventilasjon/elektrisk-oppvarming",
  VV09: "varme-ventilasjon/ventilasjon-grunnlag",
  VV10: "varme-ventilasjon/ventilasjon-grunnlag",
  VV11: "varme-ventilasjon/ventilasjon-grunnlag",
  VV12: "varme-ventilasjon/styring-og-regulering",
  VV13: "varme-ventilasjon/styring-og-regulering",
  VV14: "varme-ventilasjon/styring-og-regulering",
  VV15: "varme-ventilasjon/styring-og-regulering",
  VV16: "varme-ventilasjon/feilsoking-varme-ventilasjon",
  VV17: "varme-ventilasjon/feilsoking-varme-ventilasjon",
  VV18: "varme-ventilasjon/feilsoking-varme-ventilasjon",
  VV19: "varme-ventilasjon/eksamen-feil-varme",
  VV20: "varme-ventilasjon/eksamen-feil-varme",
};

function wc(s) {
  return s.split(/\s+/).filter(Boolean).length;
}

function parseQuizMeta(text) {
  const map = {};
  const normalized = text.replace(/\r\n/g, "\n");
  const re = /^### Spørsmål (VV\d+)[^\n]*\n\n([\s\S]*?)(?=\n---\n|\n## L\d+ —|\n## Oppsummering|\n## Referanser)/gm;
  let m;
  while ((m = re.exec(normalized)) !== null) {
    const id = m[1];
    const body = m[2];
    const lessonMatches = body.match(/\*\*Leksjon-ID:\*\* `([^`]+)`/g);
    const lesson = lessonMatches?.pop()?.match(/`([^`]+)`/)?.[1] ?? "";
    const kmMatches = body.match(/\*\*Kompetansemål:\*\* (K\d+)/g);
    const km = kmMatches?.pop()?.replace(/\*\*Kompetansemål:\*\* /, "") ?? "";
    map[id] = { lesson, km, correct: body.match(/\*\*Riktig svar:\*\* ([A-D])/)?.[1] ?? "" };
  }
  return map;
}

function parseBlocks(text) {
  const blocks = text.replace(/\r\n/g, "\n").split(/^### Spørsmål (VV\d+)/m).slice(1);
  const out = [];
  for (let i = 0; i < blocks.length; i += 2) {
    const id = blocks[i];
    const body = blocks[i + 1];
    const get = (re) => body.match(re)?.[1]?.trim() ?? "";
    const sections = {
      s1: get(/#### 1\. Spørsmål\n\n([\s\S]*?)\n\n#### 2\./),
      s2: get(/#### 2\. Faglig forklaring\n\n([\s\S]*?)\n\n#### 3\./),
      s3: get(/#### 3\. Hvorfor riktig svar er riktig\n\n([\s\S]*?)\n\n#### 4\./),
      s4: get(/#### 4\. Praktisk montørperspektiv\n\n([\s\S]*?)\n\n#### 5\./),
      s5: get(/#### 5\.[\s\S]*?\n\n([\s\S]*?)\n\n#### 6\./),
      s6: get(/#### 6\. Forklaring av alle alternativer\n\n([\s\S]*?)\n\n#### 7\./),
      s7: get(/#### 7\. Huskeregel\n\n([\s\S]*?)\n\n#### 8\./),
      s8: get(/#### 8\. Hvordan tenke på prøven\n\n([\s\S]*?)\n\n#### 9\./),
      s9: get(/#### 9\. Kobling til teori\n\n([\s\S]*?)\n\n---/),
    };
    out.push({ id, sections });
  }
  return out;
}

function scoreQuestion(q, quiz) {
  const s = q.sections;
  const issues = [];
  const body28 = [s.s2, s.s3, s.s4, s.s5, s.s6, s.s7, s.s8].join(" ");
  const words28 = wc(body28);

  for (let i = 1; i <= 9; i++) {
    if (!s[`s${i}`]) issues.push(`Mangler §${i}`);
  }
  if (words28 < 200) issues.push(`Under 200 ord §2–8: ${words28}`);
  if (!s.s5.includes("⚠️")) issues.push("Mangler ⚠️ §5");
  if (!/montør|lærling|kandidat|eier|formann|kunde|husstand/i.test(s.s4))
    issues.push("§4 mangler felt-kontekst");

  const altLines = s.s6.split("\n").filter((l) => l.startsWith("- "));
  if (altLines.length !== 4) issues.push(`§6 har ${altLines.length} alternativer (forventet 4)`);

  for (const line of altLines) {
    if (!line.includes(" — ")) issues.push("§6 mangler « — »-skille");
    const textPart = line.split(" — ")[0];
    if (textPart.length < 15) issues.push("§6 alternativtekst for kort");
  }

  let genericCount = 0;
  for (const pat of GENERIC_PATTERNS) {
    genericCount += (s.s6.match(pat) || []).length;
  }
  if (genericCount >= 2) issues.push(`Generisk §6-avslutning (${genericCount})`);

  for (const pat of VERN_BOILERPLATE) {
    if (pat.test(body28)) issues.push(`Vern-boilerplate: ${pat.source.slice(0, 40)}`);
  }

  const km = s.s9.match(/\*\*Kompetansemål:\*\* (K\d+)/)?.[1];
  if (quiz?.km && km && km !== quiz.km) issues.push(`KM mismatch: ${km} vs quiz ${quiz.km}`);

  const lesson = s.s9.match(/\*\*Leksjon:\*\* `([^`]+)`/)?.[1];
  const expectedLesson = EXPECTED_LESSON[q.id];
  if (expectedLesson && lesson && lesson !== expectedLesson) {
    issues.push(`Leksjon mismatch: ${lesson} vs forventet ${expectedLesson}`);
  }
  if (!s.s9.includes("THEORY_VARME_VENTILASJON_PHASE2")) {
    issues.push("§9 mangler teori-lenke");
  }
  const ln = s.s9.match(/§ L(\d)/)?.[1];
  const expectedLn = expectedLesson?.split("/")[1];
  const lnMap = {
    varmeprinsipper: "1",
    "elektrisk-oppvarming": "2",
    "ventilasjon-grunnlag": "3",
    "styring-og-regulering": "4",
    "feilsoking-varme-ventilasjon": "5",
    "eksamen-feil-varme": "6",
  };
  if (expectedLn && ln && lnMap[expectedLn] !== ln) {
    issues.push(`§9 L${ln} vs forventet L${lnMap[expectedLn]}`);
  }

  for (const key of ["Hva kandidaten bør se etter", "Ord som avslører", "Distraktorer", "Slik eliminerer"]) {
    if (!s.s8.includes(key)) issues.push(`§8 mangler: ${key}`);
  }
  if (wc(s.s7) < 4) issues.push("§7 for kort");

  const letterBody = s.s2 + s.s3 + s.s4 + s.s5 + s.s7 + s.s8;
  if (/\bAlternativ [A-D]\b/.test(letterBody)) issues.push("«Alternativ X» i brødtekst");
  if (/\b[A-D]\)\b/.test(letterBody)) issues.push("Bokstavparentes A) i brødtekst");
  if (/\bVelg [A-D]\.\s*$|\bStrikk [A-D]\b|\bVelg [A-D]\b/.test(s.s8)) issues.push("Bokstav i §8 eliminering");

  let status = "PASS";
  let score = 10;
  if (issues.some((i) => i.includes("Under 200") || i.startsWith("Mangler §"))) {
    status = "REJECT";
    score = 4;
  } else if (issues.some((i) => i.includes("KM mismatch") || i.includes("Leksjon mismatch"))) {
    status = "REVIEW";
    score = 7;
  } else if (issues.length >= 2 || genericCount === 3) {
    status = "REVIEW";
    score = 7;
  } else if (issues.length === 1) {
    status = "REVIEW";
    score = 8.5;
  } else if (genericCount === 1) score = 9;

  return { status, score, issues, words28, genericCount, km, lesson };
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
const words = results.map((r) => r.words28);
const k05 = results.filter((r) => r.km === "K05").length;
const k06 = results.filter((r) => r.km === "K06").length;
const k08 = results.filter((r) => r.km === "K08").length;

const endings = {};
for (const r of results) {
  for (const line of r.sections.s6.split("\n").filter((l) => l.startsWith("- "))) {
    const tail = line.split(" — ").slice(1).join(" — ").trim();
    if (tail.length > 30) endings[tail] = (endings[tail] || []).concat(r.id);
  }
}
const dupEndings = Object.entries(endings).filter(([, ids]) => ids.length >= 3);

const letterHits = results.filter((r) =>
  r.issues.some((i) => i.includes("Bokstav") || i.includes("Alternativ X"))
);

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
      minId: results.find((r) => r.words28 === Math.min(...words))?.id,
      maxId: results.find((r) => r.words28 === Math.max(...words))?.id,
      below200: results.filter((r) => r.words28 < 200).map((r) => r.id),
      k05,
      k06,
      k08,
      quizK05: Object.values(quizMeta).filter((m) => m.km === "K05").length,
      quizK06: Object.values(quizMeta).filter((m) => m.km === "K06").length,
      quizK08: Object.values(quizMeta).filter((m) => m.km === "K08").length,
      kmMismatch: results.filter((r) => r.issues.some((i) => i.includes("KM mismatch"))).map((r) => ({
        id: r.id,
        issues: r.issues,
      })),
      genericTotal: results.reduce((a, r) => a + r.genericCount, 0),
      dupEndings: dupEndings.map(([t, ids]) => ({ text: t.slice(0, 80), count: ids.length, ids })),
      vernBoilerplate: VERN_BOILERPLATE.map((p) => ({
        pattern: p.source.slice(0, 50),
        count: (text.match(p) || []).length,
      })),
      letterHits: letterHits.map((r) => ({ id: r.id, issues: r.issues })),
      reviewItems: results.filter((r) => r.status === "REVIEW").map((r) => ({
        id: r.id,
        score: r.score,
        issues: r.issues,
        words: r.words28,
      })),
      rejectItems: results.filter((r) => r.status === "REJECT").map((r) => ({ id: r.id, issues: r.issues })),
      byLesson: Object.fromEntries(
        ["L1", "L2", "L3", "L4", "L5", "L6"].map((ln) => {
          const ids = results.filter((r) => r.sections.s9.includes(`§ ${ln.replace("L", "L")}`));
          const lnNum = ln;
          const filtered = results.filter((r) => {
            const m = r.sections.s9.match(/§ L(\d)/);
            return m && `L${m[1]}` === lnNum;
          });
          return [
            lnNum,
            {
              count: filtered.length,
              pass: filtered.filter((r) => r.status === "PASS").length,
              review: filtered.filter((r) => r.status === "REVIEW").length,
              avgWords: Math.round(filtered.reduce((a, r) => a + r.words28, 0) / (filtered.length || 1)),
              avgScore: Math.round((filtered.reduce((a, r) => a + r.score, 0) / (filtered.length || 1)) * 10) / 10,
            },
          ];
        })
      ),
      strongest: [...results].sort((a, b) => b.words28 - a.words28).slice(0, 8).map((r) => ({
        id: r.id,
        words: r.words28,
        score: r.score,
        lesson: r.sections.s9.match(/§ L(\d)/)?.[0],
      })),
      weakest: [...results].sort((a, b) => a.words28 - b.words28).slice(0, 8).map((r) => ({
        id: r.id,
        words: r.words28,
        score: r.score,
        issues: r.issues,
        lesson: r.sections.s9.match(/§ L(\d)/)?.[0],
      })),
      all: results.map((r) => ({
        id: r.id,
        status: r.status,
        score: r.score,
        words: r.words28,
        km: r.km,
        lesson: r.sections.s9.match(/§ L(\d)/)?.[0] ?? "",
        issues: r.issues,
      })),
    },
    null,
    2
  )
);
