import { View } from "react-native";
import { useRouter } from "expo-router";

import { calculateReadinessScore } from "@/domain/readiness/readiness";
import { ReadinessRing } from "@/features/dashboard/components/ReadinessRing";
import { ModuleCard } from "@/features/modules/components/ModuleCard";
import { useModules } from "@/features/modules/hooks/useModules";
import { EmptyState } from "@/shared/components/feedback/EmptyState";
import { LoadingSkeleton } from "@/shared/components/feedback/LoadingSkeleton";
import { Screen } from "@/shared/components/layout/Screen";
import { Card } from "@/shared/components/ui/Card";
import { Text } from "@/shared/components/ui/Text";
import { getQueryErrorMessage } from "@/shared/lib/format-error";

export function ProgressScreen() {
  const router = useRouter();
  const { data, isLoading, isError, error, refetch, isRefetching } = useModules();

  if (isLoading) {
    return (
      <Screen title="Fremgang">
        <LoadingSkeleton lines={8} />
      </Screen>
    );
  }

  if (isError) {
    return (
      <Screen title="Fremgang">
        <EmptyState
          title="Kunne ikke laste fremgang"
          description={getQueryErrorMessage(
            error,
            "Sjekk nettverksforbindelsen og prøv igjen.",
          )}
          actionLabel="Prøv igjen"
          onAction={() => refetch()}
        />
      </Screen>
    );
  }

  if (!data || data.length === 0) {
    return (
      <Screen title="Fremgang">
        <EmptyState
          title="Ingen moduler ennå"
          description="Moduler vil vises her når innhold er tilgjengelig."
        />
      </Screen>
    );
  }

  const practicedModules = data.filter(
    (module) => (module.progress?.questions_seen ?? 0) > 0,
  );

  if (practicedModules.length === 0) {
    return (
      <Screen title="Fremgang">
        <EmptyState
          title="Ingen data ennå"
          description="Svar på spørsmål for å bygge opp mestringspoeng og se svake temaer."
        />
      </Screen>
    );
  }

  const readinessScore = calculateReadinessScore(data);
  const sortedModules = [...practicedModules].sort(
    (a, b) =>
      (b.progress?.mastery_score ?? 0) - (a.progress?.mastery_score ?? 0),
  );

  return (
    <Screen title="Fremgang" refreshing={isRefetching} onRefresh={refetch}>
      <View className="gap-4">
        <Card className="items-center py-6">
          <ReadinessRing score={readinessScore} />
        </Card>

        <Text variant="body" className="text-slate-500">
          {practicedModules.length} moduler øvd · sortert etter mestring
        </Text>

        <View className="gap-3">
          {sortedModules.map((module) => (
            <ModuleCard
              key={module.id}
              module={module}
              onPress={() =>
                router.push({
                  pathname: "/module/[moduleId]",
                  params: { moduleId: module.id },
                })
              }
            />
          ))}
        </View>
      </View>
    </Screen>
  );
}
