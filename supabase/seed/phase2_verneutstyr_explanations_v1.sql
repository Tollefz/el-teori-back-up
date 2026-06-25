-- Phase 2 Verneutstyr og førstehjelp micro-lesson explanations v1 (source V2 · explanation_version 1.0.0)
-- Run AFTER phase2_verneutstyr_questions.sql
-- Source: docs/QUIZ_EXPLANATIONS_VERNEUTSTYR_FORSTEHJELP_V1.md (approved 40/40 PASS)
-- Regenerate: node scripts/generate_phase2_verneutstyr_seed.mjs

DO $$
DECLARE
  updated_count INTEGER := 0;
  total_updated INTEGER := 0;
BEGIN
  -- verneutstyr-forstehjelp/personlig-verneutstyr/VF01
  UPDATE public.questions q
  SET
    explanation = 'Riktig svar: Vanlige hansker beskytter ikke mot elektrisk sjokk — montøren skal stoppe og kreve ordentlig arbeidsplasssikring/avspenning

Hva spørsmålet egentlig tester
Scenarioet tester om kandidaten skiller vanlige arbeidshansker fra elektrisk sjokkvern og kjenner tiltakshierarkiet. Vanlige hansker beskytter mot mekanisk slitasje og kuttskader, ikke mot strømgjennomgang ved berøring av live deler. Når kurser ved siden av er spenningssatt, er riktig respons å stoppe arbeidet og kreve avspenning, fysisk avsperring og organisatorisk sikring — ikke «være forsiktig» med feil utstyr.

Faglig forklaring
Personlig verneutstyr for elektrisk arbeid har spesifikke klasser og bruksområder. Isolerte hansker etter EN 60903 er designet og testet for definerte spenninger og har periodisk kontroll. Vanlige arbeidshansker mangler elektrisk isolasjon og kan til og med holde fuktighet som forverrer kontakt. FSE og interne rutiner plasserer avspenning og arbeidsplasssikring før live-arbeid med unntak. PVU erstatter aldri eliminering av faren.

Praktisk montørscenario
Lærlingen står foran aktiv næringstavle med live kurser i nærheten. Formannen foreslår vanlige hansker. Montøren stopper, dokumenterer situasjonen og krever at relevante kurser spenningssettes av, låses og merkes før kabeltrekking fortsetter. Han tar ikke imot «forsiktig live»-rutine når arbeidet kan gjøres spenningsløst. Eventuelt isolert verneutstyr vurderes kun etter godkjent risikovurdering.

⚠️ Typisk eksamensfelle
Kandidater tror «hansker = beskyttelse mot strøm» eller at isolerte hansker gjør live arbeid til normal praksis. Formannens autoritet og nærhet til 230 V får mange til å akseptere farlig arbeidsmetode i stedet for å eskalere krav om avspenning.

Hvorfor de andre alternativene er feil
• Vanlige hansker gir tilstrekkelig sjokkvern på 230 V — Vanlige arbeidshansker har ingen dokumentert elektrisk isolasjonsevne. De gir falsk trygghet ved berøring av spenningsførende deler og beskytter ikke mot sjokk på 230 V.
• Isolerte hansker gjør live arbeid til standard rutine — Isolerte hansker er supplement ved godkjent unntaksarbeid, ikke grunnlag for å gjøre live kobling til standard rutine. Avspenning og arbeidsplasssikring kommer først i hierarkiet.
• PVU erstatter behov for avspenning når man er «forsiktig» — PVU kan aldri erstatte avspenning uansett hvor «forsiktig» montøren er. «Forsiktig» uten riktig tiltak fjerner ikke spenningen fra live kurser ved siden av.

Huskeregel
Vanlige hansker ≠ sjokkvern. Live nærhet → stopp og krev avspenning.

Hvordan tenke på eksamen
• Hva kandidaten bør se etter: Scenario der formann foreslår vanlige hansker ved arbeid nær live anlegg. Kandidaten skal avvise og kreve ordentlig arbeidsplasssikring.
• Ord som avslører riktig svar: «vanlige arbeidshansker», «live kurser ved siden av», «stoppe», «avspenning» og «arbeidsplasssikring» peker mot riktig respons.
• Distraktorer som ofte lurer: «Hansker = trygg mot strøm» og «isolerte hansker gjør live OK» er hovedfeller. «PVU erstatter avspenning» tester hierarkiforståelse.
• Slik eliminerer du feil svar: Steg 1: Vanlige hansker gir ikke sjokkvern. Steg 2: Strikk live som rutine og PVU som erstatning. Steg 3: Velg stopp og krav om avspenning.

Teorikobling
Personlig verneutstyr (PVU) (verneutstyr-forstehjelp/personlig-verneutstyr)
THEORY_VERNEUTSTYR_FORSTEHJELP_PHASE2.md § L1',
    metadata = '{"phase":2,"module_slug":"verneutstyr-forstehjelp","content_version":"1.0.1","explanation_version":"1.0.0","explanation_format":"micro_lesson","competence_ref":"K05","seed_key":"verneutstyr-forstehjelp/personlig-verneutstyr/VF01","sort_in_lesson":1,"question_id":"VF01","micro_lesson":{"correct_answer":"Vanlige hansker beskytter ikke mot elektrisk sjokk — montøren skal stoppe og kreve ordentlig arbeidsplasssikring/avspenning","why_correct":"Scenarioet tester om kandidaten skiller vanlige arbeidshansker fra elektrisk sjokkvern og kjenner tiltakshierarkiet. Vanlige hansker beskytter mot mekanisk slitasje og kuttskader, ikke mot strømgjennomgang ved berøring av live deler. Når kurser ved siden av er spenningssatt, er riktig respons å stoppe arbeidet og kreve avspenning, fysisk avsperring og organisatorisk sikring — ikke «være forsiktig» med feil utstyr.","concept":"Personlig verneutstyr for elektrisk arbeid har spesifikke klasser og bruksområder. Isolerte hansker etter EN 60903 er designet og testet for definerte spenninger og har periodisk kontroll. Vanlige arbeidshansker mangler elektrisk isolasjon og kan til og med holde fuktighet som forverrer kontakt. FSE og interne rutiner plasserer avspenning og arbeidsplasssikring før live-arbeid med unntak. PVU erstatter aldri eliminering av faren.","practical":"Lærlingen står foran aktiv næringstavle med live kurser i nærheten. Formannen foreslår vanlige hansker. Montøren stopper, dokumenterer situasjonen og krever at relevante kurser spenningssettes av, låses og merkes før kabeltrekking fortsetter. Han tar ikke imot «forsiktig live»-rutine når arbeidet kan gjøres spenningsløst. Eventuelt isolert verneutstyr vurderes kun etter godkjent risikovurdering.","exam_trap":"Kandidater tror «hansker = beskyttelse mot strøm» eller at isolerte hansker gjør live arbeid til normal praksis. Formannens autoritet og nærhet til 230 V får mange til å akseptere farlig arbeidsmetode i stedet for å eskalere krav om avspenning.","wrong_section_title":"Hvorfor de andre alternativene er feil","wrong_options":[{"option_text":"Vanlige hansker gir tilstrekkelig sjokkvern på 230 V","reason":"Vanlige arbeidshansker har ingen dokumentert elektrisk isolasjonsevne. De gir falsk trygghet ved berøring av spenningsførende deler og beskytter ikke mot sjokk på 230 V."},{"option_text":"Isolerte hansker gjør live arbeid til standard rutine","reason":"Isolerte hansker er supplement ved godkjent unntaksarbeid, ikke grunnlag for å gjøre live kobling til standard rutine. Avspenning og arbeidsplasssikring kommer først i hierarkiet."},{"option_text":"PVU erstatter behov for avspenning når man er «forsiktig»","reason":"PVU kan aldri erstatte avspenning uansett hvor «forsiktig» montøren er. «Forsiktig» uten riktig tiltak fjerner ikke spenningen fra live kurser ved siden av."}],"rule":"Vanlige hansker ≠ sjokkvern. Live nærhet → stopp og krev avspenning.","exam_strategy":{"look_for":"Scenario der formann foreslår vanlige hansker ved arbeid nær live anlegg. Kandidaten skal avvise og kreve ordentlig arbeidsplasssikring.","keywords":"«vanlige arbeidshansker», «live kurser ved siden av», «stoppe», «avspenning» og «arbeidsplasssikring» peker mot riktig respons.","traps":"«Hansker = trygg mot strøm» og «isolerte hansker gjør live OK» er hovedfeller. «PVU erstatter avspenning» tester hierarkiforståelse.","elimination":"Steg 1: Vanlige hansker gir ikke sjokkvern. Steg 2: Strikk live som rutine og PVU som erstatning. Steg 3: Velg stopp og krav om avspenning."},"theory":{"lesson_slug":"verneutstyr-forstehjelp/personlig-verneutstyr","lesson_title":"Personlig verneutstyr (PVU)","theory_ref":"THEORY_VERNEUTSTYR_FORSTEHJELP_PHASE2.md § L1","competence_ref":"K05"}}}'::jsonb,
    updated_at = NOW()
  WHERE q.metadata->>'seed_key' = 'verneutstyr-forstehjelp/personlig-verneutstyr/VF01';

  GET DIAGNOSTICS updated_count = ROW_COUNT;
  total_updated := total_updated + updated_count;
  IF updated_count = 0 THEN
    RAISE WARNING 'No row updated for seed_key verneutstyr-forstehjelp/personlig-verneutstyr/VF01 (VF01)';
  END IF;

  -- verneutstyr-forstehjelp/personlig-verneutstyr/VF02
  UPDATE public.questions q
  SET
    explanation = 'Riktig svar: Avspenning og sikring av anlegget** — PVU er supplement, ikke førstevalg

Hva spørsmålet egentlig tester
Spørsmålet tester rekkefølgen i tiltakshierarkiet ved reduksjon av sjokkfare. Første riktige tiltak er avspenning og sikring av anlegget — spenningssetting av, verifisering og LOTO der rutinen krever det. Isolerte hansker og isolert verktøy er personlig verneutstyr som kun supplerer når eliminering av faren ikke er mulig. Eiers forslag om «hansker og koble raskt» hopper over det viktigste steget.

Faglig forklaring
Tiltakshierarkiet rangerer tiltak etter effektivitet: eliminering, substitusjon, teknisk vern, organisatorisk tiltak, og til slutt personlig verneutstyr. Ved arbeid i boligtavle skal normal prosedyre være spenningsløst arbeid. PVU som isolerte hansker beskytter individet, men fjerner ikke faren ved feil eller skadet utstyr. Vernebriller og vernesko adresserer andre risikoer enn hovedfaren — spenning på anlegget.

Praktisk montørscenario
Montøren skal koble i boligtavle. Eier vil spare tid med live kobling. Montøren forklarer at han først slår av relevant hovedbryter eller kursvern, verifiserer spenningsfrihet, låser og merker, og først da utfører arbeidet. Isolerte hansker tas kun i bruk hvis godkjent unntak og risikovurdering krever det — ikke som standard snarvei.

⚠️ Typisk eksamensfelle
Kandidater velger isolert utstyr fordi det «høres riktig ut elektrisk», men glemmer at avspenning alltid kommer først. «To personer i rommet» og «vernesko først» er distraktorer som flytter fokus fra hovedtiltaket.

Hvorfor de andre alternativene er feil
• Isolerte hansker og isolert verktøy — deretter kobling — Isolerte hansker og verktøy er PVU — supplement, ikke første tiltak. De erstatter ikke avspenning når arbeidet kan gjøres spenningsløst, som er normalt i boligtavle.
• Vernebriller og vernesko — deretter live kobling — Vernebriller og vernesko beskytter mot mekanisk skade og synlighet, ikke mot hovedsjokkfaren. Live kobling uten avspenning er feil uansett fot- og øyevern.
• To personer i rommet — da er live arbeid OK — To personer i rommet gir ikke sikkerhet mot elektrisk sjokk. Det er organisatorisk tiltak som ikke fjerner spenningen og erstatter ikke avspenning og arbeidsplasssikring.

Huskeregel
Sjokkfare → avspenning først. PVU er siste supplement, ikke snarvei.

Hvordan tenke på eksamen
• Hva kandidaten bør se etter: Scenario der noen foreslår hansker og rask live kobling. Kandidaten skal identifisere avspenning som første tiltak i hierarkiet.
• Ord som avslører riktig svar: «første tiltak», «tiltakshierarkiet», «avspenning», «PVU supplement» og «ikke førstevalg» er fasitmarkører.
• Distraktorer som ofte lurer: Isolert utstyr frister fordi det er elektrisk relevant — men rekkefølgen avgjør. To personer og vernesko er klassiske feilprioriteringer.
• Slik eliminerer du feil svar: Steg 1: Spør om «første» tiltak → hierarkiet. Steg 2: Strikk PVU og live som start. Steg 3: Velg avspenning og sikring av anlegg.

Teorikobling
Personlig verneutstyr (PVU) (verneutstyr-forstehjelp/personlig-verneutstyr)
THEORY_VERNEUTSTYR_FORSTEHJELP_PHASE2.md § L1',
    metadata = '{"phase":2,"module_slug":"verneutstyr-forstehjelp","content_version":"1.0.1","explanation_version":"1.0.0","explanation_format":"micro_lesson","competence_ref":"K05","seed_key":"verneutstyr-forstehjelp/personlig-verneutstyr/VF02","sort_in_lesson":2,"question_id":"VF02","micro_lesson":{"correct_answer":"Avspenning og sikring av anlegget** — PVU er supplement, ikke førstevalg","why_correct":"Spørsmålet tester rekkefølgen i tiltakshierarkiet ved reduksjon av sjokkfare. Første riktige tiltak er avspenning og sikring av anlegget — spenningssetting av, verifisering og LOTO der rutinen krever det. Isolerte hansker og isolert verktøy er personlig verneutstyr som kun supplerer når eliminering av faren ikke er mulig. Eiers forslag om «hansker og koble raskt» hopper over det viktigste steget.","concept":"Tiltakshierarkiet rangerer tiltak etter effektivitet: eliminering, substitusjon, teknisk vern, organisatorisk tiltak, og til slutt personlig verneutstyr. Ved arbeid i boligtavle skal normal prosedyre være spenningsløst arbeid. PVU som isolerte hansker beskytter individet, men fjerner ikke faren ved feil eller skadet utstyr. Vernebriller og vernesko adresserer andre risikoer enn hovedfaren — spenning på anlegget.","practical":"Montøren skal koble i boligtavle. Eier vil spare tid med live kobling. Montøren forklarer at han først slår av relevant hovedbryter eller kursvern, verifiserer spenningsfrihet, låser og merker, og først da utfører arbeidet. Isolerte hansker tas kun i bruk hvis godkjent unntak og risikovurdering krever det — ikke som standard snarvei.","exam_trap":"Kandidater velger isolert utstyr fordi det «høres riktig ut elektrisk», men glemmer at avspenning alltid kommer først. «To personer i rommet» og «vernesko først» er distraktorer som flytter fokus fra hovedtiltaket.","wrong_section_title":"Hvorfor de andre alternativene er feil","wrong_options":[{"option_text":"Isolerte hansker og isolert verktøy — deretter kobling","reason":"Isolerte hansker og verktøy er PVU — supplement, ikke første tiltak. De erstatter ikke avspenning når arbeidet kan gjøres spenningsløst, som er normalt i boligtavle."},{"option_text":"Vernebriller og vernesko — deretter live kobling","reason":"Vernebriller og vernesko beskytter mot mekanisk skade og synlighet, ikke mot hovedsjokkfaren. Live kobling uten avspenning er feil uansett fot- og øyevern."},{"option_text":"To personer i rommet — da er live arbeid OK","reason":"To personer i rommet gir ikke sikkerhet mot elektrisk sjokk. Det er organisatorisk tiltak som ikke fjerner spenningen og erstatter ikke avspenning og arbeidsplasssikring."}],"rule":"Sjokkfare → avspenning først. PVU er siste supplement, ikke snarvei.","exam_strategy":{"look_for":"Scenario der noen foreslår hansker og rask live kobling. Kandidaten skal identifisere avspenning som første tiltak i hierarkiet.","keywords":"«første tiltak», «tiltakshierarkiet», «avspenning», «PVU supplement» og «ikke førstevalg» er fasitmarkører.","traps":"Isolert utstyr frister fordi det er elektrisk relevant — men rekkefølgen avgjør. To personer og vernesko er klassiske feilprioriteringer.","elimination":"Steg 1: Spør om «første» tiltak → hierarkiet. Steg 2: Strikk PVU og live som start. Steg 3: Velg avspenning og sikring av anlegg."},"theory":{"lesson_slug":"verneutstyr-forstehjelp/personlig-verneutstyr","lesson_title":"Personlig verneutstyr (PVU)","theory_ref":"THEORY_VERNEUTSTYR_FORSTEHJELP_PHASE2.md § L1","competence_ref":"K05"}}}'::jsonb,
    updated_at = NOW()
  WHERE q.metadata->>'seed_key' = 'verneutstyr-forstehjelp/personlig-verneutstyr/VF02';

  GET DIAGNOSTICS updated_count = ROW_COUNT;
  total_updated := total_updated + updated_count;
  IF updated_count = 0 THEN
    RAISE WARNING 'No row updated for seed_key verneutstyr-forstehjelp/personlig-verneutstyr/VF02 (VF02)';
  END IF;

  -- verneutstyr-forstehjelp/personlig-verneutstyr/VF03
  UPDATE public.questions q
  SET
    explanation = 'Riktig svar: Ikke bruk** — skadet isolasjon gir falsk trygghet

Hva spørsmålet egentlig tester
Spørsmålet tester inspeksjon og bruk av isolerte hansker før arbeid ved spenning. Et lite hull i håndflaten bryter isolasjonen fullstendig — strøm finner vei gjennom fuktig hud og defekt materiale. Skadet hanske gir falsk trygghet fordi resten ser fin ut, men elektrisk vern er alt-eller-ingenting. Riktig handling er å ikke bruke hansken og skaffe godkjent erstatning.

Faglig forklaring
Isolerte hansker er personlig verneutstyr med definert spenningssone og visuell inspeksjon før hver bruk. Hull, rifter, oljeflekker eller herdet materiale kompromitterer isolasjonen. EN 60903 krever periodisk testing og merking. Tape over hull, doble vanlige hansker eller bruk på «den andre hånden» er uakseptable improvisasjoner som ikke gir dokumentert beskyttelse. Falsk trygghet er ofte farligere enn bevisst avspenning.

Praktisk montørscenario
Montøren skal jobbe ved spenning etter godkjent unntak. Ved inspeksjon finner han hull i høyre håndflate. Han legger hansken til side, henter reserve fra lager eller avbestiller live-arbeid til erstatning er klar. Han taper ikke over hullet og bruker ikke vanlige hansker utenpå — det gir ingen elektrisk isolasjon.

⚠️ Typisk eksamensfelle
«Resten ser fin ut» og «bare én liten klemme» får kandidater til å akseptere skadet utstyr. Tape og doble vanlige hansker høres praktiske ut, men gir ingen godkjent isolasjon.

Hvorfor de andre alternativene er feil
• Bruk på venstre hånd bare — Hull i høyre håndflate gjør hele hansken ubrukelig for elektrisk vern. Å bruke den på venstre hånd løser ikke isolasjonsbruddet — strømvei og kontakt avgjøres av arbeidssituasjonen, ikke hvilken hånd som bærer skaden.
• Tett med tape og fortsett — Tape over hull gir ikke godkjent isolasjon og kan løsne under arbeid. Det er improvisasjon uten test og merking — ikke erstatning for skadet verneutstyr.
• Bruk doble vanlige hansker utenpå — Doble vanlige arbeidshansker har ingen dokumentert elektrisk isolasjonsevne. De gir falsk trygghet og kan holde fukt som forverrer kontakt mot live deler.

Huskeregel
Hull i isolert hanske = kassér. Ingen tape, ingen doble vanlige hansker.

Hvordan tenke på eksamen
• Hva kandidaten bør se etter: Scenario med skadet isolert hanske og press for å fortsette. Kandidaten skal velge å ikke bruke og erstatte.
• Ord som avslører riktig svar: «lite hull», «resten ser fin ut», «falsk trygghet», «ikke bruk» og «skadet isolasjon» peker mot riktig svar.
• Distraktorer som ofte lurer: «Bare venstre hånd» og «tape over» er praktiske distraktorer. «Doble vanlige hansker» tester om kandidaten kjenner krav til isolasjon.
• Slik eliminerer du feil svar: Steg 1: Hull = brudd i isolasjon. Steg 2: Strikk tape, doble hansker og «annen hånd». Steg 3: Velg ikke bruk og erstatning.

Teorikobling
Personlig verneutstyr (PVU) (verneutstyr-forstehjelp/personlig-verneutstyr)
THEORY_VERNEUTSTYR_FORSTEHJELP_PHASE2.md § L1',
    metadata = '{"phase":2,"module_slug":"verneutstyr-forstehjelp","content_version":"1.0.1","explanation_version":"1.0.0","explanation_format":"micro_lesson","competence_ref":"K05","seed_key":"verneutstyr-forstehjelp/personlig-verneutstyr/VF03","sort_in_lesson":3,"question_id":"VF03","micro_lesson":{"correct_answer":"Ikke bruk** — skadet isolasjon gir falsk trygghet","why_correct":"Spørsmålet tester inspeksjon og bruk av isolerte hansker før arbeid ved spenning. Et lite hull i håndflaten bryter isolasjonen fullstendig — strøm finner vei gjennom fuktig hud og defekt materiale. Skadet hanske gir falsk trygghet fordi resten ser fin ut, men elektrisk vern er alt-eller-ingenting. Riktig handling er å ikke bruke hansken og skaffe godkjent erstatning.","concept":"Isolerte hansker er personlig verneutstyr med definert spenningssone og visuell inspeksjon før hver bruk. Hull, rifter, oljeflekker eller herdet materiale kompromitterer isolasjonen. EN 60903 krever periodisk testing og merking. Tape over hull, doble vanlige hansker eller bruk på «den andre hånden» er uakseptable improvisasjoner som ikke gir dokumentert beskyttelse. Falsk trygghet er ofte farligere enn bevisst avspenning.","practical":"Montøren skal jobbe ved spenning etter godkjent unntak. Ved inspeksjon finner han hull i høyre håndflate. Han legger hansken til side, henter reserve fra lager eller avbestiller live-arbeid til erstatning er klar. Han taper ikke over hullet og bruker ikke vanlige hansker utenpå — det gir ingen elektrisk isolasjon.","exam_trap":"«Resten ser fin ut» og «bare én liten klemme» får kandidater til å akseptere skadet utstyr. Tape og doble vanlige hansker høres praktiske ut, men gir ingen godkjent isolasjon.","wrong_section_title":"Hvorfor de andre alternativene er feil","wrong_options":[{"option_text":"Bruk på venstre hånd bare","reason":"Hull i høyre håndflate gjør hele hansken ubrukelig for elektrisk vern. Å bruke den på venstre hånd løser ikke isolasjonsbruddet — strømvei og kontakt avgjøres av arbeidssituasjonen, ikke hvilken hånd som bærer skaden."},{"option_text":"Tett med tape og fortsett","reason":"Tape over hull gir ikke godkjent isolasjon og kan løsne under arbeid. Det er improvisasjon uten test og merking — ikke erstatning for skadet verneutstyr."},{"option_text":"Bruk doble vanlige hansker utenpå","reason":"Doble vanlige arbeidshansker har ingen dokumentert elektrisk isolasjonsevne. De gir falsk trygghet og kan holde fukt som forverrer kontakt mot live deler."}],"rule":"Hull i isolert hanske = kassér. Ingen tape, ingen doble vanlige hansker.","exam_strategy":{"look_for":"Scenario med skadet isolert hanske og press for å fortsette. Kandidaten skal velge å ikke bruke og erstatte.","keywords":"«lite hull», «resten ser fin ut», «falsk trygghet», «ikke bruk» og «skadet isolasjon» peker mot riktig svar.","traps":"«Bare venstre hånd» og «tape over» er praktiske distraktorer. «Doble vanlige hansker» tester om kandidaten kjenner krav til isolasjon.","elimination":"Steg 1: Hull = brudd i isolasjon. Steg 2: Strikk tape, doble hansker og «annen hånd». Steg 3: Velg ikke bruk og erstatning."},"theory":{"lesson_slug":"verneutstyr-forstehjelp/personlig-verneutstyr","lesson_title":"Personlig verneutstyr (PVU)","theory_ref":"THEORY_VERNEUTSTYR_FORSTEHJELP_PHASE2.md § L1","competence_ref":"K05"}}}'::jsonb,
    updated_at = NOW()
  WHERE q.metadata->>'seed_key' = 'verneutstyr-forstehjelp/personlig-verneutstyr/VF03';

  GET DIAGNOSTICS updated_count = ROW_COUNT;
  total_updated := total_updated + updated_count;
  IF updated_count = 0 THEN
    RAISE WARNING 'No row updated for seed_key verneutstyr-forstehjelp/personlig-verneutstyr/VF03 (VF03)';
  END IF;

  -- verneutstyr-forstehjelp/personlig-verneutstyr/VF04
  UPDATE public.questions q
  SET
    explanation = 'Riktig svar: Feil — isolert verktøy er unntak etter FSE/rutine, ikke lisens til standard live arbeid

Hva spørsmålet egentlig tester
Spørsmålet skiller isolert verktøy fra lisens til live arbeid. 1000 V-merket skrujern betyr at verktøyet er designet og testet for isolasjon opp til den klassen — det gjør ikke live jobb på 230 V til standard praksis. FSE og firmas rutiner krever spenningsløst arbeid som hovedregel. Isolert verktøy er supplement ved godkjent unntak, sammen med avspenning der mulig, risikovurdering og riktig PVU.

Faglig forklaring
Isolert håndverktøy etter IEC 60900 har merking for maksimal spenning og kategori. Verktøyet reduserer risiko ved utilsiktet berøring, men eliminerer ikke faren ved arbeid på spenningsførende deler. Vernesko beskytter mot mekanisk skade, ikke strømgjennomgang. RCD reduserer konsekvens ved jordfeil, men erstatter ikke krav om avspenning. Live arbeid krever særskilt kompetanse, godkjenning og ofte to personer — ikke bare riktig skrujern.

Praktisk montørscenario
Lærlingen vil klemme live stikk med 1000 V-skrujern. Den erfarne montøren stopper ham: verktøyet er til unntaksarbeid etter risikovurdering, ikke til rutinekobling i stikk. Jobben gjøres spenningsløst med avsperring. Isolert verktøy ligger i bilen som reserve for situasjoner der avspenning er umulig — ikke som standardutstyr for hver klemme.

⚠️ Typisk eksamensfelle
«1000 V-verktøy = trygg live jobb» er den vanligste feilen. Kandidater legger sammen riktig verktøy med feil arbeidsmetode. Vernesko og RCD som «full sikring» forsterker misforståelsen.

Hvorfor de andre alternativene er feil
• Riktig — 1000 V-verktøy gjør all live jobb trygg — 1000 V-merking beskriver verktøyets isolasjonsevne, ikke tillatelse til live arbeid som standard. Live kobling krever godkjent unntak, risikovurdering og ofte flere tiltak — ikke bare riktig skrujern.
• Riktig hvis han også har vernesko — Vernesko beskytter mot støt, penetrering og fall — ikke mot strøm gjennom kroppen ved berøring av live deler. Sko + isolert verktøy erstatter ikke avspenning som hovedregel.
• Riktig hvis RCD er montert — RCD reduserer utløsningstid ved jordfeil, men gjør ikke live arbeid trygt eller tillatt som rutine. Den erstatter ikke spenningsløst arbeid og arbeidsplasssikring.

Huskeregel
Isolert verktøy = unntak, ikke lisens til live rutine.

Hvordan tenke på eksamen
• Hva kandidaten bør se etter: Scenario der lærling tror 1000 V-verktøy gjør live stikk trygt. Kandidaten skal avvise live som standard praksis.
• Ord som avslører riktig svar: «1000 V-merket», «live på 230 V», «unntak», «ikke lisens» og «FSE/rutine» er fasitmarkører.
• Distraktorer som ofte lurer: Verktøymerking forveksles med arbeidstillatelse. Vernesko og RCD som «full pakke» er klassiske distraktorer.
• Slik eliminerer du feil svar: Steg 1: Merking ≠ live-lisens. Steg 2: Strikk «all live trygg» og sko/RCD som erstatning. Steg 3: Velg unntak, ikke standard.

Teorikobling
Personlig verneutstyr (PVU) (verneutstyr-forstehjelp/personlig-verneutstyr)
THEORY_VERNEUTSTYR_FORSTEHJELP_PHASE2.md § L1',
    metadata = '{"phase":2,"module_slug":"verneutstyr-forstehjelp","content_version":"1.0.1","explanation_version":"1.0.0","explanation_format":"micro_lesson","competence_ref":"K05","seed_key":"verneutstyr-forstehjelp/personlig-verneutstyr/VF04","sort_in_lesson":4,"question_id":"VF04","micro_lesson":{"correct_answer":"Feil — isolert verktøy er unntak etter FSE/rutine, ikke lisens til standard live arbeid","why_correct":"Spørsmålet skiller isolert verktøy fra lisens til live arbeid. 1000 V-merket skrujern betyr at verktøyet er designet og testet for isolasjon opp til den klassen — det gjør ikke live jobb på 230 V til standard praksis. FSE og firmas rutiner krever spenningsløst arbeid som hovedregel. Isolert verktøy er supplement ved godkjent unntak, sammen med avspenning der mulig, risikovurdering og riktig PVU.","concept":"Isolert håndverktøy etter IEC 60900 har merking for maksimal spenning og kategori. Verktøyet reduserer risiko ved utilsiktet berøring, men eliminerer ikke faren ved arbeid på spenningsførende deler. Vernesko beskytter mot mekanisk skade, ikke strømgjennomgang. RCD reduserer konsekvens ved jordfeil, men erstatter ikke krav om avspenning. Live arbeid krever særskilt kompetanse, godkjenning og ofte to personer — ikke bare riktig skrujern.","practical":"Lærlingen vil klemme live stikk med 1000 V-skrujern. Den erfarne montøren stopper ham: verktøyet er til unntaksarbeid etter risikovurdering, ikke til rutinekobling i stikk. Jobben gjøres spenningsløst med avsperring. Isolert verktøy ligger i bilen som reserve for situasjoner der avspenning er umulig — ikke som standardutstyr for hver klemme.","exam_trap":"«1000 V-verktøy = trygg live jobb» er den vanligste feilen. Kandidater legger sammen riktig verktøy med feil arbeidsmetode. Vernesko og RCD som «full sikring» forsterker misforståelsen.","wrong_section_title":"Hvorfor de andre alternativene er feil","wrong_options":[{"option_text":"Riktig — 1000 V-verktøy gjør all live jobb trygg","reason":"1000 V-merking beskriver verktøyets isolasjonsevne, ikke tillatelse til live arbeid som standard. Live kobling krever godkjent unntak, risikovurdering og ofte flere tiltak — ikke bare riktig skrujern."},{"option_text":"Riktig hvis han også har vernesko","reason":"Vernesko beskytter mot støt, penetrering og fall — ikke mot strøm gjennom kroppen ved berøring av live deler. Sko + isolert verktøy erstatter ikke avspenning som hovedregel."},{"option_text":"Riktig hvis RCD er montert","reason":"RCD reduserer utløsningstid ved jordfeil, men gjør ikke live arbeid trygt eller tillatt som rutine. Den erstatter ikke spenningsløst arbeid og arbeidsplasssikring."}],"rule":"Isolert verktøy = unntak, ikke lisens til live rutine.","exam_strategy":{"look_for":"Scenario der lærling tror 1000 V-verktøy gjør live stikk trygt. Kandidaten skal avvise live som standard praksis.","keywords":"«1000 V-merket», «live på 230 V», «unntak», «ikke lisens» og «FSE/rutine» er fasitmarkører.","traps":"Verktøymerking forveksles med arbeidstillatelse. Vernesko og RCD som «full pakke» er klassiske distraktorer.","elimination":"Steg 1: Merking ≠ live-lisens. Steg 2: Strikk «all live trygg» og sko/RCD som erstatning. Steg 3: Velg unntak, ikke standard."},"theory":{"lesson_slug":"verneutstyr-forstehjelp/personlig-verneutstyr","lesson_title":"Personlig verneutstyr (PVU)","theory_ref":"THEORY_VERNEUTSTYR_FORSTEHJELP_PHASE2.md § L1","competence_ref":"K05"}}}'::jsonb,
    updated_at = NOW()
  WHERE q.metadata->>'seed_key' = 'verneutstyr-forstehjelp/personlig-verneutstyr/VF04';

  GET DIAGNOSTICS updated_count = ROW_COUNT;
  total_updated := total_updated + updated_count;
  IF updated_count = 0 THEN
    RAISE WARNING 'No row updated for seed_key verneutstyr-forstehjelp/personlig-verneutstyr/VF04 (VF04)';
  END IF;

  -- verneutstyr-forstehjelp/personlig-verneutstyr/VF05
  UPDATE public.questions q
  SET
    explanation = 'Riktig svar: Siste forsvar** — når eliminering, substitusjon, teknisk og organisatorisk tiltak ikke er nok alene

Hva spørsmålet egentlig tester
Spørsmålet plasserer personlig verneutstyr i det femte og siste leddet av tiltakshierarkiet. PVU aktiveres når eliminering av faren, substitusjon, teknisk vern og organisatoriske tiltak ikke alene er tilstrekkelige. Det er aldri førstevalg før avspenning, erstatter ikke teknisk vern som RCD og kapsling, og gjelder ikke bare høyspenning — men for alle nivåer der residual risiko krever personlig beskyttelse.

Faglig forklaring
Tiltakshierarkiet er grunnlaget for arbeidsmiljøloven og FSE-praksis. Eliminering betyr å fjerne spenningen. Substitusjon kan være lavspenningsutstyr eller fjernbetjening. Teknisk vern inkluderer dobbelisolasjon, kapsling og jordfeilvern. Organisatorisk tiltak er opplæring, adgangskontroll og arbeidstillatelser. PVU — isolerte hansker, vernebriller, vernesko — beskytter den enkelte når resterende risiko ikke kan fjernes. Feil plassering av PVU gir systematisk undervurdering av faren.

Praktisk montørscenario
I risikovurdering for tavlearbeid lister montøren først avspenning og LOTO, deretter kapsling og skilting, deretter adgangskontroll — og noterer isolerte hansker kun hvis spenning ikke kan fjernes. Han argumenterer ikke for «hansker først» i møte med formann. PVU sjekkes, merkes og inspiseres, men planlegging starter alltid høyere i hierarkiet.

⚠️ Typisk eksamensfelle
Kandidater plasserer PVU først fordi det er «det montøren tar på seg», eller tror PVU erstatter teknisk vern. «Kun høyspenning» snevrer inn et prinsipp som gjelder generelt.

Hvorfor de andre alternativene er feil
• Første tiltak — alltid før avspenning — PVU er aldri første tiltak før avspenning. Å starte med hansker uten å eliminere faren er motsatt av hierarkiet og gir falsk trygghet ved live arbeid.
• Erstatning for teknisk vern — PVU erstatter ikke teknisk vern som kapsling, isolasjon og RCD. Begge har roller, men teknisk vern kommer før organisatorisk og personlig vern i hierarkiet.
• Kun ved høyspenning — PVU gjelder ikke bare høyspenning. Lavspenningsarbeid kan også kreve verneutstyr når residual risiko finnes — men det er fortsatt siste forsvar, ikke førstevalg.

Huskeregel
PVU = siste forsvar. Eliminer og teknisk vern først.

Hvordan tenke på eksamen
• Hva kandidaten bør se etter: Rent plasserings-spørsmål om PVU i tiltakshierarkiet. Kandidaten skal velge siste forsvar.
• Ord som avslører riktig svar: «siste forsvar», «eliminerings-hierarkiet», «supplement» og «ikke alene nok» peker mot riktig plassering.
• Distraktorer som ofte lurer: «Første tiltak» og «erstatning for teknisk vern» er speilbilder av riktig svar. «Kun høyspenning» snevrer feilaktig.
• Slik eliminerer du feil svar: Steg 1: Hierarki har fem nivåer. Steg 2: Strikk første, erstatning og kun HS. Steg 3: Velg siste forsvar.

