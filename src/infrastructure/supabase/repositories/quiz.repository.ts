import { supabase } from "@/infrastructure/supabase/client";
import { logSupabaseQuery, throwIfSupabaseError } from "@/infrastructure/supabase/query-log";
import { logMicroLessonDiagnosis } from "@/features/quiz/utils/log-micro-lesson-diagnosis";
import {
  parseMicroLesson,
  resolveMicroLesson,
} from "@/features/quiz/utils/parse-micro-lesson";
import type {
  DailyStreak,
  ModuleProgress,
} from "@/infrastructure/supabase/types/database.types";
import type {
  QuestionContextType,
  QuizQuestion,
  SubmitAnswerInput,
} from "@/features/quiz/types";

type QuestionRow = {
  id: string;
  module_id: string;
  lesson_id: string | null;
  stem: string;
  explanation: string | null;
  difficulty: number;
  metadata: Record<string, unknown> | null;
  question_options: Array<{
    id: string;
    label: string;
    option_text: string;
    is_correct: boolean;
    sort_order: number;
  }>;
};

function mapQuestion(row: QuestionRow): QuizQuestion {
  const metadata =
    row.metadata && typeof row.metadata === "object" && !Array.isArray(row.metadata)
      ? (row.metadata as Record<string, unknown>)
      : null;

  const microLesson = resolveMicroLesson(metadata, row.explanation);

  let microLessonSource: "metadata" | "explanation_text" | "none" = "none";
  if (microLesson) {
    microLessonSource = parseMicroLesson(metadata) ? "metadata" : "explanation_text";
  }

  logMicroLessonDiagnosis({
    id: row.id,
    explanation: row.explanation,
    metadata,
    microLessonSource,
  });

  return {
    id: row.id,
    module_id: row.module_id,
    lesson_id: row.lesson_id,
    stem: row.stem,
    explanation: row.explanation,
    difficulty: row.difficulty,
    options: [...row.question_options].sort((a, b) => a.sort_order - b.sort_order),
    microLesson,
  };
}

