import { useLocalSearchParams } from "expo-router";

import { QuizScreen } from "@/features/quiz/screens/QuizScreen";

export default function ModuleQuizRoute() {
  const { moduleId, title } = useLocalSearchParams<{
    moduleId: string;
    title?: string;
  }>();

  return (
    <QuizScreen
      moduleId={moduleId ?? ""}
      moduleTitle={title}
    />
  );
}
