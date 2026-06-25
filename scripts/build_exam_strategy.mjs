#!/usr/bin/env node
/**
 * Sprint H3 — Build ELE3030 exam strategy for all 100 questions.
 * Output: scripts/_exam_strategy_batch_01..04.mjs
 * Run: node scripts/build_exam_strategy.mjs
 */

import fs from "fs";
import path from "path";
import { fileURLToPath } from "url";
import { DEEP } from "./quiz_explanations_v4_data.mjs";

const __dirname = path.dirname(fileURLToPath(import.meta.url));
const ROOT = path.resolve(__dirname, "..");
const QUIZ_PATH = path.join(ROOT, "docs", "QUIZ_DRAFT_PHASE1.md");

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
    questions.push({ id, question, opts, correct });
  }
  return questions;
}

function cleanTrap(examTrap) {
  return examTrap
    .replace(/^⚠️\s*\*\*Typisk eksamensfelle:\*\*\s*/i, "")
    .trim();
}

function wrongList(q) {
  return ["A", "B", "C", "D"]
    .filter((l) => l !== q.correct)
    .map((l) => ({ letter: l, text: q.opts[l] }));
}

function quoteOpts(list, max = 3) {
  return list
    .slice(0, max)
    .map((w) => `«${w.text}»`)
    .join(", ");
}

function detectType(q) {
  const t = q.question.toLowerCase();
  if (/hva måles i|måles i ampere|måles i volt|måles i ohm|måles i watt/.test(t)) return "quantity";
  if (/enheten|målt i/.test(t) && !/hva måles/.test(t)) return "unit";
  if (/formel|ohms lov|effekt ved|energiforbruk|totalmotstand|strømmen/.test(t)) return "formula";
  if (/hva skjer|innebærer|formål|hovedregel|skal normalt|skal:/.test(t)) return "concept";
  if (/hvilken spenning|hvilken type strøm|normalt koblet/.test(t)) return "standard";
  if (/risiko|hms|internkontroll|fel|fse|rcd|jordfeil|vern|måle|isolasjon|soner|ip/.test(t))
    return "regulation";
  if (/viser|gjelder|beskytter|er:/.test(t)) return "definition";
  return "general";
}

