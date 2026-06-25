import { View } from "react-native";

import type { ModuleDetail } from "@/infrastructure/supabase/types/database.types";
import {
  getModuleProgressPercent,
  isModuleCompleted,
} from "@/domain/readiness/readiness";
import { Card } from "@/shared/components/ui/Card";
import { ProgressBar } from "@/shared/components/ui/ProgressBar";
import { Text } from "@/shared/components/ui/Text";

type ModuleHeaderProps = {
  module: ModuleDetail;
};

export function ModuleHeader({ module }: ModuleHeaderProps) {
  const progress = getModuleProgressPercent(module);
  const completed = isModuleCompleted(module);

  return (
    <Card>
      <View className="flex-row items-start justify-between gap-3">
        <View className="flex-1">
          <Text variant="title">{module.title}</Text>
          {module.description ? (
            <Text variant="body" className="mt-2 text-slate-600">
              {module.description}
            </Text>
          ) : null}
        </View>
        <View
          className={[
            "rounded-full px-3 py-1",
            completed ? "bg-green-100" : "bg-primary-100",
          ].join(" ")}
        >
          <Text
            variant="caption"
            className={completed ? "text-green-700" : "text-primary-700"}
          >
            {completed ? "Fullført" : `${progress}%`}
          </Text>
        </View>
      </View>

      <ProgressBar value={progress} className="mt-4" showLabel />

      <View className="mt-4 flex-row flex-wrap gap-4">
        <Text variant="caption" className="text-slate-500">
          {module.lesson_count} leksjoner
        </Text>
        <Text variant="caption" className="text-slate-500">
          {module.question_count} spørsmål
        </Text>
        {module.is_required ? (
          <Text variant="caption" className="text-amber-600">
            Påkrevd tema
          </Text>
        ) : null}
      </View>
    </Card>
  );
}

type LearningGoalCardProps = {
  module: ModuleDetail;
};

export function LearningGoalCard({ module }: LearningGoalCardProps) {
  const goal = module.learning_goal;

  if (!goal) return null;

  return (
    <Card>
      <Text variant="caption" className="uppercase tracking-wide text-primary-600">
        Læringsmål
      </Text>
      <Text variant="subtitle" className="mt-1">
        {goal.title}
      </Text>
      {goal.description ? (
        <Text variant="body" className="mt-2 text-slate-600">
          {goal.description}
        </Text>
      ) : null}
    </Card>
  );
}
