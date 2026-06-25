import { useCallback, useEffect, useMemo, useRef } from "react";
import { useMutation, useQuery, useQueryClient } from "@tanstack/react-query";

import { useAuthSession } from "@/features/auth/hooks/useAuth";
import {
  getOptionVisualState,
  quizService,
  resolveCorrectOptionId,
} from "@/features/quiz/services/quiz.service";
import {
  computeSessionStats,
  selectCurrentQuestion,
  useQuizStore,
} from "@/features/quiz/store/quiz.store";
import type { QuestionContextType } from "@/features/quiz/types";
import { QUERY_KEYS } from "@/shared/lib/constants";

type UseQuizSessionParams = {
  moduleId: string;
  lessonId?: string;
  moduleTitle?: string;
  contextType?: QuestionContextType;
};

export function useQuizSession({
  moduleId,
  lessonId,
  moduleTitle,
  contextType = "module_practice",
}: UseQuizSessionParams) {
  const queryClient = useQueryClient();
  const { user } = useAuthSession();
  const lessonCompletionRequested = useRef(false);

  const invalidateProgressQueries = useCallback(
    async (userId: string) => {
      await Promise.all([
        queryClient.invalidateQueries({
          queryKey: QUERY_KEYS.dashboard(userId),
        }),
        queryClient.invalidateQueries({
          queryKey: QUERY_KEYS.modules(userId),
        }),
        queryClient.invalidateQueries({
          queryKey: QUERY_KEYS.module(userId, moduleId),
        }),
        queryClient.invalidateQueries({
          queryKey: QUERY_KEYS.dailyStreak(userId),
        }),
        ...(lessonId
          ? [
              queryClient.invalidateQueries({
                queryKey: QUERY_KEYS.lesson(userId, lessonId),
              }),
            ]
          : []),
      ]);
    },
    [lessonId, moduleId, queryClient],
  );

  const questions = useQuizStore((s) => s.questions);
  const currentIndex = useQuizStore((s) => s.currentIndex);
  const selectedOptionId = useQuizStore((s) => s.selectedOptionId);
  const phase = useQuizStore((s) => s.phase);
  const answers = useQuizStore((s) => s.answers);
  const storeModuleId = useQuizStore((s) => s.moduleId);
  const storeModuleTitle = useQuizStore((s) => s.moduleTitle);
  const questionStartedAt = useQuizStore((s) => s.questionStartedAt);
  const initSession = useQuizStore((s) => s.initSession);
  const selectOption = useQuizStore((s) => s.selectOption);
  const recordAnswer = useQuizStore((s) => s.recordAnswer);
  const goToNextQuestion = useQuizStore((s) => s.goToNextQuestion);
  const reset = useQuizStore((s) => s.reset);

  const currentQuestion = useQuizStore(selectCurrentQuestion);

  const sessionStats = useMemo(
    () => computeSessionStats(answers, storeModuleId, storeModuleTitle),
    [answers, storeModuleId, storeModuleTitle],
  );

  const hasValidParams = lessonId ? !!lessonId.trim() : !!moduleId.trim();

  const sessionKey = useMemo(
    () => (lessonId ? `lesson:${lessonId}` : `module:${moduleId}`),
    [lessonId, moduleId],
  );
  const sessionInitRef = useRef<string | null>(null);

  const questionsQuery = useQuery({
    queryKey: lessonId
      ? ["quiz-questions-v3", "lesson", lessonId]
      : ["quiz-questions-v3", "module", moduleId],
    queryFn: () =>
      lessonId
        ? quizService.fetchLessonQuestions(lessonId)
        : quizService.fetchModuleQuestions(moduleId),
    enabled: hasValidParams,
  });

  useEffect(() => {
    return () => {
      sessionInitRef.current = null;
      reset();
    };
  }, [sessionKey, reset]);

  useEffect(() => {
    if (!hasValidParams || questionsQuery.isLoading || !questionsQuery.data) return;
    if (sessionInitRef.current === sessionKey) return;

    sessionInitRef.current = sessionKey;
    initSession({
      moduleId,
      lessonId,
      moduleTitle,
      questions: questionsQuery.data,
    });
  }, [
    hasValidParams,
    sessionKey,
    initSession,
    lessonId,
    moduleId,
    moduleTitle,
    questionsQuery.data,
    questionsQuery.isLoading,
  ]);

  const submitMutation = useMutation({
    mutationFn: async () => {
      if (!user?.id || !currentQuestion || !selectedOptionId || !questionStartedAt) {
        throw new Error("Kan ikke sende svar");
      }

      const timeSpentMs = Date.now() - questionStartedAt;

      const result = await quizService.submitAnswer({
        userId: user.id,
        question: currentQuestion,
        selectedOptionId,
        timeSpentMs,
        contextType: lessonId ? "lesson" : contextType,
      });

      recordAnswer({
        questionId: currentQuestion.id,
        selectedOptionId,
        isCorrect: result.isCorrect,
        timeSpentMs,
        difficulty: currentQuestion.difficulty,
      });

      return result;
    },
    onSuccess: async () => {
      if (!user?.id) return;
      await invalidateProgressQueries(user.id);
    },
  });

  const completeLessonMutation = useMutation({
    mutationFn: async () => {
      if (!user?.id || !lessonId) {
        throw new Error("Kan ikke fullføre leksjon");
      }

      return quizService.completeLessonQuiz({
        userId: user.id,
        moduleId,
        lessonId,
      });
    },
    onSuccess: async () => {
      if (!user?.id) return;
      await invalidateProgressQueries(user.id);
    },
  });

  useEffect(() => {
    if (phase !== "complete" || !lessonId || !user?.id) return;
    if (questions.length === 0 || answers.length < questions.length) return;
    if (lessonCompletionRequested.current) return;

    lessonCompletionRequested.current = true;
    completeLessonMutation.mutate();
  }, [
    answers.length,
    completeLessonMutation.mutate,
    lessonId,
    phase,
    questions.length,
    user?.id,
  ]);

  useEffect(() => {
    if (phase === "loading") {
      lessonCompletionRequested.current = false;
    }
  }, [phase]);

  const submitAnswer = useCallback(
    (options?: { onError?: (error: Error) => void }) => {
      submitMutation.mutate(undefined, {
        onError: (error) => {
          options?.onError?.(
            error instanceof Error ? error : new Error("Kunne ikke lagre svaret"),
          );
        },
      });
    },
    [submitMutation],
  );

  const retrySession = useCallback(() => {
    lessonCompletionRequested.current = false;
    sessionInitRef.current = null;
    reset();
    void questionsQuery.refetch();
  }, [questionsQuery, reset]);

  const lastAnswer = answers[answers.length - 1] ?? null;
  const correctOptionId = currentQuestion
    ? resolveCorrectOptionId(currentQuestion)
    : null;

  const getOptionState = useCallback(
    (optionId: string) =>
      getOptionVisualState({
        optionId,
        selectedOptionId,
        correctOptionId,
        phase: phase === "feedback" ? "feedback" : "question",
      }),
    [correctOptionId, phase, selectedOptionId],
  );

  const isLastQuestion = currentIndex >= questions.length - 1;

  const publicOptions = useMemo(
    () =>
      currentQuestion?.options.map(({ id, label, option_text, sort_order }) => ({
        id,
        label,
        option_text,
        sort_order,
      })) ?? [],
    [currentQuestion],
  );

  return {
    hasValidParams,
    isLoading: hasValidParams && questionsQuery.isLoading,
    isError: questionsQuery.isError,
    refetch: questionsQuery.refetch,
    questions,
    currentQuestion,
    currentIndex,
    selectedOptionId,
    phase,
    answers,
    lastAnswer,
    sessionStats,
    publicOptions,
    getOptionState,
    isLastQuestion,
    selectOption,
    submitAnswer,
    isSubmitting: submitMutation.isPending,
    goToNextQuestion,
    reset,
    retrySession,
    isCompletingLesson: completeLessonMutation.isPending,
  };
}
