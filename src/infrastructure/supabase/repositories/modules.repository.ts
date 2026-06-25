import type {
  DailyStreak,
  Lesson,
  LessonWithMeta,
  Module,
  ModuleDetail,
  ModuleProgress,
  ModuleProgressSnapshot,
  ModuleWithRelations,
  LearningGoal,
} from "@/infrastructure/supabase/types/database.types";
import { supabase } from "@/infrastructure/supabase/client";
import { logSupabaseQuery, throwIfSupabaseError } from "@/infrastructure/supabase/query-log";

type ModuleRow = Module & {
  learning_goals: LearningGoal | LearningGoal[] | null;
};

function unwrapRelation<T>(value: T | T[] | null): T | null {
  if (value === null) return null;
  return Array.isArray(value) ? (value[0] ?? null) : value;
}

function toProgressSnapshot(
  progress: ModuleProgress | null,
): ModuleProgressSnapshot | null {
  if (!progress) return null;

  return {
    mastery_score: progress.mastery_score,
    questions_seen: progress.questions_seen,
    questions_correct: progress.questions_correct,
    lessons_completed: progress.lessons_completed,
    total_lessons: progress.total_lessons,
    last_practiced_at: progress.last_practiced_at,
  };
}

function mapModuleRow(
  row: ModuleRow,
  progressByModule: Map<string, ModuleProgress>,
  questionCounts: Map<string, number>,
  lessonCounts: Map<string, number>,
): ModuleWithRelations {
  const learningGoal = unwrapRelation(row.learning_goals);
  const progress = progressByModule.get(row.id) ?? null;

  return {
    ...row,
    learning_goal: learningGoal,
    progress: toProgressSnapshot(progress),
    question_count: questionCounts.get(row.id) ?? 0,
    lesson_count: lessonCounts.get(row.id) ?? 0,
  };
}

async function fetchQuestionCountsByModule(): Promise<Map<string, number>> {
  const request = { is_active: true };
  const result = await supabase
    .from("questions")
    .select("module_id")
    .eq("is_active", true);

  throwIfSupabaseError("questions", "select module_id counts", request, result);

  const counts = new Map<string, number>();
  for (const row of result.data ?? []) {
    counts.set(row.module_id, (counts.get(row.module_id) ?? 0) + 1);
  }
  return counts;
}

async function fetchLessonCountsByModule(): Promise<Map<string, number>> {
  const request = { is_active: true };
  const result = await supabase
    .from("lessons")
    .select("module_id")
    .eq("is_active", true);

  throwIfSupabaseError("lessons", "select module_id counts", request, result);

  const counts = new Map<string, number>();
  for (const row of result.data ?? []) {
    counts.set(row.module_id, (counts.get(row.module_id) ?? 0) + 1);
  }
  return counts;
}

async function fetchProgressByModule(
  userId: string,
): Promise<Map<string, ModuleProgress>> {
  const request = { user_id: userId };
  const result = await supabase
    .from("module_progress")
    .select("*")
    .eq("user_id", userId);

  throwIfSupabaseError("module_progress", "select by user", request, result);

  const progressMap = new Map<string, ModuleProgress>();
  for (const row of (result.data ?? []) as ModuleProgress[]) {
    progressMap.set(row.module_id, row);
  }
  return progressMap;
}

export const modulesRepository = {
  async fetchModulesWithProgress(userId: string): Promise<ModuleWithRelations[]> {
    console.log("[modulesRepository] fetchModulesWithProgress", { userId });

    const [questionCounts, lessonCounts, progressByModule, modulesResult] =
      await Promise.all([
        fetchQuestionCountsByModule(),
        fetchLessonCountsByModule(),
        fetchProgressByModule(userId),
        supabase
          .from("modules")
          .select(
            `
              *,
              learning_goals ( id, slug, title, description, sort_order, is_active, metadata, created_at, updated_at )
            `,
          )
          .eq("is_active", true)
          .order("sort_order", { ascending: true }),
      ]);

    throwIfSupabaseError(
      "modules",
      "select with learning_goals",
      { user_id: userId, is_active: true },
      modulesResult,
    );

    return (modulesResult.data as ModuleRow[]).map((row) =>
      mapModuleRow(row, progressByModule, questionCounts, lessonCounts),
    );
  },

  async fetchModuleDetail(
    moduleId: string,
    userId: string,
  ): Promise<ModuleDetail | null> {
    console.log("[modulesRepository] fetchModuleDetail", { moduleId, userId });

    const [questionCounts, lessonCounts, progressByModule, moduleResult, lessonsResult] =
      await Promise.all([
        fetchQuestionCountsByModule(),
        fetchLessonCountsByModule(),
        fetchProgressByModule(userId),
        supabase
          .from("modules")
          .select(
            `
              *,
              learning_goals ( id, slug, title, description, sort_order, is_active, metadata, created_at, updated_at )
            `,
          )
          .eq("id", moduleId)
          .eq("is_active", true)
          .maybeSingle(),
        supabase
          .from("lessons")
          .select("*")
          .eq("module_id", moduleId)
          .eq("is_active", true)
          .order("sort_order", { ascending: true }),
      ]);

    throwIfSupabaseError(
      "modules",
      "select detail",
      { module_id: moduleId, user_id: userId },
      moduleResult,
    );
    throwIfSupabaseError(
      "lessons",
      "select by module",
      { module_id: moduleId },
      lessonsResult,
    );

    if (!moduleResult.data) return null;

    const module = mapModuleRow(
      moduleResult.data as ModuleRow,
      progressByModule,
      questionCounts,
      lessonCounts,
    );

    const lessonQuestionsRequest = {
      module_id: moduleId,
      is_active: true,
      lesson_id_not_null: true,
    };
    const lessonQuestionsResult = await supabase
      .from("questions")
      .select("lesson_id")
      .eq("module_id", moduleId)
      .eq("is_active", true)
      .not("lesson_id", "is", null);

    throwIfSupabaseError(
      "questions",
      "select lesson counts",
      lessonQuestionsRequest,
      lessonQuestionsResult,
    );

    const questionsByLesson = new Map<string, number>();
    for (const row of lessonQuestionsResult.data ?? []) {
      if (!row.lesson_id) continue;
      questionsByLesson.set(
        row.lesson_id,
        (questionsByLesson.get(row.lesson_id) ?? 0) + 1,
      );
    }

    const lessons: LessonWithMeta[] = ((lessonsResult.data ?? []) as Lesson[]).map(
      (lesson) => ({
        ...lesson,
        question_count: questionsByLesson.get(lesson.id) ?? 0,
      }),
    );

    return { ...module, lessons };
  },
};

export const streakRepository = {
  async fetchDailyStreak(userId: string): Promise<DailyStreak | null> {
    const request = { user_id: userId };
    const result = await supabase
      .from("daily_streaks")
      .select("*")
      .eq("user_id", userId)
      .maybeSingle();

    logSupabaseQuery("daily_streaks", "select by user", request, result);
    if (result.error) throw result.error;

    return result.data;
  },
};
