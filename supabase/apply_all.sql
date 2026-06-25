-- =============================================================================
-- El-Teori — Complete database setup for Supabase SQL Editor
-- Paste this entire file into: Supabase Dashboard → SQL Editor → Run
--
-- Execution order:
--   1. Initial schema (tables, functions, triggers, indexes, RLS, grants)
--   2. Backfill existing auth users (profiles + daily_streaks)
--   3. Development seed content (modules, lessons, sample question)
-- =============================================================================

-- =============================================================================
-- PART 1: 20250614000000_initial_schema.sql
-- Location: supabase/migrations/20250614000000_initial_schema.sql
-- =============================================================================

-- ---------------------------------------------------------------------------
-- Extensions
-- ---------------------------------------------------------------------------

CREATE EXTENSION IF NOT EXISTS "pgcrypto";

-- ---------------------------------------------------------------------------
-- Enums
-- ---------------------------------------------------------------------------

CREATE TYPE public.exam_attempt_status AS ENUM (
  'in_progress',
  'completed',
  'abandoned',
  'timed_out'
);

CREATE TYPE public.question_context_type AS ENUM (
  'lesson',
  'module_practice',
  'exam',
  'diagnostic',
  'review'
);

CREATE TYPE public.user_role AS ENUM (
  'user',
  'admin',
  'content_editor'
);

-- ---------------------------------------------------------------------------
-- Utility: updated_at trigger
-- ---------------------------------------------------------------------------

CREATE OR REPLACE FUNCTION public.set_updated_at()
RETURNS TRIGGER
LANGUAGE plpgsql
AS $$
BEGIN
  NEW.updated_at = NOW();
  RETURN NEW;
END;
$$;

-- ---------------------------------------------------------------------------
-- profiles
-- ---------------------------------------------------------------------------

CREATE TABLE public.profiles (
  id              UUID PRIMARY KEY REFERENCES auth.users (id) ON DELETE CASCADE,
  display_name    TEXT,
  avatar_url      TEXT,
  role            public.user_role NOT NULL DEFAULT 'user',
  exam_target_date DATE,
  daily_goal_questions SMALLINT NOT NULL DEFAULT 20 CHECK (daily_goal_questions > 0),
  timezone        TEXT NOT NULL DEFAULT 'Europe/Oslo',
  onboarding_completed_at TIMESTAMPTZ,
  is_active       BOOLEAN NOT NULL DEFAULT TRUE,
  created_at      TIMESTAMPTZ NOT NULL DEFAULT NOW(),
  updated_at      TIMESTAMPTZ NOT NULL DEFAULT NOW(),
  created_by      UUID REFERENCES auth.users (id) ON DELETE SET NULL,
  updated_by      UUID REFERENCES auth.users (id) ON DELETE SET NULL
);

CREATE TRIGGER profiles_set_updated_at
  BEFORE UPDATE ON public.profiles
  FOR EACH ROW
  EXECUTE FUNCTION public.set_updated_at();

CREATE OR REPLACE FUNCTION public.handle_new_user()
RETURNS TRIGGER
LANGUAGE plpgsql
SECURITY DEFINER
SET search_path = public
AS $$
BEGIN
  INSERT INTO public.profiles (id, display_name, created_by)
  VALUES (
    NEW.id,
    COALESCE(NEW.raw_user_meta_data ->> 'display_name', NEW.raw_user_meta_data ->> 'full_name'),
    NEW.id
  );
  RETURN NEW;
END;
$$;

CREATE TRIGGER on_auth_user_created
  AFTER INSERT ON auth.users
  FOR EACH ROW
  EXECUTE FUNCTION public.handle_new_user();

-- ---------------------------------------------------------------------------
-- learning_goals
-- ---------------------------------------------------------------------------

CREATE TABLE public.learning_goals (
  id              UUID PRIMARY KEY DEFAULT gen_random_uuid(),
  slug            TEXT NOT NULL,
  title           TEXT NOT NULL,
  description     TEXT,
  sort_order      INTEGER NOT NULL DEFAULT 0,
  is_active       BOOLEAN NOT NULL DEFAULT TRUE,
  metadata        JSONB NOT NULL DEFAULT '{}'::JSONB,
  created_at      TIMESTAMPTZ NOT NULL DEFAULT NOW(),
  updated_at      TIMESTAMPTZ NOT NULL DEFAULT NOW(),
  created_by      UUID REFERENCES auth.users (id) ON DELETE SET NULL,
  updated_by      UUID REFERENCES auth.users (id) ON DELETE SET NULL,
  CONSTRAINT learning_goals_slug_unique UNIQUE (slug)
);

CREATE TRIGGER learning_goals_set_updated_at
  BEFORE UPDATE ON public.learning_goals
  FOR EACH ROW
  EXECUTE FUNCTION public.set_updated_at();

-- ---------------------------------------------------------------------------
-- modules
-- ---------------------------------------------------------------------------

