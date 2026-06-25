import { View } from "react-native";
import { useRouter } from "expo-router";

import type { ModuleWithRelations } from "@/infrastructure/supabase/types/database.types";
import { getModuleProgressPercent } from "@/domain/readiness/readiness";
import { Button } from "@/shared/components/ui/Button";
import { Card } from "@/shared/components/ui/Card";
import { Text } from "@/shared/components/ui/Text";

type ContinueLearningCardProps = {
  module: ModuleWithRelations | null;
};

export function ContinueLearningCard({ module }: ContinueLearningCardProps) {
  const router = useRouter();

  if (!module) {
    return (
      <Card>
        <Text variant="subtitle">Fortsett læringen</Text>
        <Text variant="body" className="mt-2 text-slate-500">
          Ingen moduler tilgjengelig ennå.
        </Text>
      </Card>
    );
  }

  const progress = getModuleProgressPercent(module);

  return (
    <Card>
      <Text variant="subtitle">Fortsett læringen</Text>
      <Text variant="body" className="mt-2 font-semibold text-slate-900">
        {module.title}
      </Text>
      <Text variant="caption" className="mt-1 text-slate-500">
        {progress}% mestret · {module.question_count} spørsmål
      </Text>
      <View className="mt-4">
        <Button
          label="Fortsett"
          onPress={() =>
            router.push({
              pathname: "/quiz/module/[moduleId]",
              params: { moduleId: module.id, title: module.title },
            })
          }
        />
      </View>
    </Card>
  );
}
