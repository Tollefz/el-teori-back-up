-- Phase 2 FEL generelt micro-lesson explanations v1 (source V2 · explanation_version 2.0.0)
-- Run AFTER phase2_fel_generelt_questions.sql
-- Source: docs/QUIZ_EXPLANATIONS_FEL_GENERELT_V2.md (approved 40/40 PASS)
-- Regenerate: node scripts/generate_phase2_fel_generelt_seed.mjs

DO $$
DECLARE
  updated_count INTEGER := 0;
  total_updated INTEGER := 0;
BEGIN
  -- fel-generelt/fel-formal-ansvar/FG01
  UPDATE public.questions q
  SET
    explanation = 'Riktig svar: **Fast installasjon/endring omfattes av FEL** — faglig arbeid krever planlegging, utførelse og dokumentasjon etter virksomhetens rutiner

Hvorfor riktig svar er riktig
Et nytt stikk på soverom er endring av fast installasjon — uansett at det «bare» er ett hull. FEL gjelder for lavspenningsanlegg gjennom hele livsløpet, inkludert endringer i bolig. Montøren er der som del av registrert virksomhet, og virksomheten skal sikre planlegging, forsvarlig utførelse og dokumentasjon etter rutiner. Romstørrelse eller enkelthet endrer ikke at arbeidet er faglig installasjon under FEL.

Hva konseptet betyr
FELs virkeområde omfatter fast installert utstyr og tilhørende ledninger — ikke bare store prosjekter eller nybygg. Faglig arbeid krever registrert elvirksomhet med faglig ansvarlig. Montøren handler på vegne av virksomheten og kan ikke behandle FEL som valgfritt fordi eieren presser på hast. Type arbeid (endring av anlegg) avgjør plikt, ikke jobbens omfang i kvadratmeter.

Praktisk eksempel fra elektrikerfaget
Montøren møter eier som vil ha stikk bak seng uten tegning. Han avklarer med formann at det skal planlegges: hvilken kurs, vern, kabelvei og dokumentasjon. Han utfører ikke «hurtig hull i vegg» uten at virksomhetens prosess er fulgt — selv om eieren sier det er en liten jobb.

⚠️ Typisk eksamensfelle
Kandidater tror FEL gjelder bare nybygg, næring eller «store» jobber. «Bare ett hull» og «lite rom» er bevisste distraktorer som tester om du skiller omfang fra virkeområde.

Hvorfor de andre svarene er feil
• Soverom er lite — FEL gjelder ikke — Romstørrelse er irrelevant for FEL. Endring av fast installasjon i bolig omfattes fullt ut — soverom har samme krav som stue eller kjøkken når det gjelder faglig utførelse og dokumentasjon.
• Eier kan gjøre jobben selv hvis montøren er med — Eiers tilstedeværelse gjør ikke ukyndig arbeid faglig. Nytt stikk er installasjon som skal utføres av registrert virksomhet — eier kan ikke «delta seg ut av» faglighetskravet.
• NEK 400 er valgfritt på soverom — NEK 400 er metode for å oppfylle FEL, ikke valgfritt per rom. FEL er bindende forskrift; avvik fra NEK krever dokumentert tilsvarende sikkerhet — det finnes ikke «soverom-unntak».

Huskeregel
Type arbeid avgjør FEL — ikke romstørrelse. Endring av fast installasjon = faglig virksomhet.

Hvordan tenke på teoriprøven
• Hva kandidaten bør se etter: Scenario der eier minimerer jobben («bare ett hull», «lite rom»). Kandidaten skal gjenkjenne endring av fast installasjon og velge FEL-plikt med planlegging og dokumentasjon.
• Ord som avslører riktig svar: «Fast installasjon», «endring», «planlegging, utførelse og dokumentasjon» og «virksomhetens rutiner» peker mot riktig svar.
• Distraktorer som ofte lurer: «Lite rom = ingen FEL» og «NEK valgfritt» er hovedfeller. «Eier kan gjøre det selv med montør til stede» frister kandidater som blander eierdeltakelse med faglighet.
• Slik eliminerer du feil svar: Steg 1: Er det endring av fast installasjon? Ja → FEL gjelder. Steg 2: Strikk romstørrelse og pris. Steg 3: Strikk «NEK valgfritt». Steg 4: Velg faglig prosess.

Teorikobling
Formål, ansvar og roller (fel-generelt/fel-formal-ansvar)
THEORY_FEL_GENERELT_PHASE2.md § L1',
    metadata = '{"phase":2,"module_slug":"fel-generelt","content_version":"1.0.1","explanation_version":"2.0.0","explanation_format":"micro_lesson","competence_ref":"K05","seed_key":"fel-generelt/fel-formal-ansvar/FG01","sort_in_lesson":1,"question_id":"FG01","micro_lesson":{"correct_answer":"**Fast installasjon/endring omfattes av FEL** — faglig arbeid krever planlegging, utførelse og dokumentasjon etter virksomhetens rutiner","why_correct":"Et nytt stikk på soverom er endring av fast installasjon — uansett at det «bare» er ett hull. FEL gjelder for lavspenningsanlegg gjennom hele livsløpet, inkludert endringer i bolig. Montøren er der som del av registrert virksomhet, og virksomheten skal sikre planlegging, forsvarlig utførelse og dokumentasjon etter rutiner. Romstørrelse eller enkelthet endrer ikke at arbeidet er faglig installasjon under FEL.","concept":"FELs virkeområde omfatter fast installert utstyr og tilhørende ledninger — ikke bare store prosjekter eller nybygg. Faglig arbeid krever registrert elvirksomhet med faglig ansvarlig. Montøren handler på vegne av virksomheten og kan ikke behandle FEL som valgfritt fordi eieren presser på hast. Type arbeid (endring av anlegg) avgjør plikt, ikke jobbens omfang i kvadratmeter.","practical":"Montøren møter eier som vil ha stikk bak seng uten tegning. Han avklarer med formann at det skal planlegges: hvilken kurs, vern, kabelvei og dokumentasjon. Han utfører ikke «hurtig hull i vegg» uten at virksomhetens prosess er fulgt — selv om eieren sier det er en liten jobb.","exam_trap":"Kandidater tror FEL gjelder bare nybygg, næring eller «store» jobber. «Bare ett hull» og «lite rom» er bevisste distraktorer som tester om du skiller omfang fra virkeområde.","wrong_section_title":"Hvorfor de andre svarene er feil","wrong_options":[{"option_text":"Soverom er lite — FEL gjelder ikke","reason":"Romstørrelse er irrelevant for FEL. Endring av fast installasjon i bolig omfattes fullt ut — soverom har samme krav som stue eller kjøkken når det gjelder faglig utførelse og dokumentasjon."},{"option_text":"Eier kan gjøre jobben selv hvis montøren er med","reason":"Eiers tilstedeværelse gjør ikke ukyndig arbeid faglig. Nytt stikk er installasjon som skal utføres av registrert virksomhet — eier kan ikke «delta seg ut av» faglighetskravet."},{"option_text":"NEK 400 er valgfritt på soverom","reason":"NEK 400 er metode for å oppfylle FEL, ikke valgfritt per rom. FEL er bindende forskrift; avvik fra NEK krever dokumentert tilsvarende sikkerhet — det finnes ikke «soverom-unntak»."}],"rule":"Type arbeid avgjør FEL — ikke romstørrelse. Endring av fast installasjon = faglig virksomhet.","exam_strategy":{"look_for":"Scenario der eier minimerer jobben («bare ett hull», «lite rom»). Kandidaten skal gjenkjenne endring av fast installasjon og velge FEL-plikt med planlegging og dokumentasjon.","keywords":"«Fast installasjon», «endring», «planlegging, utførelse og dokumentasjon» og «virksomhetens rutiner» peker mot riktig svar.","traps":"«Lite rom = ingen FEL» og «NEK valgfritt» er hovedfeller. «Eier kan gjøre det selv med montør til stede» frister kandidater som blander eierdeltakelse med faglighet.","elimination":"Steg 1: Er det endring av fast installasjon? Ja → FEL gjelder. Steg 2: Strikk romstørrelse og pris. Steg 3: Strikk «NEK valgfritt». Steg 4: Velg faglig prosess."},"theory":{"lesson_slug":"fel-generelt/fel-formal-ansvar","lesson_title":"Formål, ansvar og roller","theory_ref":"THEORY_FEL_GENERELT_PHASE2.md § L1","competence_ref":"K05"}}}'::jsonb,
    updated_at = NOW()
  WHERE q.metadata->>'seed_key' = 'fel-generelt/fel-formal-ansvar/FG01';

  GET DIAGNOSTICS updated_count = ROW_COUNT;
  total_updated := total_updated + updated_count;
  IF updated_count = 0 THEN
    RAISE WARNING 'No row updated for seed_key fel-generelt/fel-formal-ansvar/FG01 (FG01)';
  END IF;

  -- fel-generelt/fel-formal-ansvar/FG02
  UPDATE public.questions q
  SET
    explanation = 'Riktig svar: **Eier, prosjekterende og utførende virksomhet har ulike plikter etter FEL § 9** — hovedansvar for faglig utførelse ligger på **registrert virksomhet**

Hvorfor riktig svar er riktig
FEL § 9 fordeler ansvar mellom flere aktører — ikke én person. Eier/bruker har plikter knyttet til drift og oppbevaring av dokumentasjon. Prosjekterende virksomhet svarer for dimensjonering og valg. Utførende registrert virksomhet bærer hovedansvaret for faglig utførelse, kontroll og samsvarserklæring. Kommunen/tilsyn har tilsynsrolle, men er ikke «hovedansvarlig» for prosjektering og utførelse. Montøren utfører på vegne av virksomheten — alene er han ikke primæransvarlig etter § 9.

Hva konseptet betyr
§ 9 handler om hvem som er ansvarlig — ikke hva som skal dokumenteres ved ferdigstillelse (det er § 12). Ansvarskjeden i et næringsprosjekt involverer eier, prosjekterende, utførende virksomhet og montør i ulike roller. Registrert virksomhet med faglig ansvarlig er nøkkelen for faglig utførelse — ikke «den som skrur sist» eller kommunen generelt.

Praktisk eksempel fra elektrikerfaget
Ved nytt kontorbygg signerer faglig ansvarlig i installatørfirmaet samsvarserklæring etter kontroll. Prosjekterende leverer tegninger. Eier oppbevarer dokumentasjon for drift. Montøren kobler etter plan og stopper ved avvik — men § 12 signeres normalt av faglig ansvarlig, ikke montøren som standard.

⚠️ Typisk eksamensfelle
Kandidater velger «kun montøren» fordi han er synlig på byggeplassen, eller «ingen plikter» fordi anlegget er nytt og «ferdig godkjent». § 9 krever forståelse av hele ansvarskjeden.

Hvorfor de andre svarene er feil
• Eier, prosjekterende og utførende har **ingen** plikter etter nytt anlegg — Tvert imot har alle aktører plikter etter § 9 gjennom anleggets livsløp. «Nytt anlegg» fjerner ikke ansvar — det utløser snarere dokumentasjons- og meldeplikter.
• Kun kommunen — Kommunen/tilsyn har tilsynsmyndighet, men er ikke hovedansvarlig for faglig prosjektering og utførelse. Det er virksomheter etter § 9 som bærer utførelsesansvaret.
• Kun montøren som kobler — Montøren er viktig, men handler for registrert virksomhet. Hovedansvar for faglig utførelse ligger på virksomheten med faglig ansvarlig — ikke isolert på den enkelte montøren som kobler.

Huskeregel
§ 9 = hvem. Eier + prosjekterende + utførende virksomhet — ulike plikter. Faglig utførelse = registrert virksomhet.

Hvordan tenke på teoriprøven
• Hva kandidaten bør se etter: «Hvem har hovedansvar?»-spørsmål i prosjektscenario. Se etter § 9 og ansvarskjede — ikke teknisk vern eller dokumentasjon (§ 12).
• Ord som avslører riktig svar: «Ulike plikter etter § 9», «registrert virksomhet» og «faglig utførelse» er fasitmarkører.
• Distraktorer som ofte lurer: «Kun montøren» appellerer til synlig arbeid. «Kun kommunen» forveksler tilsyn med utførelsesansvar. «Ingen plikter» tester om kandidaten tror nytt = ferdig.
• Slik eliminerer du feil svar: Steg 1: Spørsmålet handler om ansvar → § 9. Steg 2: Flere roller, ikke én. Steg 3: Strikk kommunen alene og montøren alene. Steg 4: Velg virksomhet + ulike plikter.

Teorikobling
Formål, ansvar og roller (fel-generelt/fel-formal-ansvar)
THEORY_FEL_GENERELT_PHASE2.md § L1',
    metadata = '{"phase":2,"module_slug":"fel-generelt","content_version":"1.0.1","explanation_version":"2.0.0","explanation_format":"micro_lesson","competence_ref":"K05","seed_key":"fel-generelt/fel-formal-ansvar/FG02","sort_in_lesson":2,"question_id":"FG02","micro_lesson":{"correct_answer":"**Eier, prosjekterende og utførende virksomhet har ulike plikter etter FEL § 9** — hovedansvar for faglig utførelse ligger på **registrert virksomhet**","why_correct":"FEL § 9 fordeler ansvar mellom flere aktører — ikke én person. Eier/bruker har plikter knyttet til drift og oppbevaring av dokumentasjon. Prosjekterende virksomhet svarer for dimensjonering og valg. Utførende registrert virksomhet bærer hovedansvaret for faglig utførelse, kontroll og samsvarserklæring. Kommunen/tilsyn har tilsynsrolle, men er ikke «hovedansvarlig» for prosjektering og utførelse. Montøren utfører på vegne av virksomheten — alene er han ikke primæransvarlig etter § 9.","concept":"§ 9 handler om hvem som er ansvarlig — ikke hva som skal dokumenteres ved ferdigstillelse (det er § 12). Ansvarskjeden i et næringsprosjekt involverer eier, prosjekterende, utførende virksomhet og montør i ulike roller. Registrert virksomhet med faglig ansvarlig er nøkkelen for faglig utførelse — ikke «den som skrur sist» eller kommunen generelt.","practical":"Ved nytt kontorbygg signerer faglig ansvarlig i installatørfirmaet samsvarserklæring etter kontroll. Prosjekterende leverer tegninger. Eier oppbevarer dokumentasjon for drift. Montøren kobler etter plan og stopper ved avvik — men § 12 signeres normalt av faglig ansvarlig, ikke montøren som standard.","exam_trap":"Kandidater velger «kun montøren» fordi han er synlig på byggeplassen, eller «ingen plikter» fordi anlegget er nytt og «ferdig godkjent». § 9 krever forståelse av hele ansvarskjeden.","wrong_section_title":"Hvorfor de andre svarene er feil","wrong_options":[{"option_text":"Eier, prosjekterende og utførende har **ingen** plikter etter nytt anlegg","reason":"Tvert imot har alle aktører plikter etter § 9 gjennom anleggets livsløp. «Nytt anlegg» fjerner ikke ansvar — det utløser snarere dokumentasjons- og meldeplikter."},{"option_text":"Kun kommunen","reason":"Kommunen/tilsyn har tilsynsmyndighet, men er ikke hovedansvarlig for faglig prosjektering og utførelse. Det er virksomheter etter § 9 som bærer utførelsesansvaret."},{"option_text":"Kun montøren som kobler","reason":"Montøren er viktig, men handler for registrert virksomhet. Hovedansvar for faglig utførelse ligger på virksomheten med faglig ansvarlig — ikke isolert på den enkelte montøren som kobler."}],"rule":"§ 9 = hvem. Eier + prosjekterende + utførende virksomhet — ulike plikter. Faglig utførelse = registrert virksomhet.","exam_strategy":{"look_for":"«Hvem har hovedansvar?»-spørsmål i prosjektscenario. Se etter § 9 og ansvarskjede — ikke teknisk vern eller dokumentasjon (§ 12).","keywords":"«Ulike plikter etter § 9», «registrert virksomhet» og «faglig utførelse» er fasitmarkører.","traps":"«Kun montøren» appellerer til synlig arbeid. «Kun kommunen» forveksler tilsyn med utførelsesansvar. «Ingen plikter» tester om kandidaten tror nytt = ferdig.","elimination":"Steg 1: Spørsmålet handler om ansvar → § 9. Steg 2: Flere roller, ikke én. Steg 3: Strikk kommunen alene og montøren alene. Steg 4: Velg virksomhet + ulike plikter."},"theory":{"lesson_slug":"fel-generelt/fel-formal-ansvar","lesson_title":"Formål, ansvar og roller","theory_ref":"THEORY_FEL_GENERELT_PHASE2.md § L1","competence_ref":"K05"}}}'::jsonb,
    updated_at = NOW()
  WHERE q.metadata->>'seed_key' = 'fel-generelt/fel-formal-ansvar/FG02';

  GET DIAGNOSTICS updated_count = ROW_COUNT;
  total_updated := total_updated + updated_count;
  IF updated_count = 0 THEN
    RAISE WARNING 'No row updated for seed_key fel-generelt/fel-formal-ansvar/FG02 (FG02)';
  END IF;

  -- fel-generelt/fel-formal-ansvar/FG03
  UPDATE public.questions q
  SET
    explanation = 'Riktig svar: **Melding og samsvar håndteres av virksomhet/faglig ansvarlig etter rolle — montør utfører, leverer grunnlag og stopper ved avvik**

Hvorfor riktig svar er riktig
Byggherre prøver å flytte juridisk ansvar ned på montøren — det stemmer ikke med § 9. Samsvarserklæring signeres normalt av faglig ansvarlig eller den som er ansvarlig for utførelsen i virksomheten — montøren leverer grunnlag (måling, tegning, kontrollresultater). § 14-melding er virksomhetens plikt etter rolle, ikke montørens personlige standardoppgave. Montørens kjerneplikt er faglig utførelse, dokumentere grunnlag og stoppe ved avvik — ikke ta hele papir- og meldeansvaret alene fordi byggherre ber om det.

Hva konseptet betyr
Roller etter § 9 skiller hvem som erklærer samsvar, hvem som melder til tilsyn, og hvem som fysisk utfører. Montøren er utførende på vegne av virksomheten — ikke automatisk signatur og melder. Byggherre/eier har egne plikter (drift, oppbevaring § 13), men kan ikke «delegere bort» installatørens faglige plikter ved å si de har ingen. § 14 gjelder ved nytt/vesentlig endret anlegg — kontorbygg er ikke unntatt.

Praktisk eksempel fra elektrikerfaget
Montøren fullfører installasjon i kontorbygg, leverer målerapport og oppdatert enlinje til faglig ansvarlig. Bedriftens melderutine håndterer § 14 før oppstart — montøren fulgte rutinen, men signerte ikke § 12 selv. Da byggherre presser, eskalerer han til formann/faglig ansvarlig i stedet for å signere noe han ikke er rolle for.

⚠️ Typisk eksamensfelle
«Montøren kjenner anlegget best — derfor signerer og melder han» er klassisk distraktor. Eksamen tester om du kjenner rollefordeling, ikke hvem som var mest på jobben.

Hvorfor de andre svarene er feil
• Montøren har **alltid** personlig meldeplikt og signerer § 12 alene — Montøren signerer ikke § 12 «alltid» og har ikke automatisk personlig § 14-plikt. Det er virksomhet/faglig ansvarlig etter rolle — montøren leverer grunnlag og følger bedriftens rutiner.
• Byggherre håndterer alt — installatør har ingen plikter — Byggherre kan ikke fjerne installatørens § 9-plikter. Utførende virksomhet har ansvar for faglig utførelse, kontroll og dokumentasjon uavhengig av byggherres ønske om å «ta alt».
• § 14 gjelder ikke kontorbygg — § 14 gjelder ved etablering/endring av anlegg — ikke begrenset til bolig. Kontorbygg som nytt eller vesentlig endret anlegg kan utløse meldeplikt; «kontor» er ikke unntakskategori.

Huskeregel
Montør = utfør + dokumenter grunnlag + stopp. § 12 og § 14 = virksomhet/faglig ansvarlig etter rolle.

Hvordan tenke på teoriprøven
• Hva kandidaten bør se etter: Scenario der noen prøver å flytte signatur/melding ned på montøren eller bort fra installatør. Se etter § 9 rollefordeling.
• Ord som avslører riktig svar: «Virksomhet/faglig ansvarlig etter rolle», «leverer grunnlag» og «stopper ved avvik» peker mot riktig svar.
• Distraktorer som ofte lurer: «Montøren kjenner best = signerer» og «byggherre tar alt» er hovedfeller. «§ 14 gjelder ikke kontor» tester romtype-myter.
• Slik eliminerer du feil svar: Steg 1: Signatur/melding → virksomhetsrolle, ikke automatisk montør. Steg 2: Strikk «installatør ingen plikter». Steg 3: Strikk byggtype-unntak. Steg 4: Velg rollefordeling.

Teorikobling
Formål, ansvar og roller (fel-generelt/fel-formal-ansvar)
THEORY_FEL_GENERELT_PHASE2.md § L1',
    metadata = '{"phase":2,"module_slug":"fel-generelt","content_version":"1.0.1","explanation_version":"2.0.0","explanation_format":"micro_lesson","competence_ref":"K08","seed_key":"fel-generelt/fel-formal-ansvar/FG03","sort_in_lesson":3,"question_id":"FG03","micro_lesson":{"correct_answer":"**Melding og samsvar håndteres av virksomhet/faglig ansvarlig etter rolle — montør utfører, leverer grunnlag og stopper ved avvik**","why_correct":"Byggherre prøver å flytte juridisk ansvar ned på montøren — det stemmer ikke med § 9. Samsvarserklæring signeres normalt av faglig ansvarlig eller den som er ansvarlig for utførelsen i virksomheten — montøren leverer grunnlag (måling, tegning, kontrollresultater). § 14-melding er virksomhetens plikt etter rolle, ikke montørens personlige standardoppgave. Montørens kjerneplikt er faglig utførelse, dokumentere grunnlag og stoppe ved avvik — ikke ta hele papir- og meldeansvaret alene fordi byggherre ber om det.","concept":"Roller etter § 9 skiller hvem som erklærer samsvar, hvem som melder til tilsyn, og hvem som fysisk utfører. Montøren er utførende på vegne av virksomheten — ikke automatisk signatur og melder. Byggherre/eier har egne plikter (drift, oppbevaring § 13), men kan ikke «delegere bort» installatørens faglige plikter ved å si de har ingen. § 14 gjelder ved nytt/vesentlig endret anlegg — kontorbygg er ikke unntatt.","practical":"Montøren fullfører installasjon i kontorbygg, leverer målerapport og oppdatert enlinje til faglig ansvarlig. Bedriftens melderutine håndterer § 14 før oppstart — montøren fulgte rutinen, men signerte ikke § 12 selv. Da byggherre presser, eskalerer han til formann/faglig ansvarlig i stedet for å signere noe han ikke er rolle for.","exam_trap":"«Montøren kjenner anlegget best — derfor signerer og melder han» er klassisk distraktor. Eksamen tester om du kjenner rollefordeling, ikke hvem som var mest på jobben.","wrong_section_title":"Hvorfor de andre svarene er feil","wrong_options":[{"option_text":"Montøren har **alltid** personlig meldeplikt og signerer § 12 alene","reason":"Montøren signerer ikke § 12 «alltid» og har ikke automatisk personlig § 14-plikt. Det er virksomhet/faglig ansvarlig etter rolle — montøren leverer grunnlag og følger bedriftens rutiner."},{"option_text":"Byggherre håndterer alt — installatør har ingen plikter","reason":"Byggherre kan ikke fjerne installatørens § 9-plikter. Utførende virksomhet har ansvar for faglig utførelse, kontroll og dokumentasjon uavhengig av byggherres ønske om å «ta alt»."},{"option_text":"§ 14 gjelder ikke kontorbygg","reason":"§ 14 gjelder ved etablering/endring av anlegg — ikke begrenset til bolig. Kontorbygg som nytt eller vesentlig endret anlegg kan utløse meldeplikt; «kontor» er ikke unntakskategori."}],"rule":"Montør = utfør + dokumenter grunnlag + stopp. § 12 og § 14 = virksomhet/faglig ansvarlig etter rolle.","exam_strategy":{"look_for":"Scenario der noen prøver å flytte signatur/melding ned på montøren eller bort fra installatør. Se etter § 9 rollefordeling.","keywords":"«Virksomhet/faglig ansvarlig etter rolle», «leverer grunnlag» og «stopper ved avvik» peker mot riktig svar.","traps":"«Montøren kjenner best = signerer» og «byggherre tar alt» er hovedfeller. «§ 14 gjelder ikke kontor» tester romtype-myter.","elimination":"Steg 1: Signatur/melding → virksomhetsrolle, ikke automatisk montør. Steg 2: Strikk «installatør ingen plikter». Steg 3: Strikk byggtype-unntak. Steg 4: Velg rollefordeling."},"theory":{"lesson_slug":"fel-generelt/fel-formal-ansvar","lesson_title":"Formål, ansvar og roller","theory_ref":"THEORY_FEL_GENERELT_PHASE2.md § L1","competence_ref":"K08"}}}'::jsonb,
    updated_at = NOW()
  WHERE q.metadata->>'seed_key' = 'fel-generelt/fel-formal-ansvar/FG03';

  GET DIAGNOSTICS updated_count = ROW_COUNT;
  total_updated := total_updated + updated_count;
  IF updated_count = 0 THEN
    RAISE WARNING 'No row updated for seed_key fel-generelt/fel-formal-ansvar/FG03 (FG03)';
  END IF;

  -- fel-generelt/fel-formal-ansvar/FG04
  UPDATE public.questions q
  SET
    explanation = 'Riktig svar: **Stoppe og eskalere** — ordre som bryter FEL skal ikke utføres

Hvorfor riktig svar er riktig
Montøren kan ikke utføre arbeid som bryter FEL — verken fordi formann sier det eller eier vil ha det ferdig. Manglende RCD-krav på bad er brudd på forsvarlighetskrav. Montøren har plikt til å stoppe og eskalere til faglig ansvarlig/formann på nytt nivå — ikke «notere i dagbok» og gjøre det likevel. Eiers signatur kan ikke legalisere uforsvarlig installasjon. Formanns ansvar fjerner ikke montørens plikt til å stoppe ved brudd.

Hva konseptet betyr
Etter § 9 handler montøren på vegne av virksomheten, men har selvstendig plikt til å ikke utføre farlig eller uforsvarlig arbeid — styrket av AML og FSE. «Følg ordre» gjelder ikke når ordren bryter forskrift. Stopp og eskalering er faglig korrekt handling, ikke «å være vanskelig». Tekniske RCD-detaljer tilhører P1 `fel-forskrifter`, men prinsippet om stopp ved FEL-brudd er L1-kjerne.

Praktisk eksempel fra elektrikerfaget
Formann presser for ekstra uttak på bad uten RCD-beskyttelse. Montøren stopper, forklarer at krav ikke er oppfylt, og ber om utbedring av vern/RCD eller avklaring med faglig ansvarlig. Han dokumenterer avviket og utfører ikke koblingen — selv om eier står og venter.

⚠️ Typisk eksamensfelle
«Formann sa det — da utfører jeg» og «noter i dagbok» er vanlige feil. Kandidater tror hierarki overstyrer FEL — det gjør det ikke.

Hvorfor de andre svarene er feil
• Utføre — formann har ansvar — Formann har ansvar, men det fritar ikke montøren for plikt til å stoppe ved FEL-brudd. «Formann sa det» er ikke forsvarlig begrunnelse for å koble uten oppfylte krav.
• Utføre og notere i dagbok — Dagboknotat erstatter ikke forsvarlig utførelse. Å utføre og «dokumentere» bruddet er fortsatt brudd — notat gjør det ikke lovlig.
• Ringe eier og be om signatur — Eiers signatur kan ikke overstyre FEL. Privat avtale om å akseptere manglende beskyttelse er ugyldig som erstatning for forskriftskrav.

Huskeregel
Brudd på FEL = stopp og eskalér. Ingen signatur eller formann erstatter forskrift.

Hvordan tenke på teoriprøven
• Hva kandidaten bør se etter: Press-scenario: formann/eier vil ha ferdig nå til tross for manglende krav. Kandidaten skal velge stopp — ikke utførelse med unnskyldning.
• Ord som avslører riktig svar: «Stoppe og eskalere» og «ordre som bryter FEL» er tydelige fasitmarkører.
• Distraktorer som ofte lurer: «Formann har ansvar» og «noter i dagbok» appellerer til lojalitet og pragmatisme. «Eier signerer» tester om kandidaten tror avtale = forskrift.
• Slik eliminerer du feil svar: Steg 1: Er FEL brutt? Ja → ikke utfør. Steg 2: Strikk hierarki-unnskyldninger. Steg 3: Strikk dagbok og signatur. Steg 4: Velg stopp og eskalering.

Teorikobling
Formål, ansvar og roller (fel-generelt/fel-formal-ansvar)
THEORY_FEL_GENERELT_PHASE2.md § L1',
    metadata = '{"phase":2,"module_slug":"fel-generelt","content_version":"1.0.1","explanation_version":"2.0.0","explanation_format":"micro_lesson","competence_ref":"K05","seed_key":"fel-generelt/fel-formal-ansvar/FG04","sort_in_lesson":4,"question_id":"FG04","micro_lesson":{"correct_answer":"**Stoppe og eskalere** — ordre som bryter FEL skal ikke utføres","why_correct":"Montøren kan ikke utføre arbeid som bryter FEL — verken fordi formann sier det eller eier vil ha det ferdig. Manglende RCD-krav på bad er brudd på forsvarlighetskrav. Montøren har plikt til å stoppe og eskalere til faglig ansvarlig/formann på nytt nivå — ikke «notere i dagbok» og gjøre det likevel. Eiers signatur kan ikke legalisere uforsvarlig installasjon. Formanns ansvar fjerner ikke montørens plikt til å stoppe ved brudd.","concept":"Etter § 9 handler montøren på vegne av virksomheten, men har selvstendig plikt til å ikke utføre farlig eller uforsvarlig arbeid — styrket av AML og FSE. «Følg ordre» gjelder ikke når ordren bryter forskrift. Stopp og eskalering er faglig korrekt handling, ikke «å være vanskelig». Tekniske RCD-detaljer tilhører P1 `fel-forskrifter`, men prinsippet om stopp ved FEL-brudd er L1-kjerne.","practical":"Formann presser for ekstra uttak på bad uten RCD-beskyttelse. Montøren stopper, forklarer at krav ikke er oppfylt, og ber om utbedring av vern/RCD eller avklaring med faglig ansvarlig. Han dokumenterer avviket og utfører ikke koblingen — selv om eier står og venter.","exam_trap":"«Formann sa det — da utfører jeg» og «noter i dagbok» er vanlige feil. Kandidater tror hierarki overstyrer FEL — det gjør det ikke.","wrong_section_title":"Hvorfor de andre svarene er feil","wrong_options":[{"option_text":"Utføre — formann har ansvar","reason":"Formann har ansvar, men det fritar ikke montøren for plikt til å stoppe ved FEL-brudd. «Formann sa det» er ikke forsvarlig begrunnelse for å koble uten oppfylte krav."},{"option_text":"Utføre og notere i dagbok","reason":"Dagboknotat erstatter ikke forsvarlig utførelse. Å utføre og «dokumentere» bruddet er fortsatt brudd — notat gjør det ikke lovlig."},{"option_text":"Ringe eier og be om signatur","reason":"Eiers signatur kan ikke overstyre FEL. Privat avtale om å akseptere manglende beskyttelse er ugyldig som erstatning for forskriftskrav."}],"rule":"Brudd på FEL = stopp og eskalér. Ingen signatur eller formann erstatter forskrift.","exam_strategy":{"look_for":"Press-scenario: formann/eier vil ha ferdig nå til tross for manglende krav. Kandidaten skal velge stopp — ikke utførelse med unnskyldning.","keywords":"«Stoppe og eskalere» og «ordre som bryter FEL» er tydelige fasitmarkører.","traps":"«Formann har ansvar» og «noter i dagbok» appellerer til lojalitet og pragmatisme. «Eier signerer» tester om kandidaten tror avtale = forskrift.","elimination":"Steg 1: Er FEL brutt? Ja → ikke utfør. Steg 2: Strikk hierarki-unnskyldninger. Steg 3: Strikk dagbok og signatur. Steg 4: Velg stopp og eskalering."},"theory":{"lesson_slug":"fel-generelt/fel-formal-ansvar","lesson_title":"Formål, ansvar og roller","theory_ref":"THEORY_FEL_GENERELT_PHASE2.md § L1","competence_ref":"K05"}}}'::jsonb,
    updated_at = NOW()
  WHERE q.metadata->>'seed_key' = 'fel-generelt/fel-formal-ansvar/FG04';

  GET DIAGNOSTICS updated_count = ROW_COUNT;
  total_updated := total_updated + updated_count;
  IF updated_count = 0 THEN
    RAISE WARNING 'No row updated for seed_key fel-generelt/fel-formal-ansvar/FG04 (FG04)';
  END IF;

  -- fel-generelt/fel-formal-ansvar/FG05
  UPDATE public.questions q
  SET
    explanation = 'Riktig svar: **Ukyndig arbeid** — ny kurs er installasjon som krever **registrert virksomhet**

Hvorfor riktig svar er riktig
Ny kurs til garasje er etablering/endring av fast installasjon — faglig arbeid etter FEL. Det krever registrert elvirksomhet med faglig ansvarlig, ikke privatperson som tilbyr billig jobb. Erfaring uten registrering gjør det ikke faglig. Nabos egenansvarserklæring kan ikke erstatte lovkrav om faglig utførelse. Pris under 10 000 kr er ingen FEL-terskel — det finnes ikke «billig nok til å slippe».

Hva konseptet betyr
Faglig vs. ukyndig skille er sentralt i L1: faglig = registrert virksomhet. Ny kurs er typisk installasjonsarbeid — ikke «enkel bytteoppgave». Ukyndig arbeid kan gi tilsyn, erstatning og forsikringsproblemer. Halv pris endrer ikke juridisk status.

Praktisk eksempel fra elektrikerfaget
Nabo spør montøren i fritiden om garasjekurs «billig kontant». Montøren avviser privat og henviser til registrert firma — eller tar jobben gjennom arbeidsgiver med § 12, tegning og kontroll. Naboen kan ikke «signere bort» kravet om faglig virksomhet.

⚠️ Typisk eksamensfelle
«Erfaren elektriker» og «under 10 000 kr» er bevisste myter. Kandidater som jobber i bransjen kjenner folk «som kan det» — eksamen tester lov, ikke praksis i gråsonen.

Hvorfor de andre svarene er feil
• OK hvis han er erfaren elektriker — Erfaring uten registrert virksomhet er fortsatt ukyndig arbeid for ny kurs. Fagbrev alene hjelper ikke hvis personen ikke opererer gjennom registrert elvirksomhet.
• OK hvis nabo signerer eget ansvar — Privat ansvarserklæring kan ikke erstatte FELs krav om faglig utførelse av installasjon. Naboen kan ikke lovlig kjøpe seg ut av ukyndig arbeid med signatur.
• OK hvis det er under 10 000 kr — Det finnes ingen generell prisgrense i FEL for når installasjon slipper faglighetskrav. «Under 10 000 kr» er eksamensmyte — distraktor fra review-notat U1.

Huskeregel
Ny kurs = faglig = registrert virksomhet. Erfaring, signatur og pris endrer ikke det.