CREATE TABLE public.modules (
  id                UUID PRIMARY KEY DEFAULT gen_random_uuid(),
  learning_goal_id  UUID NOT NULL REFERENCES public.learning_goals (id) ON DELETE RESTRICT,
  slug              TEXT NOT NULL,
  title             TEXT NOT NULL,
  description       TEXT,
  sort_order        INTEGER NOT NULL DEFAULT 0,
  exam_weight       NUMERIC(5, 4) NOT NULL DEFAULT 0 CHECK (exam_weight >= 0 AND exam_weight <= 1),
  is_required       BOOLEAN NOT NULL DEFAULT TRUE,
  is_active         BOOLEAN NOT NULL DEFAULT TRUE,
  metadata          JSONB NOT NULL DEFAULT '{}'::JSONB,
  created_at        TIMESTAMPTZ NOT NULL DEFAULT NOW(),
  updated_at        TIMESTAMPTZ NOT NULL DEFAULT NOW(),
  created_by        UUID REFERENCES auth.users (id) ON DELETE SET NULL,
  updated_by        UUID REFERENCES auth.users (id) ON DELETE SET NULL,
  CONSTRAINT modules_learning_goal_slug_unique UNIQUE (learning_goal_id, slug)
);

CREATE TRIGGER modules_set_updated_at
  BEFORE UPDATE ON public.modules
  FOR EACH ROW
  EXECUTE FUNCTION public.set_updated_at();

-- ---------------------------------------------------------------------------
-- lessons
-- ---------------------------------------------------------------------------

CREATE TABLE public.lessons (
  id              UUID PRIMARY KEY DEFAULT gen_random_uuid(),
  module_id       UUID NOT NULL REFERENCES public.modules (id) ON DELETE RESTRICT,
  slug            TEXT NOT NULL,
  title           TEXT NOT NULL,
  summary         TEXT,
  content         TEXT,
  content_document JSONB,
  search_text     TEXT,
  content_hash    TEXT,
  estimated_minutes SMALLINT CHECK (estimated_minutes IS NULL OR estimated_minutes > 0),
  sort_order      INTEGER NOT NULL DEFAULT 0,
  is_active       BOOLEAN NOT NULL DEFAULT TRUE,
  metadata        JSONB NOT NULL DEFAULT '{}'::JSONB,
  created_at      TIMESTAMPTZ NOT NULL DEFAULT NOW(),
  updated_at      TIMESTAMPTZ NOT NULL DEFAULT NOW(),
  created_by      UUID REFERENCES auth.users (id) ON DELETE SET NULL,
  updated_by      UUID REFERENCES auth.users (id) ON DELETE SET NULL,
  CONSTRAINT lessons_module_slug_unique UNIQUE (module_id, slug)
);

CREATE TRIGGER lessons_set_updated_at
  BEFORE UPDATE ON public.lessons
  FOR EACH ROW
  EXECUTE FUNCTION public.set_updated_at();

-- ---------------------------------------------------------------------------
-- exams
-- ---------------------------------------------------------------------------

CREATE TABLE public.exams (
  id                    UUID PRIMARY KEY DEFAULT gen_random_uuid(),
  learning_goal_id      UUID REFERENCES public.learning_goals (id) ON DELETE SET NULL,
  slug                  TEXT NOT NULL,
  title                 TEXT NOT NULL,
  description           TEXT,
  question_count        INTEGER NOT NULL CHECK (question_count > 0),
  time_limit_minutes    INTEGER CHECK (time_limit_minutes IS NULL OR time_limit_minutes > 0),
  passing_score_percent NUMERIC(5, 2) NOT NULL DEFAULT 80.00
    CHECK (passing_score_percent > 0 AND passing_score_percent <= 100),
  is_diagnostic         BOOLEAN NOT NULL DEFAULT FALSE,
  is_active             BOOLEAN NOT NULL DEFAULT TRUE,
  topic_distribution    JSONB NOT NULL DEFAULT '{}'::JSONB,
  metadata              JSONB NOT NULL DEFAULT '{}'::JSONB,
  created_at            TIMESTAMPTZ NOT NULL DEFAULT NOW(),
  updated_at            TIMESTAMPTZ NOT NULL DEFAULT NOW(),
  created_by            UUID REFERENCES auth.users (id) ON DELETE SET NULL,
  updated_by            UUID REFERENCES auth.users (id) ON DELETE SET NULL,
  CONSTRAINT exams_slug_unique UNIQUE (slug)
);

CREATE TRIGGER exams_set_updated_at
  BEFORE UPDATE ON public.exams
  FOR EACH ROW
  EXECUTE FUNCTION public.set_updated_at();

-- ---------------------------------------------------------------------------
-- questions
-- ---------------------------------------------------------------------------

CREATE TABLE public.questions (
  id              UUID PRIMARY KEY DEFAULT gen_random_uuid(),
  module_id       UUID NOT NULL REFERENCES public.modules (id) ON DELETE RESTRICT,
  lesson_id       UUID REFERENCES public.lessons (id) ON DELETE SET NULL,
  stem            TEXT NOT NULL,
  explanation     TEXT,
  difficulty      SMALLINT NOT NULL DEFAULT 3 CHECK (difficulty BETWEEN 1 AND 5),
  is_active       BOOLEAN NOT NULL DEFAULT TRUE,
  metadata        JSONB NOT NULL DEFAULT '{}'::JSONB,
  created_at      TIMESTAMPTZ NOT NULL DEFAULT NOW(),
  updated_at      TIMESTAMPTZ NOT NULL DEFAULT NOW(),
  created_by      UUID REFERENCES auth.users (id) ON DELETE SET NULL,
  updated_by      UUID REFERENCES auth.users (id) ON DELETE SET NULL
);

