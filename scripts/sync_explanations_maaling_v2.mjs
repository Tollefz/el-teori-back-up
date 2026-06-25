#!/usr/bin/env node
/** Sync QUIZ_EXPLANATIONS_MAALING_V1 → V2 from QUIZ_DRAFT_MAALING_v1.0.1 */

import fs from "fs";
import path from "path";
import { fileURLToPath } from "url";

const __dirname = path.dirname(fileURLToPath(import.meta.url));
const ROOT = path.resolve(__dirname, "..");
const QUIZ_PATH = path.join(ROOT, "docs", "QUIZ_DRAFT_MAALING_v1.0.1.md");
const V1_PATH = path.join(ROOT, "docs", "QUIZ_EXPLANATIONS_MAALING_V1.md");
const OUT_PATH = path.join(ROOT, "docs", "QUIZ_EXPLANATIONS_MAALING_V2.md");

const REWRITTEN = new Set(["M05", "M14", "M23", "M34"]);
const PERMUTED = new Set(["M02", "M09", "M11", "M13", "M18", "M20", "M35"]);

function norm(s) {
  return s.replace(/\*\*/g, "").replace(/\s+/g, " ").trim().toLowerCase().slice(0, 40);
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
      const m = body.match(re);
      opts[letter] = m?.[1]?.trim().replace(/\n/g, " ") ?? "";
    }
    const correct = body.match(/\*\*Riktig svar:\*\* ([A-D])/)?.[1] ?? "";
    const lesson = body.match(/\*\*Leksjon-ID:\*\* `([^`]+)`/)?.[1] ?? "";
    map[id] = { question, opts, correct, lesson };
  }
  return map;
}

function parseSection6(s6) {
  const bullets = [];
  for (const line of s6.split("\n")) {
    if (!line.startsWith("- **")) continue;
    const m = line.match(/^- \*\*([^*]+(?:\*\*[^*]+)?)\*\*(?: — | — )([\s\S]*)$/);
    if (!m) {
      const m2 = line.match(/^- \*\*(.+?)\*\* — (.+)$/);
      if (m2) bullets.push({ key: m2[1].replace(/\*\*/g, ""), expl: m2[2] });
      continue;
    }
    bullets.push({ key: m[1].replace(/\*\*/g, ""), expl: m[2] });
  }
  return bullets;
}

function rebuildSection6(wrongOpts, oldS6) {
  const oldBullets = parseSection6(oldS6);
  const lines = [];
  for (const opt of wrongOpts) {
    const optNorm = norm(opt);
    let match = oldBullets.find((b) => norm(b.key).includes(optNorm.slice(0, 25)) || optNorm.includes(norm(b.key).slice(0, 25)));
    if (!match) {
      match = oldBullets.find((b) => {
        const bn = norm(b.key);
        const words = optNorm.split(" ").filter((w) => w.length > 4);
        return words.some((w) => bn.includes(w));
      });
    }
    const expl = match?.expl ?? "Dette alternativet er faglig feil i scenarioet — se riktig svar og teori.";
    const key = opt.replace(/\*\*/g, (m, o) => m); // keep markdown
    lines.push(`- **${opt.replace(/\*\*/g, "")}** — ${expl}`);
  }
  return lines.join("\n");
}

function lessonSection(lesson, section) {
  const names = {
    "maaling-feilsoking/multimeter-u-i-r": "Multimeter — spenning, strøm og motstand",
    "maaling-feilsoking/stromtang-belastning": "Strømtang og belastningsmåling",
    "maaling-feilsoking/kontinuitet-pe": "Kontinuitetsmåling og PE-kontroll",
    "maaling-feilsoking/isolasjon-feilsoking": "Isolasjonsmåling og feilsøking",
    "maaling-feilsoking/systematisk-feilsoking": "Systematisk feilsøking",
    "maaling-feilsoking/malefeil-eksamen": "Målefeil og eksamensfeller",
  };
  return `**Leksjon:** \`${lesson}\` — ${names[lesson] ?? lesson}
**Utvidet teori:** [THEORY_MAALING_PHASE2.md](./THEORY_MAALING_PHASE2.md) § ${section}
**Kompetansemål:** K05
**Quiz-kilde:** [QUIZ_DRAFT_MAALING_v1.0.1.md](./QUIZ_DRAFT_MAALING_v1.0.1.md)`;
}