Hvordan tenke på teoriprøven
• Hva kandidaten bør se etter: Privatperson tilbyr installasjon (ny kurs, garasje, halv pris). Klassifiser som faglig/ukyndig — ikke «praktisk løsning».
• Ord som avslører riktig svar: «Ukyndig arbeid», «registrert virksomhet» og «installasjon» peker mot riktig svar.
• Distraktorer som ofte lurer: «Erfaren elektriker» er sterkest — kandidater kjenner dyktige folk uten firma. Pris og signatur er sekundære myter.
• Slik eliminerer du feil svar: Steg 1: Ny kurs = installasjon. Steg 2: Krever registrert virksomhet. Steg 3: Strikk erfaring, signatur, pris. Steg 4: Velg ukyndig arbeid.

Teorikobling
Formål, ansvar og roller (fel-generelt/fel-formal-ansvar)
THEORY_FEL_GENERELT_PHASE2.md § L1',
    metadata = '{"phase":2,"module_slug":"fel-generelt","content_version":"1.0.1","explanation_version":"2.0.0","explanation_format":"micro_lesson","competence_ref":"K05","seed_key":"fel-generelt/fel-formal-ansvar/FG05","sort_in_lesson":5,"question_id":"FG05","micro_lesson":{"correct_answer":"**Ukyndig arbeid** — ny kurs er installasjon som krever **registrert virksomhet**","why_correct":"Ny kurs til garasje er etablering/endring av fast installasjon — faglig arbeid etter FEL. Det krever registrert elvirksomhet med faglig ansvarlig, ikke privatperson som tilbyr billig jobb. Erfaring uten registrering gjør det ikke faglig. Nabos egenansvarserklæring kan ikke erstatte lovkrav om faglig utførelse. Pris under 10 000 kr er ingen FEL-terskel — det finnes ikke «billig nok til å slippe».","concept":"Faglig vs. ukyndig skille er sentralt i L1: faglig = registrert virksomhet. Ny kurs er typisk installasjonsarbeid — ikke «enkel bytteoppgave». Ukyndig arbeid kan gi tilsyn, erstatning og forsikringsproblemer. Halv pris endrer ikke juridisk status.","practical":"Nabo spør montøren i fritiden om garasjekurs «billig kontant». Montøren avviser privat og henviser til registrert firma — eller tar jobben gjennom arbeidsgiver med § 12, tegning og kontroll. Naboen kan ikke «signere bort» kravet om faglig virksomhet.","exam_trap":"«Erfaren elektriker» og «under 10 000 kr» er bevisste myter. Kandidater som jobber i bransjen kjenner folk «som kan det» — eksamen tester lov, ikke praksis i gråsonen.","wrong_section_title":"Hvorfor de andre svarene er feil","wrong_options":[{"option_text":"OK hvis han er erfaren elektriker","reason":"Erfaring uten registrert virksomhet er fortsatt ukyndig arbeid for ny kurs. Fagbrev alene hjelper ikke hvis personen ikke opererer gjennom registrert elvirksomhet."},{"option_text":"OK hvis nabo signerer eget ansvar","reason":"Privat ansvarserklæring kan ikke erstatte FELs krav om faglig utførelse av installasjon. Naboen kan ikke lovlig kjøpe seg ut av ukyndig arbeid med signatur."},{"option_text":"OK hvis det er under 10 000 kr","reason":"Det finnes ingen generell prisgrense i FEL for når installasjon slipper faglighetskrav. «Under 10 000 kr» er eksamensmyte — distraktor fra review-notat U1."}],"rule":"Ny kurs = faglig = registrert virksomhet. Erfaring, signatur og pris endrer ikke det.","exam_strategy":{"look_for":"Privatperson tilbyr installasjon (ny kurs, garasje, halv pris). Klassifiser som faglig/ukyndig — ikke «praktisk løsning».","keywords":"«Ukyndig arbeid», «registrert virksomhet» og «installasjon» peker mot riktig svar.","traps":"«Erfaren elektriker» er sterkest — kandidater kjenner dyktige folk uten firma. Pris og signatur er sekundære myter.","elimination":"Steg 1: Ny kurs = installasjon. Steg 2: Krever registrert virksomhet. Steg 3: Strikk erfaring, signatur, pris. Steg 4: Velg ukyndig arbeid."},"theory":{"lesson_slug":"fel-generelt/fel-formal-ansvar","lesson_title":"Formål, ansvar og roller","theory_ref":"THEORY_FEL_GENERELT_PHASE2.md § L1","competence_ref":"K05"}}}'::jsonb,
    updated_at = NOW()
  WHERE q.metadata->>'seed_key' = 'fel-generelt/fel-formal-ansvar/FG05';

  GET DIAGNOSTICS updated_count = ROW_COUNT;
  total_updated := total_updated + updated_count;
  IF updated_count = 0 THEN
    RAISE WARNING 'No row updated for seed_key fel-generelt/fel-formal-ansvar/FG05 (FG05)';
  END IF;

  -- fel-generelt/fel-formal-ansvar/FG06
  UPDATE public.questions q
  SET
    explanation = 'Riktig svar: **§ 9 = ansvar (hvem)** · **§ 12 = kontroll, samsvarserklæring og overlevering (hva ved ferdigstillelse/endring)**

Hvorfor riktig svar er riktig
§ 9 svarer på hvem som er ansvarlig — eier, prosjekterende, utførende virksomhet, roller. § 12 svarer på hva som skal skje ved ferdigstillelse eller endring: kontroll, samsvarserklæring, overlevering til eier. Å bytte om disse er en av de vanligste FEL-feilene på ELE3030. § 12 gjelder også endring — ikke bare nybygg.

Hva konseptet betyr
Tenk «hvem vs. hva»: § 9 = ansvarskjede og roller. § 12 = dokumentasjon og kontroll ved ferdig jobb. Montøren leverer grunnlag (§ 12-kontekst), men signatur er typisk faglig ansvarlig (§ 9-rolle). Blanding skaper feil svar på både ansvarsspørsmål og dokumentspørsmål.

Praktisk eksempel fra elektrikerfaget
Etter garasjekurs: faglig ansvarlig (§ 9-rolle) utsteder samsvarserklæring etter kontroll (§ 12-krav). Montøren forstår at «hvem signerer?» er § 9/rolle, mens «hva må være gjort før signatur?» er § 12/kontroll — to ulike spørsmål.

⚠️ Typisk eksamensfelle
Kandidater bytter om § 9 og § 12, eller tror § 12 kun gjelder nybygg. «Begge regulerer samsvarserklæring» forveksler at § 12 inneholder erklæringen med at § 9 fordeler hvem som er ansvarlig.

Hvorfor de andre svarene er feil
• § 9 = kontroll · § 12 = ansvar — Dette er omvendt. § 9 = ansvar (hvem). § 12 = kontroll og samsvar (hva ved ferdigstillelse). Klassisk paragraf-blanding på eksamen.
• Begge regulerer samsvarserklæring — § 12 regulerer samsvarserklæring og kontroll. § 9 regulerer ansvar — hvem som skal sørge for at § 12 oppfylles, ikke selve erklæringsteksten.
• § 12 gjelder bare nybygg — § 12 gjelder ved ferdigstillelse og endring av anlegg — garasjekurs, bad, vaskerom inkludert. «Bare nybygg» er vanlig myte.

Huskeregel
§ 9 = hvem. § 12 = hva ved ferdig/endring. Ikke bytt om.

Hvordan tenke på teoriprøven
• Hva kandidaten bør se etter: Direkte sammenligning av § 9 og § 12. Spør «hvem?» → § 9. Spør «kontroll/samsvar/overlevering?» → § 12.
• Ord som avslører riktig svar: «Ansvar (hvem)» vs. «kontroll, samsvarserklæring og overlevering» er eksakt riktig par.
• Distraktorer som ofte lurer: Omvendt par (§ 9 = kontroll) fanger kandidater som har hørt begge paragrafer men ikke skilt dem. «Bare nybygg» tester endringsforståelse.
• Slik eliminerer du feil svar: Steg 1: Hvem → § 9. Steg 2: Hva ved ferdig → § 12. Steg 3: Strikk omvendt par. Steg 4: Strikk «bare nybygg».

Teorikobling
Formål, ansvar og roller (fel-generelt/fel-formal-ansvar)
THEORY_FEL_GENERELT_PHASE2.md § L1',
    metadata = '{"phase":2,"module_slug":"fel-generelt","content_version":"1.0.1","explanation_version":"2.0.0","explanation_format":"micro_lesson","competence_ref":"K08","seed_key":"fel-generelt/fel-formal-ansvar/FG06","sort_in_lesson":6,"question_id":"FG06","micro_lesson":{"correct_answer":"**§ 9 = ansvar (hvem)** · **§ 12 = kontroll, samsvarserklæring og overlevering (hva ved ferdigstillelse/endring)**","why_correct":"§ 9 svarer på hvem som er ansvarlig — eier, prosjekterende, utførende virksomhet, roller. § 12 svarer på hva som skal skje ved ferdigstillelse eller endring: kontroll, samsvarserklæring, overlevering til eier. Å bytte om disse er en av de vanligste FEL-feilene på ELE3030. § 12 gjelder også endring — ikke bare nybygg.","concept":"Tenk «hvem vs. hva»: § 9 = ansvarskjede og roller. § 12 = dokumentasjon og kontroll ved ferdig jobb. Montøren leverer grunnlag (§ 12-kontekst), men signatur er typisk faglig ansvarlig (§ 9-rolle). Blanding skaper feil svar på både ansvarsspørsmål og dokumentspørsmål.","practical":"Etter garasjekurs: faglig ansvarlig (§ 9-rolle) utsteder samsvarserklæring etter kontroll (§ 12-krav). Montøren forstår at «hvem signerer?» er § 9/rolle, mens «hva må være gjort før signatur?» er § 12/kontroll — to ulike spørsmål.","exam_trap":"Kandidater bytter om § 9 og § 12, eller tror § 12 kun gjelder nybygg. «Begge regulerer samsvarserklæring» forveksler at § 12 inneholder erklæringen med at § 9 fordeler hvem som er ansvarlig.","wrong_section_title":"Hvorfor de andre svarene er feil","wrong_options":[{"option_text":"§ 9 = kontroll · § 12 = ansvar","reason":"Dette er omvendt. § 9 = ansvar (hvem). § 12 = kontroll og samsvar (hva ved ferdigstillelse). Klassisk paragraf-blanding på eksamen."},{"option_text":"Begge regulerer samsvarserklæring","reason":"§ 12 regulerer samsvarserklæring og kontroll. § 9 regulerer ansvar — hvem som skal sørge for at § 12 oppfylles, ikke selve erklæringsteksten."},{"option_text":"§ 12 gjelder bare nybygg","reason":"§ 12 gjelder ved ferdigstillelse og endring av anlegg — garasjekurs, bad, vaskerom inkludert. «Bare nybygg» er vanlig myte."}],"rule":"§ 9 = hvem. § 12 = hva ved ferdig/endring. Ikke bytt om.","exam_strategy":{"look_for":"Direkte sammenligning av § 9 og § 12. Spør «hvem?» → § 9. Spør «kontroll/samsvar/overlevering?» → § 12.","keywords":"«Ansvar (hvem)» vs. «kontroll, samsvarserklæring og overlevering» er eksakt riktig par.","traps":"Omvendt par (§ 9 = kontroll) fanger kandidater som har hørt begge paragrafer men ikke skilt dem. «Bare nybygg» tester endringsforståelse.","elimination":"Steg 1: Hvem → § 9. Steg 2: Hva ved ferdig → § 12. Steg 3: Strikk omvendt par. Steg 4: Strikk «bare nybygg»."},"theory":{"lesson_slug":"fel-generelt/fel-formal-ansvar","lesson_title":"Formål, ansvar og roller","theory_ref":"THEORY_FEL_GENERELT_PHASE2.md § L1","competence_ref":"K08"}}}'::jsonb,
    updated_at = NOW()
  WHERE q.metadata->>'seed_key' = 'fel-generelt/fel-formal-ansvar/FG06';

  GET DIAGNOSTICS updated_count = ROW_COUNT;
  total_updated := total_updated + updated_count;
  IF updated_count = 0 THEN
    RAISE WARNING 'No row updated for seed_key fel-generelt/fel-formal-ansvar/FG06 (FG06)';
  END IF;

  -- fel-generelt/dokumentasjon-fel/FG07
  UPDATE public.questions q
  SET
    explanation = 'Riktig svar: **Ja — endring av fast installasjon utløser § 12-plikt** etter kontroll

Hvorfor riktig svar er riktig
Ombygging av vaskerom med ny kurs og nytt vern er endring av fast installasjon — § 12 gjelder uavhengig av at «alt virker». FEL krever kontroll og prøving før samsvarserklæring utstedes; «det fungerer» er ikke dokumentasjon. Romstørrelse endrer ikke plikten. Kommunen er ikke «gatekeeper» for § 12 — plikten følger av FEL ved endring. Tegning alene erstatter ikke samsvarserklæring — tegning underbygger, erklæring bekrefter FEL-oppfyllelse.

Hva konseptet betyr
§ 12 er juridisk erklæring om at anlegget tilfredsstiller FEL ved ferdigstillelse/endring. L2 skiller samsvarserklæring fra teknisk tegning og internkontroll. Endring i vaskerom, bad eller garasje omfattes likt som større prosjekter — det er arbeidstype som teller. Eier skal motta erklæring og oppbevare den (§ 13).

Praktisk eksempel fra elektrikerfaget
Etter vaskerom-rehab måler montøren, oppdaterer enlinje og leverer grunnlag til faglig ansvarlig. Eier sier «lampe og stikk virker — er vi ferdige?» Montøren svarer: «Anlegget må kontrolleres og samsvarserklæres etter § 12 før vi er faglig ferdige — tegning og målerapport er grunnlag, ikke erstatning.»

⚠️ Typisk eksamensfelle
«Vaskerom er lite rom» og «tegning holder» er klassiske L2-feller. «Kun hvis kommunen krever det» forveksler § 14 melding med § 12 samsvar.

Hvorfor de andre svarene er feil
• Nei — vaskerom er lite rom — Romstørrelse er irrelevant. Endring av fast installasjon utløser § 12 uansett om det er vaskerom, bod eller kjeller.
• Ja — men **kun** hvis kommunen krever det — § 12-plikt følger av FEL ved endring — ikke av kommunens skjønn. § 14 melding er separat spørsmål (før arbeid).
• Nei — tegning holder — Tegning dokumenterer hva som er bygget — samsvarserklæring bekrefter at krav er oppfylt. Begge kan være nødvendige, men tegning erstatter ikke § 12.

Huskeregel
Endring + ferdig = kontroll → § 12. «Det virker» ≠ samsvar.

Hvordan tenke på teoriprøven
• Hva kandidaten bør se etter: Eier minimerer etter endring («lite rom», «virker»). Velg § 12-plikt etter kontroll.
• Ord som avslører riktig svar: «Endring av fast installasjon», «§ 12-plikt etter kontroll».
• Distraktorer som ofte lurer: Romstørrelse, kommunen som vilkår, tegning som erstatning.
• Slik eliminerer du feil svar: Steg 1: Endring av anlegg? Ja. Steg 2: § 12 gjelder. Steg 3: Strikk størrelse/kommune/tegning alene.

Teorikobling
Dokumentasjon og samsvar (fel-generelt/dokumentasjon-fel)
THEORY_FEL_GENERELT_PHASE2.md § L2',
    metadata = '{"phase":2,"module_slug":"fel-generelt","content_version":"1.0.1","explanation_version":"2.0.0","explanation_format":"micro_lesson","competence_ref":"K08","seed_key":"fel-generelt/dokumentasjon-fel/FG07","sort_in_lesson":1,"question_id":"FG07","micro_lesson":{"correct_answer":"**Ja — endring av fast installasjon utløser § 12-plikt** etter kontroll","why_correct":"Ombygging av vaskerom med ny kurs og nytt vern er endring av fast installasjon — § 12 gjelder uavhengig av at «alt virker». FEL krever kontroll og prøving før samsvarserklæring utstedes; «det fungerer» er ikke dokumentasjon. Romstørrelse endrer ikke plikten. Kommunen er ikke «gatekeeper» for § 12 — plikten følger av FEL ved endring. Tegning alene erstatter ikke samsvarserklæring — tegning underbygger, erklæring bekrefter FEL-oppfyllelse.","concept":"§ 12 er juridisk erklæring om at anlegget tilfredsstiller FEL ved ferdigstillelse/endring. L2 skiller samsvarserklæring fra teknisk tegning og internkontroll. Endring i vaskerom, bad eller garasje omfattes likt som større prosjekter — det er arbeidstype som teller. Eier skal motta erklæring og oppbevare den (§ 13).","practical":"Etter vaskerom-rehab måler montøren, oppdaterer enlinje og leverer grunnlag til faglig ansvarlig. Eier sier «lampe og stikk virker — er vi ferdige?» Montøren svarer: «Anlegget må kontrolleres og samsvarserklæres etter § 12 før vi er faglig ferdige — tegning og målerapport er grunnlag, ikke erstatning.»","exam_trap":"«Vaskerom er lite rom» og «tegning holder» er klassiske L2-feller. «Kun hvis kommunen krever det» forveksler § 14 melding med § 12 samsvar.","wrong_section_title":"Hvorfor de andre svarene er feil","wrong_options":[{"option_text":"Nei — vaskerom er lite rom","reason":"Romstørrelse er irrelevant. Endring av fast installasjon utløser § 12 uansett om det er vaskerom, bod eller kjeller."},{"option_text":"Ja — men **kun** hvis kommunen krever det","reason":"§ 12-plikt følger av FEL ved endring — ikke av kommunens skjønn. § 14 melding er separat spørsmål (før arbeid)."},{"option_text":"Nei — tegning holder","reason":"Tegning dokumenterer hva som er bygget — samsvarserklæring bekrefter at krav er oppfylt. Begge kan være nødvendige, men tegning erstatter ikke § 12."}],"rule":"Endring + ferdig = kontroll → § 12. «Det virker» ≠ samsvar.","exam_strategy":{"look_for":"Eier minimerer etter endring («lite rom», «virker»). Velg § 12-plikt etter kontroll.","keywords":"«Endring av fast installasjon», «§ 12-plikt etter kontroll».","traps":"Romstørrelse, kommunen som vilkår, tegning som erstatning.","elimination":"Steg 1: Endring av anlegg? Ja. Steg 2: § 12 gjelder. Steg 3: Strikk størrelse/kommune/tegning alene."},"theory":{"lesson_slug":"fel-generelt/dokumentasjon-fel","lesson_title":"Dokumentasjon og samsvar","theory_ref":"THEORY_FEL_GENERELT_PHASE2.md § L2","competence_ref":"K08"}}}'::jsonb,
    updated_at = NOW()
  WHERE q.metadata->>'seed_key' = 'fel-generelt/dokumentasjon-fel/FG07';

  GET DIAGNOSTICS updated_count = ROW_COUNT;
  total_updated := total_updated + updated_count;
  IF updated_count = 0 THEN
    RAISE WARNING 'No row updated for seed_key fel-generelt/dokumentasjon-fel/FG07 (FG07)';
  END IF;

  -- fel-generelt/dokumentasjon-fel/FG08
  UPDATE public.questions q
  SET
    explanation = 'Riktig svar: **Samsvarserklæring § 12** — tegning **underbygger**, erklæring **bekrefter FEL-oppfyllelse**

Hvorfor riktig svar er riktig
Kursfortegnelse og enlinjeskjema er viktig teknisk dokumentasjon — men de er ikke samsvarserklæring. § 12 krever erklæring om at anlegget tilfredsstiller FEL etter utført kontroll. Tegning svarer på «hva er koblet hvor»; samsvar svarer på «oppfyller anlegget FEL». Uten § 12 mangler eier det juridiske beviset på forsvarlig ferdig endring. FDV og plantegning har andre formål — drift/vedlikehold og bygningsplan — ikke FEL-samsvar ved ferdigstillelse.

Hva konseptet betyr
L2 klassiker: samsvar ≠ tegning. Montøren leverer begge deler i en komplett overleveringspakke, men faglig ansvarlig utsteder erklæringen etter kontroll. Internkontroll er bedriftens HMS — erstatter ikke § 12 til eier. Enlinje/kursfortegnelse eies delvis av kretsskjema-modulen; § 12-plikt eies av fel-generelt L2.

Praktisk eksempel fra elektrikerfaget
Montøren legger ny garasjekurs, oppdaterer enlinje og kursfortegnelse i tavle, og leverer kopi til eier. Faglig ansvarlig gjennomgår målerapport og signerer § 12. Eier spør «Er vi ferdige?» — uten § 12 er svaret nei juridisk, selv om tegningene er korrekte og kurset virker.

⚠️ Typisk eksamensfelle
Kandidater tror tegning = ferdig pakke, eller at internkontroll/FDV erstatter samsvar. «Plantegning» er distraktor fra feil dokumenttype.

Hvorfor de andre svarene er feil
• Internkontroll-skjema erstatter samsvar — Internkontroll dokumenterer bedriftens rutiner — ikke at dette anlegget oppfyller FEL. Ulike formål og mottakere.
• FDV alene er nok — FDV støtter langsiktig drift — ikke erstatning for § 12 ved ferdig endring.
• Plantegning — Plantegning viser rom/layout — ikke kurs K8 Garasje på enlinje. Feil dokumentkategori.

Huskeregel
Tegning = hva. § 12 = oppfyller FEL. Begge ved ferdig endring.

Hvordan tenke på teoriprøven
• Hva kandidaten bør se etter: Overlevering uten erklæring — hva mangler juridisk?
• Ord som avslører riktig svar: «Samsvarserklæring § 12», «tegning underbygger», «bekrefter FEL-oppfyllelse».
• Distraktorer som ofte lurer: Internkontroll, FDV, feil tegningstype.
• Slik eliminerer du feil svar: Steg 1: FEL-plikt ved ferdig? → § 12. Steg 2: Strikk HMS/FDV/plantegning.

Teorikobling
Dokumentasjon og samsvar (fel-generelt/dokumentasjon-fel)
THEORY_FEL_GENERELT_PHASE2.md § L2',
    metadata = '{"phase":2,"module_slug":"fel-generelt","content_version":"1.0.1","explanation_version":"2.0.0","explanation_format":"micro_lesson","competence_ref":"K08","seed_key":"fel-generelt/dokumentasjon-fel/FG08","sort_in_lesson":2,"question_id":"FG08","micro_lesson":{"correct_answer":"**Samsvarserklæring § 12** — tegning **underbygger**, erklæring **bekrefter FEL-oppfyllelse**","why_correct":"Kursfortegnelse og enlinjeskjema er viktig teknisk dokumentasjon — men de er ikke samsvarserklæring. § 12 krever erklæring om at anlegget tilfredsstiller FEL etter utført kontroll. Tegning svarer på «hva er koblet hvor»; samsvar svarer på «oppfyller anlegget FEL». Uten § 12 mangler eier det juridiske beviset på forsvarlig ferdig endring. FDV og plantegning har andre formål — drift/vedlikehold og bygningsplan — ikke FEL-samsvar ved ferdigstillelse.","concept":"L2 klassiker: samsvar ≠ tegning. Montøren leverer begge deler i en komplett overleveringspakke, men faglig ansvarlig utsteder erklæringen etter kontroll. Internkontroll er bedriftens HMS — erstatter ikke § 12 til eier. Enlinje/kursfortegnelse eies delvis av kretsskjema-modulen; § 12-plikt eies av fel-generelt L2.","practical":"Montøren legger ny garasjekurs, oppdaterer enlinje og kursfortegnelse i tavle, og leverer kopi til eier. Faglig ansvarlig gjennomgår målerapport og signerer § 12. Eier spør «Er vi ferdige?» — uten § 12 er svaret nei juridisk, selv om tegningene er korrekte og kurset virker.","exam_trap":"Kandidater tror tegning = ferdig pakke, eller at internkontroll/FDV erstatter samsvar. «Plantegning» er distraktor fra feil dokumenttype.","wrong_section_title":"Hvorfor de andre svarene er feil","wrong_options":[{"option_text":"Internkontroll-skjema erstatter samsvar","reason":"Internkontroll dokumenterer bedriftens rutiner — ikke at dette anlegget oppfyller FEL. Ulike formål og mottakere."},{"option_text":"FDV alene er nok","reason":"FDV støtter langsiktig drift — ikke erstatning for § 12 ved ferdig endring."},{"option_text":"Plantegning","reason":"Plantegning viser rom/layout — ikke kurs K8 Garasje på enlinje. Feil dokumentkategori."}],"rule":"Tegning = hva. § 12 = oppfyller FEL. Begge ved ferdig endring.","exam_strategy":{"look_for":"Overlevering uten erklæring — hva mangler juridisk?","keywords":"«Samsvarserklæring § 12», «tegning underbygger», «bekrefter FEL-oppfyllelse».","traps":"Internkontroll, FDV, feil tegningstype.","elimination":"Steg 1: FEL-plikt ved ferdig? → § 12. Steg 2: Strikk HMS/FDV/plantegning."},"theory":{"lesson_slug":"fel-generelt/dokumentasjon-fel","lesson_title":"Dokumentasjon og samsvar","theory_ref":"THEORY_FEL_GENERELT_PHASE2.md § L2","competence_ref":"K08"}}}'::jsonb,
    updated_at = NOW()
  WHERE q.metadata->>'seed_key' = 'fel-generelt/dokumentasjon-fel/FG08';

  GET DIAGNOSTICS updated_count = ROW_COUNT;
  total_updated := total_updated + updated_count;
  IF updated_count = 0 THEN
    RAISE WARNING 'No row updated for seed_key fel-generelt/dokumentasjon-fel/FG08 (FG08)';
  END IF;

  -- fel-generelt/dokumentasjon-fel/FG09
  UPDATE public.questions q
  SET
    explanation = 'Riktig svar: **Eiers plikt til å oppbevare** samsvarserklæring og relevant dokumentasjon

Hvorfor riktig svar er riktig
§ 13 pålegger eier/bruker å ha tilgjengelig samsvarserklæring og relevant dokumentasjon for sikker drift og fremtidige endringer. Montøren/virksomheten skal levere pakken — eier skal oppbevare den. § 13 handler ikke om LOTO (FSE) eller § 14 melding. Overlevering skjer ved § 12 — § 13 er eiers langsiktige plikt etter mottak.

Hva konseptet betyr
§ 13 kompletterer § 12: virksomhet erklærer og overleverer — eier oppbevarer. Uten oppbevaring forsvinner sporbarhet ved salg, ombygging og feilsøking. Eksamen tester om du skiller paragrafer etter tema.

Praktisk eksempel fra elektrikerfaget
Eier flytter inn etter vaskerom-rehab. Montøren leverer § 12, enlinje og målerapport. Eier spør «Kan dere ta papirene med dere?» — nei, eier skal oppbevare samsvarserklæring og relevant doc (§ 13) for fremtidig drift og endring.

⚠️ Typisk eksamensfelle
Kandidater velger «overlevering til eier» — det er § 12-aktivitet, ikke § 13. LOTO og § 14 melding er feil paragraf-tema.

Hvorfor de andre svarene er feil
• Overlevering av dokumentasjon til eier — Overlevering er utførende virksomhets § 12-plikt ved ferdigstillelse. § 13 er eiers plikt til å beholde det mottatte — ikke selve overleveringshandlingen.
• Montørens LOTO-rutine — LOTO er FSE/arbeidsmetode — ikke FEL § 13. Feil regelverk og paragraf.
• Melding til tilsyn før arbeid — Det er § 14 — meldeplikt før etablering/endring, ikke eiers oppbevaring etter ferdig jobb.

Huskeregel
§ 13 = eier oppbevarer. § 12 = virksomhet leverer.

Hvordan tenke på teoriprøven
• Hva kandidaten bør se etter: Spørsmål om hva § 13 «primært» regulerer — eiers oppbevaring.
• Ord som avslører riktig svar: «Eiers plikt», «oppbevare», «samsvarserklæring og relevant dokumentasjon».
• Distraktorer som ofte lurer: Overlevering (§ 12), LOTO (FSE), melding (§ 14).
• Slik eliminerer du feil svar: Steg 1: § 13 = etter mottak, eiers arkiv. Steg 2: Strikk levering/LOTO/melding.

Teorikobling
Dokumentasjon og samsvar (fel-generelt/dokumentasjon-fel)
THEORY_FEL_GENERELT_PHASE2.md § L2',
    metadata = '{"phase":2,"module_slug":"fel-generelt","content_version":"1.0.1","explanation_version":"2.0.0","explanation_format":"micro_lesson","competence_ref":"K08","seed_key":"fel-generelt/dokumentasjon-fel/FG09","sort_in_lesson":3,"question_id":"FG09","micro_lesson":{"correct_answer":"**Eiers plikt til å oppbevare** samsvarserklæring og relevant dokumentasjon","why_correct":"§ 13 pålegger eier/bruker å ha tilgjengelig samsvarserklæring og relevant dokumentasjon for sikker drift og fremtidige endringer. Montøren/virksomheten skal levere pakken — eier skal oppbevare den. § 13 handler ikke om LOTO (FSE) eller § 14 melding. Overlevering skjer ved § 12 — § 13 er eiers langsiktige plikt etter mottak.","concept":"§ 13 kompletterer § 12: virksomhet erklærer og overleverer — eier oppbevarer. Uten oppbevaring forsvinner sporbarhet ved salg, ombygging og feilsøking. Eksamen tester om du skiller paragrafer etter tema.","practical":"Eier flytter inn etter vaskerom-rehab. Montøren leverer § 12, enlinje og målerapport. Eier spør «Kan dere ta papirene med dere?» — nei, eier skal oppbevare samsvarserklæring og relevant doc (§ 13) for fremtidig drift og endring.","exam_trap":"Kandidater velger «overlevering til eier» — det er § 12-aktivitet, ikke § 13. LOTO og § 14 melding er feil paragraf-tema.","wrong_section_title":"Hvorfor de andre svarene er feil","wrong_options":[{"option_text":"Overlevering av dokumentasjon til eier","reason":"Overlevering er utførende virksomhets § 12-plikt ved ferdigstillelse. § 13 er eiers plikt til å beholde det mottatte — ikke selve overleveringshandlingen."},{"option_text":"Montørens LOTO-rutine","reason":"LOTO er FSE/arbeidsmetode — ikke FEL § 13. Feil regelverk og paragraf."},{"option_text":"Melding til tilsyn før arbeid","reason":"Det er § 14 — meldeplikt før etablering/endring, ikke eiers oppbevaring etter ferdig jobb."}],"rule":"§ 13 = eier oppbevarer. § 12 = virksomhet leverer.","exam_strategy":{"look_for":"Spørsmål om hva § 13 «primært» regulerer — eiers oppbevaring.","keywords":"«Eiers plikt», «oppbevare», «samsvarserklæring og relevant dokumentasjon».","traps":"Overlevering (§ 12), LOTO (FSE), melding (§ 14).","elimination":"Steg 1: § 13 = etter mottak, eiers arkiv. Steg 2: Strikk levering/LOTO/melding."},"theory":{"lesson_slug":"fel-generelt/dokumentasjon-fel","lesson_title":"Dokumentasjon og samsvar","theory_ref":"THEORY_FEL_GENERELT_PHASE2.md § L2","competence_ref":"K08"}}}'::jsonb,
    updated_at = NOW()
  WHERE q.metadata->>'seed_key' = 'fel-generelt/dokumentasjon-fel/FG09';

  GET DIAGNOSTICS updated_count = ROW_COUNT;
  total_updated := total_updated + updated_count;
  IF updated_count = 0 THEN
    RAISE WARNING 'No row updated for seed_key fel-generelt/dokumentasjon-fel/FG09 (FG09)';
  END IF;

  -- fel-generelt/dokumentasjon-fel/FG10
  UPDATE public.questions q
  SET
    explanation = 'Riktig svar: **Virksomheten som etablerer/endrer anlegget** (typisk utførende eller prosjekterende — § 9)

Hvorfor riktig svar er riktig
§ 14 meldeplikt ligger hos den som etablerer eller vesentlig endrer anlegget — typisk registrert utførende eller prosjekterende virksomhet etter § 9. Montøren følger bedriftens melderutine, men har ikke automatisk personlig meldeplikt «alltid». Eier alene er ikke standard melder i faglig scenario. Boliganlegg utløser meldeplikt — «bare industri» er myte.

Hva konseptet betyr
§ 14 = før arbeid, melding til tilsyn. § 12 = etter ferdig, samsvar til eier. Virksomheten melder — montøren utfører etter at prosess er fulgt. Unntak for mindre arbeider finnes, men er ikke «under 10 000 kr» eller «bare industri».

Praktisk eksempel fra elektrikerfaget
Nytt boliganlegg: installatørfirmaet melder § 14 via faglig ansvarlig/melder før montører starter. Montøren leser prosjektmappe og bekrefter at melding er sendt — han melder ikke personlig uten rolle.

⚠️ Typisk eksamensfelle
«Montøren personlig — alltid» og «ingen — bare industri» er hovedfeller. «Kun eier privat» forveksler eierrolle med etablerer.

Hvorfor de andre svarene er feil
• Kun eier privat — Eier har § 9-plikter, men ved nytt boliganlegg er det typisk registrert utførende/prosjekterende virksomhet som etablerer og melder — ikke eier alene som standard.
• Montøren personlig — alltid — Meldeplikt følger virksomhet/rolle — montøren følger rutine, men er ikke automatisk personlig melder for alt anleggsarbeid.
• Ingen — melding gjelder bare industri — § 14 gjelder ved nytt/vesentlig endret anlegg — inkludert bolig. Industri er ikke eneste kategori.

Huskeregel
§ 14 før start = virksomheten etablerer/endrer.

Hvordan tenke på teoriprøven
• Hva kandidaten bør se etter: Nytt boliganlegg + § 14 — hvem melder?
• Ord som avslører riktig svar: «Virksomheten som etablerer/endrer», «§ 9».
• Distraktorer som ofte lurer: Montøren alltid, eier alene, industri-unntak.
• Slik eliminerer du feil svar: Steg 1: § 14 = virksomhet. Steg 2: Strikk personlig montør/eier alene/industri.

Teorikobling
Dokumentasjon og samsvar (fel-generelt/dokumentasjon-fel)
THEORY_FEL_GENERELT_PHASE2.md § L2',
    metadata = '{"phase":2,"module_slug":"fel-generelt","content_version":"1.0.1","explanation_version":"2.0.0","explanation_format":"micro_lesson","competence_ref":"K05","seed_key":"fel-generelt/dokumentasjon-fel/FG10","sort_in_lesson":4,"question_id":"FG10","micro_lesson":{"correct_answer":"**Virksomheten som etablerer/endrer anlegget** (typisk utførende eller prosjekterende — § 9)","why_correct":"§ 14 meldeplikt ligger hos den som etablerer eller vesentlig endrer anlegget — typisk registrert utførende eller prosjekterende virksomhet etter § 9. Montøren følger bedriftens melderutine, men har ikke automatisk personlig meldeplikt «alltid». Eier alene er ikke standard melder i faglig scenario. Boliganlegg utløser meldeplikt — «bare industri» er myte.","concept":"§ 14 = før arbeid, melding til tilsyn. § 12 = etter ferdig, samsvar til eier. Virksomheten melder — montøren utfører etter at prosess er fulgt. Unntak for mindre arbeider finnes, men er ikke «under 10 000 kr» eller «bare industri».","practical":"Nytt boliganlegg: installatørfirmaet melder § 14 via faglig ansvarlig/melder før montører starter. Montøren leser prosjektmappe og bekrefter at melding er sendt — han melder ikke personlig uten rolle.","exam_trap":"«Montøren personlig — alltid» og «ingen — bare industri» er hovedfeller. «Kun eier privat» forveksler eierrolle med etablerer.","wrong_section_title":"Hvorfor de andre svarene er feil","wrong_options":[{"option_text":"Kun eier privat","reason":"Eier har § 9-plikter, men ved nytt boliganlegg er det typisk registrert utførende/prosjekterende virksomhet som etablerer og melder — ikke eier alene som standard."},{"option_text":"Montøren personlig — alltid","reason":"Meldeplikt følger virksomhet/rolle — montøren følger rutine, men er ikke automatisk personlig melder for alt anleggsarbeid."},{"option_text":"Ingen — melding gjelder bare industri","reason":"§ 14 gjelder ved nytt/vesentlig endret anlegg — inkludert bolig. Industri er ikke eneste kategori."}],"rule":"§ 14 før start = virksomheten etablerer/endrer.","exam_strategy":{"look_for":"Nytt boliganlegg + § 14 — hvem melder?","keywords":"«Virksomheten som etablerer/endrer», «§ 9».","traps":"Montøren alltid, eier alene, industri-unntak.","elimination":"Steg 1: § 14 = virksomhet. Steg 2: Strikk personlig montør/eier alene/industri."},"theory":{"lesson_slug":"fel-generelt/dokumentasjon-fel","lesson_title":"Dokumentasjon og samsvar","theory_ref":"THEORY_FEL_GENERELT_PHASE2.md § L2","competence_ref":"K05"}}}'::jsonb,
    updated_at = NOW()
  WHERE q.metadata->>'seed_key' = 'fel-generelt/dokumentasjon-fel/FG10';

  GET DIAGNOSTICS updated_count = ROW_COUNT;
  total_updated := total_updated + updated_count;
  IF updated_count = 0 THEN
    RAISE WARNING 'No row updated for seed_key fel-generelt/dokumentasjon-fel/FG10 (FG10)';
  END IF;

  -- fel-generelt/dokumentasjon-fel/FG11
  UPDATE public.questions q
  SET
    explanation = 'Riktig svar: **Faglig ansvarlig / ansvarlig for utførelsen signerer § 12** — montør/lærling **leverer grunnlag**