CREATE TRIGGER questions_set_updated_at
  BEFORE UPDATE ON public.questions
  FOR EACH ROW
  EXECUTE FUNCTION public.set_updated_at();

CREATE OR REPLACE FUNCTION public.validate_question_lesson_module()
RETURNS TRIGGER
LANGUAGE plpgsql
AS $$
BEGIN
  IF NEW.lesson_id IS NOT NULL THEN
    IF NOT EXISTS (
      SELECT 1
      FROM public.lessons l
      WHERE l.id = NEW.lesson_id
        AND l.module_id = NEW.module_id
    ) THEN
      RAISE EXCEPTION 'lesson_id % does not belong to module_id %', NEW.lesson_id, NEW.module_id;
    END IF;
  END IF;
  RETURN NEW;
END;
$$;

CREATE TRIGGER questions_validate_lesson_module
  BEFORE INSERT OR UPDATE OF lesson_id, module_id ON public.questions
  FOR EACH ROW
  EXECUTE FUNCTION public.validate_question_lesson_module();

-- ---------------------------------------------------------------------------
-- question_options
-- ---------------------------------------------------------------------------

CREATE TABLE public.question_options (
  id              UUID PRIMARY KEY DEFAULT gen_random_uuid(),
  question_id     UUID NOT NULL REFERENCES public.questions (id) ON DELETE CASCADE,
  label           TEXT NOT NULL,
  option_text     TEXT NOT NULL,
  is_correct      BOOLEAN NOT NULL DEFAULT FALSE,
  sort_order      INTEGER NOT NULL DEFAULT 0,
  created_at      TIMESTAMPTZ NOT NULL DEFAULT NOW(),
  updated_at      TIMESTAMPTZ NOT NULL DEFAULT NOW(),
  created_by      UUID REFERENCES auth.users (id) ON DELETE SET NULL,
  updated_by      UUID REFERENCES auth.users (id) ON DELETE SET NULL,
  CONSTRAINT question_options_label_unique UNIQUE (question_id, label),
  CONSTRAINT question_options_label_format CHECK (label ~ '^[A-Z]$')
);

CREATE TRIGGER question_options_set_updated_at
  BEFORE UPDATE ON public.question_options
  FOR EACH ROW
  EXECUTE FUNCTION public.set_updated_at();

CREATE UNIQUE INDEX question_options_one_correct_per_question
  ON public.question_options (question_id)
  WHERE is_correct = TRUE;

-- ---------------------------------------------------------------------------
-- exam_attempts
-- ---------------------------------------------------------------------------

CREATE TABLE public.exam_attempts (
  id              UUID PRIMARY KEY DEFAULT gen_random_uuid(),
  user_id         UUID NOT NULL REFERENCES public.profiles (id) ON DELETE CASCADE,
  exam_id         UUID NOT NULL REFERENCES public.exams (id) ON DELETE RESTRICT,
  status          public.exam_attempt_status NOT NULL DEFAULT 'in_progress',
  started_at      TIMESTAMPTZ NOT NULL DEFAULT NOW(),
  completed_at    TIMESTAMPTZ,
  expires_at      TIMESTAMPTZ,
  question_ids    UUID[] NOT NULL DEFAULT '{}',
  metadata        JSONB NOT NULL DEFAULT '{}'::JSONB,
  created_at      TIMESTAMPTZ NOT NULL DEFAULT NOW(),
  updated_at      TIMESTAMPTZ NOT NULL DEFAULT NOW(),
  created_by      UUID REFERENCES auth.users (id) ON DELETE SET NULL,
  updated_by      UUID REFERENCES auth.users (id) ON DELETE SET NULL,
  CONSTRAINT exam_attempts_completed_at_consistency CHECK (
    (status = 'in_progress' AND completed_at IS NULL)
    OR (status <> 'in_progress' AND completed_at IS NOT NULL)
  )
);

CREATE TRIGGER exam_attempts_set_updated_at
  BEFORE UPDATE ON public.exam_attempts
  FOR EACH ROW
  EXECUTE FUNCTION public.set_updated_at();

-- ---------------------------------------------------------------------------
-- user_answers
-- ---------------------------------------------------------------------------

CREATE TABLE public.user_answers (
  id                  UUID PRIMARY KEY DEFAULT gen_random_uuid(),
  user_id             UUID NOT NULL REFERENCES public.profiles (id) ON DELETE CASCADE,
  question_id         UUID NOT NULL REFERENCES public.questions (id) ON DELETE RESTRICT,
  selected_option_id  UUID REFERENCES public.question_options (id) ON DELETE SET NULL,
  is_correct          BOOLEAN NOT NULL,
  context_type        public.question_context_type NOT NULL,
  module_id           UUID REFERENCES public.modules (id) ON DELETE SET NULL,
  lesson_id           UUID REFERENCES public.lessons (id) ON DELETE SET NULL,
  exam_attempt_id     UUID REFERENCES public.exam_attempts (id) ON DELETE SET NULL,
  time_spent_ms       INTEGER CHECK (time_spent_ms IS NULL OR time_spent_ms >= 0),
  answered_at         TIMESTAMPTZ NOT NULL DEFAULT NOW(),
  metadata            JSONB NOT NULL DEFAULT '{}'::JSONB,
  created_at          TIMESTAMPTZ NOT NULL DEFAULT NOW(),
  updated_at          TIMESTAMPTZ NOT NULL DEFAULT NOW(),
  created_by          UUID REFERENCES auth.users (id) ON DELETE SET NULL,
  updated_by          UUID REFERENCES auth.users (id) ON DELETE SET NULL
);