Teorikobling
Personlig verneutstyr (PVU) (verneutstyr-forstehjelp/personlig-verneutstyr)
THEORY_VERNEUTSTYR_FORSTEHJELP_PHASE2.md § L1',
    metadata = '{"phase":2,"module_slug":"verneutstyr-forstehjelp","content_version":"1.0.1","explanation_version":"1.0.0","explanation_format":"micro_lesson","competence_ref":"K05","seed_key":"verneutstyr-forstehjelp/personlig-verneutstyr/VF05","sort_in_lesson":5,"question_id":"VF05","micro_lesson":{"correct_answer":"Siste forsvar** — når eliminering, substitusjon, teknisk og organisatorisk tiltak ikke er nok alene","why_correct":"Spørsmålet plasserer personlig verneutstyr i det femte og siste leddet av tiltakshierarkiet. PVU aktiveres når eliminering av faren, substitusjon, teknisk vern og organisatoriske tiltak ikke alene er tilstrekkelige. Det er aldri førstevalg før avspenning, erstatter ikke teknisk vern som RCD og kapsling, og gjelder ikke bare høyspenning — men for alle nivåer der residual risiko krever personlig beskyttelse.","concept":"Tiltakshierarkiet er grunnlaget for arbeidsmiljøloven og FSE-praksis. Eliminering betyr å fjerne spenningen. Substitusjon kan være lavspenningsutstyr eller fjernbetjening. Teknisk vern inkluderer dobbelisolasjon, kapsling og jordfeilvern. Organisatorisk tiltak er opplæring, adgangskontroll og arbeidstillatelser. PVU — isolerte hansker, vernebriller, vernesko — beskytter den enkelte når resterende risiko ikke kan fjernes. Feil plassering av PVU gir systematisk undervurdering av faren.","practical":"I risikovurdering for tavlearbeid lister montøren først avspenning og LOTO, deretter kapsling og skilting, deretter adgangskontroll — og noterer isolerte hansker kun hvis spenning ikke kan fjernes. Han argumenterer ikke for «hansker først» i møte med formann. PVU sjekkes, merkes og inspiseres, men planlegging starter alltid høyere i hierarkiet.","exam_trap":"Kandidater plasserer PVU først fordi det er «det montøren tar på seg», eller tror PVU erstatter teknisk vern. «Kun høyspenning» snevrer inn et prinsipp som gjelder generelt.","wrong_section_title":"Hvorfor de andre alternativene er feil","wrong_options":[{"option_text":"Første tiltak — alltid før avspenning","reason":"PVU er aldri første tiltak før avspenning. Å starte med hansker uten å eliminere faren er motsatt av hierarkiet og gir falsk trygghet ved live arbeid."},{"option_text":"Erstatning for teknisk vern","reason":"PVU erstatter ikke teknisk vern som kapsling, isolasjon og RCD. Begge har roller, men teknisk vern kommer før organisatorisk og personlig vern i hierarkiet."},{"option_text":"Kun ved høyspenning","reason":"PVU gjelder ikke bare høyspenning. Lavspenningsarbeid kan også kreve verneutstyr når residual risiko finnes — men det er fortsatt siste forsvar, ikke førstevalg."}],"rule":"PVU = siste forsvar. Eliminer og teknisk vern først.","exam_strategy":{"look_for":"Rent plasserings-spørsmål om PVU i tiltakshierarkiet. Kandidaten skal velge siste forsvar.","keywords":"«siste forsvar», «eliminerings-hierarkiet», «supplement» og «ikke alene nok» peker mot riktig plassering.","traps":"«Første tiltak» og «erstatning for teknisk vern» er speilbilder av riktig svar. «Kun høyspenning» snevrer feilaktig.","elimination":"Steg 1: Hierarki har fem nivåer. Steg 2: Strikk første, erstatning og kun HS. Steg 3: Velg siste forsvar."},"theory":{"lesson_slug":"verneutstyr-forstehjelp/personlig-verneutstyr","lesson_title":"Personlig verneutstyr (PVU)","theory_ref":"THEORY_VERNEUTSTYR_FORSTEHJELP_PHASE2.md § L1","competence_ref":"K05"}}}'::jsonb,
    updated_at = NOW()
  WHERE q.metadata->>'seed_key' = 'verneutstyr-forstehjelp/personlig-verneutstyr/VF05';

  GET DIAGNOSTICS updated_count = ROW_COUNT;
  total_updated := total_updated + updated_count;
  IF updated_count = 0 THEN
    RAISE WARNING 'No row updated for seed_key verneutstyr-forstehjelp/personlig-verneutstyr/VF05 (VF05)';
  END IF;

  -- verneutstyr-forstehjelp/personlig-verneutstyr/VF06
  UPDATE public.questions q
  SET
    explanation = 'Riktig svar: Vernesko beskytter mot støt/fall/penetrering — ikke mot strømgjennomgang via kroppen

Hva spørsmålet egentlig tester
Spørsmålet tester hva vernesko faktisk beskytter mot. S3-vernesko gir beskyttelse mot støt, fall, penetrering og olje — mekaniske og ergonomiske risikoer ved kabeltrekking. De leder ikke strøm bort som jordingsleder og gir ingen isolasjon mot strømgjennomgang via kroppen ved berøring av live deler. Kollegas påstand om «trygg mot strøm gjennom kroppen» er farlig misforståelse.

Faglig forklaring
Vernesko klassifiseres etter EN ISO 20345 med sikkerhetsskoletter som S1, S3 og tillegg som penetrasjonsbestandig såle. Elektrisk isolasjon finnes i spesialsko (ESD/ isolerende fotvern) — ikke standard S3. Strømgjennomgang avhenger av spenning, fukt, kontakt og kroppens strømvei — vernesko endrer ikke dette ved berøringsskade. Vernesko erstatter ikke isolerte hansker. Synlighet (reflex) er ett av flere krav, ikke hovedformålet med S3.

Praktisk montørscenario
Montøren trekker kabel i næring med S3-vernesko og isolerte hansker der rutinen krever. Kollega sier skoene gjør ham «trygg mot strøm». Montøren korrigerer: skoene beskytter mot knust glass og tungt fall, men ved berøring av live klemme går strømmen gjennom kroppen uavhengig av fotbeskyttelse. Avspenning og riktig PVU er fortsatt avgjørende.

⚠️ Typisk eksamensfelle
«Vernesko = elektrisk sikkerhet» er vanlig blant lærlinger. Kandidater forveksler mekanisk fotvern med sjokkvern eller tror sko leder strøm til jord som installasjonens PE-leder.

Hvorfor de andre alternativene er feil
• Vernesko leder strøm bort like godt som jord — Vernesko leder ikke strøm bort som jordingsleder. PE-leder i anlegget har helt annen funksjon. Sko gir ikke elektrisk beskyttelse mot strømgjennomgang ved berøring.
• S3 erstatter isolerte hansker — S3-vernesko erstatter ikke isolerte hansker. Fot og hånd har ulike vernekrav — elektrisk arbeid ved spenning krever isolert håndvern, ikke bare vernesko.
• Vernesko er kun for synlighet — Synlighet kan være et tilleggskrav, men S3 omfatter støtbeskyttelse, penetrasjon og oljeresistens. Å redusere vernesko til «kun synlighet» misser hovedfunksjonen.

Huskeregel
Vernesko = mekanisk fotvern. Ikke sjokkvern ved berøring.

Hvordan tenke på eksamen
• Hva kandidaten bør se etter: Scenario der kollega overvurderer vernesko mot strømgjennomgang. Kandidaten skal skille mekanisk og elektrisk vern.
• Ord som avslører riktig svar: «vernesko S3», «støt/fall/penetrering», «ikke strømgjennomgang» og «kroppen» er fasitmarkører.
• Distraktorer som ofte lurer: «Leder strøm bort som jord» og «erstatter hansker» tester elektrisk misforståelse. «Kun synlighet» er for snever.
• Slik eliminerer du feil svar: Steg 1: Vernesko = fot, mekanisk. Steg 2: Strikk jordleder og hanske-erstatning. Steg 3: Velg støt/fall, ikke strøm gjennom kropp.

Teorikobling
Personlig verneutstyr (PVU) (verneutstyr-forstehjelp/personlig-verneutstyr)
THEORY_VERNEUTSTYR_FORSTEHJELP_PHASE2.md § L1',
    metadata = '{"phase":2,"module_slug":"verneutstyr-forstehjelp","content_version":"1.0.1","explanation_version":"1.0.0","explanation_format":"micro_lesson","competence_ref":"K05","seed_key":"verneutstyr-forstehjelp/personlig-verneutstyr/VF06","sort_in_lesson":6,"question_id":"VF06","micro_lesson":{"correct_answer":"Vernesko beskytter mot støt/fall/penetrering — ikke mot strømgjennomgang via kroppen","why_correct":"Spørsmålet tester hva vernesko faktisk beskytter mot. S3-vernesko gir beskyttelse mot støt, fall, penetrering og olje — mekaniske og ergonomiske risikoer ved kabeltrekking. De leder ikke strøm bort som jordingsleder og gir ingen isolasjon mot strømgjennomgang via kroppen ved berøring av live deler. Kollegas påstand om «trygg mot strøm gjennom kroppen» er farlig misforståelse.","concept":"Vernesko klassifiseres etter EN ISO 20345 med sikkerhetsskoletter som S1, S3 og tillegg som penetrasjonsbestandig såle. Elektrisk isolasjon finnes i spesialsko (ESD/ isolerende fotvern) — ikke standard S3. Strømgjennomgang avhenger av spenning, fukt, kontakt og kroppens strømvei — vernesko endrer ikke dette ved berøringsskade. Vernesko erstatter ikke isolerte hansker. Synlighet (reflex) er ett av flere krav, ikke hovedformålet med S3.","practical":"Montøren trekker kabel i næring med S3-vernesko og isolerte hansker der rutinen krever. Kollega sier skoene gjør ham «trygg mot strøm». Montøren korrigerer: skoene beskytter mot knust glass og tungt fall, men ved berøring av live klemme går strømmen gjennom kroppen uavhengig av fotbeskyttelse. Avspenning og riktig PVU er fortsatt avgjørende.","exam_trap":"«Vernesko = elektrisk sikkerhet» er vanlig blant lærlinger. Kandidater forveksler mekanisk fotvern med sjokkvern eller tror sko leder strøm til jord som installasjonens PE-leder.","wrong_section_title":"Hvorfor de andre alternativene er feil","wrong_options":[{"option_text":"Vernesko leder strøm bort like godt som jord","reason":"Vernesko leder ikke strøm bort som jordingsleder. PE-leder i anlegget har helt annen funksjon. Sko gir ikke elektrisk beskyttelse mot strømgjennomgang ved berøring."},{"option_text":"S3 erstatter isolerte hansker","reason":"S3-vernesko erstatter ikke isolerte hansker. Fot og hånd har ulike vernekrav — elektrisk arbeid ved spenning krever isolert håndvern, ikke bare vernesko."},{"option_text":"Vernesko er kun for synlighet","reason":"Synlighet kan være et tilleggskrav, men S3 omfatter støtbeskyttelse, penetrasjon og oljeresistens. Å redusere vernesko til «kun synlighet» misser hovedfunksjonen."}],"rule":"Vernesko = mekanisk fotvern. Ikke sjokkvern ved berøring.","exam_strategy":{"look_for":"Scenario der kollega overvurderer vernesko mot strømgjennomgang. Kandidaten skal skille mekanisk og elektrisk vern.","keywords":"«vernesko S3», «støt/fall/penetrering», «ikke strømgjennomgang» og «kroppen» er fasitmarkører.","traps":"«Leder strøm bort som jord» og «erstatter hansker» tester elektrisk misforståelse. «Kun synlighet» er for snever.","elimination":"Steg 1: Vernesko = fot, mekanisk. Steg 2: Strikk jordleder og hanske-erstatning. Steg 3: Velg støt/fall, ikke strøm gjennom kropp."},"theory":{"lesson_slug":"verneutstyr-forstehjelp/personlig-verneutstyr","lesson_title":"Personlig verneutstyr (PVU)","theory_ref":"THEORY_VERNEUTSTYR_FORSTEHJELP_PHASE2.md § L1","competence_ref":"K05"}}}'::jsonb,
    updated_at = NOW()
  WHERE q.metadata->>'seed_key' = 'verneutstyr-forstehjelp/personlig-verneutstyr/VF06';

  GET DIAGNOSTICS updated_count = ROW_COUNT;
  total_updated := total_updated + updated_count;
  IF updated_count = 0 THEN
    RAISE WARNING 'No row updated for seed_key verneutstyr-forstehjelp/personlig-verneutstyr/VF06 (VF06)';
  END IF;

  -- verneutstyr-forstehjelp/personlig-verneutstyr/VF07
  UPDATE public.questions q
  SET
    explanation = 'Riktig svar: Ikke bruke hanskene — erstatte/ettersende og melde avvik i henhold til rutine

Hva spørsmålet egentlig tester
Spørsmålet tester håndtering av utløpt testdato på isolerte hansker. Periodisk testing og merking er lovpålagt kontroll — utløpt dato betyr at hansken ikke er godkjent for bruk. Formanns «bare én klemme» er press som ikke endrer kravet. Riktig handling er å ikke bruke hansken, skaffe erstatning eller ettersende til test, og melde avvik etter firmas rutine.

Faglig forklaring
Isolerte hansker skal visuelt inspiseres før hver bruk og periodisk testes etter EN 60903 med merking av testdato og maks spenning. Utløpt test betyr at isolasjonsevnen ikke er verifisert innen gyldig intervall. Engangsbruk «én gang» uten gyldig test er like feil. Vasking fornyer ikke testdato — det er visuell rens, ikke elektrisk godkjenning. Å bytte til vanlige hansker uten å si fra skjuler avvik og øker risiko.

Praktisk montørscenario
Montøren finner utløpt testdato i firmabilen før klemme ved spenning. Formann presser på. Montøren bruker ikke hansken, henter reserve fra lager eller utsetter jobben, og logger avvik i HMS-system. Han bytter ikke til vanlige hansker i smug — det bryter både vernekrav og meldeplikt.

⚠️ Typisk eksamensfelle
«Bare én gang» og «vaske = fornyet» frister under tidspress. Kandidater undervurderer at testdato er juridisk og faglig grense, ikke «papir tull».

Hvorfor de andre alternativene er feil
• Bruke dem én gang — Én gangs bruk uten gyldig test er uakseptabelt. Isolasjon kan være degradert usynlig — testdatoen er nettopp kontrollen som verifiserer at hansken fortsatt holder.
• Vaske dem — da fornyes testdato — Vasking fjerner smuss, ikke utløpt test. Elektrisk isolasjonsevne verifiseres kun ved godkjent test — vasking fornyer ikke merking eller godkjenning.
• Bruke vanlige hansker i stedet uten å si fra — Vanlige hansker uten merking gir ingen sjokkvern og er feil erstatning. Å bytte i smug uten avviksmelding bryter rutine og skjuler systemfeil i utstyrskontroll.

Huskeregel
Utløpt testdato = ikke bruk. Erstatte, ettersende, meld avvik.

Hvordan tenke på eksamen
• Hva kandidaten bør se etter: Scenario med utløpt test og formanns press. Kandidaten skal velge å ikke bruke og følge avviksrutine.
• Ord som avslører riktig svar: «utløpt testdato», «erstatte/ettersende», «melde avvik», «ikke bruke» peker mot riktig handling.
• Distraktorer som ofte lurer: «Én klemme» og «vaske = OK» er tidspress-feller. «Vanlige hansker i stedet» dobler feilen.
• Slik eliminerer du feil svar: Steg 1: Utløpt test = ugyldig. Steg 2: Strikk engangsbruk og vask. Steg 3: Velg erstatning og avviksmelding.

Teorikobling
Personlig verneutstyr (PVU) (verneutstyr-forstehjelp/personlig-verneutstyr)
THEORY_VERNEUTSTYR_FORSTEHJELP_PHASE2.md § L1',
    metadata = '{"phase":2,"module_slug":"verneutstyr-forstehjelp","content_version":"1.0.1","explanation_version":"1.0.0","explanation_format":"micro_lesson","competence_ref":"K08","seed_key":"verneutstyr-forstehjelp/personlig-verneutstyr/VF07","sort_in_lesson":7,"question_id":"VF07","micro_lesson":{"correct_answer":"Ikke bruke hanskene — erstatte/ettersende og melde avvik i henhold til rutine","why_correct":"Spørsmålet tester håndtering av utløpt testdato på isolerte hansker. Periodisk testing og merking er lovpålagt kontroll — utløpt dato betyr at hansken ikke er godkjent for bruk. Formanns «bare én klemme» er press som ikke endrer kravet. Riktig handling er å ikke bruke hansken, skaffe erstatning eller ettersende til test, og melde avvik etter firmas rutine.","concept":"Isolerte hansker skal visuelt inspiseres før hver bruk og periodisk testes etter EN 60903 med merking av testdato og maks spenning. Utløpt test betyr at isolasjonsevnen ikke er verifisert innen gyldig intervall. Engangsbruk «én gang» uten gyldig test er like feil. Vasking fornyer ikke testdato — det er visuell rens, ikke elektrisk godkjenning. Å bytte til vanlige hansker uten å si fra skjuler avvik og øker risiko.","practical":"Montøren finner utløpt testdato i firmabilen før klemme ved spenning. Formann presser på. Montøren bruker ikke hansken, henter reserve fra lager eller utsetter jobben, og logger avvik i HMS-system. Han bytter ikke til vanlige hansker i smug — det bryter både vernekrav og meldeplikt.","exam_trap":"«Bare én gang» og «vaske = fornyet» frister under tidspress. Kandidater undervurderer at testdato er juridisk og faglig grense, ikke «papir tull».","wrong_section_title":"Hvorfor de andre alternativene er feil","wrong_options":[{"option_text":"Bruke dem én gang","reason":"Én gangs bruk uten gyldig test er uakseptabelt. Isolasjon kan være degradert usynlig — testdatoen er nettopp kontrollen som verifiserer at hansken fortsatt holder."},{"option_text":"Vaske dem — da fornyes testdato","reason":"Vasking fjerner smuss, ikke utløpt test. Elektrisk isolasjonsevne verifiseres kun ved godkjent test — vasking fornyer ikke merking eller godkjenning."},{"option_text":"Bruke vanlige hansker i stedet uten å si fra","reason":"Vanlige hansker uten merking gir ingen sjokkvern og er feil erstatning. Å bytte i smug uten avviksmelding bryter rutine og skjuler systemfeil i utstyrskontroll."}],"rule":"Utløpt testdato = ikke bruk. Erstatte, ettersende, meld avvik.","exam_strategy":{"look_for":"Scenario med utløpt test og formanns press. Kandidaten skal velge å ikke bruke og følge avviksrutine.","keywords":"«utløpt testdato», «erstatte/ettersende», «melde avvik», «ikke bruke» peker mot riktig handling.","traps":"«Én klemme» og «vaske = OK» er tidspress-feller. «Vanlige hansker i stedet» dobler feilen.","elimination":"Steg 1: Utløpt test = ugyldig. Steg 2: Strikk engangsbruk og vask. Steg 3: Velg erstatning og avviksmelding."},"theory":{"lesson_slug":"verneutstyr-forstehjelp/personlig-verneutstyr","lesson_title":"Personlig verneutstyr (PVU)","theory_ref":"THEORY_VERNEUTSTYR_FORSTEHJELP_PHASE2.md § L1","competence_ref":"K08"}}}'::jsonb,
    updated_at = NOW()
  WHERE q.metadata->>'seed_key' = 'verneutstyr-forstehjelp/personlig-verneutstyr/VF07';

  GET DIAGNOSTICS updated_count = ROW_COUNT;
  total_updated := total_updated + updated_count;
  IF updated_count = 0 THEN
    RAISE WARNING 'No row updated for seed_key verneutstyr-forstehjelp/personlig-verneutstyr/VF07 (VF07)';
  END IF;

  -- verneutstyr-forstehjelp/arbeidsplass-sikring/VF08
  UPDATE public.questions q
  SET
    explanation = 'Riktig svar: LOTO/skilt og adgangskontroll** — av bryter alene sikrer ikke området

Hva spørsmålet egentlig tester
Scenarioet i butikk etter stengetid tester arbeidsplasssikring utover av bryter. Hovedbryter av fjerner spenning, men uten hengelås, skilt og adgangskontroll kan andre — som rengjøringspersonale med nøkkel — slå på igjen uten å vite at montør arbeider i tavle. Mest kritisk mangel er LOTO og skilting som fysisk og organisatorisk sperrer området.

Faglig forklaring
Arbeidsplasssikring etter FSE omfatter avspenning, verifisering av spenningsfrihet, låsing og merking (LOTO), og kontroll av hvem som har adgang. Av bryter alene er reversibelt — hve som helst med nøkkel kan energisere anlegget igjen. Multimeter bekrefter spenning, men erstatter ikke lås. Isolerte hansker er PVU for montøren, ikke sikring av arbeidsområdet. § 12 samsvarserklæring gjelder dokumentasjon av ferdig anlegg, ikke aktiv arbeidsplasssikring.

Praktisk montørscenario
Montøren bytter kurser i butikk. Han slår av hovedbryter, men glemmer hengelås og skilt. Rengjøringspersonale kommer. Montøren stopper jobben, installerer LOTO på bryter, henger «Elektro arbeider — ikke slå på», og sikrer at nøkkel ikke er tilgjengelig for uvedkommende. Først da fortsetter han med verifisert spenningsfrihet.

⚠️ Typisk eksamensfelle
«Av = sikret» er den vanligste feilen. Kandidater velger multimeter eller hansker fordi det «høres elektrisk riktig ut», men misser at andre mennesker kan reenergisere anlegget.

Hvorfor de andre alternativene er feil
• Multimeter for å bekrefte 0 V — Multimeter bekrefter spenning i øyeblikket, men hindrer ikke at andre slår på bryteren senere. Måling er verifisering, ikke adgangskontroll og fysisk sperring.
• Isolerte hansker til montør — Isolerte hansker beskytter montøren ved unntaksarbeid — de sikrer ikke arbeidsplassen mot at uvedkommende reenergiserer anlegget. Det er arbeidsplasssikring, ikke PVU.
• § 12 samsvarserklæring — § 12 samsvarserklæring dokumenterer at ferdig installasjon er forskriftsmessig — den har ingen rolle i aktiv LOTO og adgangskontroll under vedlikehold.

Huskeregel
Av bryter ≠ sikret. LOTO + skilt + adgangskontroll.

Hvordan tenke på eksamen
• Hva kandidaten bør se etter: Scenario med av bryter men ingen lås, og uvedkommende med nøkkel. Kandidaten skal identifisere LOTO/adgangskontroll som kritisk mangel.
• Ord som avslører riktig svar: «ingen hengelås», «rengjøringspersonale med nøkkel», «LOTO/skilt», «adgangskontroll» er fasitmarkører.
• Distraktorer som ofte lurer: Multimeter og hansker frister som «elektriske» svar. § 12 er irrelevant distraktor for aktiv jobb.
• Slik eliminerer du feil svar: Steg 1: Av ≠ låst. Steg 2: Strikk måling og PVU som områdesikring. Steg 3: Velg LOTO og adgangskontroll.

Teorikobling
Sikring av arbeidsplass (verneutstyr-forstehjelp/arbeidsplass-sikring)
THEORY_VERNEUTSTYR_FORSTEHJELP_PHASE2.md § L2',
    metadata = '{"phase":2,"module_slug":"verneutstyr-forstehjelp","content_version":"1.0.1","explanation_version":"1.0.0","explanation_format":"micro_lesson","competence_ref":"K05","seed_key":"verneutstyr-forstehjelp/arbeidsplass-sikring/VF08","sort_in_lesson":1,"question_id":"VF08","micro_lesson":{"correct_answer":"LOTO/skilt og adgangskontroll** — av bryter alene sikrer ikke området","why_correct":"Scenarioet i butikk etter stengetid tester arbeidsplasssikring utover av bryter. Hovedbryter av fjerner spenning, men uten hengelås, skilt og adgangskontroll kan andre — som rengjøringspersonale med nøkkel — slå på igjen uten å vite at montør arbeider i tavle. Mest kritisk mangel er LOTO og skilting som fysisk og organisatorisk sperrer området.","concept":"Arbeidsplasssikring etter FSE omfatter avspenning, verifisering av spenningsfrihet, låsing og merking (LOTO), og kontroll av hvem som har adgang. Av bryter alene er reversibelt — hve som helst med nøkkel kan energisere anlegget igjen. Multimeter bekrefter spenning, men erstatter ikke lås. Isolerte hansker er PVU for montøren, ikke sikring av arbeidsområdet. § 12 samsvarserklæring gjelder dokumentasjon av ferdig anlegg, ikke aktiv arbeidsplasssikring.","practical":"Montøren bytter kurser i butikk. Han slår av hovedbryter, men glemmer hengelås og skilt. Rengjøringspersonale kommer. Montøren stopper jobben, installerer LOTO på bryter, henger «Elektro arbeider — ikke slå på», og sikrer at nøkkel ikke er tilgjengelig for uvedkommende. Først da fortsetter han med verifisert spenningsfrihet.","exam_trap":"«Av = sikret» er den vanligste feilen. Kandidater velger multimeter eller hansker fordi det «høres elektrisk riktig ut», men misser at andre mennesker kan reenergisere anlegget.","wrong_section_title":"Hvorfor de andre alternativene er feil","wrong_options":[{"option_text":"Multimeter for å bekrefte 0 V","reason":"Multimeter bekrefter spenning i øyeblikket, men hindrer ikke at andre slår på bryteren senere. Måling er verifisering, ikke adgangskontroll og fysisk sperring."},{"option_text":"Isolerte hansker til montør","reason":"Isolerte hansker beskytter montøren ved unntaksarbeid — de sikrer ikke arbeidsplassen mot at uvedkommende reenergiserer anlegget. Det er arbeidsplasssikring, ikke PVU."},{"option_text":"§ 12 samsvarserklæring","reason":"§ 12 samsvarserklæring dokumenterer at ferdig installasjon er forskriftsmessig — den har ingen rolle i aktiv LOTO og adgangskontroll under vedlikehold."}],"rule":"Av bryter ≠ sikret. LOTO + skilt + adgangskontroll.","exam_strategy":{"look_for":"Scenario med av bryter men ingen lås, og uvedkommende med nøkkel. Kandidaten skal identifisere LOTO/adgangskontroll som kritisk mangel.","keywords":"«ingen hengelås», «rengjøringspersonale med nøkkel», «LOTO/skilt», «adgangskontroll» er fasitmarkører.","traps":"Multimeter og hansker frister som «elektriske» svar. § 12 er irrelevant distraktor for aktiv jobb.","elimination":"Steg 1: Av ≠ låst. Steg 2: Strikk måling og PVU som områdesikring. Steg 3: Velg LOTO og adgangskontroll."},"theory":{"lesson_slug":"verneutstyr-forstehjelp/arbeidsplass-sikring","lesson_title":"Sikring av arbeidsplass","theory_ref":"THEORY_VERNEUTSTYR_FORSTEHJELP_PHASE2.md § L2","competence_ref":"K05"}}}'::jsonb,
    updated_at = NOW()
  WHERE q.metadata->>'seed_key' = 'verneutstyr-forstehjelp/arbeidsplass-sikring/VF08';

  GET DIAGNOSTICS updated_count = ROW_COUNT;
  total_updated := total_updated + updated_count;
  IF updated_count = 0 THEN
    RAISE WARNING 'No row updated for seed_key verneutstyr-forstehjelp/arbeidsplass-sikring/VF08 (VF08)';
  END IF;

  -- verneutstyr-forstehjelp/arbeidsplass-sikring/VF09
  UPDATE public.questions q
  SET
    explanation = 'Riktig svar: Informere, fysisk sperre/adgangskontroll og sikre at uvedkommende ikke er i faresonen

Hva spørsmålet egentlig tester
Scenarioet i bolig rehab tester beskyttelse av uvedkommende ved åpen tavle med live kurser. Eier og barn i rommet utsettes for berøringsfare og bueglød. Riktig respons er informere, etablere fysisk sperring eller adgangskontroll, og sikre at uvedkommende ikke er i faresonen — ikke akseptere «eiers hus» som unnskyldning.

Faglig forklaring
Arbeidsplasssikring omfatter organisatoriske og fysiske tiltak for å hindre at andre utsettes for fare. Åpen tavle med spenningsførende deler krever avsperring med tape, gjerde eller lukket dør, og tydelig kommunikasjon. Vernebriller til barn beskytter ikke mot elektrisk berøring. «Hold avstand» uten skilt og fysisk barriere er utilstrekkelig når barn kan bevege seg uforutsigbart. Montøren har ansvar for sikker arbeidsplass uavhengig av eiers eiendomsrett.

Praktisk montørscenario
Montøren jobber med åpen tavle — live kurser ved siden av. Eier og barn kommer inn. Montøren stopper arbeidet, forklarer faren rolig, setter opp fysisk sperre ved dørkarm, henger advarselsskilt, og ber om at rommet holdes stengt til jobben er ferdig og tavle er lukket. Han fortsetter ikke «fordi det er deres hus».

⚠️ Typisk eksamensfelle
«Eiers hus = OK adgang» får kandidater til å akseptere farlig situasjon. «Vernebriller til barn» og «hold avstand uten skilt» høres hjelpsomme ut, men adresserer ikke berøringsfaren.

Hvorfor de andre alternativene er feil
• OK — det er eiers hus — At det er eiers bolig endrer ikke montørens ansvar for arbeidsplasssikring. Uvedkommende, inkludert barn, skal ikke ha adgang til faresonen ved live deler.
• Gi barn vernebriller — Vernebriller beskytter øyet mot partikler — ikke mot elektrisk berøring av spenningsførende deler. Barn i tavlerom krever adgangskontroll, ikke briller.
• Be dem holde avstand uten skilt — Muntlig «hold avstand» uten fysisk sperring og skilt er utilstrekkelig — spesielt med barn som ikke forstår konsekvensen av berøring av live klemmer.

Huskeregel
Uvedkommende ut av faresonen. Fysisk sperre + informasjon.

Hvordan tenke på eksamen
• Hva kandidaten bør se etter: Scenario med åpen tavle og eier/barn som går inn. Kandidaten skal velge adgangskontroll og fysisk sperring.
• Ord som avslører riktig svar: «åpen tavle», «live kurser», «barn», «fysisk sperre», «adgangskontroll» peker mot riktig svar.
• Distraktorer som ofte lurer: «Eiers hus» og «vernebriller» er empatiske distraktorer som ignorerer elektrisk fare. «Avstand uten skilt» er for svakt.
• Slik eliminerer du feil svar: Steg 1: Live tavle + uvedkommende = stopp. Steg 2: Strikk eiendomsrett og briller. Steg 3: Velg sperring og adgangskontroll.

Teorikobling
Sikring av arbeidsplass (verneutstyr-forstehjelp/arbeidsplass-sikring)
THEORY_VERNEUTSTYR_FORSTEHJELP_PHASE2.md § L2',
    metadata = '{"phase":2,"module_slug":"verneutstyr-forstehjelp","content_version":"1.0.1","explanation_version":"1.0.0","explanation_format":"micro_lesson","competence_ref":"K05","seed_key":"verneutstyr-forstehjelp/arbeidsplass-sikring/VF09","sort_in_lesson":2,"question_id":"VF09","micro_lesson":{"correct_answer":"Informere, fysisk sperre/adgangskontroll og sikre at uvedkommende ikke er i faresonen","why_correct":"Scenarioet i bolig rehab tester beskyttelse av uvedkommende ved åpen tavle med live kurser. Eier og barn i rommet utsettes for berøringsfare og bueglød. Riktig respons er informere, etablere fysisk sperring eller adgangskontroll, og sikre at uvedkommende ikke er i faresonen — ikke akseptere «eiers hus» som unnskyldning.","concept":"Arbeidsplasssikring omfatter organisatoriske og fysiske tiltak for å hindre at andre utsettes for fare. Åpen tavle med spenningsførende deler krever avsperring med tape, gjerde eller lukket dør, og tydelig kommunikasjon. Vernebriller til barn beskytter ikke mot elektrisk berøring. «Hold avstand» uten skilt og fysisk barriere er utilstrekkelig når barn kan bevege seg uforutsigbart. Montøren har ansvar for sikker arbeidsplass uavhengig av eiers eiendomsrett.","practical":"Montøren jobber med åpen tavle — live kurser ved siden av. Eier og barn kommer inn. Montøren stopper arbeidet, forklarer faren rolig, setter opp fysisk sperre ved dørkarm, henger advarselsskilt, og ber om at rommet holdes stengt til jobben er ferdig og tavle er lukket. Han fortsetter ikke «fordi det er deres hus».","exam_trap":"«Eiers hus = OK adgang» får kandidater til å akseptere farlig situasjon. «Vernebriller til barn» og «hold avstand uten skilt» høres hjelpsomme ut, men adresserer ikke berøringsfaren.","wrong_section_title":"Hvorfor de andre alternativene er feil","wrong_options":[{"option_text":"OK — det er eiers hus","reason":"At det er eiers bolig endrer ikke montørens ansvar for arbeidsplasssikring. Uvedkommende, inkludert barn, skal ikke ha adgang til faresonen ved live deler."},{"option_text":"Gi barn vernebriller","reason":"Vernebriller beskytter øyet mot partikler — ikke mot elektrisk berøring av spenningsførende deler. Barn i tavlerom krever adgangskontroll, ikke briller."},{"option_text":"Be dem holde avstand uten skilt","reason":"Muntlig «hold avstand» uten fysisk sperring og skilt er utilstrekkelig — spesielt med barn som ikke forstår konsekvensen av berøring av live klemmer."}],"rule":"Uvedkommende ut av faresonen. Fysisk sperre + informasjon.","exam_strategy":{"look_for":"Scenario med åpen tavle og eier/barn som går inn. Kandidaten skal velge adgangskontroll og fysisk sperring.","keywords":"«åpen tavle», «live kurser», «barn», «fysisk sperre», «adgangskontroll» peker mot riktig svar.","traps":"«Eiers hus» og «vernebriller» er empatiske distraktorer som ignorerer elektrisk fare. «Avstand uten skilt» er for svakt.","elimination":"Steg 1: Live tavle + uvedkommende = stopp. Steg 2: Strikk eiendomsrett og briller. Steg 3: Velg sperring og adgangskontroll."},"theory":{"lesson_slug":"verneutstyr-forstehjelp/arbeidsplass-sikring","lesson_title":"Sikring av arbeidsplass","theory_ref":"THEORY_VERNEUTSTYR_FORSTEHJELP_PHASE2.md § L2","competence_ref":"K05"}}}'::jsonb,
    updated_at = NOW()
  WHERE q.metadata->>'seed_key' = 'verneutstyr-forstehjelp/arbeidsplass-sikring/VF09';

  GET DIAGNOSTICS updated_count = ROW_COUNT;
  total_updated := total_updated + updated_count;
  IF updated_count = 0 THEN
    RAISE WARNING 'No row updated for seed_key verneutstyr-forstehjelp/arbeidsplass-sikring/VF09 (VF09)';
  END IF;

  -- verneutstyr-forstehjelp/arbeidsplass-sikring/VF10
  UPDATE public.questions q
  SET
    explanation = 'Riktig svar: Stoppe vaktmester, verifisere LOTO og eskalere manglende organisatorisk sperring

Hva spørsmålet egentlig tester
Scenarioet i tavlerom tester forsvar av etablert LOTO mot organisatorisk brudd. Montøren har hengelås og skilt — vaktmester med nøkkel utgjør trussel om reenergisering. Riktig handling er å stoppe vaktmester, verifisere at LOTO står, og eskalere manglende organisatorisk sperring til ansvarlig leder — ikke fjerne lås eller la ham inn.

Faglig forklaring
LOTO kombinerer fysisk lås, merking og prosedyre som hindrer utilsiktet energisering. Nøkkel hos uvedkommende undergraver hele prinsippet — vaktmester kan slå på uten å lese skilt. Fjerne lås «midlertidig» eller jobbe raskere uten lås neste gang normaliserer brudd. Montøren har stoppageplikt ved fare. Eskalering sikrer at byggdrift får rutiner for nøkkel og adgang til tavlerom under elektroarbeid.

Praktisk montørscenario
Montøren jobber i næringstavl med egen hengelås og skilt. Vaktmester vil inn med nøkkel. Montøren fysisk hindrer bryterbetjening, viser skiltet, og ringer formann/HS-ansvarlig for permanent adgangsregel. Han fjerner ikke låsen for «bare sjekke» og fullfører ikke jobben uten LOTO neste gang for å spare tid.

⚠️ Typisk eksamensfelle
«Han er ansatt» får kandidater til å akseptere brudd. «Fjerne lås midlertidig» og «jobbe uten lås neste gang» er farlige kompromisser under tidspress.

Hvorfor de andre alternativene er feil
• La vaktmester inn — han er ansatt — At vaktmester er ansatt gir ikke rett til å bryte LOTO. Ansettelsesforhold erstatter ikke prosedyre — tavlerom under arbeid skal være fysisk og organisatorisk sperret.
• Fjerne lås midlertidig — Midlertidig fjerning av lås åpner for reenergisering mens montør arbeider. Det er alvorlig brudd på arbeidsplasssikring — aldri akseptabelt for «bare sjekke».
• Fullføre jobben raskere uten lås neste gang — Å droppe LOTO neste gang for å spare tid normaliserer systemfeil. Hastverk erstatter ikke hengelås, skilt og verifisert spenningsfrihet.

Huskeregel
LOTO skal stå. Stopp inntrengere. Eskaler brudd.

Hvordan tenke på eksamen
• Hva kandidaten bør se etter: Scenario med etablert LOTO og vaktmester med nøkkel. Kandidaten skal stoppe, verifisere og eskalere.
• Ord som avslører riktig svar: «LOTO», «vaktmester med nøkkel», «stoppe», «eskalere», «organisatorisk sperring» er fasitmarkører.
• Distraktorer som ofte lurer: «Ansatt = OK» og «midlertidig fjern lås» er autoritets- og tidspress-feller.
• Slik eliminerer du feil svar: Steg 1: LOTO under angrep → stopp. Steg 2: Strikk la inn og fjern lås. Steg 3: Velg stopp og eskalering.

