import { useLocalSearchParams } from "expo-router";

import { LessonScreen } from "@/features/lessons/screens/LessonScreen";
import { normalizeRouteParam } from "@/shared/lib/route-params";

export default function LessonRoute() {
  const { lessonId } = useLocalSearchParams<{ lessonId?: string | string[] }>();

  return <LessonScreen lessonId={normalizeRouteParam(lessonId)} />;
}