CREATE TRIGGER user_answers_set_updated_at
  BEFORE UPDATE ON public.user_answers
  FOR EACH ROW
  EXECUTE FUNCTION public.set_updated_at();

CREATE OR REPLACE FUNCTION public.validate_user_answer_option()
RETURNS TRIGGER
LANGUAGE plpgsql
AS $$
BEGIN
  IF NEW.selected_option_id IS NOT NULL THEN
    IF NOT EXISTS (
      SELECT 1
      FROM public.question_options qo
      WHERE qo.id = NEW.selected_option_id
        AND qo.question_id = NEW.question_id
    ) THEN
      RAISE EXCEPTION 'selected_option_id % does not belong to question_id %',
        NEW.selected_option_id, NEW.question_id;
    END IF;
  END IF;
  RETURN NEW;
END;
$$;

CREATE TRIGGER user_answers_validate_option
  BEFORE INSERT OR UPDATE OF selected_option_id, question_id ON public.user_answers
  FOR EACH ROW
  EXECUTE FUNCTION public.validate_user_answer_option();

-- ---------------------------------------------------------------------------
-- exam_results
-- ---------------------------------------------------------------------------

CREATE TABLE public.exam_results (
  id                  UUID PRIMARY KEY DEFAULT gen_random_uuid(),
  exam_attempt_id     UUID NOT NULL REFERENCES public.exam_attempts (id) ON DELETE CASCADE,
  user_id             UUID NOT NULL REFERENCES public.profiles (id) ON DELETE CASCADE,
  exam_id             UUID NOT NULL REFERENCES public.exams (id) ON DELETE RESTRICT,
  score_percent       NUMERIC(5, 2) NOT NULL CHECK (score_percent >= 0 AND score_percent <= 100),
  passing_score_percent NUMERIC(5, 2) NOT NULL,
  passed              BOOLEAN NOT NULL,
  total_questions     INTEGER NOT NULL CHECK (total_questions > 0),
  correct_answers     INTEGER NOT NULL CHECK (correct_answers >= 0),
  time_spent_seconds  INTEGER CHECK (time_spent_seconds IS NULL OR time_spent_seconds >= 0),
  module_breakdown    JSONB NOT NULL DEFAULT '{}'::JSONB,
  metadata            JSONB NOT NULL DEFAULT '{}'::JSONB,
  created_at          TIMESTAMPTZ NOT NULL DEFAULT NOW(),
  updated_at          TIMESTAMPTZ NOT NULL DEFAULT NOW(),
  created_by          UUID REFERENCES auth.users (id) ON DELETE SET NULL,
  updated_by          UUID REFERENCES auth.users (id) ON DELETE SET NULL,
  CONSTRAINT exam_results_attempt_unique UNIQUE (exam_attempt_id),
  CONSTRAINT exam_results_correct_lte_total CHECK (correct_answers <= total_questions)
);

CREATE TRIGGER exam_results_set_updated_at
  BEFORE UPDATE ON public.exam_results
  FOR EACH ROW
  EXECUTE FUNCTION public.set_updated_at();

-- ---------------------------------------------------------------------------
-- module_progress
-- ---------------------------------------------------------------------------

CREATE TABLE public.module_progress (
  id                  UUID PRIMARY KEY DEFAULT gen_random_uuid(),
  user_id             UUID NOT NULL REFERENCES public.profiles (id) ON DELETE CASCADE,
  module_id           UUID NOT NULL REFERENCES public.modules (id) ON DELETE CASCADE,
  mastery_score       NUMERIC(5, 4) NOT NULL DEFAULT 0 CHECK (mastery_score >= 0 AND mastery_score <= 1),
  questions_seen      INTEGER NOT NULL DEFAULT 0 CHECK (questions_seen >= 0),
  questions_correct   INTEGER NOT NULL DEFAULT 0 CHECK (questions_correct >= 0),
  lessons_completed   INTEGER NOT NULL DEFAULT 0 CHECK (lessons_completed >= 0),
  total_lessons       INTEGER NOT NULL DEFAULT 0 CHECK (total_lessons >= 0),
  last_practiced_at   TIMESTAMPTZ,
  next_review_at      TIMESTAMPTZ,
  metadata            JSONB NOT NULL DEFAULT '{}'::JSONB,
  created_at          TIMESTAMPTZ NOT NULL DEFAULT NOW(),
  updated_at          TIMESTAMPTZ NOT NULL DEFAULT NOW(),
  created_by          UUID REFERENCES auth.users (id) ON DELETE SET NULL,
  updated_by          UUID REFERENCES auth.users (id) ON DELETE SET NULL,
  CONSTRAINT module_progress_user_module_unique UNIQUE (user_id, module_id),
  CONSTRAINT module_progress_correct_lte_seen CHECK (questions_correct <= questions_seen),
  CONSTRAINT module_progress_completed_lte_total CHECK (lessons_completed <= total_lessons)
);