function buildStrategy(q) {
  const deep = DEEP[q.id];
  if (!deep) throw new Error(`Missing DEEP for ${q.id}`);
  const correct = q.opts[q.correct];
  const wrong = wrongList(q);
  const trap = cleanTrap(deep.examTrap);
  const type = detectType(q);
  const qLower = q.question.toLowerCase();

  let lookFor;
  let keywords;
  let traps;
  let elimination;

  const wrongQuoted = quoteOpts(wrong);

  switch (type) {
    case "quantity":
      lookFor = `Omvendt enhetsspørsmål: spørsmålet gir enheten (f.eks. ampere) og spør hvilken størrelse som måles. Kandidaten må gå fra enhet → størrelse, ikke motsatt.`;
      keywords = `Enheten i spørsmålet (${extractUnitFromQuestion(q.question)}) låser størrelsen. Riktig svar «${correct}» er den fysiske størrelsen denne enheten måler.`;
      traps = `${wrongQuoted} er andre størrelser med egne enheter. ${trap.split(".")[0]}.`;
      elimination = `Match hver enhet til sin størrelse: A→strøm, V→spenning, Ω→motstand, W→effekt. Stryk alt som ikke passer enheten i spørsmålet.`;
      break;

    case "unit":
      lookFor = `ELE3030 tester om kandidaten kan koble riktig størrelse til riktig SI-enhet. Spørsmålet handler om hva «${extractSubject(qLower)}» måles i — ikke generell «elektrisitet».`;
      keywords = `Nøkkelord i spørsmålet (${extractKeywords(q.question)}) peker mot enhet for ${extractSubject(qLower)}. Riktig svar er «${correct}» — match enhet direkte mot størrelsen spørsmålet navngir.`;
      traps = `Typiske feller: ${wrongQuoted} — andre enheter for andre størrelser. ${trap.split(".")[0]}.`;
      elimination = `Stryk alle alternativer som er enhet for feil størrelse (volt≠strøm, watt≠motstand). Behold kun enheten som hører til det spørsmålet faktisk spør om.`;
      break;

    case "formula":
      lookFor = `Regne- eller formelspørsmål. Kandidaten må kjenne riktig formel og bruke norske standardverdier (230 V, 50 Hz) der tall er gitt. Se etter hvilke størrelser (U, I, R, P) som inngår.`;
      keywords = `Tall og symboler i spørsmålet (${extractKeywords(q.question)}) avgjør formel. Riktig svar «${correct}» følger av korrekt formelvalg og regning — ikke gjetting på tall fra oppgaveteksten.`;
      traps = `Distraktorer: ${wrongQuoted}. ${trap.split(".").slice(0, 2).join(".")}.`;
      elimination = `Eliminer formler med feil størrelser (P der det skal være U/I/R). Regn der tall er gitt — stryk svar som kommer fra å ta et tall fra oppgaven uten formel.`;
      break;

    case "standard":
      lookFor = `Standardverdi-spørsmål — typisk høy frekvens på ELE3030. Kandidaten må skille norske normverdier fra utenlandske og fra andre spenningstyper (fase–nøytral vs. fase–fase).`;
      keywords = `Presis formulering i spørsmålet (${extractKeywords(q.question)}) er avgjørende. «${correct}» er riktig for akkurat den kombinasjonen spørsmålet beskriver — ikke generelt «norsk nett».`;
      traps = `${wrongQuoted} er klassiske distraktorer (USA/SELV/fase–fase). ${trap.split(".")[0]}.`;
      elimination = `Les nøyaktig hvilke ledere eller kontekst spørsmålet angir. Stryk verdier som gjelder feil land, feil lederpar eller feil strømform.`;
      break;

    case "regulation":
      lookFor = `Regelverk-/prosedyrespørsmål (FEL, FSE, HMS, NEK). Kandidaten skal kjenne hovedregel og unntak — ELE3030 tester ofte «hva skal gjøres først» eller «hva er lovpålagt».`;
      keywords = `Ord som «skal», «formål», «hovedregel», «før arbeid» og «dokumenteres» peker mot plikt og rekkefølge. Riktig svar «${correct}» svarer på det spørsmålet stiller — ikke bare et relatert fagbegrep.`;
      traps = `${wrongQuoted} høres faglig ut men svarer på feil dimensjon (vern vs. prosedyre, hast vs. sikkerhet). ${trap.split(".")[0]}.`;
      elimination = `Stryk alternativer som er «snarvei», «muntlig nok» eller «vernet ordner det». Behold svaret som følger FEL/FSE/internkontroll som hovedregel.`;
      break;

    default:
      lookFor = `Definisjons- eller sammenhengs-spørsmål. Kandidaten skal skille hva begrepet faktisk betyr fra hva som bare hører til samme tema. Se hva spørsmålet presiserer — ikke hva som generelt er «viktig i elektro».`;
      keywords = `Sentrale ord i spørsmålet (${extractKeywords(q.question)}) avgrenser svaret. «${correct}» treffer definisjonen eller funksjonen spørsmålet tester.`;
      traps = `ELE3030 legger ${wrongQuoted} inn fordi de er faglig beslektet men feil i denne sammenhengen. ${trap.split(".")[0]}.`;
      elimination = `Spør: «Svarer alternativet på akkurat det som er spurt?» Eliminer distraktorer som beskriver noe annet dokument, annen vern-type eller feil dimensjon.`;
  }

  // Per-question refinements for high-value exam patterns
  const refinements = REFINEMENTS[q.id];
  if (refinements) {
    lookFor = refinements.lookFor ?? lookFor;
    keywords = refinements.keywords ?? keywords;
    traps = refinements.traps ?? traps;
    elimination = refinements.elimination ?? elimination;
  }

  return {
    lookFor: trimSentences(lookFor, 4),
    keywords: trimSentences(keywords, 4),
    traps: trimSentences(traps, 4),
    elimination: trimSentences(elimination, 4),
  };
}

function extractSubject(qLower) {
  if (qLower.includes("spenning")) return "spenning";
  if (qLower.includes("strøm")) return "strøm";
  if (qLower.includes("motstand")) return "motstand";
  if (qLower.includes("effekt")) return "effekt";
  if (qLower.includes("energi")) return "energi";
  return "størrelsen";
}

function extractUnitFromQuestion(question) {
  const m = question.match(/\((A|V|Ω|W|Wh|kWh)\)/i) || question.match(/(ampere|volt|ohm|watt)/i);
  return m ? m[1] : "enheten i parentes";
}

function extractKeywords(question) {
  const stop = new Set(["hva", "hvilken", "hvilke", "er", "og", "i", "en", "et", "for", "av", "til", "på", "med", "den", "det", "som", "skal", "normalt"]);
  return question
    .replace(/[?():]/g, "")
    .split(/\s+/)
    .filter((w) => w.length > 3 && !stop.has(w.toLowerCase()))
    .slice(0, 4)
    .map((w) => w.toLowerCase())
    .join(", ") || "spørsmålsordene";
}

function trimSentences(text, maxSentences) {
  const parts = text.split(/(?<=[.!?])\s+/).filter(Boolean);
  return parts.slice(0, maxSentences).join(" ");
}

