/** Parse QUIZ_EXPLANATIONS_VARME_VENTILASJON_V2.md into micro-lesson fields */

function norm(s) {
  return s.replace(/\*\*/g, "").replace(/\s+/g, " ").trim().toLowerCase();
}

function getSection(body, num, nextNum) {
  const header = new RegExp(`#### ${num}\\. [^\\n]+\\n\\n([\\s\\S]*?)(?=\\n\\n#### ${nextNum}\\.|\\n---|$)`);
  return body.match(header)?.[1]?.trim() ?? "";
}

function parseSection6Bullets(s6) {
  const bullets = [];
  for (const line of s6.split("\n")) {
    if (!line.startsWith("- ")) continue;
    const rest = line.slice(2);
    const sep = rest.indexOf(" — ");
    if (sep < 0) continue;
    bullets.push({
      key: rest.slice(0, sep).trim(),
      reason: rest.slice(sep + 3).trim(),
    });
  }
  return bullets;
}

function parseExamStrategy(s8) {
  const pick = (label) => {
    const re = new RegExp(`\\*\\*${label}:\\*\\* ([^\\n]+)`);
    return s8.match(re)?.[1]?.trim() ?? "";
  };
  return {
    lookFor: pick("Hva kandidaten bør se etter"),
    keywords: pick("Ord som avslører riktig svar"),
    traps: pick("Distraktorer som ofte lurer"),
    elimination: pick("Slik eliminerer du feil svar"),
  };
}

function matchOptionReason(optionText, bullets) {
  const optNorm = norm(optionText);
  let match = bullets.find((b) => norm(b.key) === optNorm);
  if (match) return match.reason;
  match = bullets.find(
    (b) => optNorm.includes(norm(b.key).slice(0, 30)) || norm(b.key).includes(optNorm.slice(0, 30)),
  );
  if (match) return match.reason;
  const words = optNorm.split(" ").filter((w) => w.length > 4);
  match = bullets.find((b) => {
    const bn = norm(b.key);
    return words.some((w) => bn.includes(w));
  });
  return match?.reason ?? "Alternativet svarer ikke på det spørsmålet tester.";
}

/**
 * @param {string} text Full QUIZ_EXPLANATIONS_VARME_VENTILASJON_V2.md
 * @returns {Record<string, object>}
 */
export function parseExplanationsV2(text) {
  const map = {};
  const chunks = text.replace(/\r\n/g, "\n").split(/^### Spørsmål (VV\d+)/m).slice(1);

  for (let i = 0; i < chunks.length; i += 2) {
    const id = chunks[i];
    const body = chunks[i + 1];
    const section6Title =
      body.match(/#### 6\. ([^\n]+)/)?.[1]?.trim() ?? "Forklaring av alle alternativer";

    const s1 = getSection(body, 1, 2);
    const s2 = getSection(body, 2, 3);
    const s3 = getSection(body, 3, 4);
    const s4 = getSection(body, 4, 5);
    const s5 = getSection(body, 5, 6);
    const s6 = getSection(body, 6, 7);
    const s7 = getSection(body, 7, 8);
    const s8 = getSection(body, 8, 9);
    const s9 =
      body.match(/#### 9\. Kobling til teori[\s\S]*?\n\n([\s\S]*?)(?:\n\n---|$)/)?.[1]?.trim() ?? "";

    const lesson = s9.match(/\*\*Leksjon:\*\* `([^`]+)`/)?.[1] ?? "";
    const theoryRef =
      s9.match(/THEORY_VARME_VENTILASJON_PHASE2\.md[^§]*§ (L\d)/)?.[1] ??
      s9.match(/§ (L\d)/)?.[1] ??
      "";

    map[id] = {
      questionFocus: s1,
      concept: s2,
      whyCorrect: s3,
      practical: s4,
      examTrap: s5.replace(/^⚠️\s*\*\*Typisk eksamensfelle:\*\*\s*/, "").trim(),
      section6Title,
      optionBullets: parseSection6Bullets(s6),
      rule: s7,
      examStrategy: parseExamStrategy(s8),
      lesson,
      theorySection: theoryRef
        ? `THEORY_VARME_VENTILASJON_PHASE2.md § ${theoryRef}`
        : "THEORY_VARME_VENTILASJON_PHASE2.md",
    };
  }

  return map;
}

export function buildAllOptions(q, raw) {
  return ["A", "B", "C", "D"].map((letter) => ({
    option_text: q.opts[letter],
    is_correct: letter === q.correct,
    reason: matchOptionReason(q.opts[letter], raw.optionBullets),
  }));
}

export function buildWrongOptions(q, raw) {
  return buildAllOptions(q, raw).filter((o) => !o.is_correct);
}

export { norm, matchOptionReason };