Teorikobling
Sikring av arbeidsplass (verneutstyr-forstehjelp/arbeidsplass-sikring)
THEORY_VERNEUTSTYR_FORSTEHJELP_PHASE2.md § L2',
    metadata = '{"phase":2,"module_slug":"verneutstyr-forstehjelp","content_version":"1.0.1","explanation_version":"1.0.0","explanation_format":"micro_lesson","competence_ref":"K05","seed_key":"verneutstyr-forstehjelp/arbeidsplass-sikring/VF10","sort_in_lesson":3,"question_id":"VF10","micro_lesson":{"correct_answer":"Stoppe vaktmester, verifisere LOTO og eskalere manglende organisatorisk sperring","why_correct":"Scenarioet i tavlerom tester forsvar av etablert LOTO mot organisatorisk brudd. Montøren har hengelås og skilt — vaktmester med nøkkel utgjør trussel om reenergisering. Riktig handling er å stoppe vaktmester, verifisere at LOTO står, og eskalere manglende organisatorisk sperring til ansvarlig leder — ikke fjerne lås eller la ham inn.","concept":"LOTO kombinerer fysisk lås, merking og prosedyre som hindrer utilsiktet energisering. Nøkkel hos uvedkommende undergraver hele prinsippet — vaktmester kan slå på uten å lese skilt. Fjerne lås «midlertidig» eller jobbe raskere uten lås neste gang normaliserer brudd. Montøren har stoppageplikt ved fare. Eskalering sikrer at byggdrift får rutiner for nøkkel og adgang til tavlerom under elektroarbeid.","practical":"Montøren jobber i næringstavl med egen hengelås og skilt. Vaktmester vil inn med nøkkel. Montøren fysisk hindrer bryterbetjening, viser skiltet, og ringer formann/HS-ansvarlig for permanent adgangsregel. Han fjerner ikke låsen for «bare sjekke» og fullfører ikke jobben uten LOTO neste gang for å spare tid.","exam_trap":"«Han er ansatt» får kandidater til å akseptere brudd. «Fjerne lås midlertidig» og «jobbe uten lås neste gang» er farlige kompromisser under tidspress.","wrong_section_title":"Hvorfor de andre alternativene er feil","wrong_options":[{"option_text":"La vaktmester inn — han er ansatt","reason":"At vaktmester er ansatt gir ikke rett til å bryte LOTO. Ansettelsesforhold erstatter ikke prosedyre — tavlerom under arbeid skal være fysisk og organisatorisk sperret."},{"option_text":"Fjerne lås midlertidig","reason":"Midlertidig fjerning av lås åpner for reenergisering mens montør arbeider. Det er alvorlig brudd på arbeidsplasssikring — aldri akseptabelt for «bare sjekke»."},{"option_text":"Fullføre jobben raskere uten lås neste gang","reason":"Å droppe LOTO neste gang for å spare tid normaliserer systemfeil. Hastverk erstatter ikke hengelås, skilt og verifisert spenningsfrihet."}],"rule":"LOTO skal stå. Stopp inntrengere. Eskaler brudd.","exam_strategy":{"look_for":"Scenario med etablert LOTO og vaktmester med nøkkel. Kandidaten skal stoppe, verifisere og eskalere.","keywords":"«LOTO», «vaktmester med nøkkel», «stoppe», «eskalere», «organisatorisk sperring» er fasitmarkører.","traps":"«Ansatt = OK» og «midlertidig fjern lås» er autoritets- og tidspress-feller.","elimination":"Steg 1: LOTO under angrep → stopp. Steg 2: Strikk la inn og fjern lås. Steg 3: Velg stopp og eskalering."},"theory":{"lesson_slug":"verneutstyr-forstehjelp/arbeidsplass-sikring","lesson_title":"Sikring av arbeidsplass","theory_ref":"THEORY_VERNEUTSTYR_FORSTEHJELP_PHASE2.md § L2","competence_ref":"K05"}}}'::jsonb,
    updated_at = NOW()
  WHERE q.metadata->>'seed_key' = 'verneutstyr-forstehjelp/arbeidsplass-sikring/VF10';

  GET DIAGNOSTICS updated_count = ROW_COUNT;
  total_updated := total_updated + updated_count;
  IF updated_count = 0 THEN
    RAISE WARNING 'No row updated for seed_key verneutstyr-forstehjelp/arbeidsplass-sikring/VF10 (VF10)';
  END IF;

  -- verneutstyr-forstehjelp/arbeidsplass-sikring/VF11
  UPDATE public.questions q
  SET
    explanation = 'Riktig svar: Feil — avspenning må suppleres med lås/skilt og kontroll av adgang

Hva spørsmålet egentlig tester
Spørsmålet tester fullstendig arbeidsplasssikring versus «av bryter = ferdig». Avspenning er første steg, men arbeidsplassen er ikke sikret før lås, skilt, verifisering av spenningsfrihet og kontroll av adgang er på plass. Bryteren kan slås på igjen av andre; montøren kan ha slått feil bryter. Riktig vurdering er at avspenning må suppleres med LOTO og adgangskontroll.

Faglig forklaring
FSE fem-trinns modell for arbeid ved anlegg: planlegg, avspenn, verifiser spenningsfrihet, jord og kortslutt der påkrevd, og sperr. «Av» uten lås dekker ikke trinn fire og fem. Muntlig informasjon til eier erstatter ikke fysisk sperring. Å huske riktig bryter reduserer feil, men eliminerer ikke mulighet for at andre energiserer. Arbeidsplasssikring er systemtiltak, ikke én handling.

Praktisk montørscenario
Montøren sier «jeg slo av hovedbryteren» og begynner i tavle. Kollega stopper ham: hvor er hengelås, skilt og spenningsmåling? Montøren installerer LOTO, måler alle faser, henger skilt, og sperrer dør før han rører klemmer. Han stoler ikke på hukommelse alene.

⚠️ Typisk eksamensfelle
«Ingen spenning = ferdig» er den vanligste feilvurderingen. Kandidater aksepterer muntlig informasjon eller «riktig bryter i hodet» som tilstrekkelig sikring.

Hvorfor de andre alternativene er feil
• Riktig — ingen spenning = ferdig — Ingen spenning i øyeblikket betyr ikke at arbeidsplassen er sikret. Andre kan slå på, eller feil kurs kan fortsatt være live. LOTO og adgangskontroll mangler.
• Riktig hvis han husker hvilken bryter — Å huske hvilken bryter som ble slått av reduserer feil, men hindrer ikke at andre reenergiserer. Minne erstatter ikke lås og skilt.
• Riktig hvis eier er informert muntlig — Muntlig informasjon til eier er utilstrekkelig organisatorisk sikring. Fysisk lås, skilt og verifisert spenningsfrihet kreves i tillegg til eventuell muntlig avklaring.

Huskeregel
Av bryter er start — ikke slutt. Lås, skilt, mål, sperr adgang.

Hvordan tenke på eksamen
• Hva kandidaten bør se etter: Scenario der montør tror av bryter alene sikrer arbeidsplassen. Kandidaten skal avvise «ferdig»-vurderingen.
• Ord som avslører riktig svar: «slo av hovedbryteren», «må suppleres», «lås/skilt», «kontroll av adgang» peker mot riktig svar.
• Distraktorer som ofte lurer: «Ingen spenning = ferdig» og «eier informert» er plausible men feil. «Husker bryter» tester delvis sannhet.
• Slik eliminerer du feil svar: Steg 1: Av ≠ sikret. Steg 2: Strikk ferdig og muntlig OK. Steg 3: Velg supplering med LOTO og adgang.

Teorikobling
Sikring av arbeidsplass (verneutstyr-forstehjelp/arbeidsplass-sikring)
THEORY_VERNEUTSTYR_FORSTEHJELP_PHASE2.md § L2',
    metadata = '{"phase":2,"module_slug":"verneutstyr-forstehjelp","content_version":"1.0.1","explanation_version":"1.0.0","explanation_format":"micro_lesson","competence_ref":"K05","seed_key":"verneutstyr-forstehjelp/arbeidsplass-sikring/VF11","sort_in_lesson":4,"question_id":"VF11","micro_lesson":{"correct_answer":"Feil — avspenning må suppleres med lås/skilt og kontroll av adgang","why_correct":"Spørsmålet tester fullstendig arbeidsplasssikring versus «av bryter = ferdig». Avspenning er første steg, men arbeidsplassen er ikke sikret før lås, skilt, verifisering av spenningsfrihet og kontroll av adgang er på plass. Bryteren kan slås på igjen av andre; montøren kan ha slått feil bryter. Riktig vurdering er at avspenning må suppleres med LOTO og adgangskontroll.","concept":"FSE fem-trinns modell for arbeid ved anlegg: planlegg, avspenn, verifiser spenningsfrihet, jord og kortslutt der påkrevd, og sperr. «Av» uten lås dekker ikke trinn fire og fem. Muntlig informasjon til eier erstatter ikke fysisk sperring. Å huske riktig bryter reduserer feil, men eliminerer ikke mulighet for at andre energiserer. Arbeidsplasssikring er systemtiltak, ikke én handling.","practical":"Montøren sier «jeg slo av hovedbryteren» og begynner i tavle. Kollega stopper ham: hvor er hengelås, skilt og spenningsmåling? Montøren installerer LOTO, måler alle faser, henger skilt, og sperrer dør før han rører klemmer. Han stoler ikke på hukommelse alene.","exam_trap":"«Ingen spenning = ferdig» er den vanligste feilvurderingen. Kandidater aksepterer muntlig informasjon eller «riktig bryter i hodet» som tilstrekkelig sikring.","wrong_section_title":"Hvorfor de andre alternativene er feil","wrong_options":[{"option_text":"Riktig — ingen spenning = ferdig","reason":"Ingen spenning i øyeblikket betyr ikke at arbeidsplassen er sikret. Andre kan slå på, eller feil kurs kan fortsatt være live. LOTO og adgangskontroll mangler."},{"option_text":"Riktig hvis han husker hvilken bryter","reason":"Å huske hvilken bryter som ble slått av reduserer feil, men hindrer ikke at andre reenergiserer. Minne erstatter ikke lås og skilt."},{"option_text":"Riktig hvis eier er informert muntlig","reason":"Muntlig informasjon til eier er utilstrekkelig organisatorisk sikring. Fysisk lås, skilt og verifisert spenningsfrihet kreves i tillegg til eventuell muntlig avklaring."}],"rule":"Av bryter er start — ikke slutt. Lås, skilt, mål, sperr adgang.","exam_strategy":{"look_for":"Scenario der montør tror av bryter alene sikrer arbeidsplassen. Kandidaten skal avvise «ferdig»-vurderingen.","keywords":"«slo av hovedbryteren», «må suppleres», «lås/skilt», «kontroll av adgang» peker mot riktig svar.","traps":"«Ingen spenning = ferdig» og «eier informert» er plausible men feil. «Husker bryter» tester delvis sannhet.","elimination":"Steg 1: Av ≠ sikret. Steg 2: Strikk ferdig og muntlig OK. Steg 3: Velg supplering med LOTO og adgang."},"theory":{"lesson_slug":"verneutstyr-forstehjelp/arbeidsplass-sikring","lesson_title":"Sikring av arbeidsplass","theory_ref":"THEORY_VERNEUTSTYR_FORSTEHJELP_PHASE2.md § L2","competence_ref":"K05"}}}'::jsonb,
    updated_at = NOW()
  WHERE q.metadata->>'seed_key' = 'verneutstyr-forstehjelp/arbeidsplass-sikring/VF11';

  GET DIAGNOSTICS updated_count = ROW_COUNT;
  total_updated := total_updated + updated_count;
  IF updated_count = 0 THEN
    RAISE WARNING 'No row updated for seed_key verneutstyr-forstehjelp/arbeidsplass-sikring/VF11 (VF11)';
  END IF;

  -- verneutstyr-forstehjelp/arbeidsplass-sikring/VF12
  UPDATE public.questions q
  SET
    explanation = 'Riktig svar: Gjerde/tape/skilt og hindre uvedkommende i faresonen

Hva spørsmålet egentlig tester
Spørsmålet skiller arbeidsplasssikring fra teknisk dimensjonering og dokumentasjon. Grøft med live kabel i nærheten krever fysisk avsperring — gjerde, tape, skilt — som hindrer uvedkommende i å trå inn i faresonen. Dette er arbeidsplasssikring: sikre området og andre, ikke dimensjonere vern eller signere papirer.

Faglig forklaring
Arbeidsplasssikring adresserer fare for personer i og rundt arbeidsområdet. Live kabel i grøftnærhet gir berørings- og bueglødsfare for uvedkommende på byggplass. Gjerde og skilting er organisatorisk og fysisk tiltak. RCD-bytte er teknisk vern i anlegget, ikke avsperring av grøft. Vern dimensjonering etter Iz er kabelbeskyttelse. § 12 gjelder ferdig anlegg — ikke aktiv byggplass.

Praktisk montørscenario
Montøren graver nær live kabel merket på plan. Han setter opp gjerde og rød/gul tape rundt faresonen, henger «Fare — spenning» og instruerer anleggsleder om adgang. Han bytter ikke RCD eller dimensjonerer vern som svar på grøftfare — det løser ikke at snekker kan gå inn i sonen.

⚠️ Typisk eksamensfelle
Kandidater velger «elektriske» svar som RCD og verndimensjonering fordi spørsmålet nevner live kabel — men spørsmålet handler spesifikt om fysisk avsperring av grøft.

Hvorfor de andre alternativene er feil
• Bytt til 10 mA RCD — RCD-bytte er teknisk vern mot jordfeil i anlegget — det avsperrer ikke grøft eller hindrer uvedkommende i å trå inn nær live kabel.
• Dimensjoner vern etter Iz — Vern dimensjonering etter Iz beskytter kabel mot overlast — ikke personer som beveger seg inn i grøftområde med live ledning i nærheten.
• Signer § 12 — § 12 samsvarserklæring dokumenterer ferdig installasjon — den erstatter ikke fysisk gjerde, tape og skilt på aktiv byggplass.

Huskeregel
Grøft + live nærhet → gjerde, tape, skilt. Ikke verndimensjonering.

Hvordan tenke på eksamen
• Hva kandidaten bør se etter: Spørsmål om fysisk avsperring av grøft med live kabel. Kandidaten skal velge gjerde/tape/skilt.
• Ord som avslører riktig svar: «fysisk avsperring», «grøft», «live kabel», «gjerde/tape/skilt», «uvedkommende» er fasitmarkører.
• Distraktorer som ofte lurer: RCD, Iz og § 12 er «elektriske» distraktorer som ikke svarer på arbeidsplasssikring-spørsmålet.
• Slik eliminerer du feil svar: Steg 1: Les «arbeidsplasssikring» og «fysisk avsperring». Steg 2: Strikk RCD, vern og § 12. Steg 3: Velg gjerde/tape/skilt.

Teorikobling
Sikring av arbeidsplass (verneutstyr-forstehjelp/arbeidsplass-sikring)
THEORY_VERNEUTSTYR_FORSTEHJELP_PHASE2.md § L2',
    metadata = '{"phase":2,"module_slug":"verneutstyr-forstehjelp","content_version":"1.0.1","explanation_version":"1.0.0","explanation_format":"micro_lesson","competence_ref":"K05","seed_key":"verneutstyr-forstehjelp/arbeidsplass-sikring/VF12","sort_in_lesson":5,"question_id":"VF12","micro_lesson":{"correct_answer":"Gjerde/tape/skilt og hindre uvedkommende i faresonen","why_correct":"Spørsmålet skiller arbeidsplasssikring fra teknisk dimensjonering og dokumentasjon. Grøft med live kabel i nærheten krever fysisk avsperring — gjerde, tape, skilt — som hindrer uvedkommende i å trå inn i faresonen. Dette er arbeidsplasssikring: sikre området og andre, ikke dimensjonere vern eller signere papirer.","concept":"Arbeidsplasssikring adresserer fare for personer i og rundt arbeidsområdet. Live kabel i grøftnærhet gir berørings- og bueglødsfare for uvedkommende på byggplass. Gjerde og skilting er organisatorisk og fysisk tiltak. RCD-bytte er teknisk vern i anlegget, ikke avsperring av grøft. Vern dimensjonering etter Iz er kabelbeskyttelse. § 12 gjelder ferdig anlegg — ikke aktiv byggplass.","practical":"Montøren graver nær live kabel merket på plan. Han setter opp gjerde og rød/gul tape rundt faresonen, henger «Fare — spenning» og instruerer anleggsleder om adgang. Han bytter ikke RCD eller dimensjonerer vern som svar på grøftfare — det løser ikke at snekker kan gå inn i sonen.","exam_trap":"Kandidater velger «elektriske» svar som RCD og verndimensjonering fordi spørsmålet nevner live kabel — men spørsmålet handler spesifikt om fysisk avsperring av grøft.","wrong_section_title":"Hvorfor de andre alternativene er feil","wrong_options":[{"option_text":"Bytt til 10 mA RCD","reason":"RCD-bytte er teknisk vern mot jordfeil i anlegget — det avsperrer ikke grøft eller hindrer uvedkommende i å trå inn nær live kabel."},{"option_text":"Dimensjoner vern etter Iz","reason":"Vern dimensjonering etter Iz beskytter kabel mot overlast — ikke personer som beveger seg inn i grøftområde med live ledning i nærheten."},{"option_text":"Signer § 12","reason":"§ 12 samsvarserklæring dokumenterer ferdig installasjon — den erstatter ikke fysisk gjerde, tape og skilt på aktiv byggplass."}],"rule":"Grøft + live nærhet → gjerde, tape, skilt. Ikke verndimensjonering.","exam_strategy":{"look_for":"Spørsmål om fysisk avsperring av grøft med live kabel. Kandidaten skal velge gjerde/tape/skilt.","keywords":"«fysisk avsperring», «grøft», «live kabel», «gjerde/tape/skilt», «uvedkommende» er fasitmarkører.","traps":"RCD, Iz og § 12 er «elektriske» distraktorer som ikke svarer på arbeidsplasssikring-spørsmålet.","elimination":"Steg 1: Les «arbeidsplasssikring» og «fysisk avsperring». Steg 2: Strikk RCD, vern og § 12. Steg 3: Velg gjerde/tape/skilt."},"theory":{"lesson_slug":"verneutstyr-forstehjelp/arbeidsplass-sikring","lesson_title":"Sikring av arbeidsplass","theory_ref":"THEORY_VERNEUTSTYR_FORSTEHJELP_PHASE2.md § L2","competence_ref":"K05"}}}'::jsonb,
    updated_at = NOW()
  WHERE q.metadata->>'seed_key' = 'verneutstyr-forstehjelp/arbeidsplass-sikring/VF12';

  GET DIAGNOSTICS updated_count = ROW_COUNT;
  total_updated := total_updated + updated_count;
  IF updated_count = 0 THEN
    RAISE WARNING 'No row updated for seed_key verneutstyr-forstehjelp/arbeidsplass-sikring/VF12 (VF12)';
  END IF;

  -- verneutstyr-forstehjelp/arbeidsplass-sikring/VF13
  UPDATE public.questions q
  SET
    explanation = 'Riktig svar: PVU beskytter personen · arbeidsplasssikring sikrer området/andre mot fare

Hva spørsmålet egentlig tester
Spørsmålet tester grunnleggende skille mellom personlig verneutstyr og arbeidsplasssikring. PVU beskytter den enkelte montøren — hansker, briller, sko. Arbeidsplasssikring sikrer området og andre mot fare — LOTO, skilting, avsperring, adgangskontroll. Begge er nødvendige, men adresserer ulike risikoer og aktører.

Faglig forklaring
PVU er individorientert og følger tiltakshierarkiets siste ledd. Arbeidsplasssikring er områdeorientert og inkluderer at andre ikke utsettes for fare og at anlegget ikke reenergiseres utilsiktet. De er komplementære, ikke identiske. Arbeidsplasssikring er ikke «kun papir» — LOTO, gjerde og skilt er fysiske tiltak. Å bytte om person og område er vanlig eksamensfeil som viser manglende systemforståelse.

Praktisk montørscenario
Montøren tar isolerte hansker (PVU) og etablerer hengelås på hovedbryter med skilt (arbeidsplasssikring). Han forklarer lærling: hansker beskytter deg; lås og skilt beskytter alle i bygget mot at strøm slås på mens dere jobber. Begge deler planlegges, men løser forskjellige problemer.

⚠️ Typisk eksamensfelle
Kandidater bytter om «person» og «område» eller tror begrepene er identiske fordi begge brukes i elektro-HMS.

Hvorfor de andre alternativene er feil
• PVU = område · arbeidsplass = person — Formuleringen bytter om begrepene. PVU beskytter personen; arbeidsplasssikring sikrer området og andre — ikke omvendt.
• Begge er identiske — PVU og arbeidsplasssikring overlapper i mål om sikkerhet, men er ikke identiske. De har ulike tiltak, ansvar og plass i hierarkiet.
• Arbeidsplasssikring = kun papir — Arbeidsplasssikring omfatter fysiske tiltak som LOTO, gjerde og skilt — ikke bare papir og dokumentasjon.

Huskeregel
PVU = person. Arbeidsplasssikring = område og andre.

Hvordan tenke på eksamen
• Hva kandidaten bør se etter: Rent definisjonsspørsmål om skille PVU vs arbeidsplasssikring. Kandidaten skal velge person vs område.
• Ord som avslører riktig svar: «PVU beskytter personen», «arbeidsplasssikring sikrer området/andre» er fasitformulering.
• Distraktorer som ofte lurer: Byttet person/område og «identiske» er speilfeil. «Kun papir» undervurderer fysiske tiltak.
• Slik eliminerer du feil svar: Steg 1: PVU = individ. Steg 2: Arbeidsplass = område/andre. Steg 3: Strikk bytte og identisk.

Teorikobling
Sikring av arbeidsplass (verneutstyr-forstehjelp/arbeidsplass-sikring)
THEORY_VERNEUTSTYR_FORSTEHJELP_PHASE2.md § L2',
    metadata = '{"phase":2,"module_slug":"verneutstyr-forstehjelp","content_version":"1.0.1","explanation_version":"1.0.0","explanation_format":"micro_lesson","competence_ref":"K05","seed_key":"verneutstyr-forstehjelp/arbeidsplass-sikring/VF13","sort_in_lesson":6,"question_id":"VF13","micro_lesson":{"correct_answer":"PVU beskytter personen · arbeidsplasssikring sikrer området/andre mot fare","why_correct":"Spørsmålet tester grunnleggende skille mellom personlig verneutstyr og arbeidsplasssikring. PVU beskytter den enkelte montøren — hansker, briller, sko. Arbeidsplasssikring sikrer området og andre mot fare — LOTO, skilting, avsperring, adgangskontroll. Begge er nødvendige, men adresserer ulike risikoer og aktører.","concept":"PVU er individorientert og følger tiltakshierarkiets siste ledd. Arbeidsplasssikring er områdeorientert og inkluderer at andre ikke utsettes for fare og at anlegget ikke reenergiseres utilsiktet. De er komplementære, ikke identiske. Arbeidsplasssikring er ikke «kun papir» — LOTO, gjerde og skilt er fysiske tiltak. Å bytte om person og område er vanlig eksamensfeil som viser manglende systemforståelse.","practical":"Montøren tar isolerte hansker (PVU) og etablerer hengelås på hovedbryter med skilt (arbeidsplasssikring). Han forklarer lærling: hansker beskytter deg; lås og skilt beskytter alle i bygget mot at strøm slås på mens dere jobber. Begge deler planlegges, men løser forskjellige problemer.","exam_trap":"Kandidater bytter om «person» og «område» eller tror begrepene er identiske fordi begge brukes i elektro-HMS.","wrong_section_title":"Hvorfor de andre alternativene er feil","wrong_options":[{"option_text":"PVU = område · arbeidsplass = person","reason":"Formuleringen bytter om begrepene. PVU beskytter personen; arbeidsplasssikring sikrer området og andre — ikke omvendt."},{"option_text":"Begge er identiske","reason":"PVU og arbeidsplasssikring overlapper i mål om sikkerhet, men er ikke identiske. De har ulike tiltak, ansvar og plass i hierarkiet."},{"option_text":"Arbeidsplasssikring = kun papir","reason":"Arbeidsplasssikring omfatter fysiske tiltak som LOTO, gjerde og skilt — ikke bare papir og dokumentasjon."}],"rule":"PVU = person. Arbeidsplasssikring = område og andre.","exam_strategy":{"look_for":"Rent definisjonsspørsmål om skille PVU vs arbeidsplasssikring. Kandidaten skal velge person vs område.","keywords":"«PVU beskytter personen», «arbeidsplasssikring sikrer området/andre» er fasitformulering.","traps":"Byttet person/område og «identiske» er speilfeil. «Kun papir» undervurderer fysiske tiltak.","elimination":"Steg 1: PVU = individ. Steg 2: Arbeidsplass = område/andre. Steg 3: Strikk bytte og identisk."},"theory":{"lesson_slug":"verneutstyr-forstehjelp/arbeidsplass-sikring","lesson_title":"Sikring av arbeidsplass","theory_ref":"THEORY_VERNEUTSTYR_FORSTEHJELP_PHASE2.md § L2","competence_ref":"K05"}}}'::jsonb,
    updated_at = NOW()
  WHERE q.metadata->>'seed_key' = 'verneutstyr-forstehjelp/arbeidsplass-sikring/VF13';

  GET DIAGNOSTICS updated_count = ROW_COUNT;
  total_updated := total_updated + updated_count;
  IF updated_count = 0 THEN
    RAISE WARNING 'No row updated for seed_key verneutstyr-forstehjelp/arbeidsplass-sikring/VF13 (VF13)';
  END IF;

  -- verneutstyr-forstehjelp/arbeidsplass-sikring/VF14
  UPDATE public.questions q
  SET
    explanation = 'Riktig svar: Rapportere near miss — vurdere tiltak mot adgang/organisatorisk sikring

Hva spørsmålet egentlig tester
Near miss der vaktmester nesten slo på strøm uten skade skal likevel rapporteres. Hendelsen avslører svakhet i organisatorisk sikring — LOTO var nesten brutt. Riktig handling er å rapportere near miss, vurdere tiltak mot adgang og eskalere rutineforbedring — ikke vente på skade eller melde § 14 til DSB.

Faglig forklaring
Near miss er hendelse uten skade som kunne gitt alvorlig utfall. Rapportering muliggjør læring før ulykke skjer. HMS-systemer bruker near miss til å styrke LOTO, nøkkelkontroll og opplæring. § 14 til DSB gjelder alvorlige ulykker og visse hendelser — ikke hver near miss i butikk. Bytte alle vern i tavle er irrelevant for adgangsbrudd. Ingen handling normaliserer brudd som «nesten».

Praktisk montørscenario
Montøren fullfører jobb i butikk og oppdager at vaktmester nesten energiserte tavle — LOTO holdt, men var sårbart. Han logger near miss i firmas system samme dag, foreslår lås på tavlerom og opplæring for vaktmester. Han bytter ikke vern og venter ikke på neste «nesten».

⚠️ Typisk eksamensfelle
«Ingen skade = ingen handling» er den vanligste feilen. Kandidater overmelder til § 14/DSB eller velger teknisk tiltak (bytte vern) som ikke adresserer organisatorisk svakhet.

Hvorfor de andre alternativene er feil
• Ingen skade — ingen handling — Ingen skade betyr ikke ingen handling. Near miss indikerer systemsvikt — neste gang kan LOTO faktisk brytes med alvorlig utfall.
• Melde § 14 til DSB — § 14-melding til DSB gjelder definerte alvorlige hendelser — ikke rutinemessig near miss uten skade. Feil rapporteringskanal avleder fra intern læring.
• Bytte alle vern i tavlen — Bytte vern i tavle adresserer ikke at uvedkommende nesten reenergiserte anlegget. Problemet er adgang og LOTO — ikke verndimensjonering.

Huskeregel
Near miss → rapporter og forbedre rutine. Ikke vent på skade.

Hvordan tenke på eksamen
• Hva kandidaten bør se etter: Scenario med near miss og LOTO nesten brutt uten skade. Kandidaten skal velge rapportering og tiltak.
• Ord som avslører riktig svar: «near miss», «nesten brutt», «rapportere», «adgang/organisatorisk sikring» peker mot riktig svar.
• Distraktorer som ofte lurer: «Ingen skade» og § 14-overmelding er hovedfeller. «Bytte vern» er teknisk distraktor.
• Slik eliminerer du feil svar: Steg 1: Near miss = læringsmulighet. Steg 2: Strikk ingen handling og § 14. Steg 3: Velg rapporter og vurder tiltak.

Teorikobling
Sikring av arbeidsplass (verneutstyr-forstehjelp/arbeidsplass-sikring)
THEORY_VERNEUTSTYR_FORSTEHJELP_PHASE2.md § L2',
    metadata = '{"phase":2,"module_slug":"verneutstyr-forstehjelp","content_version":"1.0.1","explanation_version":"1.0.0","explanation_format":"micro_lesson","competence_ref":"K08","seed_key":"verneutstyr-forstehjelp/arbeidsplass-sikring/VF14","sort_in_lesson":7,"question_id":"VF14","micro_lesson":{"correct_answer":"Rapportere near miss — vurdere tiltak mot adgang/organisatorisk sikring","why_correct":"Near miss der vaktmester nesten slo på strøm uten skade skal likevel rapporteres. Hendelsen avslører svakhet i organisatorisk sikring — LOTO var nesten brutt. Riktig handling er å rapportere near miss, vurdere tiltak mot adgang og eskalere rutineforbedring — ikke vente på skade eller melde § 14 til DSB.","concept":"Near miss er hendelse uten skade som kunne gitt alvorlig utfall. Rapportering muliggjør læring før ulykke skjer. HMS-systemer bruker near miss til å styrke LOTO, nøkkelkontroll og opplæring. § 14 til DSB gjelder alvorlige ulykker og visse hendelser — ikke hver near miss i butikk. Bytte alle vern i tavle er irrelevant for adgangsbrudd. Ingen handling normaliserer brudd som «nesten».","practical":"Montøren fullfører jobb i butikk og oppdager at vaktmester nesten energiserte tavle — LOTO holdt, men var sårbart. Han logger near miss i firmas system samme dag, foreslår lås på tavlerom og opplæring for vaktmester. Han bytter ikke vern og venter ikke på neste «nesten».","exam_trap":"«Ingen skade = ingen handling» er den vanligste feilen. Kandidater overmelder til § 14/DSB eller velger teknisk tiltak (bytte vern) som ikke adresserer organisatorisk svakhet.","wrong_section_title":"Hvorfor de andre alternativene er feil","wrong_options":[{"option_text":"Ingen skade — ingen handling","reason":"Ingen skade betyr ikke ingen handling. Near miss indikerer systemsvikt — neste gang kan LOTO faktisk brytes med alvorlig utfall."},{"option_text":"Melde § 14 til DSB","reason":"§ 14-melding til DSB gjelder definerte alvorlige hendelser — ikke rutinemessig near miss uten skade. Feil rapporteringskanal avleder fra intern læring."},{"option_text":"Bytte alle vern i tavlen","reason":"Bytte vern i tavle adresserer ikke at uvedkommende nesten reenergiserte anlegget. Problemet er adgang og LOTO — ikke verndimensjonering."}],"rule":"Near miss → rapporter og forbedre rutine. Ikke vent på skade.","exam_strategy":{"look_for":"Scenario med near miss og LOTO nesten brutt uten skade. Kandidaten skal velge rapportering og tiltak.","keywords":"«near miss», «nesten brutt», «rapportere», «adgang/organisatorisk sikring» peker mot riktig svar.","traps":"«Ingen skade» og § 14-overmelding er hovedfeller. «Bytte vern» er teknisk distraktor.","elimination":"Steg 1: Near miss = læringsmulighet. Steg 2: Strikk ingen handling og § 14. Steg 3: Velg rapporter og vurder tiltak."},"theory":{"lesson_slug":"verneutstyr-forstehjelp/arbeidsplass-sikring","lesson_title":"Sikring av arbeidsplass","theory_ref":"THEORY_VERNEUTSTYR_FORSTEHJELP_PHASE2.md § L2","competence_ref":"K08"}}}'::jsonb,
    updated_at = NOW()
  WHERE q.metadata->>'seed_key' = 'verneutstyr-forstehjelp/arbeidsplass-sikring/VF14';

  GET DIAGNOSTICS updated_count = ROW_COUNT;
  total_updated := total_updated + updated_count;
  IF updated_count = 0 THEN
    RAISE WARNING 'No row updated for seed_key verneutstyr-forstehjelp/arbeidsplass-sikring/VF14 (VF14)';
  END IF;

  -- verneutstyr-forstehjelp/stromskader/VF15
  UPDATE public.questions q
  SET
    explanation = 'Riktig svar: RCD utløst = antatt strømgjennomgang — stopp arbeid, ring 113 og vurder skade

Hva spørsmålet egentlig tester
RCD utløst ved berøring av live klemme betyr antatt strømgjennomgang — selv om kollega sier «jeg er fin». RCD begrenser tid og strøm, men eliminerer ikke skade. Riktig respons er stopp arbeid, ring 113, vurder skade og følg førstehjelp. Fortsette jobben eller sende hjem uten vurdering er farlig fordi hjerterytmeforstyrrelser kan komme senere.

Faglig forklaring
Strømgjennomgang kan gi brannskader, muskelkontraksjoner, hjerterytmeforstyrrelser og indre skade uten synlige ytre tegn. RCD utløser typisk ved 30 mA differansestrøm — den redder liv, men er ikke garanti for null skade. Ventrikkelflimmer kan oppstå ved lav spenning med gunstig strømvei. Måling av spenning på person er feil og farlig. Førstehjelp ved elulykke: sikre scene, vurder bevissthet og pust, ring 113, overvåk til ambulanse.

Praktisk montørscenario
Kollega berører live klemme, RCD løser, han rister av seg stikket. Montøren stopper all jobb, sørger for at kollega sitter rolig, ringer 113, forklarer RCD-utløsning og ber om vurdering selv uten synlig sår. Han fortsetter ikke kobling og sender ikke kollega alene hjem.

⚠️ Typisk eksamensfelle
«RCD reddet — fortsett» undervurderer skade. «Ingen sår = send hjem» og «mål spenning på kollega» er farlige distraktorer.

Hvorfor de andre alternativene er feil
• RCD reddet — fortsett jobben — RCD reduserte konsekvens, men strømgjennomgang kan ha skjedd. Fortsette jobb uten medisinsk vurdering ignorerer risiko for sen hjerterytmeforstyrrelse.
• Ingen synlig sår — send hjem — Manglende synlig sår betyr ikke ingen skade. Indre og elektriske skader kan være alvorlige uten ytre tegn — 113 skal vurderes.
• Mål spenning på kollega først — Måling av spenning på person er feil fremgangsmåte og utsetter måler for fare. Riktig er å sikre scene og kontakte medisinsk hjelp.

Huskeregel
RCD utløst ved berøring → stopp, ring 113, vurder skade.

Hvordan tenke på eksamen
• Hva kandidaten bør se etter: Scenario med RCD utløsning og kollega som «er fin». Kandidaten skal velge stopp og 113.
• Ord som avslører riktig svar: «RCD utløst», «antatt strømgjennomgang», «stopp arbeid», «ring 113» er fasitmarkører.
• Distraktorer som ofte lurer: «RCD reddet — fortsett» og «ingen sår» er hovedfeller. Måling på person er absurd distraktor.
• Slik eliminerer du feil svar: Steg 1: RCD + berøring = strømgjennomgang antatt. Steg 2: Strikk fortsett og send hjem. Steg 3: Velg stopp og 113.

