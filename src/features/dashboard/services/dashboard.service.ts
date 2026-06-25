import {
  calculateReadinessScore,
  getContinueLearningModule,
  getStrongestTopics,
  getWeakestTopics,
} from "@/domain/readiness/readiness";
import {
  modulesRepository,
  streakRepository,
} from "@/infrastructure/supabase/repositories/modules.repository";
import type { DashboardData } from "@/infrastructure/supabase/types/database.types";

export const dashboardService = {
  async fetchDashboard(userId: string): Promise<DashboardData> {
    const [modules, streak] = await Promise.all([
      modulesRepository.fetchModulesWithProgress(userId),
      streakRepository.fetchDailyStreak(userId),
    ]);

    return {
      readiness_score: calculateReadinessScore(modules),
      daily_goal: {
        target: streak?.daily_goal_questions ?? 20,
        answered: streak?.questions_answered_today ?? 0,
        streak: streak?.current_streak ?? 0,
      },
      continue_module: getContinueLearningModule(modules),
      strongest_topics: getStrongestTopics(modules),
      weakest_topics: getWeakestTopics(modules),
    };
  },
};