Hvorfor riktig svar er riktig
§ 12 signeres av faglig ansvarlig eller den som er ansvarlig for utførelsen i virksomheten — ikke automatisk av lærling fordi han «gjorde jobben». Lærling/montør leverer grunnlag: måling, tegning, kontrollresultater. Eier signerer ikke § 12. Internkontroll erstatter ikke samsvarserklæring.

Hva konseptet betyr
Signatur = ansvar for at kontroll er gjort og anlegget oppfyller FEL. Det krever faglig ansvarlig rolle — ikke «den som skrudde mest». Lærling arbeider under veiledning og skal stoppe ved avvik — ikke ta juridisk erklæringsansvar.

Praktisk eksempel fra elektrikerfaget
Lærling fullfører vaskerom, leverer målerapport og enlinje til formann/faglig ansvarlig. Formann sier «signer du». Lærlingen svarer: «Jeg leverer grunnlag — § 12 signeres av faglig ansvarlig.»

⚠️ Typisk eksamensfelle
«Lærling signerer alltid» og «eier signerer» er klassiske feil. «Internkontroll er nok» blander HMS med § 12.

Hvorfor de andre svarene er feil
• Lærling signerer alltid — Lærling har ikke standard rolle som § 12-signatur. Faglig ansvarlig erklærer etter gjennomgått grunnlag.
• Eier signerer — Eier mottar og oppbevarer (§ 13) — signerer ikke installatørs samsvarserklæring.
• Internkontroll-skjema er nok — Internkontroll er bedriftsinternt — erstatter ikke § 12 til eier.

Huskeregel
§ 12 = faglig ansvarlig signerer. Montør/lærling leverer grunnlag.

Hvordan tenke på teoriprøven
• Hva kandidaten bør se etter: Press om hvem som signerer etter rehab — rolle, ikke hvem som jobbet mest.
• Ord som avslører riktig svar: «Faglig ansvarlig», «leverer grunnlag».
• Distraktorer som ofte lurer: Lærling/eier signerer, internkontroll.
• Slik eliminerer du feil svar: Steg 1: Signatur → faglig ansvarlig. Steg 2: Strikk lærling/eier/HMS.

Teorikobling
Dokumentasjon og samsvar (fel-generelt/dokumentasjon-fel)
THEORY_FEL_GENERELT_PHASE2.md § L2',
    metadata = '{"phase":2,"module_slug":"fel-generelt","content_version":"1.0.1","explanation_version":"2.0.0","explanation_format":"micro_lesson","competence_ref":"K05","seed_key":"fel-generelt/dokumentasjon-fel/FG11","sort_in_lesson":5,"question_id":"FG11","micro_lesson":{"correct_answer":"**Faglig ansvarlig / ansvarlig for utførelsen signerer § 12** — montør/lærling **leverer grunnlag**","why_correct":"§ 12 signeres av faglig ansvarlig eller den som er ansvarlig for utførelsen i virksomheten — ikke automatisk av lærling fordi han «gjorde jobben». Lærling/montør leverer grunnlag: måling, tegning, kontrollresultater. Eier signerer ikke § 12. Internkontroll erstatter ikke samsvarserklæring.","concept":"Signatur = ansvar for at kontroll er gjort og anlegget oppfyller FEL. Det krever faglig ansvarlig rolle — ikke «den som skrudde mest». Lærling arbeider under veiledning og skal stoppe ved avvik — ikke ta juridisk erklæringsansvar.","practical":"Lærling fullfører vaskerom, leverer målerapport og enlinje til formann/faglig ansvarlig. Formann sier «signer du». Lærlingen svarer: «Jeg leverer grunnlag — § 12 signeres av faglig ansvarlig.»","exam_trap":"«Lærling signerer alltid» og «eier signerer» er klassiske feil. «Internkontroll er nok» blander HMS med § 12.","wrong_section_title":"Hvorfor de andre svarene er feil","wrong_options":[{"option_text":"Lærling signerer alltid","reason":"Lærling har ikke standard rolle som § 12-signatur. Faglig ansvarlig erklærer etter gjennomgått grunnlag."},{"option_text":"Eier signerer","reason":"Eier mottar og oppbevarer (§ 13) — signerer ikke installatørs samsvarserklæring."},{"option_text":"Internkontroll-skjema er nok","reason":"Internkontroll er bedriftsinternt — erstatter ikke § 12 til eier."}],"rule":"§ 12 = faglig ansvarlig signerer. Montør/lærling leverer grunnlag.","exam_strategy":{"look_for":"Press om hvem som signerer etter rehab — rolle, ikke hvem som jobbet mest.","keywords":"«Faglig ansvarlig», «leverer grunnlag».","traps":"Lærling/eier signerer, internkontroll.","elimination":"Steg 1: Signatur → faglig ansvarlig. Steg 2: Strikk lærling/eier/HMS."},"theory":{"lesson_slug":"fel-generelt/dokumentasjon-fel","lesson_title":"Dokumentasjon og samsvar","theory_ref":"THEORY_FEL_GENERELT_PHASE2.md § L2","competence_ref":"K05"}}}'::jsonb,
    updated_at = NOW()
  WHERE q.metadata->>'seed_key' = 'fel-generelt/dokumentasjon-fel/FG11';

  GET DIAGNOSTICS updated_count = ROW_COUNT;
  total_updated := total_updated + updated_count;
  IF updated_count = 0 THEN
    RAISE WARNING 'No row updated for seed_key fel-generelt/dokumentasjon-fel/FG11 (FG11)';
  END IF;

  -- fel-generelt/dokumentasjon-fel/FG12
  UPDATE public.questions q
  SET
    explanation = 'Riktig svar: **Bedriftens internkontroll-skjema erstatter samsvarserklæring til eier**

Hvorfor riktig svar er riktig
Spørsmålet ber om feil påstand. Internkontroll erstatter ikke § 12 — det er den feilaktige påstanden. De tre andre er riktige: samsvar bekrefter FEL, kursfortegnelse er oppslag ikke erklæring, målerapport dokumenterer kontroll.

Hva konseptet betyr
«Hvilken er feil»-oppgaver krever at du kan vurdere hver påstand — ikke velge første som høres riktig ut. Internkontroll og samsvar har ulike formål og juridisk vekt.

Praktisk eksempel fra elektrikerfaget
Formann sier «internkontroll-skjemaet er nok til eier». Montøren vet at eier skal ha § 12 — internkontroll er bedriftens egen dokumentasjon, ikke erstatning for samsvarserklæring.

⚠️ Typisk eksamensfelle
Kandidater tror internkontroll «dekker alt papir» — det er L2-hovedfelle.

Hvorfor de andre svarene er feil
• Samsvarserklæring bekrefter at anlegg tilfredsstiller FEL — Dette er riktig — ikke svar på «feil påstand».
• Kursfortegnelse er teknisk oppslag — ikke erstatning for § 12 — Riktig skille — ikke feil påstand.
• Målerapport kan dokumentere at kontroll er utført — Riktig — målerapport er grunnlag for § 12, ikke erstatning.

Huskeregel
Internkontroll ≠ § 12 til eier.

Hvordan tenke på teoriprøven
• Hva kandidaten bør se etter: «Feil påstand» — finn den som blander internkontroll og samsvar.
• Ord som avslører riktig svar: «erstatter samsvarserklæring» = feil.
• Distraktorer som ofte lurer: De tre riktige påstandene som frister.
• Slik eliminerer du feil svar: Steg 1: Les «feil». Steg 2: Internkontroll erstatter ikke § 12.

Teorikobling
Dokumentasjon og samsvar (fel-generelt/dokumentasjon-fel)
THEORY_FEL_GENERELT_PHASE2.md § L2',
    metadata = '{"phase":2,"module_slug":"fel-generelt","content_version":"1.0.1","explanation_version":"2.0.0","explanation_format":"micro_lesson","competence_ref":"K08","seed_key":"fel-generelt/dokumentasjon-fel/FG12","sort_in_lesson":6,"question_id":"FG12","micro_lesson":{"correct_answer":"**Bedriftens internkontroll-skjema erstatter samsvarserklæring til eier**","why_correct":"Spørsmålet ber om feil påstand. Internkontroll erstatter ikke § 12 — det er den feilaktige påstanden. De tre andre er riktige: samsvar bekrefter FEL, kursfortegnelse er oppslag ikke erklæring, målerapport dokumenterer kontroll.","concept":"«Hvilken er feil»-oppgaver krever at du kan vurdere hver påstand — ikke velge første som høres riktig ut. Internkontroll og samsvar har ulike formål og juridisk vekt.","practical":"Formann sier «internkontroll-skjemaet er nok til eier». Montøren vet at eier skal ha § 12 — internkontroll er bedriftens egen dokumentasjon, ikke erstatning for samsvarserklæring.","exam_trap":"Kandidater tror internkontroll «dekker alt papir» — det er L2-hovedfelle.","wrong_section_title":"Hvorfor de andre svarene er feil","wrong_options":[{"option_text":"Samsvarserklæring bekrefter at anlegg tilfredsstiller FEL","reason":"Dette er riktig — ikke svar på «feil påstand»."},{"option_text":"Kursfortegnelse er teknisk oppslag — ikke erstatning for § 12","reason":"Riktig skille — ikke feil påstand."},{"option_text":"Målerapport kan dokumentere at kontroll er utført","reason":"Riktig — målerapport er grunnlag for § 12, ikke erstatning."}],"rule":"Internkontroll ≠ § 12 til eier.","exam_strategy":{"look_for":"«Feil påstand» — finn den som blander internkontroll og samsvar.","keywords":"«erstatter samsvarserklæring» = feil.","traps":"De tre riktige påstandene som frister.","elimination":"Steg 1: Les «feil». Steg 2: Internkontroll erstatter ikke § 12."},"theory":{"lesson_slug":"fel-generelt/dokumentasjon-fel","lesson_title":"Dokumentasjon og samsvar","theory_ref":"THEORY_FEL_GENERELT_PHASE2.md § L2","competence_ref":"K08"}}}'::jsonb,
    updated_at = NOW()
  WHERE q.metadata->>'seed_key' = 'fel-generelt/dokumentasjon-fel/FG12';

  GET DIAGNOSTICS updated_count = ROW_COUNT;
  total_updated := total_updated + updated_count;
  IF updated_count = 0 THEN
    RAISE WARNING 'No row updated for seed_key fel-generelt/dokumentasjon-fel/FG12 (FG12)';
  END IF;

  -- fel-generelt/dokumentasjon-fel/FG13
  UPDATE public.questions q
  SET
    explanation = 'Riktig svar: **Kontroll og prøving** i tråd med FEL § 12 — deretter erklæring og overlevering

Hvorfor riktig svar er riktig
§ 12 krever at kontroll og prøving er utført før erklæring — deretter utstedes samsvar og overleveres eier. Muntlig eiergodkjenning holder ikke. «Kun visuell alltid» er for snevert — kontroll omfatter ofte måling der relevant (NEK 400-6). § 14 meldes før arbeid — ikke etter ferdigstillelse som erstatning for kontroll.

Hva konseptet betyr
Rekkefølge: utfør → kontroller/prøv → erklær § 12 → overlever. Kontroll er ikke valgfritt «hvis tid». Måling hører hjemme der FEL/NEK krever det — modulgrense mot måling-modul, men prinsippet er L2.

Praktisk eksempel fra elektrikerfaget
Nytt anlegg ferdig koblet. Montøren har målt isolasjon, RCD-funksjon og kontinuitet PE — dokumentert i rapport. Faglig ansvarlig utsteder § 12. Uten kontrollgrunnlag signeres ikke.

⚠️ Typisk eksamensfelle
«Muntlig godkjenning» og «kun visuell alltid» er feller. «§ 14 etter ferdig» forveksler melding med kontroll.

Hvorfor de andre svarene er feil
• Eier godkjenner muntlig — Muntlig OK fra eier erstatter ikke dokumentert kontroll og § 12.
• Kun visuell inspeksjon uten måling — alltid — Kontroll kan kreve måling — «kun visuell alltid» er for absolutt (review U4: fasit «kontroll og prøving»).
• Melding § 14 etter ferdigstillelse — § 14 meldes typisk før arbeid starter — ikke som siste steg i stedet for kontroll.

Huskeregel
Kontroll først — så § 12.

Hvordan tenke på teoriprøven
• Hva kandidaten bør se etter: Rekkefølge før erklæring — kontroll → § 12.
• Ord som avslører riktig svar: «Kontroll og prøving», «deretter erklæring».
• Distraktorer som ofte lurer: Muntlig, kun visuell, § 14 etterpå.
• Slik eliminerer du feil svar: Steg 1: Før § 12 = kontroll. Steg 2: Strikk muntlig/visuell-only/§ 14 etter.

Teorikobling
Dokumentasjon og samsvar (fel-generelt/dokumentasjon-fel)
THEORY_FEL_GENERELT_PHASE2.md § L2',
    metadata = '{"phase":2,"module_slug":"fel-generelt","content_version":"1.0.1","explanation_version":"2.0.0","explanation_format":"micro_lesson","competence_ref":"K05","seed_key":"fel-generelt/dokumentasjon-fel/FG13","sort_in_lesson":7,"question_id":"FG13","micro_lesson":{"correct_answer":"**Kontroll og prøving** i tråd med FEL § 12 — deretter erklæring og overlevering","why_correct":"§ 12 krever at kontroll og prøving er utført før erklæring — deretter utstedes samsvar og overleveres eier. Muntlig eiergodkjenning holder ikke. «Kun visuell alltid» er for snevert — kontroll omfatter ofte måling der relevant (NEK 400-6). § 14 meldes før arbeid — ikke etter ferdigstillelse som erstatning for kontroll.","concept":"Rekkefølge: utfør → kontroller/prøv → erklær § 12 → overlever. Kontroll er ikke valgfritt «hvis tid». Måling hører hjemme der FEL/NEK krever det — modulgrense mot måling-modul, men prinsippet er L2.","practical":"Nytt anlegg ferdig koblet. Montøren har målt isolasjon, RCD-funksjon og kontinuitet PE — dokumentert i rapport. Faglig ansvarlig utsteder § 12. Uten kontrollgrunnlag signeres ikke.","exam_trap":"«Muntlig godkjenning» og «kun visuell alltid» er feller. «§ 14 etter ferdig» forveksler melding med kontroll.","wrong_section_title":"Hvorfor de andre svarene er feil","wrong_options":[{"option_text":"Eier godkjenner muntlig","reason":"Muntlig OK fra eier erstatter ikke dokumentert kontroll og § 12."},{"option_text":"Kun visuell inspeksjon uten måling — alltid","reason":"Kontroll kan kreve måling — «kun visuell alltid» er for absolutt (review U4: fasit «kontroll og prøving»)."},{"option_text":"Melding § 14 etter ferdigstillelse","reason":"§ 14 meldes typisk før arbeid starter — ikke som siste steg i stedet for kontroll."}],"rule":"Kontroll først — så § 12.","exam_strategy":{"look_for":"Rekkefølge før erklæring — kontroll → § 12.","keywords":"«Kontroll og prøving», «deretter erklæring».","traps":"Muntlig, kun visuell, § 14 etterpå.","elimination":"Steg 1: Før § 12 = kontroll. Steg 2: Strikk muntlig/visuell-only/§ 14 etter."},"theory":{"lesson_slug":"fel-generelt/dokumentasjon-fel","lesson_title":"Dokumentasjon og samsvar","theory_ref":"THEORY_FEL_GENERELT_PHASE2.md § L2","competence_ref":"K05"}}}'::jsonb,
    updated_at = NOW()
  WHERE q.metadata->>'seed_key' = 'fel-generelt/dokumentasjon-fel/FG13';

  GET DIAGNOSTICS updated_count = ROW_COUNT;
  total_updated := total_updated + updated_count;
  IF updated_count = 0 THEN
    RAISE WARNING 'No row updated for seed_key fel-generelt/dokumentasjon-fel/FG13 (FG13)';
  END IF;

  -- fel-generelt/planlegging-risikovurdering/FG14
  UPDATE public.questions q
  SET
    explanation = 'Riktig svar: **Stoppe og avklare plan, tegning og avspenning** før arbeid i tavle

Hvorfor riktig svar er riktig
Uten tegning og med uklart vern i tavle skal montøren stoppe og avklare plan, tegning og avspenning før arbeid — FEL kap. IV krever forsvarlig planlegging. Eier kan ikke «ta ansvar» for manglende plan. Dimensjonering etter erfaring uten tegning er uforsvarlig. § 12 etterpå uten kontroll og plan er brudd på rekkefølge.

Hva konseptet betyr
L3 kjerne: ingen plan → ikke start. Tavlearbeid krever vite hvilken kurs, hvordan avspenne, og SJA/risiko. Stopp er faglig handling.

Praktisk eksempel fra elektrikerfaget
Montøren møter eier uten enlinje for ny kurs i tavle. Han ringer formann: «Ingen tegning, uklart vern — jeg starter ikke i tavle før plan og avspenning er avklart.»

⚠️ Typisk eksamensfelle
«Start — eier tar ansvar» og «dimensjonér etter erfaring» er hovedfeller. «§ 12 etterpå» hopper over plan og kontroll.

Hvorfor de andre svarene er feil
• Start — eier tar ansvar — Eier kan ikke overta montørens plikt til forsvarlig planlegging. Uforsvarlig start er fortsatt brudd.
• Dimensjonér vern etter erfaring — Erfaring uten tegning og plan er ikke forsvarlig ved tavlearbeid — modulgrense mot vern, men her er poenget planlegging.
• Fyll ut samsvarserklæring etterpå — § 12 uten plan og kontroll er feil rekkefølge og ugyldig grunnlag.

Huskeregel
Ingen plan → stopp. Tavle = plan + avspenning.

Hvordan tenke på teoriprøven
• Hva kandidaten bør se etter: Manglende tegning + tavle + eier press — stopp.
• Ord som avslører riktig svar: «Stoppe og avklare plan, tegning og avspenning».
• Distraktorer som ofte lurer: Eier ansvar, erfaring, § 12 etterpå.
• Slik eliminerer du feil svar: Steg 1: Hull i plan? → stopp. Steg 2: Strikk start/erfaring/papir etterpå.

Teorikobling
Planlegging og risikovurdering (fel-generelt/planlegging-risikovurdering)
THEORY_FEL_GENERELT_PHASE2.md § L3',
    metadata = '{"phase":2,"module_slug":"fel-generelt","content_version":"1.0.1","explanation_version":"2.0.0","explanation_format":"micro_lesson","competence_ref":"K05","seed_key":"fel-generelt/planlegging-risikovurdering/FG14","sort_in_lesson":1,"question_id":"FG14","micro_lesson":{"correct_answer":"**Stoppe og avklare plan, tegning og avspenning** før arbeid i tavle","why_correct":"Uten tegning og med uklart vern i tavle skal montøren stoppe og avklare plan, tegning og avspenning før arbeid — FEL kap. IV krever forsvarlig planlegging. Eier kan ikke «ta ansvar» for manglende plan. Dimensjonering etter erfaring uten tegning er uforsvarlig. § 12 etterpå uten kontroll og plan er brudd på rekkefølge.","concept":"L3 kjerne: ingen plan → ikke start. Tavlearbeid krever vite hvilken kurs, hvordan avspenne, og SJA/risiko. Stopp er faglig handling.","practical":"Montøren møter eier uten enlinje for ny kurs i tavle. Han ringer formann: «Ingen tegning, uklart vern — jeg starter ikke i tavle før plan og avspenning er avklart.»","exam_trap":"«Start — eier tar ansvar» og «dimensjonér etter erfaring» er hovedfeller. «§ 12 etterpå» hopper over plan og kontroll.","wrong_section_title":"Hvorfor de andre svarene er feil","wrong_options":[{"option_text":"Start — eier tar ansvar","reason":"Eier kan ikke overta montørens plikt til forsvarlig planlegging. Uforsvarlig start er fortsatt brudd."},{"option_text":"Dimensjonér vern etter erfaring","reason":"Erfaring uten tegning og plan er ikke forsvarlig ved tavlearbeid — modulgrense mot vern, men her er poenget planlegging."},{"option_text":"Fyll ut samsvarserklæring etterpå","reason":"§ 12 uten plan og kontroll er feil rekkefølge og ugyldig grunnlag."}],"rule":"Ingen plan → stopp. Tavle = plan + avspenning.","exam_strategy":{"look_for":"Manglende tegning + tavle + eier press — stopp.","keywords":"«Stoppe og avklare plan, tegning og avspenning».","traps":"Eier ansvar, erfaring, § 12 etterpå.","elimination":"Steg 1: Hull i plan? → stopp. Steg 2: Strikk start/erfaring/papir etterpå."},"theory":{"lesson_slug":"fel-generelt/planlegging-risikovurdering","lesson_title":"Planlegging og risikovurdering","theory_ref":"THEORY_FEL_GENERELT_PHASE2.md § L3","competence_ref":"K05"}}}'::jsonb,
    updated_at = NOW()
  WHERE q.metadata->>'seed_key' = 'fel-generelt/planlegging-risikovurdering/FG14';

  GET DIAGNOSTICS updated_count = ROW_COUNT;
  total_updated := total_updated + updated_count;
  IF updated_count = 0 THEN
    RAISE WARNING 'No row updated for seed_key fel-generelt/planlegging-risikovurdering/FG14 (FG14)';
  END IF;

  -- fel-generelt/planlegging-risikovurdering/FG15
  UPDATE public.questions q
  SET
    explanation = 'Riktig svar: **FEL kap. IV = forsvarlig planlegging/utførelse · Internkontroll/SJA = systematisk risikovurdering · FSE = sikkerhet ved arbeid på/nær anlegg**

Hvorfor riktig svar er riktig
Tre lag skal skilles: FEL kap. IV = forsvarlig planlegging og utførelse av anlegg. Internkontroll/SJA = bedriftens systematiske risikovurdering. FSE = personsikkerhet ved arbeid på/nær anlegg. De overlapper i praksis men løser ulike spørsmål — eksamen tester om du kan plassere riktig begrep.

Hva konseptet betyr
Bland alle tre er L3-hovedfelle. SJA er ikke FSE. FEL er ikke «bare internkontroll». FSE dekker ikke § 12 dokumentasjon.

Praktisk eksempel fra elektrikerfaget
Formann spør lærling: «Hva er forskjellen på SJA og FSE?» Lærling svarer: «SJA er bedriftens risikosystem — FSE er regler for å ikke bli skadet når vi jobber i tavle. FEL sier vi skal planlegge forsvarlig før vi starter.»

⚠️ Typisk eksamensfelle
«SJA = FSE» og «internkontroll erstatter FEL» er klassiske feil. Byttet dokumentasjon/LOTO mellom FSE og FEL.

Hvorfor de andre svarene er feil
• SJA = FSE · FEL = internkontroll — Fullstendig omvendt. SJA er internkontroll — ikke FSE. FEL er forskrift — ikke «bare» internkontroll.
• FSE dekker dokumentasjon · FEL dekker LOTO — Byttet om. FEL/§ 12 dokumentasjon. FSE/LOTO arbeidsmetode.
• Internkontroll erstatter FEL — Internkontroll supplerer — erstatter ikke lovkrav om forsvarlig planlegging.

Huskeregel
FEL = plan. SJA = system. FSE = arbeidssikkerhet.

Hvordan tenke på teoriprøven
• Hva kandidaten bør se etter: Tre-veis sammenligning — match hvert lag riktig.
• Ord som avslører riktig svar: «kap. IV», «systematisk risiko», «arbeid på/nær anlegg».
• Distraktorer som ofte lurer: Omvendt par, byttet doc/LOTO, erstatter.
• Slik eliminerer du feil svar: Steg 1: Tre begrep — tre roller. Steg 2: Strikk omvendt og erstatter.

Teorikobling
Planlegging og risikovurdering (fel-generelt/planlegging-risikovurdering)
THEORY_FEL_GENERELT_PHASE2.md § L3',
    metadata = '{"phase":2,"module_slug":"fel-generelt","content_version":"1.0.1","explanation_version":"2.0.0","explanation_format":"micro_lesson","competence_ref":"K08","seed_key":"fel-generelt/planlegging-risikovurdering/FG15","sort_in_lesson":2,"question_id":"FG15","micro_lesson":{"correct_answer":"**FEL kap. IV = forsvarlig planlegging/utførelse · Internkontroll/SJA = systematisk risikovurdering · FSE = sikkerhet ved arbeid på/nær anlegg**","why_correct":"Tre lag skal skilles: FEL kap. IV = forsvarlig planlegging og utførelse av anlegg. Internkontroll/SJA = bedriftens systematiske risikovurdering. FSE = personsikkerhet ved arbeid på/nær anlegg. De overlapper i praksis men løser ulike spørsmål — eksamen tester om du kan plassere riktig begrep.","concept":"Bland alle tre er L3-hovedfelle. SJA er ikke FSE. FEL er ikke «bare internkontroll». FSE dekker ikke § 12 dokumentasjon.","practical":"Formann spør lærling: «Hva er forskjellen på SJA og FSE?» Lærling svarer: «SJA er bedriftens risikosystem — FSE er regler for å ikke bli skadet når vi jobber i tavle. FEL sier vi skal planlegge forsvarlig før vi starter.»","exam_trap":"«SJA = FSE» og «internkontroll erstatter FEL» er klassiske feil. Byttet dokumentasjon/LOTO mellom FSE og FEL.","wrong_section_title":"Hvorfor de andre svarene er feil","wrong_options":[{"option_text":"SJA = FSE · FEL = internkontroll","reason":"Fullstendig omvendt. SJA er internkontroll — ikke FSE. FEL er forskrift — ikke «bare» internkontroll."},{"option_text":"FSE dekker dokumentasjon · FEL dekker LOTO","reason":"Byttet om. FEL/§ 12 dokumentasjon. FSE/LOTO arbeidsmetode."},{"option_text":"Internkontroll erstatter FEL","reason":"Internkontroll supplerer — erstatter ikke lovkrav om forsvarlig planlegging."}],"rule":"FEL = plan. SJA = system. FSE = arbeidssikkerhet.","exam_strategy":{"look_for":"Tre-veis sammenligning — match hvert lag riktig.","keywords":"«kap. IV», «systematisk risiko», «arbeid på/nær anlegg».","traps":"Omvendt par, byttet doc/LOTO, erstatter.","elimination":"Steg 1: Tre begrep — tre roller. Steg 2: Strikk omvendt og erstatter."},"theory":{"lesson_slug":"fel-generelt/planlegging-risikovurdering","lesson_title":"Planlegging og risikovurdering","theory_ref":"THEORY_FEL_GENERELT_PHASE2.md § L3","competence_ref":"K08"}}}'::jsonb,
    updated_at = NOW()
  WHERE q.metadata->>'seed_key' = 'fel-generelt/planlegging-risikovurdering/FG15';

  GET DIAGNOSTICS updated_count = ROW_COUNT;
  total_updated := total_updated + updated_count;
  IF updated_count = 0 THEN
    RAISE WARNING 'No row updated for seed_key fel-generelt/planlegging-risikovurdering/FG15 (FG15)';
  END IF;

  -- fel-generelt/planlegging-risikovurdering/FG16
  UPDATE public.questions q
  SET
    explanation = 'Riktig svar: **Plan/tegning, vurdert avspenning, SJA/risiko (internkontroll) og tilstrekkelig kompetanse**

Hvorfor riktig svar er riktig
Arbeid i tavle med live side krever plan/tegning, vurdert avspenning, SJA/risiko og tilstrekkelig kompetanse — FEL forsvarlig planlegging + internkontroll + FSE. Muntlig avtale med eier er ikke plan. Prisoverslag er irrelevant. B16-dimensjonering er vern-modul — ikke planleggingskrav her.

Hva konseptet betyr
Før tavle med live side: hva skal røres, hvordan avspennes, hva er risiko, hvem har kompetanse. L3 sjekkliste — ikke «B16 alltid holder».

Praktisk eksempel fra elektrikerfaget
Formann planlegger kjøkkenkurs-utvidelse. Montøren krever enlinje, avspenningsplan, signert SJA og bekreftelse på at han har kompetanse for nær-spenning-arbeid — før han åpner tavle.

⚠️ Typisk eksamensfelle
«Muntlig avtale» og «B16 alltid» er distraktorer. Prisoverslag er irrelevant.

Hvorfor de andre svarene er feil
• Kun muntlig avtale med eier — Muntlig avtale erstatter ikke tegning, avspenning og risikovurdering.
• Prisoverslag — Økonomi er ikke planleggings- eller sikkerhetskrav.
• At B16 «alltid holder» — Dimensjonering er teknisk vern — ikke erstatning for plan, SJA og avspenning ved tavlearbeid.

Huskeregel
Tavle + live = plan + avspenning + SJA + kompetanse.

Hvordan tenke på teoriprøven
• Hva kandidaten bør se etter: Tavle/live side — hva må være klart før start?
• Ord som avslører riktig svar: «Plan/tegning», «avspenning», «SJA/risiko», «kompetanse».
• Distraktorer som ofte lurer: Muntlig, pris, B16.
• Slik eliminerer du feil svar: Steg 1: Tavle-scenario → plan+risiko. Steg 2: Strikk muntlig/pris/vern-dim.

Teorikobling
Planlegging og risikovurdering (fel-generelt/planlegging-risikovurdering)
THEORY_FEL_GENERELT_PHASE2.md § L3',
    metadata = '{"phase":2,"module_slug":"fel-generelt","content_version":"1.0.1","explanation_version":"2.0.0","explanation_format":"micro_lesson","competence_ref":"K05","seed_key":"fel-generelt/planlegging-risikovurdering/FG16","sort_in_lesson":3,"question_id":"FG16","micro_lesson":{"correct_answer":"**Plan/tegning, vurdert avspenning, SJA/risiko (internkontroll) og tilstrekkelig kompetanse**","why_correct":"Arbeid i tavle med live side krever plan/tegning, vurdert avspenning, SJA/risiko og tilstrekkelig kompetanse — FEL forsvarlig planlegging + internkontroll + FSE. Muntlig avtale med eier er ikke plan. Prisoverslag er irrelevant. B16-dimensjonering er vern-modul — ikke planleggingskrav her.","concept":"Før tavle med live side: hva skal røres, hvordan avspennes, hva er risiko, hvem har kompetanse. L3 sjekkliste — ikke «B16 alltid holder».","practical":"Formann planlegger kjøkkenkurs-utvidelse. Montøren krever enlinje, avspenningsplan, signert SJA og bekreftelse på at han har kompetanse for nær-spenning-arbeid — før han åpner tavle.","exam_trap":"«Muntlig avtale» og «B16 alltid» er distraktorer. Prisoverslag er irrelevant.","wrong_section_title":"Hvorfor de andre svarene er feil","wrong_options":[{"option_text":"Kun muntlig avtale med eier","reason":"Muntlig avtale erstatter ikke tegning, avspenning og risikovurdering."},{"option_text":"Prisoverslag","reason":"Økonomi er ikke planleggings- eller sikkerhetskrav."},{"option_text":"At B16 «alltid holder»","reason":"Dimensjonering er teknisk vern — ikke erstatning for plan, SJA og avspenning ved tavlearbeid."}],"rule":"Tavle + live = plan + avspenning + SJA + kompetanse.","exam_strategy":{"look_for":"Tavle/live side — hva må være klart før start?","keywords":"«Plan/tegning», «avspenning», «SJA/risiko», «kompetanse».","traps":"Muntlig, pris, B16.","elimination":"Steg 1: Tavle-scenario → plan+risiko. Steg 2: Strikk muntlig/pris/vern-dim."},"theory":{"lesson_slug":"fel-generelt/planlegging-risikovurdering","lesson_title":"Planlegging og risikovurdering","theory_ref":"THEORY_FEL_GENERELT_PHASE2.md § L3","competence_ref":"K05"}}}'::jsonb,
    updated_at = NOW()
  WHERE q.metadata->>'seed_key' = 'fel-generelt/planlegging-risikovurdering/FG16';

  GET DIAGNOSTICS updated_count = ROW_COUNT;
  total_updated := total_updated + updated_count;
  IF updated_count = 0 THEN
    RAISE WARNING 'No row updated for seed_key fel-generelt/planlegging-risikovurdering/FG16 (FG16)';
  END IF;

  -- fel-generelt/planlegging-risikovurdering/FG17
  UPDATE public.questions q
  SET
    explanation = 'Riktig svar: **Stoppe og be om avklart plan og tilsyn**

Hvorfor riktig svar er riktig
Lærling skal stoppe og be om avklart plan og tilsyn — avspenning og SJA mangler. Formanns ansvar fritar ikke lærling for å stoppe ved hull. Hovedbryter av uten plan/verifikasjon er uforsvarlig. Eiers signatur erstatter ikke plan.

Hva konseptet betyr
Lærling har plikt til å forstå plan og stoppe ved fare — ikke «utføre fordi formann sa det». K3-bryter kan involvere tavle og live side.

Praktisk eksempel fra elektrikerfaget
Lærling møter opp alene til K3-bryter, ingen SJA, uklart avspenning. Han ringer formann: «Jeg starter ikke uten plan og tilsyn — send erfaren montør eller avklar SJA.»

⚠️ Typisk eksamensfelle
«Utføre — formann ansvarlig» og «hoved av = OK» er feller.

Hvorfor de andre svarene er feil
• Utføre — formann er ansvarlig — Formann har ansvar, men lærling skal stoppe ved manglende plan — hierarki overstyrer ikke FEL/FSE.
• Slå av hovedbryter og jobbe videre — Hoved av ≠ plan + verifikasjon + SJA. Fortsatt hull i planlegging.
• Be eier signere ansvar — Eier kan ikke signere bort planleggings- og sikkerhetskrav.

Huskeregel
Lærling: stopp ved hull — be om plan og tilsyn.

Hvordan tenke på teoriprøven
• Hva kandidaten bør se etter: Lærling alene + manglende SJA/avspenning.
• Ord som avslører riktig svar: «Stoppe», «avklart plan og tilsyn».
• Distraktorer som ofte lurer: Formann ansvar, hoved av, eier signerer.
• Slik eliminerer du feil svar: Steg 1: Hull → stopp. Steg 2: Strikk utfør/hoved/eier.