Teorikobling
Strømskader og skadevirkning (verneutstyr-forstehjelp/stromskader)
THEORY_VERNEUTSTYR_FORSTEHJELP_PHASE2.md § L3',
    metadata = '{"phase":2,"module_slug":"verneutstyr-forstehjelp","content_version":"1.0.1","explanation_version":"1.0.0","explanation_format":"micro_lesson","competence_ref":"K05","seed_key":"verneutstyr-forstehjelp/stromskader/VF15","sort_in_lesson":1,"question_id":"VF15","micro_lesson":{"correct_answer":"RCD utløst = antatt strømgjennomgang — stopp arbeid, ring 113 og vurder skade","why_correct":"RCD utløst ved berøring av live klemme betyr antatt strømgjennomgang — selv om kollega sier «jeg er fin». RCD begrenser tid og strøm, men eliminerer ikke skade. Riktig respons er stopp arbeid, ring 113, vurder skade og følg førstehjelp. Fortsette jobben eller sende hjem uten vurdering er farlig fordi hjerterytmeforstyrrelser kan komme senere.","concept":"Strømgjennomgang kan gi brannskader, muskelkontraksjoner, hjerterytmeforstyrrelser og indre skade uten synlige ytre tegn. RCD utløser typisk ved 30 mA differansestrøm — den redder liv, men er ikke garanti for null skade. Ventrikkelflimmer kan oppstå ved lav spenning med gunstig strømvei. Måling av spenning på person er feil og farlig. Førstehjelp ved elulykke: sikre scene, vurder bevissthet og pust, ring 113, overvåk til ambulanse.","practical":"Kollega berører live klemme, RCD løser, han rister av seg stikket. Montøren stopper all jobb, sørger for at kollega sitter rolig, ringer 113, forklarer RCD-utløsning og ber om vurdering selv uten synlig sår. Han fortsetter ikke kobling og sender ikke kollega alene hjem.","exam_trap":"«RCD reddet — fortsett» undervurderer skade. «Ingen sår = send hjem» og «mål spenning på kollega» er farlige distraktorer.","wrong_section_title":"Hvorfor de andre alternativene er feil","wrong_options":[{"option_text":"RCD reddet — fortsett jobben","reason":"RCD reduserte konsekvens, men strømgjennomgang kan ha skjedd. Fortsette jobb uten medisinsk vurdering ignorerer risiko for sen hjerterytmeforstyrrelse."},{"option_text":"Ingen synlig sår — send hjem","reason":"Manglende synlig sår betyr ikke ingen skade. Indre og elektriske skader kan være alvorlige uten ytre tegn — 113 skal vurderes."},{"option_text":"Mål spenning på kollega først","reason":"Måling av spenning på person er feil fremgangsmåte og utsetter måler for fare. Riktig er å sikre scene og kontakte medisinsk hjelp."}],"rule":"RCD utløst ved berøring → stopp, ring 113, vurder skade.","exam_strategy":{"look_for":"Scenario med RCD utløsning og kollega som «er fin». Kandidaten skal velge stopp og 113.","keywords":"«RCD utløst», «antatt strømgjennomgang», «stopp arbeid», «ring 113» er fasitmarkører.","traps":"«RCD reddet — fortsett» og «ingen sår» er hovedfeller. Måling på person er absurd distraktor.","elimination":"Steg 1: RCD + berøring = strømgjennomgang antatt. Steg 2: Strikk fortsett og send hjem. Steg 3: Velg stopp og 113."},"theory":{"lesson_slug":"verneutstyr-forstehjelp/stromskader","lesson_title":"Strømskader og skadevirkning","theory_ref":"THEORY_VERNEUTSTYR_FORSTEHJELP_PHASE2.md § L3","competence_ref":"K05"}}}'::jsonb,
    updated_at = NOW()
  WHERE q.metadata->>'seed_key' = 'verneutstyr-forstehjelp/stromskader/VF15';

  GET DIAGNOSTICS updated_count = ROW_COUNT;
  total_updated := total_updated + updated_count;
  IF updated_count = 0 THEN
    RAISE WARNING 'No row updated for seed_key verneutstyr-forstehjelp/stromskader/VF15 (VF15)';
  END IF;

  -- verneutstyr-forstehjelp/stromskader/VF16
  UPDATE public.questions q
  SET
    explanation = 'Riktig svar: Hånd til hånd

Hva spørsmålet egentlig tester
Spørsmålet tester strømvei og hvorfor hånd-til-hånd er særlig farlig. Når strømmen går inn i den ene hånden og ut den andre, passerer den tvers gjennom brystet og hjertet — høy risiko for ventrikkelflimmer ved tilstrekkelig strøm og tid. Dette er klassisk lærestoff om alvorlighetsfaktorer ved strømgjennomgang.

Faglig forklaring
Kroppens motstand og strømvei avgjør strømstyrke gjennom vitale organer. Hånd-hånd over 230 V med god kontakt kan gi farlig strøm gjennom hjertet. Fot-fot kan også være alvorlig, men «alltid ufarlig» er feil. Høyspenning er ikke eneste farlige nivå — lavspenning med fukt og god kontakt dreper årlig. Statisk utladning har helt andre energinivåer enn nettspenning og er distraktor.

Praktisk montørscenario
Montøren forklarer lærling ved tavle: hvis du berører live fase med en hånd og jordet kapsling med den andre, går strømmen gjennom armer og bryst. Derfor jobbes spenningsløst, med LOTO og verktøy som hindrer to-punkts kontakt. Han viser at strømvei — ikke bare volt — avgjør faren.

⚠️ Typisk eksamensfelle
«Fot-fot alltid ufarlig» og «kun høyspenning farlig» forenkler L3-stoff. Kandidater glemmer at hjertet ligger i strømveien ved hånd-hånd.

Hvorfor de andre alternativene er feil
• Fot til fot alene — alltid ufarlig — Fot-fot kan fortsatt gi alvorlig strømgjennomgang avhengig av spenning, fukt og tid — det er ikke «alltid ufarlig» selv om hjertet ofte unngås sammenlignet med hånd-hånd.
• Kun høyspenning — Høyspenning er spesielt farlig, men ikke eneste nivå som kan drepe. 230 V med gunstig strømvei gjennom hjertet er dokumentert dødelig.
• Statisk utladning fra gulv — Statisk utladning fra gulv har helt andre energi- og strømnivåer enn nettspenning ved berøring av live klemme — irrelevant som strømvei i dette spørsmålet.

Huskeregel
Hånd-hånd → strøm tvers gjennom hjertet. Særlig farlig.

Hvordan tenke på eksamen
• Hva kandidaten bør se etter: Spørsmål om særlig farlig strømvei gjennom hjertet. Kandidaten skal velge hånd til hånd.
• Ord som avslører riktig svar: «tvers gjennom hjertet», «hånd til hånd», «strømvei» peker mot riktig svar.
• Distraktorer som ofte lurer: «Fot-fot ufarlig» og «kun høyspenning» er forenklinger. Statisk utladning er irrelevant.
• Slik eliminerer du feil svar: Steg 1: Hjertet i strømveien → hånd-hånd. Steg 2: Strikk fot-fot absolutt og kun HS. Steg 3: Velg hånd til hånd.

Teorikobling
Strømskader og skadevirkning (verneutstyr-forstehjelp/stromskader)
THEORY_VERNEUTSTYR_FORSTEHJELP_PHASE2.md § L3',
    metadata = '{"phase":2,"module_slug":"verneutstyr-forstehjelp","content_version":"1.0.1","explanation_version":"1.0.0","explanation_format":"micro_lesson","competence_ref":"K05","seed_key":"verneutstyr-forstehjelp/stromskader/VF16","sort_in_lesson":2,"question_id":"VF16","micro_lesson":{"correct_answer":"Hånd til hånd","why_correct":"Spørsmålet tester strømvei og hvorfor hånd-til-hånd er særlig farlig. Når strømmen går inn i den ene hånden og ut den andre, passerer den tvers gjennom brystet og hjertet — høy risiko for ventrikkelflimmer ved tilstrekkelig strøm og tid. Dette er klassisk lærestoff om alvorlighetsfaktorer ved strømgjennomgang.","concept":"Kroppens motstand og strømvei avgjør strømstyrke gjennom vitale organer. Hånd-hånd over 230 V med god kontakt kan gi farlig strøm gjennom hjertet. Fot-fot kan også være alvorlig, men «alltid ufarlig» er feil. Høyspenning er ikke eneste farlige nivå — lavspenning med fukt og god kontakt dreper årlig. Statisk utladning har helt andre energinivåer enn nettspenning og er distraktor.","practical":"Montøren forklarer lærling ved tavle: hvis du berører live fase med en hånd og jordet kapsling med den andre, går strømmen gjennom armer og bryst. Derfor jobbes spenningsløst, med LOTO og verktøy som hindrer to-punkts kontakt. Han viser at strømvei — ikke bare volt — avgjør faren.","exam_trap":"«Fot-fot alltid ufarlig» og «kun høyspenning farlig» forenkler L3-stoff. Kandidater glemmer at hjertet ligger i strømveien ved hånd-hånd.","wrong_section_title":"Hvorfor de andre alternativene er feil","wrong_options":[{"option_text":"Fot til fot alene — alltid ufarlig","reason":"Fot-fot kan fortsatt gi alvorlig strømgjennomgang avhengig av spenning, fukt og tid — det er ikke «alltid ufarlig» selv om hjertet ofte unngås sammenlignet med hånd-hånd."},{"option_text":"Kun høyspenning","reason":"Høyspenning er spesielt farlig, men ikke eneste nivå som kan drepe. 230 V med gunstig strømvei gjennom hjertet er dokumentert dødelig."},{"option_text":"Statisk utladning fra gulv","reason":"Statisk utladning fra gulv har helt andre energi- og strømnivåer enn nettspenning ved berøring av live klemme — irrelevant som strømvei i dette spørsmålet."}],"rule":"Hånd-hånd → strøm tvers gjennom hjertet. Særlig farlig.","exam_strategy":{"look_for":"Spørsmål om særlig farlig strømvei gjennom hjertet. Kandidaten skal velge hånd til hånd.","keywords":"«tvers gjennom hjertet», «hånd til hånd», «strømvei» peker mot riktig svar.","traps":"«Fot-fot ufarlig» og «kun høyspenning» er forenklinger. Statisk utladning er irrelevant.","elimination":"Steg 1: Hjertet i strømveien → hånd-hånd. Steg 2: Strikk fot-fot absolutt og kun HS. Steg 3: Velg hånd til hånd."},"theory":{"lesson_slug":"verneutstyr-forstehjelp/stromskader","lesson_title":"Strømskader og skadevirkning","theory_ref":"THEORY_VERNEUTSTYR_FORSTEHJELP_PHASE2.md § L3","competence_ref":"K05"}}}'::jsonb,
    updated_at = NOW()
  WHERE q.metadata->>'seed_key' = 'verneutstyr-forstehjelp/stromskader/VF16';

  GET DIAGNOSTICS updated_count = ROW_COUNT;
  total_updated := total_updated + updated_count;
  IF updated_count = 0 THEN
    RAISE WARNING 'No row updated for seed_key verneutstyr-forstehjelp/stromskader/VF16 (VF16)';
  END IF;

  -- verneutstyr-forstehjelp/stromskader/VF17
  UPDATE public.questions q
  SET
    explanation = 'Riktig svar: 230 V kan være dødelig — fukt og strømvei øker faren

Hva spørsmålet egentlig tester
Lærlingens påstand at 230 V «ikke kan drepe» er farlig feil. Nettspenning i bad med fuktig gulv, bar fot og god kontakt på defekt stikk gir lav hudmotstand og effektiv strømvei — dødsfall skjer årlig i Norge ved lavspenning. Riktig vurdering er at 230 V kan være dødelig, spesielt med fukt og gunstig strømvei.

Faglig forklaring
Alvorlighet av strømgjennomgang avhenger av spenning, strømstyrke, tid, strømvei og hudmotstand. Fukt reduserer motstand drastisk — bar fot på vått gulv øker strøm. Bad er sone med forhøyet risiko i NEK 400. RCD reduserer utløsningstid, men «alltid ufarlig» er feil — feil RCD, manglende RCD eller strømvei uten jordfeil kan fortsatt gi farlig strøm. 400 V er farlig, men ikke eneste nivå.

Praktisk montørscenario
Lærling vil jobbe i bad uten sko på vått gulv. Den erfarne montøren stopper ham: 230 V her er mer farlig enn tørt kontor — fukt og bar fot senker motstand. De sjekker RCD, bruker isolert verktøy ved unntak, men hovedregel er avspenning. Han forteller om reelle ulykker med «bare 230 V».

⚠️ Typisk eksamensfelle
«230 V er hverdagsstrøm = ufarlig» er vanlig hverdagslogikk som feiler på eksamen. «RCD gjør alt trygt» og «kun 400 V farlig» er relaterte feller.

Hvorfor de andre alternativene er feil
• Han har rett — 230 V er hverdagsstrøm — 230 V er hverdagsstrøm, men det betyr ikke ufarlig. Fukt, bar fot og god kontakt gir tilstrekkelig strøm gjennom kroppen til å forårsake dødsfall.
• RCD gjør 230 V ufarlig alltid — RCD reduserer risiko ved jordfeil, men garanterer ikke at 230 V er ufarlig i alle situasjoner — feil dimensjon, manglende vern eller strømvei uten jordfeil kan fortsatt være dødelig.
• Kun 400 V er farlig — 400 V er farlig, men det er feil å begrense dødelig strøm til høyspenning alene. Lavspenning med fukt har dokumentert dødsfall.

Huskeregel
230 V + fukt + god kontakt = dødelig risiko. Ikke undervurder.

Hvordan tenke på eksamen
• Hva kandidaten bør se etter: Scenario der lærling undervurderer 230 V i fuktig bad. Kandidaten skal avvise «kan ikke drepe».
• Ord som avslører riktig svar: «230 V», «fuktig gulv», «bar fot», «kan være dødelig», «fukt og strømvei» er fasitmarkører.
• Distraktorer som ofte lurer: «Hverdagsstrøm = trygg» og «RCD alltid» er hovedfeller. «Kun 400 V» er for snever.
• Slik eliminerer du feil svar: Steg 1: Bad + fukt + 230 V = høy risiko. Steg 2: Strikk ufarlig og RCD-garanti. Steg 3: Velg dødelig med fukt.

Teorikobling
Strømskader og skadevirkning (verneutstyr-forstehjelp/stromskader)
THEORY_VERNEUTSTYR_FORSTEHJELP_PHASE2.md § L3',
    metadata = '{"phase":2,"module_slug":"verneutstyr-forstehjelp","content_version":"1.0.1","explanation_version":"1.0.0","explanation_format":"micro_lesson","competence_ref":"K05","seed_key":"verneutstyr-forstehjelp/stromskader/VF17","sort_in_lesson":3,"question_id":"VF17","micro_lesson":{"correct_answer":"230 V kan være dødelig — fukt og strømvei øker faren","why_correct":"Lærlingens påstand at 230 V «ikke kan drepe» er farlig feil. Nettspenning i bad med fuktig gulv, bar fot og god kontakt på defekt stikk gir lav hudmotstand og effektiv strømvei — dødsfall skjer årlig i Norge ved lavspenning. Riktig vurdering er at 230 V kan være dødelig, spesielt med fukt og gunstig strømvei.","concept":"Alvorlighet av strømgjennomgang avhenger av spenning, strømstyrke, tid, strømvei og hudmotstand. Fukt reduserer motstand drastisk — bar fot på vått gulv øker strøm. Bad er sone med forhøyet risiko i NEK 400. RCD reduserer utløsningstid, men «alltid ufarlig» er feil — feil RCD, manglende RCD eller strømvei uten jordfeil kan fortsatt gi farlig strøm. 400 V er farlig, men ikke eneste nivå.","practical":"Lærling vil jobbe i bad uten sko på vått gulv. Den erfarne montøren stopper ham: 230 V her er mer farlig enn tørt kontor — fukt og bar fot senker motstand. De sjekker RCD, bruker isolert verktøy ved unntak, men hovedregel er avspenning. Han forteller om reelle ulykker med «bare 230 V».","exam_trap":"«230 V er hverdagsstrøm = ufarlig» er vanlig hverdagslogikk som feiler på eksamen. «RCD gjør alt trygt» og «kun 400 V farlig» er relaterte feller.","wrong_section_title":"Hvorfor de andre alternativene er feil","wrong_options":[{"option_text":"Han har rett — 230 V er hverdagsstrøm","reason":"230 V er hverdagsstrøm, men det betyr ikke ufarlig. Fukt, bar fot og god kontakt gir tilstrekkelig strøm gjennom kroppen til å forårsake dødsfall."},{"option_text":"RCD gjør 230 V ufarlig alltid","reason":"RCD reduserer risiko ved jordfeil, men garanterer ikke at 230 V er ufarlig i alle situasjoner — feil dimensjon, manglende vern eller strømvei uten jordfeil kan fortsatt være dødelig."},{"option_text":"Kun 400 V er farlig","reason":"400 V er farlig, men det er feil å begrense dødelig strøm til høyspenning alene. Lavspenning med fukt har dokumentert dødsfall."}],"rule":"230 V + fukt + god kontakt = dødelig risiko. Ikke undervurder.","exam_strategy":{"look_for":"Scenario der lærling undervurderer 230 V i fuktig bad. Kandidaten skal avvise «kan ikke drepe».","keywords":"«230 V», «fuktig gulv», «bar fot», «kan være dødelig», «fukt og strømvei» er fasitmarkører.","traps":"«Hverdagsstrøm = trygg» og «RCD alltid» er hovedfeller. «Kun 400 V» er for snever.","elimination":"Steg 1: Bad + fukt + 230 V = høy risiko. Steg 2: Strikk ufarlig og RCD-garanti. Steg 3: Velg dødelig med fukt."},"theory":{"lesson_slug":"verneutstyr-forstehjelp/stromskader","lesson_title":"Strømskader og skadevirkning","theory_ref":"THEORY_VERNEUTSTYR_FORSTEHJELP_PHASE2.md § L3","competence_ref":"K05"}}}'::jsonb,
    updated_at = NOW()
  WHERE q.metadata->>'seed_key' = 'verneutstyr-forstehjelp/stromskader/VF17';

  GET DIAGNOSTICS updated_count = ROW_COUNT;
  total_updated := total_updated + updated_count;
  IF updated_count = 0 THEN
    RAISE WARNING 'No row updated for seed_key verneutstyr-forstehjelp/stromskader/VF17 (VF17)';
  END IF;

  -- verneutstyr-forstehjelp/stromskader/VF18
  UPDATE public.questions q
  SET
    explanation = 'Riktig svar: Fot til fot kan fortsatt være alvorlig — strøm, tid og fukt avgjør; ikke anta «ufarlig»

Hva spørsmålet egentlig tester
Workshop-påstanden om at fot-fot «alltid er ufarlig» fordi strømmen ikke går gjennom hjertet er forenklet og farlig. Fot-fot kan fortsatt gi alvorlig strømgjennomgang — strømstyrke, tid, fukt og spenning avgjør. Muskelkontraksjon, forbrenning og hjertepåvirkning kan oppstå. Riktig L3-forståelse er å ikke anta ufarlig basert på strømvei alene.

Faglig forklaring
Strømvei påvirker hvilke organer som utsettes, men eliminerer ikke fare ved fot-fot. Våt betong gir god kontakt og lav motstand — strøm kan bli høy nok til skade selv uten tvers gjennom hjertet. Hånd-hånd er spesielt farlig, men fot-fot er ikke «alltid ufarlig». RCD i bygget reduserer utløsningstid ved jordfeil, men erstatter ikke forsiktighet og avspenning. Antakelser om ufarlig strømvei har forårsaket undervurdering av skader.

Praktisk montørscenario
Etter øvelse med strøm fot-fot over våt betong sier kollega det var ufarlig. Montøren korrigerer: lavere risiko enn hånd-hånd, men ved tilstrekkelig strøm og tid kan skade oppstå — spesielt med vått underlag. De diskuterer målt strøm og tid, ikke bare «fot = trygt».

⚠️ Typisk eksamensfelle
«Ikke gjennom hjertet = ufarlig» er den vanligste feilslutningen etter workshop. Kandidater velger absolutt «alltid ufarlig» for fot-fot eller tror RCD nuller all risiko.

Hvorfor de andre alternativene er feil
• Fot til fot er **alltid** ufarlig på 230 V — RCD i bygget reduserer risiko ved jordfeil, men gjør ikke all strømvei ufarlig — feil vern, høy strøm eller kort varighet før utløsning kan fortsatt skade.
• Kun hånd til hånd kan skade — Hånd-hånd er spesielt farlig, men det betyr ikke at andre strømveier er ufarlige. Fot-fot kan gi muskelskade, forbrenning og hjerterytmepåvirkning.
• RCD i bygget gjør all strømvei ufarlig — RCD i bygget reduserer risiko ved jordfeil, men gjør ikke all strømvei ufarlig — feil vern, høy strøm eller kort varighet før utløsning kan fortsatt skade.

Huskeregel
Fot-fot ≠ alltid ufarlig. Strøm, tid og fukt avgjør.

Hvordan tenke på eksamen
• Hva kandidaten bør se etter: Scenario der kollega konkluderer fot-fot er ufarlig etter øvelse. Kandidaten skal avvise absolutt påstand.
• Ord som avslører riktig svar: «fot til fot», «kan fortsatt være alvorlig», «strøm, tid og fukt», «ikke anta ufarlig» peker mot riktig svar.
• Distraktorer som ofte lurer: «Alltid ufarlig» og «kun hånd-hånd skader» er absolutte feller. RCD som universal løsning er distraktor.
• Slik eliminerer du feil svar: Steg 1: Ingen absolutt ufarlig strømvei. Steg 2: Strikk «alltid» og «kun hånd-hånd». Steg 3: Velg fortsatt alvorlig mulig.

Teorikobling
Strømskader og skadevirkning (verneutstyr-forstehjelp/stromskader)
THEORY_VERNEUTSTYR_FORSTEHJELP_PHASE2.md § L3',
    metadata = '{"phase":2,"module_slug":"verneutstyr-forstehjelp","content_version":"1.0.1","explanation_version":"1.0.0","explanation_format":"micro_lesson","competence_ref":"K05","seed_key":"verneutstyr-forstehjelp/stromskader/VF18","sort_in_lesson":4,"question_id":"VF18","micro_lesson":{"correct_answer":"Fot til fot kan fortsatt være alvorlig — strøm, tid og fukt avgjør; ikke anta «ufarlig»","why_correct":"Workshop-påstanden om at fot-fot «alltid er ufarlig» fordi strømmen ikke går gjennom hjertet er forenklet og farlig. Fot-fot kan fortsatt gi alvorlig strømgjennomgang — strømstyrke, tid, fukt og spenning avgjør. Muskelkontraksjon, forbrenning og hjertepåvirkning kan oppstå. Riktig L3-forståelse er å ikke anta ufarlig basert på strømvei alene.","concept":"Strømvei påvirker hvilke organer som utsettes, men eliminerer ikke fare ved fot-fot. Våt betong gir god kontakt og lav motstand — strøm kan bli høy nok til skade selv uten tvers gjennom hjertet. Hånd-hånd er spesielt farlig, men fot-fot er ikke «alltid ufarlig». RCD i bygget reduserer utløsningstid ved jordfeil, men erstatter ikke forsiktighet og avspenning. Antakelser om ufarlig strømvei har forårsaket undervurdering av skader.","practical":"Etter øvelse med strøm fot-fot over våt betong sier kollega det var ufarlig. Montøren korrigerer: lavere risiko enn hånd-hånd, men ved tilstrekkelig strøm og tid kan skade oppstå — spesielt med vått underlag. De diskuterer målt strøm og tid, ikke bare «fot = trygt».","exam_trap":"«Ikke gjennom hjertet = ufarlig» er den vanligste feilslutningen etter workshop. Kandidater velger absolutt «alltid ufarlig» for fot-fot eller tror RCD nuller all risiko.","wrong_section_title":"Hvorfor de andre alternativene er feil","wrong_options":[{"option_text":"Fot til fot er **alltid** ufarlig på 230 V","reason":"RCD i bygget reduserer risiko ved jordfeil, men gjør ikke all strømvei ufarlig — feil vern, høy strøm eller kort varighet før utløsning kan fortsatt skade."},{"option_text":"Kun hånd til hånd kan skade","reason":"Hånd-hånd er spesielt farlig, men det betyr ikke at andre strømveier er ufarlige. Fot-fot kan gi muskelskade, forbrenning og hjerterytmepåvirkning."},{"option_text":"RCD i bygget gjør all strømvei ufarlig","reason":"RCD i bygget reduserer risiko ved jordfeil, men gjør ikke all strømvei ufarlig — feil vern, høy strøm eller kort varighet før utløsning kan fortsatt skade."}],"rule":"Fot-fot ≠ alltid ufarlig. Strøm, tid og fukt avgjør.","exam_strategy":{"look_for":"Scenario der kollega konkluderer fot-fot er ufarlig etter øvelse. Kandidaten skal avvise absolutt påstand.","keywords":"«fot til fot», «kan fortsatt være alvorlig», «strøm, tid og fukt», «ikke anta ufarlig» peker mot riktig svar.","traps":"«Alltid ufarlig» og «kun hånd-hånd skader» er absolutte feller. RCD som universal løsning er distraktor.","elimination":"Steg 1: Ingen absolutt ufarlig strømvei. Steg 2: Strikk «alltid» og «kun hånd-hånd». Steg 3: Velg fortsatt alvorlig mulig."},"theory":{"lesson_slug":"verneutstyr-forstehjelp/stromskader","lesson_title":"Strømskader og skadevirkning","theory_ref":"THEORY_VERNEUTSTYR_FORSTEHJELP_PHASE2.md § L3","competence_ref":"K05"}}}'::jsonb,
    updated_at = NOW()
  WHERE q.metadata->>'seed_key' = 'verneutstyr-forstehjelp/stromskader/VF18';

  GET DIAGNOSTICS updated_count = ROW_COUNT;
  total_updated := total_updated + updated_count;
  IF updated_count = 0 THEN
    RAISE WARNING 'No row updated for seed_key verneutstyr-forstehjelp/stromskader/VF18 (VF18)';
  END IF;

  -- verneutstyr-forstehjelp/stromskader/VF19
  UPDATE public.questions q
  SET
    explanation = 'Riktig svar: Kontaktflate, tid, fukt og strømvei gjennom kroppen

Hva spørsmålet egentlig tester
Spørsmålet tester hvilke faktorer som bestemmer alvorligheten av strømgjennomgang. Kontaktflate og kvalitet, tid strømmen flyter, fukt som senker hudmotstand, og strømvei gjennom kroppen er de sentrale faktorene. Vernets merkestrøm, § 12 eller «kun høyspenning» adresserer ikke biomekanikken i kroppen ved ulykke.

Faglig forklaring
Alvorlighetsmodell for strømskade: I = U/R der R avhenger av fukt og kontakt. Lengre tid øker energi og hjertepåvirkning. Strømvei gjennom hjertet øker dødsrisiko. Merkestrøm på vern beskriver utløsergrense, ikke skade på person. § 12 er dokumentasjon av anlegg. 230 V kan være dødelig — høyspenning er ikke eneste relevante spenning. Eksamen tester helhetlig risikovurdering, ikke enkeltparameter.

Praktisk montørscenario
Montøren vurderer risiko før arbeid i fuktig kjeller: dårlig kontakt gir høyere R, men våt betong og bar hud gir lav R. Han planlegger avspenning, kort arbeidstid ved eventuelt unntak, og unngår strømvei hånd-hånd. Han sier ikke «det er bare 230 V» uten å vurdere fukt og kontakt.

⚠️ Typisk eksamensfelle
Kandidater velger «kun vernets merkestrøm» eller «kun høyspenning» fordi det høres teknisk ut — men spørsmålet handler om biologiske og fysiske faktorer ved strømgjennomgang.

Hvorfor de andre alternativene er feil
• Kun vernets merkestrøm — Vernets merkestrøm beskriver når vernet utløser — ikke hvor hardt personen skades ved strømgjennomgang. Skade avhenger av faktisk strøm, tid og kroppens strømvei.
• Kun om anlegget har § 12 — § 12 samsvarserklæring dokumenterer at installasjonen er forskriftsmessig — den påvirker ikke alvorligheten av en pågående strømgjennomgang i kroppen.
• Kun høyspenning — aldri 230 V — Høyspenning er farlig, men det er feil å begrense alvorlighetsfaktorer til kun høyspenning. 230 V med fukt og gunstig strømvei kan være dødelig.

Huskeregel
Alvorlighet: kontakt + tid + fukt + strømvei. Ikke bare volt.

Hvordan tenke på eksamen
• Hva kandidaten bør se etter: Anvendt spørsmål om faktorer for alvorlig strømgjennomgang. Kandidaten skal velge kontakt, tid, fukt og strømvei.
• Ord som avslører riktig svar: «kontaktflate», «tid», «fukt», «strømvei gjennom kroppen» er fasitmarkører.
• Distraktorer som ofte lurer: Merkestrøm, § 12 og «kun høyspenning» er tekniske distraktorer som ikke svarer på biologisk skade.
• Slik eliminerer du feil svar: Steg 1: Spør om skadealvorlighet på person. Steg 2: Strikk vern, § 12 og kun HS. Steg 3: Velg kontakt, tid, fukt, strømvei.

Teorikobling
Strømskader og skadevirkning (verneutstyr-forstehjelp/stromskader)
THEORY_VERNEUTSTYR_FORSTEHJELP_PHASE2.md § L3',
    metadata = '{"phase":2,"module_slug":"verneutstyr-forstehjelp","content_version":"1.0.1","explanation_version":"1.0.0","explanation_format":"micro_lesson","competence_ref":"K05","seed_key":"verneutstyr-forstehjelp/stromskader/VF19","sort_in_lesson":5,"question_id":"VF19","micro_lesson":{"correct_answer":"Kontaktflate, tid, fukt og strømvei gjennom kroppen","why_correct":"Spørsmålet tester hvilke faktorer som bestemmer alvorligheten av strømgjennomgang. Kontaktflate og kvalitet, tid strømmen flyter, fukt som senker hudmotstand, og strømvei gjennom kroppen er de sentrale faktorene. Vernets merkestrøm, § 12 eller «kun høyspenning» adresserer ikke biomekanikken i kroppen ved ulykke.","concept":"Alvorlighetsmodell for strømskade: I = U/R der R avhenger av fukt og kontakt. Lengre tid øker energi og hjertepåvirkning. Strømvei gjennom hjertet øker dødsrisiko. Merkestrøm på vern beskriver utløsergrense, ikke skade på person. § 12 er dokumentasjon av anlegg. 230 V kan være dødelig — høyspenning er ikke eneste relevante spenning. Eksamen tester helhetlig risikovurdering, ikke enkeltparameter.","practical":"Montøren vurderer risiko før arbeid i fuktig kjeller: dårlig kontakt gir høyere R, men våt betong og bar hud gir lav R. Han planlegger avspenning, kort arbeidstid ved eventuelt unntak, og unngår strømvei hånd-hånd. Han sier ikke «det er bare 230 V» uten å vurdere fukt og kontakt.","exam_trap":"Kandidater velger «kun vernets merkestrøm» eller «kun høyspenning» fordi det høres teknisk ut — men spørsmålet handler om biologiske og fysiske faktorer ved strømgjennomgang.","wrong_section_title":"Hvorfor de andre alternativene er feil","wrong_options":[{"option_text":"Kun vernets merkestrøm","reason":"Vernets merkestrøm beskriver når vernet utløser — ikke hvor hardt personen skades ved strømgjennomgang. Skade avhenger av faktisk strøm, tid og kroppens strømvei."},{"option_text":"Kun om anlegget har § 12","reason":"§ 12 samsvarserklæring dokumenterer at installasjonen er forskriftsmessig — den påvirker ikke alvorligheten av en pågående strømgjennomgang i kroppen."},{"option_text":"Kun høyspenning — aldri 230 V","reason":"Høyspenning er farlig, men det er feil å begrense alvorlighetsfaktorer til kun høyspenning. 230 V med fukt og gunstig strømvei kan være dødelig."}],"rule":"Alvorlighet: kontakt + tid + fukt + strømvei. Ikke bare volt.","exam_strategy":{"look_for":"Anvendt spørsmål om faktorer for alvorlig strømgjennomgang. Kandidaten skal velge kontakt, tid, fukt og strømvei.","keywords":"«kontaktflate», «tid», «fukt», «strømvei gjennom kroppen» er fasitmarkører.","traps":"Merkestrøm, § 12 og «kun høyspenning» er tekniske distraktorer som ikke svarer på biologisk skade.","elimination":"Steg 1: Spør om skadealvorlighet på person. Steg 2: Strikk vern, § 12 og kun HS. Steg 3: Velg kontakt, tid, fukt, strømvei."},"theory":{"lesson_slug":"verneutstyr-forstehjelp/stromskader","lesson_title":"Strømskader og skadevirkning","theory_ref":"THEORY_VERNEUTSTYR_FORSTEHJELP_PHASE2.md § L3","competence_ref":"K05"}}}'::jsonb,
    updated_at = NOW()
  WHERE q.metadata->>'seed_key' = 'verneutstyr-forstehjelp/stromskader/VF19';

  GET DIAGNOSTICS updated_count = ROW_COUNT;
  total_updated := total_updated + updated_count;
  IF updated_count = 0 THEN
    RAISE WARNING 'No row updated for seed_key verneutstyr-forstehjelp/stromskader/VF19 (VF19)';
  END IF;

  -- verneutstyr-forstehjelp/stromskader/VF20
  UPDATE public.questions q
  SET
    explanation = 'Riktig svar: Fall/hodeskade — ikke bare elektrisk skade

Hva spørsmålet egentlig tester
Scenarioet med støt, låst grep, besvimelse og fall fra stige tester sekundær skade. Primær skade er elektrisk — sekundær er fall og mulig hodeskade fra stigen. Kollega må vurdere begge: sikre mot videre strøm, frigjøre forsiktig, og vurdere fall/skade — ikke kun elektrisk forbrenning på finger.

Faglig forklaring
Elulykker gir ofte kaskadeskader: muskelkontraksjon låser grep om live deler, bevisstløshet gir fall, fall fra høyde gir brudd og hodeskade. Førstehjelp må adressere elektrisk fare først (frakoble spenning), deretter traume. § 14-melding og RCD-dimensjonering er irrelevant i akutt fase. Brannskade på finger kan finnes, men fall fra stige er den åpenbare sekundærskaden kollega må prioritere i vurderingen.

Praktisk montørscenario
Montør får støt, klamrer seg til live klemme, besvimer og faller fra stige. Kollega slår av spenning, skiller offer med isolerende gjenstand, lar ham ligge rolig, sjekker pust og bevissthet, og vurderer hode/nakke etter fall — ringer 113 med info om både strøm og fall. Han fokuserer ikke bare på fingertupp.

⚠️ Typisk eksamensfelle
Kandidater fokuserer kun på elektrisk skade og overser fall. § 14 og RCD-dimensjonering er «elektriske» distraktorer som ikke svarer på akutt sekundærskade.

Hvorfor de andre alternativene er feil
• Kun elektrisk forbrenning på finger — Elektrisk forbrenning på finger kan forekomme, men scenarioet beskriver eksplisitt fall fra stige og besvimelse — hodeskade er den sentrale sekundærskaden som må vurderes.
• § 14-melding — § 14-melding til DSB er ikke akutt førstehjelpstiltak etter fall og strømskade — det kommer eventuelt senere i oppfølging, ikke som umiddelbar kollegavurdering.
• RCD-dimensjonering — RCD-dimensjonering er teknisk planlegging — irrelevant når kollega skal vurdere skade etter støt, låst grep og fall fra stige.

Huskeregel
Støt + fall → vurder hodeskade og traume, ikke bare elektrisk skade.

Hvordan tenke på eksamen
• Hva kandidaten bør se etter: Scenario med støt, låst grep, besvimelse og fall. Kandidaten skal identifisere fall/hodeskade som sekundær skade.
• Ord som avslører riktig svar: «faller fra stige», «besvimer», «sekundær skade», «fall/hodeskade» peker mot riktig svar.
• Distraktorer som ofte lurer: Fingerforbrenning fokuserer for smalt. § 14 og RCD er administrative/tekniske distraktorer.
• Slik eliminerer du feil svar: Steg 1: Fall fra stige nevnt → traume. Steg 2: Strikk forbrenning alene og § 14/RCD. Steg 3: Velg fall/hodeskade.