export const quizRepository = {
  async fetchModuleQuestions(moduleId: string): Promise<QuizQuestion[]> {
    const request = { module_id: moduleId, is_active: true };
    const result = await supabase
      .from("questions")
      .select(
        `
          id,
          module_id,
          lesson_id,
          stem,
          explanation,
          difficulty,
          metadata,
          question_options ( id, label, option_text, is_correct, sort_order )
        `,
      )
      .eq("module_id", moduleId)
      .eq("is_active", true)
      .order("difficulty", { ascending: true });

    throwIfSupabaseError("questions", "select with options by module", request, result);

    return ((result.data ?? []) as QuestionRow[])
      .filter((row) => row.question_options.length > 0)
      .map(mapQuestion);
  },

  async fetchLessonQuestions(lessonId: string): Promise<QuizQuestion[]> {
    const request = { lesson_id: lessonId, is_active: true };
    const result = await supabase
      .from("questions")
      .select(
        `
          id,
          module_id,
          lesson_id,
          stem,
          explanation,
          difficulty,
          metadata,
          question_options ( id, label, option_text, is_correct, sort_order )
        `,
      )
      .eq("lesson_id", lessonId)
      .eq("is_active", true)
      .order("difficulty", { ascending: true });

    throwIfSupabaseError("questions", "select with options by lesson", request, result);

    return ((result.data ?? []) as QuestionRow[])
      .filter((row) => row.question_options.length > 0)
      .map(mapQuestion);
  },

  async submitAnswer(input: SubmitAnswerInput): Promise<{ isCorrect: boolean }> {
    const selectedOption = input.question.options.find(
      (option) => option.id === input.selectedOptionId,
    );

    if (!selectedOption) {
      throw new Error("Ugyldig svaralternativ");
    }

    const isCorrect = selectedOption.is_correct;

    const answerRequest = {
      user_id: input.userId,
      question_id: input.question.id,
      context_type: input.contextType,
    };
    const answerResult = await supabase.from("user_answers").insert({
      user_id: input.userId,
      question_id: input.question.id,
      selected_option_id: input.selectedOptionId,
      is_correct: isCorrect,
      context_type: input.contextType,
      module_id: input.question.module_id,
      lesson_id: input.question.lesson_id,
      time_spent_ms: input.timeSpentMs,
      metadata: { difficulty: input.question.difficulty },
    });

    throwIfSupabaseError("user_answers", "insert", answerRequest, answerResult);

    await Promise.all([
      quizRepository.upsertModuleProgress(
        input.userId,
        input.question.module_id,
        isCorrect,
      ),
      quizRepository.incrementDailyStreak(input.userId),
    ]);

    return { isCorrect };
  },

  async upsertModuleProgress(
    userId: string,
    moduleId: string,
    isCorrect: boolean,
  ): Promise<void> {
    const progressRequest = { user_id: userId, module_id: moduleId };
    const [progressResult, lessonCountResult] = await Promise.all([
      supabase
        .from("module_progress")
        .select("*")
        .eq("user_id", userId)
        .eq("module_id", moduleId)
        .maybeSingle(),
      supabase
        .from("lessons")
        .select("id", { count: "exact", head: true })
        .eq("module_id", moduleId)
        .eq("is_active", true),
    ]);

    throwIfSupabaseError(
      "module_progress",
      "select for upsert",
      progressRequest,
      progressResult,
    );
    throwIfSupabaseError(
      "lessons",
      "count for upsert",
      { module_id: moduleId },
      lessonCountResult,
    );

    const progress = progressResult.data as ModuleProgress | null;
    const lessonCount = lessonCountResult.count;
    const questionsSeen = (progress?.questions_seen ?? 0) + 1;
    const questionsCorrect = (progress?.questions_correct ?? 0) + (isCorrect ? 1 : 0);
    const rawMastery = questionsCorrect / questionsSeen;
    const masteryScore = Math.max(progress?.mastery_score ?? 0, rawMastery);
    const now = new Date().toISOString();

    const payload = {
      user_id: userId,
      module_id: moduleId,
      questions_seen: questionsSeen,
      questions_correct: questionsCorrect,
      mastery_score: masteryScore,
      lessons_completed: progress?.lessons_completed ?? 0,
      total_lessons: lessonCount ?? progress?.total_lessons ?? 0,
      last_practiced_at: now,
      updated_at: now,
    };

    const upsertResult = await supabase
      .from("module_progress")
      .upsert(payload, { onConflict: "user_id,module_id" });

    throwIfSupabaseError("module_progress", "upsert", progressRequest, upsertResult);
  },

  async completeLessonQuiz(
    userId: string,
    moduleId: string,
    lessonId: string,
  ): Promise<{ lessonsCompleted: number; alreadyCompleted: boolean }> {
    const progressRequest = { user_id: userId, module_id: moduleId };
    const [progressResult, lessonCountResult] = await Promise.all([
      supabase
        .from("module_progress")
        .select("*")
        .eq("user_id", userId)
        .eq("module_id", moduleId)
        .maybeSingle(),
      supabase
        .from("lessons")
        .select("id", { count: "exact", head: true })
        .eq("module_id", moduleId)
        .eq("is_active", true),
    ]);

    throwIfSupabaseError(
      "module_progress",
      "select for lesson completion",
      progressRequest,
      progressResult,
    );
    throwIfSupabaseError(
      "lessons",
      "count for lesson completion",
      { module_id: moduleId },
      lessonCountResult,
    );

    const progress = progressResult.data as ModuleProgress | null;
    const lessonCount = lessonCountResult.count ?? 0;
    const metadata =
      progress?.metadata && typeof progress.metadata === "object"
        ? (progress.metadata as Record<string, unknown>)
        : {};
    const completedLessonIds = Array.isArray(metadata.completed_lesson_ids)
      ? (metadata.completed_lesson_ids as string[])
      : [];

    if (completedLessonIds.includes(lessonId)) {
      return {
        lessonsCompleted: progress?.lessons_completed ?? 0,
        alreadyCompleted: true,
      };
    }

    const nextCompletedIds = [...completedLessonIds, lessonId];
    const lessonsCompleted = Math.min(
      (progress?.lessons_completed ?? 0) + 1,
      lessonCount,
    );
    const now = new Date().toISOString();

    if (progress) {
      const updateResult = await supabase
        .from("module_progress")
        .update({
          lessons_completed: lessonsCompleted,
          total_lessons: lessonCount,
          last_practiced_at: progress.last_practiced_at ?? now,
          metadata: {
            ...metadata,
            completed_lesson_ids: nextCompletedIds,
          },
          updated_at: now,
        })
        .eq("user_id", userId)
        .eq("module_id", moduleId);

      throwIfSupabaseError(
        "module_progress",
        "update lesson completion",
        progressRequest,
        updateResult,
      );
    } else {
      const insertResult = await supabase.from("module_progress").insert({
        user_id: userId,
        module_id: moduleId,
        questions_seen: 0,
        questions_correct: 0,
        mastery_score: 0,
        lessons_completed: lessonsCompleted,
        total_lessons: lessonCount,
        last_practiced_at: now,
        metadata: {
          completed_lesson_ids: nextCompletedIds,
        },
        updated_at: now,
      });

      throwIfSupabaseError(
        "module_progress",
        "insert lesson completion",
        progressRequest,
        insertResult,
      );
    }

    return { lessonsCompleted, alreadyCompleted: false };
  },

  async incrementDailyStreak(userId: string): Promise<void> {
    const streakRequest = { user_id: userId };
    const streakResult = await supabase
      .from("daily_streaks")
      .select("*")
      .eq("user_id", userId)
      .maybeSingle();

    logSupabaseQuery("daily_streaks", "select for upsert", streakRequest, streakResult);
    if (streakResult.error) throw streakResult.error;

    const streak = streakResult.data;

    const today = new Date().toISOString().slice(0, 10);
    const current = streak as DailyStreak | null;
    const lastActivity = current?.last_activity_date;
    const answeredToday = (current?.questions_answered_today ?? 0) + 1;

    let currentStreak = current?.current_streak ?? 0;
    let longestStreak = current?.longest_streak ?? 0;

    if (lastActivity !== today) {
      const yesterday = new Date();
      yesterday.setDate(yesterday.getDate() - 1);
      const yesterdayStr = yesterday.toISOString().slice(0, 10);

      currentStreak = lastActivity === yesterdayStr ? currentStreak + 1 : 1;
      longestStreak = Math.max(longestStreak, currentStreak);
    }

    const upsertResult = await supabase.from("daily_streaks").upsert(
      {
        user_id: userId,
        questions_answered_today: lastActivity === today ? answeredToday : 1,
        current_streak: currentStreak,
        longest_streak: longestStreak,
        last_activity_date: today,
        daily_goal_questions: current?.daily_goal_questions ?? 20,
        updated_at: new Date().toISOString(),
      },
      { onConflict: "user_id" },
    );

    throwIfSupabaseError("daily_streaks", "upsert", streakRequest, upsertResult);
  },
};

export type { QuestionContextType };
