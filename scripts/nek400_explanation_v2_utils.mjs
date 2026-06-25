/**
 * V2 utilities — letter-free prose and REVIEW patches for NEK 400 explanations.
 */

/** NEK referansemetoder — not quiz answer letters */
const REF_METHOD_RE = /referansemetode|ref\.\s*[ABCD]|metode [ABCD]\b|metode [ABCD]\)|\(A\)|\(B\)|\(C\)|klamret\/fri luft\)|\(isolert\)|A\/B\/C|A, B og C|blant A, B og C|innebygd i isolasjon \(A\)|rør i vegg \(B\)|fri luft \(C\)|metode A gir|metode A vs|ref\. A|ref\. B|ref\. C|ref\. D|→ A,|A < B|A \(isolert\)|B \(rør\)|C \(klamret\)|Tillegg 52B\/52C/i;

export function denLetterize(text, q) {
  if (!text || typeof text !== "string") return text;
  const correct = q.opts[q.correct] ?? "";
  const shortCorrect = correct.length > 60 ? `${correct.slice(0, 57)}…` : correct;

  let t = text;

  t = t.replace(/\s*\([BCD]\)\s*/g, " ");
  t = t.replace(/\s*\(D\)\s*/g, " ");

  // Quiz-answer letter patterns (not NEK referansemetode A/B/C)
  t = t.replace(/\balternativ [ABCD]\b/gi, "riktig alternativ");
  t = t.replace(/\bi A er\b/gi, "i riktig alternativ er");
  t = t.replace(/\bi A\b/gi, "i riktig alternativ");
  t = t.replace(/\bmot A\b/gi, "mot riktig svar");
  t = t.replace(/\bpeker mot A\b/gi, "peker mot riktig svar");
  t = t.replace(/\bleder til A\b/gi, "leder til riktig svar");
  // Quiz-answer pointer after keywords (not NEK referansemetode A/B/C)
  t = t.replace(/» → A\.?/g, "».");
  t = t.replace(/→ A,/g, (match, offset, str) => {
    const before = str.slice(Math.max(0, offset - 45), offset);
    if (/metode|konstruksjon|ref\.|\(A\)|\(B\)|\(C\)|\(D\)|klamret|isolert|rør/i.test(before)) return match;
    return "— riktig alternativtekst,";
  });
  t = t.replace(/\b→ A\.?\b/g, "");
  t = t.replace(/\bVelg A\b/gi, `Velg alternativet «${shortCorrect}»`);
  t = t.replace(/\bVelg A —[^.]+\./gi, `Velg alternativet som matcher «${shortCorrect}».`);
  t = t.replace(/\(alternativ [ABCD]\)/gi, "");
  t = t.replace(/ Spørsmål om «feil påstand» → A\./g, " Ved «feil påstand»: velg påstanden om NEK som straffelov.");
  t = t.replace(/\bStrikk [ABCD]( og [ABCD])*\b/gi, "Strikk alternativer som strider mot regelverket");
  t = t.replace(/\bSteg \d+: Strikk [ABCD], [ABCD], [ABCD]\.?\s*/gi, "");
  t = t.replace(/\bSteg \d+: Strikk B, C, D\.?\s*/gi, "");
  t = t.replace(/\bSteg \d+: Strikk B og C\.?\s*/gi, "");
  t = t.replace(/\bSteg \d+: Strikk C og D\.?\s*/gi, "");
  t = t.replace(/\b(B, C, D|B og C|C og D) er korrekte NEK-beskrivelser\b/gi, "de andre alternativene beskriver NEK korrekt");
  t = t.replace(/\bA sier NEK = lov som straffeloven\b/gi, "alternativet om NEK som straffelov er feil");
  t = t.replace(/distraktor B\b/gi, "distraktoren om B20/2,5 mm²");
  t = t.replace(/distraktor B\)/gi, "feil distraktor");
  t = t.replace(/\(N21-type feil\) er alternativ B/gi, "(samme feil som større vern på tynn kabel)");
  t = t.replace(/«B20 OK når Iz 21» i B er/gi, "«B20 OK når Iz 21» er");
  t = t.replace(/alternativ D\)/gi, "feil alternativ om kortslutningsstrøm");
  t = t.replace(/alternativ C\)/gi, "feil alternativ om enheter");
  t = t.replace(/alternativ B\)/gi, "feil alternativ");

  return t.trim();
}

