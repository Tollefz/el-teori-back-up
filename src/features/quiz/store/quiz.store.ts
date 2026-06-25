import type {
  QuizAnswerRecord,
  QuizPhase,
  QuizQuestion,
  QuizSessionStats,
} from "@/features/quiz/types";
import {
  createSessionShuffleSeed,
  shuffleQuestionOptions,
} from "@/features/quiz/utils/shuffle-options";
import { create } from "zustand";

type QuizStoreState = {
  moduleId: string | null;
  lessonId: string | null;
  moduleTitle: string | null;
  questions: QuizQuestion[];
  currentIndex: number;
  selectedOptionId: string | null;
  phase: QuizPhase;
  answers: QuizAnswerRecord[];
  questionStartedAt: number | null;
  initSession: (params: {
    moduleId: string;
    lessonId?: string | null;
    moduleTitle?: string;
    questions: QuizQuestion[];
  }) => void;
  selectOption: (optionId: string) => void;
  clearSelection: () => void;
  setPhase: (phase: QuizPhase) => void;
  recordAnswer: (answer: QuizAnswerRecord) => void;
  goToNextQuestion: () => void;
  markQuestionStarted: () => void;
  reset: () => void;
};

const initialState = {
  moduleId: null,
  lessonId: null,
  moduleTitle: null,
  questions: [] as QuizQuestion[],
  currentIndex: 0,
  selectedOptionId: null,
  phase: "loading" as QuizPhase,
  answers: [] as QuizAnswerRecord[],
  questionStartedAt: null as number | null,
};

export const useQuizStore = create<QuizStoreState>((set, get) => ({
  ...initialState,
  initSession: ({ moduleId, lessonId, moduleTitle, questions }) => {
    const shuffleSeed = createSessionShuffleSeed(moduleId, lessonId);
    const shuffledQuestions = questions.map((question) => ({
      ...question,
      options: shuffleQuestionOptions(
        question.options,
        `${shuffleSeed}:${question.id}`,
      ),
    }));

    set({
      ...initialState,
      moduleId,
      lessonId: lessonId ?? null,
      moduleTitle: moduleTitle ?? null,
      questions: shuffledQuestions,
      phase: shuffledQuestions.length > 0 ? "question" : "complete",
      questionStartedAt: Date.now(),
    });
  },
  selectOption: (optionId) => {
    if (get().phase !== "question") return;
    set({ selectedOptionId: optionId });
  },
  clearSelection: () => set({ selectedOptionId: null }),
  setPhase: (phase) => set({ phase }),
  recordAnswer: (answer) =>
    set((state) => ({
      answers: [...state.answers, answer],
      phase: "feedback",
    })),
  goToNextQuestion: () => {
    const { currentIndex, questions } = get();
    const nextIndex = currentIndex + 1;

    if (nextIndex >= questions.length) {
      set({ phase: "complete", selectedOptionId: null, questionStartedAt: null });
      return;
    }

    set({
      currentIndex: nextIndex,
      selectedOptionId: null,
      phase: "question",
      questionStartedAt: Date.now(),
    });
  },
  markQuestionStarted: () => set({ questionStartedAt: Date.now() }),
  reset: () => set(initialState),
}));

export const selectCurrentQuestion = (state: QuizStoreState): QuizQuestion | null =>
  state.questions[state.currentIndex] ?? null;

export function computeSessionStats(
  answers: QuizAnswerRecord[],
  moduleId: string | null,
  moduleTitle: string | null,
): QuizSessionStats {
  const total = answers.length;
  const correct = answers.filter((a) => a.isCorrect).length;
  const averageTimeMs =
    total > 0
      ? Math.round(
          answers.reduce((sum, a) => sum + a.timeSpentMs, 0) / total,
        )
      : 0;

  return {
    total,
    correct,
    accuracy: total > 0 ? Math.round((correct / total) * 100) : 0,
    averageTimeMs,
    moduleId: moduleId ?? "",
    moduleTitle: moduleTitle ?? undefined,
  };
}