Teorikobling
Planlegging og risikovurdering (fel-generelt/planlegging-risikovurdering)
THEORY_FEL_GENERELT_PHASE2.md § L3',
    metadata = '{"phase":2,"module_slug":"fel-generelt","content_version":"1.0.1","explanation_version":"2.0.0","explanation_format":"micro_lesson","competence_ref":"K05","seed_key":"fel-generelt/planlegging-risikovurdering/FG17","sort_in_lesson":4,"question_id":"FG17","micro_lesson":{"correct_answer":"**Stoppe og be om avklart plan og tilsyn**","why_correct":"Lærling skal stoppe og be om avklart plan og tilsyn — avspenning og SJA mangler. Formanns ansvar fritar ikke lærling for å stoppe ved hull. Hovedbryter av uten plan/verifikasjon er uforsvarlig. Eiers signatur erstatter ikke plan.","concept":"Lærling har plikt til å forstå plan og stoppe ved fare — ikke «utføre fordi formann sa det». K3-bryter kan involvere tavle og live side.","practical":"Lærling møter opp alene til K3-bryter, ingen SJA, uklart avspenning. Han ringer formann: «Jeg starter ikke uten plan og tilsyn — send erfaren montør eller avklar SJA.»","exam_trap":"«Utføre — formann ansvarlig» og «hoved av = OK» er feller.","wrong_section_title":"Hvorfor de andre svarene er feil","wrong_options":[{"option_text":"Utføre — formann er ansvarlig","reason":"Formann har ansvar, men lærling skal stoppe ved manglende plan — hierarki overstyrer ikke FEL/FSE."},{"option_text":"Slå av hovedbryter og jobbe videre","reason":"Hoved av ≠ plan + verifikasjon + SJA. Fortsatt hull i planlegging."},{"option_text":"Be eier signere ansvar","reason":"Eier kan ikke signere bort planleggings- og sikkerhetskrav."}],"rule":"Lærling: stopp ved hull — be om plan og tilsyn.","exam_strategy":{"look_for":"Lærling alene + manglende SJA/avspenning.","keywords":"«Stoppe», «avklart plan og tilsyn».","traps":"Formann ansvar, hoved av, eier signerer.","elimination":"Steg 1: Hull → stopp. Steg 2: Strikk utfør/hoved/eier."},"theory":{"lesson_slug":"fel-generelt/planlegging-risikovurdering","lesson_title":"Planlegging og risikovurdering","theory_ref":"THEORY_FEL_GENERELT_PHASE2.md § L3","competence_ref":"K05"}}}'::jsonb,
    updated_at = NOW()
  WHERE q.metadata->>'seed_key' = 'fel-generelt/planlegging-risikovurdering/FG17';

  GET DIAGNOSTICS updated_count = ROW_COUNT;
  total_updated := total_updated + updated_count;
  IF updated_count = 0 THEN
    RAISE WARNING 'No row updated for seed_key fel-generelt/planlegging-risikovurdering/FG17 (FG17)';
  END IF;

  -- fel-generelt/planlegging-risikovurdering/FG18
  UPDATE public.questions q
  SET
    explanation = 'Riktig svar: **Stoppe — SJA/risiko og forsvarlig plan (FEL) mangler; eskalér og avklar før arbeid i tavle**

Hvorfor riktig svar er riktig
Gammel modifisert tavle + upålitelig merking + løse lederender på live side + ingen SJA = stopp og eskalér. SJA etterpå og «forsiktig videre» er uakseptabelt. SJA dekker ikke FEL alene — begge kreves. FEL gjelder ved rehab.

Hva konseptet betyr
Integrert risiko-scenario: FEL plan + internkontroll SJA + synlig fare. Montøren skal ikke åpne tavle med løse live ledere uten plan.

Praktisk eksempel fra elektrikerfaget
Montøren fotograferer løse ledere, ringer formann/faglig ansvarlig: «Ingen SJA, live side eksponert — jeg åpner ikke tavle før risiko er avklart og tiltak på plass.»

⚠️ Typisk eksamensfelle
«SJA etterpå» og «forsiktig videre» er hovedfeller. «SJA dekker alt / FEL ikke rehab» er dobbelt feil.

Hvorfor de andre svarene er feil
• Start — SJA kan fylles ut etterpå — SJA/risiko skal vurderes før arbeid i farlig tavle — ikke etterpå-unnskyldning.
• Ta bilde og jobb forsiktig videre — Bilde dokumenterer fare — erstatter ikke stopp og utbedring/plan. Løse live ledere = umiddelbar eskalering.
• SJA alene dekker alt — FEL gjelder ikke ved rehab — FEL gjelder endring/rehab. SJA supplerer — dekker ikke bort FEL planleggingskrav.

Huskeregel
Live fare + ingen SJA = stopp og eskalér.

Hvordan tenke på teoriprøven
• Hva kandidaten bør se etter: Modifisert tavle, løse ledere, manglende SJA.
• Ord som avslører riktig svar: «Stoppe», «SJA/risiko og forsvarlig plan mangler», «eskalér».
• Distraktorer som ofte lurer: SJA etterpå, forsiktig videre, SJA=FEL.
• Slik eliminerer du feil svar: Steg 1: Synlig fare + hull → stopp. Steg 2: Strikk etterpå/forsiktig/SJA-only.

Teorikobling
Planlegging og risikovurdering (fel-generelt/planlegging-risikovurdering)
THEORY_FEL_GENERELT_PHASE2.md § L3',
    metadata = '{"phase":2,"module_slug":"fel-generelt","content_version":"1.0.1","explanation_version":"2.0.0","explanation_format":"micro_lesson","competence_ref":"K08","seed_key":"fel-generelt/planlegging-risikovurdering/FG18","sort_in_lesson":5,"question_id":"FG18","micro_lesson":{"correct_answer":"**Stoppe — SJA/risiko og forsvarlig plan (FEL) mangler; eskalér og avklar før arbeid i tavle**","why_correct":"Gammel modifisert tavle + upålitelig merking + løse lederender på live side + ingen SJA = stopp og eskalér. SJA etterpå og «forsiktig videre» er uakseptabelt. SJA dekker ikke FEL alene — begge kreves. FEL gjelder ved rehab.","concept":"Integrert risiko-scenario: FEL plan + internkontroll SJA + synlig fare. Montøren skal ikke åpne tavle med løse live ledere uten plan.","practical":"Montøren fotograferer løse ledere, ringer formann/faglig ansvarlig: «Ingen SJA, live side eksponert — jeg åpner ikke tavle før risiko er avklart og tiltak på plass.»","exam_trap":"«SJA etterpå» og «forsiktig videre» er hovedfeller. «SJA dekker alt / FEL ikke rehab» er dobbelt feil.","wrong_section_title":"Hvorfor de andre svarene er feil","wrong_options":[{"option_text":"Start — SJA kan fylles ut etterpå","reason":"SJA/risiko skal vurderes før arbeid i farlig tavle — ikke etterpå-unnskyldning."},{"option_text":"Ta bilde og jobb forsiktig videre","reason":"Bilde dokumenterer fare — erstatter ikke stopp og utbedring/plan. Løse live ledere = umiddelbar eskalering."},{"option_text":"SJA alene dekker alt — FEL gjelder ikke ved rehab","reason":"FEL gjelder endring/rehab. SJA supplerer — dekker ikke bort FEL planleggingskrav."}],"rule":"Live fare + ingen SJA = stopp og eskalér.","exam_strategy":{"look_for":"Modifisert tavle, løse ledere, manglende SJA.","keywords":"«Stoppe», «SJA/risiko og forsvarlig plan mangler», «eskalér».","traps":"SJA etterpå, forsiktig videre, SJA=FEL.","elimination":"Steg 1: Synlig fare + hull → stopp. Steg 2: Strikk etterpå/forsiktig/SJA-only."},"theory":{"lesson_slug":"fel-generelt/planlegging-risikovurdering","lesson_title":"Planlegging og risikovurdering","theory_ref":"THEORY_FEL_GENERELT_PHASE2.md § L3","competence_ref":"K08"}}}'::jsonb,
    updated_at = NOW()
  WHERE q.metadata->>'seed_key' = 'fel-generelt/planlegging-risikovurdering/FG18';

  GET DIAGNOSTICS updated_count = ROW_COUNT;
  total_updated := total_updated + updated_count;
  IF updated_count = 0 THEN
    RAISE WARNING 'No row updated for seed_key fel-generelt/planlegging-risikovurdering/FG18 (FG18)';
  END IF;

  -- fel-generelt/planlegging-risikovurdering/FG19
  UPDATE public.questions q
  SET
    explanation = 'Riktig svar: **Plan, tegning, avspenning/risiko avklart — stopp hvis hull**

Hvorfor riktig svar er riktig
For `fel-generelt` L3 er riktig svar plan, tegning, avspenning/risiko avklart — stopp hvis hull. Spørsmålet handler om hva som må være på plass før montøren starter i tavle — det er planleggings- og risikoplikt etter FEL kap. IV, supplert av internkontroll/SJA og FSE-prinsipper. Iz-beregning, valg av B/C-karakteristikk og NEK kapitteloppslag er tekniske oppgaver i andre moduler (vern, NEK). Eksamen tester modulgrense: når stem sier «jobbe i tavle — hva før start», skal du tenke plan og avspenning — ikke dimensjonering.

Hva konseptet betyr
L3 eier spørsmålet «var planlegging gjort før hammer/bor startet?» — ikke «regne vern». «Mest riktig for denne modulen» er eksplisitt hint om modulgrense. Montøren skal stoppe når tegning, avspenning eller risiko er ukjent — det er like viktig som å vite hva som er riktig svar når alt er klart.

Praktisk eksempel fra elektrikerfaget
Eksamen lister Iz, plan/avspenning, B/C og NEK kap. 52. Montøren velger plan, tegning, avspenning/risiko — fordi oppgaven er FEL planlegging, ikke verndimensjonering. Kollega som velger Iz har misforstått modul — riktig faglighet, feil eksamensoppgave.

⚠️ Typisk eksamensfelle
Iz, B/C, NEK kapittel er distraktorer fra andre moduler.

Hvorfor de andre svarene er feil
• Regne **Iz** for alle kurser — Iz/In/Ib er vern/NEK — ikke L3 planleggingsplikt. Modulgrense.
• Velge **B/C-karakteristikk** — Vern-dimensjonering — feil modul når spørsmålet er «før start i tavle».
• Finne **NEK 400 kap. 52** — NEK-oppslag — feil modul. Spørsmålet handler om plan, ikke tabell.

Huskeregel
Tavle før start → plan + avspenning + risiko (L3).

Hvordan tenke på teoriprøven
• Hva kandidaten bør se etter: «For denne modulen» + tavle — planlegging, ikke vern/NEK.
• Ord som avslører riktig svar: «Plan, tegning, avspenning/risiko», «stopp hvis hull».
• Distraktorer som ofte lurer: Iz, B/C, NEK kapittel.
• Slik eliminerer du feil svar: Steg 1: Modul = fel-generelt L3. Steg 2: Strikk vern/NEK. Steg 3: Velg plan.

Teorikobling
Planlegging og risikovurdering (fel-generelt/planlegging-risikovurdering)
THEORY_FEL_GENERELT_PHASE2.md § L3',
    metadata = '{"phase":2,"module_slug":"fel-generelt","content_version":"1.0.1","explanation_version":"2.0.0","explanation_format":"micro_lesson","competence_ref":"K05","seed_key":"fel-generelt/planlegging-risikovurdering/FG19","sort_in_lesson":6,"question_id":"FG19","micro_lesson":{"correct_answer":"**Plan, tegning, avspenning/risiko avklart — stopp hvis hull**","why_correct":"For `fel-generelt` L3 er riktig svar plan, tegning, avspenning/risiko avklart — stopp hvis hull. Spørsmålet handler om hva som må være på plass før montøren starter i tavle — det er planleggings- og risikoplikt etter FEL kap. IV, supplert av internkontroll/SJA og FSE-prinsipper. Iz-beregning, valg av B/C-karakteristikk og NEK kapitteloppslag er tekniske oppgaver i andre moduler (vern, NEK). Eksamen tester modulgrense: når stem sier «jobbe i tavle — hva før start», skal du tenke plan og avspenning — ikke dimensjonering.","concept":"L3 eier spørsmålet «var planlegging gjort før hammer/bor startet?» — ikke «regne vern». «Mest riktig for denne modulen» er eksplisitt hint om modulgrense. Montøren skal stoppe når tegning, avspenning eller risiko er ukjent — det er like viktig som å vite hva som er riktig svar når alt er klart.","practical":"Eksamen lister Iz, plan/avspenning, B/C og NEK kap. 52. Montøren velger plan, tegning, avspenning/risiko — fordi oppgaven er FEL planlegging, ikke verndimensjonering. Kollega som velger Iz har misforstått modul — riktig faglighet, feil eksamensoppgave.","exam_trap":"Iz, B/C, NEK kapittel er distraktorer fra andre moduler.","wrong_section_title":"Hvorfor de andre svarene er feil","wrong_options":[{"option_text":"Regne **Iz** for alle kurser","reason":"Iz/In/Ib er vern/NEK — ikke L3 planleggingsplikt. Modulgrense."},{"option_text":"Velge **B/C-karakteristikk**","reason":"Vern-dimensjonering — feil modul når spørsmålet er «før start i tavle»."},{"option_text":"Finne **NEK 400 kap. 52**","reason":"NEK-oppslag — feil modul. Spørsmålet handler om plan, ikke tabell."}],"rule":"Tavle før start → plan + avspenning + risiko (L3).","exam_strategy":{"look_for":"«For denne modulen» + tavle — planlegging, ikke vern/NEK.","keywords":"«Plan, tegning, avspenning/risiko», «stopp hvis hull».","traps":"Iz, B/C, NEK kapittel.","elimination":"Steg 1: Modul = fel-generelt L3. Steg 2: Strikk vern/NEK. Steg 3: Velg plan."},"theory":{"lesson_slug":"fel-generelt/planlegging-risikovurdering","lesson_title":"Planlegging og risikovurdering","theory_ref":"THEORY_FEL_GENERELT_PHASE2.md § L3","competence_ref":"K05"}}}'::jsonb,
    updated_at = NOW()
  WHERE q.metadata->>'seed_key' = 'fel-generelt/planlegging-risikovurdering/FG19';

  GET DIAGNOSTICS updated_count = ROW_COUNT;
  total_updated := total_updated + updated_count;
  IF updated_count = 0 THEN
    RAISE WARNING 'No row updated for seed_key fel-generelt/planlegging-risikovurdering/FG19 (FG19)';
  END IF;

  -- fel-generelt/planlegging-risikovurdering/FG20
  UPDATE public.questions q
  SET
    explanation = 'Riktig svar: **Formell SJA gjør at montør ikke trenger å vurdere FEL — internkontroll dekker alt**

Hvorfor riktig svar er riktig
Feil påstand er at formell SJA gjør at montør ikke trenger FEL — internkontroll dekker ikke bort FEL kap. IV. SJA dokumenterer bedriftens systematiske risikovurdering; FEL krever uansett forsvarlig planlegging og utførelse av selve anleggsarbeidet. De andre tre påstandene er riktige: montør skal stoppe ved ukjent plan/avspenning, SJA erstatter ikke FEL, og FEL-plan inkluderer arbeidsmetode og avspenning — ikke bare NEK-beregning.

Hva konseptet betyr
«Hvilken er feil»-oppgaver i L3 tester om du skiller internkontroll lag fra FEL lag. Begge skal finnes i praksis — SJA alene gir falsk trygghet hvis montøren tror FEL-planlegging er «ordnet» fordi skjema er utfylt.

Praktisk eksempel fra elektrikerfaget
Formann sier «SJA er fylt ut — da trenger du ikke tenke FEL». Montøren vet at SJA ikke erstatter FEL planleggingskrav: han må fortsatt ha tegning, avspenning og forsvarlig metode — SJA dokumenterer risiko, FEL krever forsvarlig utførelse.

⚠️ Typisk eksamensfelle
«SJA dekker alt / slipper FEL» er klassisk L3-felle.

Hvorfor de andre svarene er feil
• Utførende montør skal **stoppe** når plan eller avspenning er ukjent — Riktig påstand — ikke svar på «feil».
• Internkontroll/SJA er bedriftens **systematiske risiko** — erstatter **ikke** FELs krav om forsvarlig planlegging — Riktig skille — ikke feil påstand.
• FEL-planlegging inkluderer arbeidsmetode og avspenning — ikke bare NEK-beregning — Riktig — plan er mer enn beregning.

Huskeregel
SJA ≠ slipper FEL. Begge lag gjelder.

Hvordan tenke på teoriprøven
• Hva kandidaten bør se etter: «Feil påstand» om plan/risiko — internkontroll erstatter FEL.
• Ord som avslører riktig svar: «internkontroll dekker alt», «ikke trenger FEL».
• Distraktorer som ofte lurer: De tre riktige påstandene.
• Slik eliminerer du feil svar: Steg 1: Les «feil». Steg 2: SJA dekker ikke FEL.

Teorikobling
Planlegging og risikovurdering (fel-generelt/planlegging-risikovurdering)
THEORY_FEL_GENERELT_PHASE2.md § L3',
    metadata = '{"phase":2,"module_slug":"fel-generelt","content_version":"1.0.1","explanation_version":"2.0.0","explanation_format":"micro_lesson","competence_ref":"K05","seed_key":"fel-generelt/planlegging-risikovurdering/FG20","sort_in_lesson":7,"question_id":"FG20","micro_lesson":{"correct_answer":"**Formell SJA gjør at montør ikke trenger å vurdere FEL — internkontroll dekker alt**","why_correct":"Feil påstand er at formell SJA gjør at montør ikke trenger FEL — internkontroll dekker ikke bort FEL kap. IV. SJA dokumenterer bedriftens systematiske risikovurdering; FEL krever uansett forsvarlig planlegging og utførelse av selve anleggsarbeidet. De andre tre påstandene er riktige: montør skal stoppe ved ukjent plan/avspenning, SJA erstatter ikke FEL, og FEL-plan inkluderer arbeidsmetode og avspenning — ikke bare NEK-beregning.","concept":"«Hvilken er feil»-oppgaver i L3 tester om du skiller internkontroll lag fra FEL lag. Begge skal finnes i praksis — SJA alene gir falsk trygghet hvis montøren tror FEL-planlegging er «ordnet» fordi skjema er utfylt.","practical":"Formann sier «SJA er fylt ut — da trenger du ikke tenke FEL». Montøren vet at SJA ikke erstatter FEL planleggingskrav: han må fortsatt ha tegning, avspenning og forsvarlig metode — SJA dokumenterer risiko, FEL krever forsvarlig utførelse.","exam_trap":"«SJA dekker alt / slipper FEL» er klassisk L3-felle.","wrong_section_title":"Hvorfor de andre svarene er feil","wrong_options":[{"option_text":"Utførende montør skal **stoppe** når plan eller avspenning er ukjent","reason":"Riktig påstand — ikke svar på «feil»."},{"option_text":"Internkontroll/SJA er bedriftens **systematiske risiko** — erstatter **ikke** FELs krav om forsvarlig planlegging","reason":"Riktig skille — ikke feil påstand."},{"option_text":"FEL-planlegging inkluderer arbeidsmetode og avspenning — ikke bare NEK-beregning","reason":"Riktig — plan er mer enn beregning."}],"rule":"SJA ≠ slipper FEL. Begge lag gjelder.","exam_strategy":{"look_for":"«Feil påstand» om plan/risiko — internkontroll erstatter FEL.","keywords":"«internkontroll dekker alt», «ikke trenger FEL».","traps":"De tre riktige påstandene.","elimination":"Steg 1: Les «feil». Steg 2: SJA dekker ikke FEL."},"theory":{"lesson_slug":"fel-generelt/planlegging-risikovurdering","lesson_title":"Planlegging og risikovurdering","theory_ref":"THEORY_FEL_GENERELT_PHASE2.md § L3","competence_ref":"K05"}}}'::jsonb,
    updated_at = NOW()
  WHERE q.metadata->>'seed_key' = 'fel-generelt/planlegging-risikovurdering/FG20';

  GET DIAGNOSTICS updated_count = ROW_COUNT;
  total_updated := total_updated + updated_count;
  IF updated_count = 0 THEN
    RAISE WARNING 'No row updated for seed_key fel-generelt/planlegging-risikovurdering/FG20 (FG20)';
  END IF;

  -- fel-generelt/arbeid-pa-elektriske-anlegg/FG21
  UPDATE public.questions q
  SET
    explanation = 'Riktig svar: **Identifiser og verifiser riktig kurs før arbeid — merking alene er ikke nok; FSE krever sikker avspenning av riktig kurs**

Hvorfor riktig svar er riktig
Montøren stolte på merking og MCB-etikett uten å verifisere at riktig kurs faktisk var avspent. Resultatet ble at kjøkken mistet strøm — et klassisk tegn på feil identifisering. FSE krever at du avspenner og verifiserer **riktig** kurs, ikke «sannsynlig riktig» kurs. FEL kap. IV krever forsvarlig utførelse, som inkluderer at endringer ikke gjøres på feil kurs eller med feil avspenning. Merking i tavle og på stikk kan være utdatert, feil etter tidligere endringer, eller inkonsistent mellom enlinje og fysisk anlegg. Å slå av K5 uten måling på det aktuelle punktet er brudd på grunnprinsippet om spenningsløst arbeid med verifikasjon.

Hva konseptet betyr
Identifikasjon og verifikasjon av kurs er et **knyttet steg** i spenningsløst arbeid: finn kursen på enlinje/kursfortegnelse, slå av riktig vern, lås (LOTO), og **mål** at det aktuelle arbeidspunktet er spenningsløst. Merking er et hjelpemiddel — ikke en garanti. I FEL/FSE-perspektiv handler dette om forsvarlig arbeidsmetode: du skal ikke skade personer (feil kurs kan gi live arbeid) eller anlegg (utilsiktet avbrudd, feil kobling). Detaljert måleprosedyre eies av måling-modulen; denne modulen tester **prinsippet** at verifikasjon må skje før berøring av ledere.

Praktisk eksempel fra elektrikerfaget
Montøren skal bytte stikk merket K5 Stue Ø. Han slår av MCB K5, men måler ikke på stikkontakten. Kollega på kjøkken ringer: «Strømmen datt ut.» Montøren oppdager at K5 faktisk matet kjøkken — merkingen var feil etter eiers egen omlegging. Riktig prosedyre: lese enlinje, identifisere kurs, slå av vern, LOTO, måle L–N og L–PE på **stikket som skal jobbes på**, før dekksel tas av. Først da kan stikk byttes trygt uten å avbryte feil rom eller jobbe live.

⚠️ Typisk eksamensfelle
«Stue-stikk = alltid K5 — erfaring holder» er hovedfellen. Kandidater tror merking og erfaring erstatter måling. «FEL § 12 krever RCD-test først» forveksler dokumentasjon/kontroll med avspenningsprosedyre. «Kollega tar resten» ignorerer montørens eget ansvar for sikker metode.

Hvorfor de andre svarene er feil
• Stue-stikk = alltid K5 — erfaring holder — Merking og erfaring er aldri nok alene. Tavler endres over tid, eier kan ha koblet om, og etiketter kan mangle eller lyve. FSE krever verifisert avspenning — ikke gjetning.
• FEL § 12 krever RCD-test først — § 12 handler om kontroll og samsvarserklæring ved ferdigstillelse/endring — ikke avspenningsprosedyre under arbeid. RCD-test kan være del av kontroll **etter** jobb, men er ikke «første steg» ved bytte av stikk midt i arbeidet.
• Kollega tar resten — eiers problem — Montøren har plikt til forsvarlig arbeidsmetode uavhengig av hvem som «eier» merkingen. Feil avspenning er arbeidsulykkesrisiko og brudd på FSE — ikke noe man delegerer bort.

Huskeregel
Merking ≠ verifisert. Slå av, lås, **mål** — på riktig punkt.

Hvordan tenke på teoriprøven
• Hva kandidaten bør se etter: Scenario der montør slår av «riktig» vern etter merking, men noe går galt (feil rom mister strøm, eller arbeidspunkt fortsatt live). Svaret skal peke på identifikasjon + verifikasjon.
• Ord som avslører riktig svar: «feil kurs», «merking alene er ikke nok», «verifiser», «FSE», «sikker avspenning».
• Distraktorer som ofte lurer: Erfaring/merking som erstatning for måling. § 12/RCD-test når spørsmålet handler om arbeidsmetode under jobb.
• Slik eliminerer du feil svar: Steg 1: Er dette arbeidsmetode (FSE) eller dokumentasjon (§ 12)? Steg 2: Strikk «erfaring holder». Steg 3: Strikk § 12/RCD som avspenning. Steg 4: Velg identifiser + verifiser.

Teorikobling
Arbeid på og nær elektriske anlegg (fel-generelt/arbeid-pa-elektriske-anlegg)
THEORY_FEL_GENERELT_PHASE2.md § L4',
    metadata = '{"phase":2,"module_slug":"fel-generelt","content_version":"1.0.1","explanation_version":"2.0.0","explanation_format":"micro_lesson","competence_ref":"K05","seed_key":"fel-generelt/arbeid-pa-elektriske-anlegg/FG21","sort_in_lesson":1,"question_id":"FG21","micro_lesson":{"correct_answer":"**Identifiser og verifiser riktig kurs før arbeid — merking alene er ikke nok; FSE krever sikker avspenning av riktig kurs**","why_correct":"Montøren stolte på merking og MCB-etikett uten å verifisere at riktig kurs faktisk var avspent. Resultatet ble at kjøkken mistet strøm — et klassisk tegn på feil identifisering. FSE krever at du avspenner og verifiserer **riktig** kurs, ikke «sannsynlig riktig» kurs. FEL kap. IV krever forsvarlig utførelse, som inkluderer at endringer ikke gjøres på feil kurs eller med feil avspenning. Merking i tavle og på stikk kan være utdatert, feil etter tidligere endringer, eller inkonsistent mellom enlinje og fysisk anlegg. Å slå av K5 uten måling på det aktuelle punktet er brudd på grunnprinsippet om spenningsløst arbeid med verifikasjon.","concept":"Identifikasjon og verifikasjon av kurs er et **knyttet steg** i spenningsløst arbeid: finn kursen på enlinje/kursfortegnelse, slå av riktig vern, lås (LOTO), og **mål** at det aktuelle arbeidspunktet er spenningsløst. Merking er et hjelpemiddel — ikke en garanti. I FEL/FSE-perspektiv handler dette om forsvarlig arbeidsmetode: du skal ikke skade personer (feil kurs kan gi live arbeid) eller anlegg (utilsiktet avbrudd, feil kobling). Detaljert måleprosedyre eies av måling-modulen; denne modulen tester **prinsippet** at verifikasjon må skje før berøring av ledere.","practical":"Montøren skal bytte stikk merket K5 Stue Ø. Han slår av MCB K5, men måler ikke på stikkontakten. Kollega på kjøkken ringer: «Strømmen datt ut.» Montøren oppdager at K5 faktisk matet kjøkken — merkingen var feil etter eiers egen omlegging. Riktig prosedyre: lese enlinje, identifisere kurs, slå av vern, LOTO, måle L–N og L–PE på **stikket som skal jobbes på**, før dekksel tas av. Først da kan stikk byttes trygt uten å avbryte feil rom eller jobbe live.","exam_trap":"«Stue-stikk = alltid K5 — erfaring holder» er hovedfellen. Kandidater tror merking og erfaring erstatter måling. «FEL § 12 krever RCD-test først» forveksler dokumentasjon/kontroll med avspenningsprosedyre. «Kollega tar resten» ignorerer montørens eget ansvar for sikker metode.","wrong_section_title":"Hvorfor de andre svarene er feil","wrong_options":[{"option_text":"Stue-stikk = alltid K5 — erfaring holder","reason":"Merking og erfaring er aldri nok alene. Tavler endres over tid, eier kan ha koblet om, og etiketter kan mangle eller lyve. FSE krever verifisert avspenning — ikke gjetning."},{"option_text":"FEL § 12 krever RCD-test først","reason":"§ 12 handler om kontroll og samsvarserklæring ved ferdigstillelse/endring — ikke avspenningsprosedyre under arbeid. RCD-test kan være del av kontroll **etter** jobb, men er ikke «første steg» ved bytte av stikk midt i arbeidet."},{"option_text":"Kollega tar resten — eiers problem","reason":"Montøren har plikt til forsvarlig arbeidsmetode uavhengig av hvem som «eier» merkingen. Feil avspenning er arbeidsulykkesrisiko og brudd på FSE — ikke noe man delegerer bort."}],"rule":"Merking ≠ verifisert. Slå av, lås, **mål** — på riktig punkt.","exam_strategy":{"look_for":"Scenario der montør slår av «riktig» vern etter merking, men noe går galt (feil rom mister strøm, eller arbeidspunkt fortsatt live). Svaret skal peke på identifikasjon + verifikasjon.","keywords":"«feil kurs», «merking alene er ikke nok», «verifiser», «FSE», «sikker avspenning».","traps":"Erfaring/merking som erstatning for måling. § 12/RCD-test når spørsmålet handler om arbeidsmetode under jobb.","elimination":"Steg 1: Er dette arbeidsmetode (FSE) eller dokumentasjon (§ 12)? Steg 2: Strikk «erfaring holder». Steg 3: Strikk § 12/RCD som avspenning. Steg 4: Velg identifiser + verifiser."},"theory":{"lesson_slug":"fel-generelt/arbeid-pa-elektriske-anlegg","lesson_title":"Arbeid på og nær elektriske anlegg","theory_ref":"THEORY_FEL_GENERELT_PHASE2.md § L4","competence_ref":"K05"}}}'::jsonb,
    updated_at = NOW()
  WHERE q.metadata->>'seed_key' = 'fel-generelt/arbeid-pa-elektriske-anlegg/FG21';

  GET DIAGNOSTICS updated_count = ROW_COUNT;
  total_updated := total_updated + updated_count;
  IF updated_count = 0 THEN
    RAISE WARNING 'No row updated for seed_key fel-generelt/arbeid-pa-elektriske-anlegg/FG21 (FG21)';
  END IF;

  -- fel-generelt/arbeid-pa-elektriske-anlegg/FG22
  UPDATE public.questions q
  SET
    explanation = 'Riktig svar: **FSE** (spenningsløst, verifikasjon) — FEL krever forsvarlig utførelse

Hvorfor riktig svar er riktig
Spørsmålet spesifiserer «sikkerhet under arbeid» og «kursen skal byttes» — det handler om **arbeidsmetode**, ikke verndimensjonering eller dokumentasjon. FSE regulerer sikkerhet ved arbeid på og nær elektriske anlegg: avspenning, LOTO, verifikasjon av spenningsløs tilstand, og vilkår for arbeid ved spenning. FEL kap. IV krever forsvarlig utførelse og inkluderer at montøren ikke jobber uforsvarlig — men det **primære** regelverket for «hvordan jobbe trygt under bytte av kurs» er FSE. FEL og FSE virker sammen: FEL sier anlegget skal være forsvarlig; FSE sier personen skal ikke skades mens du får det til.

Hva konseptet betyr
Regelverksdeling er kjernestoff i `fel-generelt` L4: **FEL** = anleggets kvalitet (design, utførelse, dokumentasjon) · **FSE** = personsikkerhet under arbeid (avspenning, nær spenning, PPE). Når eksamen spør «sikkerhet under arbeid», skal du nesten alltid tenke FSE først. § 23 er overstrømsvern (Phase 1 `fel-forskrifter`). NEK kap. 43 er beskyttelse mot støy/stråling — feil tema. «Internkontroll § 12» blander HMS-system med FEL kap. III — dobbelt feil.

Praktisk eksempel fra elektrikerfaget
Montøren skal bytte defekt automatsikring på K4. Formann spør: «Hvilket regelverk styrer hvordan du gjør det?» Riktig svar: FSE for avspenning og verifikasjon; FEL for at den nye kursen skal være forsvarlig dimensjonert og dokumentert etterpå. Montøren planlegger LOTO, måler spenningsløs, bytter vern, tester — FSE-steg. Deretter oppdaterer kursfortegnelse og leverer grunnlag til § 12 — FEL-steg (L2/L5).

⚠️ Typisk eksamensfelle
Kandidater velger FEL § 23 når de ser «kurs» og «vern» — § 23 er **overstrøm**, ikke avspenning. «Internkontroll § 12» forveksler bedriftssystem med samsvarserklæring. NEK kap. 43 er sjelden relevant på ELE3030 FEL-generelt.

Hvorfor de andre svarene er feil
• FEL § 23 overstrøm — § 23 regulerer overstrømsbeskyttelse (vern, kabel) — ikke prosedyre for avspenning under arbeid. Dette er klassisk modulgrense-felle: «kurs» i spørsmålet betyr arbeidsoppgave, ikke verndimensjonering.
• NEK 400 kap. 43 — Kapittel 43 handler om beskyttelse mot elektromagnetisk forstyrrelse — irrelevant for «sikkerhet under arbeid ved kursbytte». Distraktor for kandidater som søker NEK-nummer uten å lese scenario.
• Internkontroll § 12 — Internkontroll er bedriftens HMS-system; § 12 er samsvarserklæring — verken er «primært regelverk for sikkerhet under arbeid». SJA (internkontroll) **supplerer**, men FSE er hjemmelen for arbeidsmetode.

Huskeregel
Sikkerhet **under arbeid** → FSE. Forsvarlig **anlegg** → FEL.

Hvordan tenke på teoriprøven
• Hva kandidaten bør se etter: Nøkkelord «sikkerhet under arbeid», «bytte kurs», «avspenning» — peker mot FSE.
• Ord som avslører riktig svar: «spenningsløst», «verifikasjon», «FSE», «forsvarlig utførelse (FEL)».
• Distraktorer som ofte lurer: § 23 ved ordet «kurs/vern». § 12 ved ordet «kontroll». NEK-kapittel uten kontekst.
• Slik eliminerer du feil svar: Steg 1: Personsikkerhet under jobb? → FSE. Steg 2: Strikk § 23 (overstrøm). Steg 3: Strikk § 12/NEK 43. Steg 4: Velg FSE + FEL-kobling.