Teorikobling
Strømskader og skadevirkning (verneutstyr-forstehjelp/stromskader)
THEORY_VERNEUTSTYR_FORSTEHJELP_PHASE2.md § L3',
    metadata = '{"phase":2,"module_slug":"verneutstyr-forstehjelp","content_version":"1.0.1","explanation_version":"1.0.0","explanation_format":"micro_lesson","competence_ref":"K05","seed_key":"verneutstyr-forstehjelp/stromskader/VF20","sort_in_lesson":6,"question_id":"VF20","micro_lesson":{"correct_answer":"Fall/hodeskade — ikke bare elektrisk skade","why_correct":"Scenarioet med støt, låst grep, besvimelse og fall fra stige tester sekundær skade. Primær skade er elektrisk — sekundær er fall og mulig hodeskade fra stigen. Kollega må vurdere begge: sikre mot videre strøm, frigjøre forsiktig, og vurdere fall/skade — ikke kun elektrisk forbrenning på finger.","concept":"Elulykker gir ofte kaskadeskader: muskelkontraksjon låser grep om live deler, bevisstløshet gir fall, fall fra høyde gir brudd og hodeskade. Førstehjelp må adressere elektrisk fare først (frakoble spenning), deretter traume. § 14-melding og RCD-dimensjonering er irrelevant i akutt fase. Brannskade på finger kan finnes, men fall fra stige er den åpenbare sekundærskaden kollega må prioritere i vurderingen.","practical":"Montør får støt, klamrer seg til live klemme, besvimer og faller fra stige. Kollega slår av spenning, skiller offer med isolerende gjenstand, lar ham ligge rolig, sjekker pust og bevissthet, og vurderer hode/nakke etter fall — ringer 113 med info om både strøm og fall. Han fokuserer ikke bare på fingertupp.","exam_trap":"Kandidater fokuserer kun på elektrisk skade og overser fall. § 14 og RCD-dimensjonering er «elektriske» distraktorer som ikke svarer på akutt sekundærskade.","wrong_section_title":"Hvorfor de andre alternativene er feil","wrong_options":[{"option_text":"Kun elektrisk forbrenning på finger","reason":"Elektrisk forbrenning på finger kan forekomme, men scenarioet beskriver eksplisitt fall fra stige og besvimelse — hodeskade er den sentrale sekundærskaden som må vurderes."},{"option_text":"§ 14-melding","reason":"§ 14-melding til DSB er ikke akutt førstehjelpstiltak etter fall og strømskade — det kommer eventuelt senere i oppfølging, ikke som umiddelbar kollegavurdering."},{"option_text":"RCD-dimensjonering","reason":"RCD-dimensjonering er teknisk planlegging — irrelevant når kollega skal vurdere skade etter støt, låst grep og fall fra stige."}],"rule":"Støt + fall → vurder hodeskade og traume, ikke bare elektrisk skade.","exam_strategy":{"look_for":"Scenario med støt, låst grep, besvimelse og fall. Kandidaten skal identifisere fall/hodeskade som sekundær skade.","keywords":"«faller fra stige», «besvimer», «sekundær skade», «fall/hodeskade» peker mot riktig svar.","traps":"Fingerforbrenning fokuserer for smalt. § 14 og RCD er administrative/tekniske distraktorer.","elimination":"Steg 1: Fall fra stige nevnt → traume. Steg 2: Strikk forbrenning alene og § 14/RCD. Steg 3: Velg fall/hodeskade."},"theory":{"lesson_slug":"verneutstyr-forstehjelp/stromskader","lesson_title":"Strømskader og skadevirkning","theory_ref":"THEORY_VERNEUTSTYR_FORSTEHJELP_PHASE2.md § L3","competence_ref":"K05"}}}'::jsonb,
    updated_at = NOW()
  WHERE q.metadata->>'seed_key' = 'verneutstyr-forstehjelp/stromskader/VF20';

  GET DIAGNOSTICS updated_count = ROW_COUNT;
  total_updated := total_updated + updated_count;
  IF updated_count = 0 THEN
    RAISE WARNING 'No row updated for seed_key verneutstyr-forstehjelp/stromskader/VF20 (VF20)';
  END IF;

  -- verneutstyr-forstehjelp/stromskader/VF21
  UPDATE public.questions q
  SET
    explanation = 'Riktig svar: Stoppe arbeid, sikre situasjon og følge rutine for hendelse/skadevurdering

Hva spørsmålet egentlig tester
RCD-utløsning ved berøring betyr at strøm har gått gjennom kroppen eller jord — ikke at «ingen skade skjedde». Montøren har plikt til å stoppe arbeidet, sikre situasjonen og følge virksomhetens rutine for hendelse og skadevurdering. Formannens argument om å fortsette koblingen fordi «ingen ble alvorlig skadet» bagatelliserer både strømgjennomgang og HMS-læring. Produksjonspress erstatter aldri korrekt oppfølging etter elektrisk hendelse.

Faglig forklaring
L3 kobler teknisk vern til menneskelig skade: RCD er forebygging i anlegget, men utløsning signaliserer kontakt eller feilstrøm. Montørens plikt etter hendelse tilhører K08 — dokumentasjon, varsling og læring — ikke bare «skru videre». Near miss og faktisk skade skal logges skriftlig slik at risiko kan rettes. Å bytte til større vern eller signere § 12 og fortsette adresserer feil problem: hendelsen er allerede skjedd og må vurderes.

Praktisk montørscenario
På byggplass utløser jordfeilbryteren da montør berører feilaktig live klemme. Kollega reiser seg og sier det bare stakk. Formann ber om å fullføre koblingen før lunsj. Riktig handling: stopp arbeid, sikre at ingen utsettes for videre fare, vurder kollegas helse etter rutine (ofte 113 ved mistanke om strømgjennomgang), og meld hendelsen skriftlig — uavhengig av at RCD «tok det».

⚠️ Typisk eksamensfelle
«RCD reddet — ingen skade — fortsett» er den vanligste distraktoren. Kandidater tror teknisk vern eliminerer behov for oppfølging. «Produksjon først» og «bytt til større RCD» tester om du skiller anleggsvern fra kropp og HMS.

Hvorfor de andre alternativene er feil
• Fortsette — produksjon først — Fortsette kobling fordi produksjon prioriteres ignorerer at strøm har passert kroppen eller jord. RCD-utløsning er et faresignal som krever stopp og vurdering — ikke «business as usual».
• Signere § 12 og fortsette — § 12-signering handler om ansvar ved etablering/endring av anlegg — den erstatter ikke hendelsesoppfølging etter faktisk elektrisk kontakt. Dokumentasjon etter ulykke/near miss følger interne HMS-rutiner, ikke bare FEL-melding.
• Bytte RCD til større vern — Bytte RCD til større vern uten analyse skjuler symptomet uten å fjerne årsaken eller vurdere skade. Større terskel kan gi senere utløsning og økt kabelrisiko — og løser ikke plikten til hendelseslogg.

Huskeregel
RCD utløst = stopp, sikre, vurder skade, logg hendelse — aldri «fortsett fordi det gikk bra».

Hvordan tenke på eksamen
• Hva kandidaten bør se etter: Scenario der formann vil fortsette etter RCD-utløsning fordi ingen synlig alvorlig skade. Spørsmålet tester montørens plikt etter hendelse, ikke verndimensjonering.
• Ord som avslører riktig svar: «RCD utløste», «berøring», «stoppe arbeid», «hendelse/skadevurdering» og «produksjon først» som distraktor.
• Distraktorer som ofte lurer: «Ingen alvorlig skade» og «bytt RCD» frister kandidater som ser teknisk løsning uten HMS. § 12 som «fiks alt» er modulfeil.
• Slik eliminerer du feil svar: Steg 1: Hendelse skjedde → stopp og rutine. Steg 2: Strikk produksjonspress og større RCD. Steg 3: Strikk § 12 som hendelseserstatning. Steg 4: Velg sikre og dokumentere.

Teorikobling
Strømskader og skadevirkning (verneutstyr-forstehjelp/stromskader)
THEORY_VERNEUTSTYR_FORSTEHJELP_PHASE2.md § L3',
    metadata = '{"phase":2,"module_slug":"verneutstyr-forstehjelp","content_version":"1.0.1","explanation_version":"1.0.0","explanation_format":"micro_lesson","competence_ref":"K08","seed_key":"verneutstyr-forstehjelp/stromskader/VF21","sort_in_lesson":7,"question_id":"VF21","micro_lesson":{"correct_answer":"Stoppe arbeid, sikre situasjon og følge rutine for hendelse/skadevurdering","why_correct":"RCD-utløsning ved berøring betyr at strøm har gått gjennom kroppen eller jord — ikke at «ingen skade skjedde». Montøren har plikt til å stoppe arbeidet, sikre situasjonen og følge virksomhetens rutine for hendelse og skadevurdering. Formannens argument om å fortsette koblingen fordi «ingen ble alvorlig skadet» bagatelliserer både strømgjennomgang og HMS-læring. Produksjonspress erstatter aldri korrekt oppfølging etter elektrisk hendelse.","concept":"L3 kobler teknisk vern til menneskelig skade: RCD er forebygging i anlegget, men utløsning signaliserer kontakt eller feilstrøm. Montørens plikt etter hendelse tilhører K08 — dokumentasjon, varsling og læring — ikke bare «skru videre». Near miss og faktisk skade skal logges skriftlig slik at risiko kan rettes. Å bytte til større vern eller signere § 12 og fortsette adresserer feil problem: hendelsen er allerede skjedd og må vurderes.","practical":"På byggplass utløser jordfeilbryteren da montør berører feilaktig live klemme. Kollega reiser seg og sier det bare stakk. Formann ber om å fullføre koblingen før lunsj. Riktig handling: stopp arbeid, sikre at ingen utsettes for videre fare, vurder kollegas helse etter rutine (ofte 113 ved mistanke om strømgjennomgang), og meld hendelsen skriftlig — uavhengig av at RCD «tok det».","exam_trap":"«RCD reddet — ingen skade — fortsett» er den vanligste distraktoren. Kandidater tror teknisk vern eliminerer behov for oppfølging. «Produksjon først» og «bytt til større RCD» tester om du skiller anleggsvern fra kropp og HMS.","wrong_section_title":"Hvorfor de andre alternativene er feil","wrong_options":[{"option_text":"Fortsette — produksjon først","reason":"Fortsette kobling fordi produksjon prioriteres ignorerer at strøm har passert kroppen eller jord. RCD-utløsning er et faresignal som krever stopp og vurdering — ikke «business as usual»."},{"option_text":"Signere § 12 og fortsette","reason":"§ 12-signering handler om ansvar ved etablering/endring av anlegg — den erstatter ikke hendelsesoppfølging etter faktisk elektrisk kontakt. Dokumentasjon etter ulykke/near miss følger interne HMS-rutiner, ikke bare FEL-melding."},{"option_text":"Bytte RCD til større vern","reason":"Bytte RCD til større vern uten analyse skjuler symptomet uten å fjerne årsaken eller vurdere skade. Større terskel kan gi senere utløsning og økt kabelrisiko — og løser ikke plikten til hendelseslogg."}],"rule":"RCD utløst = stopp, sikre, vurder skade, logg hendelse — aldri «fortsett fordi det gikk bra».","exam_strategy":{"look_for":"Scenario der formann vil fortsette etter RCD-utløsning fordi ingen synlig alvorlig skade. Spørsmålet tester montørens plikt etter hendelse, ikke verndimensjonering.","keywords":"«RCD utløste», «berøring», «stoppe arbeid», «hendelse/skadevurdering» og «produksjon først» som distraktor.","traps":"«Ingen alvorlig skade» og «bytt RCD» frister kandidater som ser teknisk løsning uten HMS. § 12 som «fiks alt» er modulfeil.","elimination":"Steg 1: Hendelse skjedde → stopp og rutine. Steg 2: Strikk produksjonspress og større RCD. Steg 3: Strikk § 12 som hendelseserstatning. Steg 4: Velg sikre og dokumentere."},"theory":{"lesson_slug":"verneutstyr-forstehjelp/stromskader","lesson_title":"Strømskader og skadevirkning","theory_ref":"THEORY_VERNEUTSTYR_FORSTEHJELP_PHASE2.md § L3","competence_ref":"K08"}}}'::jsonb,
    updated_at = NOW()
  WHERE q.metadata->>'seed_key' = 'verneutstyr-forstehjelp/stromskader/VF21';

  GET DIAGNOSTICS updated_count = ROW_COUNT;
  total_updated := total_updated + updated_count;
  IF updated_count = 0 THEN
    RAISE WARNING 'No row updated for seed_key verneutstyr-forstehjelp/stromskader/VF21 (VF21)';
  END IF;

  -- verneutstyr-forstehjelp/forstehjelp-elulykker/VF22
  UPDATE public.questions q
  SET
    explanation = 'Riktig svar: Frakoble spenning eller skille offer med isolerende gjenstand — uten å selv bli offer #2

Hva spørsmålet egentlig tester
Første handling ved bevisstløs person med hånd på live stikk er å fjerne spenningen fra situasjonen — frakoble anlegg, slå av hovedbryter eller skille offer med isolerende gjenstand — uten selv å bli offer nummer to. Å gripe offer direkte leder strøm gjennom redderens kropp. Ringing av medisinsk nød eller måling med multimeter kommer etter at spenning er borte og egen sikkerhet er ivaretatt.

Faglig forklaring
L4 sekvens starter alltid med egen sikkerhet og frigjøring fra spenning. Offer nummer to er klassisk eksamensstoff: redningsforsøk uten avspenning forverrer ulykken. Isolerende gjenstand betyr tre, plast, tørr klær — aldri metall. Frakobling er foretrukket når trygt tilgjengelig; fysisk skille brukes når bryter ikke nås raskt. Medisinsk hjelp og HLR følger etter spenning er eliminert.

Praktisk montørscenario
Montør finner eier bevisstløs i garasje med hånden på live stikkontakt. Spenning er fortsatt på. Riktig: rop om hjelp, slå av relevant kurs eller hovedbryter hvis trygt, eventuelt skyv bort med tørr trestokk — aldri ta direkte kontakt. Først når strømmen er borte: sjekk bevissthet og pust, ring 113, start HLR ved manglende normal pust.

⚠️ Typisk eksamensfelle
«Grip og dra bort» frister fordi det føles som raskest redning — det er den farligste feilen. «Ring 113 først» og «mål med multimeter» tester rekkefølge: medisinsk nød venter til spenning er borte (med unntak av at noen annen frakobler parallelt).

Hvorfor de andre alternativene er feil
• Grip eieren og dra ham bort — Direkte grep i offer som står i kontakt med spenning leder strøm gjennom redderen. Muskler kan låse grepet — du blir offer nummer to i stedet for å redde.
• Ring 113 før spenning er borte — Medisinsk nød er kritisk, men primært etter frigjøring fra spenning. Å ringe mens offer fortsatt er live løser ikke den umiddelbare dødsfaren og utsetter flere.
• Mål spenning med multimeter på stikk først — Multimetermåling på live stikk før frigjøring er feil prioritet og farlig tidssløsing. Spenning skal fjernes med bryter eller isolerende skille — ikke dokumenteres først.

Huskeregel
Live offer → frakoble eller skille med isolerende gjenstand før alt annet — aldri direkte grep.

Hvordan tenke på eksamen
• Hva kandidaten bør se etter: Scenario med bevisstløs person i kontakt med spenning. Spørsmålet spør uttrykkelig om «første» handling — ikke hele sekvensen.
• Ord som avslører riktig svar: «hånd på live», «spenning fortsatt på», «frakoble/skil», «offer nummer to» og «isolerende gjenstand».
• Distraktorer som ofte lurer: Direkte redning og «ring først» er hovedfeller. Multimeter som «profesjonell» steg avleder fra livreddende rekkefølge.
• Slik eliminerer du feil svar: Steg 1: Spenning på + kontakt → frigjøring først. Steg 2: Strikk grep og måling. Steg 3: Strikk 113 før spenning borte. Steg 4: Velg frakoble/skil trygt.

Teorikobling
Førstehjelp ved elulykker (verneutstyr-forstehjelp/forstehjelp-elulykker)
THEORY_VERNEUTSTYR_FORSTEHJELP_PHASE2.md § L4',
    metadata = '{"phase":2,"module_slug":"verneutstyr-forstehjelp","content_version":"1.0.1","explanation_version":"1.0.0","explanation_format":"micro_lesson","competence_ref":"K05","seed_key":"verneutstyr-forstehjelp/forstehjelp-elulykker/VF22","sort_in_lesson":1,"question_id":"VF22","micro_lesson":{"correct_answer":"Frakoble spenning eller skille offer med isolerende gjenstand — uten å selv bli offer #2","why_correct":"Første handling ved bevisstløs person med hånd på live stikk er å fjerne spenningen fra situasjonen — frakoble anlegg, slå av hovedbryter eller skille offer med isolerende gjenstand — uten selv å bli offer nummer to. Å gripe offer direkte leder strøm gjennom redderens kropp. Ringing av medisinsk nød eller måling med multimeter kommer etter at spenning er borte og egen sikkerhet er ivaretatt.","concept":"L4 sekvens starter alltid med egen sikkerhet og frigjøring fra spenning. Offer nummer to er klassisk eksamensstoff: redningsforsøk uten avspenning forverrer ulykken. Isolerende gjenstand betyr tre, plast, tørr klær — aldri metall. Frakobling er foretrukket når trygt tilgjengelig; fysisk skille brukes når bryter ikke nås raskt. Medisinsk hjelp og HLR følger etter spenning er eliminert.","practical":"Montør finner eier bevisstløs i garasje med hånden på live stikkontakt. Spenning er fortsatt på. Riktig: rop om hjelp, slå av relevant kurs eller hovedbryter hvis trygt, eventuelt skyv bort med tørr trestokk — aldri ta direkte kontakt. Først når strømmen er borte: sjekk bevissthet og pust, ring 113, start HLR ved manglende normal pust.","exam_trap":"«Grip og dra bort» frister fordi det føles som raskest redning — det er den farligste feilen. «Ring 113 først» og «mål med multimeter» tester rekkefølge: medisinsk nød venter til spenning er borte (med unntak av at noen annen frakobler parallelt).","wrong_section_title":"Hvorfor de andre alternativene er feil","wrong_options":[{"option_text":"Grip eieren og dra ham bort","reason":"Direkte grep i offer som står i kontakt med spenning leder strøm gjennom redderen. Muskler kan låse grepet — du blir offer nummer to i stedet for å redde."},{"option_text":"Ring 113 før spenning er borte","reason":"Medisinsk nød er kritisk, men primært etter frigjøring fra spenning. Å ringe mens offer fortsatt er live løser ikke den umiddelbare dødsfaren og utsetter flere."},{"option_text":"Mål spenning med multimeter på stikk først","reason":"Multimetermåling på live stikk før frigjøring er feil prioritet og farlig tidssløsing. Spenning skal fjernes med bryter eller isolerende skille — ikke dokumenteres først."}],"rule":"Live offer → frakoble eller skille med isolerende gjenstand før alt annet — aldri direkte grep.","exam_strategy":{"look_for":"Scenario med bevisstløs person i kontakt med spenning. Spørsmålet spør uttrykkelig om «første» handling — ikke hele sekvensen.","keywords":"«hånd på live», «spenning fortsatt på», «frakoble/skil», «offer nummer to» og «isolerende gjenstand».","traps":"Direkte redning og «ring først» er hovedfeller. Multimeter som «profesjonell» steg avleder fra livreddende rekkefølge.","elimination":"Steg 1: Spenning på + kontakt → frigjøring først. Steg 2: Strikk grep og måling. Steg 3: Strikk 113 før spenning borte. Steg 4: Velg frakoble/skil trygt."},"theory":{"lesson_slug":"verneutstyr-forstehjelp/forstehjelp-elulykker","lesson_title":"Førstehjelp ved elulykker","theory_ref":"THEORY_VERNEUTSTYR_FORSTEHJELP_PHASE2.md § L4","competence_ref":"K05"}}}'::jsonb,
    updated_at = NOW()
  WHERE q.metadata->>'seed_key' = 'verneutstyr-forstehjelp/forstehjelp-elulykker/VF22';

  GET DIAGNOSTICS updated_count = ROW_COUNT;
  total_updated := total_updated + updated_count;
  IF updated_count = 0 THEN
    RAISE WARNING 'No row updated for seed_key verneutstyr-forstehjelp/forstehjelp-elulykker/VF22 (VF22)';
  END IF;

  -- verneutstyr-forstehjelp/forstehjelp-elulykker/VF23
  UPDATE public.questions q
  SET
    explanation = 'Riktig svar: Ikke bruk metall — bruk isolerende gjenstand eller frakoble spenning

Hva spørsmålet egentlig tester
Metallstang leder strøm — den gjør deg til en del av strømveien hvis du skyver kollega løs fra live tavle. Riktig er å frakoble spenning ved bryter/vern eller bruke isolerende gjenstand (tre, plast, tørr klær) for å skille offer uten selv å bli offer nummer to. Vernesko beskytter mot støt gjennom føttene, ikke mot strøm gjennom hele kroppen via ledende redskap.

Faglig forklaring
Frigjøring uten avspenning krever materialforståelse: ledere (metall, vann, menneskekropp) vs. isolatorer. AC kan låse musklene — offer som «henger fast» i tavle er klassisk bilde. HLR mens offer står i spenning er livsfarlig for både offer og redder. Hell vann på live tavle øker lekkasistrøm og elektrofare — dobbelt feil.

Praktisk montørscenario
Kollega står fast med arm mot live buss i tavlerom. Du finner metallstang i bilen og tenker «rask løsning». Stopp: bruk hovedbryter/vern hvis trygt tilgjengelig, eller skyv med tørr treplanke. Etter spenning borte: bevissthet, pust, 113, HLR ved behov. Aldri metall, aldri vann på energi.

⚠️ Typisk eksamensfelle
«Metall er OK med vernesko» forveksler fotbeskyttelse med strømvei gjennom armer. «Start HLR med en gang» ignorerer at offer fortsatt er live. Vann som «kjøling» på tavle er absurd distraktor som tester panikk.

Hvorfor de andre alternativene er feil
• Metallstang er OK hvis du har vernesko — Vernesko reduserer ikke fare ved å holde en metallstang mot live deler — strøm går gjennom stang, arm og torso. Fotbeskyttelse erstatter ikke isolerende frigjøring eller avspenning.
• Start HLR mens han står i spenning — HLR krever at offer er fri fra spenning. Kompresjoner på person som fortsatt er koblet til strøm utsetter redderen for elektrisk kontakt og løser ikke grunnproblemet.
• Hell vann på tavlen — Vann på live tavle øker ledningsevne og kan gi jordfeil eller direkte sjokk. Det er verken frigjøring eller sikker avkjøling — ren fareøkning.

Huskeregel
Frigjøring: avspenning eller isolerende gjenstand — aldri metall, aldri vann på live anlegg.

Hvordan tenke på eksamen
• Hva kandidaten bør se etter: Scenario med «rask» metallstang mot live tavle. Tester materialvalg ved frigjøring og offer-nummer-to-prinsippet.
• Ord som avslører riktig svar: «metallstang», «live tavle», «isolerende gjenstand», «frakoble spenning» og «ikke metall».
• Distraktorer som ofte lurer: Vernesko + metall og «HLR først» er klassiske feil. Vann på tavle fanger uoppmerksomme.
• Slik eliminerer du feil svar: Steg 1: Metall mot live → alltid feil. Steg 2: Strikk HLR under spenning. Steg 3: Strikk vann. Steg 4: Velg isolator eller avspenning.

Teorikobling
Førstehjelp ved elulykker (verneutstyr-forstehjelp/forstehjelp-elulykker)
THEORY_VERNEUTSTYR_FORSTEHJELP_PHASE2.md § L4',
    metadata = '{"phase":2,"module_slug":"verneutstyr-forstehjelp","content_version":"1.0.1","explanation_version":"1.0.0","explanation_format":"micro_lesson","competence_ref":"K05","seed_key":"verneutstyr-forstehjelp/forstehjelp-elulykker/VF23","sort_in_lesson":2,"question_id":"VF23","micro_lesson":{"correct_answer":"Ikke bruk metall — bruk isolerende gjenstand eller frakoble spenning","why_correct":"Metallstang leder strøm — den gjør deg til en del av strømveien hvis du skyver kollega løs fra live tavle. Riktig er å frakoble spenning ved bryter/vern eller bruke isolerende gjenstand (tre, plast, tørr klær) for å skille offer uten selv å bli offer nummer to. Vernesko beskytter mot støt gjennom føttene, ikke mot strøm gjennom hele kroppen via ledende redskap.","concept":"Frigjøring uten avspenning krever materialforståelse: ledere (metall, vann, menneskekropp) vs. isolatorer. AC kan låse musklene — offer som «henger fast» i tavle er klassisk bilde. HLR mens offer står i spenning er livsfarlig for både offer og redder. Hell vann på live tavle øker lekkasistrøm og elektrofare — dobbelt feil.","practical":"Kollega står fast med arm mot live buss i tavlerom. Du finner metallstang i bilen og tenker «rask løsning». Stopp: bruk hovedbryter/vern hvis trygt tilgjengelig, eller skyv med tørr treplanke. Etter spenning borte: bevissthet, pust, 113, HLR ved behov. Aldri metall, aldri vann på energi.","exam_trap":"«Metall er OK med vernesko» forveksler fotbeskyttelse med strømvei gjennom armer. «Start HLR med en gang» ignorerer at offer fortsatt er live. Vann som «kjøling» på tavle er absurd distraktor som tester panikk.","wrong_section_title":"Hvorfor de andre alternativene er feil","wrong_options":[{"option_text":"Metallstang er OK hvis du har vernesko","reason":"Vernesko reduserer ikke fare ved å holde en metallstang mot live deler — strøm går gjennom stang, arm og torso. Fotbeskyttelse erstatter ikke isolerende frigjøring eller avspenning."},{"option_text":"Start HLR mens han står i spenning","reason":"HLR krever at offer er fri fra spenning. Kompresjoner på person som fortsatt er koblet til strøm utsetter redderen for elektrisk kontakt og løser ikke grunnproblemet."},{"option_text":"Hell vann på tavlen","reason":"Vann på live tavle øker ledningsevne og kan gi jordfeil eller direkte sjokk. Det er verken frigjøring eller sikker avkjøling — ren fareøkning."}],"rule":"Frigjøring: avspenning eller isolerende gjenstand — aldri metall, aldri vann på live anlegg.","exam_strategy":{"look_for":"Scenario med «rask» metallstang mot live tavle. Tester materialvalg ved frigjøring og offer-nummer-to-prinsippet.","keywords":"«metallstang», «live tavle», «isolerende gjenstand», «frakoble spenning» og «ikke metall».","traps":"Vernesko + metall og «HLR først» er klassiske feil. Vann på tavle fanger uoppmerksomme.","elimination":"Steg 1: Metall mot live → alltid feil. Steg 2: Strikk HLR under spenning. Steg 3: Strikk vann. Steg 4: Velg isolator eller avspenning."},"theory":{"lesson_slug":"verneutstyr-forstehjelp/forstehjelp-elulykker","lesson_title":"Førstehjelp ved elulykker","theory_ref":"THEORY_VERNEUTSTYR_FORSTEHJELP_PHASE2.md § L4","competence_ref":"K05"}}}'::jsonb,
    updated_at = NOW()
  WHERE q.metadata->>'seed_key' = 'verneutstyr-forstehjelp/forstehjelp-elulykker/VF23';

  GET DIAGNOSTICS updated_count = ROW_COUNT;
  total_updated := total_updated + updated_count;
  IF updated_count = 0 THEN
    RAISE WARNING 'No row updated for seed_key verneutstyr-forstehjelp/forstehjelp-elulykker/VF23 (VF23)';
  END IF;

  -- verneutstyr-forstehjelp/forstehjelp-elulykker/VF24
  UPDATE public.questions q
  SET
    explanation = 'Riktig svar: Feil rekkefølge — frigjør fra spenning først, unngå å bli offer #2

Hva spørsmålet egentlig tester
Medstudenten vil starte HLR mens kollega fortsatt er lammet i live tavle — det er feil rekkefølge. Frigjøring fra spenning må skje først for å unngå offer nummer to og fordi HLR ikke hjelper mens strøm fortsatt går gjennom kroppen. Unormal pust er alvorlig, men prioriteringen ved elulykke er: egen sikkerhet → frakoble/skil → deretter medisinsk nød og HLR.

Faglig forklaring
L4 skiller indikasjon for HLR (manglende normal pust etter spenning borte) fra forutsetningen (offer fri fra spenning). «HLR går foran alt» er feil tolkning — det gjelder etter elektrisk fare er eliminert. Venting passivt på ambulanse uten frigjøring lar offer utsettes for videre strømgjennomgang. 112 er distraktor ved medisinsk nød; 113 er riktig nummer i Norge.

Praktisk montørscenario
I tavlerom står kollega fast mot live klemme, pusten er uregelmessig. Medstudent begynner kompresjoner. Du stopper: frakoble kurs/vern eller skil med isolerende gjenstand først. Når strømmen er borte — sjekk pust, ring 113, start HLR hvis ingen normal pust. To personer: én frakobler, én forbereder medisinsk nød.

⚠️ Typisk eksamensfelle
«Han puster ikke — start HLR nå» uten å lese «lammet i tavle med spenning på». Eksamen tester om du ser elektrisk kontekst før generell førstehjelp. «Ring 112» og «vent på ambulanse» er rekkefølgefeil.

Hvorfor de andre alternativene er feil
• Riktig — HLR går foran alt — HLR er riktig ved manglende normal pust — men bare etter offer er frigjort fra spenning. Kompresjoner på live offer løser ikke strømgjennomgang og utsetter redderen.
• Ring 112 først — 112 er generelt nødnummer, ikke førstevalg ved medisinsk nød etter strømskade — 113 er mer direkte. Viktigere her: ringing erstatter ikke frigjøring mens spenning er på.
• Vent på ambulanse uten å gjøre noe — Passiv venting uten frigjøring lar strøm fortsette gjennom kroppen. Ambulanse kommer ikke raskt nok til å erstatte umiddelbar avspenning eller isolerende skille.

Huskeregel
Live offer → frigjør først — HLR og 113 kommer etter spenning er borte.

Hvordan tenke på eksamen
• Hva kandidaten bør se etter: Scenario der noen vil starte HLR mens offer fortsatt er i kontakt med spenning. Spørsmålet tester rekkefølge, ikke HLR-indikasjon alene.
• Ord som avslører riktig svar: «lammet i tavle», «spenning på», «frigjør først», «offer nummer to» og «feil rekkefølge».
• Distraktorer som ofte lurer: «HLR går foran alt» uten elektrisk kontekst er hovedfelle. 112 og passiv venting avleder fra frigjøring.
• Slik eliminerer du feil svar: Steg 1: Spenning + kontakt → ikke HLR ennå. Steg 2: Strikk «HLR foran alt». Steg 3: Strikk vente uten handling. Steg 4: Velg frigjøring først.

Teorikobling
Førstehjelp ved elulykker (verneutstyr-forstehjelp/forstehjelp-elulykker)
THEORY_VERNEUTSTYR_FORSTEHJELP_PHASE2.md § L4',
    metadata = '{"phase":2,"module_slug":"verneutstyr-forstehjelp","content_version":"1.0.1","explanation_version":"1.0.0","explanation_format":"micro_lesson","competence_ref":"K05","seed_key":"verneutstyr-forstehjelp/forstehjelp-elulykker/VF24","sort_in_lesson":3,"question_id":"VF24","micro_lesson":{"correct_answer":"Feil rekkefølge — frigjør fra spenning først, unngå å bli offer #2","why_correct":"Medstudenten vil starte HLR mens kollega fortsatt er lammet i live tavle — det er feil rekkefølge. Frigjøring fra spenning må skje først for å unngå offer nummer to og fordi HLR ikke hjelper mens strøm fortsatt går gjennom kroppen. Unormal pust er alvorlig, men prioriteringen ved elulykke er: egen sikkerhet → frakoble/skil → deretter medisinsk nød og HLR.","concept":"L4 skiller indikasjon for HLR (manglende normal pust etter spenning borte) fra forutsetningen (offer fri fra spenning). «HLR går foran alt» er feil tolkning — det gjelder etter elektrisk fare er eliminert. Venting passivt på ambulanse uten frigjøring lar offer utsettes for videre strømgjennomgang. 112 er distraktor ved medisinsk nød; 113 er riktig nummer i Norge.","practical":"I tavlerom står kollega fast mot live klemme, pusten er uregelmessig. Medstudent begynner kompresjoner. Du stopper: frakoble kurs/vern eller skil med isolerende gjenstand først. Når strømmen er borte — sjekk pust, ring 113, start HLR hvis ingen normal pust. To personer: én frakobler, én forbereder medisinsk nød.","exam_trap":"«Han puster ikke — start HLR nå» uten å lese «lammet i tavle med spenning på». Eksamen tester om du ser elektrisk kontekst før generell førstehjelp. «Ring 112» og «vent på ambulanse» er rekkefølgefeil.","wrong_section_title":"Hvorfor de andre alternativene er feil","wrong_options":[{"option_text":"Riktig — HLR går foran alt","reason":"HLR er riktig ved manglende normal pust — men bare etter offer er frigjort fra spenning. Kompresjoner på live offer løser ikke strømgjennomgang og utsetter redderen."},{"option_text":"Ring 112 først","reason":"112 er generelt nødnummer, ikke førstevalg ved medisinsk nød etter strømskade — 113 er mer direkte. Viktigere her: ringing erstatter ikke frigjøring mens spenning er på."},{"option_text":"Vent på ambulanse uten å gjøre noe","reason":"Passiv venting uten frigjøring lar strøm fortsette gjennom kroppen. Ambulanse kommer ikke raskt nok til å erstatte umiddelbar avspenning eller isolerende skille."}],"rule":"Live offer → frigjør først — HLR og 113 kommer etter spenning er borte.","exam_strategy":{"look_for":"Scenario der noen vil starte HLR mens offer fortsatt er i kontakt med spenning. Spørsmålet tester rekkefølge, ikke HLR-indikasjon alene.","keywords":"«lammet i tavle», «spenning på», «frigjør først», «offer nummer to» og «feil rekkefølge».","traps":"«HLR går foran alt» uten elektrisk kontekst er hovedfelle. 112 og passiv venting avleder fra frigjøring.","elimination":"Steg 1: Spenning + kontakt → ikke HLR ennå. Steg 2: Strikk «HLR foran alt». Steg 3: Strikk vente uten handling. Steg 4: Velg frigjøring først."},"theory":{"lesson_slug":"verneutstyr-forstehjelp/forstehjelp-elulykker","lesson_title":"Førstehjelp ved elulykker","theory_ref":"THEORY_VERNEUTSTYR_FORSTEHJELP_PHASE2.md § L4","competence_ref":"K05"}}}'::jsonb,
    updated_at = NOW()
  WHERE q.metadata->>'seed_key' = 'verneutstyr-forstehjelp/forstehjelp-elulykker/VF24';

  GET DIAGNOSTICS updated_count = ROW_COUNT;
  total_updated := total_updated + updated_count;
  IF updated_count = 0 THEN
    RAISE WARNING 'No row updated for seed_key verneutstyr-forstehjelp/forstehjelp-elulykker/VF24 (VF24)';
  END IF;

  -- verneutstyr-forstehjelp/forstehjelp-elulykker/VF25
  UPDATE public.questions q
  SET
    explanation = 'Riktig svar: 113 — medisinsk nødhjelp (112 er distraktor ved medisinsk nød)

Hva spørsmålet egentlig tester
Kollega er frigjort, bevisstløs, og strømmen er borte — da er primært riktig medisinsk nødnummer i Norge 113 (Akuttmedisin). 112 er generelt nødnummer som kan videresende, men ved strømskade og bevisstløshet er 113 mer direkte og er pensumfasit på ELE3030. Tilskueren som insisterer på 112 tester om kandidaten kjenner norsk nødnummer-hierarki ved medisinsk nød.

Faglig forklaring
Modulheader definerer nødnummer for quiz: 113 ved strømskade, bevisstløshet, manglende normal pust. 110 brukes ved brann — ikke som erstatning for medisinsk hjelp ved personskade. 112 passer ved politi/trafikk/kriminalitet — distraktor når stem er medisinsk. Arbeidstilsynet håndterer arbeidsulykke-rapportering, ikke akutt medisinsk nød.

Praktisk montørscenario
Etter frigjøring fra klemme ligger kollega bevisstløs på gulvet. Strøm er bekreftet av. Du ber kollega ringe 113 med sted, hendelse (mulig strømgjennomgang), og tilstand. Følg AMK-instruks — vurder HLR ved manglende normal pust. Ikke la tilskuer overbevise deg om 112 som «hovednummer» ved medisinsk krise.

⚠️ Typisk eksamensfelle
«112 er hovednødnummeret — tilskuer har rett» er bevisst distraktor. Kandidater som kun husker EU-standard 112 feiler norsk pensum. 110 og Arbeidstilsynet tester modulskille brann vs. medisin vs. rapportering.

Hvorfor de andre alternativene er feil
• 110 — brann — 110 er brannvesenets nummer — aktuelt ved ild etter lysbue, ikke primært ved bevisstløs person etter strømskade uten pågående brann.
• 112 — generelt nødnummer (tilskuer har rett) — 112 kan brukes i nød, men ved medisinsk nød etter strømskade er 113 mer direkte og er det ELE3030 forventer. «Generelt hovednummer» er distraktor i medisinsk kontekst.
• Arbeidstilsynet — Arbeidstilsynet mottar meldinger om alvorlige arbeidsulykker — det er arbeidsgivers/virksomhetens meldeplikt, ikke akutt nødnummer ved bevisstløs kollega.

Huskeregel
Medisinsk nød etter strømskade → 113. 112 er distraktor — 110 ved brann, ikke ved bevisstløshet alene.

Hvordan tenke på eksamen
• Hva kandidaten bør se etter: Scenario etter frigjøring med bevisstløs offer og tilskuer som foreslår 112. Tester norsk nødnummer ved medisinsk nød, ikke generell EU-kunnskap.
• Ord som avslører riktig svar: «113 medisinsk», «bevisstløs», «strøm borte», «112 distraktor» og «primært riktig medisinsk nødhjelp».
• Distraktorer som ofte lurer: 112 som «hovednummer» og tilskuer-autoritet er hovedfelle. 110 og Arbeidstilsynet tester feil fase (brann/rapportering vs. akutt medisin).
• Slik eliminerer du feil svar: Steg 1: Medisinsk nød + strømskade → 113. Steg 2: Strikk 112 og 110. Steg 3: Strikk Arbeidstilsynet som akutt. Steg 4: Velg 113.

