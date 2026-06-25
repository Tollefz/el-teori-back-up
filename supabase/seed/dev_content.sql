-- Development seed content
-- Apply in Supabase SQL editor after migrations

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

  INSERT INTO public.questions (module_id, lesson_id, stem, explanation, difficulty)
  VALUES (
    mod_electricity,
    lesson_intro,
    'Hva er enheten for elektrisk spenning?',
    'Spenning måles i volt (V).',
    1
  )
  RETURNING id INTO q1;

  INSERT INTO public.question_options (question_id, label, option_text, is_correct, sort_order)
  VALUES
    (q1, 'A', 'Volt', true, 1),
    (q1, 'B', 'Ampere', false, 2),
    (q1, 'C', 'Ohm', false, 3),
    (q1, 'D', 'Watt', false, 4);
END $$;
