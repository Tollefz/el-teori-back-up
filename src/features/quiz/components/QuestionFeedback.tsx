import { View } from "react-native";
import { Ionicons } from "@expo/vector-icons";

import { Card } from "@/shared/components/ui/Card";
import { Text } from "@/shared/components/ui/Text";

type QuestionFeedbackProps = {
  isCorrect: boolean;
};

export function QuestionFeedback({ isCorrect }: QuestionFeedbackProps) {
  return (
    <Card
      className={[
        "border-2",
        isCorrect ? "border-green-200 bg-green-50" : "border-red-200 bg-red-50",
      ].join(" ")}
    >
      <View className="flex-row items-center gap-2">
        <Ionicons
          name={isCorrect ? "checkmark-circle" : "close-circle"}
          size={24}
          color={isCorrect ? "#16A34A" : "#DC2626"}
        />
        <Text
          variant="subtitle"
          className={isCorrect ? "text-green-800" : "text-red-800"}
        >
          {isCorrect ? "Riktig!" : "Feil svar"}
        </Text>
      </View>
      <Text variant="body" className="mt-2 text-slate-700">
        {isCorrect
          ? "Bra jobbet — du har kontroll på dette temaet."
          : "Les forklaringen nedenfor og prøv igjen neste gang."}
      </Text>
    </Card>
  );
}