Teorikobling
Førstehjelp ved elulykker (verneutstyr-forstehjelp/forstehjelp-elulykker)
THEORY_VERNEUTSTYR_FORSTEHJELP_PHASE2.md § L4',
    metadata = '{"phase":2,"module_slug":"verneutstyr-forstehjelp","content_version":"1.0.1","explanation_version":"1.0.0","explanation_format":"micro_lesson","competence_ref":"K05","seed_key":"verneutstyr-forstehjelp/forstehjelp-elulykker/VF25","sort_in_lesson":4,"question_id":"VF25","micro_lesson":{"correct_answer":"113 — medisinsk nødhjelp (112 er distraktor ved medisinsk nød)","why_correct":"Kollega er frigjort, bevisstløs, og strømmen er borte — da er primært riktig medisinsk nødnummer i Norge 113 (Akuttmedisin). 112 er generelt nødnummer som kan videresende, men ved strømskade og bevisstløshet er 113 mer direkte og er pensumfasit på ELE3030. Tilskueren som insisterer på 112 tester om kandidaten kjenner norsk nødnummer-hierarki ved medisinsk nød.","concept":"Modulheader definerer nødnummer for quiz: 113 ved strømskade, bevisstløshet, manglende normal pust. 110 brukes ved brann — ikke som erstatning for medisinsk hjelp ved personskade. 112 passer ved politi/trafikk/kriminalitet — distraktor når stem er medisinsk. Arbeidstilsynet håndterer arbeidsulykke-rapportering, ikke akutt medisinsk nød.","practical":"Etter frigjøring fra klemme ligger kollega bevisstløs på gulvet. Strøm er bekreftet av. Du ber kollega ringe 113 med sted, hendelse (mulig strømgjennomgang), og tilstand. Følg AMK-instruks — vurder HLR ved manglende normal pust. Ikke la tilskuer overbevise deg om 112 som «hovednummer» ved medisinsk krise.","exam_trap":"«112 er hovednødnummeret — tilskuer har rett» er bevisst distraktor. Kandidater som kun husker EU-standard 112 feiler norsk pensum. 110 og Arbeidstilsynet tester modulskille brann vs. medisin vs. rapportering.","wrong_section_title":"Hvorfor de andre alternativene er feil","wrong_options":[{"option_text":"110 — brann","reason":"110 er brannvesenets nummer — aktuelt ved ild etter lysbue, ikke primært ved bevisstløs person etter strømskade uten pågående brann."},{"option_text":"112 — generelt nødnummer (tilskuer har rett)","reason":"112 kan brukes i nød, men ved medisinsk nød etter strømskade er 113 mer direkte og er det ELE3030 forventer. «Generelt hovednummer» er distraktor i medisinsk kontekst."},{"option_text":"Arbeidstilsynet","reason":"Arbeidstilsynet mottar meldinger om alvorlige arbeidsulykker — det er arbeidsgivers/virksomhetens meldeplikt, ikke akutt nødnummer ved bevisstløs kollega."}],"rule":"Medisinsk nød etter strømskade → 113. 112 er distraktor — 110 ved brann, ikke ved bevisstløshet alene.","exam_strategy":{"look_for":"Scenario etter frigjøring med bevisstløs offer og tilskuer som foreslår 112. Tester norsk nødnummer ved medisinsk nød, ikke generell EU-kunnskap.","keywords":"«113 medisinsk», «bevisstløs», «strøm borte», «112 distraktor» og «primært riktig medisinsk nødhjelp».","traps":"112 som «hovednummer» og tilskuer-autoritet er hovedfelle. 110 og Arbeidstilsynet tester feil fase (brann/rapportering vs. akutt medisin).","elimination":"Steg 1: Medisinsk nød + strømskade → 113. Steg 2: Strikk 112 og 110. Steg 3: Strikk Arbeidstilsynet som akutt. Steg 4: Velg 113."},"theory":{"lesson_slug":"verneutstyr-forstehjelp/forstehjelp-elulykker","lesson_title":"Førstehjelp ved elulykker","theory_ref":"THEORY_VERNEUTSTYR_FORSTEHJELP_PHASE2.md § L4","competence_ref":"K05"}}}'::jsonb,
    updated_at = NOW()
  WHERE q.metadata->>'seed_key' = 'verneutstyr-forstehjelp/forstehjelp-elulykker/VF25';

  GET DIAGNOSTICS updated_count = ROW_COUNT;
  total_updated := total_updated + updated_count;
  IF updated_count = 0 THEN
    RAISE WARNING 'No row updated for seed_key verneutstyr-forstehjelp/forstehjelp-elulykker/VF25 (VF25)';
  END IF;

  -- verneutstyr-forstehjelp/forstehjelp-elulykker/VF26
  UPDATE public.questions q
  SET
    explanation = 'Riktig svar: Gi vann eller drikke til bevisstløs person

Hva spørsmålet egentlig tester
Montøren skal ikke gi vann eller drikke til bevisstløs person etter støt — det er faglig riktig «ikke gjør dette». Bevisstløse har nedsatt svelge- og hosterefleks; væske kan gi aspirasjon i luftveiene og forverre situasjonen. Sjekk av pust, følge 113/AMK-instruks og starte HLR ved manglende normal pust er riktige handlinger — spørsmålet spør hva som skal unngås.

Faglig forklaring
L4 definerer montørens førstehjelp på ELE3030-nivå: livreddende grep, ikke medisinsk behandling. Drikke til bevisstløs hører ikke hjemme — det er klassisk eksamensfelle som forveksles med «omsorg». Strømskade kan gi indre skade uten synlig sår; væske «lindrer ikke» elektrisk skade. Følg profesjonell nødmedisin via telefon.

Praktisk montørscenario
Kollega er bevisstløs etter støt, spenning av, 113 ringt. Noen vil gi vann «så han ikke dehydrerer». Stopp det: hold personen i sideleie hvis AMK sier det, overvåk pust, start HLR ved manglende normal pust. Ikke mat, ikke drikke, ikke medisiner — vent på helsepersonell.

⚠️ Typisk eksamensfelle
«Gi drikke når han våkner» eller «vann hjelper etter støt» frister med feil omsorg. Spørsmålet er negativt formulert («skal ikke») — les nøye. «Send hjem» er erstattet i v1.0.1 med drikke-fellen.

Hvorfor de andre alternativene er feil
• Sjekke om personen puster normalt — Sjekke om personen puster normalt er korrekt førstehjelp etter spenning er borte — det er ikke noe montøren skal unngå.
• Følge 113/AMK instruks — Følge 113/AMK-instruks er nettopp riktig — de vil veilede om sideleie, HLR og når ambulanse kommer.
• Starte HLR ved manglende normal pust — Starte HLR ved manglende normal pust er indisert etter frigjøring og nødanrop — det skal gjøres, ikke unngås.

Huskeregel
Bevisstløs etter støt: aldri gi drikke eller mat — sjekk pust, ring 113, HLR ved behov.

Hvordan tenke på eksamen
• Hva kandidaten bør se etter: Negativt spørsmål etter støt med spenning borte og 113 ringt. Tester hva som er forbudt, ikke hele sekvensen.
• Ord som avslører riktig svar: «ikke gjøre», «bevisstløs», «gi vann/drikke», «aspirasjon» og «følg 113».
• Distraktorer som ofte lurer: Feil omsorg med drikke er hovedfelle. Kandidater velger HLR eller pustesjekk fordi de høres «medisinske» ut — men de er riktige handlinger.
• Slik eliminerer du feil svar: Steg 1: Spørsmålet ber om «ikke». Steg 2: Strikk pust, 113, HLR — alle riktige. Steg 3: Velg drikke/vann som farlig feil.

Teorikobling
Førstehjelp ved elulykker (verneutstyr-forstehjelp/forstehjelp-elulykker)
THEORY_VERNEUTSTYR_FORSTEHJELP_PHASE2.md § L4',
    metadata = '{"phase":2,"module_slug":"verneutstyr-forstehjelp","content_version":"1.0.1","explanation_version":"1.0.0","explanation_format":"micro_lesson","competence_ref":"K05","seed_key":"verneutstyr-forstehjelp/forstehjelp-elulykker/VF26","sort_in_lesson":5,"question_id":"VF26","micro_lesson":{"correct_answer":"Gi vann eller drikke til bevisstløs person","why_correct":"Montøren skal ikke gi vann eller drikke til bevisstløs person etter støt — det er faglig riktig «ikke gjør dette». Bevisstløse har nedsatt svelge- og hosterefleks; væske kan gi aspirasjon i luftveiene og forverre situasjonen. Sjekk av pust, følge 113/AMK-instruks og starte HLR ved manglende normal pust er riktige handlinger — spørsmålet spør hva som skal unngås.","concept":"L4 definerer montørens førstehjelp på ELE3030-nivå: livreddende grep, ikke medisinsk behandling. Drikke til bevisstløs hører ikke hjemme — det er klassisk eksamensfelle som forveksles med «omsorg». Strømskade kan gi indre skade uten synlig sår; væske «lindrer ikke» elektrisk skade. Følg profesjonell nødmedisin via telefon.","practical":"Kollega er bevisstløs etter støt, spenning av, 113 ringt. Noen vil gi vann «så han ikke dehydrerer». Stopp det: hold personen i sideleie hvis AMK sier det, overvåk pust, start HLR ved manglende normal pust. Ikke mat, ikke drikke, ikke medisiner — vent på helsepersonell.","exam_trap":"«Gi drikke når han våkner» eller «vann hjelper etter støt» frister med feil omsorg. Spørsmålet er negativt formulert («skal ikke») — les nøye. «Send hjem» er erstattet i v1.0.1 med drikke-fellen.","wrong_section_title":"Hvorfor de andre alternativene er feil","wrong_options":[{"option_text":"Sjekke om personen puster normalt","reason":"Sjekke om personen puster normalt er korrekt førstehjelp etter spenning er borte — det er ikke noe montøren skal unngå."},{"option_text":"Følge 113/AMK instruks","reason":"Følge 113/AMK-instruks er nettopp riktig — de vil veilede om sideleie, HLR og når ambulanse kommer."},{"option_text":"Starte HLR ved manglende normal pust","reason":"Starte HLR ved manglende normal pust er indisert etter frigjøring og nødanrop — det skal gjøres, ikke unngås."}],"rule":"Bevisstløs etter støt: aldri gi drikke eller mat — sjekk pust, ring 113, HLR ved behov.","exam_strategy":{"look_for":"Negativt spørsmål etter støt med spenning borte og 113 ringt. Tester hva som er forbudt, ikke hele sekvensen.","keywords":"«ikke gjøre», «bevisstløs», «gi vann/drikke», «aspirasjon» og «følg 113».","traps":"Feil omsorg med drikke er hovedfelle. Kandidater velger HLR eller pustesjekk fordi de høres «medisinske» ut — men de er riktige handlinger.","elimination":"Steg 1: Spørsmålet ber om «ikke». Steg 2: Strikk pust, 113, HLR — alle riktige. Steg 3: Velg drikke/vann som farlig feil."},"theory":{"lesson_slug":"verneutstyr-forstehjelp/forstehjelp-elulykker","lesson_title":"Førstehjelp ved elulykker","theory_ref":"THEORY_VERNEUTSTYR_FORSTEHJELP_PHASE2.md § L4","competence_ref":"K05"}}}'::jsonb,
    updated_at = NOW()
  WHERE q.metadata->>'seed_key' = 'verneutstyr-forstehjelp/forstehjelp-elulykker/VF26';

  GET DIAGNOSTICS updated_count = ROW_COUNT;
  total_updated := total_updated + updated_count;
  IF updated_count = 0 THEN
    RAISE WARNING 'No row updated for seed_key verneutstyr-forstehjelp/forstehjelp-elulykker/VF26 (VF26)';
  END IF;

  -- verneutstyr-forstehjelp/forstehjelp-elulykker/VF27
  UPDATE public.questions q
  SET
    explanation = 'Riktig svar: Start HLR (brystkompresjoner) — følg 113/AMK instruks

Hva spørsmålet egentlig tester
Spenning er borte, offer bevisstløs uten normal pust, og 113 er ringt — neste steg er å starte HLR med brystkompresjoner og følge 113/AMK-instruks. Indikasjonen for HLR er manglende normal pust etter elektrisk fare er eliminert. Hands-only er pensumlinje; montøren skal ikke vente passivt eller drive med sekundære tiltak før livreddende kompresjoner.

Faglig forklaring
L4 rekkefølge: frigjøring → 113 → bevissthet/pust → HLR ved behov. Strømskade kan gi hjertestans uten synlig ytre skade. Drikke, blærepunktering og tavlemåling hører ikke til akutt fase. AMK kan veilede kompresjonstakt og sideleie parallelt — start HLR, ikke utsett.

Praktisk montørscenario
Etter frigjøring fra klemme puster ikke kollega normalt. Du har ringt 113 og fått «start kompresjoner». Legg offer på hardt underlag, sentrer hendene på brystet, komprimer rytmisk og følg instruks til ambulanse kommer. En kollega henter AED hvis tilgjengelig og rutine tillater.

⚠️ Typisk eksamensfelle
«Gi drikke» og «punkter blærer» er distraktorer fra brannskade eller feil omsorg. «Mål tavlespenning» er modulfeil — spenning er allerede bekreftet av. Kandidater som er redde for HLR velger passiv venting.

Hvorfor de andre alternativene er feil
• Gi drikke når han våkner — Drikke til bevisstløs er farlig og irrelevant i akutt fase — aspirasjonsfare og ingen effekt på hjertestans etter strømskade.
• Punkter blærer ved eventuelle brannsår først — Punktering av blærer ved brannskade er feil førstehjelp (infeksjon, smerte) — og er ikke prioritet når personen ikke puster normalt.
• Mål tavlespenning — Måling av tavlespenning etter bekreftet avspenning er tidssløsing og feil fokus — akutt prioritet er HLR og AMK-oppfølging.

Huskeregel
Spenning borte + ingen normal pust + 113 ringt → start HLR (brystkompresjoner).

Hvordan tenke på eksamen
• Hva kandidaten bør se etter: Scenario der alle forutsetninger for HLR er oppfylt: avspennet, bevisstløs, unormal pust, 113 kontaktet. Spør «neste steg».
• Ord som avslører riktig svar: «manglende normal pust», «start HLR», «brystkompresjoner», «113/AMK instruks» og «spenning borte».
• Distraktorer som ofte lurer: Drikke, blærer og multimeter er klassiske avledere. Passiv venting uten kompresjoner koster liv.
• Slik eliminerer du feil svar: Steg 1: Pustesvikt etter elulykke → HLR. Steg 2: Strikk drikke og blærer. Steg 3: Strikk måling. Steg 4: Velg kompresjoner.

Teorikobling
Førstehjelp ved elulykker (verneutstyr-forstehjelp/forstehjelp-elulykker)
THEORY_VERNEUTSTYR_FORSTEHJELP_PHASE2.md § L4',
    metadata = '{"phase":2,"module_slug":"verneutstyr-forstehjelp","content_version":"1.0.1","explanation_version":"1.0.0","explanation_format":"micro_lesson","competence_ref":"K08","seed_key":"verneutstyr-forstehjelp/forstehjelp-elulykker/VF27","sort_in_lesson":6,"question_id":"VF27","micro_lesson":{"correct_answer":"Start HLR (brystkompresjoner) — følg 113/AMK instruks","why_correct":"Spenning er borte, offer bevisstløs uten normal pust, og 113 er ringt — neste steg er å starte HLR med brystkompresjoner og følge 113/AMK-instruks. Indikasjonen for HLR er manglende normal pust etter elektrisk fare er eliminert. Hands-only er pensumlinje; montøren skal ikke vente passivt eller drive med sekundære tiltak før livreddende kompresjoner.","concept":"L4 rekkefølge: frigjøring → 113 → bevissthet/pust → HLR ved behov. Strømskade kan gi hjertestans uten synlig ytre skade. Drikke, blærepunktering og tavlemåling hører ikke til akutt fase. AMK kan veilede kompresjonstakt og sideleie parallelt — start HLR, ikke utsett.","practical":"Etter frigjøring fra klemme puster ikke kollega normalt. Du har ringt 113 og fått «start kompresjoner». Legg offer på hardt underlag, sentrer hendene på brystet, komprimer rytmisk og følg instruks til ambulanse kommer. En kollega henter AED hvis tilgjengelig og rutine tillater.","exam_trap":"«Gi drikke» og «punkter blærer» er distraktorer fra brannskade eller feil omsorg. «Mål tavlespenning» er modulfeil — spenning er allerede bekreftet av. Kandidater som er redde for HLR velger passiv venting.","wrong_section_title":"Hvorfor de andre alternativene er feil","wrong_options":[{"option_text":"Gi drikke når han våkner","reason":"Drikke til bevisstløs er farlig og irrelevant i akutt fase — aspirasjonsfare og ingen effekt på hjertestans etter strømskade."},{"option_text":"Punkter blærer ved eventuelle brannsår først","reason":"Punktering av blærer ved brannskade er feil førstehjelp (infeksjon, smerte) — og er ikke prioritet når personen ikke puster normalt."},{"option_text":"Mål tavlespenning","reason":"Måling av tavlespenning etter bekreftet avspenning er tidssløsing og feil fokus — akutt prioritet er HLR og AMK-oppfølging."}],"rule":"Spenning borte + ingen normal pust + 113 ringt → start HLR (brystkompresjoner).","exam_strategy":{"look_for":"Scenario der alle forutsetninger for HLR er oppfylt: avspennet, bevisstløs, unormal pust, 113 kontaktet. Spør «neste steg».","keywords":"«manglende normal pust», «start HLR», «brystkompresjoner», «113/AMK instruks» og «spenning borte».","traps":"Drikke, blærer og multimeter er klassiske avledere. Passiv venting uten kompresjoner koster liv.","elimination":"Steg 1: Pustesvikt etter elulykke → HLR. Steg 2: Strikk drikke og blærer. Steg 3: Strikk måling. Steg 4: Velg kompresjoner."},"theory":{"lesson_slug":"verneutstyr-forstehjelp/forstehjelp-elulykker","lesson_title":"Førstehjelp ved elulykker","theory_ref":"THEORY_VERNEUTSTYR_FORSTEHJELP_PHASE2.md § L4","competence_ref":"K08"}}}'::jsonb,
    updated_at = NOW()
  WHERE q.metadata->>'seed_key' = 'verneutstyr-forstehjelp/forstehjelp-elulykker/VF27';

  GET DIAGNOSTICS updated_count = ROW_COUNT;
  total_updated := total_updated + updated_count;
  IF updated_count = 0 THEN
    RAISE WARNING 'No row updated for seed_key verneutstyr-forstehjelp/forstehjelp-elulykker/VF27 (VF27)';
  END IF;

  -- verneutstyr-forstehjelp/forstehjelp-elulykker/VF28
  UPDATE public.questions q
  SET
    explanation = 'Riktig svar: En frakobler/skilr når trygt — en ringer 113/forbereder HLR når spenning er borte

Hva spørsmålet egentlig tester
To montører ved bevisstløs person i tavlerom med mulig spenning bør dele roller: én frakobler eller skiller når det er trygt, én ringer 113 og forbereder HLR når spenning er borte. Begge må ikke gripe offer samtidig — det øker risiko for dobbelt offer. Parallell innsats sparer tid uten å ofre sikkerhet.

Faglig forklaring
Teamarbeid ved elulykke følger prioritering: eliminer elektrisk fare først, deretter medisinsk nød. Én person kan frakoble hovedbryter mens den andre holder seg klart til 113 og AED. Multimetermåling og «ring formann» erstatter ikke frigjøring. To som ringer 113 uten avspenning lar spenning stå på.

Praktisk montørscenario
Dere finner bevisstløs person med arm mot åpen tavle. Montør 1: «Jeg slår av hovedbryter og verifiserer» — Montør 2: «Jeg ringer 113 og henter førstehjelps/AED». Etter spenning borte: felles vurdering av pust, HLR om nødvendig, overvåking til ambulanse.

⚠️ Typisk eksamensfelle
«Begge griper personen» dupliserer offer-nummer-to-risiko. «Begge ringer 113» uten frakobler er ineffektivt og farlig. Multimeter + formann er «profesjonelle» distraktorer som utsetter frigjøring.

Hvorfor de andre alternativene er feil
• Begge griper personen — At begge griper offer samtidig dobler risiko for strømgjennomgang — ingen dedikert frakobler, begge kan bli offer nummer to.
• Begge ringer 113 — ingen frakobler — To personer som bare ringer medisinsk nød uten å fjerne spenning lar offer fortsette i live klemme — feil rollefordeling.
• En måler multimeter — en ringer formann — Multimetermåling og formann er feil prioritet ved bevisstløs i mulig live tavle — frigjøring og 113 kommer først.

Huskeregel
To på stedet: én frakobler/skilr trygt — én 113 og HLR når spenning er borte.

Hvordan tenke på eksamen
• Hva kandidaten bør se etter: Scenario med to montører og bevisstløs i tavlerom med mulig spenning. Tester rollefordeling, ikke enkeltpersons sekvens.
• Ord som avslører riktig svar: «to montører», «rollefordeling», «én frakobler», «én ringer 113» og «mulig spenning».
• Distraktorer som ofte lurer: Begge griper og begge ringer uten avspenning er hovedfeller. Formann/multimeter avleder fra akutt.
• Slik eliminerer du feil svar: Steg 1: Trengs avspenning + medisinsk nød → del roller. Steg 2: Strikk dobbelt grep. Steg 3: Strikk dobbelt 113 uten frakobler. Steg 4: Velg delt ansvar.

Teorikobling
Førstehjelp ved elulykker (verneutstyr-forstehjelp/forstehjelp-elulykker)
THEORY_VERNEUTSTYR_FORSTEHJELP_PHASE2.md § L4',
    metadata = '{"phase":2,"module_slug":"verneutstyr-forstehjelp","content_version":"1.0.1","explanation_version":"1.0.0","explanation_format":"micro_lesson","competence_ref":"K08","seed_key":"verneutstyr-forstehjelp/forstehjelp-elulykker/VF28","sort_in_lesson":7,"question_id":"VF28","micro_lesson":{"correct_answer":"En frakobler/skilr når trygt — en ringer 113/forbereder HLR når spenning er borte","why_correct":"To montører ved bevisstløs person i tavlerom med mulig spenning bør dele roller: én frakobler eller skiller når det er trygt, én ringer 113 og forbereder HLR når spenning er borte. Begge må ikke gripe offer samtidig — det øker risiko for dobbelt offer. Parallell innsats sparer tid uten å ofre sikkerhet.","concept":"Teamarbeid ved elulykke følger prioritering: eliminer elektrisk fare først, deretter medisinsk nød. Én person kan frakoble hovedbryter mens den andre holder seg klart til 113 og AED. Multimetermåling og «ring formann» erstatter ikke frigjøring. To som ringer 113 uten avspenning lar spenning stå på.","practical":"Dere finner bevisstløs person med arm mot åpen tavle. Montør 1: «Jeg slår av hovedbryter og verifiserer» — Montør 2: «Jeg ringer 113 og henter førstehjelps/AED». Etter spenning borte: felles vurdering av pust, HLR om nødvendig, overvåking til ambulanse.","exam_trap":"«Begge griper personen» dupliserer offer-nummer-to-risiko. «Begge ringer 113» uten frakobler er ineffektivt og farlig. Multimeter + formann er «profesjonelle» distraktorer som utsetter frigjøring.","wrong_section_title":"Hvorfor de andre alternativene er feil","wrong_options":[{"option_text":"Begge griper personen","reason":"At begge griper offer samtidig dobler risiko for strømgjennomgang — ingen dedikert frakobler, begge kan bli offer nummer to."},{"option_text":"Begge ringer 113 — ingen frakobler","reason":"To personer som bare ringer medisinsk nød uten å fjerne spenning lar offer fortsette i live klemme — feil rollefordeling."},{"option_text":"En måler multimeter — en ringer formann","reason":"Multimetermåling og formann er feil prioritet ved bevisstløs i mulig live tavle — frigjøring og 113 kommer først."}],"rule":"To på stedet: én frakobler/skilr trygt — én 113 og HLR når spenning er borte.","exam_strategy":{"look_for":"Scenario med to montører og bevisstløs i tavlerom med mulig spenning. Tester rollefordeling, ikke enkeltpersons sekvens.","keywords":"«to montører», «rollefordeling», «én frakobler», «én ringer 113» og «mulig spenning».","traps":"Begge griper og begge ringer uten avspenning er hovedfeller. Formann/multimeter avleder fra akutt.","elimination":"Steg 1: Trengs avspenning + medisinsk nød → del roller. Steg 2: Strikk dobbelt grep. Steg 3: Strikk dobbelt 113 uten frakobler. Steg 4: Velg delt ansvar."},"theory":{"lesson_slug":"verneutstyr-forstehjelp/forstehjelp-elulykker","lesson_title":"Førstehjelp ved elulykker","theory_ref":"THEORY_VERNEUTSTYR_FORSTEHJELP_PHASE2.md § L4","competence_ref":"K08"}}}'::jsonb,
    updated_at = NOW()
  WHERE q.metadata->>'seed_key' = 'verneutstyr-forstehjelp/forstehjelp-elulykker/VF28';

  GET DIAGNOSTICS updated_count = ROW_COUNT;
  total_updated := total_updated + updated_count;
  IF updated_count = 0 THEN
    RAISE WARNING 'No row updated for seed_key verneutstyr-forstehjelp/forstehjelp-elulykker/VF28 (VF28)';
  END IF;

  -- verneutstyr-forstehjelp/beredskap-varsling/VF29
  UPDATE public.questions q
  SET
    explanation = 'Riktig svar: Melde hendelsen skriftlig nå med dato/fakta — near miss har læringsverdi selv om forsinket

Hva spørsmålet egentlig tester
Near miss med live arbeid uten LOTO forrige uke skal meldes skriftlig nå — med dato, fakta og involverte — selv om logging er forsinket. Hendelser uten skade har høy læringsverdi for å hindre neste ulykke. Formanns «muntlig ordner vi» bryter med internkontroll og K08: dokumentasjon muliggjør tiltak som LOTO-opplæring og prosessendring.

Faglig forklaring
L5 skiller near miss (ingen skade, men fare var til stede) fra ulykke med skade. Forsinket logging er bedre enn ingen logging — «for sent» er distraktor. § 14 FEL gjelder anleggsmelding, ikke intern near miss. Bytte vern i tavle uten rotårsesanalyse fjerner ikke at live arbeid skjedde uten LOTO.

Praktisk montørscenario
Under HMS-gjennomgang innser montør at kollega jobbet live uten LOTO i forrige uke — ingen ble skadet. Formann vil «ta det muntlig i neste møte». Montøren fyller ut avviksskjema: dato, hva skjedde, hvem, tiltak (LOTO-brudd, opplæring). Eskalerer til verneombud ved behov.

⚠️ Typisk eksamensfelle
«For sent — teller ikke» og «ingen skade» brukes for å unngå papirarbeid. Skilt fra VF37 (aktiv near miss) — her er det **forsinket** logging ved HMS-gjennomgang. § 14 og «bytt vern» er modulfeil.

Hvorfor de andre alternativene er feil
• For sent — hendelser uten skade teller ikke — Near miss uten skade skal dokumenteres nettopp fordi alvorlig ulykke ble unngått — «teller ikke» er feil forståelse av læringsverdi.
• Meld § 14 FEL til DSB — § 14 FEL er melding om elektrisk anlegg ved etablering/endring — ikke erstatning for intern HMS-logging av arbeidsmetodebrudd.
• Bytt vern i tavlen — da er risikoen borte — Bytte vern adresserer ikke at live arbeid uten LOTO skjedde — rotårsak er prosess, ikke komponentvalg alene.

Huskeregel
Near miss → logg skriftlig (dato, fakta, tiltak) — også forsinket. Muntlig alene holder ikke.

Hvordan tenke på eksamen
• Hva kandidaten bør se etter: HMS-gjennomgang avslører ulogget near miss (live uten LOTO, ingen skade). Tester forsinket dokumentasjon vs. bagatellisering.
• Ord som avslører riktig svar: «near miss», «aldri logget», «skriftlig nå», «læringsverdi» og «forsinket».
• Distraktorer som ofte lurer: «Ingen skade» og «for sent» er hovedfeller. § 14 og vernbytte avleder fra HMS-prosess.
• Slik eliminerer du feil svar: Steg 1: Near miss → dokumenter. Steg 2: Strikk «teller ikke» og «for sent». Steg 3: Strikk § 14 og vern. Steg 4: Velg skriftlig melding.

Teorikobling
Beredskap, varsling og rapportering (verneutstyr-forstehjelp/beredskap-varsling)
THEORY_VERNEUTSTYR_FORSTEHJELP_PHASE2.md § L5',
    metadata = '{"phase":2,"module_slug":"verneutstyr-forstehjelp","content_version":"1.0.1","explanation_version":"1.0.0","explanation_format":"micro_lesson","competence_ref":"K08","seed_key":"verneutstyr-forstehjelp/beredskap-varsling/VF29","sort_in_lesson":1,"question_id":"VF29","micro_lesson":{"correct_answer":"Melde hendelsen skriftlig nå med dato/fakta — near miss har læringsverdi selv om forsinket","why_correct":"Near miss med live arbeid uten LOTO forrige uke skal meldes skriftlig nå — med dato, fakta og involverte — selv om logging er forsinket. Hendelser uten skade har høy læringsverdi for å hindre neste ulykke. Formanns «muntlig ordner vi» bryter med internkontroll og K08: dokumentasjon muliggjør tiltak som LOTO-opplæring og prosessendring.","concept":"L5 skiller near miss (ingen skade, men fare var til stede) fra ulykke med skade. Forsinket logging er bedre enn ingen logging — «for sent» er distraktor. § 14 FEL gjelder anleggsmelding, ikke intern near miss. Bytte vern i tavle uten rotårsesanalyse fjerner ikke at live arbeid skjedde uten LOTO.","practical":"Under HMS-gjennomgang innser montør at kollega jobbet live uten LOTO i forrige uke — ingen ble skadet. Formann vil «ta det muntlig i neste møte». Montøren fyller ut avviksskjema: dato, hva skjedde, hvem, tiltak (LOTO-brudd, opplæring). Eskalerer til verneombud ved behov.","exam_trap":"«For sent — teller ikke» og «ingen skade» brukes for å unngå papirarbeid. Skilt fra VF37 (aktiv near miss) — her er det **forsinket** logging ved HMS-gjennomgang. § 14 og «bytt vern» er modulfeil.","wrong_section_title":"Hvorfor de andre alternativene er feil","wrong_options":[{"option_text":"For sent — hendelser uten skade teller ikke","reason":"Near miss uten skade skal dokumenteres nettopp fordi alvorlig ulykke ble unngått — «teller ikke» er feil forståelse av læringsverdi."},{"option_text":"Meld § 14 FEL til DSB","reason":"§ 14 FEL er melding om elektrisk anlegg ved etablering/endring — ikke erstatning for intern HMS-logging av arbeidsmetodebrudd."},{"option_text":"Bytt vern i tavlen — da er risikoen borte","reason":"Bytte vern adresserer ikke at live arbeid uten LOTO skjedde — rotårsak er prosess, ikke komponentvalg alene."}],"rule":"Near miss → logg skriftlig (dato, fakta, tiltak) — også forsinket. Muntlig alene holder ikke.","exam_strategy":{"look_for":"HMS-gjennomgang avslører ulogget near miss (live uten LOTO, ingen skade). Tester forsinket dokumentasjon vs. bagatellisering.","keywords":"«near miss», «aldri logget», «skriftlig nå», «læringsverdi» og «forsinket».","traps":"«Ingen skade» og «for sent» er hovedfeller. § 14 og vernbytte avleder fra HMS-prosess.","elimination":"Steg 1: Near miss → dokumenter. Steg 2: Strikk «teller ikke» og «for sent». Steg 3: Strikk § 14 og vern. Steg 4: Velg skriftlig melding."},"theory":{"lesson_slug":"verneutstyr-forstehjelp/beredskap-varsling","lesson_title":"Beredskap, varsling og rapportering","theory_ref":"THEORY_VERNEUTSTYR_FORSTEHJELP_PHASE2.md § L5","competence_ref":"K08"}}}'::jsonb,
    updated_at = NOW()
  WHERE q.metadata->>'seed_key' = 'verneutstyr-forstehjelp/beredskap-varsling/VF29';

  GET DIAGNOSTICS updated_count = ROW_COUNT;
  total_updated := total_updated + updated_count;
  IF updated_count = 0 THEN
    RAISE WARNING 'No row updated for seed_key verneutstyr-forstehjelp/beredskap-varsling/VF29 (VF29)';
  END IF;

  -- verneutstyr-forstehjelp/beredskap-varsling/VF30
  UPDATE public.questions q
  SET
    explanation = 'Riktig svar: Det er normalt arbeidsgivers meldeplikt — montøren ringer 113 ved liv og varsler internt

Hva spørsmålet egentlig tester
Ved alvorlig arbeidsulykke med strømskade er det normalt arbeidsgivers meldeplikt overfor Arbeidstilsynet — ikke montørens første eksterne kontakt. Montøren ringer 113 ved liv og helse, varsler internt (leder, verneombud), sikrer område og dokumenterer. Å ringe Arbeidstilsynet før 113 eller som første handling forveksler akutt medisin med tilsynsmelding.

Faglig forklaring
L5 skiller akutt fase (113, HLR, sikring) fra rapporteringsfase (intern logg, arbeidsgivers melding til tilsyn ved alvorlig ulykke). Verneombud skal varsles internt, men erstatter ikke 113 ved bevisstløs kollega. Byggeier har ikke generell plikt som første ekstern kontakt til Arbeidstilsynet ved elektroarbeidsulykke.

Praktisk montørscenario
Kollega bevisstløs etter strømskade på byggplass. Du: frigjør hvis nødvendig, ring 113, start HLR ved behov, sikre tavle/område, varsle formann og verneombud. Arbeidsgiver melder senere til Arbeidstilsynet etter rutine — montøren medvirker med fakta, ringer ikke tilsynet først.

⚠️ Typisk eksamensfelle
«Montør ringer Arbeidstilsynet umiddelbart» og «verneombud alltid først» forveksler roller. Spørsmålet er «første ekstern kontakt» til Arbeidstilsynet — svaret er at det er arbeidsgivers oppgave; montørens akutt eksterne er 113.

Hvorfor de andre alternativene er feil
• Montøren umiddelbart — før 113 — Montør som ringer Arbeidstilsynet før 113 ved bevisstløs kollega forsinker livreddende hjelp — feil prioritet og feil aktør for tilsynsmelding.
• Verneombudet alltid først — Verneombud skal involveres internt, men ved livstruende situasjon er medisinsk nød og frigjøring først — ikke tilsyn som første ekstern kontakt.
• Eier av bygget — Byggeier/eier har ikke automatisk plikt som første ekstern melder til Arbeidstilsynet ved arbeidsulykke på bygg — det ligger på arbeidsgiver/entreprenør.

Huskeregel
Liv i fare → 113 og intern varsling. Arbeidstilsynet → arbeidsgivers meldeplikt, ikke montørens første eksterne.

Hvordan tenke på eksamen
• Hva kandidaten bør se etter: Alvorlig strømskade med bevisstløs kollega — hvem ringer Arbeidstilsynet som første ekstern? Tester rollefordeling akutt vs. tilsyn.
• Ord som avslører riktig svar: «arbeidsgivers meldeplikt», «montør ringer 113», «første ekstern kontakt» og «alvorlig arbeidsulykke».
• Distraktorer som ofte lurer: Montør/VO som første til tilsyn og «113 etter tilsyn» er hovedfeller. Eier som melder avleder.
• Slik eliminerer du feil svar: Steg 1: Akutt vs. tilsyn — skill dem. Steg 2: Strikk montør/VO til tilsyn først. Steg 3: Strikk eier. Steg 4: Velg arbeidsgiver + montør ringer 113.