const LESSON_SECTION = {
  M01: "L1", M02: "L1", M03: "L1", M04: "L1", M05: "L1", M06: "L1", M07: "L1",
  M08: "L2", M09: "L2", M10: "L2", M11: "L2", M12: "L2", M13: "L2", M14: "L2",
  M15: "L3", M16: "L3", M17: "L3", M18: "L3", M19: "L3", M20: "L3", M21: "L3",
  M22: "L4", M23: "L4", M24: "L4", M25: "L4", M26: "L4", M27: "L4", M28: "L4",
  M29: "L5", M30: "L5", M31: "L5", M32: "L5", M33: "L5", M34: "L5",
  M35: "L6", M36: "L6", M37: "L6", M38: "L6", M39: "L6", M40: "L6",
};

// Full replacement blocks for rewritten quiz questions
const NEW_BLOCKS = {
  M05: `### Spørsmål M05

**Spørsmål:** Montøren skal bytte stikk på **avspente B16-kurs**. Multimeter viser **0 V L–N** på kursen han skal jobbe på. I **nabokurs** i samme tavle (fortsatt aktiv) måler han **85 V L–N uten last**. Kollegaen sier: «Din kurs er 0 V — start demontering.» Hva er riktig etter **FSE**?

**Alternativer:**
- Kollegaen har rett — egen kurs er spenningsløs når multimeter viser 0 V
- Mål strøm i serie på kursen — det bekrefter avspenning
- Megger 500 V på avspente kurs erstatter spenningsprøver
- **Multimeter 0 V er ikke tilstrekkelig** — **spenningsprøver på alt du skal røre** og vurder **felles N / indusert spenning** i anlegget

#### 1. Riktig svar

Multimeter 0 V er ikke tilstrekkelig — spenningsprøver på alt du skal røre og vurder felles N / indusert spenning i anlegget

#### 2. Hvorfor riktig svar er riktig

Null volt på avspent B16-kurs betyr at vernet er ut — ikke at alle farlige spenninger er borte. Nabokurs i samme tavle viser 85 V L–N uten last, noe som kan indikere indusert eller fantomspenning i felles anlegg. FSE krever fem-stegs avspenning med godkjente spenningsprøver på alle ledere og komponenter montøren skal røre. Multimeter alene erstatter ikke dette — særlig når scenarioet viser at «0 V» og «merkelig spenning i nabolag» kan forekomme samtidig.

#### 3. Hva konseptet betyr

Sikker arbeidsrutine skiller observasjon (multimeter viser 0 V) fra verifisert spenningsløs tilstand. Indusert spenning fra nærliggende aktive kurser, kapasitiv kobling eller svak tilbakeføring kan gi villedende bilder. Kollegaens konklusjon «0 V = trygt» er falsk trygghet — akkurat det Phase 2 og ELE3030 tester sammen med L6 fantomspenning.

#### 4. Praktisk eksempel fra elektrikerfaget

Montøren har slått av B16 og målt 0 V på stikk. Før demontering: spenningsprøver på L, N og PE i arbeidsområdet, sjekk at nabokurser ikke gir farlig tilbakekobling via felles N, dokumenter avspenning og sperr mot re-innkobling. 85 V på nabokurs uten last er advarsel om at anlegget kan ha indusert spenning — ikke grønt lys for å hoppe over FSE.

#### 5. ⚠️ Typisk eksamensfelle

⚠️ **Typisk eksamensfelle:** «Kollegaen har rett — 0 V = trygt» er hovedfellen fordi det føles praktisk. Eksamen kombinerer ofte 0 V med hint om villedende spenning — kandidaten må velge spenningsprøver, ikke kollegaens snarvei.

#### 6. Hvorfor de andre svarene er feil

- **Kollegaen har rett — egen kurs er spenningsløs når multimeter viser 0 V** — 0 V på én kurs etter utløst vern garanterer ikke trygt arbeid. Nabokurs med 85 V uten last viser at multimeter alene kan vile — FSE krever spenningsprøver.
- **Mål strøm i serie på kursen — det bekrefter avspenning** — Strømmåling i serie krever strømføring og bekrefter ikke avspenning — det er feil metode og potensielt farlig som «trygghetstest».
- **Megger 500 V på avspente kurs erstatter spenningsprøver** — Megger med høy testspenning er for isolasjonsmåling på avspent kurs — aldri erstatning for spenningsprøver ved arbeidsforberedelse.

#### 7. Huskeregel

0 V på multimeter ≠ trygt. Spenningsprøver på alt du skal røre — vurder felles N og nabolag.

#### 8. Hvordan tenke på teoriprøven

- **Hva kandidaten bør se etter:** Scenario med utløst vern + 0 V + villedende spenning i nabolag. Kandidaten skal velge FSE-rutine med spenningsprøver — ikke kollegaens konklusjon.
- **Ord som avslører riktig svar:** «spenningsprøver», «FSE», «0 V ikke tilstrekkelig», «indusert spenning», «felles N», «85 V nabokurs» peker mot riktig svar.
- **Distraktorer som ofte lurer:** «0 V = trygt» og «kollegaen har rett» er hovedfeller. Strøm i serie og megger som avspenningsbekreftelse er absurde.
- **Slik eliminerer du feil svar:** Steg 1: Arbeid på anlegg → FSE. Steg 2: 0 V + 85 V nabo → multimeter alene utilstrekkelig. Steg 3: Strikk strøm i serie og megger som erstatning. Steg 4: Velg spenningsprøver på alt du skal røre.

#### 9. Kobling til teori-leksjon

${lessonSection("maaling-feilsoking/multimeter-u-i-r", "L1")}

---
`,

  M14: `### Spørsmål M14

**Spørsmål:** Næringskjøkken: **B32** har **trippet ved lunsj** to dager på rad. Kunden vil **ikke** stenge kursen — produksjon pågår. Kl. 11:10 skal montøren **dokumentere steady-state I** på **L** og vurdere **overlast-hypotese** (sammenlign med **In = 32 A**). Hva velger han?

**Alternativer:**
- **Strømtang på L** — måler **≈28 A** uten seriebrudd; grunnlag for overlast-vurdering
- Multimeter 10 A-stikk **i serie** — krever brudd i kretsen og stopper produksjon
- Megger **L–PE** på live kurs — jordfeildiagnose, ikke belastning
- Ω-modus **L–N live** — gir spenning, ikke driftsstrøm

#### 1. Riktig svar

Strømtang på L — måler ≈28 A uten seriebrudd; grunnlag for overlast-vurdering

#### 2. Hvorfor riktig svar er riktig

Kunden krever at kursen forblir i drift — montøren må dokumentere steady-state strøm uten å bryte kretsen. Strømtang på L gir ca. 28 A uten seriebrudd, som kan sammenlignes med In = 32 A for overlast-hypotese. Dette kobler direkte til M09 (lunsj-tripping) og M31 (tripping etter tid): målt I nær In over tid gir termisk utløsning. Serie multimeter stopper produksjon; megger og Ω-modus måler ikke driftsstrøm.

#### 3. Hva konseptet betyr

Instrumentvalg i feilsøking avhenger av symptom, kontekst og om kretsen må være intakt. Overlast feilsøkes med dokumentert målt I — ikke generelt «tang vs multimeter». Tavle-kontekst med produksjon pågår gjør non-invasiv tang til riktig valg. Jordfeil og spenning er andre feiltyper med andre instrumenter.

#### 4. Praktisk eksempel fra elektrikerfaget

Kl. 11:10 klemmer montøren tangen rundt L i tavle på B32-kursen. Avlesning 28 A steady-state noteres i driftslogg sammen med klokkeslett og tilkoblet utstyr. Han sammenligner med In = 32 A og vurderer fordeling av last — uten å stenge kjøkkenet. Serie multimeter ville krevd brudd og stoppet produksjon unødvendig.

#### 5. ⚠️ Typisk eksamensfelle

⚠️ **Typisk eksamensfelle:** «Multimeter i serie» velges fordi kandidater kjenner strømmåling med multimeter — men det krever kretsbrudd og stopper produksjon, i strid med scenarioets krav.

#### 6. Hvorfor de andre svarene er feil

- **Multimeter 10 A-stikk i serie — krever brudd i kretsen og stopper produksjon** — Serie multimeter krever brudd i kretsen og stopper produksjon — motsatt av kundens krav og feil metode for steady-state dokumentasjon i drift.
- **Megger L–PE på live kurs — jordfeildiagnose, ikke belastning** — Megger L–PE på live kurs er jordfeildiagnose — ikke belastningsmåling. Feil feiltype og feil instrument for overlast-hypotese.
- **Ω-modus L–N live — gir spenning, ikke driftsstrøm** — Ω-modus L–N live gir ikke driftsstrøm — det er feil modus for å dokumentere I. Spenning og motstand erstatter ikke strømtang for belastning.

#### 7. Huskeregel

Overlast i drift → strømtang på L uten seriebrudd. Dokumenter målt I mot In.

#### 8. Hvordan tenke på teoriprøven

- **Hva kandidaten bør se etter:** B32 lunsj-tripping + kurs må forbli aktiv + dokumentere I. Kandidaten skal velge strømtang non-invasiv.
- **Ord som avslører riktig svar:** «steady-state I», «uten seriebrudd», «≈28 A», «In = 32 A», «produksjon pågår», «overlast-hypotese» er fasitmarkører.
- **Distraktorer som ofte lurer:** Multimeter serie høres riktig ut for strøm, men stopper produksjon. Megger og Ω-modus er feil feiltype.
- **Slik eliminerer du feil svar:** Steg 1: Dokumentere I i drift → tang. Steg 2: Produksjon pågår → ikke seriebrudd. Steg 3: Strikk megger og Ω. Steg 4: Velg strømtang på L.

#### 9. Kobling til teori-leksjon

${lessonSection("maaling-feilsoking/stromtang-belastning", "L2")}

---
`,

  M23: `### Spørsmål M23

**Spørsmål:** Stuekurs etter ny installasjon. Eier krever: «**Megge med TV og ruteren tilkoblet** — dere er ferdige på fem minutter.» Første test med alt på: **L–PE = 0,35 MΩ** (minimum oppgitt **≥ 1 MΩ**). **Avspent**, elektronikk **frakoblet**: **L–PE = 22 MΩ**. Hva er riktig konklusjon?

**Alternativer:**
- Kursen har **permanent jordfeil** — ikke idriftsett
- Multimeter Ω gir samme svar — megger er unødvendig
- **Tilkoblet elektronikk ga falskt lav MΩ** — frakoble før megger; **OK etter riktig prosedyre**
- 0,35 MΩ er akseptabelt i bolig når elektronikk står på

#### 1. Riktig svar

Tilkoblet elektronikk ga falskt lav MΩ — frakoble før megger; OK etter riktig prosedyre

#### 2. Hvorfor riktig svar er riktig

Første måling med TV og ruter tilkoblet ga 0,35 MΩ — under oppgitt minimum 1 MΩ. Etter avspenning og frakobling av elektronikk: 22 MΩ, godt over kravet. Tilkoblet elektronikk kan gi villedende lav isolasjon pga. parallellbaner i utstyr — ikke permanent jordfeil i installasjonen. Riktig konklusjon: frakoble elektronikk før megger; kursen er OK etter riktig prosedyre.

#### 3. Hva konseptet betyr

Isolasjonsmåling krever at kursen er avspent og fri for komponenter som kan gi feilavlesning eller ta skade. Phase 2 tester tolking av motstridende måleresultater — ikke bare regelen «frakoble elektronikk» som isolert prosedyresteg. Sammenligning før/etter frakobling er diagnostisk verktøy.

#### 4. Praktisk eksempel fra elektrikerfaget

Eier presser på tidsbesparelse. Montøren forklarer at 0,35 MΩ med elektronikk tilkoblet er upålitelig, frakobler TV og ruter, megger på nytt og får 22 MΩ. Protokoll signeres — eier informeres om at «rask megger med alt på» gir feil konklusjon og kan ødelegge utstyr.

#### 5. ⚠️ Typisk eksamensfelle

⚠️ **Typisk eksamensfelle:** «Permanent jordfeil — ikke idriftsett» velges fordi 0,35 MΩ er under minimum — uten å vurdere at elektronikk kan gi falskt lav verdi. Eksamen tester tolking, ikke bare grenseverdi.

#### 6. Hvorfor de andre svarene er feil

- **Kursen har permanent jordfeil — ikke idriftsett** — 22 MΩ etter frakobling viser at installasjonen oppfyller krav — 0,35 MΩ med elektronikk på var villedende, ikke permanent jordfeil.
- **Multimeter Ω gir samme svar — megger er unødvendig** — Multimeter Ω gir ikke samme resultat som megger med høy testspenning — det avslører ikke samme isolasjonssvikt og er ikke erstatning.
- **0,35 MΩ er akseptabelt i bolig når elektronikk står on** — 0,35 MΩ under oppgitt 1 MΩ minimum er aldri akseptabelt — uansett elektronikk. Riktig prosedyre er frakoble og måle på nytt.

#### 7. Huskeregel

Lav MΩ med elektronikk på → mål på nytt avspent uten elektronikk før konklusjon.

#### 8. Hvordan tenke på teoriprøven

- **Hva kandidaten bør se etter:** To måleresultater: 0,35 MΩ med elektronikk, 22 MΩ uten. Kandidaten skal tolke falskt lav verdi — ikke permanent feil.
- **Ord som avslører riktig svar:** «falskt lav MΩ», «elektronikk frakoblet», «22 MΩ OK», «frakoble før megger», «tolking» er fasitmarkører.
- **Distraktorer som ofte lurer:** «Permanent jordfeil» ved første lav verdi uten å se andre måling. «Akseptabelt med elektronikk på» under oppgitt minimum.
- **Slik eliminerer du feil svar:** Steg 1: To målinger — sammenlign kontekst. Steg 2: 22 MΩ uten elektronikk → OK. Steg 3: Strikk permanent jordfeil. Steg 4: Velg falskt lav med elektronikk på.

#### 9. Kobling til teori-leksjon

${lessonSection("maaling-feilsoking/isolasjon-feilsoking", "L4")}

---
`,

  M34: `### Spørsmål M34

**Spørsmål:** **B16** står **ut** på soveromskurs. Eier: «**ingen strøm.**» **230 V L–N** ved tavle på kurs (kabel OK). **Ingen last** tilkoblet. Vern **løser umiddelbart** ved innkobling. Første **målevalg**?

**Alternativer:**
- Strømtang på L — finn **overlast** (typisk ved tripping **etter tid**)
- Bytt B16 — vernet er defekt
- Reset og «se om det holder» — symptom er «løst»
- **Megger L–PE / PE-kontinuitet** — umiddelbar utløsning **uten last** tyder **kort/jordfeil**, ikke overlast

#### 1. Riktig svar

Megger L–PE / PE-kontinuitet — umiddelbar utløsning uten last tyder kort/jordfeil, ikke overlast

#### 2. Hvorfor riktig svar er riktig

Utløst B16 er observasjon (symptom) — ikke diagnose. 230 V L–N ved tavle bekrefter forsyning til kurs; ingen last tilkoblet; vern løser umiddelbart ved innkobling. Dette mønsteret tyder på hard feil (kortslutning, jordfeil, isolasjonssvikt) — ikke overlast som typisk gir termisk utløsning etter tid med last. Første målevalg: megger L–PE og PE-kontinuitet — ikke strømtang for overlast eller blindt vernbytte.

#### 3. Hva konseptet betyr

Systematisk feilsøking kobler symptom til målevalg. Umiddelbar utløsning uten last skiller seg fra M31 (tripping etter 20–30 min med ovn). Symptom ≠ årsak — men på eksamen testes det via konkret målehandling, ikke bare meta-definisjon. L5-tabell: hard feil → isolasjon/PE, ikke tang.

#### 4. Praktisk eksempel fra elektrikerfaget

Montøren bekrefter 230 V ved tavle og at kabel er OK. Ingen last på soveromskurs. Ved innkobling løser B16 umiddelbart. Han velger avspenning, megger L–PE og PE-kontinuitet — finner kanskje 0,2 MΩ L–PE eller brudd i PE. Strømtang ville vært feil første steg uten tilkoblet last som gir overlast.

#### 5. ⚠️ Typisk eksamensfelle

⚠️ **Typisk eksamensfelle:** «Strømtang på L — finn overlast» velges fordi tripping «føles» som overlast — men umiddelbar utløsning uten last peker mot kort/jordfeil, ikke termisk overlast.

#### 6. Hvorfor de andre svarene er feil

- **Strømtang på L — finn overlast (typisk ved tripping etter tid)** — Strømtang for overlast er feil når vern løser umiddelbart uten last — overlast gir typisk tripping etter tid med last på (jf. M31).
- **Bytt B16 — vernet er defekt** — Bytte B16 uten måling er symptombehandling — vernet reagerer sannsynligvis korrekt på underliggende kort/jordfeil.
- **Reset og «se om det holder» — symptom er «løst»** — Reset uten feilsøk behandler observasjon som løsning — vern vil sannsynligvis løse igjen umiddelbart.

#### 7. Huskeregel

Umiddelbar utløsning uten last → megger/PE — ikke overlast-tang. Symptom ≠ årsak.

#### 8. Hvordan tenke på teoriprøven

- **Hva kandidaten bør se etter:** B16 ut, ingen last, umiddelbar utløsning, 230 V ved tavle. Kandidaten skal velge megger/PE — ikke tang eller reset.
- **Ord som avslører riktig svar:** «umiddelbart uten last», «kort/jordfeil», «megger L–PE», «PE-kontinuitet», «ikke overlast» er fasitmarkører.
- **Distraktorer som ofte lurer:** Strømtang/overlast og «bytt vern» er klassiske feil. Reset uten feilsøk er symptombehandling.
- **Slik eliminerer du feil svar:** Steg 1: Umiddelbart + ingen last → hard feil. Steg 2: Strikk overlast-tang. Steg 3: Strikk vernbytte og reset. Steg 4: Velg megger/PE.

#### 9. Kobling til teori-leksjon

${lessonSection("maaling-feilsoking/systematisk-feilsoking", "L5")}

---
`,
};