CREATE TRIGGER module_progress_set_updated_at
  BEFORE UPDATE ON public.module_progress
  FOR EACH ROW
  EXECUTE FUNCTION public.set_updated_at();

-- ---------------------------------------------------------------------------
-- daily_streaks
-- ---------------------------------------------------------------------------

CREATE TABLE public.daily_streaks (
  id                  UUID PRIMARY KEY DEFAULT gen_random_uuid(),
  user_id             UUID NOT NULL REFERENCES public.profiles (id) ON DELETE CASCADE,
  current_streak      INTEGER NOT NULL DEFAULT 0 CHECK (current_streak >= 0),
  longest_streak      INTEGER NOT NULL DEFAULT 0 CHECK (longest_streak >= 0),
  last_activity_date  DATE,
  daily_goal_questions SMALLINT NOT NULL DEFAULT 20 CHECK (daily_goal_questions > 0),
  questions_answered_today INTEGER NOT NULL DEFAULT 0 CHECK (questions_answered_today >= 0),
  metadata            JSONB NOT NULL DEFAULT '{}'::JSONB,
  created_at          TIMESTAMPTZ NOT NULL DEFAULT NOW(),
  updated_at          TIMESTAMPTZ NOT NULL DEFAULT NOW(),
  created_by          UUID REFERENCES auth.users (id) ON DELETE SET NULL,
  updated_by          UUID REFERENCES auth.users (id) ON DELETE SET NULL,
  CONSTRAINT daily_streaks_user_unique UNIQUE (user_id),
  CONSTRAINT daily_streaks_longest_gte_current CHECK (longest_streak >= current_streak)
);

CREATE TRIGGER daily_streaks_set_updated_at
  BEFORE UPDATE ON public.daily_streaks
  FOR EACH ROW
  EXECUTE FUNCTION public.set_updated_at();

CREATE OR REPLACE FUNCTION public.handle_new_profile_streak()
RETURNS TRIGGER
LANGUAGE plpgsql
SECURITY DEFINER
SET search_path = public
AS $$
BEGIN
  INSERT INTO public.daily_streaks (user_id, daily_goal_questions, created_by)
  VALUES (NEW.id, NEW.daily_goal_questions, NEW.id);
  RETURN NEW;
END;
$$;

CREATE TRIGGER on_profile_created_streak
  AFTER INSERT ON public.profiles
  FOR EACH ROW
  EXECUTE FUNCTION public.handle_new_profile_streak();

-- ---------------------------------------------------------------------------
-- Helper: admin check for content management RLS
-- ---------------------------------------------------------------------------

CREATE OR REPLACE FUNCTION public.is_admin()
RETURNS BOOLEAN
LANGUAGE sql
STABLE
SECURITY DEFINER
SET search_path = public
AS $$
  SELECT EXISTS (
    SELECT 1
    FROM public.profiles p
    WHERE p.id = auth.uid()
      AND p.role IN ('admin', 'content_editor')
  );
$$;

-- ---------------------------------------------------------------------------
-- Indexes
-- ---------------------------------------------------------------------------

CREATE INDEX idx_profiles_role ON public.profiles (role);
CREATE INDEX idx_profiles_exam_target_date ON public.profiles (exam_target_date);
CREATE INDEX idx_learning_goals_active_sort ON public.learning_goals (is_active, sort_order);
CREATE INDEX idx_modules_learning_goal ON public.modules (learning_goal_id);
CREATE INDEX idx_modules_active_sort ON public.modules (learning_goal_id, is_active, sort_order);
CREATE INDEX idx_lessons_module ON public.lessons (module_id);
CREATE INDEX idx_lessons_active_sort ON public.lessons (module_id, is_active, sort_order);
CREATE INDEX idx_lessons_content_document ON public.lessons USING GIN (content_document);
CREATE INDEX idx_lessons_search_text ON public.lessons USING GIN (to_tsvector('simple', coalesce(search_text, '')));
CREATE INDEX idx_exams_learning_goal ON public.exams (learning_goal_id);
CREATE INDEX idx_exams_active ON public.exams (is_active) WHERE is_active = TRUE;
CREATE INDEX idx_questions_module ON public.questions (module_id);
CREATE INDEX idx_questions_lesson ON public.questions (lesson_id) WHERE lesson_id IS NOT NULL;
CREATE INDEX idx_questions_active_module ON public.questions (module_id, is_active) WHERE is_active = TRUE;
CREATE INDEX idx_questions_difficulty ON public.questions (difficulty);
CREATE INDEX idx_question_options_question ON public.question_options (question_id, sort_order);
CREATE INDEX idx_user_answers_user_answered_at ON public.user_answers (user_id, answered_at DESC);
CREATE INDEX idx_user_answers_user_question ON public.user_answers (user_id, question_id);
CREATE INDEX idx_user_answers_module ON public.user_answers (user_id, module_id) WHERE module_id IS NOT NULL;
CREATE INDEX idx_user_answers_exam_attempt ON public.user_answers (exam_attempt_id) WHERE exam_attempt_id IS NOT NULL;
CREATE INDEX idx_user_answers_context ON public.user_answers (user_id, context_type, answered_at DESC);
CREATE INDEX idx_module_progress_user_mastery ON public.module_progress (user_id, mastery_score ASC);
CREATE INDEX idx_module_progress_module ON public.module_progress (module_id);
CREATE INDEX idx_module_progress_next_review ON public.module_progress (user_id, next_review_at) WHERE next_review_at IS NOT NULL;
CREATE INDEX idx_exam_attempts_user_started ON public.exam_attempts (user_id, started_at DESC);
CREATE INDEX idx_exam_attempts_user_status ON public.exam_attempts (user_id, status);
CREATE INDEX idx_exam_attempts_exam ON public.exam_attempts (exam_id);
CREATE INDEX idx_exam_results_user_created ON public.exam_results (user_id, created_at DESC);
CREATE INDEX idx_exam_results_exam ON public.exam_results (exam_id);
CREATE INDEX idx_exam_results_passed ON public.exam_results (user_id, passed, created_at DESC);
CREATE INDEX idx_daily_streaks_last_activity ON public.daily_streaks (last_activity_date DESC);
CREATE INDEX idx_questions_metadata ON public.questions USING GIN (metadata);
CREATE INDEX idx_exam_results_module_breakdown ON public.exam_results USING GIN (module_breakdown);

