import type { LessonBefaring } from "@/features/lessons/types/lesson-befaring.types";
import type { LessonDocument } from "@/features/lessons/types/lesson-document.types";

export type Json =
  | string
  | number
  | boolean
  | null
  | { [key: string]: Json | undefined }
  | Json[];

export type Database = {
  public: {
    Tables: {
      learning_goals: {
        Row: {
          id: string;
          slug: string;
          title: string;
          description: string | null;
          sort_order: number;
          is_active: boolean;
          metadata: Json;
          created_at: string;
          updated_at: string;
        };
      };
      modules: {
        Row: {
          id: string;
          learning_goal_id: string;
          slug: string;
          title: string;
          description: string | null;
          sort_order: number;
          exam_weight: number;
          is_required: boolean;
          is_active: boolean;
          metadata: Json;
          created_at: string;
          updated_at: string;
        };
      };
      lessons: {
        Row: {
          id: string;
          module_id: string;
          slug: string;
          title: string;
          summary: string | null;
          content: string | null;
          content_document: Json | null;
          search_text: string | null;
          content_hash: string | null;
          estimated_minutes: number | null;
          sort_order: number;
          is_active: boolean;
          metadata: Json;
          created_at: string;
          updated_at: string;
        };
      };
      questions: {
        Row: {
          id: string;
          module_id: string;
          lesson_id: string | null;
          stem: string;
          explanation: string | null;
          difficulty: number;
          is_active: boolean;
          metadata: Json;
          created_at: string;
          updated_at: string;
        };
      };
      question_options: {
        Row: {
          id: string;
          question_id: string;
          label: string;
          option_text: string;
          is_correct: boolean;
          sort_order: number;
          created_at: string;
          updated_at: string;
        };
      };
      user_answers: {
        Row: {
          id: string;
          user_id: string;
          question_id: string;
          selected_option_id: string | null;
          is_correct: boolean;
          context_type: string;
          module_id: string | null;
          lesson_id: string | null;
          exam_attempt_id: string | null;
          time_spent_ms: number | null;
          answered_at: string;
          metadata: Json;
          created_at: string;
          updated_at: string;
        };
        Insert: {
          user_id: string;
          question_id: string;
          selected_option_id: string;
          is_correct: boolean;
          context_type: string;
          module_id?: string | null;
          lesson_id?: string | null;
          time_spent_ms?: number | null;
          metadata?: Json;
        };
      };
      module_progress: {
        Row: {
          id: string;
          user_id: string;
          module_id: string;
          mastery_score: number;
          questions_seen: number;
          questions_correct: number;
          lessons_completed: number;
          total_lessons: number;
          last_practiced_at: string | null;
          next_review_at: string | null;
          metadata: Json;
          created_at: string;
          updated_at: string;
        };
      };
      daily_streaks: {
        Row: {
          id: string;
          user_id: string;
          current_streak: number;
          longest_streak: number;
          last_activity_date: string | null;
          daily_goal_questions: number;
          questions_answered_today: number;
          metadata: Json;
          created_at: string;
          updated_at: string;
        };
      };
      profiles: {
        Row: {
          id: string;
          display_name: string | null;
          avatar_url: string | null;
          role: string;
          exam_target_date: string | null;
          daily_goal_questions: number;
          timezone: string;
          onboarding_completed_at: string | null;
          is_active: boolean;
          created_at: string;
          updated_at: string;
        };
      };
    };
  };
};

export type LearningGoal = Database["public"]["Tables"]["learning_goals"]["Row"];
export type Module = Database["public"]["Tables"]["modules"]["Row"];
export type Lesson = Database["public"]["Tables"]["lessons"]["Row"];
export type ModuleProgress = Database["public"]["Tables"]["module_progress"]["Row"];
export type DailyStreak = Database["public"]["Tables"]["daily_streaks"]["Row"];
export type Profile = Database["public"]["Tables"]["profiles"]["Row"];

export type ModuleProgressSnapshot = Pick<
  ModuleProgress,
  | "mastery_score"
  | "questions_seen"
  | "questions_correct"
  | "lessons_completed"
  | "total_lessons"
  | "last_practiced_at"
>;

export type ModuleWithRelations = Module & {
  learning_goal: LearningGoal | null;
  progress: ModuleProgressSnapshot | null;
  question_count: number;
  lesson_count: number;
};

export type LessonWithMeta = Lesson & {
  question_count: number;
};

export type LessonDetail = Omit<LessonWithMeta, "content_document"> & {
  module: Pick<Module, "id" | "title" | "slug">;
  key_points: string[];
  content_document: LessonDocument | null;
  befaring: LessonBefaring | null;
};

export type ModuleDetail = ModuleWithRelations & {
  lessons: LessonWithMeta[];
};

export type DashboardData = {
  readiness_score: number;
  daily_goal: {
    target: number;
    answered: number;
    streak: number;
  };
  continue_module: ModuleWithRelations | null;
  strongest_topics: ModuleWithRelations[];
  weakest_topics: ModuleWithRelations[];
};