Teorikobling
Arbeid på og nær elektriske anlegg (fel-generelt/arbeid-pa-elektriske-anlegg)
THEORY_FEL_GENERELT_PHASE2.md § L4',
    metadata = '{"phase":2,"module_slug":"fel-generelt","content_version":"1.0.1","explanation_version":"2.0.0","explanation_format":"micro_lesson","competence_ref":"K05","seed_key":"fel-generelt/arbeid-pa-elektriske-anlegg/FG22","sort_in_lesson":2,"question_id":"FG22","micro_lesson":{"correct_answer":"**FSE** (spenningsløst, verifikasjon) — FEL krever forsvarlig utførelse","why_correct":"Spørsmålet spesifiserer «sikkerhet under arbeid» og «kursen skal byttes» — det handler om **arbeidsmetode**, ikke verndimensjonering eller dokumentasjon. FSE regulerer sikkerhet ved arbeid på og nær elektriske anlegg: avspenning, LOTO, verifikasjon av spenningsløs tilstand, og vilkår for arbeid ved spenning. FEL kap. IV krever forsvarlig utførelse og inkluderer at montøren ikke jobber uforsvarlig — men det **primære** regelverket for «hvordan jobbe trygt under bytte av kurs» er FSE. FEL og FSE virker sammen: FEL sier anlegget skal være forsvarlig; FSE sier personen skal ikke skades mens du får det til.","concept":"Regelverksdeling er kjernestoff i `fel-generelt` L4: **FEL** = anleggets kvalitet (design, utførelse, dokumentasjon) · **FSE** = personsikkerhet under arbeid (avspenning, nær spenning, PPE). Når eksamen spør «sikkerhet under arbeid», skal du nesten alltid tenke FSE først. § 23 er overstrømsvern (Phase 1 `fel-forskrifter`). NEK kap. 43 er beskyttelse mot støy/stråling — feil tema. «Internkontroll § 12» blander HMS-system med FEL kap. III — dobbelt feil.","practical":"Montøren skal bytte defekt automatsikring på K4. Formann spør: «Hvilket regelverk styrer hvordan du gjør det?» Riktig svar: FSE for avspenning og verifikasjon; FEL for at den nye kursen skal være forsvarlig dimensjonert og dokumentert etterpå. Montøren planlegger LOTO, måler spenningsløs, bytter vern, tester — FSE-steg. Deretter oppdaterer kursfortegnelse og leverer grunnlag til § 12 — FEL-steg (L2/L5).","exam_trap":"Kandidater velger FEL § 23 når de ser «kurs» og «vern» — § 23 er **overstrøm**, ikke avspenning. «Internkontroll § 12» forveksler bedriftssystem med samsvarserklæring. NEK kap. 43 er sjelden relevant på ELE3030 FEL-generelt.","wrong_section_title":"Hvorfor de andre svarene er feil","wrong_options":[{"option_text":"FEL § 23 overstrøm","reason":"§ 23 regulerer overstrømsbeskyttelse (vern, kabel) — ikke prosedyre for avspenning under arbeid. Dette er klassisk modulgrense-felle: «kurs» i spørsmålet betyr arbeidsoppgave, ikke verndimensjonering."},{"option_text":"NEK 400 kap. 43","reason":"Kapittel 43 handler om beskyttelse mot elektromagnetisk forstyrrelse — irrelevant for «sikkerhet under arbeid ved kursbytte». Distraktor for kandidater som søker NEK-nummer uten å lese scenario."},{"option_text":"Internkontroll § 12","reason":"Internkontroll er bedriftens HMS-system; § 12 er samsvarserklæring — verken er «primært regelverk for sikkerhet under arbeid». SJA (internkontroll) **supplerer**, men FSE er hjemmelen for arbeidsmetode."}],"rule":"Sikkerhet **under arbeid** → FSE. Forsvarlig **anlegg** → FEL.","exam_strategy":{"look_for":"Nøkkelord «sikkerhet under arbeid», «bytte kurs», «avspenning» — peker mot FSE.","keywords":"«spenningsløst», «verifikasjon», «FSE», «forsvarlig utførelse (FEL)».","traps":"§ 23 ved ordet «kurs/vern». § 12 ved ordet «kontroll». NEK-kapittel uten kontekst.","elimination":"Steg 1: Personsikkerhet under jobb? → FSE. Steg 2: Strikk § 23 (overstrøm). Steg 3: Strikk § 12/NEK 43. Steg 4: Velg FSE + FEL-kobling."},"theory":{"lesson_slug":"fel-generelt/arbeid-pa-elektriske-anlegg","lesson_title":"Arbeid på og nær elektriske anlegg","theory_ref":"THEORY_FEL_GENERELT_PHASE2.md § L4","competence_ref":"K05"}}}'::jsonb,
    updated_at = NOW()
  WHERE q.metadata->>'seed_key' = 'fel-generelt/arbeid-pa-elektriske-anlegg/FG22';

  GET DIAGNOSTICS updated_count = ROW_COUNT;
  total_updated := total_updated + updated_count;
  IF updated_count = 0 THEN
    RAISE WARNING 'No row updated for seed_key fel-generelt/arbeid-pa-elektriske-anlegg/FG22 (FG22)';
  END IF;

  -- fel-generelt/arbeid-pa-elektriske-anlegg/FG23
  UPDATE public.questions q
  SET
    explanation = 'Riktig svar: **Avvis — arbeid «nær spenning» krever plan, avskjerming/PPE og FSE; ikke åpne live side uten kontrollert arbeid**

Hvorfor riktig svar er riktig
Montøren jobbet på avspent del, men formann vil skru inn hovedbryter og teste live kurser mens montøren dokumenterer — med **live side ikke avsperret** i samme tavle. Dette er arbeid **nær spenning**: fare ved nærhet, feil bevegelser, verktøy, eller utilsiktet berøring av live deler. FSE krever plan, metode, avskjerming, PPE og kompetanse — ikke «jeg holder meg på min side». Å si OK fordi «jeg holdt meg på avspent del» undervurderer risiko i delvis live tavler. Montøren skal **avvise** og kreve kontrollert arbeidsform — enten full avspenning, tydelig avskjerming, eller at live testing skjer når montøren er utenfor faresonen.

Hva konseptet betyr
«Nær spenning» dekker arbeid i nærheten av spenningførende deler **uten** nødvendigvis direkte berøring — typisk i tavler med live buss, når kollega energiserer, eller ved kabeltrekking i tavlerom med andre kurser live. FSE gjelder uansett om hovedbryter er på eller av på andre kurser. SJA (internkontroll) dokumenterer risiko, men **erstatter ikke** FSE-krav. FEL § 12 er irrelevant for midlertidig live testing i tavle — det handler om samsvar ved ferdigstillelse.

Praktisk eksempel fra elektrikerfaget
Montøren har koblet ferdig ny kurs på avspent side av tavle. Formann vil slå på hoved for å teste K2 og K3 live mens montøren sitter inne i tavlen og fyller kursfortegnelse — live buss er 30 cm unna, ingen avskjerming. Montøren stopper: «Jeg går ut av tavlen mens du tester, eller vi avskjermer live del.» Dette er faglig korrekt — ikke «vanskelig». Arbeid nær spenning uten tiltak er en av hovedårsakene til tavleulykker.

⚠️ Typisk eksamensfelle
«OK — montøren holdt seg på avspent del» virker fornuftig men er feil — nærhet til live deler krever tiltak. «Kun SJA trengs — FSE gjelder ikke når hoved er på» er direkte motsatt av FSE (FSE gjelder nettopp når anlegg er energisk). § 12 som svar på live testing er modulgrense-feil.

Hvorfor de andre svarene er feil
• OK — montøren holdt seg på avspent del — Å holde seg på «sin side» er ikke tilstrekkelig når live buss er uavskjermet i samme arbeidsområde. Kollega som energiserer kan også skape overspenning/transienter. FSE krever bevisst plan — ikke implicit tillit.
• FEL § 12 krever test først — § 12 gjelder kontroll og samsvarserklæring ved **ferdig** endring — ikke godkjenning av live testing midt i arbeidsøkt. Funksjonstest kan være del av kontroll **etter** forsvarlig ferdigstillelse, ikke unnskyldning for live side uten tiltak.
• Kun SJA trengs — FSE gjelder ikke når hoved er på — FSE gjelder **mer** når anlegg er energisk — ikke mindre. SJA er internkontroll, ikke erstatning for FSE. Dette alternativet tester om kandidaten tror FSE kun gjelder ved «alt av».

Huskeregel
Live side i tavle → plan, avskjerming, PPE — eller gå ut.

Hvordan tenke på teoriprøven
• Hva kandidaten bør se etter: Delvis live tavle, kollega vil energisere, montør fortsatt inne — «nær spenning»-scenario.
• Ord som avslører riktig svar: «live side ikke avsperret», «avvis», «nær spenning», «avskjerming/PPE», «FSE».
• Distraktorer som ofte lurer: «Holdt meg på avspent del» virker pragmatisk. SJA uten FSE. § 12 ved ordet «test».
• Slik eliminerer du feil svar: Steg 1: Er live deler nær arbeidsplass? Steg 2: Strikk «OK på avspent del alene». Steg 3: Strikk SJA uten FSE og § 12. Steg 4: Velg avvis + plan/avskjerming.

Teorikobling
Arbeid på og nær elektriske anlegg (fel-generelt/arbeid-pa-elektriske-anlegg)
THEORY_FEL_GENERELT_PHASE2.md § L4',
    metadata = '{"phase":2,"module_slug":"fel-generelt","content_version":"1.0.1","explanation_version":"2.0.0","explanation_format":"micro_lesson","competence_ref":"K05","seed_key":"fel-generelt/arbeid-pa-elektriske-anlegg/FG23","sort_in_lesson":3,"question_id":"FG23","micro_lesson":{"correct_answer":"**Avvis — arbeid «nær spenning» krever plan, avskjerming/PPE og FSE; ikke åpne live side uten kontrollert arbeid**","why_correct":"Montøren jobbet på avspent del, men formann vil skru inn hovedbryter og teste live kurser mens montøren dokumenterer — med **live side ikke avsperret** i samme tavle. Dette er arbeid **nær spenning**: fare ved nærhet, feil bevegelser, verktøy, eller utilsiktet berøring av live deler. FSE krever plan, metode, avskjerming, PPE og kompetanse — ikke «jeg holder meg på min side». Å si OK fordi «jeg holdt meg på avspent del» undervurderer risiko i delvis live tavler. Montøren skal **avvise** og kreve kontrollert arbeidsform — enten full avspenning, tydelig avskjerming, eller at live testing skjer når montøren er utenfor faresonen.","concept":"«Nær spenning» dekker arbeid i nærheten av spenningførende deler **uten** nødvendigvis direkte berøring — typisk i tavler med live buss, når kollega energiserer, eller ved kabeltrekking i tavlerom med andre kurser live. FSE gjelder uansett om hovedbryter er på eller av på andre kurser. SJA (internkontroll) dokumenterer risiko, men **erstatter ikke** FSE-krav. FEL § 12 er irrelevant for midlertidig live testing i tavle — det handler om samsvar ved ferdigstillelse.","practical":"Montøren har koblet ferdig ny kurs på avspent side av tavle. Formann vil slå på hoved for å teste K2 og K3 live mens montøren sitter inne i tavlen og fyller kursfortegnelse — live buss er 30 cm unna, ingen avskjerming. Montøren stopper: «Jeg går ut av tavlen mens du tester, eller vi avskjermer live del.» Dette er faglig korrekt — ikke «vanskelig». Arbeid nær spenning uten tiltak er en av hovedårsakene til tavleulykker.","exam_trap":"«OK — montøren holdt seg på avspent del» virker fornuftig men er feil — nærhet til live deler krever tiltak. «Kun SJA trengs — FSE gjelder ikke når hoved er på» er direkte motsatt av FSE (FSE gjelder nettopp når anlegg er energisk). § 12 som svar på live testing er modulgrense-feil.","wrong_section_title":"Hvorfor de andre svarene er feil","wrong_options":[{"option_text":"OK — montøren holdt seg på avspent del","reason":"Å holde seg på «sin side» er ikke tilstrekkelig når live buss er uavskjermet i samme arbeidsområde. Kollega som energiserer kan også skape overspenning/transienter. FSE krever bevisst plan — ikke implicit tillit."},{"option_text":"FEL § 12 krever test først","reason":"§ 12 gjelder kontroll og samsvarserklæring ved **ferdig** endring — ikke godkjenning av live testing midt i arbeidsøkt. Funksjonstest kan være del av kontroll **etter** forsvarlig ferdigstillelse, ikke unnskyldning for live side uten tiltak."},{"option_text":"Kun SJA trengs — FSE gjelder ikke når hoved er på","reason":"FSE gjelder **mer** når anlegg er energisk — ikke mindre. SJA er internkontroll, ikke erstatning for FSE. Dette alternativet tester om kandidaten tror FSE kun gjelder ved «alt av»."}],"rule":"Live side i tavle → plan, avskjerming, PPE — eller gå ut.","exam_strategy":{"look_for":"Delvis live tavle, kollega vil energisere, montør fortsatt inne — «nær spenning»-scenario.","keywords":"«live side ikke avsperret», «avvis», «nær spenning», «avskjerming/PPE», «FSE».","traps":"«Holdt meg på avspent del» virker pragmatisk. SJA uten FSE. § 12 ved ordet «test».","elimination":"Steg 1: Er live deler nær arbeidsplass? Steg 2: Strikk «OK på avspent del alene». Steg 3: Strikk SJA uten FSE og § 12. Steg 4: Velg avvis + plan/avskjerming."},"theory":{"lesson_slug":"fel-generelt/arbeid-pa-elektriske-anlegg","lesson_title":"Arbeid på og nær elektriske anlegg","theory_ref":"THEORY_FEL_GENERELT_PHASE2.md § L4","competence_ref":"K05"}}}'::jsonb,
    updated_at = NOW()
  WHERE q.metadata->>'seed_key' = 'fel-generelt/arbeid-pa-elektriske-anlegg/FG23';

  GET DIAGNOSTICS updated_count = ROW_COUNT;
  total_updated := total_updated + updated_count;
  IF updated_count = 0 THEN
    RAISE WARNING 'No row updated for seed_key fel-generelt/arbeid-pa-elektriske-anlegg/FG23 (FG23)';
  END IF;

  -- fel-generelt/arbeid-pa-elektriske-anlegg/FG24
  UPDATE public.questions q
  SET
    explanation = 'Riktig svar: **FSE gjelder ved arbeid på og nær elektriske anlegg — inkludert lavspenning**

Hvorfor riktig svar er riktig
FSE (Forskrift om sikkerhet ved arbeid i og ved elektriske anlegg) gjelder når personer utfører arbeid på eller i nærheten av elektriske anlegg — inkludert **lavspenning** i bolig og næring. Dette er grunnleggende for montører som jobber i tavler, bytter stikk, trekker kabel og feilsøker. FSE erstatter ikke FEL § 12 — de har ulike formål (personsikkerhet vs. samsvarserklæring). FSE regulerer heller ikke kabeldimensjonering — det er NEK/FEL kap. IV metode. «Bare høyspenning» er vanlig myte blant lærlinger — lavspenning kan drepe.

Hva konseptet betyr
FSE er **arbeidsforskriften** for elektro: avspenning, fem sikkerhetsregler (intro i `sikkerhet`), arbeid ved spenning som unntak, nær spenning, PPE, kompetanse. Virkeområdet omfatter det montøren gjør daglig — 230 V boligtavle er fullt innenfor FSE. FEL og FSE overlapper i praksis (forsvarlig utførelse krever begge), men spørsmålet tester ren FSE-forståelse. Modulgrense: FSE-dybde (LOTO-prosedyre) eies av `sikkerhet`-modulen; `fel-generelt` L4 tester prinsippet.

Praktisk eksempel fra elektrikerfaget
Lærling spør: «Gjelder FSE bare når vi jobber på transformatorstasjon?» Formann svarer: «FSE gjelder hver gang du åpner en boligtavle og skal bytte en automatsikring — det er lavspenning, men det er arbeid på elektrisk anlegg.» Lærlingen lærer at FSE er hverdagsregelverk, ikke «industrilov».

⚠️ Typisk eksamensfelle
«FSE gjelder bare høyspenning» er den klassiske feilen — mange undervurderer lavspenning. «FSE erstatter FEL § 12» blander personsikkerhet og dokumentasjon. «FSE regulerer kabeldimensjonering» sender kandidaten til feil modul (NEK/vern).

Hvorfor de andre svarene er feil
• FSE gjelder bare høyspenning — Feil. FSE omfatter arbeid på lavspenningsanlegg — nettopp det montører i ELE3030 jobber med. Høyspenning har **strammere** krav, men lavspenning er ikke unntatt.
• FSE erstatter FEL § 12 — FSE og § 12 løser ulike problemer. FSE: ingen skade under arbeid. § 12: anlegget oppfyller FEL ved overlevering. Begge kan være relevante i samme prosjekt, men ingen erstatter den andre.
• FSE regulerer kabeldimensjonering — Dimensjonering følger NEK 400 under FEL kap. IV — ikke FSE. FSE kan kreve riktig verktøy og metode, men «hvilket snitt på kabel» er teknisk norm, ikke arbeidsforskrift.

Huskeregel
FSE = arbeid på/nær anlegg — **inkludert 230 V**.

Hvordan tenke på teoriprøven
• Hva kandidaten bør se etter: Rent konseptspørsmål om FSEs virkeområde — velg lavspenning inkludert.
• Ord som avslører riktig svar: «på og nær», «elektriske anlegg», «inkludert lavspenning».
• Distraktorer som ofte lurer: Høyspenning-only myte. Erstatning for § 12. Kabeldimensjonering.
• Slik eliminerer du feil svar: Steg 1: FSE = arbeidsforskrift for alle spenningsnivå montøren møter. Steg 2: Strikk høyspenning-only. Steg 3: Strikk § 12 og dimensjonering. Steg 4: Velg lavspenning inkludert.

Teorikobling
Arbeid på og nær elektriske anlegg (fel-generelt/arbeid-pa-elektriske-anlegg)
THEORY_FEL_GENERELT_PHASE2.md § L4',
    metadata = '{"phase":2,"module_slug":"fel-generelt","content_version":"1.0.1","explanation_version":"2.0.0","explanation_format":"micro_lesson","competence_ref":"K05","seed_key":"fel-generelt/arbeid-pa-elektriske-anlegg/FG24","sort_in_lesson":4,"question_id":"FG24","micro_lesson":{"correct_answer":"**FSE gjelder ved arbeid på og nær elektriske anlegg — inkludert lavspenning**","why_correct":"FSE (Forskrift om sikkerhet ved arbeid i og ved elektriske anlegg) gjelder når personer utfører arbeid på eller i nærheten av elektriske anlegg — inkludert **lavspenning** i bolig og næring. Dette er grunnleggende for montører som jobber i tavler, bytter stikk, trekker kabel og feilsøker. FSE erstatter ikke FEL § 12 — de har ulike formål (personsikkerhet vs. samsvarserklæring). FSE regulerer heller ikke kabeldimensjonering — det er NEK/FEL kap. IV metode. «Bare høyspenning» er vanlig myte blant lærlinger — lavspenning kan drepe.","concept":"FSE er **arbeidsforskriften** for elektro: avspenning, fem sikkerhetsregler (intro i `sikkerhet`), arbeid ved spenning som unntak, nær spenning, PPE, kompetanse. Virkeområdet omfatter det montøren gjør daglig — 230 V boligtavle er fullt innenfor FSE. FEL og FSE overlapper i praksis (forsvarlig utførelse krever begge), men spørsmålet tester ren FSE-forståelse. Modulgrense: FSE-dybde (LOTO-prosedyre) eies av `sikkerhet`-modulen; `fel-generelt` L4 tester prinsippet.","practical":"Lærling spør: «Gjelder FSE bare når vi jobber på transformatorstasjon?» Formann svarer: «FSE gjelder hver gang du åpner en boligtavle og skal bytte en automatsikring — det er lavspenning, men det er arbeid på elektrisk anlegg.» Lærlingen lærer at FSE er hverdagsregelverk, ikke «industrilov».","exam_trap":"«FSE gjelder bare høyspenning» er den klassiske feilen — mange undervurderer lavspenning. «FSE erstatter FEL § 12» blander personsikkerhet og dokumentasjon. «FSE regulerer kabeldimensjonering» sender kandidaten til feil modul (NEK/vern).","wrong_section_title":"Hvorfor de andre svarene er feil","wrong_options":[{"option_text":"FSE gjelder bare høyspenning","reason":"Feil. FSE omfatter arbeid på lavspenningsanlegg — nettopp det montører i ELE3030 jobber med. Høyspenning har **strammere** krav, men lavspenning er ikke unntatt."},{"option_text":"FSE erstatter FEL § 12","reason":"FSE og § 12 løser ulike problemer. FSE: ingen skade under arbeid. § 12: anlegget oppfyller FEL ved overlevering. Begge kan være relevante i samme prosjekt, men ingen erstatter den andre."},{"option_text":"FSE regulerer kabeldimensjonering","reason":"Dimensjonering følger NEK 400 under FEL kap. IV — ikke FSE. FSE kan kreve riktig verktøy og metode, men «hvilket snitt på kabel» er teknisk norm, ikke arbeidsforskrift."}],"rule":"FSE = arbeid på/nær anlegg — **inkludert 230 V**.","exam_strategy":{"look_for":"Rent konseptspørsmål om FSEs virkeområde — velg lavspenning inkludert.","keywords":"«på og nær», «elektriske anlegg», «inkludert lavspenning».","traps":"Høyspenning-only myte. Erstatning for § 12. Kabeldimensjonering.","elimination":"Steg 1: FSE = arbeidsforskrift for alle spenningsnivå montøren møter. Steg 2: Strikk høyspenning-only. Steg 3: Strikk § 12 og dimensjonering. Steg 4: Velg lavspenning inkludert."},"theory":{"lesson_slug":"fel-generelt/arbeid-pa-elektriske-anlegg","lesson_title":"Arbeid på og nær elektriske anlegg","theory_ref":"THEORY_FEL_GENERELT_PHASE2.md § L4","competence_ref":"K05"}}}'::jsonb,
    updated_at = NOW()
  WHERE q.metadata->>'seed_key' = 'fel-generelt/arbeid-pa-elektriske-anlegg/FG24';

  GET DIAGNOSTICS updated_count = ROW_COUNT;
  total_updated := total_updated + updated_count;
  IF updated_count = 0 THEN
    RAISE WARNING 'No row updated for seed_key fel-generelt/arbeid-pa-elektriske-anlegg/FG24 (FG24)';
  END IF;

  -- fel-generelt/arbeid-pa-elektriske-anlegg/FG25
  UPDATE public.questions q
  SET
    explanation = 'Riktig svar: **Ingen av disse — avspenning er FSE, ikke § 23 (overstrøm)**

Hvorfor riktig svar er riktig
Spørsmålet er en **distraktor-felle**: det later som avspenning skal finnes i en FEL-paragraf blant alternativene. § 12 = kontroll/samsvar. § 9 = ansvar. § 14 = melding til tilsyn. § 23 = overstrømsbeskyttelse — **ikke** avspenning. Avspenningsprosedyre (identifiser, slå av, lås, verifiser) hører hjemme i **FSE**, ikke i FEL § 12/9/14/23. FEL kap. IV krever forsvarlig utførelse — som **impliserer** spenningsløst arbeid — men selve prosedyren er FSE. Eksamen tester om du kan **avvise feil paragraf-tilordning**.

Hva konseptet betyr
Paragraf-pugging uten temaforståelse er L6-stoff, men FG25 tilhører L4 fordi det kobler FEL↔FSE. Kandidater som har hørt «§ 23 = vern» kan velge § 23 mentalt selv om det ikke står som eget distraktor — fasitalternativet sier eksplisitt «ikke § 23 (overstrøm)». Du må vite **hvilken paragraf handler om hva**: § 9 hvem, § 12 hva ved ferdigstillelse, § 14 melding, § 23 overstrøm, FSE avspenning. Dette er modulgrense og paragraftema i ett.

Praktisk eksempel fra elektrikerfaget
Eksamensspørsmål lister FEL-paragrafer for avspenning. Montøren tenker: «Avspenning lærte jeg i FSE-kurset — fem sikkerhetsregler, LOTO, måling. § 12 er samsvarserklæring etter jobb.» Hun velger «ingen av disse / FSE» — riktig. Kollega som velger § 12 forveksler kontroll **etter** jobb med avspenning **før** jobb.

⚠️ Typisk eksamensfelle
Velge § 12 fordi «kontroll» høres relevant ut — men § 12 er samsvar ved ferdigstillelse, ikke LOTO. Velge § 9 fordi «ansvar for sikkerhet» — for vagt. § 23-forveksling når man ikke leser alternativene (C nevner § 23 eksplisitt som **ikke** avspenning).

Hvorfor de andre svarene er feil
• § 12 — § 12 regulerer kontroll, samsvarserklæring og overlevering — **etter** at arbeidet er ferdig. Avspenning **før** arbeid er FSE, ikke § 12.
• § 9 — § 9 fordeler ansvar mellom eier, virksomhet og prosjekterende — sier ikke **hvordan** avspenne. Ansvar og prosedyre er ulike spørsmål.
• § 14 — § 14 er meldeplikt til tilsyn **før** etablering/endring av anlegg — ikke avspenningsmetode under rutinearbeid på eksisterende kurs.

Huskeregel
Avspenning → FSE. § 23 → overstrøm, ikke LOTO.

Hvordan tenke på teoriprøven
• Hva kandidaten bør se etter: «Hvilken FEL-paragraf beskriver avspenning» — felle: avspenning er **ikke** FEL-paragraf blant de listede.
• Ord som avslører riktig svar: «avspenningsprosedyre», «FSE», «ikke § 23 (overstrøm)», «ingen av disse».
• Distraktorer som ofte lurer: § 12 ved «kontroll». § 9 ved «ansvar». § 14 ved «før arbeid» (melding ≠ avspenning).
• Slik eliminerer du feil svar: Steg 1: Avspenning = FSE. Steg 2: Strikk § 12, 9, 14. Steg 3: Bekreft § 23 er overstrøm. Steg 4: Velg «ingen av disse / FSE».

Teorikobling
Arbeid på og nær elektriske anlegg (fel-generelt/arbeid-pa-elektriske-anlegg)
THEORY_FEL_GENERELT_PHASE2.md § L4',
    metadata = '{"phase":2,"module_slug":"fel-generelt","content_version":"1.0.1","explanation_version":"2.0.0","explanation_format":"micro_lesson","competence_ref":"K05","seed_key":"fel-generelt/arbeid-pa-elektriske-anlegg/FG25","sort_in_lesson":5,"question_id":"FG25","micro_lesson":{"correct_answer":"**Ingen av disse — avspenning er FSE, ikke § 23 (overstrøm)**","why_correct":"Spørsmålet er en **distraktor-felle**: det later som avspenning skal finnes i en FEL-paragraf blant alternativene. § 12 = kontroll/samsvar. § 9 = ansvar. § 14 = melding til tilsyn. § 23 = overstrømsbeskyttelse — **ikke** avspenning. Avspenningsprosedyre (identifiser, slå av, lås, verifiser) hører hjemme i **FSE**, ikke i FEL § 12/9/14/23. FEL kap. IV krever forsvarlig utførelse — som **impliserer** spenningsløst arbeid — men selve prosedyren er FSE. Eksamen tester om du kan **avvise feil paragraf-tilordning**.","concept":"Paragraf-pugging uten temaforståelse er L6-stoff, men FG25 tilhører L4 fordi det kobler FEL↔FSE. Kandidater som har hørt «§ 23 = vern» kan velge § 23 mentalt selv om det ikke står som eget distraktor — fasitalternativet sier eksplisitt «ikke § 23 (overstrøm)». Du må vite **hvilken paragraf handler om hva**: § 9 hvem, § 12 hva ved ferdigstillelse, § 14 melding, § 23 overstrøm, FSE avspenning. Dette er modulgrense og paragraftema i ett.","practical":"Eksamensspørsmål lister FEL-paragrafer for avspenning. Montøren tenker: «Avspenning lærte jeg i FSE-kurset — fem sikkerhetsregler, LOTO, måling. § 12 er samsvarserklæring etter jobb.» Hun velger «ingen av disse / FSE» — riktig. Kollega som velger § 12 forveksler kontroll **etter** jobb med avspenning **før** jobb.","exam_trap":"Velge § 12 fordi «kontroll» høres relevant ut — men § 12 er samsvar ved ferdigstillelse, ikke LOTO. Velge § 9 fordi «ansvar for sikkerhet» — for vagt. § 23-forveksling når man ikke leser alternativene (C nevner § 23 eksplisitt som **ikke** avspenning).","wrong_section_title":"Hvorfor de andre svarene er feil","wrong_options":[{"option_text":"§ 12","reason":"§ 12 regulerer kontroll, samsvarserklæring og overlevering — **etter** at arbeidet er ferdig. Avspenning **før** arbeid er FSE, ikke § 12."},{"option_text":"§ 9","reason":"§ 9 fordeler ansvar mellom eier, virksomhet og prosjekterende — sier ikke **hvordan** avspenne. Ansvar og prosedyre er ulike spørsmål."},{"option_text":"§ 14","reason":"§ 14 er meldeplikt til tilsyn **før** etablering/endring av anlegg — ikke avspenningsmetode under rutinearbeid på eksisterende kurs."}],"rule":"Avspenning → FSE. § 23 → overstrøm, ikke LOTO.","exam_strategy":{"look_for":"«Hvilken FEL-paragraf beskriver avspenning» — felle: avspenning er **ikke** FEL-paragraf blant de listede.","keywords":"«avspenningsprosedyre», «FSE», «ikke § 23 (overstrøm)», «ingen av disse».","traps":"§ 12 ved «kontroll». § 9 ved «ansvar». § 14 ved «før arbeid» (melding ≠ avspenning).","elimination":"Steg 1: Avspenning = FSE. Steg 2: Strikk § 12, 9, 14. Steg 3: Bekreft § 23 er overstrøm. Steg 4: Velg «ingen av disse / FSE»."},"theory":{"lesson_slug":"fel-generelt/arbeid-pa-elektriske-anlegg","lesson_title":"Arbeid på og nær elektriske anlegg","theory_ref":"THEORY_FEL_GENERELT_PHASE2.md § L4","competence_ref":"K05"}}}'::jsonb,
    updated_at = NOW()
  WHERE q.metadata->>'seed_key' = 'fel-generelt/arbeid-pa-elektriske-anlegg/FG25';

  GET DIAGNOSTICS updated_count = ROW_COUNT;
  total_updated := total_updated + updated_count;
  IF updated_count = 0 THEN
    RAISE WARNING 'No row updated for seed_key fel-generelt/arbeid-pa-elektriske-anlegg/FG25 (FG25)';
  END IF;

  -- fel-generelt/arbeid-pa-elektriske-anlegg/FG26
  UPDATE public.questions q
  SET
    explanation = 'Riktig svar: **«Nær spenning» krever bevissthet, avskjerming/PPE og plan — FSE/FEL forsvarlig utførelse**

Hvorfor riktig svar er riktig
Montøren berører ikke spenning direkte, men arbeider i rom der andre kurser er energiske — dette er **arbeid nær spenning**. FSE krever plan, risikovurdering, avskjerming av live deler, egnet PPE og begrenset arbeidsområde. «Ingen regler — berører ikke spenning» er farlig simplifisering: feil verktøy, kabelender eller kroppsbevegelser kan skape kortslutning eller berøring. FEL kap. IV krever forsvarlig utførelse — som inkluderer at slikt arbeid ikke gjøres «på autopilot». § 12 og RCD-test er irrelevante **før** kabeltrekking; NEK tabell handler om dimensjonering, ikke arbeidsmetode.

Hva konseptet betyr
«Nær spenning» er et eget risikonivå i FSE: du trenger ikke berøre 230 V for å bli skadet — lysbue, statisk nærhet, eller kollega som energiserer kan være nok. Typiske tiltak: avskjerming av buss, merking av live område, isolerte verktøy, to-personers prinsipp ved behov, og SJA (internkontroll) som dokumenterer risiko. FEL sier arbeidet skal være forsvarlig planlagt (L3); FSE sier **hvordan** du beskytter deg i rommet. Modulgrense: kabeldimensjonering (NEK tabell) er annet spørsmål enn «kan jeg trekke kabel her nå?».

Praktisk eksempel fra elektrikerfaget
Montøren skal trekke ny kabel gjennom tavlerom der K1–K6 er live på buss. Han setter av avskjerming foran live rekke, bruker isolert kabeldragerverktøy, holder kabelender isolert, og har avtalt med kollega at ingen energiserer omkoblinger mens han jobber. Formann har signert SJA. Dette er «nær spenning» gjort riktig — ikke «jeg berører ikke, så det går bra».

⚠️ Typisk eksamensfelle
«Ingen regler — berører ikke spenning» er hovedfellen — kandidater tror FSE kun gjelder direkte berøring. «FEL § 12 krever RCD-test først» forveksler etterkontroll med arbeidsmetode. NEK tabell når spørsmålet er sikkerhet, ikke snitt.

Hvorfor de andre svarene er feil
• FEL § 12 krever RCD-test først — § 12 og RCD-test hører til kontroll ved ferdig endring — ikke som forutsetning for kabeltrekking i live rom. Rekkefølge: sikker metode under arbeid (FSE) → kontroll etterpå (§ 12/NEK 400-6).
• Ingen regler — han berører ikke spenning — FSE gjelder nettopp arbeid **nær** spenning uten berøring. Tavlerom med live kurser er et av de farligste stedene — «ingen berøring» er ikke risikovurdering.
• NEK tabell for kabel — Tabellvalg (snitt, installasjonsmetode) er dimensjonering — obligatorisk for **riktig kabel**, men svarer ikke på «hva gjelder for arbeid i live tavlerom». Modulgrense-feil.

Huskeregel
Nær spenning = plan + avskjerming + PPE — også uten berøring.

Hvordan tenke på teoriprøven
• Hva kandidaten bør se etter: Live kurser i nærheten, montør berører ikke — «nær spenning»-nøkkelord.
• Ord som avslører riktig svar: «nær spenning», «avskjerming/PPE», «plan», «FSE», «forsvarlig utførelse».
• Distraktorer som ofte lurer: «Berører ikke = trygt». § 12/RCD. NEK tabell.
• Slik eliminerer du feil svar: Steg 1: Live anlegg i nærheten? → nær spenning. Steg 2: Strikk «ingen regler». Steg 3: Strikk § 12 og NEK tabell. Steg 4: Velg plan/avskjerming/PPE.

Teorikobling
Arbeid på og nær elektriske anlegg (fel-generelt/arbeid-pa-elektriske-anlegg)
THEORY_FEL_GENERELT_PHASE2.md § L4',
    metadata = '{"phase":2,"module_slug":"fel-generelt","content_version":"1.0.1","explanation_version":"2.0.0","explanation_format":"micro_lesson","competence_ref":"K05","seed_key":"fel-generelt/arbeid-pa-elektriske-anlegg/FG26","sort_in_lesson":6,"question_id":"FG26","micro_lesson":{"correct_answer":"**«Nær spenning» krever bevissthet, avskjerming/PPE og plan — FSE/FEL forsvarlig utførelse**","why_correct":"Montøren berører ikke spenning direkte, men arbeider i rom der andre kurser er energiske — dette er **arbeid nær spenning**. FSE krever plan, risikovurdering, avskjerming av live deler, egnet PPE og begrenset arbeidsområde. «Ingen regler — berører ikke spenning» er farlig simplifisering: feil verktøy, kabelender eller kroppsbevegelser kan skape kortslutning eller berøring. FEL kap. IV krever forsvarlig utførelse — som inkluderer at slikt arbeid ikke gjøres «på autopilot». § 12 og RCD-test er irrelevante **før** kabeltrekking; NEK tabell handler om dimensjonering, ikke arbeidsmetode.","concept":"«Nær spenning» er et eget risikonivå i FSE: du trenger ikke berøre 230 V for å bli skadet — lysbue, statisk nærhet, eller kollega som energiserer kan være nok. Typiske tiltak: avskjerming av buss, merking av live område, isolerte verktøy, to-personers prinsipp ved behov, og SJA (internkontroll) som dokumenterer risiko. FEL sier arbeidet skal være forsvarlig planlagt (L3); FSE sier **hvordan** du beskytter deg i rommet. Modulgrense: kabeldimensjonering (NEK tabell) er annet spørsmål enn «kan jeg trekke kabel her nå?».","practical":"Montøren skal trekke ny kabel gjennom tavlerom der K1–K6 er live på buss. Han setter av avskjerming foran live rekke, bruker isolert kabeldragerverktøy, holder kabelender isolert, og har avtalt med kollega at ingen energiserer omkoblinger mens han jobber. Formann har signert SJA. Dette er «nær spenning» gjort riktig — ikke «jeg berører ikke, så det går bra».","exam_trap":"«Ingen regler — berører ikke spenning» er hovedfellen — kandidater tror FSE kun gjelder direkte berøring. «FEL § 12 krever RCD-test først» forveksler etterkontroll med arbeidsmetode. NEK tabell når spørsmålet er sikkerhet, ikke snitt.","wrong_section_title":"Hvorfor de andre svarene er feil","wrong_options":[{"option_text":"FEL § 12 krever RCD-test først","reason":"§ 12 og RCD-test hører til kontroll ved ferdig endring — ikke som forutsetning for kabeltrekking i live rom. Rekkefølge: sikker metode under arbeid (FSE) → kontroll etterpå (§ 12/NEK 400-6)."},{"option_text":"Ingen regler — han berører ikke spenning","reason":"FSE gjelder nettopp arbeid **nær** spenning uten berøring. Tavlerom med live kurser er et av de farligste stedene — «ingen berøring» er ikke risikovurdering."},{"option_text":"NEK tabell for kabel","reason":"Tabellvalg (snitt, installasjonsmetode) er dimensjonering — obligatorisk for **riktig kabel**, men svarer ikke på «hva gjelder for arbeid i live tavlerom». Modulgrense-feil."}],"rule":"Nær spenning = plan + avskjerming + PPE — også uten berøring.","exam_strategy":{"look_for":"Live kurser i nærheten, montør berører ikke — «nær spenning»-nøkkelord.","keywords":"«nær spenning», «avskjerming/PPE», «plan», «FSE», «forsvarlig utførelse».","traps":"«Berører ikke = trygt». § 12/RCD. NEK tabell.","elimination":"Steg 1: Live anlegg i nærheten? → nær spenning. Steg 2: Strikk «ingen regler». Steg 3: Strikk § 12 og NEK tabell. Steg 4: Velg plan/avskjerming/PPE."},"theory":{"lesson_slug":"fel-generelt/arbeid-pa-elektriske-anlegg","lesson_title":"Arbeid på og nær elektriske anlegg","theory_ref":"THEORY_FEL_GENERELT_PHASE2.md § L4","competence_ref":"K05"}}}'::jsonb,
    updated_at = NOW()
  WHERE q.metadata->>'seed_key' = 'fel-generelt/arbeid-pa-elektriske-anlegg/FG26';

  GET DIAGNOSTICS updated_count = ROW_COUNT;
  total_updated := total_updated + updated_count;
  IF updated_count = 0 THEN
    RAISE WARNING 'No row updated for seed_key fel-generelt/arbeid-pa-elektriske-anlegg/FG26 (FG26)';
  END IF;

  -- fel-generelt/arbeid-pa-elektriske-anlegg/FG27
  UPDATE public.questions q
  SET
    explanation = 'Riktig svar: **FEL = forsvarlig anlegg (design, utførelse, doc) · FSE = ingen skade på personer under arbeid**

