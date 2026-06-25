import { View } from "react-native";

import type { MicroLesson } from "@/features/quiz/types";
import { MicroLessonPanel } from "@/features/quiz/components/MicroLessonPanel";
import { ExplanationPanel } from "@/features/quiz/components/ExplanationPanel";
import { Text } from "@/shared/components/ui/Text";

type QuizExplanationProps = {
  microLesson: MicroLesson | null;
  explanation: string | null;
  selectedOptionText?: string | null;
};

export function QuizExplanation({
  microLesson,
  explanation,
  selectedOptionText,
}: QuizExplanationProps) {
  if (microLesson) {
    return (
      <View className="gap-2">
        <Text variant="label" className="text-primary-800">
          Mikroleksjon
        </Text>
        <MicroLessonPanel
          microLesson={microLesson}
          selectedOptionText={selectedOptionText}
        />
      </View>
    );
  }

  return <ExplanationPanel explanation={explanation} />;
}
