import { Pressable, View } from "react-native";

import type { ModuleWithRelations } from "@/infrastructure/supabase/types/database.types";
import {
  getModuleProgressPercent,
  isModuleCompleted,
} from "@/domain/readiness/readiness";
import { Card } from "@/shared/components/ui/Card";
import { ProgressBar } from "@/shared/components/ui/ProgressBar";
import { Text } from "@/shared/components/ui/Text";

type ModuleCardProps = {
  module: ModuleWithRelations;
  onPress: () => void;
};

function CompletionBadge({ completed }: { completed: boolean }) {
  return (
    <View
      className={[
        "rounded-full px-2.5 py-1",
        completed ? "bg-green-100" : "bg-slate-100",
      ].join(" ")}
    >
      <Text
        variant="caption"
        className={completed ? "text-green-700" : "text-slate-600"}
      >
        {completed ? "Fullført" : "Pågår"}
      </Text>
    </View>
  );
}

export function ModuleCard({ module, onPress }: ModuleCardProps) {
  const progress = getModuleProgressPercent(module);
  const completed = isModuleCompleted(module);

  return (
    <Pressable onPress={onPress}>
      <Card>
        <View className="flex-row items-start justify-between gap-3">
          <View className="flex-1">
            <Text variant="subtitle">{module.title}</Text>
            {module.description ? (
              <Text variant="body" className="mt-1 text-slate-500" numberOfLines={2}>
                {module.description}
              </Text>
            ) : null}
          </View>
          <CompletionBadge completed={completed} />
        </View>

        <View className="mt-4">
          <View className="mb-1 flex-row items-center justify-between">
            <Text variant="caption" className="text-slate-500">
              Fremgang
            </Text>
            <Text variant="caption" className="font-semibold text-slate-700">
              {progress}%
            </Text>
          </View>
          <ProgressBar value={progress} />
        </View>

        <View className="mt-3 flex-row gap-4">
          <Text variant="caption" className="text-slate-500">
            {module.lesson_count} leksjoner
          </Text>
          <Text variant="caption" className="text-slate-500">
            {module.question_count} spørsmål
          </Text>
        </View>
      </Card>
    </Pressable>
  );
}