Hvorfor riktig svar er riktig
FEL og FSE er komplementære, ikke identiske. FEL fastsetter krav til at lavspenningsanlegg skal være **forsvarlige** — prosjektert, utført, endret, kontrollert og dokumentert (design, utførelse, § 12, tegning). FSE fastsetter krav til at **personer ikke skades** mens arbeid utføres på eller nær anlegg — avspenning, LOTO, nær spenning, arbeid ved spenning. Påstanden «FEL = LOTO · FSE = dokumentasjon» bytter om rollene — LOTO og avspenning er FSE, mens dokumentasjon og samsvar er FEL. «FEL = personsikkerhet · FSE = anleggets kvalitet» bytter også om. «Begge regulerer kun nybygg» er feil — begge gjelder endring og drift av eksisterende anlegg.

Hva konseptet betyr
Tenk **to spørsmål** i hvert prosjekt: (1) Blir anlegget forsvarlig og dokumentert? → FEL. (2) Kommer montøren uskadet hjem? → FSE. Eksamen blander dem med vilje — samme scenario kan teste FEL (mangler § 12?) og FSE (mangler avspenning?). L4 i `fel-generelt` eier **skillet**; `sikkerhet` eier FSE-dybde. Husk: FEL kap. IV «forsvarlig utførelse» **støtter** FSE, men **erstatter** ikke spesifikke arbeidsregler.

Praktisk eksempel fra elektrikerfaget
Montør bytter automatsikring: FSE-steg = avspenn, LOTO, mål, bytt, test. FEL-steg = riktig vern etter NEK, oppdatert kursfortegnelse, grunnlag til § 12. Formann spør «hvilket regelverk sa du måtte måle før berøring?» → FSE. «Hvem erklærer at anlegget oppfyller FEL?» → § 12 via virksomhet — FEL. Montøren skiller begge i samme jobb.

⚠️ Typisk eksamensfelle
Bytte om FEL og FSE (LOTO/dokumentasjon vs. personsikkerhet/anleggskvalitet) er klassisk. «Kun nybygg» avskjærer halve montørhverdagen — endring og rehab er hovedtypen arbeid.

Hvorfor de andre svarene er feil
• FEL = LOTO · FSE = dokumentasjon — Helt omvendt. LOTO og avspenning er **FSE**. Samsvarserklæring og tegning er **FEL** (kap. III/IV). Denne distraktoren tester om kandidaten har internalisert skillet eller gjetter.
• FEL = personsikkerhet · FSE = anleggets kvalitet — Også omvendt. FEL beskytter liv gjennom **anleggets tilstand** over tid; FSE beskytter **arbeidstakeren** i øyeblikket av arbeid. Begge bidrar til sikkerhet, men spørsmålet er **presis definisjon**.
• Begge regulerer kun nybygg — FEL og FSE gjelder **endring, vedlikehold og arbeid** i eksisterende bolig og næring — majoriteten av montørarbeid.

Huskeregel
FEL = anlegget · FSE = personen under arbeid.

Hvordan tenke på teoriprøven
• Hva kandidaten bør se etter: Rent skille-spørsmål FEL vs FSE — velg design/utførelse/doc vs personsikkerhet under arbeid.
• Ord som avslører riktig svar: «forsvarlig anlegg», «design, utførelse, doc», «ingen skade på personer under arbeid».
• Distraktorer som ofte lurer: Ombytte av LOTO og dokumentasjon. Ombytte av personsikkerhet og anleggskvalitet.
• Slik eliminerer du feil svar: Steg 1: Anlegg eller person under jobb? Steg 2: Strikk omvendt FEL/FSE-par (LOTO/doc vs. personsikkerhet). Steg 3: Strikk nybygg-only. Steg 4: Velg forsvarlig anlegg vs. personsikkerhet under arbeid.

Teorikobling
Arbeid på og nær elektriske anlegg (fel-generelt/arbeid-pa-elektriske-anlegg)
THEORY_FEL_GENERELT_PHASE2.md § L4',
    metadata = '{"phase":2,"module_slug":"fel-generelt","content_version":"1.0.1","explanation_version":"2.0.0","explanation_format":"micro_lesson","competence_ref":"K08","seed_key":"fel-generelt/arbeid-pa-elektriske-anlegg/FG27","sort_in_lesson":7,"question_id":"FG27","micro_lesson":{"correct_answer":"**FEL = forsvarlig anlegg (design, utførelse, doc) · FSE = ingen skade på personer under arbeid**","why_correct":"FEL og FSE er komplementære, ikke identiske. FEL fastsetter krav til at lavspenningsanlegg skal være **forsvarlige** — prosjektert, utført, endret, kontrollert og dokumentert (design, utførelse, § 12, tegning). FSE fastsetter krav til at **personer ikke skades** mens arbeid utføres på eller nær anlegg — avspenning, LOTO, nær spenning, arbeid ved spenning. Påstanden «FEL = LOTO · FSE = dokumentasjon» bytter om rollene — LOTO og avspenning er FSE, mens dokumentasjon og samsvar er FEL. «FEL = personsikkerhet · FSE = anleggets kvalitet» bytter også om. «Begge regulerer kun nybygg» er feil — begge gjelder endring og drift av eksisterende anlegg.","concept":"Tenk **to spørsmål** i hvert prosjekt: (1) Blir anlegget forsvarlig og dokumentert? → FEL. (2) Kommer montøren uskadet hjem? → FSE. Eksamen blander dem med vilje — samme scenario kan teste FEL (mangler § 12?) og FSE (mangler avspenning?). L4 i `fel-generelt` eier **skillet**; `sikkerhet` eier FSE-dybde. Husk: FEL kap. IV «forsvarlig utførelse» **støtter** FSE, men **erstatter** ikke spesifikke arbeidsregler.","practical":"Montør bytter automatsikring: FSE-steg = avspenn, LOTO, mål, bytt, test. FEL-steg = riktig vern etter NEK, oppdatert kursfortegnelse, grunnlag til § 12. Formann spør «hvilket regelverk sa du måtte måle før berøring?» → FSE. «Hvem erklærer at anlegget oppfyller FEL?» → § 12 via virksomhet — FEL. Montøren skiller begge i samme jobb.","exam_trap":"Bytte om FEL og FSE (LOTO/dokumentasjon vs. personsikkerhet/anleggskvalitet) er klassisk. «Kun nybygg» avskjærer halve montørhverdagen — endring og rehab er hovedtypen arbeid.","wrong_section_title":"Hvorfor de andre svarene er feil","wrong_options":[{"option_text":"FEL = LOTO · FSE = dokumentasjon","reason":"Helt omvendt. LOTO og avspenning er **FSE**. Samsvarserklæring og tegning er **FEL** (kap. III/IV). Denne distraktoren tester om kandidaten har internalisert skillet eller gjetter."},{"option_text":"FEL = personsikkerhet · FSE = anleggets kvalitet","reason":"Også omvendt. FEL beskytter liv gjennom **anleggets tilstand** over tid; FSE beskytter **arbeidstakeren** i øyeblikket av arbeid. Begge bidrar til sikkerhet, men spørsmålet er **presis definisjon**."},{"option_text":"Begge regulerer kun nybygg","reason":"FEL og FSE gjelder **endring, vedlikehold og arbeid** i eksisterende bolig og næring — majoriteten av montørarbeid."}],"rule":"FEL = anlegget · FSE = personen under arbeid.","exam_strategy":{"look_for":"Rent skille-spørsmål FEL vs FSE — velg design/utførelse/doc vs personsikkerhet under arbeid.","keywords":"«forsvarlig anlegg», «design, utførelse, doc», «ingen skade på personer under arbeid».","traps":"Ombytte av LOTO og dokumentasjon. Ombytte av personsikkerhet og anleggskvalitet.","elimination":"Steg 1: Anlegg eller person under jobb? Steg 2: Strikk omvendt FEL/FSE-par (LOTO/doc vs. personsikkerhet). Steg 3: Strikk nybygg-only. Steg 4: Velg forsvarlig anlegg vs. personsikkerhet under arbeid."},"theory":{"lesson_slug":"fel-generelt/arbeid-pa-elektriske-anlegg","lesson_title":"Arbeid på og nær elektriske anlegg","theory_ref":"THEORY_FEL_GENERELT_PHASE2.md § L4","competence_ref":"K08"}}}'::jsonb,
    updated_at = NOW()
  WHERE q.metadata->>'seed_key' = 'fel-generelt/arbeid-pa-elektriske-anlegg/FG27';

  GET DIAGNOSTICS updated_count = ROW_COUNT;
  total_updated := total_updated + updated_count;
  IF updated_count = 0 THEN
    RAISE WARNING 'No row updated for seed_key fel-generelt/arbeid-pa-elektriske-anlegg/FG27 (FG27)';
  END IF;

  -- fel-generelt/endringer-kontroll/FG28
  UPDATE public.questions q
  SET
    explanation = 'Riktig svar: **Inspeksjon, vurdering, eventuell utbedring, kontroll — deretter oppdatert dokumentasjon og § 12**

Hvorfor riktig svar er riktig
Eier har utført **ukyndig arbeid** — tilkobling av vannvarmer på kjøkkenkurs. Registrert firma kan ikke «bare signere» uten å vite hva som er koblet, om kursen tåler lasten, om klemmer og PE er i orden, og om installasjonen oppfyller FEL/NEK. Riktig prosess: **inspeksjon** av eksisterende tilkobling, **vurdering** av last og vern, **eventuell utbedring**, **kontroll** (visuell, måling der relevant), deretter **oppdatert dokumentasjon** og **§ 12** for den faglige endringen/kontrollen virksomheten står inne for. «Signer hvis det virker» er etterpå-godkjenning uten kontroll — eksamensfelle L5.

Hva konseptet betyr
Etterpå-godkjenning er et gjentatt mønster: eier har gjort noe ukyndig, vil ha papir uten at noen sjekker. Virksomhetens plikt (§ 9) er å **ikke** erklære samsvar uten **dokumentert kontroll** av det som er utført. § 12 bekrefter FEL-oppfyllelse **etter** kontroll — ikke erstatter den. Montøren kan oppdage at vannvarmer krever egen kurs, større vern, eller ny RCD — det avdekkes i inspeksjon, ikke ved «det virker». L5 eier endringslivsløp: plan → utfør → kontroller → dokumenter.

Praktisk eksempel fra elektrikerfaget
Eier viser vannvarmer koblet med Wago på kjøkkenkurs B16. Ber installatør «skriv under så banken er fornøyd». Montøren inspiserer: 3,5 kW last, kurs allerede tung med oppvaskmaskin, PE tvilsom. Han dokumenterer avvik, foreslår ny kurs eller flytting, utbedrer, måler isolasjon og RCD-funksjon, oppdaterer enlinje, og faglig ansvarlig utsteder § 12 — **ikke** signatur på ukjent tilstand.

⚠️ Typisk eksamensfelle
«Signer hvis det virker» er hovedfellen — «virker» ≠ forsvarlig. «Ignorer — eiers ansvar» undervurderer utførende virksomhets plikter. «Meld til politiet» er absurd distraktor som tester panikk.

Hvorfor de andre svarene er feil
• Signer hvis det virker — Funksjon uten inspeksjon og måling dokumenterer ikke FEL-oppfyllelse. Skjulte feil (løs PE, overbelastning, manglende RCD) kan gi brann eller stød senere. § 12 uten kontroll er brudd på L2/L5.
• Meld eier til politiet — Ukyndig arbeid er alvorlig, men montørens **faglige** respons er inspeksjon, utbedring og dokumentasjon — ikke straffesak som første steg. Irrelevant distraktor.
• Ignorer — eiers ansvar alene — Eier har ansvar for ikke ukyndig arbeid (§ 9), men **registrert firma** kan ikke signere eller la ukjent tilstand stå uten vurdering. Montør/virksomhet har egne plikter når de engasjeres.

Huskeregel
Etterpå-godkjenning = inspeksjon først — aldri «bare signér».

Hvordan tenke på teoriprøven
• Hva kandidaten bør se etter: Eier har koblet selv, ber om signatur — L5 etterpå-godkjenning-scenario.
• Ord som avslører riktig svar: «inspeksjon», «vurdering», «utbedring», «kontroll», «§ 12», «oppdatert dokumentasjon».
• Distraktorer som ofte lurer: «Signer hvis det virker». Ignorer eieransvar. Politiet.
• Slik eliminerer du feil svar: Steg 1: Ukyndig forarbeid → må inspiseres. Steg 2: Strikk blind signatur. Steg 3: Strikk ignorér/politi. Steg 4: Velg full prosessrekke.

Teorikobling
Endringer, kontroll og ansvar (fel-generelt/endringer-kontroll)
THEORY_FEL_GENERELT_PHASE2.md § L5',
    metadata = '{"phase":2,"module_slug":"fel-generelt","content_version":"1.0.1","explanation_version":"2.0.0","explanation_format":"micro_lesson","competence_ref":"K05","seed_key":"fel-generelt/endringer-kontroll/FG28","sort_in_lesson":1,"question_id":"FG28","micro_lesson":{"correct_answer":"**Inspeksjon, vurdering, eventuell utbedring, kontroll — deretter oppdatert dokumentasjon og § 12**","why_correct":"Eier har utført **ukyndig arbeid** — tilkobling av vannvarmer på kjøkkenkurs. Registrert firma kan ikke «bare signere» uten å vite hva som er koblet, om kursen tåler lasten, om klemmer og PE er i orden, og om installasjonen oppfyller FEL/NEK. Riktig prosess: **inspeksjon** av eksisterende tilkobling, **vurdering** av last og vern, **eventuell utbedring**, **kontroll** (visuell, måling der relevant), deretter **oppdatert dokumentasjon** og **§ 12** for den faglige endringen/kontrollen virksomheten står inne for. «Signer hvis det virker» er etterpå-godkjenning uten kontroll — eksamensfelle L5.","concept":"Etterpå-godkjenning er et gjentatt mønster: eier har gjort noe ukyndig, vil ha papir uten at noen sjekker. Virksomhetens plikt (§ 9) er å **ikke** erklære samsvar uten **dokumentert kontroll** av det som er utført. § 12 bekrefter FEL-oppfyllelse **etter** kontroll — ikke erstatter den. Montøren kan oppdage at vannvarmer krever egen kurs, større vern, eller ny RCD — det avdekkes i inspeksjon, ikke ved «det virker». L5 eier endringslivsløp: plan → utfør → kontroller → dokumenter.","practical":"Eier viser vannvarmer koblet med Wago på kjøkkenkurs B16. Ber installatør «skriv under så banken er fornøyd». Montøren inspiserer: 3,5 kW last, kurs allerede tung med oppvaskmaskin, PE tvilsom. Han dokumenterer avvik, foreslår ny kurs eller flytting, utbedrer, måler isolasjon og RCD-funksjon, oppdaterer enlinje, og faglig ansvarlig utsteder § 12 — **ikke** signatur på ukjent tilstand.","exam_trap":"«Signer hvis det virker» er hovedfellen — «virker» ≠ forsvarlig. «Ignorer — eiers ansvar» undervurderer utførende virksomhets plikter. «Meld til politiet» er absurd distraktor som tester panikk.","wrong_section_title":"Hvorfor de andre svarene er feil","wrong_options":[{"option_text":"Signer hvis det virker","reason":"Funksjon uten inspeksjon og måling dokumenterer ikke FEL-oppfyllelse. Skjulte feil (løs PE, overbelastning, manglende RCD) kan gi brann eller stød senere. § 12 uten kontroll er brudd på L2/L5."},{"option_text":"Meld eier til politiet","reason":"Ukyndig arbeid er alvorlig, men montørens **faglige** respons er inspeksjon, utbedring og dokumentasjon — ikke straffesak som første steg. Irrelevant distraktor."},{"option_text":"Ignorer — eiers ansvar alene","reason":"Eier har ansvar for ikke ukyndig arbeid (§ 9), men **registrert firma** kan ikke signere eller la ukjent tilstand stå uten vurdering. Montør/virksomhet har egne plikter når de engasjeres."}],"rule":"Etterpå-godkjenning = inspeksjon først — aldri «bare signér».","exam_strategy":{"look_for":"Eier har koblet selv, ber om signatur — L5 etterpå-godkjenning-scenario.","keywords":"«inspeksjon», «vurdering», «utbedring», «kontroll», «§ 12», «oppdatert dokumentasjon».","traps":"«Signer hvis det virker». Ignorer eieransvar. Politiet.","elimination":"Steg 1: Ukyndig forarbeid → må inspiseres. Steg 2: Strikk blind signatur. Steg 3: Strikk ignorér/politi. Steg 4: Velg full prosessrekke."},"theory":{"lesson_slug":"fel-generelt/endringer-kontroll","lesson_title":"Endringer, kontroll og ansvar","theory_ref":"THEORY_FEL_GENERELT_PHASE2.md § L5","competence_ref":"K05"}}}'::jsonb,
    updated_at = NOW()
  WHERE q.metadata->>'seed_key' = 'fel-generelt/endringer-kontroll/FG28';

  GET DIAGNOSTICS updated_count = ROW_COUNT;
  total_updated := total_updated + updated_count;
  IF updated_count = 0 THEN
    RAISE WARNING 'No row updated for seed_key fel-generelt/endringer-kontroll/FG28 (FG28)';
  END IF;

  -- fel-generelt/endringer-kontroll/FG29
  UPDATE public.questions q
  SET
    explanation = 'Riktig svar: **Kartlegge eksisterende endringer, utføre egen del forsvarlig, kontrollere berørt anlegg og levere oppdatert dokumentasjon inkl. § 12 der endring krever det**

Hvorfor riktig svar er riktig
Eier har endret tavle **uten dokumentasjon** — merking og fysisk tilstand er **ukjent pålitelig**. Virksomheten kan ikke «bare legge lamper på K4» uten å **kartlegge** hva K4 faktisk er etter eiers endringer, vurdere om selskap/bytte påvirker sikkerhet, utføre egen belysningsendring forsvarlig, **kontrollere berørt anlegg**, og levere **oppdatert dokumentasjon** inkl. § 12 der endringen krever det. Å ignorere eiers endringer er farlig — K4 på merking kan være feil kurs. «Bare lamper» utløser fortsatt endring av fast installasjon og kontrollplikt — ikke unntak fra § 12.

Hva konseptet betyr
Endringsarbeid i **ukjent historikk** er typisk rehab-scenario: du integrerer nytt i eksisterende, ikke bygger grønt felt. Virksomhetens plikt er **helhetlig vurdering** av berørt anlegg — ikke isolere «min jobb» fra eiers tidligere ukyndige endringer. Kartlegging = enlinje vs. fysisk, merking, selskapstilstand, last. Kontroll = visuell + måling på berørt del. Dokumentasjon = revidert kursfortegnelse + § 12. § 14 kan også være aktuelt ved vesentlig endring — pek L2 — men er ikke svar på dette spørsmålet.

Praktisk eksempel fra elektrikerfaget
Montøren ankommer: eier har byttet hovedselskap og skrevet nye merkelapper — ingen papirer. Oppdrag: ny downlight på K4. Montøren leser gammel enlinje (feil), identifiserer faktisk kobling med måling, dokumenterer avvik, utbedrer merking, legger belysning, kontrollerer kurs og selskap, oppdaterer tegning, og virksomheten utsteder § 12 for endringen — **ikke** «bare lamper, ingen § 12».

⚠️ Typisk eksamensfelle
«Ignorer eiers endringer — kun belysning» virker effektivt men er uforsvarlig. «§ 12 gjelder aldri når bare lamper byttes» — endring av fast installasjon omfattes. «Eier signerer § 14» — meldeplikt og samsvar er virksomhetens rolle, ikke eiers DIY.

Hvorfor de andre svarene er feil
• Ignorer eiers endringer — kun belysning dokumenteres — Ukjent tavlehistorikk må kartlegges — ellers jobber du på feil kurs eller overlastet selskap. Ignorering er brudd på forsvarlig utførelse (FEL kap. IV).
• § 12 gjelder aldri når bare lamper byttes — Fast installert belysning er en del av anlegget — endring utløser kontroll og normalt § 12. «Bare lamper» er ikke juridisk unntak.
• Eier kan signere egen § 14 — § 14 meldeplikt og § 12 samsvar ligger på **virksomhet** som etablerer/endrer — ikke eier som ukyndig. Eier kan ikke erstatte registrert firma.

Huskeregel
Ukjent tavle → kartlegg først — så utfør, kontroller, dokumenter.

Hvordan tenke på teoriprøven
• Hva kandidaten bør se etter: Eier har endret tavle uten doc, firma skal legge til last — kartlegging + kontroll-scenario.
• Ord som avslører riktig svar: «kartlegge», «eksisterende endringer», «kontrollere berørt anlegg», «oppdatert dokumentasjon», «§ 12».
• Distraktorer som ofte lurer: Ignorer eiers rot. Lamper = ingen § 12. Eier signerer.
• Slik eliminerer du feil svar: Steg 1: Ukjent historikk → kartlegg. Steg 2: Strikk ignorér og lamper-unntak. Steg 3: Strikk eier § 14. Steg 4: Velg full virksomhetsplikt.

Teorikobling
Endringer, kontroll og ansvar (fel-generelt/endringer-kontroll)
THEORY_FEL_GENERELT_PHASE2.md § L5',
    metadata = '{"phase":2,"module_slug":"fel-generelt","content_version":"1.0.1","explanation_version":"2.0.0","explanation_format":"micro_lesson","competence_ref":"K08","seed_key":"fel-generelt/endringer-kontroll/FG29","sort_in_lesson":2,"question_id":"FG29","micro_lesson":{"correct_answer":"**Kartlegge eksisterende endringer, utføre egen del forsvarlig, kontrollere berørt anlegg og levere oppdatert dokumentasjon inkl. § 12 der endring krever det**","why_correct":"Eier har endret tavle **uten dokumentasjon** — merking og fysisk tilstand er **ukjent pålitelig**. Virksomheten kan ikke «bare legge lamper på K4» uten å **kartlegge** hva K4 faktisk er etter eiers endringer, vurdere om selskap/bytte påvirker sikkerhet, utføre egen belysningsendring forsvarlig, **kontrollere berørt anlegg**, og levere **oppdatert dokumentasjon** inkl. § 12 der endringen krever det. Å ignorere eiers endringer er farlig — K4 på merking kan være feil kurs. «Bare lamper» utløser fortsatt endring av fast installasjon og kontrollplikt — ikke unntak fra § 12.","concept":"Endringsarbeid i **ukjent historikk** er typisk rehab-scenario: du integrerer nytt i eksisterende, ikke bygger grønt felt. Virksomhetens plikt er **helhetlig vurdering** av berørt anlegg — ikke isolere «min jobb» fra eiers tidligere ukyndige endringer. Kartlegging = enlinje vs. fysisk, merking, selskapstilstand, last. Kontroll = visuell + måling på berørt del. Dokumentasjon = revidert kursfortegnelse + § 12. § 14 kan også være aktuelt ved vesentlig endring — pek L2 — men er ikke svar på dette spørsmålet.","practical":"Montøren ankommer: eier har byttet hovedselskap og skrevet nye merkelapper — ingen papirer. Oppdrag: ny downlight på K4. Montøren leser gammel enlinje (feil), identifiserer faktisk kobling med måling, dokumenterer avvik, utbedrer merking, legger belysning, kontrollerer kurs og selskap, oppdaterer tegning, og virksomheten utsteder § 12 for endringen — **ikke** «bare lamper, ingen § 12».","exam_trap":"«Ignorer eiers endringer — kun belysning» virker effektivt men er uforsvarlig. «§ 12 gjelder aldri når bare lamper byttes» — endring av fast installasjon omfattes. «Eier signerer § 14» — meldeplikt og samsvar er virksomhetens rolle, ikke eiers DIY.","wrong_section_title":"Hvorfor de andre svarene er feil","wrong_options":[{"option_text":"Ignorer eiers endringer — kun belysning dokumenteres","reason":"Ukjent tavlehistorikk må kartlegges — ellers jobber du på feil kurs eller overlastet selskap. Ignorering er brudd på forsvarlig utførelse (FEL kap. IV)."},{"option_text":"§ 12 gjelder aldri når bare lamper byttes","reason":"Fast installert belysning er en del av anlegget — endring utløser kontroll og normalt § 12. «Bare lamper» er ikke juridisk unntak."},{"option_text":"Eier kan signere egen § 14","reason":"§ 14 meldeplikt og § 12 samsvar ligger på **virksomhet** som etablerer/endrer — ikke eier som ukyndig. Eier kan ikke erstatte registrert firma."}],"rule":"Ukjent tavle → kartlegg først — så utfør, kontroller, dokumenter.","exam_strategy":{"look_for":"Eier har endret tavle uten doc, firma skal legge til last — kartlegging + kontroll-scenario.","keywords":"«kartlegge», «eksisterende endringer», «kontrollere berørt anlegg», «oppdatert dokumentasjon», «§ 12».","traps":"Ignorer eiers rot. Lamper = ingen § 12. Eier signerer.","elimination":"Steg 1: Ukjent historikk → kartlegg. Steg 2: Strikk ignorér og lamper-unntak. Steg 3: Strikk eier § 14. Steg 4: Velg full virksomhetsplikt."},"theory":{"lesson_slug":"fel-generelt/endringer-kontroll","lesson_title":"Endringer, kontroll og ansvar","theory_ref":"THEORY_FEL_GENERELT_PHASE2.md § L5","competence_ref":"K08"}}}'::jsonb,
    updated_at = NOW()
  WHERE q.metadata->>'seed_key' = 'fel-generelt/endringer-kontroll/FG29';

  GET DIAGNOSTICS updated_count = ROW_COUNT;
  total_updated := total_updated + updated_count;
  IF updated_count = 0 THEN
    RAISE WARNING 'No row updated for seed_key fel-generelt/endringer-kontroll/FG29 (FG29)';
  END IF;

  -- fel-generelt/endringer-kontroll/FG30
  UPDATE public.questions q
  SET
    explanation = 'Riktig svar: **Virksomheten kan ikke erklære samsvar uten dokumentert kontroll av det som er utført — grunnlag må sikres**

Hvorfor riktig svar er riktig
Faglig ansvarlig ber om § 12 uten isolasjonsmåling og uten at montøren var til stede — altså **uten dokumentert kontroll** av det som faktisk ble gjort. Virksomheten (§ 9) kan ikke erklære samsvar «på tillit»: § 12 forutsetter at **kontroll og prøving** er utført (FEL § 12, NEK 400-6). Klemmejustering i underfordeling kan påvirke isolasjon, tilstramming og last — måling og inspeksjon er del av grunnlaget. «Faglig ansvarlig kan alltid signere» er feil — signatur krever **faglig grunnlag**, ikke rolle alene. Montøren skal **stoppe og eskalere** — kreve kontroll før erklæring.

Hva konseptet betyr
Kontrollansvar skiller **papir** fra **faglighet**: § 12 er ikke et skjema du «får ut», men en **bekreftelse** etter verifisert arbeid. Virksomhetens interne roller (faglig ansvarlig, montør) endrer ikke kravet om kontroll. Internkontroll-skjema dokumenterer prosess — erstatter ikke måling. Muntlig eiergodkjenning har ingen plass i FEL § 12-kjede. Dette er K05 (fagmessig utførelse) og K08 (dokumentasjon/samsvar) i praksis.

Praktisk eksempel fra elektrikerfaget
Kollega justerte klemmer i UF på fredag; montøren kom mandag og får beskjed: «Skriv § 12 — det er bare stramming.» Montøren var ikke til stede, ingen målerapport. Han svarer: «Jeg leverer grunnlag etter inspeksjon og isolasjonsmåling — ellers kan ikke FA signere.» Dette er korrekt faglig opptrening — ikke «vanskelig» overfor sjef.

⚠️ Typisk eksamensfelle
«FA kan alltid signere» — kandidater tror tittel erstatter kontroll. «Internkontroll erstatter kontroll» — to ulike systemer. «Eier godkjenner muntlig» — myte fra privatmarked.

Hvorfor de andre svarene er feil
• OK — faglig ansvarlig kan alltid signere — Faglig ansvarlig **signerer** § 12, men **ikke uten grunnlag**. Signatur uten kontroll er personlig og virksomhetsmessig risiko — og brudd på FEL § 12.
• Eier godkjenner muntlig — da holder det — Eiers muntlige OK er ikke kontroll etter FEL. § 12 er virksomhetens erklæring om FEL-oppfyllelse — ikke eiers tilfredshet.
• Internkontroll-skjema erstatter kontroll — Internkontroll dokumenterer **at bedriften har rutiner** — ikke at **denne klemmejusteringen** er målt og forsvarlig. Måling er teknisk kontroll — ikke erstattet av HMS-skjema alene.

Huskeregel
§ 12 = etter dokumentert kontroll — ikke «bare få ut».

Hvordan tenke på teoriprøven
• Hva kandidaten bør se etter: Press om § 12 uten måling / uten tilstedeværelse — kontrollansvar-scenario.
• Ord som avslører riktig svar: «dokumentert kontroll», «grunnlag må sikres», «kan ikke erklære samsvar uten».
• Distraktorer som ofte lurer: FA alltid OK. Muntlig eier. Internkontroll = kontroll.
• Slik eliminerer du feil svar: Steg 1: Mangler måling/tilstedeværelse? → ikke § 12 ennå. Steg 2: Strikk FA-alltid og eier muntlig. Steg 3: Strikk internkontroll-erstatning. Steg 4: Velg grunnlag før erklæring.

Teorikobling
Endringer, kontroll og ansvar (fel-generelt/endringer-kontroll)
THEORY_FEL_GENERELT_PHASE2.md § L5',
    metadata = '{"phase":2,"module_slug":"fel-generelt","content_version":"1.0.1","explanation_version":"2.0.0","explanation_format":"micro_lesson","competence_ref":"K05","seed_key":"fel-generelt/endringer-kontroll/FG30","sort_in_lesson":3,"question_id":"FG30","micro_lesson":{"correct_answer":"**Virksomheten kan ikke erklære samsvar uten dokumentert kontroll av det som er utført — grunnlag må sikres**","why_correct":"Faglig ansvarlig ber om § 12 uten isolasjonsmåling og uten at montøren var til stede — altså **uten dokumentert kontroll** av det som faktisk ble gjort. Virksomheten (§ 9) kan ikke erklære samsvar «på tillit»: § 12 forutsetter at **kontroll og prøving** er utført (FEL § 12, NEK 400-6). Klemmejustering i underfordeling kan påvirke isolasjon, tilstramming og last — måling og inspeksjon er del av grunnlaget. «Faglig ansvarlig kan alltid signere» er feil — signatur krever **faglig grunnlag**, ikke rolle alene. Montøren skal **stoppe og eskalere** — kreve kontroll før erklæring.","concept":"Kontrollansvar skiller **papir** fra **faglighet**: § 12 er ikke et skjema du «får ut», men en **bekreftelse** etter verifisert arbeid. Virksomhetens interne roller (faglig ansvarlig, montør) endrer ikke kravet om kontroll. Internkontroll-skjema dokumenterer prosess — erstatter ikke måling. Muntlig eiergodkjenning har ingen plass i FEL § 12-kjede. Dette er K05 (fagmessig utførelse) og K08 (dokumentasjon/samsvar) i praksis.","practical":"Kollega justerte klemmer i UF på fredag; montøren kom mandag og får beskjed: «Skriv § 12 — det er bare stramming.» Montøren var ikke til stede, ingen målerapport. Han svarer: «Jeg leverer grunnlag etter inspeksjon og isolasjonsmåling — ellers kan ikke FA signere.» Dette er korrekt faglig opptrening — ikke «vanskelig» overfor sjef.","exam_trap":"«FA kan alltid signere» — kandidater tror tittel erstatter kontroll. «Internkontroll erstatter kontroll» — to ulike systemer. «Eier godkjenner muntlig» — myte fra privatmarked.","wrong_section_title":"Hvorfor de andre svarene er feil","wrong_options":[{"option_text":"OK — faglig ansvarlig kan alltid signere","reason":"Faglig ansvarlig **signerer** § 12, men **ikke uten grunnlag**. Signatur uten kontroll er personlig og virksomhetsmessig risiko — og brudd på FEL § 12."},{"option_text":"Eier godkjenner muntlig — da holder det","reason":"Eiers muntlige OK er ikke kontroll etter FEL. § 12 er virksomhetens erklæring om FEL-oppfyllelse — ikke eiers tilfredshet."},{"option_text":"Internkontroll-skjema erstatter kontroll","reason":"Internkontroll dokumenterer **at bedriften har rutiner** — ikke at **denne klemmejusteringen** er målt og forsvarlig. Måling er teknisk kontroll — ikke erstattet av HMS-skjema alene."}],"rule":"§ 12 = etter dokumentert kontroll — ikke «bare få ut».","exam_strategy":{"look_for":"Press om § 12 uten måling / uten tilstedeværelse — kontrollansvar-scenario.","keywords":"«dokumentert kontroll», «grunnlag må sikres», «kan ikke erklære samsvar uten».","traps":"FA alltid OK. Muntlig eier. Internkontroll = kontroll.","elimination":"Steg 1: Mangler måling/tilstedeværelse? → ikke § 12 ennå. Steg 2: Strikk FA-alltid og eier muntlig. Steg 3: Strikk internkontroll-erstatning. Steg 4: Velg grunnlag før erklæring."},"theory":{"lesson_slug":"fel-generelt/endringer-kontroll","lesson_title":"Endringer, kontroll og ansvar","theory_ref":"THEORY_FEL_GENERELT_PHASE2.md § L5","competence_ref":"K05"}}}'::jsonb,
    updated_at = NOW()
  WHERE q.metadata->>'seed_key' = 'fel-generelt/endringer-kontroll/FG30';

  GET DIAGNOSTICS updated_count = ROW_COUNT;
  total_updated := total_updated + updated_count;
  IF updated_count = 0 THEN
    RAISE WARNING 'No row updated for seed_key fel-generelt/endringer-kontroll/FG30 (FG30)';
  END IF;

  -- fel-generelt/endringer-kontroll/FG31
  UPDATE public.questions q
  SET
    explanation = 'Riktig svar: **Oppdatere tegning/merking** slik dokumentasjon stemmer med ferdig anlegg — del av ferdig endring

