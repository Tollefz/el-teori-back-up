import { quizRepository } from "@/infrastructure/supabase/repositories/quiz.repository";
import type {
  CompleteLessonQuizInput,
  QuestionContextType,
  QuizQuestion,
  SubmitAnswerInput,
} from "@/features/quiz/types";

export const quizService = {
  fetchModuleQuestions: (moduleId: string) =>
    quizRepository.fetchModuleQuestions(moduleId),

  fetchLessonQuestions: (lessonId: string) =>
    quizRepository.fetchLessonQuestions(lessonId),

  submitAnswer: (input: SubmitAnswerInput) => quizRepository.submitAnswer(input),

  completeLessonQuiz: (input: CompleteLessonQuizInput) =>
    quizRepository.completeLessonQuiz(input.userId, input.moduleId, input.lessonId),
};

export function resolveCorrectOptionId(question: QuizQuestion): string | null {
  return question.options.find((option) => option.is_correct)?.id ?? null;
}

export function getOptionVisualState(params: {
  optionId: string;
  selectedOptionId: string | null;
  correctOptionId: string | null;
  phase: "question" | "feedback";
}): import("@/features/quiz/types").AnswerOptionVisualState {
  const { optionId, selectedOptionId, correctOptionId, phase } = params;

  if (phase === "question") {
    return selectedOptionId === optionId ? "selected" : "default";
  }

  if (optionId === correctOptionId) return "correct";
  if (optionId === selectedOptionId && optionId !== correctOptionId) {
    return "incorrect";
  }
  return "muted";
}

export type { QuestionContextType, QuizQuestion };