/** Question-specific ELE3030 refinements */
const REFINEMENTS = {
  1: {
    keywords: "Ordet «spenning» i spørsmålet låser svaret til volt (V). ELE3030 blander ofte alle fire grunnenheter i samme oppgaveblokk.",
    traps: "Ampere frister fordi strøm føles «mer elektrisk»; watt fordi det står på apparater. Begge er feil når spørsmålet sier spenning.",
  },
  2: {
    lookFor: "Presis lederkombinasjon: spørsmålet sier fase–nøytral i norske boliganlegg — ikke fase–fase og ikke utenlandsk standard.",
    keywords: "«fase–nøytral» og «boliganlegg» peker mot 230 V. 400 V gjelder bare mellom to faser.",
  },
  3: {
    keywords: "«måles i ampere (A)» låser svaret til strøm — ikke spenning, motstand eller effekt. Dette er omvendt enhetsspørsmål.",
    traps: "Spenning og effekt frister fordi begge «handler om elektrisitet» — men ampere er alltid strøm.",
  },
  5: {
    traps: "P = U × I er effektformelen — den står side om side med Ohms lov på nesten hver ELE3030-oppgave om formler.",
    elimination: "Ser du R i formelen → Ohms lov. Ser du P → effekt. Stryk alt som blander størrelser.",
  },
  6: {
    elimination: "Regn I = U/R = 230/23. Stryk 23 A (klassisk felle: ta R-tallet som svar uten regning) og 230 A (kortslutningsnivå).",
  },
  7: {
    traps: "«Strømmen reduseres» er intuitivt feil men svært vanlig — motstand i nevneren betyr motsatt effekt.",
  },
  17: {
    lookFor: "Dokumenttype-spørsmål: skiller enlinjeskjema (elektrisk logikk) fra plantegning (fysisk plassering).",
    traps: "«Fysisk plassering» frister fordi begge er tegninger — men enlinjeskjema viser kobling, ikke romgeometri.",
  },
  21: {
    keywords: "«Formål» og «før arbeid» peker mot proaktiv HMS — identifisere farer og velge tiltak, ikke reparere etterpå.",
  },
  22: {
    traps: "Spenning og strøm er fagord som høres riktige ut, men spørsmålet tester HMS-modellen risiko = sannsynlighet × konsekvens.",
  },
  25: {
    lookFor: "FSE-hovedregel: spenningsløst arbeid er default. ELE3030 tester om kandidaten kjenner unntak vs. hovedregel.",
  },
  30: {
    traps: "«Ingenting» frister fordi internkontroll virker abstrakt — men det er konkret dokumentasjon for hvordan FEL etterleves.",
  },
  58: {
    lookFor: "Våtrom/soner — ELE3030 tester at kandidaten vet at sone 0 er strengest, ikke mest liberalt.",
    traps: "«Ingen regler» og «alle stikk uten krav» frister fordi kandidaten undervurderer risiko nær vann.",
  },
  77: {
    keywords: "«Etter avspenning» og «spenningsprøver» peker mot obligatorisk verifikasjon — L-N, L-PE, N-PE med to-polet instrument.",
    elimination: "Stryk «bryteren er nok» og «kollega sa det var trygt». FSE krever målt bekreftelse.",
  },
  83: {
    traps: "Overlast og jordfeil er vanlige sikkerhetstemaer — men OV handler om kortvarige spenningstopper (lyn/transienter), ikke strømnivå.",
  },
  98: {
    lookFor: "Hierarki-spørsmål: hvilket RCD-vern reagerer ved lokal jordfeil på én kurs?",
    keywords: "«30 mA gruppe-RCD», «300 mA hoved-RCD» og «jordfeil på kurs» peker mot selektivitet — det følsomme vernet nærmest feilen skal løse ut først.",
    traps: "«300 mA alltid slår ut alle» ignorerer selektivitet. «Ingen skal løse ut» er farlig feilforståelse.",
    elimination: "30 mA gruppe-RCD løser ut lokalt. 300 mA hoved-RCD er backup for feil foran gruppevern — ikke for kursfeil.",
  },
  99: {
    traps: "«Lavere energiforbruk» frister fordi vern «styrer» noe — men vern kontrollerer sikkerhet/utkobling, ikke kWh.",
  },
};

function serializeStrategy(id, s) {
  return `  ${id}: {
    lookFor: ${JSON.stringify(s.lookFor)},
    keywords: ${JSON.stringify(s.keywords)},
    traps: ${JSON.stringify(s.traps)},
    elimination: ${JSON.stringify(s.elimination)},
  }`;
}

function writeBatch(name, entries) {
  const ids = Object.keys(entries).map(Number).sort((a, b) => a - b);
  const body = ids.map((id) => serializeStrategy(id, entries[id])).join(",\n");
  const file = `/** Sprint H3 — ELE3030 exam strategy batch (auto-generated + refinements) */\n\nexport const EXAM_STRATEGY = {\n${body},\n};\n`;
  const out = path.join(__dirname, name);
  fs.writeFileSync(out, file, "utf8");
  console.log(`Wrote ${out} (${ids.length} entries)`);
}

function main() {
  const questions = parseQuestions(fs.readFileSync(QUIZ_PATH, "utf8"));
  if (questions.length !== 100) {
    console.error(`Expected 100 questions, got ${questions.length}`);
    process.exit(1);
  }

  const all = {};
  for (const q of questions) {
    all[q.id] = buildStrategy(q);
  }

  const batches = [
    ["_exam_strategy_batch_01.mjs", 1, 25],
    ["_exam_strategy_batch_02.mjs", 26, 50],
    ["_exam_strategy_batch_03.mjs", 51, 75],
    ["_exam_strategy_batch_04.mjs", 76, 100],
  ];

  for (const [name, from, to] of batches) {
    const slice = {};
    for (let id = from; id <= to; id++) slice[id] = all[id];
    writeBatch(name, slice);
  }
}

main();