Hvorfor riktig svar er riktig
Montøren har lagt ny kurs K8 fysisk, men kursfortegnelse og enlinje er uendret — **dokumentasjon stemmer ikke med ferdig anlegg**. Før overlevering må tegning, merking i tavle og kursfortegnelse **oppdateres** slik de reflekterer det som faktisk er bygget. Dette er del av **ferdig endring** (L5): kontroll og dokumentasjon skal beskrive virkeligheten. § 12 bekrefter FEL-oppfyllelse, men **underbygges** av korrekt teknisk doc — montøren oppdaterer merking/kursfortegnelse som del av jobben. «Ingenting — fysisk anlegg teller» ignorerer at neste montør og eier trenger riktig oppslag.

Hva konseptet betyr
Skille L2 (juridisk plikt § 12) og kretsskjema-modul (tegningstyper) — her tester `fel-generelt` **plikten** til at doc **matcher** ferdig anlegg ved endring. Ny kurs uten oppdatert enlinje er klassisk feil i rehab: feilsøking, brannvesen og fremtidige montører jobber etter feil kart. Oppdatering er **ikke valgfritt** «hvis vi rekker» — det er del av forsvarlig overlevering sammen med § 12 og kontroll.

Praktisk eksempel fra elektrikerfaget
Montøren har trukket K8 til garasje, montert B16 og merket «K8 Garasje» i tavle — men glemte enlinje. Før FA signerer § 12, oppdaterer han kursfortegnelse og enlinje med K8, last og vern, og leverer pakke til eier. Eier spør om 5 år: «Hvor er garasjekursen?» — enlinjen viser K8 tydelig.

⚠️ Typisk eksamensfelle
«Ingenting — fysisk anlegg teller» — kandidater tror kobber alene er nok. «Kun § 14» blander melding med teknisk doc. «Slett gammel § 12 uten erstatning» er destruktiv distraktor.

Hvorfor de andre svarene er feil
• Ingenting — fysisk anlegg teller — Fysisk utførelse uten oppdatert doc etterlater anlegget **udokumentert** — brudd på forsvarlig endring og vanskelig drift/feilsøking. § 12 skal reflektere **ferdig** tilstand inkl. teknisk grunnlag.
• Kun § 14 — § 14 er melding til tilsyn ved etablering/endring — **ikke** erstatning for oppdatert enlinje/kursfortegnelse. Melding og tegning løser ulike behov.
• Slette gammel § 12 uten erstatning — Gammel § 12 dekker ikke ny K8; riktig er **ny/oppdatert** erklæring etter kontroll — ikke slette uten erstatning.

Huskeregel
Ferdig endring = fysisk anlegg **og** oppdatert tegning/merking.

Hvordan tenke på teoriprøven
• Hva kandidaten bør se etter: Ny kurs lagt, doc uendret — «oppdater tegning før overlevering».
• Ord som avslører riktig svar: «oppdatere tegning/merking», «stemmer med ferdig anlegg», «del av ferdig endring».
• Distraktorer som ofte lurer: Fysisk nok. Kun § 14. Slett § 12.
• Slik eliminerer du feil svar: Steg 1: Fysisk ≠ ferdig doc. Steg 2: Strikk ingenting og slett. Steg 3: Strikk § 14 alene. Steg 4: Velg oppdater tegning.

Teorikobling
Endringer, kontroll og ansvar (fel-generelt/endringer-kontroll)
THEORY_FEL_GENERELT_PHASE2.md § L5',
    metadata = '{"phase":2,"module_slug":"fel-generelt","content_version":"1.0.1","explanation_version":"2.0.0","explanation_format":"micro_lesson","competence_ref":"K08","seed_key":"fel-generelt/endringer-kontroll/FG31","sort_in_lesson":4,"question_id":"FG31","micro_lesson":{"correct_answer":"**Oppdatere tegning/merking** slik dokumentasjon stemmer med ferdig anlegg — del av ferdig endring","why_correct":"Montøren har lagt ny kurs K8 fysisk, men kursfortegnelse og enlinje er uendret — **dokumentasjon stemmer ikke med ferdig anlegg**. Før overlevering må tegning, merking i tavle og kursfortegnelse **oppdateres** slik de reflekterer det som faktisk er bygget. Dette er del av **ferdig endring** (L5): kontroll og dokumentasjon skal beskrive virkeligheten. § 12 bekrefter FEL-oppfyllelse, men **underbygges** av korrekt teknisk doc — montøren oppdaterer merking/kursfortegnelse som del av jobben. «Ingenting — fysisk anlegg teller» ignorerer at neste montør og eier trenger riktig oppslag.","concept":"Skille L2 (juridisk plikt § 12) og kretsskjema-modul (tegningstyper) — her tester `fel-generelt` **plikten** til at doc **matcher** ferdig anlegg ved endring. Ny kurs uten oppdatert enlinje er klassisk feil i rehab: feilsøking, brannvesen og fremtidige montører jobber etter feil kart. Oppdatering er **ikke valgfritt** «hvis vi rekker» — det er del av forsvarlig overlevering sammen med § 12 og kontroll.","practical":"Montøren har trukket K8 til garasje, montert B16 og merket «K8 Garasje» i tavle — men glemte enlinje. Før FA signerer § 12, oppdaterer han kursfortegnelse og enlinje med K8, last og vern, og leverer pakke til eier. Eier spør om 5 år: «Hvor er garasjekursen?» — enlinjen viser K8 tydelig.","exam_trap":"«Ingenting — fysisk anlegg teller» — kandidater tror kobber alene er nok. «Kun § 14» blander melding med teknisk doc. «Slett gammel § 12 uten erstatning» er destruktiv distraktor.","wrong_section_title":"Hvorfor de andre svarene er feil","wrong_options":[{"option_text":"Ingenting — fysisk anlegg teller","reason":"Fysisk utførelse uten oppdatert doc etterlater anlegget **udokumentert** — brudd på forsvarlig endring og vanskelig drift/feilsøking. § 12 skal reflektere **ferdig** tilstand inkl. teknisk grunnlag."},{"option_text":"Kun § 14","reason":"§ 14 er melding til tilsyn ved etablering/endring — **ikke** erstatning for oppdatert enlinje/kursfortegnelse. Melding og tegning løser ulike behov."},{"option_text":"Slette gammel § 12 uten erstatning","reason":"Gammel § 12 dekker ikke ny K8; riktig er **ny/oppdatert** erklæring etter kontroll — ikke slette uten erstatning."}],"rule":"Ferdig endring = fysisk anlegg **og** oppdatert tegning/merking.","exam_strategy":{"look_for":"Ny kurs lagt, doc uendret — «oppdater tegning før overlevering».","keywords":"«oppdatere tegning/merking», «stemmer med ferdig anlegg», «del av ferdig endring».","traps":"Fysisk nok. Kun § 14. Slett § 12.","elimination":"Steg 1: Fysisk ≠ ferdig doc. Steg 2: Strikk ingenting og slett. Steg 3: Strikk § 14 alene. Steg 4: Velg oppdater tegning."},"theory":{"lesson_slug":"fel-generelt/endringer-kontroll","lesson_title":"Endringer, kontroll og ansvar","theory_ref":"THEORY_FEL_GENERELT_PHASE2.md § L5","competence_ref":"K08"}}}'::jsonb,
    updated_at = NOW()
  WHERE q.metadata->>'seed_key' = 'fel-generelt/endringer-kontroll/FG31';

  GET DIAGNOSTICS updated_count = ROW_COUNT;
  total_updated := total_updated + updated_count;
  IF updated_count = 0 THEN
    RAISE WARNING 'No row updated for seed_key fel-generelt/endringer-kontroll/FG31 (FG31)';
  END IF;

  -- fel-generelt/endringer-kontroll/FG32
  UPDATE public.questions q
  SET
    explanation = 'Riktig svar: **Planlegg → utfør → kontroller → dokumenter (inkl. § 12 ved behov)**

Hvorfor riktig svar er riktig
Endring av anlegg følger samme livsløpslogikk som nytt anlegg: **planlegging** (tegning, dimensjonering, risiko) → **utførelse** etter NEK/FEL → **kontroll** (visuell, måling, funksjon) → **dokumentasjon** inkl. oppdatert tegning og § 12 der endringen krever det. «Signer først» og «kontroll valgfritt» er eksamensfeller — § 12 kommer **etter** kontroll, ikke før. «Meld → signer → ferdig» hopper over utførelse og kontroll — absurd rekkefølge.

Hva konseptet betyr
L5 huskeregel: **Endring = plan → utfør → kontroller → dokumenter**. Kandidater som har jobbet i «hurtigmarkedet» kan velge «utfør → dokumenter» uten kontroll — dette er **ikke** FEL. Planlegging (L3) må ligge **før** utførelse; dokumentasjon (L2) **etter** kontroll. Rekkefølge-spørsmål tester prosessforståelse, ikke paragrafnummer.

Praktisk eksempel fra elektrikerfaget
Ny garasjekurs: montøren tegner enlinje, dimensjonerer vern/kabel, utfører trekk og kobling, måler isolasjon og RCD, oppdaterer kursfortegnelse, og FA utsteder § 12 — i den rekkefølgen. Han signerer **ikke** § 12 før måling er dokumentert.

⚠️ Typisk eksamensfelle
«Signer → utfør» og «kontroll valgfritt» er hovedfeller. «Meld → signer → ferdig» tester om kandidaten har noe som helst prosessmodell.

Hvorfor de andre svarene er feil
• Signer → utfør → kontroller — § 12/signering kommer **etter** kontroll — ikke før utførelse. Signer først er etterpå-godkjenning-logikk — feil.
• Utfør → dokumenter — kontroll valgfritt — Kontroll er **ikke** valgfritt ved endring som krever § 12. «Det virker» er ikke kontroll.
• Meld → signer → ferdig — Hopper over planlegging, utførelse og kontroll — ingen faglig prosess. § 14-melding er ikke «ferdig» alene.

Huskeregel
Plan → utfør → kontroller → dokumenter — alltid.

Hvordan tenke på teoriprøven
• Hva kandidaten bør se etter: Rent rekkefølge-spørsmål om endring — velg plan først, doc sist, kontroll før § 12.
• Ord som avslører riktig svar: «planlegg», «kontroller», «dokumenter», «§ 12 ved behov» — i den rekkefølgen.
• Distraktorer som ofte lurer: Signer først. Kontroll valgfritt. Meld og ferdig.
• Slik eliminerer du feil svar: Steg 1: Plan må komme først. Steg 2: Kontroll før doc/§ 12. Steg 3: Strikk signer-først og valgfritt kontroll. Steg 4: Velg planlegg → utfør → kontroller → dokumenter.

Teorikobling
Endringer, kontroll og ansvar (fel-generelt/endringer-kontroll)
THEORY_FEL_GENERELT_PHASE2.md § L5',
    metadata = '{"phase":2,"module_slug":"fel-generelt","content_version":"1.0.1","explanation_version":"2.0.0","explanation_format":"micro_lesson","competence_ref":"K08","seed_key":"fel-generelt/endringer-kontroll/FG32","sort_in_lesson":5,"question_id":"FG32","micro_lesson":{"correct_answer":"**Planlegg → utfør → kontroller → dokumenter (inkl. § 12 ved behov)**","why_correct":"Endring av anlegg følger samme livsløpslogikk som nytt anlegg: **planlegging** (tegning, dimensjonering, risiko) → **utførelse** etter NEK/FEL → **kontroll** (visuell, måling, funksjon) → **dokumentasjon** inkl. oppdatert tegning og § 12 der endringen krever det. «Signer først» og «kontroll valgfritt» er eksamensfeller — § 12 kommer **etter** kontroll, ikke før. «Meld → signer → ferdig» hopper over utførelse og kontroll — absurd rekkefølge.","concept":"L5 huskeregel: **Endring = plan → utfør → kontroller → dokumenter**. Kandidater som har jobbet i «hurtigmarkedet» kan velge «utfør → dokumenter» uten kontroll — dette er **ikke** FEL. Planlegging (L3) må ligge **før** utførelse; dokumentasjon (L2) **etter** kontroll. Rekkefølge-spørsmål tester prosessforståelse, ikke paragrafnummer.","practical":"Ny garasjekurs: montøren tegner enlinje, dimensjonerer vern/kabel, utfører trekk og kobling, måler isolasjon og RCD, oppdaterer kursfortegnelse, og FA utsteder § 12 — i den rekkefølgen. Han signerer **ikke** § 12 før måling er dokumentert.","exam_trap":"«Signer → utfør» og «kontroll valgfritt» er hovedfeller. «Meld → signer → ferdig» tester om kandidaten har noe som helst prosessmodell.","wrong_section_title":"Hvorfor de andre svarene er feil","wrong_options":[{"option_text":"Signer → utfør → kontroller","reason":"§ 12/signering kommer **etter** kontroll — ikke før utførelse. Signer først er etterpå-godkjenning-logikk — feil."},{"option_text":"Utfør → dokumenter — kontroll valgfritt","reason":"Kontroll er **ikke** valgfritt ved endring som krever § 12. «Det virker» er ikke kontroll."},{"option_text":"Meld → signer → ferdig","reason":"Hopper over planlegging, utførelse og kontroll — ingen faglig prosess. § 14-melding er ikke «ferdig» alene."}],"rule":"Plan → utfør → kontroller → dokumenter — alltid.","exam_strategy":{"look_for":"Rent rekkefølge-spørsmål om endring — velg plan først, doc sist, kontroll før § 12.","keywords":"«planlegg», «kontroller», «dokumenter», «§ 12 ved behov» — i den rekkefølgen.","traps":"Signer først. Kontroll valgfritt. Meld og ferdig.","elimination":"Steg 1: Plan må komme først. Steg 2: Kontroll før doc/§ 12. Steg 3: Strikk signer-først og valgfritt kontroll. Steg 4: Velg planlegg → utfør → kontroller → dokumenter."},"theory":{"lesson_slug":"fel-generelt/endringer-kontroll","lesson_title":"Endringer, kontroll og ansvar","theory_ref":"THEORY_FEL_GENERELT_PHASE2.md § L5","competence_ref":"K08"}}}'::jsonb,
    updated_at = NOW()
  WHERE q.metadata->>'seed_key' = 'fel-generelt/endringer-kontroll/FG32';

  GET DIAGNOSTICS updated_count = ROW_COUNT;
  total_updated := total_updated + updated_count;
  IF updated_count = 0 THEN
    RAISE WARNING 'No row updated for seed_key fel-generelt/endringer-kontroll/FG32 (FG32)';
  END IF;

  -- fel-generelt/endringer-kontroll/FG33
  UPDATE public.questions q
  SET
    explanation = 'Riktig svar: **Uavhengig elkontroll ≠ samsvarserklæring etter endring — utførende virksomhet skal kontrollere og erklære ferdig endring (§ 12)**

Hvorfor riktig svar er riktig
Bad endret 2024 **uten** samsvarserklæring fra utførende installatør — det er et **hull** i dokumentasjonen. NEK 405-rapport 2025 fra uavhengig kontrollør er **periodisk/tilstandskontroll** — den **erstatter ikke** installatørens **§ 12 ved endring**. Gammel § 12 fra 2019 dekker **ikke** bad-endring 2024. Utførende virksomhet (nå engasjert) skal **vurdere**, **kontrollere** berørt anlegg, **utbedre** ved behov, og **erklære** ferdig endring med ny/oppdatert § 12 — ikke henvise til elkontroll som «god nok». Eier kan **ikke** skrive § 12 selv — det er virksomhetens erklæring.

Hva konseptet betyr
Modulgrense L5 vs. planlagt `feilsoking-verifikasjon`: **periodisk kontroll** (NEK 405, elkontrollør) vurderer **eksisterende** anlegg på tidspunkt T — **installatørs § 12** bekrefter at **utført endring** ved ferdigstillelse oppfyller FEL. De kan **supplere** hverandre, men **erstatter ikke** hverandre. Eksamen tester om kandidaten blander **tilstandsvurdering** og **samsvar ved endring**. Gammel § 12 + ny fysisk endring uten papir = typisk boligkjøp-scenario.

Praktisk eksempel fra elektrikerfaget
Eier kjøpte hus med bad rehab 2024 uten § 12. Elkontroll 2025 fant «generelt OK» med anmerkninger. Ny installatør engasjeres for ekstra spotter: han inspiserer bad-kurs, dokumenterer manglende § 12 fra 2024, kontrollerer eksisterende + egen endring, utbedrer funn, og utsteder **ny § 12** — forklarer eier at elkontroll **ikke** retroaktivt erstatter installatørerklæring.

⚠️ Typisk eksamensfelle
«NEK 405 erstatter § 12» — hovedfelle. «Gammel § 12 dekker alt» — tidshull. «Eier skriver § 12» — ukyndig.

Hvorfor de andre svarene er feil
• NEK 405 **periodisk** kontroll **erstatter** installatørs **§ 12 ved endring** — Periodisk kontroll og endrings-samsvar har **ulike formål**. Elkontrollør erklærer ikke installatørens endring fra 2024 — det krever utførende/registrert virksomhet.
• Gammel § 12 dekker hele anlegget uansett — § 12 fra 2019 reflekterer tilstand **da** — ikke bad-endring 2024 uten erklæring. Ny/endret installasjon krever **oppdatert** samsvar.
• Eier kan selv skrive ny § 12 — § 12 utstedes av **faglig ansvarlig/virksomhet** som står inne for kontroll — ikke eier. Ukyndig erklæring.

Huskeregel
Elkontroll ≠ § 12 ved endring. Gammel § 12 dekker ikke ny rehab uten papir.

Hvordan tenke på teoriprøven
• Hva kandidaten bør se etter: Bad endret uten § 12 + NEK 405 — blanding av periodisk kontroll og endrings-samsvar.
• Ord som avslører riktig svar: «elkontroll ≠ samsvarserklæring», «utførende virksomhet», «kontrollere og erklære ferdig endring».
• Distraktorer som ofte lurer: NEK 405 erstatter alt. Gammel § 12. Eier signerer.
• Slik eliminerer du feil svar: Steg 1: Endring 2024 uten § 12 = hull. Steg 2: Strikk elkontroll-erstatning. Steg 3: Strikk gammel § 12 og eier. Steg 4: Velg utførende virksomhets § 12-plikt etter endring.

Teorikobling
Endringer, kontroll og ansvar (fel-generelt/endringer-kontroll)
THEORY_FEL_GENERELT_PHASE2.md § L5',
    metadata = '{"phase":2,"module_slug":"fel-generelt","content_version":"1.0.1","explanation_version":"2.0.0","explanation_format":"micro_lesson","competence_ref":"K08","seed_key":"fel-generelt/endringer-kontroll/FG33","sort_in_lesson":6,"question_id":"FG33","micro_lesson":{"correct_answer":"**Uavhengig elkontroll ≠ samsvarserklæring etter endring — utførende virksomhet skal kontrollere og erklære ferdig endring (§ 12)**","why_correct":"Bad endret 2024 **uten** samsvarserklæring fra utførende installatør — det er et **hull** i dokumentasjonen. NEK 405-rapport 2025 fra uavhengig kontrollør er **periodisk/tilstandskontroll** — den **erstatter ikke** installatørens **§ 12 ved endring**. Gammel § 12 fra 2019 dekker **ikke** bad-endring 2024. Utførende virksomhet (nå engasjert) skal **vurdere**, **kontrollere** berørt anlegg, **utbedre** ved behov, og **erklære** ferdig endring med ny/oppdatert § 12 — ikke henvise til elkontroll som «god nok». Eier kan **ikke** skrive § 12 selv — det er virksomhetens erklæring.","concept":"Modulgrense L5 vs. planlagt `feilsoking-verifikasjon`: **periodisk kontroll** (NEK 405, elkontrollør) vurderer **eksisterende** anlegg på tidspunkt T — **installatørs § 12** bekrefter at **utført endring** ved ferdigstillelse oppfyller FEL. De kan **supplere** hverandre, men **erstatter ikke** hverandre. Eksamen tester om kandidaten blander **tilstandsvurdering** og **samsvar ved endring**. Gammel § 12 + ny fysisk endring uten papir = typisk boligkjøp-scenario.","practical":"Eier kjøpte hus med bad rehab 2024 uten § 12. Elkontroll 2025 fant «generelt OK» med anmerkninger. Ny installatør engasjeres for ekstra spotter: han inspiserer bad-kurs, dokumenterer manglende § 12 fra 2024, kontrollerer eksisterende + egen endring, utbedrer funn, og utsteder **ny § 12** — forklarer eier at elkontroll **ikke** retroaktivt erstatter installatørerklæring.","exam_trap":"«NEK 405 erstatter § 12» — hovedfelle. «Gammel § 12 dekker alt» — tidshull. «Eier skriver § 12» — ukyndig.","wrong_section_title":"Hvorfor de andre svarene er feil","wrong_options":[{"option_text":"NEK 405 **periodisk** kontroll **erstatter** installatørs **§ 12 ved endring**","reason":"Periodisk kontroll og endrings-samsvar har **ulike formål**. Elkontrollør erklærer ikke installatørens endring fra 2024 — det krever utførende/registrert virksomhet."},{"option_text":"Gammel § 12 dekker hele anlegget uansett","reason":"§ 12 fra 2019 reflekterer tilstand **da** — ikke bad-endring 2024 uten erklæring. Ny/endret installasjon krever **oppdatert** samsvar."},{"option_text":"Eier kan selv skrive ny § 12","reason":"§ 12 utstedes av **faglig ansvarlig/virksomhet** som står inne for kontroll — ikke eier. Ukyndig erklæring."}],"rule":"Elkontroll ≠ § 12 ved endring. Gammel § 12 dekker ikke ny rehab uten papir.","exam_strategy":{"look_for":"Bad endret uten § 12 + NEK 405 — blanding av periodisk kontroll og endrings-samsvar.","keywords":"«elkontroll ≠ samsvarserklæring», «utførende virksomhet», «kontrollere og erklære ferdig endring».","traps":"NEK 405 erstatter alt. Gammel § 12. Eier signerer.","elimination":"Steg 1: Endring 2024 uten § 12 = hull. Steg 2: Strikk elkontroll-erstatning. Steg 3: Strikk gammel § 12 og eier. Steg 4: Velg utførende virksomhets § 12-plikt etter endring."},"theory":{"lesson_slug":"fel-generelt/endringer-kontroll","lesson_title":"Endringer, kontroll og ansvar","theory_ref":"THEORY_FEL_GENERELT_PHASE2.md § L5","competence_ref":"K08"}}}'::jsonb,
    updated_at = NOW()
  WHERE q.metadata->>'seed_key' = 'fel-generelt/endringer-kontroll/FG33';

  GET DIAGNOSTICS updated_count = ROW_COUNT;
  total_updated := total_updated + updated_count;
  IF updated_count = 0 THEN
    RAISE WARNING 'No row updated for seed_key fel-generelt/endringer-kontroll/FG33 (FG33)';
  END IF;

  -- fel-generelt/eksamen-feil-fel/FG34
  UPDATE public.questions q
  SET
    explanation = 'Riktig svar: **Inspeksjon, vurder tilstand, utbedre ved behov, kontroller, dokumenter**

Hvorfor riktig svar er riktig
Eier har utført ukyndig arbeid — automatsikring byttet uten faglig kontroll, merking stemmer ikke. Registrert montør skal **ikke** signere § 12 med en gang eller bytte større vern uten måling. **Første** riktige handling er **inspeksjon og vurdering** av tilstand: hva er koblet, er vern riktig dimensjonert, er kabel/PE i orden, stemmer merking? Deretter **utbedring** ved behov, **kontroll** (måling, funksjon), og **dokumentasjon** inkl. § 12. Dette kombinerer L5 (etterpå-godkjenning) og L6 (første-steg-spørsmål): **kontroll før signering/bytte**.

Hva konseptet betyr
«Første riktige faglige handling»-spørsmål tester **rekkefølge**, ikke full prosessliste. Eliminer «rask løsning» (signer, større vern) og «ignorer». Montøren har plikt når tilkalles — eiers DIY fjerner **ikke** virksomhetens ansvar for det man **tar på seg** eller **lar stå**. Dimensjonering (større vern) er vern-modul — **ikke første** uten inspeksjon.

Praktisk eksempel fra elektrikerfaget
Montør åpner tavle etter eiers YouTube-bytte: B16 merket K3, faktisk K5, kabel 1,5 mm². Første steg: inspiser og dokumenter avvik — **ikke** «skru inn C20 for sikkerhet» eller signere. Etter utbedring og måling utsteder FA § 12.

⚠️ Typisk eksamensfelle
«Signer med en gang» og «større vern uten måling» er klassiske «første steg»-feller. «Ignorer — eiers ansvar» undervurderer montørplikt.

Hvorfor de andre svarene er feil
• Signer ny § 12 med en gang — § 12 **etter** kontroll — ikke som første handling uten inspeksjon. Signer først = etterpå-godkjenning uten grunnlag.
• Bytt til større vern uten måling — Dimensjonering uten inspeksjon og Iz/In/Ib-kontroll er feil — og er **ikke** første steg. Kan forverre situasjonen (In > Iz).
• Ignorer — eiers ansvar — Montør skal **ikke** la ukjent/uforsvarlig anlegg stå når engasjert — L5/L6 integrert.

Huskeregel
Ukyndig forarbeid → inspeksjon først — aldri signér eller bytt vern blindt.

Hvordan tenke på teoriprøven
• Hva kandidaten bør se etter: «Første riktige handling» + eier DIY — velg inspeksjon/vurdering.
• Ord som avslører riktig svar: «inspeksjon», «vurder tilstand», «kontroller», «dokumenter» — som sekvens.
• Distraktorer som ofte lurer: Signer raskt. Større vern. Ignorer.
• Slik eliminerer du feil svar: Steg 1: Første steg = vurder tilstand. Steg 2: Strikk signer og vern uten måling. Steg 3: Strikk ignorér. Steg 4: Velg inspeksjon → utbedring → kontroll → dokumenter.

Teorikobling
Typiske eksamensoppgaver og feil (fel-generelt/eksamen-feil-fel)
THEORY_FEL_GENERELT_PHASE2.md § L6',
    metadata = '{"phase":2,"module_slug":"fel-generelt","content_version":"1.0.1","explanation_version":"2.0.0","explanation_format":"micro_lesson","competence_ref":"K08","seed_key":"fel-generelt/eksamen-feil-fel/FG34","sort_in_lesson":1,"question_id":"FG34","micro_lesson":{"correct_answer":"**Inspeksjon, vurder tilstand, utbedre ved behov, kontroller, dokumenter**","why_correct":"Eier har utført ukyndig arbeid — automatsikring byttet uten faglig kontroll, merking stemmer ikke. Registrert montør skal **ikke** signere § 12 med en gang eller bytte større vern uten måling. **Første** riktige handling er **inspeksjon og vurdering** av tilstand: hva er koblet, er vern riktig dimensjonert, er kabel/PE i orden, stemmer merking? Deretter **utbedring** ved behov, **kontroll** (måling, funksjon), og **dokumentasjon** inkl. § 12. Dette kombinerer L5 (etterpå-godkjenning) og L6 (første-steg-spørsmål): **kontroll før signering/bytte**.","concept":"«Første riktige faglige handling»-spørsmål tester **rekkefølge**, ikke full prosessliste. Eliminer «rask løsning» (signer, større vern) og «ignorer». Montøren har plikt når tilkalles — eiers DIY fjerner **ikke** virksomhetens ansvar for det man **tar på seg** eller **lar stå**. Dimensjonering (større vern) er vern-modul — **ikke første** uten inspeksjon.","practical":"Montør åpner tavle etter eiers YouTube-bytte: B16 merket K3, faktisk K5, kabel 1,5 mm². Første steg: inspiser og dokumenter avvik — **ikke** «skru inn C20 for sikkerhet» eller signere. Etter utbedring og måling utsteder FA § 12.","exam_trap":"«Signer med en gang» og «større vern uten måling» er klassiske «første steg»-feller. «Ignorer — eiers ansvar» undervurderer montørplikt.","wrong_section_title":"Hvorfor de andre svarene er feil","wrong_options":[{"option_text":"Signer ny § 12 med en gang","reason":"§ 12 **etter** kontroll — ikke som første handling uten inspeksjon. Signer først = etterpå-godkjenning uten grunnlag."},{"option_text":"Bytt til større vern uten måling","reason":"Dimensjonering uten inspeksjon og Iz/In/Ib-kontroll er feil — og er **ikke** første steg. Kan forverre situasjonen (In > Iz)."},{"option_text":"Ignorer — eiers ansvar","reason":"Montør skal **ikke** la ukjent/uforsvarlig anlegg stå når engasjert — L5/L6 integrert."}],"rule":"Ukyndig forarbeid → inspeksjon først — aldri signér eller bytt vern blindt.","exam_strategy":{"look_for":"«Første riktige handling» + eier DIY — velg inspeksjon/vurdering.","keywords":"«inspeksjon», «vurder tilstand», «kontroller», «dokumenter» — som sekvens.","traps":"Signer raskt. Større vern. Ignorer.","elimination":"Steg 1: Første steg = vurder tilstand. Steg 2: Strikk signer og vern uten måling. Steg 3: Strikk ignorér. Steg 4: Velg inspeksjon → utbedring → kontroll → dokumenter."},"theory":{"lesson_slug":"fel-generelt/eksamen-feil-fel","lesson_title":"Typiske eksamensoppgaver og feil","theory_ref":"THEORY_FEL_GENERELT_PHASE2.md § L6","competence_ref":"K08"}}}'::jsonb,
    updated_at = NOW()
  WHERE q.metadata->>'seed_key' = 'fel-generelt/eksamen-feil-fel/FG34';

  GET DIAGNOSTICS updated_count = ROW_COUNT;
  total_updated := total_updated + updated_count;
  IF updated_count = 0 THEN
    RAISE WARNING 'No row updated for seed_key fel-generelt/eksamen-feil-fel/FG34 (FG34)';
  END IF;

  -- fel-generelt/eksamen-feil-fel/FG35
  UPDATE public.questions q
  SET
    explanation = 'Riktig svar: **Ikke denne modulens kjerne — pek til `fel-forskrifter`/NEK (beskyttelse), ikke generell plikt**

Hvorfor riktig svar er riktig
RCD-krav på bad er **beskyttelsesteknikk** (FEL kap. V / § 20–21, NEK 400 kap. 41) — eies av Phase 1 `fel-forskrifter/beskyttelse-sjokk` og `jordfeil-rcd`, **ikke** `fel-generelt` som tester **prosess, ansvar og dokumentasjon**. § 12 = samsvar/kontroll · § 14 = melding · § 9 = ansvar — **ingen** av disse «krever RCD på bad» som teknisk krav. L6 modulgrense-spørsmål: kandidaten skal **avvise feil modul** og peke riktig sted — ikke gjette paragraf.

Hva konseptet betyr
Modulgrense-tabell L6: § 20–21 sjokk/RCD → `fel-forskrifter`. § 12/13/14 → `fel-generelt`. Eksamen **blander med vilje** — «RCD på bad» høres FEL-relevant ut, men spørsmålet tester om du kjenner **hva denne modulen eier**. Meta-spørsmål er akseptabelt L6 (review U6).

Praktisk eksempel fra elektrikerfaget
Kandidat får spørsmål om RCD-paragraf på bad. Hun tenker: «Dette lærte jeg i jordfeil-rcd — ikke i ansvar/dokumentasjon-modulen.» Velger modulgrense-svar — riktig. Kollega velger § 12 fordi «kontroll inkluderer RCD-test» — feil spørsmål.

⚠️ Typisk eksamensfelle
Velge § 12 fordi RCD **testes** ved kontroll — men spørsmålet er **hva krever RCD**, ikke hva kontrollen inkluderer. § 9/§ 14 er rene distraktorer.

Hvorfor de andre svarene er feil
• FEL § 12 — § 12 krever **kontroll og samsvar** — ikke spesifikt «RCD på bad» som verntype. RCD-krav kommer fra beskyttelsesbestemmelser/NEK.
• FEL § 14 — § 14 er **meldeplikt** — irrelevant for RCD-krav på våtrom.
• FEL § 9 — § 9 er **ansvar** — hvem, ikke hvilket vern på bad.

Huskeregel
RCD/dimensjonering/§ 21 → `fel-forskrifter` eller vern — ikke `fel-generelt`.

Hvordan tenke på teoriprøven
• Hva kandidaten bør se etter: Teknisk beskyttelseskrav i generell modul — modulgrense.
• Ord som avslører riktig svar: «ikke denne modulens kjerne», «fel-forskrifter», «beskyttelse».
• Distraktorer som ofte lurer: § 12 ved RCD-test. § 9/§ 14 tilfeldige paragrafer.
• Slik eliminerer du feil svar: Steg 1: Teknisk vern-krav? → P1/NEK. Steg 2: Strikk § 12/14/9. Steg 3: Velg «Ikke denne modulens kjerne — pek til fel-forskrifter/NEK (beskyttelse)».

Teorikobling
Typiske eksamensoppgaver og feil (fel-generelt/eksamen-feil-fel)
THEORY_FEL_GENERELT_PHASE2.md § L6',
    metadata = '{"phase":2,"module_slug":"fel-generelt","content_version":"1.0.1","explanation_version":"2.0.0","explanation_format":"micro_lesson","competence_ref":"K08","seed_key":"fel-generelt/eksamen-feil-fel/FG35","sort_in_lesson":2,"question_id":"FG35","micro_lesson":{"correct_answer":"**Ikke denne modulens kjerne — pek til `fel-forskrifter`/NEK (beskyttelse), ikke generell plikt**","why_correct":"RCD-krav på bad er **beskyttelsesteknikk** (FEL kap. V / § 20–21, NEK 400 kap. 41) — eies av Phase 1 `fel-forskrifter/beskyttelse-sjokk` og `jordfeil-rcd`, **ikke** `fel-generelt` som tester **prosess, ansvar og dokumentasjon**. § 12 = samsvar/kontroll · § 14 = melding · § 9 = ansvar — **ingen** av disse «krever RCD på bad» som teknisk krav. L6 modulgrense-spørsmål: kandidaten skal **avvise feil modul** og peke riktig sted — ikke gjette paragraf.","concept":"Modulgrense-tabell L6: § 20–21 sjokk/RCD → `fel-forskrifter`. § 12/13/14 → `fel-generelt`. Eksamen **blander med vilje** — «RCD på bad» høres FEL-relevant ut, men spørsmålet tester om du kjenner **hva denne modulen eier**. Meta-spørsmål er akseptabelt L6 (review U6).","practical":"Kandidat får spørsmål om RCD-paragraf på bad. Hun tenker: «Dette lærte jeg i jordfeil-rcd — ikke i ansvar/dokumentasjon-modulen.» Velger modulgrense-svar — riktig. Kollega velger § 12 fordi «kontroll inkluderer RCD-test» — feil spørsmål.","exam_trap":"Velge § 12 fordi RCD **testes** ved kontroll — men spørsmålet er **hva krever RCD**, ikke hva kontrollen inkluderer. § 9/§ 14 er rene distraktorer.","wrong_section_title":"Hvorfor de andre svarene er feil","wrong_options":[{"option_text":"FEL § 12","reason":"§ 12 krever **kontroll og samsvar** — ikke spesifikt «RCD på bad» som verntype. RCD-krav kommer fra beskyttelsesbestemmelser/NEK."},{"option_text":"FEL § 14","reason":"§ 14 er **meldeplikt** — irrelevant for RCD-krav på våtrom."},{"option_text":"FEL § 9","reason":"§ 9 er **ansvar** — hvem, ikke hvilket vern på bad."}],"rule":"RCD/dimensjonering/§ 21 → `fel-forskrifter` eller vern — ikke `fel-generelt`.","exam_strategy":{"look_for":"Teknisk beskyttelseskrav i generell modul — modulgrense.","keywords":"«ikke denne modulens kjerne», «fel-forskrifter», «beskyttelse».","traps":"§ 12 ved RCD-test. § 9/§ 14 tilfeldige paragrafer.","elimination":"Steg 1: Teknisk vern-krav? → P1/NEK. Steg 2: Strikk § 12/14/9. Steg 3: Velg «Ikke denne modulens kjerne — pek til fel-forskrifter/NEK (beskyttelse)»."},"theory":{"lesson_slug":"fel-generelt/eksamen-feil-fel","lesson_title":"Typiske eksamensoppgaver og feil","theory_ref":"THEORY_FEL_GENERELT_PHASE2.md § L6","competence_ref":"K08"}}}'::jsonb,
    updated_at = NOW()
  WHERE q.metadata->>'seed_key' = 'fel-generelt/eksamen-feil-fel/FG35';

  GET DIAGNOSTICS updated_count = ROW_COUNT;
  total_updated := total_updated + updated_count;
  IF updated_count = 0 THEN
    RAISE WARNING 'No row updated for seed_key fel-generelt/eksamen-feil-fel/FG35 (FG35)';
  END IF;

  -- fel-generelt/eksamen-feil-fel/FG36
  UPDATE public.questions q
  SET
    explanation = 'Riktig svar: **NEK = metode/norm — FEL er forskrift; mangel på § 12 er fortsatt problem**

