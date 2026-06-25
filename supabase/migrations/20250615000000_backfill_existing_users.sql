-- Backfill profiles and daily_streaks for auth users created before schema migration.
-- Run after 20250614000000_initial_schema.sql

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
