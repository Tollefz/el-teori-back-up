import { Pressable, View } from "react-native";
import { useRouter } from "expo-router";

import type { ModuleWithRelations } from "@/infrastructure/supabase/types/database.types";
import { getModuleProgressPercent } from "@/domain/readiness/readiness";
import { Card } from "@/shared/components/ui/Card";
import { ProgressBar } from "@/shared/components/ui/ProgressBar";
import { Text } from "@/shared/components/ui/Text";

type TopicListProps = {
  title: string;
  modules: ModuleWithRelations[];
  emptyMessage: string;
  variant: "strong" | "weak";
};

export function TopicList({
  title,
  modules,
  emptyMessage,
  variant,
}: TopicListProps) {
  const router = useRouter();

  return (
    <Card>
      <Text variant="subtitle">{title}</Text>
      {modules.length === 0 ? (
        <Text variant="body" className="mt-3 text-slate-500">
          {emptyMessage}
        </Text>
      ) : (
        <View className="mt-3 gap-3">
          {modules.map((module) => {
            const progress = getModuleProgressPercent(module);

            return (
              <Pressable
                key={module.id}
                onPress={() =>
                  router.push({
                    pathname: "/module/[moduleId]",
                    params: { moduleId: module.id },
                  })
                }
                className="rounded-xl border border-slate-100 bg-slate-50 p-3 active:bg-slate-100"
              >
                <View className="flex-row items-center justify-between">
                  <Text variant="label" className="flex-1 pr-2">
                    {module.title}
                  </Text>
                  <Text
                    variant="caption"
                    className={
                      variant === "strong" ? "text-green-600" : "text-amber-600"
                    }
                  >
                    {progress}%
                  </Text>
                </View>
                <ProgressBar value={progress} className="mt-2" />
              </Pressable>
            );
          })}
        </View>
      )}
    </Card>
  );
}