function syncBlock(id, body, quiz) {
  if (REWRITTEN.has(id)) return NEW_BLOCKS[id];

  const q = quiz[id];
  if (!q) throw new Error(`Missing quiz ${id}`);

  if (!q.question) throw new Error(`${id}: empty quiz question`);

  const correctText = q.opts[q.correct].replace(/\*\*/g, (m) => m);
  const altLines = ["A", "B", "C", "D"].map((l) => `- ${q.opts[l]}`).join("\n");
  const wrongLetters = ["A", "B", "C", "D"].filter((l) => l !== q.correct);
  const wrongOpts = wrongLetters.map((l) => q.opts[l]);

  let out = body;

  out = out.replace(/\*\*Spørsmål:\*\* [\s\S]*?\n\n\*\*Alternativer:\*\*/, `**Spørsmål:** ${q.question}\n\n**Alternativer:**`);

  out = out.replace(/\*\*Alternativer:\*\*\n(?:- .+\n){4}/, `**Alternativer:**\n${altLines}\n`);

  const s1Match = out.match(/#### 1\. Riktig svar\n\n([\s\S]*?)\n\n#### 2\./);
  if (s1Match) {
    out = out.replace(
      /#### 1\. Riktig svar\n\n[\s\S]*?\n\n#### 2\./,
      `#### 1. Riktig svar\n\n${q.opts[q.correct]}\n\n#### 2.`
    );
  }

  const s6Match = out.match(/#### 6\. Hvorfor[\s\S]*?\n\n([\s\S]*?)\n\n#### 7\./);
  if (s6Match && (REWRITTEN.has(id) || PERMUTED.has(id) || true)) {
    const newS6 = rebuildSection6(wrongOpts, s6Match[1]);
    out = out.replace(/#### 6\. Hvorfor de andre svarene er feil\n\n[\s\S]*?\n\n#### 7\./, `#### 6. Hvorfor de andre svarene er feil\n\n${newS6}\n\n#### 7.`);
  }

  out = out.replace(
    /\*\*Quiz-kilde:\*\* \[QUIZ_DRAFT_MAALING\.md\]\(\.\/QUIZ_DRAFT_MAALING\.md\) v1\.0\.0/,
    "**Quiz-kilde:** [QUIZ_DRAFT_MAALING_v1.0.1.md](./QUIZ_DRAFT_MAALING_v1.0.1.md)"
  );
  out = out.replace(
    /\[THEORY_MAALING_PHASE2\.md\]\(\.\/THEORY_MAALING_PHASE2\.md\) v1\.0\.0/,
    "[THEORY_MAALING_PHASE2.md](./THEORY_MAALING_PHASE2.md) v1.0.1"
  );

  return `### Spørsmål ${id}${out}`;
}

function main() {
  const quiz = parseQuiz(fs.readFileSync(QUIZ_PATH, "utf8"));
  let v1 = fs.readFileSync(V1_PATH, "utf8");

  const header = `# El-Teori — Quiz-forklaringer Måling og feilsøking v2

**Versjon:** 2.0.0  
**Dato:** 2026-06-14  
**Sprint:** Phase 2 — Måling Micro Lessons  
**Kilde:** [QUIZ_DRAFT_MAALING_v1.0.1.md](./QUIZ_DRAFT_MAALING_v1.0.1.md) (40 spørsmål)  
**Teori:** [THEORY_MAALING_PHASE2.md](./THEORY_MAALING_PHASE2.md) v1.0.1  
**Review:** [QUIZ_REVIEW_MAALING_v2.md](./QUIZ_REVIEW_MAALING_v2.md)  

**Synk v1.0.1:** M05, M14, M23, M34 omskrevet · M02, M09, M11, M13, M18, M20, M35 permutert · fasitnøkkel 10/10/10/10

---

## Mikroleksjonsformat (9 seksjoner)

| # | Seksjon |
|---|---------|
| 1 | Riktig svar (alternativtekst) |
| 2 | Hvorfor riktig svar er riktig |
| 3 | Hva konseptet betyr |
| 4 | Praktisk eksempel fra elektrikerfaget |
| 5 | ⚠️ Typisk eksamensfelle |
| 6 | Hvorfor de andre svarene er feil |
| 7 | Huskeregel |
| 8 | Hvordan tenke på teoriprøven |
| 9 | Kobling til teori-leksjon |

---
`;

  const chunks = v1.replace(/\r\n/g, "\n").split(/^### Spørsmål (M\d+)/m).slice(1);
  const parts = [header];
  for (let i = 0; i < chunks.length; i += 2) {
    const id = chunks[i];
    const body = chunks[i + 1];
    parts.push(syncBlock(id, body, quiz));
  }

  fs.writeFileSync(OUT_PATH, parts.join(""), "utf8");
  console.log("Wrote", OUT_PATH);
  console.log("Synced:", [...REWRITTEN, ...PERMUTED].join(", "));
}

main();