-- ---------------------------------------------------------------------------
-- Row Level Security
-- ---------------------------------------------------------------------------

ALTER TABLE public.profiles ENABLE ROW LEVEL SECURITY;
ALTER TABLE public.learning_goals ENABLE ROW LEVEL SECURITY;
ALTER TABLE public.modules ENABLE ROW LEVEL SECURITY;
ALTER TABLE public.lessons ENABLE ROW LEVEL SECURITY;
ALTER TABLE public.exams ENABLE ROW LEVEL SECURITY;
ALTER TABLE public.questions ENABLE ROW LEVEL SECURITY;
ALTER TABLE public.question_options ENABLE ROW LEVEL SECURITY;
ALTER TABLE public.user_answers ENABLE ROW LEVEL SECURITY;
ALTER TABLE public.module_progress ENABLE ROW LEVEL SECURITY;
ALTER TABLE public.exam_attempts ENABLE ROW LEVEL SECURITY;
ALTER TABLE public.exam_results ENABLE ROW LEVEL SECURITY;
ALTER TABLE public.daily_streaks ENABLE ROW LEVEL SECURITY;

CREATE POLICY "profiles_select_own"
  ON public.profiles FOR SELECT TO authenticated
  USING (id = auth.uid() OR public.is_admin());

CREATE POLICY "profiles_update_own"
  ON public.profiles FOR UPDATE TO authenticated
  USING (id = auth.uid()) WITH CHECK (id = auth.uid());

CREATE POLICY "profiles_admin_insert"
  ON public.profiles FOR INSERT TO authenticated
  WITH CHECK (id = auth.uid() OR public.is_admin());

CREATE POLICY "profiles_admin_delete"
  ON public.profiles FOR DELETE TO authenticated
  USING (id = auth.uid() OR public.is_admin());

CREATE POLICY "learning_goals_select_active"
  ON public.learning_goals FOR SELECT TO authenticated
  USING (is_active = TRUE OR public.is_admin());

CREATE POLICY "learning_goals_admin_write"
  ON public.learning_goals FOR ALL TO authenticated
  USING (public.is_admin()) WITH CHECK (public.is_admin());

CREATE POLICY "modules_select_active"
  ON public.modules FOR SELECT TO authenticated
  USING (is_active = TRUE OR public.is_admin());

CREATE POLICY "modules_admin_write"
  ON public.modules FOR ALL TO authenticated
  USING (public.is_admin()) WITH CHECK (public.is_admin());

CREATE POLICY "lessons_select_active"
  ON public.lessons FOR SELECT TO authenticated
  USING (is_active = TRUE OR public.is_admin());

CREATE POLICY "lessons_admin_write"
  ON public.lessons FOR ALL TO authenticated
  USING (public.is_admin()) WITH CHECK (public.is_admin());

CREATE POLICY "exams_select_active"
  ON public.exams FOR SELECT TO authenticated
  USING (is_active = TRUE OR public.is_admin());

CREATE POLICY "exams_admin_write"
  ON public.exams FOR ALL TO authenticated
  USING (public.is_admin()) WITH CHECK (public.is_admin());

CREATE POLICY "questions_select_active"
  ON public.questions FOR SELECT TO authenticated
  USING (is_active = TRUE OR public.is_admin());

CREATE POLICY "questions_admin_write"
  ON public.questions FOR ALL TO authenticated
  USING (public.is_admin()) WITH CHECK (public.is_admin());

CREATE POLICY "question_options_select_authenticated"
  ON public.question_options FOR SELECT TO authenticated
  USING (
    EXISTS (
      SELECT 1 FROM public.questions q
      WHERE q.id = question_id AND (q.is_active = TRUE OR public.is_admin())
    )
  );

CREATE POLICY "question_options_admin_write"
  ON public.question_options FOR ALL TO authenticated
  USING (public.is_admin()) WITH CHECK (public.is_admin());

CREATE POLICY "user_answers_select_own"
  ON public.user_answers FOR SELECT TO authenticated
  USING (user_id = auth.uid() OR public.is_admin());

