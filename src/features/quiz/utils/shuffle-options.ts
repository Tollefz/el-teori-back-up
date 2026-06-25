import type { QuizOptionWithAnswer } from "@/features/quiz/types";

const DISPLAY_LABELS = ["A", "B", "C", "D"] as const;

function hashString(value: string): number {
  let hash = 2166136261;
  for (let i = 0; i < value.length; i += 1) {
    hash ^= value.charCodeAt(i);
    hash = Math.imul(hash, 16777619);
  }
  return hash >>> 0;
}

function createSeededRandom(seed: string): () => number {
  let state = hashString(seed) || 1;
  return () => {
    state = (state + 0x6d2b79f5) | 0;
    let t = Math.imul(state ^ (state >>> 15), 1 | state);
    t = (t + Math.imul(t ^ (t >>> 7), 61 | t)) ^ t;
    return ((t ^ (t >>> 14)) >>> 0) / 4294967296;
  };
}

function seededShuffle<T>(items: T[], seed: string): T[] {
  const result = [...items];
  const random = createSeededRandom(seed);

  for (let i = result.length - 1; i > 0; i -= 1) {
    const j = Math.floor(random() * (i + 1));
    [result[i], result[j]] = [result[j], result[i]];
  }

  return result;
}

/** Deterministic per seed; re-label A–D for display. Scoring uses option id + is_correct. */
export function shuffleQuestionOptions(
  options: QuizOptionWithAnswer[],
  seed: string,
): QuizOptionWithAnswer[] {
  const shuffled = seededShuffle(options, seed);

  return shuffled.map((option, index) => ({
    ...option,
    label: DISPLAY_LABELS[index] ?? option.label,
    sort_order: index + 1,
  }));
}

export function createSessionShuffleSeed(
  moduleId: string,
  lessonId: string | null | undefined,
): string {
  return `${moduleId}:${lessonId ?? "module"}:${Date.now()}:${Math.random()}`;
}
