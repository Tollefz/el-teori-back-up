import type { ModuleWithRelations } from "@/infrastructure/supabase/types/database.types";

const COMPLETION_THRESHOLD = 0.8;
const MIN_QUESTIONS_FOR_RANKING = 1;

export function getModuleMastery(module: ModuleWithRelations): number {
  return module.progress?.mastery_score ?? 0;
}

export function getModuleProgressPercent(module: ModuleWithRelations): number {
  return Math.round(getModuleMastery(module) * 100);
}

export function isModuleCompleted(module: ModuleWithRelations): boolean {
  const mastery = getModuleMastery(module);
  const questionsSeen = module.progress?.questions_seen ?? 0;

  if (module.lesson_count > 0) {
    const lessonsCompleted = module.progress?.lessons_completed ?? 0;
    const totalLessons = module.progress?.total_lessons || module.lesson_count;
    return (
      mastery >= COMPLETION_THRESHOLD &&
      lessonsCompleted >= totalLessons &&
      questionsSeen >= MIN_QUESTIONS_FOR_RANKING
    );
  }

  return mastery >= COMPLETION_THRESHOLD && questionsSeen >= MIN_QUESTIONS_FOR_RANKING;
}

export function calculateReadinessScore(modules: ModuleWithRelations[]): number {
  if (modules.length === 0) return 0;

  const totalWeight = modules.reduce(
    (sum, module) => sum + Number(module.exam_weight),
    0,
  );

  if (totalWeight <= 0) {
    const averageMastery =
      modules.reduce((sum, module) => sum + getModuleMastery(module), 0) /
      modules.length;
    return Math.round(averageMastery * 100);
  }

  const weightedMastery = modules.reduce(
    (sum, module) => sum + getModuleMastery(module) * Number(module.exam_weight),
    0,
  );

  let score = (weightedMastery / totalWeight) * 100;

  const requiredIncomplete = modules.filter(
    (module) => module.is_required && getModuleMastery(module) < 0.5,
  );

  if (requiredIncomplete.length > 0) {
    const penalty = Math.min(15, requiredIncomplete.length * 5);
    score = Math.max(0, score - penalty);
  }

  return Math.round(score);
}

export function getStrongestTopics(
  modules: ModuleWithRelations[],
  limit = 3,
): ModuleWithRelations[] {
  return [...modules]
    .filter(
      (module) => (module.progress?.questions_seen ?? 0) >= MIN_QUESTIONS_FOR_RANKING,
    )
    .sort((a, b) => getModuleMastery(b) - getModuleMastery(a))
    .slice(0, limit);
}

export function getWeakestTopics(
  modules: ModuleWithRelations[],
  limit = 3,
): ModuleWithRelations[] {
  const practiced = modules.filter(
    (module) => (module.progress?.questions_seen ?? 0) >= MIN_QUESTIONS_FOR_RANKING,
  );

  if (practiced.length > 0) {
    return [...practiced]
      .sort((a, b) => getModuleMastery(a) - getModuleMastery(b))
      .slice(0, limit);
  }

  return [...modules]
    .sort((a, b) => a.sort_order - b.sort_order)
    .slice(0, limit);
}

export function getContinueLearningModule(
  modules: ModuleWithRelations[],
): ModuleWithRelations | null {
  if (modules.length === 0) return null;

  const inProgress = modules
    .filter(
      (module) =>
        !isModuleCompleted(module) &&
        (module.progress?.questions_seen ?? 0) > 0,
    )
    .sort((a, b) => getModuleMastery(a) - getModuleMastery(b));

  if (inProgress.length > 0) return inProgress[0];

  const notStarted = modules
    .filter((module) => (module.progress?.questions_seen ?? 0) === 0)
    .sort((a, b) => a.sort_order - b.sort_order);

  if (notStarted.length > 0) return notStarted[0];

  return modules[0] ?? null;
}