Teorikobling
Beredskap, varsling og rapportering (verneutstyr-forstehjelp/beredskap-varsling)
THEORY_VERNEUTSTYR_FORSTEHJELP_PHASE2.md § L5',
    metadata = '{"phase":2,"module_slug":"verneutstyr-forstehjelp","content_version":"1.0.1","explanation_version":"1.0.0","explanation_format":"micro_lesson","competence_ref":"K08","seed_key":"verneutstyr-forstehjelp/beredskap-varsling/VF30","sort_in_lesson":2,"question_id":"VF30","micro_lesson":{"correct_answer":"Det er normalt arbeidsgivers meldeplikt — montøren ringer 113 ved liv og varsler internt","why_correct":"Ved alvorlig arbeidsulykke med strømskade er det normalt arbeidsgivers meldeplikt overfor Arbeidstilsynet — ikke montørens første eksterne kontakt. Montøren ringer 113 ved liv og helse, varsler internt (leder, verneombud), sikrer område og dokumenterer. Å ringe Arbeidstilsynet før 113 eller som første handling forveksler akutt medisin med tilsynsmelding.","concept":"L5 skiller akutt fase (113, HLR, sikring) fra rapporteringsfase (intern logg, arbeidsgivers melding til tilsyn ved alvorlig ulykke). Verneombud skal varsles internt, men erstatter ikke 113 ved bevisstløs kollega. Byggeier har ikke generell plikt som første ekstern kontakt til Arbeidstilsynet ved elektroarbeidsulykke.","practical":"Kollega bevisstløs etter strømskade på byggplass. Du: frigjør hvis nødvendig, ring 113, start HLR ved behov, sikre tavle/område, varsle formann og verneombud. Arbeidsgiver melder senere til Arbeidstilsynet etter rutine — montøren medvirker med fakta, ringer ikke tilsynet først.","exam_trap":"«Montør ringer Arbeidstilsynet umiddelbart» og «verneombud alltid først» forveksler roller. Spørsmålet er «første ekstern kontakt» til Arbeidstilsynet — svaret er at det er arbeidsgivers oppgave; montørens akutt eksterne er 113.","wrong_section_title":"Hvorfor de andre alternativene er feil","wrong_options":[{"option_text":"Montøren umiddelbart — før 113","reason":"Montør som ringer Arbeidstilsynet før 113 ved bevisstløs kollega forsinker livreddende hjelp — feil prioritet og feil aktør for tilsynsmelding."},{"option_text":"Verneombudet alltid først","reason":"Verneombud skal involveres internt, men ved livstruende situasjon er medisinsk nød og frigjøring først — ikke tilsyn som første ekstern kontakt."},{"option_text":"Eier av bygget","reason":"Byggeier/eier har ikke automatisk plikt som første ekstern melder til Arbeidstilsynet ved arbeidsulykke på bygg — det ligger på arbeidsgiver/entreprenør."}],"rule":"Liv i fare → 113 og intern varsling. Arbeidstilsynet → arbeidsgivers meldeplikt, ikke montørens første eksterne.","exam_strategy":{"look_for":"Alvorlig strømskade med bevisstløs kollega — hvem ringer Arbeidstilsynet som første ekstern? Tester rollefordeling akutt vs. tilsyn.","keywords":"«arbeidsgivers meldeplikt», «montør ringer 113», «første ekstern kontakt» og «alvorlig arbeidsulykke».","traps":"Montør/VO som første til tilsyn og «113 etter tilsyn» er hovedfeller. Eier som melder avleder.","elimination":"Steg 1: Akutt vs. tilsyn — skill dem. Steg 2: Strikk montør/VO til tilsyn først. Steg 3: Strikk eier. Steg 4: Velg arbeidsgiver + montør ringer 113."},"theory":{"lesson_slug":"verneutstyr-forstehjelp/beredskap-varsling","lesson_title":"Beredskap, varsling og rapportering","theory_ref":"THEORY_VERNEUTSTYR_FORSTEHJELP_PHASE2.md § L5","competence_ref":"K08"}}}'::jsonb,
    updated_at = NOW()
  WHERE q.metadata->>'seed_key' = 'verneutstyr-forstehjelp/beredskap-varsling/VF30';

  GET DIAGNOSTICS updated_count = ROW_COUNT;
  total_updated := total_updated + updated_count;
  IF updated_count = 0 THEN
    RAISE WARNING 'No row updated for seed_key verneutstyr-forstehjelp/beredskap-varsling/VF30 (VF30)';
  END IF;

  -- verneutstyr-forstehjelp/beredskap-varsling/VF31
  UPDATE public.questions q
  SET
    explanation = 'Riktig svar: § 14 = **melding om anlegg** ved etablering/endring — **ikke** erstatning for ulykkes-/HMS-rapportering

Hva spørsmålet egentlig tester
§ 14 FEL gjelder melding om elektrisk anlegg ved etablering, endring eller tilsvarende — ikke erstatning for ulykkes- og HMS-rapportering etter elektroskade. Formann som vil «melde § 14 i morgen» som oppfølging av personskade forveksler FEL-dokumentasjon med intern hendelseslogg og eventuell tilsynsmelding via arbeidsgiver.

Faglig forklaring
Modulgrense: `fel-generelt` eier § 9–§ 14; `verneutstyr-forstehjelp` tester at montøren ikke bruker § 14 som universal-løsning. § 14 erstatter ikke 113. Near miss har eget skjema — ikke § 14. § 12-signering ved hver stikk er feil forståelse av ansvarsdokument.

Praktisk montørscenario
Etter elektroskade foreslår formann § 14-melding til DSB som eneste oppfølging. Montøren forklarer: intern ulykkesrapport fylles ut nå, 113/lege vurdering etter behov, arbeidsgiver vurderer melding til Arbeidstilsynet — § 14 brukes ved anleggsendring, ikke som skadejournal.

⚠️ Typisk eksamensfelle
«§ 14 løser alt etter ulykke» er bevisst distraktor i L5/L6. Kandidater som har hørt «§ 14» i FEL-kontekst velger feil modul. «§ 14 erstatter 113» og «near miss-skjema» er absurde utvidelser.

Hvorfor de andre alternativene er feil
• § 14 erstatter 113 — § 14 har ingenting med å erstatte medisinsk nød — 113 ved bevisstløshet og strømskade er uavhengig av FEL-melding.
• § 14 = near miss-skjema — Near miss dokumenteres internt i HMS-system — § 14 er anleggsmelding, ikke avviksskjema for arbeidsmetode.
• § 14 signeres av montør ved hver stikk — § 12-signering ved hver stikkontakt er feil — § 12 gjelder ansvar ved arbeid på anlegg, ikke per koblingspunkt som rutinepapir.

Huskeregel
§ 14 = anleggsmelding — ikke ulykkesrapport, ikke near miss, ikke 113-erstatning.

Hvordan tenke på eksamen
• Hva kandidaten bør se etter: Formann foreslår § 14 etter elektroskade. Tester FEL vs. HMS/ulykkesoppfølging — modulskille.
• Ord som avslører riktig svar: «§ 14 FEL», «melding om anlegg», «ikke ulykkesrapport», «etablering/endring».
• Distraktorer som ofte lurer: § 14 som universal papir og «erstatter 113» frister. Near miss og § 12 per stikk er nabo-feil.
• Slik eliminerer du feil svar: Steg 1: Personskade → intern HMS, ikke § 14. Steg 2: Strikk 113-erstatning og near miss. Steg 3: Strikk § 12 per stikk. Steg 4: Velg anleggsmelding-definisjon.

Teorikobling
Beredskap, varsling og rapportering (verneutstyr-forstehjelp/beredskap-varsling)
THEORY_VERNEUTSTYR_FORSTEHJELP_PHASE2.md § L5',
    metadata = '{"phase":2,"module_slug":"verneutstyr-forstehjelp","content_version":"1.0.1","explanation_version":"1.0.0","explanation_format":"micro_lesson","competence_ref":"K08","seed_key":"verneutstyr-forstehjelp/beredskap-varsling/VF31","sort_in_lesson":3,"question_id":"VF31","micro_lesson":{"correct_answer":"§ 14 = **melding om anlegg** ved etablering/endring — **ikke** erstatning for ulykkes-/HMS-rapportering","why_correct":"§ 14 FEL gjelder melding om elektrisk anlegg ved etablering, endring eller tilsvarende — ikke erstatning for ulykkes- og HMS-rapportering etter elektroskade. Formann som vil «melde § 14 i morgen» som oppfølging av personskade forveksler FEL-dokumentasjon med intern hendelseslogg og eventuell tilsynsmelding via arbeidsgiver.","concept":"Modulgrense: `fel-generelt` eier § 9–§ 14; `verneutstyr-forstehjelp` tester at montøren ikke bruker § 14 som universal-løsning. § 14 erstatter ikke 113. Near miss har eget skjema — ikke § 14. § 12-signering ved hver stikk er feil forståelse av ansvarsdokument.","practical":"Etter elektroskade foreslår formann § 14-melding til DSB som eneste oppfølging. Montøren forklarer: intern ulykkesrapport fylles ut nå, 113/lege vurdering etter behov, arbeidsgiver vurderer melding til Arbeidstilsynet — § 14 brukes ved anleggsendring, ikke som skadejournal.","exam_trap":"«§ 14 løser alt etter ulykke» er bevisst distraktor i L5/L6. Kandidater som har hørt «§ 14» i FEL-kontekst velger feil modul. «§ 14 erstatter 113» og «near miss-skjema» er absurde utvidelser.","wrong_section_title":"Hvorfor de andre alternativene er feil","wrong_options":[{"option_text":"§ 14 erstatter 113","reason":"§ 14 har ingenting med å erstatte medisinsk nød — 113 ved bevisstløshet og strømskade er uavhengig av FEL-melding."},{"option_text":"§ 14 = near miss-skjema","reason":"Near miss dokumenteres internt i HMS-system — § 14 er anleggsmelding, ikke avviksskjema for arbeidsmetode."},{"option_text":"§ 14 signeres av montør ved hver stikk","reason":"§ 12-signering ved hver stikkontakt er feil — § 12 gjelder ansvar ved arbeid på anlegg, ikke per koblingspunkt som rutinepapir."}],"rule":"§ 14 = anleggsmelding — ikke ulykkesrapport, ikke near miss, ikke 113-erstatning.","exam_strategy":{"look_for":"Formann foreslår § 14 etter elektroskade. Tester FEL vs. HMS/ulykkesoppfølging — modulskille.","keywords":"«§ 14 FEL», «melding om anlegg», «ikke ulykkesrapport», «etablering/endring».","traps":"§ 14 som universal papir og «erstatter 113» frister. Near miss og § 12 per stikk er nabo-feil.","elimination":"Steg 1: Personskade → intern HMS, ikke § 14. Steg 2: Strikk 113-erstatning og near miss. Steg 3: Strikk § 12 per stikk. Steg 4: Velg anleggsmelding-definisjon."},"theory":{"lesson_slug":"verneutstyr-forstehjelp/beredskap-varsling","lesson_title":"Beredskap, varsling og rapportering","theory_ref":"THEORY_VERNEUTSTYR_FORSTEHJELP_PHASE2.md § L5","competence_ref":"K08"}}}'::jsonb,
    updated_at = NOW()
  WHERE q.metadata->>'seed_key' = 'verneutstyr-forstehjelp/beredskap-varsling/VF31';

  GET DIAGNOSTICS updated_count = ROW_COUNT;
  total_updated := total_updated + updated_count;
  IF updated_count = 0 THEN
    RAISE WARNING 'No row updated for seed_key verneutstyr-forstehjelp/beredskap-varsling/VF31 (VF31)';
  END IF;

  -- verneutstyr-forstehjelp/beredskap-varsling/VF32
  UPDATE public.questions q
  SET
    explanation = 'Riktig svar: Sikre område, varsle internt, dokumentere fakta og medvirke — ikke erstatte arbeidsgivers meldeplikt

Hva spørsmålet egentlig tester
Etter at L4 førstehjelp er i gang og helsepersonell er kontaktet, er montørens rolle å sikre området, varsle internt, dokumentere fakta nøytralt og medvirke i oppfølging — ikke stille medisinsk diagnose, skjule hendelsen eller ringe Arbeidstilsynet før intern varsling. Arbeidsgiver bærer meldeplikt til tilsyn ved alvorlig ulykke; montøren leverer observasjoner.

Faglig forklaring
L5 definerer montørperspektiv etter akutt fase: fysisk sikring (ingen re-etablering av spenning), intern eskalering, skriftlig hendelseslogg. Førstehjelp ≠ medisin — montøren følger 113, men «bestemmer behandling» er utenfor kompetanse. Papirarbeid unngås ikke etter alvorlig hendelse — det er K08.

Praktisk montørscenario
Ambulanse er på vei etter strømskade. Montøren: holder uvedkommende borte fra tavle, sørger for at ingen slår på strøm, skriver kort hva som skjedde (tid, sted, handlinger), varsler formann og verneombud. Svarer ærlig i etterforskning uten å tilskrive skyld eller diagnoser.

⚠️ Typisk eksamensfelle
«Stille diagnose» og «skjul for papirarbeid» er ekstreme distraktorer som tester grenser. «Ring Arbeidstilsynet før intern varsling» snur rekkefølge — intern først, tilsyn via arbeidsgiver.

Hvorfor de andre alternativene er feil
• Stille medisinsk diagnose og bestemme behandling — Medisinsk diagnose og behandlingsvalg tilhører helsepersonell — montøren observerer og følger 113, men bestemmer ikke behandlingsplan.
• Ringe Arbeidstilsynet før intern varsling — Arbeidstilsynet kontaktes via arbeidsgivers meldeplikt — intern varsling (leder, VO) skal skje først slik at område og vitner sikres.
• Skjule hendelsen for å unngå papirarbeid — Skjule hendelse bryter AML, internkontroll og læringsmulighet — dokumentasjon er plikt, ikke valgfritt ved alvorlig hendelse.

Huskeregel
Etter akutt fase: sikre område, varsle internt, dokumenter fakta — medisin og tilsyn er andres roller.

Hvordan tenke på eksamen
• Hva kandidaten bør se etter: Spørsmål om montørens rolle **etter** L4 er i gang og AMK/ambulanse kontaktet — ikke akutt sekvens.
• Ord som avslører riktig svar: «sikre område», «varsle internt», «dokumentere fakta», «medvirke» og «ikke erstatte arbeidsgivers meldeplikt».
• Distraktorer som ofte lurer: Medisinsk overreach, skjule hendelse og tilsyn før intern er klassiske feil.
• Slik eliminerer du feil svar: Steg 1: Akutt over → sikring og dokumentasjon. Steg 2: Strikk diagnose og skjule. Steg 3: Strikk tilsyn før intern. Steg 4: Velg sikre-varsel-dokumenter.

Teorikobling
Beredskap, varsling og rapportering (verneutstyr-forstehjelp/beredskap-varsling)
THEORY_VERNEUTSTYR_FORSTEHJELP_PHASE2.md § L5',
    metadata = '{"phase":2,"module_slug":"verneutstyr-forstehjelp","content_version":"1.0.1","explanation_version":"1.0.0","explanation_format":"micro_lesson","competence_ref":"K08","seed_key":"verneutstyr-forstehjelp/beredskap-varsling/VF32","sort_in_lesson":4,"question_id":"VF32","micro_lesson":{"correct_answer":"Sikre område, varsle internt, dokumentere fakta og medvirke — ikke erstatte arbeidsgivers meldeplikt","why_correct":"Etter at L4 førstehjelp er i gang og helsepersonell er kontaktet, er montørens rolle å sikre området, varsle internt, dokumentere fakta nøytralt og medvirke i oppfølging — ikke stille medisinsk diagnose, skjule hendelsen eller ringe Arbeidstilsynet før intern varsling. Arbeidsgiver bærer meldeplikt til tilsyn ved alvorlig ulykke; montøren leverer observasjoner.","concept":"L5 definerer montørperspektiv etter akutt fase: fysisk sikring (ingen re-etablering av spenning), intern eskalering, skriftlig hendelseslogg. Førstehjelp ≠ medisin — montøren følger 113, men «bestemmer behandling» er utenfor kompetanse. Papirarbeid unngås ikke etter alvorlig hendelse — det er K08.","practical":"Ambulanse er på vei etter strømskade. Montøren: holder uvedkommende borte fra tavle, sørger for at ingen slår på strøm, skriver kort hva som skjedde (tid, sted, handlinger), varsler formann og verneombud. Svarer ærlig i etterforskning uten å tilskrive skyld eller diagnoser.","exam_trap":"«Stille diagnose» og «skjul for papirarbeid» er ekstreme distraktorer som tester grenser. «Ring Arbeidstilsynet før intern varsling» snur rekkefølge — intern først, tilsyn via arbeidsgiver.","wrong_section_title":"Hvorfor de andre alternativene er feil","wrong_options":[{"option_text":"Stille medisinsk diagnose og bestemme behandling","reason":"Medisinsk diagnose og behandlingsvalg tilhører helsepersonell — montøren observerer og følger 113, men bestemmer ikke behandlingsplan."},{"option_text":"Ringe Arbeidstilsynet før intern varsling","reason":"Arbeidstilsynet kontaktes via arbeidsgivers meldeplikt — intern varsling (leder, VO) skal skje først slik at område og vitner sikres."},{"option_text":"Skjule hendelsen for å unngå papirarbeid","reason":"Skjule hendelse bryter AML, internkontroll og læringsmulighet — dokumentasjon er plikt, ikke valgfritt ved alvorlig hendelse."}],"rule":"Etter akutt fase: sikre område, varsle internt, dokumenter fakta — medisin og tilsyn er andres roller.","exam_strategy":{"look_for":"Spørsmål om montørens rolle **etter** L4 er i gang og AMK/ambulanse kontaktet — ikke akutt sekvens.","keywords":"«sikre område», «varsle internt», «dokumentere fakta», «medvirke» og «ikke erstatte arbeidsgivers meldeplikt».","traps":"Medisinsk overreach, skjule hendelse og tilsyn før intern er klassiske feil.","elimination":"Steg 1: Akutt over → sikring og dokumentasjon. Steg 2: Strikk diagnose og skjule. Steg 3: Strikk tilsyn før intern. Steg 4: Velg sikre-varsel-dokumenter."},"theory":{"lesson_slug":"verneutstyr-forstehjelp/beredskap-varsling","lesson_title":"Beredskap, varsling og rapportering","theory_ref":"THEORY_VERNEUTSTYR_FORSTEHJELP_PHASE2.md § L5","competence_ref":"K08"}}}'::jsonb,
    updated_at = NOW()
  WHERE q.metadata->>'seed_key' = 'verneutstyr-forstehjelp/beredskap-varsling/VF32';

  GET DIAGNOSTICS updated_count = ROW_COUNT;
  total_updated := total_updated + updated_count;
  IF updated_count = 0 THEN
    RAISE WARNING 'No row updated for seed_key verneutstyr-forstehjelp/beredskap-varsling/VF32 (VF32)';
  END IF;

  -- verneutstyr-forstehjelp/beredskap-varsling/VF33
  UPDATE public.questions q
  SET
    explanation = 'Riktig svar: Hva skjedde, hvor, når, hvem var involvert og hvilke tiltak ble satt i verk

Hva spørsmålet egentlig tester
En enkel intern ulykkes-/hendelsesrapport skal minst inneholde hva som skjedde, hvor, når, hvem som var involvert og hvilke tiltak som ble satt i verk. Dette gir grunnlag for læring, forsikring og eventuell tilsynsmelding. Kun skyldfordeling, vern artikkelnummer eller § 12-tekst alene dekker ikke hendelsesforståelse.

Faglig forklaring
K08 og internkontroll krever sporbarhet: fakta før tolkning. Hendelsesrapport er ikke domstol — skyld er sekundært. Tekniske detaljer om vern kan vedlegges, men erstatter ikke narrative fakta. § 12-tekst uten hendelse er meningsløs i ulykkeslogg.

Praktisk montørscenario
Montør fyller avvik etter near miss: «15.03 kl 14:20, tavlerom B2, live arbeid uten LOTO oppdaget av kollega, ingen skade, hovedbryter låst etterpå, opplæring bestilt.» Ikke: «Det var Olas feil» eller «B16 art. 12345» alene.

⚠️ Typisk eksamensfelle
«Kun hvem fikk skylden» appellerer til konflikt — feil rapporttype. «Kun vernets artikkelnummer» er modulfeil fra vern-selektivitet. «Kun § 12» forveksler ansvarsdokument med hendelseslogg.

Hvorfor de andre alternativene er feil
• Kun hvem som fikk skylden — Skyldfordeling alene gir ikke nok informasjon til å forebygge gjentagelse — fakta om hendelsen må dokumenteres først.
• Kun vernets artikkelnummer — Vern artikkelnummer kan være relevant ved teknisk feil, men en ulykkesrapport krever hendelsesbeskrivelse, tid, sted og tiltak — ikke bare komponentdata.
• Kun § 12-tekst — § 12-tekst uten hendelsesfakta dokumenterer ikke hva som skjedde — det er ansvar ved arbeid på anlegg, ikke erstatning for ulykkeslogg.

Huskeregel
Ulykkesrapport: hva, hvor, når, hvem, tiltak — fakta før skyld og teknikk-detaljer alene.

Hvordan tenke på eksamen
• Hva kandidaten bør se etter: Anvendt spørsmål om minimum innhold i intern hendelsesrapport — ikke FEL § 14 eller verndimensjonering.
• Ord som avslører riktig svar: «hva skjedde», «hvor/når», «involvert», «tiltak satt i verk» og «intern rapport».
• Distraktorer som ofte lurer: Skyld, artikkelnummer og § 12 alene er distraktorer fra feil dokumenttype.
• Slik eliminerer du feil svar: Steg 1: Hendelseslogg → narrative fakta + tiltak. Steg 2: Strikk skyld alene. Steg 3: Strikk vern/§ 12 alene. Steg 4: Velg full minimumssett.

Teorikobling
Beredskap, varsling og rapportering (verneutstyr-forstehjelp/beredskap-varsling)
THEORY_VERNEUTSTYR_FORSTEHJELP_PHASE2.md § L5',
    metadata = '{"phase":2,"module_slug":"verneutstyr-forstehjelp","content_version":"1.0.1","explanation_version":"1.0.0","explanation_format":"micro_lesson","competence_ref":"K08","seed_key":"verneutstyr-forstehjelp/beredskap-varsling/VF33","sort_in_lesson":5,"question_id":"VF33","micro_lesson":{"correct_answer":"Hva skjedde, hvor, når, hvem var involvert og hvilke tiltak ble satt i verk","why_correct":"En enkel intern ulykkes-/hendelsesrapport skal minst inneholde hva som skjedde, hvor, når, hvem som var involvert og hvilke tiltak som ble satt i verk. Dette gir grunnlag for læring, forsikring og eventuell tilsynsmelding. Kun skyldfordeling, vern artikkelnummer eller § 12-tekst alene dekker ikke hendelsesforståelse.","concept":"K08 og internkontroll krever sporbarhet: fakta før tolkning. Hendelsesrapport er ikke domstol — skyld er sekundært. Tekniske detaljer om vern kan vedlegges, men erstatter ikke narrative fakta. § 12-tekst uten hendelse er meningsløs i ulykkeslogg.","practical":"Montør fyller avvik etter near miss: «15.03 kl 14:20, tavlerom B2, live arbeid uten LOTO oppdaget av kollega, ingen skade, hovedbryter låst etterpå, opplæring bestilt.» Ikke: «Det var Olas feil» eller «B16 art. 12345» alene.","exam_trap":"«Kun hvem fikk skylden» appellerer til konflikt — feil rapporttype. «Kun vernets artikkelnummer» er modulfeil fra vern-selektivitet. «Kun § 12» forveksler ansvarsdokument med hendelseslogg.","wrong_section_title":"Hvorfor de andre alternativene er feil","wrong_options":[{"option_text":"Kun hvem som fikk skylden","reason":"Skyldfordeling alene gir ikke nok informasjon til å forebygge gjentagelse — fakta om hendelsen må dokumenteres først."},{"option_text":"Kun vernets artikkelnummer","reason":"Vern artikkelnummer kan være relevant ved teknisk feil, men en ulykkesrapport krever hendelsesbeskrivelse, tid, sted og tiltak — ikke bare komponentdata."},{"option_text":"Kun § 12-tekst","reason":"§ 12-tekst uten hendelsesfakta dokumenterer ikke hva som skjedde — det er ansvar ved arbeid på anlegg, ikke erstatning for ulykkeslogg."}],"rule":"Ulykkesrapport: hva, hvor, når, hvem, tiltak — fakta før skyld og teknikk-detaljer alene.","exam_strategy":{"look_for":"Anvendt spørsmål om minimum innhold i intern hendelsesrapport — ikke FEL § 14 eller verndimensjonering.","keywords":"«hva skjedde», «hvor/når», «involvert», «tiltak satt i verk» og «intern rapport».","traps":"Skyld, artikkelnummer og § 12 alene er distraktorer fra feil dokumenttype.","elimination":"Steg 1: Hendelseslogg → narrative fakta + tiltak. Steg 2: Strikk skyld alene. Steg 3: Strikk vern/§ 12 alene. Steg 4: Velg full minimumssett."},"theory":{"lesson_slug":"verneutstyr-forstehjelp/beredskap-varsling","lesson_title":"Beredskap, varsling og rapportering","theory_ref":"THEORY_VERNEUTSTYR_FORSTEHJELP_PHASE2.md § L5","competence_ref":"K08"}}}'::jsonb,
    updated_at = NOW()
  WHERE q.metadata->>'seed_key' = 'verneutstyr-forstehjelp/beredskap-varsling/VF33';

  GET DIAGNOSTICS updated_count = ROW_COUNT;
  total_updated := total_updated + updated_count;
  IF updated_count = 0 THEN
    RAISE WARNING 'No row updated for seed_key verneutstyr-forstehjelp/beredskap-varsling/VF33 (VF33)';
  END IF;

  -- verneutstyr-forstehjelp/beredskap-varsling/VF34
  UPDATE public.questions q
  SET
    explanation = 'Riktig svar: Kjenne nødnummer, møteplass, førstehjelpsutstyr/AED-rutine etter virksomhetens plan

Hva spørsmålet egentlig tester
Beredskap for montør på byggplass handler om å kjenne nødnummer (113 ved medisinsk nød), møteplass ved evakuering, og førstehjelpsutstyr/AED-rutine etter virksomhetens plan — ikke PVU i bilen alene, jordfeilverndimensjonering eller FSE kapittel utenat.

Faglig forklaring
L5 beredskap = forberedt respons før ulykke: hvor er AED, hvem ringer hvem, hvor samles man. PVU (L1) er personlig — beredskap er organisatorisk og stedsspecifik. Dimensjonering av jordfeilvern er `vern-selektivitet`. Full FSE-utenskap er Phase 1 `sikkerhet`, ikke beredskapsspørsmål.

Praktisk montørscenario
Ny montør på byggplass: leser orienteringsskilt for møteplass, finner førstehjelpskap og AED, lagrer 113 på mobil, vet hvem som er verneombud. Ved ulykke: evakuering til møteplass hvis brann — ellers akutt hjelp etter L4. Ikke «jeg har hansker i bilen» som beredskapsplan.

⚠️ Typisk eksamensfelle
«Kun PVU i bilen» forveksler personlig utstyr med stedlig beredskap. «Dimensjonere jordfeilvern» og «FSE utenat» er feil modul — tester modulgrense L5 vs. vern vs. FSE.

Hvorfor de andre alternativene er feil
• Kun PVU i bilen — PVU i bilen er viktig (L1), men beredskapsspørsmålet handler om nødnummer, møteplass og AED/førstehjelpsrutine — organisatorisk plan på plassen.
• Dimensjonere jordfeilvern — Jordfeilverndimensjonering er teknisk vern (`vern-selektivitet`) — ikke montørens beredskapsforberedelse ved byggplass.
• Full FSE kapittel utenat — Full FSE kapittel utenat er urealistisk beredskapskrav — praktisk beredskap er kjenne plan, nummer og utstyr på stedet.

Huskeregel
Beredskap: nødnummer, møteplass, førstehjelp/AED etter virksomhetens plan.

Hvordan tenke på eksamen
• Hva kandidaten bør se etter: Byggplass-scenario eksplisitt merket «beredskap». Tester hva som er mest relevant før ulykke skjer.
• Ord som avslører riktig svar: «nødnummer», «møteplass», «AED/førstehjelpsutstyr», «virksomhetens plan» og «byggplass».
• Distraktorer som ofte lurer: PVU alene, jordfeilvern og FSE-utenskap er modulfeil distraktorer.
• Slik eliminerer du feil svar: Steg 1: Beredskap = plan og sted. Steg 2: Strikk PVU alene og vern. Steg 3: Strikk FSE utenat. Steg 4: Velg nummer-møteplass-AED.

Teorikobling
Beredskap, varsling og rapportering (verneutstyr-forstehjelp/beredskap-varsling)
THEORY_VERNEUTSTYR_FORSTEHJELP_PHASE2.md § L5',
    metadata = '{"phase":2,"module_slug":"verneutstyr-forstehjelp","content_version":"1.0.1","explanation_version":"1.0.0","explanation_format":"micro_lesson","competence_ref":"K08","seed_key":"verneutstyr-forstehjelp/beredskap-varsling/VF34","sort_in_lesson":6,"question_id":"VF34","micro_lesson":{"correct_answer":"Kjenne nødnummer, møteplass, førstehjelpsutstyr/AED-rutine etter virksomhetens plan","why_correct":"Beredskap for montør på byggplass handler om å kjenne nødnummer (113 ved medisinsk nød), møteplass ved evakuering, og førstehjelpsutstyr/AED-rutine etter virksomhetens plan — ikke PVU i bilen alene, jordfeilverndimensjonering eller FSE kapittel utenat.","concept":"L5 beredskap = forberedt respons før ulykke: hvor er AED, hvem ringer hvem, hvor samles man. PVU (L1) er personlig — beredskap er organisatorisk og stedsspecifik. Dimensjonering av jordfeilvern er `vern-selektivitet`. Full FSE-utenskap er Phase 1 `sikkerhet`, ikke beredskapsspørsmål.","practical":"Ny montør på byggplass: leser orienteringsskilt for møteplass, finner førstehjelpskap og AED, lagrer 113 på mobil, vet hvem som er verneombud. Ved ulykke: evakuering til møteplass hvis brann — ellers akutt hjelp etter L4. Ikke «jeg har hansker i bilen» som beredskapsplan.","exam_trap":"«Kun PVU i bilen» forveksler personlig utstyr med stedlig beredskap. «Dimensjonere jordfeilvern» og «FSE utenat» er feil modul — tester modulgrense L5 vs. vern vs. FSE.","wrong_section_title":"Hvorfor de andre alternativene er feil","wrong_options":[{"option_text":"Kun PVU i bilen","reason":"PVU i bilen er viktig (L1), men beredskapsspørsmålet handler om nødnummer, møteplass og AED/førstehjelpsrutine — organisatorisk plan på plassen."},{"option_text":"Dimensjonere jordfeilvern","reason":"Jordfeilverndimensjonering er teknisk vern (`vern-selektivitet`) — ikke montørens beredskapsforberedelse ved byggplass."},{"option_text":"Full FSE kapittel utenat","reason":"Full FSE kapittel utenat er urealistisk beredskapskrav — praktisk beredskap er kjenne plan, nummer og utstyr på stedet."}],"rule":"Beredskap: nødnummer, møteplass, førstehjelp/AED etter virksomhetens plan.","exam_strategy":{"look_for":"Byggplass-scenario eksplisitt merket «beredskap». Tester hva som er mest relevant før ulykke skjer.","keywords":"«nødnummer», «møteplass», «AED/førstehjelpsutstyr», «virksomhetens plan» og «byggplass».","traps":"PVU alene, jordfeilvern og FSE-utenskap er modulfeil distraktorer.","elimination":"Steg 1: Beredskap = plan og sted. Steg 2: Strikk PVU alene og vern. Steg 3: Strikk FSE utenat. Steg 4: Velg nummer-møteplass-AED."},"theory":{"lesson_slug":"verneutstyr-forstehjelp/beredskap-varsling","lesson_title":"Beredskap, varsling og rapportering","theory_ref":"THEORY_VERNEUTSTYR_FORSTEHJELP_PHASE2.md § L5","competence_ref":"K08"}}}'::jsonb,
    updated_at = NOW()
  WHERE q.metadata->>'seed_key' = 'verneutstyr-forstehjelp/beredskap-varsling/VF34';

  GET DIAGNOSTICS updated_count = ROW_COUNT;
  total_updated := total_updated + updated_count;
  IF updated_count = 0 THEN
    RAISE WARNING 'No row updated for seed_key verneutstyr-forstehjelp/beredskap-varsling/VF34 (VF34)';
  END IF;

  -- verneutstyr-forstehjelp/eksamen-feil-verneutstyr/VF35
  UPDATE public.questions q
  SET
    explanation = 'Riktig svar: Kollega B — feil fase: frigjøring/avspenning først, ikke PVU på offer i live tavle

Hva spørsmålet egentlig tester
Mest kritisk feil er kollegaen som henter isolerte hansker for å «hjelpe skadde ferdig» mens offeret fortsatt står fast i live tavle — det er feil fase: frigjøring og avspenning må komme før PVU på person i kontakt med spenning. Hansker er supplement ved kontrollert arbeid, ikke erstatning for å skille live offer. Eier som slår på belysning og manglende hjelm er sekundært eller distraktor.

Faglig forklaring
L6 integrert case tester fase-skille: forebygging/PVU vs. skadebegrensning/frigjøring. PVU hjelper ikke redde live offer uten avspenning — du må fjerne spenning eller bruke isolerende skille. § 14 før arbeid er modulfeil. Integrert scenario krever prioritering av livstruende rekkefølge.

Praktisk montørscenario
Skadde montør fast i live tavle etter støt. Kollega løper etter hansker — feil. Riktig: slå av belysning/kurs hvis det hjelper, frakoble hovedbryter eller skille med isolator, først deretter medisinsk vurdering. Eier holdes borte; belysning uten avspenning løser ikke strømvei gjennom offeret.

⚠️ Typisk eksamensfelle
«Hent hansker» høres faglig riktig ut (L1) — men i live-offer-scenario er det feil fase. v1.0.1 retter dette bevisst bort fra «frigjørings-stem» til «PVU vs frigjøring». Hjelm og § 14 avleder.

Hvorfor de andre alternativene er feil
• Eier C — belysning er ufarlig — Eier som slår på belysning uten å fjerne spenning fra tavle er dårlig praksis, men ikke den mest kritiske feilen når offer fortsatt er live — frigjøring trumfer belysning.
• Montør A — burde hatt hjelm — Manglende hjelm på skadde montør er PVU-brudd i generell forstand, men når vedkommende står fast i spenning er frigjøring akutt — hjelm løser ikke strømgjennomgang.
• § 14 skulle meldes før arbeid — § 14 meldes ved anleggsendring — ikke som steg før akutt frigjøring av live offer; fullstendig modulfeil i integrert case.

Huskeregel
Live offer → frigjøring/avspenning først — PVU på offer i spenning er feil fase.

Hvordan tenke på eksamen
• Hva kandidaten bør se etter: Integrert case med offer fast live, kollega henter hansker, eier vil ha belysning. Spør «mest kritisk feil» — tester fase-skille PVU vs. L4.
• Ord som avslører riktig svar: «feil fase», «frigjøring først», «PVU på live offer», «isolerte hansker» og «fast i live tavle».
• Distraktorer som ofte lurer: Hansker høres riktig ut (L1). Hjelm og § 14 er sekundære distraktorer.
• Slik eliminerer du feil svar: Steg 1: Live kontakt → frigjøring, ikke PVU. Steg 2: Strikk belysning/hjelm som «mest kritisk». Steg 3: Strikk § 14. Steg 4: Velg kollegaens feil fase (hansker før frigjøring).

Teorikobling
Typiske eksamensoppgaver og feil (verneutstyr-forstehjelp/eksamen-feil-verneutstyr)
THEORY_VERNEUTSTYR_FORSTEHJELP_PHASE2.md § L6',
    metadata = '{"phase":2,"module_slug":"verneutstyr-forstehjelp","content_version":"1.0.1","explanation_version":"1.0.0","explanation_format":"micro_lesson","competence_ref":"K05","seed_key":"verneutstyr-forstehjelp/eksamen-feil-verneutstyr/VF35","sort_in_lesson":1,"question_id":"VF35","micro_lesson":{"correct_answer":"Kollega B — feil fase: frigjøring/avspenning først, ikke PVU på offer i live tavle","why_correct":"Mest kritisk feil er kollegaen som henter isolerte hansker for å «hjelpe skadde ferdig» mens offeret fortsatt står fast i live tavle — det er feil fase: frigjøring og avspenning må komme før PVU på person i kontakt med spenning. Hansker er supplement ved kontrollert arbeid, ikke erstatning for å skille live offer. Eier som slår på belysning og manglende hjelm er sekundært eller distraktor.","concept":"L6 integrert case tester fase-skille: forebygging/PVU vs. skadebegrensning/frigjøring. PVU hjelper ikke redde live offer uten avspenning — du må fjerne spenning eller bruke isolerende skille. § 14 før arbeid er modulfeil. Integrert scenario krever prioritering av livstruende rekkefølge.","practical":"Skadde montør fast i live tavle etter støt. Kollega løper etter hansker — feil. Riktig: slå av belysning/kurs hvis det hjelper, frakoble hovedbryter eller skille med isolator, først deretter medisinsk vurdering. Eier holdes borte; belysning uten avspenning løser ikke strømvei gjennom offeret.","exam_trap":"«Hent hansker» høres faglig riktig ut (L1) — men i live-offer-scenario er det feil fase. v1.0.1 retter dette bevisst bort fra «frigjørings-stem» til «PVU vs frigjøring». Hjelm og § 14 avleder.","wrong_section_title":"Hvorfor de andre alternativene er feil","wrong_options":[{"option_text":"Eier C — belysning er ufarlig","reason":"Eier som slår på belysning uten å fjerne spenning fra tavle er dårlig praksis, men ikke den mest kritiske feilen når offer fortsatt er live — frigjøring trumfer belysning."},{"option_text":"Montør A — burde hatt hjelm","reason":"Manglende hjelm på skadde montør er PVU-brudd i generell forstand, men når vedkommende står fast i spenning er frigjøring akutt — hjelm løser ikke strømgjennomgang."},{"option_text":"§ 14 skulle meldes før arbeid","reason":"§ 14 meldes ved anleggsendring — ikke som steg før akutt frigjøring av live offer; fullstendig modulfeil i integrert case."}],"rule":"Live offer → frigjøring/avspenning først — PVU på offer i spenning er feil fase.","exam_strategy":{"look_for":"Integrert case med offer fast live, kollega henter hansker, eier vil ha belysning. Spør «mest kritisk feil» — tester fase-skille PVU vs. L4.","keywords":"«feil fase», «frigjøring først», «PVU på live offer», «isolerte hansker» og «fast i live tavle».","traps":"Hansker høres riktig ut (L1). Hjelm og § 14 er sekundære distraktorer.","elimination":"Steg 1: Live kontakt → frigjøring, ikke PVU. Steg 2: Strikk belysning/hjelm som «mest kritisk». Steg 3: Strikk § 14. Steg 4: Velg kollegaens feil fase (hansker før frigjøring)."},"theory":{"lesson_slug":"verneutstyr-forstehjelp/eksamen-feil-verneutstyr","lesson_title":"Typiske eksamensoppgaver og feil","theory_ref":"THEORY_VERNEUTSTYR_FORSTEHJELP_PHASE2.md § L6","competence_ref":"K05"}}}'::jsonb,
    updated_at = NOW()
  WHERE q.metadata->>'seed_key' = 'verneutstyr-forstehjelp/eksamen-feil-verneutstyr/VF35';

  GET DIAGNOSTICS updated_count = ROW_COUNT;
  total_updated := total_updated + updated_count;
  IF updated_count = 0 THEN
    RAISE WARNING 'No row updated for seed_key verneutstyr-forstehjelp/eksamen-feil-verneutstyr/VF35 (VF35)';
  END IF;

  -- verneutstyr-forstehjelp/eksamen-feil-verneutstyr/VF36
  UPDATE public.questions q
  SET
    explanation = 'Riktig svar: `sikkerhet/arbeid-ved-spenning` — avspenning/LOTO (forebygging, ikke ulykke)

