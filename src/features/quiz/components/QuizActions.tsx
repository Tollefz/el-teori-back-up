import { View } from "react-native";

import { Button } from "@/shared/components/ui/Button";

type QuizActionsProps = {
  phase: "question" | "feedback";
  canSubmit: boolean;
  isSubmitting: boolean;
  isLastQuestion: boolean;
  onSubmit: () => void;
  onNext: () => void;
};

export function QuizActions({
  phase,
  canSubmit,
  isSubmitting,
  isLastQuestion,
  onSubmit,
  onNext,
}: QuizActionsProps) {
  return (
    <View className="gap-3">
      {phase === "question" ? (
        <Button
          label="Svar"
          onPress={onSubmit}
          disabled={!canSubmit}
          loading={isSubmitting}
        />
      ) : (
        <Button
          label={isLastQuestion ? "Se resultater" : "Neste spørsmål"}
          onPress={onNext}
        />
      )}
    </View>
  );
}