CREATE POLICY "user_answers_insert_own"
  ON public.user_answers FOR INSERT TO authenticated
  WITH CHECK (user_id = auth.uid());

CREATE POLICY "user_answers_update_own"
  ON public.user_answers FOR UPDATE TO authenticated
  USING (user_id = auth.uid()) WITH CHECK (user_id = auth.uid());

CREATE POLICY "user_answers_delete_own"
  ON public.user_answers FOR DELETE TO authenticated
  USING (user_id = auth.uid() OR public.is_admin());

CREATE POLICY "module_progress_select_own"
  ON public.module_progress FOR SELECT TO authenticated
  USING (user_id = auth.uid() OR public.is_admin());

CREATE POLICY "module_progress_insert_own"
  ON public.module_progress FOR INSERT TO authenticated
  WITH CHECK (user_id = auth.uid());

CREATE POLICY "module_progress_update_own"
  ON public.module_progress FOR UPDATE TO authenticated
  USING (user_id = auth.uid()) WITH CHECK (user_id = auth.uid());

CREATE POLICY "module_progress_delete_own"
  ON public.module_progress FOR DELETE TO authenticated
  USING (user_id = auth.uid() OR public.is_admin());

CREATE POLICY "exam_attempts_select_own"
  ON public.exam_attempts FOR SELECT TO authenticated
  USING (user_id = auth.uid() OR public.is_admin());

CREATE POLICY "exam_attempts_insert_own"
  ON public.exam_attempts FOR INSERT TO authenticated
  WITH CHECK (user_id = auth.uid());

CREATE POLICY "exam_attempts_update_own"
  ON public.exam_attempts FOR UPDATE TO authenticated
  USING (user_id = auth.uid()) WITH CHECK (user_id = auth.uid());

CREATE POLICY "exam_attempts_delete_own"
  ON public.exam_attempts FOR DELETE TO authenticated
  USING (user_id = auth.uid() OR public.is_admin());

CREATE POLICY "exam_results_select_own"
  ON public.exam_results FOR SELECT TO authenticated
  USING (user_id = auth.uid() OR public.is_admin());

CREATE POLICY "exam_results_insert_own"
  ON public.exam_results FOR INSERT TO authenticated
  WITH CHECK (user_id = auth.uid());

CREATE POLICY "exam_results_update_own"
  ON public.exam_results FOR UPDATE TO authenticated
  USING (user_id = auth.uid()) WITH CHECK (user_id = auth.uid());

CREATE POLICY "exam_results_delete_admin"
  ON public.exam_results FOR DELETE TO authenticated
  USING (public.is_admin());

CREATE POLICY "daily_streaks_select_own"
  ON public.daily_streaks FOR SELECT TO authenticated
  USING (user_id = auth.uid() OR public.is_admin());

CREATE POLICY "daily_streaks_insert_own"
  ON public.daily_streaks FOR INSERT TO authenticated
  WITH CHECK (user_id = auth.uid());

CREATE POLICY "daily_streaks_update_own"
  ON public.daily_streaks FOR UPDATE TO authenticated
  USING (user_id = auth.uid()) WITH CHECK (user_id = auth.uid());

-- ---------------------------------------------------------------------------
-- Grants
-- ---------------------------------------------------------------------------

GRANT USAGE ON SCHEMA public TO anon, authenticated, service_role;
GRANT ALL ON ALL TABLES IN SCHEMA public TO service_role;
GRANT ALL ON ALL SEQUENCES IN SCHEMA public TO service_role;
GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA public TO authenticated;
GRANT SELECT ON ALL TABLES IN SCHEMA public TO anon;
GRANT USAGE ON ALL SEQUENCES IN SCHEMA public TO authenticated;

-- =============================================================================
-- PART 2: 20250615000000_backfill_existing_users.sql
-- Location: supabase/migrations/20250615000000_backfill_existing_users.sql
-- =============================================================================

INSERT INTO public.profiles (id, display_name, created_by)
SELECT
  u.id,
  COALESCE(
    u.raw_user_meta_data ->> 'display_name',
    u.raw_user_meta_data ->> 'full_name'
  ),
  u.id
FROM auth.users u
LEFT JOIN public.profiles p ON p.id = u.id
WHERE p.id IS NULL;

INSERT INTO public.daily_streaks (user_id, daily_goal_questions, created_by)
SELECT
  p.id,
  p.daily_goal_questions,
  p.id
FROM public.profiles p
LEFT JOIN public.daily_streaks ds ON ds.user_id = p.id
WHERE ds.user_id IS NULL;

-- =============================================================================
-- PART 3: dev_content.sql
-- Location: supabase/seed/dev_content.sql
-- =============================================================================

DO $$
DECLARE
  goal_id UUID;
  mod_electricity UUID;
  mod_safety UUID;
  lesson_intro UUID;
  q1 UUID;