export function applyV2Patches(id, entry, q) {
  const e = structuredClone(entry);

  for (const key of ["whyCorrect", "concept", "practical", "examTrap", "rule"]) {
    if (e[key]) e[key] = denLetterize(e[key], q);
  }
  if (e.wrong) {
    for (const k of Object.keys(e.wrong)) {
      e.wrong[k] = denLetterize(e.wrong[k], q);
    }
  }
  if (e.examStrategy) {
    for (const k of Object.keys(e.examStrategy)) {
      e.examStrategy[k] = denLetterize(e.examStrategy[k], q);
    }
  }

  const patches = V2_CONTENT_PATCHES[id];
  if (patches) Object.assign(e, patches);

  return e;
}

/** Content fixes for REVIEW items + refined examStrategy samples */
const V2_CONTENT_PATCHES = {
  N05: {
    whyCorrect:
      "Byggherren ber om å «droppe NEK 400» til fordel for erfaring — det er et *forhandlingsscenario*, ikke et unntak i regelverket. Montøren må svare at NEK 400 er standard metode for FEL-oppfyllelse (§ 10), og at «slik vi gjør på andre jobber» ikke erstatter normen. Muntlig OK fra eier endrer ikke kravet om forsvarlig installasjon og dokumentasjon ved ferdigstillelse (§ 12).",
    concept:
      "Dette spørsmålet tester *kommunikasjon med eier*, ikke paragrafteksten i § 10 ord for ord (se N03). Kjernen: erfaring og vanlig praksis er nyttig, men har ingen juridisk status alene. NEK gjelder både prosjektering og utførelse. Avvik fra NEK krever dokumentert tilsvarende sikkerhet — ikke «vi har gjort det før».",
    practical:
      "Byggherre på enebolig vil spare tid: «Kan vi droppe papirer og gjøre som nabohuset?» Montøren svarer at dimensjonering følger NEK 400-tabell, verifikasjon følger § 12 og NEK 400-6, og at erfaring fra nabohuset kan *informere* valg — men ikke *erstatte* normen. Han tilbyr kursfortegnelse og samsvarserklæring, ikke bare muntlig «det er greit».",
    examTrap:
      "⚠️ **Typisk eksamensfelle:** «Vanlig praksis når eier godkjenner» høres realistisk ut i bransjen — men spørsmålet handler om hva montøren svarer *faglig*, ikke hva som forhandles på byggeplass.",
    rule: "Eier kan velge montør — ikke fritak fra NEK. «Slik vi alltid gjør» erstatter ikke normen.",
    examStrategy: {
      lookFor:
        "Dialog med byggherre/eier som vil droppe normen. Skill dette fra N03 (hva § 10 *sier*) og N06 (dokumentert avvik ved tabell).",
      keywords:
        "«droppe NEK 400», «slik vi alltid gjør», «standard metode», «dokumentert tilsvarende sikkerhet».",
      traps:
        "«Vanlig praksis erstatter normen», «bare prosjektering», «ser pent ut» — alle avviker fra FEL/NEK.",
      elimination:
        "Først: finnes «vanlig praksis» eller «muntlig godkjenning»? Da er svaret feil. Velg alternativet som holder NEK som metode og avviser erfaring alene.",
    },
  },

  N06: {
    whyCorrect:
      "Prosjekterende velger kabel utenfor NEK-tabell — da gjelder *avviksregelen* i FEL § 10: dokumentert tilsvarende sikkerhet. Dette er ikke det samme som N03 (generell § 10-tekst) eller N05 (eier vil droppe normen). Her må avviket bevises skriftlig med beregninger — ikke muntlig OK eller lavere pris.",
    concept:
      "§ 10-avvik dekker når tabell-løsning ikke passer (kort kurs, spesiell forlegning, industri). «Tilsvarende sikkerhet» = dokumentert at brann-, sjokk- og feilfunksjonsrisiko ikke er høyere enn ved NEK-metode. Dette er *prosjekteringsdokumentasjon* — skille fra § 12 *verifikasjon* ved ferdigstillelse (N16).",
    practical:
      "Prosjekterende velger 4 mm² der tabellen antyder 6 mm² fordi kursen er kort. Han arkiverer Iz-beregning, spenningfall og verntid i avviksnotat *før* montøren monterer. Montøren finner notatet i prosjektmappen — uten papirer stopper han jobben. Dette er ikke «billigere løsning», det er dokumentert avvik.",
    examTrap:
      "⚠️ **Typisk eksamensfelle:** Forveksle § 10 avvik (dokumentasjon ved prosjektering) med § 12 (måling ved overlevering) — eller tro muntlig godkjenning fra byggherre er nok.",
    rule: "Tabellavvik? § 10 krever skriftlig bevis — ikke muntlig OK, pris eller «fritt valg».",
    examStrategy: {
      lookFor:
        "Spørsmål om *hva som kreves* når tabell avvikes — ikke generell § 10 (N03) eller eier-dialog (N05).",
      keywords:
        "«avviker fra tabell», «dokumentasjon», «tilsvarende sikkerhet», «NEK-metoden».",
      traps:
        "Muntlig godkjenning, «fritt valg uten dokumentasjon», billigere løsning — ingen er § 10-avvik.",
      elimination:
        "Eliminer alt uten «dokumentert tilsvarende sikkerhet». Pris og muntlig avtale er distraktorer.",
    },
  },

  N23: {
    whyCorrect:
      "El-kjelen 4600 W gir Ib = 20 A — *eksakt* på grensen for B16 (In = 16 A). Her feiler **In ≥ Ib** (16 < 20), ikke Iz ≥ In (21 ≥ 16 er OK). Skill dette fra N20 (panelovn 21,7 A > 20 A) og N22 (montøren sjekker bare Iz ≥ In og glemmer Ib). N23 tester *presis watt-tall* som gir heltall 20 A.",
    concept:
      "4600 W / 230 V = 20,0 A — et typisk «kjele-tall» på eksamen. Kabel 2,5 mm² (Iz ≈ 21 A) kan tåle B20, men B16 er for lite. B-karakteristikk endrer ikke kravet Iz ≥ In ≥ Ib. «Det holder kortvarig» er ikke forsvarlig dimensjonering.",
    practical:
      "Montøren kobler el-kjele og regner 20 A. Eksisterende B16 løser ut ved full effekt. Han bytter til B20 (med Iz ≥ 20 bekreftet) eller legger dedikert kurs — og noterer i kursfortegnelsen. Han sier ikke «16 A går nesten».",
    examTrap:
      "⚠️ **Typisk eksamensfelle:** Tro «B16 dekker opptil 20 A» — In = 16 A nominelt. Forveksle med N22 der feilen er *glemt Ib* etter Iz-sjekk.",
    rule: "4600 W ≈ 20 A. B16 = 16 A — vern for lite. Oppgrader In og bekreft Iz ≥ In.",
    examStrategy: {
      lookFor:
        "Kjele med 4600 W — regn Ib = 20 A. Sammenlign med N20 (høyere watt, annen feil) og N22 (3800 W, glemt Ib).",
      keywords:
        "«4600 W», «20 A», «B16», «vern for lite», «høyere In med bekreftet Iz».",
      traps:
        "«B16 dekker 20 A», watt = ampere, «Iz irrelevant pga. B-karakteristikk».",
      elimination:
        "Regn Ib = 4600/230 = 20 A. In = 16 A < 20 A → vern for lite. Velg alternativet som krever høyere In og bekreftet Iz.",
    },
  },

  N28: {
    whyCorrect:
      "Effektiv Iz = tabell-Iz × alle relevante faktorer (gruppering, temperatur osv.). Eksempel: 21 A × 0,65 = 13,7 A — samme tall som i grupperingsscenarioet, men her spørsmålet tester *formelen*, ikke konsekvensen for B16 (se N29).",
    concept:
      "Dette er definisjonsoppgaven for derating. Fem steg: sted → referansemetode → tabell-Iz → multipliser faktorer → bruk i Iz ≥ In ≥ Ib. Addisjon er feil; In × Ib er meningsløs. Derating gjelder lavspenning i bolig og næring — ikke «bare høyspenning».",
    practical:
      "Montøren slår opp grunn-Iz 21 A for 2,5 mm². Gruppering 0,65 og temperatur 0,87 i teknisk rom: effektiv Iz = 21 × 0,65 × 0,87 ≈ 11,9 A. Han bruker *det* tallet i dimensjonering — ikke 21 A fra tabell alene.",
    examTrap:
      "⚠️ **Typisk eksamensfelle:** Addere faktorer i stedet for å multiplisere — eller tro effektiv Iz = In × Ib.",
    rule: "Effektiv Iz = tabell-Iz × gruppering × temperatur × … — multipliser, aldri adder.",
    examStrategy: {
      lookFor:
        "Ren formelspørsmål om effektiv Iz — ikke grupperingsscenario (N29) eller temperatur ute (N34).",
      keywords:
        "«effektiv Iz», «tabell-Iz ×», «gruppering, temperatur», «multipliser».",
      traps:
        "Addisjon, «kun høyspenning», In × Ib.",
      elimination:
        "Riktig svar inneholder multiplikasjon av tabellverdi med faktorer. Alt med addisjon eller In×Ib er feil.",
    },
  },

  N31: {
    whyCorrect:
      "To faktorer som typisk *reduserer* tabell-Iz: gruppering i samme føring og høy omgivelsestemperatur. Dette er *listeoppgave* — identifiser miljøfaktorer, ikke regn scenario (N29/N34). B-karakteristikk og jordet TN-system endrer ikke kabelens tabell-Iz.",
    concept:
      "Derating kommer fra *kabelens omgivelser*: flere kabler deler varme (gruppering), høy omgivelsestemperatur (loft, sol, lukket boks). Lav last og kurslengde påvirker spenningfall — ikke Iz direkte. PE-farge og 230 V nett er irrelevant for tabelloppslag.",
    practical:
      "I teknisk rom med 40 °C legger montøren fem kabler i ett rør. Han slår opp både grupperingsfaktor (52B/52C) og temperaturfaktor, multipliserer på grunn-Iz 21 A, og får kanskje ~11 A effektiv Iz — langt under «2,5 mm² = 16 A»-regelen uten derating.",
    examTrap:
      "⚠️ **Typisk eksamensfelle:** Velge «B-karakteristikk og jordet system» — høres faglig, men gjelder vern, ikke kabelens Iz.",
    rule: "Iz-reduserere: gruppering + høy omgivelsestemperatur. Vernstype og PE-farge er distraktorer.",
    examStrategy: {
      lookFor:
        "«Hvilke to faktorer reduserer Iz» — liste, ikke scenario. Skille fra N29 (gruppering i praksis) og N34 (sol/temp).",
      keywords:
        "«gruppering», «omgivelsestemperatur», «reduserer Iz».",
      traps:
        "B-karakteristikk, jordet system, PE-farge, kurslengde — ingen endrer tabell-Iz direkte.",
      elimination:
        "Velg alternativet med gruppering og temperatur. Alt om verntype eller nettform er feil.",
    },
  },

  N32: {
    whyCorrect:
      "Klamret på betong (referansemetode C) gir normalt *høyere* Iz enn kabel i plastrør i vegg (ref. B) — samme tverrsnitt. Dette er *C vs. B*, ikke «lavest Iz» (N27) eller feil tabellvalg (N30). Bedre varmeavledning → høyere tillatt strøm.",
    concept:
      "Referansemetode C utnytter god kontakt med omgivelsen (betong, fri luft). Ref. B i rør har begrenset sirkulasjon. Montøren i teknisk rom kan få høyere Iz ved C — men må fortsatt sjekke Iz ≥ In ≥ Ib. «Samme kabel overalt» finnes ikke.",
    practical:
      "Montøren klamrer 3G2,5 mm² på betong i kjeller (ref. C) og slår opp høyere Iz enn kollegaen med samme kabel i rør i stuevegg (ref. B). Han dokumenterer valgt referansemetode — ikke antar «2,5 mm² = 21 A» overalt.",
    examTrap:
      "⚠️ **Typisk eksamensfelle:** Tro ref. C gir *lavere* Iz «fordi veggen er tykk» — det er motsatt. Ikke forveksle med N27 (A er lavest blant A/B/C).",
    rule: "C (klamret) > B (rør) for Iz — samme tverrsnitt. N27 handler om lavest; N32 om C vs. B.",
    examStrategy: {
      lookFor:
        "Direkte sammenligning ref. C (klamret betong) vs. ref. B (rør i vegg) — samme tverrsnitt.",
      keywords:
        "«klamret betong», «referansemetode C», «høyere Iz enn ref. B».",
      traps:
        "Identisk Iz, «C lavere pga. vegg», «metode spiller ingen rolle».",
      elimination:
        "Klamret på betong = bedre kjøling enn rør → høyere Iz. Velg alternativet som sier C > B.",
    },
  },

  N33: {
    whyCorrect:
      "Fem kabler i samme rør (2 eksisterende + 3 nye) utløser grupperingsfaktor — *mer ekstremt* enn fire kabler i N29. Montøren må beregne effektiv Iz for *alle* kurser i gruppen og sjekke Iz ≥ In — ikke anta 2,5 mm² = 16 A. «Mater én rør til» uten derating er brannrisiko.",
    concept:
      "N33 vs. N29: flere kabler → lavere grupperingsfaktor → lavere effektiv Iz. Hovedsikring dimensjonerer ikke enkeltkurser. Spenningfall er separat sjekk. Dette er *næringsbygg*-scenario med eksisterende installasjon — ny vinkel: utvidelse, ikke grønt felt.",
    practical:
      "Montøren i næringsbygg mater tre nye 2,5 mm²-kurser i rør med to belastede kurser. Han teller fem kabler totalt, slår opp grupperingsfaktor i Tillegg 52B/52C, regner effektiv Iz per kurs, og vurderer om B16 fortsatt er forsvarlig — ofte må han legge ekstra rør eller øke tverrsnitt.",
    examTrap:
      "⚠️ **Typisk eksamensfelle:** «2,5 mm² tåler 16 A uansett» — ignorerer at fem kabler reduserer Iz kraftigere enn fire (N29).",
    rule: "Fem kabler i én føring → grupperingsfaktor → effektiv Iz → sjekk *hver* kurs, ikke bare hovedsikring.",
    examStrategy: {
      lookFor:
        "Næringsbygg: *fem* kabler totalt i eksisterende rør — mer ekstremt enn N29 (fire kabler).",
      keywords:
        "«fem kabler», «tre nye + to eksisterende», «grupperingsfaktor», «Tillegg 52B/52C», «effektiv Iz».",
      traps:
        "«2,5 mm² = 16 A alltid», kun spenningfall, bare hovedsikring.",
      elimination:
        "Tell kabler: fem → gruppering obligatorisk. Velg alternativet om grupperingsfaktor og per-kurs Iz ≥ In.",
    },
  },
};

/** Forbidden patterns in v2 output (quiz answer letters, not NEK ref. metode) */
export function findLetterViolations(text) {
  const violations = [];
  const lines = text.split("\n");
  for (let i = 0; i < lines.length; i++) {
    const line = lines[i];
    if (line.startsWith("**Alternativer:**") || line.match(/^- \*\*[ABCD]\)/)) continue;
    if (REF_METHOD_RE.test(line) && !/\b(Velg|Strikk|alternativ|→|mot A|peker mot)\b/i.test(line)) continue;

    const patterns = [
      /\bVelg [ABCD]\b/i,
      /\b→ [ABCD]\b/,
      /\balternativ [ABCD]\b/i,
      /\bi [ABCD] er\b/i,
      /\bmot [ABCD]\b/i,
      /\bpeker mot [ABCD]\b/i,
      /\bStrikk [ABCD]\b/i,
      /^\*\*[ABCD]\)/,
    ];
    for (const p of patterns) {
      if (p.test(line)) violations.push({ line: i + 1, text: line.trim(), pattern: p.source });
    }
  }
  return violations;
}
