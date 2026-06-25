import { useLocalSearchParams } from "expo-router";

import { QuizScreen } from "@/features/quiz/screens/QuizScreen";

export default function LessonQuizRoute() {
  const { lessonId, moduleId, title } = useLocalSearchParams<{
    lessonId: string;
    moduleId: string;
    title?: string;
  }>();

  return (
    <QuizScreen
      moduleId={moduleId ?? ""}
      lessonId={lessonId}
      moduleTitle={title}
    />
  );
}