BEGIN
  INSERT INTO public.learning_goals (slug, title, description, sort_order)
  VALUES (
    'teoriprove-elektriker',
    'Teoriprøve elektriker',
    'Forberedelse til norsk teoriprøve for elektrikerfaget',
    1
  )
  ON CONFLICT (slug) DO UPDATE SET title = EXCLUDED.title
  RETURNING id INTO goal_id;

  IF goal_id IS NULL THEN
    SELECT id INTO goal_id FROM public.learning_goals WHERE slug = 'teoriprove-elektriker';
  END IF;

  INSERT INTO public.modules (learning_goal_id, slug, title, description, sort_order, exam_weight, is_required)
  VALUES
    (goal_id, 'grunnleggende-elektrisitet', 'Grunnleggende elektrisitet', 'Ohms lov, effekt, spenning og strøm', 1, 0.2000, true),
    (goal_id, 'sikkerhet', 'Sikkerhet', 'Sikkerhetsrutiner og risikovurdering', 2, 0.2500, true),
    (goal_id, 'fel-forskrifter', 'FEL og forskrifter', 'Forskrift om elektriske lavspenningsanlegg', 3, 0.2500, true),
    (goal_id, 'maleteknikk', 'Måleteknikk', 'Måleinstrumenter og målinger', 4, 0.1500, true),
    (goal_id, 'installasjon', 'Installasjon', 'Installasjonsteori og dokumentasjon', 5, 0.1500, false)
  ON CONFLICT (learning_goal_id, slug) DO NOTHING;

  SELECT id INTO mod_electricity FROM public.modules WHERE slug = 'grunnleggende-elektrisitet';
  SELECT id INTO mod_safety FROM public.modules WHERE slug = 'sikkerhet';

  INSERT INTO public.lessons (module_id, slug, title, summary, sort_order, estimated_minutes)
  VALUES
    (mod_electricity, 'intro', 'Introduksjon', 'Grunnleggende begreper', 1, 5),
    (mod_electricity, 'ohms-lov', 'Ohms lov', 'Spenning, strøm og motstand', 2, 10),
    (mod_safety, 'ppe', 'Personlig verneutstyr', 'Sikker bruk av PPE', 1, 8)
  ON CONFLICT (module_id, slug) DO NOTHING;

  SELECT id INTO lesson_intro FROM public.lessons
  WHERE module_id = mod_electricity AND slug = 'intro';

  SELECT id INTO q1 FROM public.questions
  WHERE module_id = mod_electricity
    AND lesson_id = lesson_intro
    AND stem = 'Hva er enheten for elektrisk spenning?';

  IF q1 IS NULL THEN
    INSERT INTO public.questions (module_id, lesson_id, stem, explanation, difficulty)
    VALUES (
      mod_electricity,
      lesson_intro,
      'Hva er enheten for elektrisk spenning?',
      'Spenning måles i volt (V).',
      1
    )
    RETURNING id INTO q1;
  END IF;

  IF q1 IS NOT NULL THEN
    INSERT INTO public.question_options (question_id, label, option_text, is_correct, sort_order)
    VALUES
      (q1, 'A', 'Volt', true, 1),
      (q1, 'B', 'Ampere', false, 2),
      (q1, 'C', 'Ohm', false, 3),
      (q1, 'D', 'Watt', false, 4)
    ON CONFLICT (question_id, label) DO NOTHING;
  END IF;
END $$;

-- =============================================================================
-- PHASE 1 MVP — run AFTER apply_all.sql (required for quiz import)
-- =============================================================================
-- apply_all.sql only seeds 3 legacy dev lessons (intro, ohms-lov, ppe).
-- Phase 1 needs 25 lessons before phase1_questions.sql can run.
--
-- Option A (recommended): run combined seed in SQL Editor:
--   supabase/seed/apply_phase1.sql
--
-- Option B: run in order:
--   1. supabase/seed/phase1_lessons_content.sql
--   2. supabase/seed/phase1_questions.sql
--
-- Regenerate apply_phase1.sql: node scripts/build_apply_phase1.mjs
--
-- Verify lessons:
--   SELECT m.slug AS module_slug, l.slug AS lesson_slug
--   FROM lessons l JOIN modules m ON m.id = l.module_id
--   WHERE m.slug IN ('grunnleggende-elektrisitet','sikkerhet','fel-forskrifter','maleteknikk','installasjon')
--   ORDER BY m.sort_order, l.sort_order;
-- Expected: 25 rows

-- =============================================================================
-- VERIFICATION — run after apply_all.sql completes
-- =============================================================================

SELECT 'profiles' AS table_name, COUNT(*) AS row_count FROM public.profiles
UNION ALL SELECT 'learning_goals', COUNT(*) FROM public.learning_goals
UNION ALL SELECT 'modules', COUNT(*) FROM public.modules
UNION ALL SELECT 'lessons', COUNT(*) FROM public.lessons
UNION ALL SELECT 'questions', COUNT(*) FROM public.questions
UNION ALL SELECT 'question_options', COUNT(*) FROM public.question_options
UNION ALL SELECT 'module_progress', COUNT(*) FROM public.module_progress
UNION ALL SELECT 'daily_streaks', COUNT(*) FROM public.daily_streaks
UNION ALL SELECT 'user_answers', COUNT(*) FROM public.user_answers
UNION ALL SELECT 'exams', COUNT(*) FROM public.exams
UNION ALL SELECT 'exam_attempts', COUNT(*) FROM public.exam_attempts
UNION ALL SELECT 'exam_results', COUNT(*) FROM public.exam_results
ORDER BY table_name;