Hvorfor riktig svar er riktig
Påstanden «NEK 400 er lov — da holder det med tabell» er **feil** og skal elimineres. NEK 400 er **norm/metode** under FEL § 10 — ikke «lov på lik linje med FEL». FEL er **bindende forskrift**; mangel på **§ 12 samsvarserklæring** etter ombygging er fortsatt et **juridisk og faglig problem** — uavhengig av at man kan slå opp i NEK-tabell. § 13, FSE og internkontroll er **ikke** det som elimineres — de er separate plikter som **fortsatt gjelder**. L6 tester FEL↔NEK-hierarki på **intro-nivå** (detalj eies av `nek-400-normer`).

Hva konseptet betyr
«NEK = lov» er gjentatt distraktor på tvers av moduler. Riktig: **FEL krever forsvarlig anlegg** · **NEK viser normalt hvordan** · **§ 12 bekrefter** at krav er oppfylt ved overlevering. Tabelloppslag erstatter **ikke** samsvarserklæring eller kontroll. Eier uten papirer etter ombygging har typisk **§ 12-hull** — ikke bare «mangler tegning».

Praktisk eksempel fra elektrikerfaget
Eier etter ombygging: «Jeg har fulgt NEK-tabell — trenger ingen § 12.» Montøren forklarer: NEK er metode; FEL krever kontroll og samsvarserklæring ved endring — tabell alene er ikke «god nok papir» til bank/forsikring/ neste eier.

⚠️ Typisk eksamensfelle
Kandidater eliminerer § 13 eller FSE fordi de virker «mindre relevante» — oppgaven ber om **hvilken påstand som er feil** (NEK=lov).

Hvorfor de andre svarene er feil (som elimineringsvalg)
• § 13 oppbevaring — § 13 er **korrekt plikt** (eier skal oppbevare doc) — **skal ikke elimineres**. Påstanden om NEK=lov er feilen, ikke § 13.
• FSE ved arbeid — FSE gjelder fortsatt ved arbeid — **skal ikke elimineres**. Irrelevant som svar på «hvilken påstand elimineres».
• Internkontroll — Internkontroll er fortsatt påkrevd system — **skal ikke elimineres**. Feil påstand er NEK=lov, ikke internkontroll.

Huskeregel
NEK ≠ lov. FEL = forskrift. § 12 mangler = problem etter ombygging.

Hvordan tenke på teoriprøven
• Hva kandidaten bør se etter: «NEK er lov»-påstand — eliminer den.
• Ord som avslører riktig svar: «NEK = metode/norm», «FEL er forskrift», «mangel på § 12».
• Distraktorer som ofte lurer: Velge § 13/FSE/internkontroll som «elimineres» — de er gyldige plikter.
• Slik eliminerer du feil svar: Steg 1: Finn «NEK=lov»-påstand. Steg 2: Bekreft § 13/FSE/IK skal **ikke** bort. Steg 4: Velg NEK som metode, FEL som forskrift — § 12-mangel gjelder fortsatt.

Teorikobling
Typiske eksamensoppgaver og feil (fel-generelt/eksamen-feil-fel)
THEORY_FEL_GENERELT_PHASE2.md § L6',
    metadata = '{"phase":2,"module_slug":"fel-generelt","content_version":"1.0.1","explanation_version":"2.0.0","explanation_format":"micro_lesson","competence_ref":"K08","seed_key":"fel-generelt/eksamen-feil-fel/FG36","sort_in_lesson":3,"question_id":"FG36","micro_lesson":{"correct_answer":"**NEK = metode/norm — FEL er forskrift; mangel på § 12 er fortsatt problem**","why_correct":"Påstanden «NEK 400 er lov — da holder det med tabell» er **feil** og skal elimineres. NEK 400 er **norm/metode** under FEL § 10 — ikke «lov på lik linje med FEL». FEL er **bindende forskrift**; mangel på **§ 12 samsvarserklæring** etter ombygging er fortsatt et **juridisk og faglig problem** — uavhengig av at man kan slå opp i NEK-tabell. § 13, FSE og internkontroll er **ikke** det som elimineres — de er separate plikter som **fortsatt gjelder**. L6 tester FEL↔NEK-hierarki på **intro-nivå** (detalj eies av `nek-400-normer`).","concept":"«NEK = lov» er gjentatt distraktor på tvers av moduler. Riktig: **FEL krever forsvarlig anlegg** · **NEK viser normalt hvordan** · **§ 12 bekrefter** at krav er oppfylt ved overlevering. Tabelloppslag erstatter **ikke** samsvarserklæring eller kontroll. Eier uten papirer etter ombygging har typisk **§ 12-hull** — ikke bare «mangler tegning».","practical":"Eier etter ombygging: «Jeg har fulgt NEK-tabell — trenger ingen § 12.» Montøren forklarer: NEK er metode; FEL krever kontroll og samsvarserklæring ved endring — tabell alene er ikke «god nok papir» til bank/forsikring/ neste eier.","exam_trap":"Kandidater eliminerer § 13 eller FSE fordi de virker «mindre relevante» — oppgaven ber om **hvilken påstand som er feil** (NEK=lov).","wrong_section_title":"Hvorfor de andre svarene er feil (som elimineringsvalg)","wrong_options":[{"option_text":"§ 13 oppbevaring","reason":"§ 13 er **korrekt plikt** (eier skal oppbevare doc) — **skal ikke elimineres**. Påstanden om NEK=lov er feilen, ikke § 13."},{"option_text":"FSE ved arbeid","reason":"FSE gjelder fortsatt ved arbeid — **skal ikke elimineres**. Irrelevant som svar på «hvilken påstand elimineres»."},{"option_text":"Internkontroll","reason":"Internkontroll er fortsatt påkrevd system — **skal ikke elimineres**. Feil påstand er NEK=lov, ikke internkontroll."}],"rule":"NEK ≠ lov. FEL = forskrift. § 12 mangler = problem etter ombygging.","exam_strategy":{"look_for":"«NEK er lov»-påstand — eliminer den.","keywords":"«NEK = metode/norm», «FEL er forskrift», «mangel på § 12».","traps":"Velge § 13/FSE/internkontroll som «elimineres» — de er gyldige plikter.","elimination":"Steg 1: Finn «NEK=lov»-påstand. Steg 2: Bekreft § 13/FSE/IK skal **ikke** bort. Steg 4: Velg NEK som metode, FEL som forskrift — § 12-mangel gjelder fortsatt."},"theory":{"lesson_slug":"fel-generelt/eksamen-feil-fel","lesson_title":"Typiske eksamensoppgaver og feil","theory_ref":"THEORY_FEL_GENERELT_PHASE2.md § L6","competence_ref":"K08"}}}'::jsonb,
    updated_at = NOW()
  WHERE q.metadata->>'seed_key' = 'fel-generelt/eksamen-feil-fel/FG36';

  GET DIAGNOSTICS updated_count = ROW_COUNT;
  total_updated := total_updated + updated_count;
  IF updated_count = 0 THEN
    RAISE WARNING 'No row updated for seed_key fel-generelt/eksamen-feil-fel/FG36 (FG36)';
  END IF;

  -- fel-generelt/eksamen-feil-fel/FG37
  UPDATE public.questions q
  SET
    explanation = 'Riktig svar: **Hvem → Hva → Plan → Doc → Modul**

Hvorfor riktig svar er riktig
L6 5-stegs sjekkliste: (1) **Hvem** — faglig/ukyndig, rolle § 9? (2) **Hva** — nytt, endring, drift? (3) **Plan og risiko** — tegning, avspenning, stopp? (4) **Dokumentasjon** — § 12, tegning, måling? (5) **Riktig modul** — FEL generelt vs. NEK/vern/måling? Rekkefølgen starter med **roller**, klassifiserer **oppgavetype**, vurderer **plan**, deretter **papir**, til slutt **modulgrense** — ikke doc først eller modul først.

Hva konseptet betyr
Sjekklisten er **eksamenstaktikk**, ikke lovtekst. Den tvinger kandidaten til å **klassifisere scenario** før paragraf-gjetting. «Hvem» filtrerer ukyndig/faglig og signeringsroller. «Hva» skiller endring vs. drift. «Plan» fanger L3/L4 hull. «Doc» L2. «Modul» L6 eliminering. Feil rekkefølge (doc først) fører til § 12-svar når spørsmålet handler om avspenning.

Praktisk eksempel fra elektrikerfaget
Montør får eksamensscenario: «Eier ber deg signere etter egen omlegging.» Sjekkliste: Hvem (eier ukyndig, du registrert) → Hva (endring) → Plan (mangler kontroll) → Doc (§ 12 etter kontroll) → Modul (fel-generelt L5, ikke vern). Raskere eliminering av feil svar.

⚠️ Typisk eksamensfelle
«Doc først» — kandidater hopper til § 12. «Modul først» — over-modulering uten scenarioforståelse.

Hvorfor de andre svarene er feil
• Doc → Hvem → Plan → Modul → Hva — Doc først — feil. Du må vite **hvem** og **hva** før doc-type er relevant.
• Modul → Hva → Doc → Hvem → Plan — Modul først — elimineringssteg kommer **etter** grunnforståelse — ikke først.
• Plan → Hvem → Modul → Doc → Hva — Hva (endring/nytt) bør komme **tidlig** — før doc. Plan uten «hvem/hva» er ustrukturert.

Huskeregel
5 steg: Hvem → Hva → Plan → Doc → Modul.

Hvordan tenke på teoriprøven
• Hva kandidaten bør se etter: Rent rekkefølge-spørsmål om sjekkliste — memoriser canonical L6.
• Ord som avslører riktig svar: «Hvem → Hva → Plan → Doc → Modul» — eksakt rekkefølge fra teori.
• Distraktorer som ofte lurer: Doc-first. Modul-first.
• Slik eliminerer du feil svar: Steg 1: Hvem først? Steg 2: Strikk doc/modul-first. Steg 4: Velg Hvem → Hva → Plan → Doc → Modul.

Teorikobling
Typiske eksamensoppgaver og feil (fel-generelt/eksamen-feil-fel)
THEORY_FEL_GENERELT_PHASE2.md § L6',
    metadata = '{"phase":2,"module_slug":"fel-generelt","content_version":"1.0.1","explanation_version":"2.0.0","explanation_format":"micro_lesson","competence_ref":"K08","seed_key":"fel-generelt/eksamen-feil-fel/FG37","sort_in_lesson":4,"question_id":"FG37","micro_lesson":{"correct_answer":"**Hvem → Hva → Plan → Doc → Modul**","why_correct":"L6 5-stegs sjekkliste: (1) **Hvem** — faglig/ukyndig, rolle § 9? (2) **Hva** — nytt, endring, drift? (3) **Plan og risiko** — tegning, avspenning, stopp? (4) **Dokumentasjon** — § 12, tegning, måling? (5) **Riktig modul** — FEL generelt vs. NEK/vern/måling? Rekkefølgen starter med **roller**, klassifiserer **oppgavetype**, vurderer **plan**, deretter **papir**, til slutt **modulgrense** — ikke doc først eller modul først.","concept":"Sjekklisten er **eksamenstaktikk**, ikke lovtekst. Den tvinger kandidaten til å **klassifisere scenario** før paragraf-gjetting. «Hvem» filtrerer ukyndig/faglig og signeringsroller. «Hva» skiller endring vs. drift. «Plan» fanger L3/L4 hull. «Doc» L2. «Modul» L6 eliminering. Feil rekkefølge (doc først) fører til § 12-svar når spørsmålet handler om avspenning.","practical":"Montør får eksamensscenario: «Eier ber deg signere etter egen omlegging.» Sjekkliste: Hvem (eier ukyndig, du registrert) → Hva (endring) → Plan (mangler kontroll) → Doc (§ 12 etter kontroll) → Modul (fel-generelt L5, ikke vern). Raskere eliminering av feil svar.","exam_trap":"«Doc først» — kandidater hopper til § 12. «Modul først» — over-modulering uten scenarioforståelse.","wrong_section_title":"Hvorfor de andre svarene er feil","wrong_options":[{"option_text":"Doc → Hvem → Plan → Modul → Hva","reason":"Doc først — feil. Du må vite **hvem** og **hva** før doc-type er relevant."},{"option_text":"Modul → Hva → Doc → Hvem → Plan","reason":"Modul først — elimineringssteg kommer **etter** grunnforståelse — ikke først."},{"option_text":"Plan → Hvem → Modul → Doc → Hva","reason":"Hva (endring/nytt) bør komme **tidlig** — før doc. Plan uten «hvem/hva» er ustrukturert."}],"rule":"5 steg: Hvem → Hva → Plan → Doc → Modul.","exam_strategy":{"look_for":"Rent rekkefølge-spørsmål om sjekkliste — memoriser canonical L6.","keywords":"«Hvem → Hva → Plan → Doc → Modul» — eksakt rekkefølge fra teori.","traps":"Doc-first. Modul-first.","elimination":"Steg 1: Hvem først? Steg 2: Strikk doc/modul-first. Steg 4: Velg Hvem → Hva → Plan → Doc → Modul."},"theory":{"lesson_slug":"fel-generelt/eksamen-feil-fel","lesson_title":"Typiske eksamensoppgaver og feil","theory_ref":"THEORY_FEL_GENERELT_PHASE2.md § L6","competence_ref":"K08"}}}'::jsonb,
    updated_at = NOW()
  WHERE q.metadata->>'seed_key' = 'fel-generelt/eksamen-feil-fel/FG37';

  GET DIAGNOSTICS updated_count = ROW_COUNT;
  total_updated := total_updated + updated_count;
  IF updated_count = 0 THEN
    RAISE WARNING 'No row updated for seed_key fel-generelt/eksamen-feil-fel/FG37 (FG37)';
  END IF;

  -- fel-generelt/eksamen-feil-fel/FG38
  UPDATE public.questions q
  SET
    explanation = 'Riktig svar: **Utførende virksomhet skal ikke la ukjent/uforsvarlig anlegg stå — egne plikter (§ 9/§ 12)**

Hvorfor riktig svar er riktig
At eier «eide anlegget før» montøren kom, fjerner **ikke** utførende virksomhets plikter. Når registrert firma engasjeres eller tar arbeid på anlegg med **ukjent/ukyndig** tilkobling, skal virksomheten **vurdere**, **ikke la uforsvarlig tilstand stå**, og oppfylle **§ 9/§ 12** der relevant — inspeksjon, utbedring, kontroll, dokumentasjon. «Kun eiers problem» og «sant hvis det virker» er feil. «Kun egen kurs» ignorerer at **berørt anlegg** og **helhet** må vurderes ved endring/feilsøking.

Hva konseptet betyr
Skille **eiers historiske ansvar** (ukyndig arbeid) og **montørs/virksomhetens plikt nå** (når du er på jobb). Du kan ikke «se bort fra» det du ser — L1 stoppeplikt + L5 etterpå-vurdering. § 9 = virksomhetens ansvar · § 12 = erklære/controllere ved endring du står inne for.

Praktisk eksempel fra elektrikerfaget
Montør skal legge spot på stue — ser vannvarmer eier koblet selv på samme kurs. Han sier ikke «eiers problem» — han dokumenterer funn, informerer eier, vurderer last og sikkerhet, og utbedrer/eskalerer før han fullfører eget arbeid forsvarlig.

⚠️ Typisk eksamensfelle
«Sant — eiers problem» og «sant hvis det virker» — pragmatiske men **feil** faglig.

Hvorfor de andre svarene er feil
• Sant — kun eiers problem — Eier bærer historisk ansvar for ukyndig arbeid, men **engasjert virksomhet** har egne § 9-plikter — kan ikke ignorere ukjent tilstand.
• Sant hvis kurset virker — «Virker» ≠ forsvarlig — skjulte feil kan finnes. FEL handler om **dokumentert** forsvarlighet.
• Montør skal kun dokumentere egen kurs — Berørt/eksisterende anlegg kan påvirke **din** kurs — helhetsvurdering kreves (L5).

Huskeregel
Eier eide før — du har plikter nå. Ikke ignorer ukyndig tilkobling.

Hvordan tenke på teoriprøven
• Hva kandidaten bør se etter: Montør vil ignorere eiers forarbeid — velg virksomhetsplikt.
• Ord som avslører riktig svar: «ikke la ukjent/uforsvarlig anlegg stå», «§ 9/§ 12», «egne plikter».
• Distraktorer som ofte lurer: Eiers problem. Virker = OK. Kun egen kurs.
• Slik eliminerer du feil svar: Steg 1: Engasjert firma → plikter. Steg 2: Strikk ignorér. Steg 4: Velg utførende virksomhets plikter etter § 9/§ 12.

Teorikobling
Typiske eksamensoppgaver og feil (fel-generelt/eksamen-feil-fel)
THEORY_FEL_GENERELT_PHASE2.md § L6',
    metadata = '{"phase":2,"module_slug":"fel-generelt","content_version":"1.0.1","explanation_version":"2.0.0","explanation_format":"micro_lesson","competence_ref":"K05","seed_key":"fel-generelt/eksamen-feil-fel/FG38","sort_in_lesson":5,"question_id":"FG38","micro_lesson":{"correct_answer":"**Utførende virksomhet skal ikke la ukjent/uforsvarlig anlegg stå — egne plikter (§ 9/§ 12)**","why_correct":"At eier «eide anlegget før» montøren kom, fjerner **ikke** utførende virksomhets plikter. Når registrert firma engasjeres eller tar arbeid på anlegg med **ukjent/ukyndig** tilkobling, skal virksomheten **vurdere**, **ikke la uforsvarlig tilstand stå**, og oppfylle **§ 9/§ 12** der relevant — inspeksjon, utbedring, kontroll, dokumentasjon. «Kun eiers problem» og «sant hvis det virker» er feil. «Kun egen kurs» ignorerer at **berørt anlegg** og **helhet** må vurderes ved endring/feilsøking.","concept":"Skille **eiers historiske ansvar** (ukyndig arbeid) og **montørs/virksomhetens plikt nå** (når du er på jobb). Du kan ikke «se bort fra» det du ser — L1 stoppeplikt + L5 etterpå-vurdering. § 9 = virksomhetens ansvar · § 12 = erklære/controllere ved endring du står inne for.","practical":"Montør skal legge spot på stue — ser vannvarmer eier koblet selv på samme kurs. Han sier ikke «eiers problem» — han dokumenterer funn, informerer eier, vurderer last og sikkerhet, og utbedrer/eskalerer før han fullfører eget arbeid forsvarlig.","exam_trap":"«Sant — eiers problem» og «sant hvis det virker» — pragmatiske men **feil** faglig.","wrong_section_title":"Hvorfor de andre svarene er feil","wrong_options":[{"option_text":"Sant — kun eiers problem","reason":"Eier bærer historisk ansvar for ukyndig arbeid, men **engasjert virksomhet** har egne § 9-plikter — kan ikke ignorere ukjent tilstand."},{"option_text":"Sant hvis kurset virker","reason":"«Virker» ≠ forsvarlig — skjulte feil kan finnes. FEL handler om **dokumentert** forsvarlighet."},{"option_text":"Montør skal kun dokumentere egen kurs","reason":"Berørt/eksisterende anlegg kan påvirke **din** kurs — helhetsvurdering kreves (L5)."}],"rule":"Eier eide før — du har plikter nå. Ikke ignorer ukyndig tilkobling.","exam_strategy":{"look_for":"Montør vil ignorere eiers forarbeid — velg virksomhetsplikt.","keywords":"«ikke la ukjent/uforsvarlig anlegg stå», «§ 9/§ 12», «egne plikter».","traps":"Eiers problem. Virker = OK. Kun egen kurs.","elimination":"Steg 1: Engasjert firma → plikter. Steg 2: Strikk ignorér. Steg 4: Velg utførende virksomhets plikter etter § 9/§ 12."},"theory":{"lesson_slug":"fel-generelt/eksamen-feil-fel","lesson_title":"Typiske eksamensoppgaver og feil","theory_ref":"THEORY_FEL_GENERELT_PHASE2.md § L6","competence_ref":"K05"}}}'::jsonb,
    updated_at = NOW()
  WHERE q.metadata->>'seed_key' = 'fel-generelt/eksamen-feil-fel/FG38';

  GET DIAGNOSTICS updated_count = ROW_COUNT;
  total_updated := total_updated + updated_count;
  IF updated_count = 0 THEN
    RAISE WARNING 'No row updated for seed_key fel-generelt/eksamen-feil-fel/FG38 (FG38)';
  END IF;

  -- fel-generelt/eksamen-feil-fel/FG39
  UPDATE public.questions q
  SET
    explanation = 'Riktig svar: **Begge hull: forsvarlig plan (FEL) og risiko (internkontroll) — ikke start**

Hvorfor riktig svar er riktig
To parallelle hull: (1) **mangler enlinje** = FEL kap. IV planlegging/dokumentasjon ikke på plass · (2) **hoppe over SJA** = internkontroll risikovurdering mangler. **Begge** er grunn til å **stoppe** — ikke starte i tavle. «SJA alene» eller «enlinje alene» behandler ett hull — integrert L6-scenario krever **begge**. «Regn Iz først» er vern-modul — **ikke** mest kritisk her (modulgrense).

Hva konseptet betyr
L3 lærte: FEL planlegging + internkontroll/SJA + FSE — **ulike lag**, **begge** nødvendige. Kollega «vi har gjort det før» er erfaring uten **system** — ikke unnskyldning. Enlinje mangler → uklart hva som skal kobles. SJA mangler → risiko ikke dokumentert. Mest kritisk = **ikke start** før **begge** er avklart.

Praktisk eksempel fra elektrikerfaget
Tavlejobb mandag morgen: enlinje for ny kurs mangler, formann sier «hopp over SJA». Montøren stopper — ber om tegning **og** signert SJA før kobling. Dette er L3+L6 i ett scenario — ikke enten/eller.

⚠️ Typisk eksamensfelle
Velge «SJA alene» eller «enlinje alene» — delvis riktig men **ufullstendig**. «Regn Iz» — feil modul.

Hvorfor de andre svarene er feil
• SJA alene — FEL krever ikke plan — FEL **krever** forsvarlig planlegging (kap. IV) — enlinje er del av det. SJA alene løser **ikke** manglende tegning.
• Enlinje alene — SJA dekker FEL — SJA dekker **ikke** FEL alene — internkontroll ≠ FEL-planlegging. Enlinje uten SJA i tavle = risiko udokumentert.
• Regn Iz først — Dimensjonering er **ikke** første kritisk stopp når **plan og SJA** mangler — modulgrense.

Huskeregel
Mangler plan **og** SJA → stopp — begge må på plass.

Hvordan tenke på teoriprøven
• Hva kandidaten bør se etter: To hull i samme scenario — velg «begge».
• Ord som avslører riktig svar: «begge hull», «forsvarlig plan», «risiko (internkontroll)», «ikke start».
• Distraktorer som ofte lurer: Enten/eller SJA vs enlinje. Iz-regning.
• Slik eliminerer du feil svar: Steg 1: Tell hull — to stk. Steg 2: Strikk enten/eller. Steg 3: Strikk Iz. Steg 4: Velg stopp for både plan (FEL) og risiko (SJA).

Teorikobling
Typiske eksamensoppgaver og feil (fel-generelt/eksamen-feil-fel)
THEORY_FEL_GENERELT_PHASE2.md § L6',
    metadata = '{"phase":2,"module_slug":"fel-generelt","content_version":"1.0.1","explanation_version":"2.0.0","explanation_format":"micro_lesson","competence_ref":"K05","seed_key":"fel-generelt/eksamen-feil-fel/FG39","sort_in_lesson":6,"question_id":"FG39","micro_lesson":{"correct_answer":"**Begge hull: forsvarlig plan (FEL) og risiko (internkontroll) — ikke start**","why_correct":"To parallelle hull: (1) **mangler enlinje** = FEL kap. IV planlegging/dokumentasjon ikke på plass · (2) **hoppe over SJA** = internkontroll risikovurdering mangler. **Begge** er grunn til å **stoppe** — ikke starte i tavle. «SJA alene» eller «enlinje alene» behandler ett hull — integrert L6-scenario krever **begge**. «Regn Iz først» er vern-modul — **ikke** mest kritisk her (modulgrense).","concept":"L3 lærte: FEL planlegging + internkontroll/SJA + FSE — **ulike lag**, **begge** nødvendige. Kollega «vi har gjort det før» er erfaring uten **system** — ikke unnskyldning. Enlinje mangler → uklart hva som skal kobles. SJA mangler → risiko ikke dokumentert. Mest kritisk = **ikke start** før **begge** er avklart.","practical":"Tavlejobb mandag morgen: enlinje for ny kurs mangler, formann sier «hopp over SJA». Montøren stopper — ber om tegning **og** signert SJA før kobling. Dette er L3+L6 i ett scenario — ikke enten/eller.","exam_trap":"Velge «SJA alene» eller «enlinje alene» — delvis riktig men **ufullstendig**. «Regn Iz» — feil modul.","wrong_section_title":"Hvorfor de andre svarene er feil","wrong_options":[{"option_text":"SJA alene — FEL krever ikke plan","reason":"FEL **krever** forsvarlig planlegging (kap. IV) — enlinje er del av det. SJA alene løser **ikke** manglende tegning."},{"option_text":"Enlinje alene — SJA dekker FEL","reason":"SJA dekker **ikke** FEL alene — internkontroll ≠ FEL-planlegging. Enlinje uten SJA i tavle = risiko udokumentert."},{"option_text":"Regn Iz først","reason":"Dimensjonering er **ikke** første kritisk stopp når **plan og SJA** mangler — modulgrense."}],"rule":"Mangler plan **og** SJA → stopp — begge må på plass.","exam_strategy":{"look_for":"To hull i samme scenario — velg «begge».","keywords":"«begge hull», «forsvarlig plan», «risiko (internkontroll)», «ikke start».","traps":"Enten/eller SJA vs enlinje. Iz-regning.","elimination":"Steg 1: Tell hull — to stk. Steg 2: Strikk enten/eller. Steg 3: Strikk Iz. Steg 4: Velg stopp for både plan (FEL) og risiko (SJA)."},"theory":{"lesson_slug":"fel-generelt/eksamen-feil-fel","lesson_title":"Typiske eksamensoppgaver og feil","theory_ref":"THEORY_FEL_GENERELT_PHASE2.md § L6","competence_ref":"K05"}}}'::jsonb,
    updated_at = NOW()
  WHERE q.metadata->>'seed_key' = 'fel-generelt/eksamen-feil-fel/FG39';

  GET DIAGNOSTICS updated_count = ROW_COUNT;
  total_updated := total_updated + updated_count;
  IF updated_count = 0 THEN
    RAISE WARNING 'No row updated for seed_key fel-generelt/eksamen-feil-fel/FG39 (FG39)';
  END IF;

  -- fel-generelt/eksamen-feil-fel/FG40
  UPDATE public.questions q
  SET
    explanation = 'Riktig svar: **Finne kurs K4 på enlinjeskjema**

Hvorfor riktig svar er riktig
«Finne kurs K4 på enlinjeskjema» er **tegningsteknikk/lesing** — eies av `kretsskjemaer-symboler` (enlinje, kursfortegnelse, symboler). `fel-generelt` peker til tegning som **dokumentasjonsplikt** (L2/L5), men **lesing og navigering** på enlinje er **ikke** denne modulens kjerne. § 14, faglig/ukyndig og etterpå-godkjenning er **typiske** `fel-generelt`-temaer (L1/L2/L5/L6).

Hva konseptet betyr
Modulgrense L6 avslutter modulen: kandidaten skal vite **når** spørsmålet sendes til **kretsskjema-modulen**. «Hvor finner du K4?» = enlinje-lesing. «Må eier ha § 12 etter endring?» = fel-generelt. Overlapp: fel-generelt sier doc **skal** finnes og **stemme** — kretsskjema sier **hvordan** lese den.

Praktisk eksempel fra elektrikerfaget
Eksamen: «Finn K4 på enlinje» vs «Må kursfortegnelse oppdateres etter ny kurs?» — første → kretsskjema-modul, andre → fel-generelt L5. Montøren kjenner begge, men modulen avgjør **hvilket faglig fokus** oppgaven tester.

⚠️ Typisk eksamensfelle
Velge etterpå-godkjenning fordi det «høres vanskelig ut» — det **er** fel-generelt. § 14 og faglig/ukyndig er **bevisst distraktorer** som hører hjemme i **denne** modulen.

Hvorfor de andre svarene er feil
• § 14 meldeplikt — § 14 er **fel-generelt** L2 — melding til tilsyn. Ikke kretsskjema.
• Faglig vs ukyndig — Kjerne **fel-generelt** L1 — ikke tegningsteknikk.
• Etterpå-godkjenning uten kontroll — Kjerne **fel-generelt** L5/L6 — bevisst distraktor i spørsmålet.

Huskeregel
Enlinje-lesing → kretsskjema. Plikt til doc → fel-generelt.

Hvordan tenke på teoriprøven
• Hva kandidaten bør se etter: «Primært til kretsskjemaer, ikke fel-generelt» — velg teknisk tegning/navigering.
• Ord som avslører riktig svar: «finne kurs K4», «enlinjeskjema».
• Distraktorer som ofte lurer: § 14, faglig/ukyndig, etterpå-godkjenning — **alle** fel-generelt.
• Slik eliminerer du feil svar: Steg 1: Tegning-lesing? → kretsskjema. Steg 2: Strikk § 14/faglig/etterpå. Steg 4: Velg finne kurs på enlinjeskjema.

Teorikobling
Typiske eksamensoppgaver og feil (fel-generelt/eksamen-feil-fel)
THEORY_FEL_GENERELT_PHASE2.md § L6',
    metadata = '{"phase":2,"module_slug":"fel-generelt","content_version":"1.0.1","explanation_version":"2.0.0","explanation_format":"micro_lesson","competence_ref":"K08","seed_key":"fel-generelt/eksamen-feil-fel/FG40","sort_in_lesson":7,"question_id":"FG40","micro_lesson":{"correct_answer":"**Finne kurs K4 på enlinjeskjema**","why_correct":"«Finne kurs K4 på enlinjeskjema» er **tegningsteknikk/lesing** — eies av `kretsskjemaer-symboler` (enlinje, kursfortegnelse, symboler). `fel-generelt` peker til tegning som **dokumentasjonsplikt** (L2/L5), men **lesing og navigering** på enlinje er **ikke** denne modulens kjerne. § 14, faglig/ukyndig og etterpå-godkjenning er **typiske** `fel-generelt`-temaer (L1/L2/L5/L6).","concept":"Modulgrense L6 avslutter modulen: kandidaten skal vite **når** spørsmålet sendes til **kretsskjema-modulen**. «Hvor finner du K4?» = enlinje-lesing. «Må eier ha § 12 etter endring?» = fel-generelt. Overlapp: fel-generelt sier doc **skal** finnes og **stemme** — kretsskjema sier **hvordan** lese den.","practical":"Eksamen: «Finn K4 på enlinje» vs «Må kursfortegnelse oppdateres etter ny kurs?» — første → kretsskjema-modul, andre → fel-generelt L5. Montøren kjenner begge, men modulen avgjør **hvilket faglig fokus** oppgaven tester.","exam_trap":"Velge etterpå-godkjenning fordi det «høres vanskelig ut» — det **er** fel-generelt. § 14 og faglig/ukyndig er **bevisst distraktorer** som hører hjemme i **denne** modulen.","wrong_section_title":"Hvorfor de andre svarene er feil","wrong_options":[{"option_text":"§ 14 meldeplikt","reason":"§ 14 er **fel-generelt** L2 — melding til tilsyn. Ikke kretsskjema."},{"option_text":"Faglig vs ukyndig","reason":"Kjerne **fel-generelt** L1 — ikke tegningsteknikk."},{"option_text":"Etterpå-godkjenning uten kontroll","reason":"Kjerne **fel-generelt** L5/L6 — bevisst distraktor i spørsmålet."}],"rule":"Enlinje-lesing → kretsskjema. Plikt til doc → fel-generelt.","exam_strategy":{"look_for":"«Primært til kretsskjemaer, ikke fel-generelt» — velg teknisk tegning/navigering.","keywords":"«finne kurs K4», «enlinjeskjema».","traps":"§ 14, faglig/ukyndig, etterpå-godkjenning — **alle** fel-generelt.","elimination":"Steg 1: Tegning-lesing? → kretsskjema. Steg 2: Strikk § 14/faglig/etterpå. Steg 4: Velg finne kurs på enlinjeskjema."},"theory":{"lesson_slug":"fel-generelt/eksamen-feil-fel","lesson_title":"Typiske eksamensoppgaver og feil","theory_ref":"THEORY_FEL_GENERELT_PHASE2.md § L6","competence_ref":"K08"}}}'::jsonb,
    updated_at = NOW()
  WHERE q.metadata->>'seed_key' = 'fel-generelt/eksamen-feil-fel/FG40';

  GET DIAGNOSTICS updated_count = ROW_COUNT;
  total_updated := total_updated + updated_count;
  IF updated_count = 0 THEN
    RAISE WARNING 'No row updated for seed_key fel-generelt/eksamen-feil-fel/FG40 (FG40)';
  END IF;

  IF total_updated <> 40 THEN
    RAISE WARNING 'Expected 40 explanation updates, got %', total_updated;
  END IF;
END $$;

-- Verification
SELECT COUNT(*) AS with_micro_lesson
FROM public.questions
WHERE metadata->>'phase' = '2'
  AND metadata->>'module_slug' = 'fel-generelt'
  AND metadata->'micro_lesson' IS NOT NULL;
-- Expected: 40

SELECT COUNT(*) AS explanation_v2
FROM public.questions
WHERE metadata->>'explanation_version' = '2.0.0'
  AND metadata->>'module_slug' = 'fel-generelt';
-- Expected: 40