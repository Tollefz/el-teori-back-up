import { View } from "react-native";

import { DifficultyBadge } from "@/features/quiz/components/DifficultyBadge";
import { Card } from "@/shared/components/ui/Card";
import { Text } from "@/shared/components/ui/Text";

type QuestionCardProps = {
  stem: string;
  difficulty: number;
};

export function QuestionCard({ stem, difficulty }: QuestionCardProps) {
  return (
    <Card>
      <DifficultyBadge difficulty={difficulty} />
      <Text variant="subtitle" className="mt-3 leading-7">
        {stem}
      </Text>
    </Card>
  );
}