Hva spørsmålet egentlig tester
Spørsmålet «første steg før du skifter vern i boligtavle» eies primært av modulen `sikkerhet/arbeid-ved-spenning` — avspenning og LOTO er forebygging, ikke førstehjelp etter ulykke. Verneutstyr-modulen (L4) tar skadebegrensning når ulykken skjedde; isolerte hansker, B16-valg og § 12-signering er feil modul eller feil rekkefølge.

Faglig forklaring
L6 eksamen tester modulgrenser: Phase 1 `sikkerhet/arbeid-ved-spenning` = fem sikkerhetsregler, avspenning, LOTO. `verneutstyr-forstehjelp` = PVU, frigjøring etter skade, 113. `vern-selektivitet` = dimensjonering. `fel-generelt` = § 12 ansvar — ikke «første steg før vernbytte».

Praktisk montørscenario
Montør skal bytte automatsikring i boligtavle. Før vernbytte: identifiser riktig kurs, slå av, lås og merk (LOTO), verifiser spenningsløst — deretter bytte B16. Hansker er supplement etter avspenning ved behov; § 12 signeres i ansvarskontekst, ikke som erstatning for LOTO.

⚠️ Typisk eksamensfelle
«Isolerte hansker» og «velg B16» hører hjemme i andre moduler — kandidater velger dem fordi de er «elektrofag». «Signer § 12 først» forveksler ansvarsdokument med arbeidsmetode.

Hvorfor de andre alternativene er feil
• `verneutstyr-forstehjelp` — isolerte hansker — Isolerte hansker tilhører PVU (L1) — de erstatter ikke avspenning/LOTO før vernbytte i tavle; feil modul som «første steg».
• `vern-selektivitet` — velg B16 — Valg av B16 er verndimensjonering (`vern-selektivitet`) — riktig etter avspenning og analyse, ikke første steg før du åpner tavle.
• `fel-generelt` — signer § 12 først — § 12-signering er ansvar ved arbeid på anlegg (`fel-generelt`) — ikke erstatning for LOTO-prosedyre før fysisk arbeid i tavle.

Huskeregel
Skifte vern i tavle → avspenning/LOTO (`sikkerhet/arbeid-ved-spenning`) — ikke PVU eller dimensjonering først.

Hvordan tenke på eksamen
• Hva kandidaten bør se etter: Meta-spørsmål: hvilken modul eier «første steg før vernbytte»? Tester modulgrense forebygging vs. verneutstyr.
• Ord som avslører riktig svar: «første steg», «skifter vern», «avspenning/LOTO», «arbeid-ved-spenning» og «forebygging, ikke ulykke».
• Distraktorer som ofte lurer: Hansker, B16 og § 12 er alle «elektro» — men feil modul. Velg arbeid ved spenning.
• Slik eliminerer du feil svar: Steg 1: Før arbeid i tavle → LOTO-modul. Steg 2: Strikk PVU og vern. Steg 3: Strikk § 12 som LOTO. Steg 4: Velg sikkerhet/arbeid-ved-spenning.

Teorikobling
Typiske eksamensoppgaver og feil (verneutstyr-forstehjelp/eksamen-feil-verneutstyr)
THEORY_VERNEUTSTYR_FORSTEHJELP_PHASE2.md § L6',
    metadata = '{"phase":2,"module_slug":"verneutstyr-forstehjelp","content_version":"1.0.1","explanation_version":"1.0.0","explanation_format":"micro_lesson","competence_ref":"K08","seed_key":"verneutstyr-forstehjelp/eksamen-feil-verneutstyr/VF36","sort_in_lesson":2,"question_id":"VF36","micro_lesson":{"correct_answer":"`sikkerhet/arbeid-ved-spenning` — avspenning/LOTO (forebygging, ikke ulykke)","why_correct":"Spørsmålet «første steg før du skifter vern i boligtavle» eies primært av modulen `sikkerhet/arbeid-ved-spenning` — avspenning og LOTO er forebygging, ikke førstehjelp etter ulykke. Verneutstyr-modulen (L4) tar skadebegrensning når ulykken skjedde; isolerte hansker, B16-valg og § 12-signering er feil modul eller feil rekkefølge.","concept":"L6 eksamen tester modulgrenser: Phase 1 `sikkerhet/arbeid-ved-spenning` = fem sikkerhetsregler, avspenning, LOTO. `verneutstyr-forstehjelp` = PVU, frigjøring etter skade, 113. `vern-selektivitet` = dimensjonering. `fel-generelt` = § 12 ansvar — ikke «første steg før vernbytte».","practical":"Montør skal bytte automatsikring i boligtavle. Før vernbytte: identifiser riktig kurs, slå av, lås og merk (LOTO), verifiser spenningsløst — deretter bytte B16. Hansker er supplement etter avspenning ved behov; § 12 signeres i ansvarskontekst, ikke som erstatning for LOTO.","exam_trap":"«Isolerte hansker» og «velg B16» hører hjemme i andre moduler — kandidater velger dem fordi de er «elektrofag». «Signer § 12 først» forveksler ansvarsdokument med arbeidsmetode.","wrong_section_title":"Hvorfor de andre alternativene er feil","wrong_options":[{"option_text":"`verneutstyr-forstehjelp` — isolerte hansker","reason":"Isolerte hansker tilhører PVU (L1) — de erstatter ikke avspenning/LOTO før vernbytte i tavle; feil modul som «første steg»."},{"option_text":"`vern-selektivitet` — velg B16","reason":"Valg av B16 er verndimensjonering (`vern-selektivitet`) — riktig etter avspenning og analyse, ikke første steg før du åpner tavle."},{"option_text":"`fel-generelt` — signer § 12 først","reason":"§ 12-signering er ansvar ved arbeid på anlegg (`fel-generelt`) — ikke erstatning for LOTO-prosedyre før fysisk arbeid i tavle."}],"rule":"Skifte vern i tavle → avspenning/LOTO (`sikkerhet/arbeid-ved-spenning`) — ikke PVU eller dimensjonering først.","exam_strategy":{"look_for":"Meta-spørsmål: hvilken modul eier «første steg før vernbytte»? Tester modulgrense forebygging vs. verneutstyr.","keywords":"«første steg», «skifter vern», «avspenning/LOTO», «arbeid-ved-spenning» og «forebygging, ikke ulykke».","traps":"Hansker, B16 og § 12 er alle «elektro» — men feil modul. Velg arbeid ved spenning.","elimination":"Steg 1: Før arbeid i tavle → LOTO-modul. Steg 2: Strikk PVU og vern. Steg 3: Strikk § 12 som LOTO. Steg 4: Velg sikkerhet/arbeid-ved-spenning."},"theory":{"lesson_slug":"verneutstyr-forstehjelp/eksamen-feil-verneutstyr","lesson_title":"Typiske eksamensoppgaver og feil","theory_ref":"THEORY_VERNEUTSTYR_FORSTEHJELP_PHASE2.md § L6","competence_ref":"K08"}}}'::jsonb,
    updated_at = NOW()
  WHERE q.metadata->>'seed_key' = 'verneutstyr-forstehjelp/eksamen-feil-verneutstyr/VF36';

  GET DIAGNOSTICS updated_count = ROW_COUNT;
  total_updated := total_updated + updated_count;
  IF updated_count = 0 THEN
    RAISE WARNING 'No row updated for seed_key verneutstyr-forstehjelp/eksamen-feil-verneutstyr/VF36 (VF36)';
  END IF;

  -- verneutstyr-forstehjelp/eksamen-feil-verneutstyr/VF37
  UPDATE public.questions q
  SET
    explanation = 'Riktig svar: Rapporter near miss — vurder LOTO/avskjerming (L5 + L2)

Hva spørsmålet egentlig tester
Lærling hadde nesten live-kontakt uten skade — near miss skal rapporteres, og man vurderer LOTO/avskjerming (L5 + L2). Formann som nekter rapport fjerner læring og bryter internkontroll. «OK — ingen skade» bagatelliserer fare. HLR-opplæring er irrelevant uten skade; § 12-signering løser ikke near miss.

Faglig forklaring
Skilt fra VF29 (forsinket logging ved HMS-gjennomgang): VF37 er aktiv situasjon der formann vil **ikke** skrive rapport nå. Near miss → skriftlig + tiltak. L2 LOTO og L5 varsling henger sammen. Ingen skade betyr ikke ingen handling.

Praktisk montørscenario
Lærling nesten berører live klemme — tilfeldig unngått. Formann: «Ingen så det, vi dropper papir.» Montør/VO: fyll avvik, beskriv situasjon, bestill LOTO-opplæring og avskjermingstiltak. Del erfaring på vernerunde uten å vente til neste uke.

⚠️ Typisk eksamensfelle
«Ingen skade = ingen rapport» er hovedfelle. HLR-opplæring er distraktor (L4 uten ulykke). § 12 er feil dokumenttype.

Hvorfor de andre alternativene er feil
• OK — ingen skade — Near miss uten skade skal likevel rapporteres — «OK ingen skade» stopper læring og lar LOTO-brudd fortsette uadressert.
• Opplæring i HLR — HLR-opplæring er verdifull generelt, men løser ikke rapportering av nesten-live-kontakt — feil tiltak for scenarioet.
• Eier signerer § 12 — § 12-signering av eier erstatter ikke near miss-dokumentasjon og LOTO-vurdering etter arbeidsmetodebrudd.

Huskeregel
Near miss → rapporter + vurder LOTO/avskjerming — «ingen skade» er ikke «ingen rapport».

Hvordan tenke på eksamen
• Hva kandidaten bør se etter: Aktiv near miss (nesten live-kontakt), formann nekter rapport. Skilt fra VF29 (forsinket). Tester umiddelbar rapportering + tiltak.
• Ord som avslører riktig svar: «near miss», «nesten live-kontakt», «rapporter», «LOTO/avskjerming» og «formann vil ikke skrive».
• Distraktorer som ofte lurer: «Ingen skade OK», HLR og § 12 er distraktorer.
• Slik eliminerer du feil svar: Steg 1: Near miss → rapport nå. Steg 2: Strikk «OK ingen skade». Steg 3: Strikk HLR og § 12. Steg 4: Velg rapporter + LOTO-vurdering.

Teorikobling
Typiske eksamensoppgaver og feil (verneutstyr-forstehjelp/eksamen-feil-verneutstyr)
THEORY_VERNEUTSTYR_FORSTEHJELP_PHASE2.md § L6',
    metadata = '{"phase":2,"module_slug":"verneutstyr-forstehjelp","content_version":"1.0.1","explanation_version":"1.0.0","explanation_format":"micro_lesson","competence_ref":"K08","seed_key":"verneutstyr-forstehjelp/eksamen-feil-verneutstyr/VF37","sort_in_lesson":3,"question_id":"VF37","micro_lesson":{"correct_answer":"Rapporter near miss — vurder LOTO/avskjerming (L5 + L2)","why_correct":"Lærling hadde nesten live-kontakt uten skade — near miss skal rapporteres, og man vurderer LOTO/avskjerming (L5 + L2). Formann som nekter rapport fjerner læring og bryter internkontroll. «OK — ingen skade» bagatelliserer fare. HLR-opplæring er irrelevant uten skade; § 12-signering løser ikke near miss.","concept":"Skilt fra VF29 (forsinket logging ved HMS-gjennomgang): VF37 er aktiv situasjon der formann vil **ikke** skrive rapport nå. Near miss → skriftlig + tiltak. L2 LOTO og L5 varsling henger sammen. Ingen skade betyr ikke ingen handling.","practical":"Lærling nesten berører live klemme — tilfeldig unngått. Formann: «Ingen så det, vi dropper papir.» Montør/VO: fyll avvik, beskriv situasjon, bestill LOTO-opplæring og avskjermingstiltak. Del erfaring på vernerunde uten å vente til neste uke.","exam_trap":"«Ingen skade = ingen rapport» er hovedfelle. HLR-opplæring er distraktor (L4 uten ulykke). § 12 er feil dokumenttype.","wrong_section_title":"Hvorfor de andre alternativene er feil","wrong_options":[{"option_text":"OK — ingen skade","reason":"Near miss uten skade skal likevel rapporteres — «OK ingen skade» stopper læring og lar LOTO-brudd fortsette uadressert."},{"option_text":"Opplæring i HLR","reason":"HLR-opplæring er verdifull generelt, men løser ikke rapportering av nesten-live-kontakt — feil tiltak for scenarioet."},{"option_text":"Eier signerer § 12","reason":"§ 12-signering av eier erstatter ikke near miss-dokumentasjon og LOTO-vurdering etter arbeidsmetodebrudd."}],"rule":"Near miss → rapporter + vurder LOTO/avskjerming — «ingen skade» er ikke «ingen rapport».","exam_strategy":{"look_for":"Aktiv near miss (nesten live-kontakt), formann nekter rapport. Skilt fra VF29 (forsinket). Tester umiddelbar rapportering + tiltak.","keywords":"«near miss», «nesten live-kontakt», «rapporter», «LOTO/avskjerming» og «formann vil ikke skrive».","traps":"«Ingen skade OK», HLR og § 12 er distraktorer.","elimination":"Steg 1: Near miss → rapport nå. Steg 2: Strikk «OK ingen skade». Steg 3: Strikk HLR og § 12. Steg 4: Velg rapporter + LOTO-vurdering."},"theory":{"lesson_slug":"verneutstyr-forstehjelp/eksamen-feil-verneutstyr","lesson_title":"Typiske eksamensoppgaver og feil","theory_ref":"THEORY_VERNEUTSTYR_FORSTEHJELP_PHASE2.md § L6","competence_ref":"K08"}}}'::jsonb,
    updated_at = NOW()
  WHERE q.metadata->>'seed_key' = 'verneutstyr-forstehjelp/eksamen-feil-verneutstyr/VF37';

  GET DIAGNOSTICS updated_count = ROW_COUNT;
  total_updated := total_updated + updated_count;
  IF updated_count = 0 THEN
    RAISE WARNING 'No row updated for seed_key verneutstyr-forstehjelp/eksamen-feil-verneutstyr/VF37 (VF37)';
  END IF;

  -- verneutstyr-forstehjelp/eksamen-feil-verneutstyr/VF38
  UPDATE public.questions q
  SET
    explanation = 'Riktig svar: «Kollega bevisstløs med hånd på live klemme — rekkefølge?»

Hva spørsmålet egentlig tester
Spørsmålet «kollega bevisstløs med hånd på live klemme — rekkefølge?» hører til L4 (`forstehjelp-elulykker`) i denne modulen — det er ulykkesrespons, ikke dokumentasjon, verndimensjonering eller måling før berøring.

Faglig forklaring
L6 tester modulidentifikasjon: «230 V tavle» kan bety forebygging (måling før arbeid → `maaling-feilsoking`) eller ulykke (frigjøring → L4). § 12-dokumentasjon → `fel-generelt`. In for B16 → `vern-selektivitet`. Kontekst «bevisstløs + live klemme» avgjør L4.

Praktisk montørscenario
Eksamen viser fire spørsmålstyper om tavle. Montør klassifiserer: planlagt arbeid → avspenning/LOTO-modul; måling → måling; bevisstløs i kontakt → L4-sekvens; § 12 → FEL. Unngå å svare verndimensjonering på førstehjelp-stem.

⚠️ Typisk eksamensfelle
Alle alternativer handler om «230 V tavle» — kandidaten må lese **situasjon**, ikke spenning alene. § 12 og In for B16 høres faglig riktige ut i elektromodulen.

Hvorfor de andre alternativene er feil
• «Hvordan dokumentere § 12?» — Dokumentere § 12 er ansvar/FEL (`fel-generelt`) — ikke rekkefølge ved akutt bevisstløs i live klemme.
• «Hvilket In for B16?» — In for B16 er verndimensjonering (`vern-selektivitet`) — irrelevant når kollega er bevisstløs med hånd på spenning.
• «Mål L–N før berøring av klemme?» — Måle L–N før berøring av klemme er forebyggende måleprosedyre (`maaling-feilsoking`) — ikke ulykkesrekkefølge L4.

Huskeregel
Bevisstløs + live kontakt → L4 førstehjelp-rekkefølge — ikke § 12, vern eller måling.

Hvordan tenke på eksamen
• Hva kandidaten bør se etter: Modulspørsmål: samme «230 V tavle»-kontekst, fire ulike spørsmålstyper — hvilket er L4?
• Ord som avslører riktig svar: «bevisstløs», «live klemme», «rekkefølge», «forstehjelp-elulykker» og «under ulykke».
• Distraktorer som ofte lurer: § 12, B16 og L–N-måling er alle elektro — men feil fase (forebygging/dokumentasjon vs. skade).
• Slik eliminerer du feil svar: Steg 1: Akutt person + spenning → L4. Steg 2: Strikk § 12 og vern. Steg 3: Strikk måling. Steg 4: Velg frigjørings-rekkefølge.

Teorikobling
Typiske eksamensoppgaver og feil (verneutstyr-forstehjelp/eksamen-feil-verneutstyr)
THEORY_VERNEUTSTYR_FORSTEHJELP_PHASE2.md § L6',
    metadata = '{"phase":2,"module_slug":"verneutstyr-forstehjelp","content_version":"1.0.1","explanation_version":"1.0.0","explanation_format":"micro_lesson","competence_ref":"K08","seed_key":"verneutstyr-forstehjelp/eksamen-feil-verneutstyr/VF38","sort_in_lesson":4,"question_id":"VF38","micro_lesson":{"correct_answer":"«Kollega bevisstløs med hånd på live klemme — rekkefølge?»","why_correct":"Spørsmålet «kollega bevisstløs med hånd på live klemme — rekkefølge?» hører til L4 (`forstehjelp-elulykker`) i denne modulen — det er ulykkesrespons, ikke dokumentasjon, verndimensjonering eller måling før berøring.","concept":"L6 tester modulidentifikasjon: «230 V tavle» kan bety forebygging (måling før arbeid → `maaling-feilsoking`) eller ulykke (frigjøring → L4). § 12-dokumentasjon → `fel-generelt`. In for B16 → `vern-selektivitet`. Kontekst «bevisstløs + live klemme» avgjør L4.","practical":"Eksamen viser fire spørsmålstyper om tavle. Montør klassifiserer: planlagt arbeid → avspenning/LOTO-modul; måling → måling; bevisstløs i kontakt → L4-sekvens; § 12 → FEL. Unngå å svare verndimensjonering på førstehjelp-stem.","exam_trap":"Alle alternativer handler om «230 V tavle» — kandidaten må lese **situasjon**, ikke spenning alene. § 12 og In for B16 høres faglig riktige ut i elektromodulen.","wrong_section_title":"Hvorfor de andre alternativene er feil","wrong_options":[{"option_text":"«Hvordan dokumentere § 12?»","reason":"Dokumentere § 12 er ansvar/FEL (`fel-generelt`) — ikke rekkefølge ved akutt bevisstløs i live klemme."},{"option_text":"«Hvilket In for B16?»","reason":"In for B16 er verndimensjonering (`vern-selektivitet`) — irrelevant når kollega er bevisstløs med hånd på spenning."},{"option_text":"«Mål L–N før berøring av klemme?»","reason":"Måle L–N før berøring av klemme er forebyggende måleprosedyre (`maaling-feilsoking`) — ikke ulykkesrekkefølge L4."}],"rule":"Bevisstløs + live kontakt → L4 førstehjelp-rekkefølge — ikke § 12, vern eller måling.","exam_strategy":{"look_for":"Modulspørsmål: samme «230 V tavle»-kontekst, fire ulike spørsmålstyper — hvilket er L4?","keywords":"«bevisstløs», «live klemme», «rekkefølge», «forstehjelp-elulykker» og «under ulykke».","traps":"§ 12, B16 og L–N-måling er alle elektro — men feil fase (forebygging/dokumentasjon vs. skade).","elimination":"Steg 1: Akutt person + spenning → L4. Steg 2: Strikk § 12 og vern. Steg 3: Strikk måling. Steg 4: Velg frigjørings-rekkefølge."},"theory":{"lesson_slug":"verneutstyr-forstehjelp/eksamen-feil-verneutstyr","lesson_title":"Typiske eksamensoppgaver og feil","theory_ref":"THEORY_VERNEUTSTYR_FORSTEHJELP_PHASE2.md § L6","competence_ref":"K08"}}}'::jsonb,
    updated_at = NOW()
  WHERE q.metadata->>'seed_key' = 'verneutstyr-forstehjelp/eksamen-feil-verneutstyr/VF38';

  GET DIAGNOSTICS updated_count = ROW_COUNT;
  total_updated := total_updated + updated_count;
  IF updated_count = 0 THEN
    RAISE WARNING 'No row updated for seed_key verneutstyr-forstehjelp/eksamen-feil-verneutstyr/VF38 (VF38)';
  END IF;

  -- verneutstyr-forstehjelp/eksamen-feil-verneutstyr/VF39
  UPDATE public.questions q
  SET
    explanation = 'Riktig svar: Klassifiser fase: forebygging eller skade allerede skjedd?

Hva spørsmålet egentlig tester
Steg 1 i 5-stegs sjekklisten for verneutstyr-scenario er å klassifisere fase: forebygging (arbeid planlagt, ingen skade ennå) eller skade allerede skjedd (frigjøring, 113, HLR). Uten dette velger kandidater feil modul — f.eks. LOTO vs. HLR eller § 12 vs. near miss.

Faglig forklaring
L6 eksamensstrategi: (1) fase, (2) modul, (3) eliminer distraktorer, (4) velg handling, (5) dobbeltsjekk nødnummer/rekkefølge. Eliminer § 12 distraktor kommer etter faseklassifisering — ikke som steg 1. Vernkarakteristikk og Iz-beregning er teknisk dimensjonering — irrelevant før fase er avklart.

Praktisk montørscenario
Scenario: «Kollega i tavle.» Steg 1: Er han skadet/bevisstløs eller planlegger vi arbeid? Førstnevnte → L4. «Bytte vern i live tavle» uten skade → avspenning-modul. «Nesten berøring» → near miss L5. Først fase — så modul.

⚠️ Typisk eksamensfelle
Hoppe rett til «eliminer § 12» eller «velg B16» uten å spørre om ulykke vs. planlagt arbeid. Kandidater som har pugget distraktorer feiler fase-skillet.

Hvorfor de andre alternativene er feil
• Eliminer distraktor «§ 12» — Eliminere § 12-distraktor er steg 2–3 etter du vet om spørsmålet gjelder FEL vs. ulykke — ikke første steg i sjekklisten.
• Velg vern B/C — Velge vernkarakteristikk er dimensjonering — kommer etter fase og modul er identifisert; irrelevant som steg 1 generelt.
• Regn ut Iz — Regne ut Iz er kabel/vern-koordinering — ikke første steg ved blandede verneutstyr-scenarioer på eksamen.

Huskeregel
Eksamen steg 1: forebygging eller skade skjedd? — deretter modul og eliminering.

Hvordan tenke på eksamen
• Hva kandidaten bør se etter: Anvendt spørsmål om 5-stegs sjekkliste — eksplisitt «steg 1». Tester metode før innhold.
• Ord som avslører riktig svar: «klassifiser fase», «forebygging», «skade skjedd», «5-stegs sjekkliste» og «steg 1».
• Distraktorer som ofte lurer: § 12, vernkarakteristikk og Iz er konkrete «handlinger» — frister før faseklassifisering.
• Slik eliminerer du feil svar: Steg 1 (meta): Fase først. Steg 2: Strikk vern og Iz som steg 1. Steg 3: Strikk § 12-eliminering som steg 1. Steg 4: Velg forebygging vs. skade.

Teorikobling
Typiske eksamensoppgaver og feil (verneutstyr-forstehjelp/eksamen-feil-verneutstyr)
THEORY_VERNEUTSTYR_FORSTEHJELP_PHASE2.md § L6',
    metadata = '{"phase":2,"module_slug":"verneutstyr-forstehjelp","content_version":"1.0.1","explanation_version":"1.0.0","explanation_format":"micro_lesson","competence_ref":"K05","seed_key":"verneutstyr-forstehjelp/eksamen-feil-verneutstyr/VF39","sort_in_lesson":5,"question_id":"VF39","micro_lesson":{"correct_answer":"Klassifiser fase: forebygging eller skade allerede skjedd?","why_correct":"Steg 1 i 5-stegs sjekklisten for verneutstyr-scenario er å klassifisere fase: forebygging (arbeid planlagt, ingen skade ennå) eller skade allerede skjedd (frigjøring, 113, HLR). Uten dette velger kandidater feil modul — f.eks. LOTO vs. HLR eller § 12 vs. near miss.","concept":"L6 eksamensstrategi: (1) fase, (2) modul, (3) eliminer distraktorer, (4) velg handling, (5) dobbeltsjekk nødnummer/rekkefølge. Eliminer § 12 distraktor kommer etter faseklassifisering — ikke som steg 1. Vernkarakteristikk og Iz-beregning er teknisk dimensjonering — irrelevant før fase er avklart.","practical":"Scenario: «Kollega i tavle.» Steg 1: Er han skadet/bevisstløs eller planlegger vi arbeid? Førstnevnte → L4. «Bytte vern i live tavle» uten skade → avspenning-modul. «Nesten berøring» → near miss L5. Først fase — så modul.","exam_trap":"Hoppe rett til «eliminer § 12» eller «velg B16» uten å spørre om ulykke vs. planlagt arbeid. Kandidater som har pugget distraktorer feiler fase-skillet.","wrong_section_title":"Hvorfor de andre alternativene er feil","wrong_options":[{"option_text":"Eliminer distraktor «§ 12»","reason":"Eliminere § 12-distraktor er steg 2–3 etter du vet om spørsmålet gjelder FEL vs. ulykke — ikke første steg i sjekklisten."},{"option_text":"Velg vern B/C","reason":"Velge vernkarakteristikk er dimensjonering — kommer etter fase og modul er identifisert; irrelevant som steg 1 generelt."},{"option_text":"Regn ut Iz","reason":"Regne ut Iz er kabel/vern-koordinering — ikke første steg ved blandede verneutstyr-scenarioer på eksamen."}],"rule":"Eksamen steg 1: forebygging eller skade skjedd? — deretter modul og eliminering.","exam_strategy":{"look_for":"Anvendt spørsmål om 5-stegs sjekkliste — eksplisitt «steg 1». Tester metode før innhold.","keywords":"«klassifiser fase», «forebygging», «skade skjedd», «5-stegs sjekkliste» og «steg 1».","traps":"§ 12, vernkarakteristikk og Iz er konkrete «handlinger» — frister før faseklassifisering.","elimination":"Steg 1 (meta): Fase først. Steg 2: Strikk vern og Iz som steg 1. Steg 3: Strikk § 12-eliminering som steg 1. Steg 4: Velg forebygging vs. skade."},"theory":{"lesson_slug":"verneutstyr-forstehjelp/eksamen-feil-verneutstyr","lesson_title":"Typiske eksamensoppgaver og feil","theory_ref":"THEORY_VERNEUTSTYR_FORSTEHJELP_PHASE2.md § L6","competence_ref":"K05"}}}'::jsonb,
    updated_at = NOW()
  WHERE q.metadata->>'seed_key' = 'verneutstyr-forstehjelp/eksamen-feil-verneutstyr/VF39';

  GET DIAGNOSTICS updated_count = ROW_COUNT;
  total_updated := total_updated + updated_count;
  IF updated_count = 0 THEN
    RAISE WARNING 'No row updated for seed_key verneutstyr-forstehjelp/eksamen-feil-verneutstyr/VF39 (VF39)';
  END IF;

  -- verneutstyr-forstehjelp/eksamen-feil-verneutstyr/VF40
  UPDATE public.questions q
  SET
    explanation = 'Riktig svar: Kjøl brannskade med kjølig vann ca. 10–20 min, dekk til — ikke punkter blærer; ring 113 ved tvil om skadeomfang

Hva spørsmålet egentlig tester
Etter lysbue med slukket flamme på jakke, våken person med normal pust og brannskade på underarm: kjøl skaden med kjølig vann ca. 10–20 minutter, dekk til, ikke punkter blærer, ring 113 ved tvil om skadeomfang. Arc kan gi dype brannskader selv ved «liten» flamme — medisinsk vurdering ved tvil.

Faglig forklaring
L4/L6 brannskade etter el-hendelse: skadebegrensning når spenning borte og person våken. Punktering av blærer øker infeksjonsrisiko — feil førstehjelp. § 12 og RCD-bytt er modulfeil. 113 ved tvil — ikke 110 med mindre brann pågår; flammen er allerede slukket.

Praktisk montørscenario
Montør fikk lysbue, slukket jakke, underarm rød med blærer. Puster normalt, våken. Kollega kjøler med lunkent rennende vann 15 min, dekker med ren bandasje, ringer 113 for vurdering av arc-brannskade (kan være dypere enn den ser). Fortsetter ikke jobb uten legevurdering.

⚠️ Typisk eksamensfelle
«Punkter blærer» er klassisk feil fra gammelt råd. «Bytt RCD» og «§ 12 og fortsett» er teknisk distraktor etter at medisinsk fase gjelder. v1.0.1 unngår 110+113 tvetydighet — fokus kjøling + 113 ved tvil.

Hvorfor de andre alternativene er feil
• Punkter eventuelle blærer for å slippe væske — Punktering av blærer anbefales ikke — øker infeksjon og smerte; kjøling og dekk til er riktig.
• Signer § 12 og fortsett jobben — § 12-signering og fortsette jobben ignorerer brannskade etter arc — personen trenger vurdering, ikke produksjon.
• Bytt RCD til 10 mA — Bytte RCD til 10 mA er teknisk tiltak i anlegg — det er ikke førstehjelp for eksisterende brannskade på underarm.

Huskeregel
Arc-brannskade: kjøl 10–20 min, dekk til, ikke punkter — 113 ved tvil om omfang.

Hvordan tenke på eksamen
• Hva kandidaten bør se etter: Scenario etter slukket flamme: våken, normal pust, brannskade underarm, spenning borte. Tester brannskade-førstehjelp, ikke el-akutt.
• Ord som avslører riktig svar: «kjøl med vann», «10–20 min», «ikke punkter blærer», «113 ved tvil» og «arc/lys bue».
• Distraktorer som ofte lurer: Blærepunktering, § 12+jobb og RCD-bytt er hoveddistraktorer.
• Slik eliminerer du feil svar: Steg 1: Person våken med brannskade → kjøling. Steg 2: Strikk punktering og RCD. Steg 3: Strikk fortsett jobb. Steg 4: Velg kjøl-dekk-113 ved tvil.

Teorikobling
Typiske eksamensoppgaver og feil (verneutstyr-forstehjelp/eksamen-feil-verneutstyr)
THEORY_VERNEUTSTYR_FORSTEHJELP_PHASE2.md § L6',
    metadata = '{"phase":2,"module_slug":"verneutstyr-forstehjelp","content_version":"1.0.1","explanation_version":"1.0.0","explanation_format":"micro_lesson","competence_ref":"K05","seed_key":"verneutstyr-forstehjelp/eksamen-feil-verneutstyr/VF40","sort_in_lesson":6,"question_id":"VF40","micro_lesson":{"correct_answer":"Kjøl brannskade med kjølig vann ca. 10–20 min, dekk til — ikke punkter blærer; ring 113 ved tvil om skadeomfang","why_correct":"Etter lysbue med slukket flamme på jakke, våken person med normal pust og brannskade på underarm: kjøl skaden med kjølig vann ca. 10–20 minutter, dekk til, ikke punkter blærer, ring 113 ved tvil om skadeomfang. Arc kan gi dype brannskader selv ved «liten» flamme — medisinsk vurdering ved tvil.","concept":"L4/L6 brannskade etter el-hendelse: skadebegrensning når spenning borte og person våken. Punktering av blærer øker infeksjonsrisiko — feil førstehjelp. § 12 og RCD-bytt er modulfeil. 113 ved tvil — ikke 110 med mindre brann pågår; flammen er allerede slukket.","practical":"Montør fikk lysbue, slukket jakke, underarm rød med blærer. Puster normalt, våken. Kollega kjøler med lunkent rennende vann 15 min, dekker med ren bandasje, ringer 113 for vurdering av arc-brannskade (kan være dypere enn den ser). Fortsetter ikke jobb uten legevurdering.","exam_trap":"«Punkter blærer» er klassisk feil fra gammelt råd. «Bytt RCD» og «§ 12 og fortsett» er teknisk distraktor etter at medisinsk fase gjelder. v1.0.1 unngår 110+113 tvetydighet — fokus kjøling + 113 ved tvil.","wrong_section_title":"Hvorfor de andre alternativene er feil","wrong_options":[{"option_text":"Punkter eventuelle blærer for å slippe væske","reason":"Punktering av blærer anbefales ikke — øker infeksjon og smerte; kjøling og dekk til er riktig."},{"option_text":"Signer § 12 og fortsett jobben","reason":"§ 12-signering og fortsette jobben ignorerer brannskade etter arc — personen trenger vurdering, ikke produksjon."},{"option_text":"Bytt RCD til 10 mA","reason":"Bytte RCD til 10 mA er teknisk tiltak i anlegg — det er ikke førstehjelp for eksisterende brannskade på underarm."}],"rule":"Arc-brannskade: kjøl 10–20 min, dekk til, ikke punkter — 113 ved tvil om omfang.","exam_strategy":{"look_for":"Scenario etter slukket flamme: våken, normal pust, brannskade underarm, spenning borte. Tester brannskade-førstehjelp, ikke el-akutt.","keywords":"«kjøl med vann», «10–20 min», «ikke punkter blærer», «113 ved tvil» og «arc/lys bue».","traps":"Blærepunktering, § 12+jobb og RCD-bytt er hoveddistraktorer.","elimination":"Steg 1: Person våken med brannskade → kjøling. Steg 2: Strikk punktering og RCD. Steg 3: Strikk fortsett jobb. Steg 4: Velg kjøl-dekk-113 ved tvil."},"theory":{"lesson_slug":"verneutstyr-forstehjelp/eksamen-feil-verneutstyr","lesson_title":"Typiske eksamensoppgaver og feil","theory_ref":"THEORY_VERNEUTSTYR_FORSTEHJELP_PHASE2.md § L6","competence_ref":"K05"}}}'::jsonb,
    updated_at = NOW()
  WHERE q.metadata->>'seed_key' = 'verneutstyr-forstehjelp/eksamen-feil-verneutstyr/VF40';

  GET DIAGNOSTICS updated_count = ROW_COUNT;
  total_updated := total_updated + updated_count;
  IF updated_count = 0 THEN
    RAISE WARNING 'No row updated for seed_key verneutstyr-forstehjelp/eksamen-feil-verneutstyr/VF40 (VF40)';
  END IF;

  IF total_updated <> 40 THEN
    RAISE WARNING 'Expected 40 explanation updates, got %', total_updated;
  END IF;
END $$;

-- Verification
SELECT COUNT(*) AS with_micro_lesson
FROM public.questions
WHERE metadata->>'phase' = '2'
  AND metadata->>'module_slug' = 'verneutstyr-forstehjelp'
  AND metadata->'micro_lesson' IS NOT NULL;
-- Expected: 40

SELECT COUNT(*) AS explanation_v2
FROM public.questions
WHERE metadata->>'explanation_version' = '1.0.0'
  AND metadata->>'module_slug' = 'verneutstyr-forstehjelp';
-- Expected: 40