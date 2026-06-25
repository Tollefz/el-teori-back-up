export const APP_NAME = "El-Teori";

export const QUERY_KEYS = {
  profile: ["profile"] as const,
  dashboard: (userId: string) => ["dashboard", userId] as const,
  modules: (userId: string) => ["modules", userId] as const,
  module: (userId: string, moduleId: string) =>
    ["modules", userId, moduleId] as const,
  lesson: (userId: string, lessonId: string) =>
    ["lessons", userId, lessonId] as const,
  moduleProgress: ["module-progress"] as const,
  examAttempts: ["exam-attempts"] as const,
  dailyStreak: (userId: string) => ["daily-streak", userId] as const,
} as const;
