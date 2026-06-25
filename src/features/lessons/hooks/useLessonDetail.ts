import { useQuery } from "@tanstack/react-query";

import { useAuthSession } from "@/features/auth/hooks/useAuth";
import { lessonsService } from "@/features/lessons/services/lessons.service";
import { QUERY_KEYS } from "@/shared/lib/constants";

export function useLessonDetail(lessonId: string) {
  const { user, isAuthenticated } = useAuthSession();
  const normalizedLessonId = lessonId.trim();
  const enabled =
    isAuthenticated && !!user?.id && normalizedLessonId !== "";

  console.log("[useLessonDetail] enabled", enabled);

  return useQuery({
    queryKey: QUERY_KEYS.lesson(user?.id ?? "", normalizedLessonId),
    queryFn: () => lessonsService.fetchDetail(normalizedLessonId),
    enabled,
  });
}
