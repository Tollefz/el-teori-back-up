import type { Json, Lesson, LessonDetail } from "@/infrastructure/supabase/types/database.types";
import { supabase } from "@/infrastructure/supabase/client";
import { throwIfSupabaseError } from "@/infrastructure/supabase/query-log";
import {
  extractKeyTakeaways,
  parseLessonDocument,
} from "@/features/lessons/lib/parse-lesson-document";
import { parseLessonBefaring } from "@/features/lessons/lib/parse-lesson-befaring";

function parseKeyPoints(metadata: Json): string[] {
  if (!metadata || typeof metadata !== "object" || Array.isArray(metadata)) {
    return [];
  }

  const record = metadata as Record<string, unknown>;
  const objectives = Array.isArray(record.learning_objectives)
    ? record.learning_objectives.filter((item): item is string => typeof item === "string")
    : [];
  const keywords = Array.isArray(record.keywords)
    ? record.keywords.filter((item): item is string => typeof item === "string")
    : [];

  return objectives.length > 0 ? objectives : keywords;
}

export const lessonsRepository = {
  async fetchLessonDetail(lessonId: string): Promise<LessonDetail | null> {
    const request = { lesson_id: lessonId, is_active: true };
    const lessonResult = await supabase
      .from("lessons")
      .select("*")
      .eq("id", lessonId)
      .eq("is_active", true)
      .maybeSingle();

    throwIfSupabaseError("lessons", "select detail", request, lessonResult);

    if (!lessonResult.data) return null;

    const lesson = lessonResult.data as Lesson;
    const contentDocument = parseLessonDocument(lesson.content_document);
    const befaring = parseLessonBefaring(
      lesson.content_document,
      lesson.slug,
      contentDocument,
    );
    const keyPointsFromDocument = befaring
      ? befaring.takeaway
      : contentDocument
        ? extractKeyTakeaways(contentDocument)
        : [];
    console.log("[Repository] lesson found", lesson.id);

    const moduleRequest = { module_id: lesson.module_id, is_active: true };
    const moduleResult = await supabase
      .from("modules")
      .select("id, title, slug")
      .eq("id", lesson.module_id)
      .eq("is_active", true)
      .maybeSingle();

    throwIfSupabaseError("modules", "select for lesson", moduleRequest, moduleResult);

    if (!moduleResult.data) return null;

    const questionCountRequest = {
      lesson_id: lessonId,
      is_active: true,
    };
    const questionCountResult = await supabase
      .from("questions")
      .select("id", { count: "exact", head: true })
      .eq("lesson_id", lessonId)
      .eq("is_active", true);

    throwIfSupabaseError(
      "questions",
      "count by lesson",
      questionCountRequest,
      questionCountResult,
    );

    return {
      ...lesson,
      question_count: questionCountResult.count ?? 0,
      module: {
        id: moduleResult.data.id,
        title: moduleResult.data.title,
        slug: moduleResult.data.slug,
      },
      content_document: contentDocument,
      befaring,
      key_points:
        keyPointsFromDocument.length > 0
          ? keyPointsFromDocument
          : parseKeyPoints(lesson.metadata),
    };
  },
};
