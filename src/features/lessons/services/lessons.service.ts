import { lessonsRepository } from "@/infrastructure/supabase/repositories/lessons.repository";

export const lessonsService = {
  fetchDetail: lessonsRepository.fetchLessonDetail,
};
