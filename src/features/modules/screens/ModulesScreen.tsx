import { View } from "react-native";

import { ModuleCard } from "@/features/modules/components/ModuleCard";
import { useModules } from "@/features/modules/hooks/useModules";
import { getQueryErrorMessage } from "@/shared/lib/format-error";
import { EmptyState } from "@/shared/components/feedback/EmptyState";
import { LoadingSkeleton } from "@/shared/components/feedback/LoadingSkeleton";
import { Screen } from "@/shared/components/layout/Screen";
import { Text } from "@/shared/components/ui/Text";

type ModulesScreenProps = {
  onModulePress: (moduleId: string) => void;
};

export function ModulesScreen({ onModulePress }: ModulesScreenProps) {
  const { data, isLoading, isError, error, refetch, isRefetching } = useModules();

  console.log("[Modules] data:", data);
  console.log("[Modules] error:", error);
  console.log("[Modules] state:", {
    isLoading,
    isError,
    count: data?.length ?? 0,
  });

  if (isLoading) {
    return (
      <Screen title="Moduler">
        <LoadingSkeleton lines={6} />
      </Screen>
    );
  }

  if (isError) {
    return (
      <Screen title="Moduler">
        <EmptyState
          title="Kunne ikke laste moduler"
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
      <Screen title="Moduler">
        <EmptyState
          title="Ingen moduler ennå"
          description="Moduler vil vises her når innhold er lagt til i Supabase."
        />
      </Screen>
    );
  }

  return (
    <Screen title="Moduler" refreshing={isRefetching} onRefresh={refetch}>
      <View className="gap-4">
        <Text variant="body" className="-mt-2 text-slate-500">
          {data.length} moduler · trykk for detaljer
        </Text>

        <View className="gap-3">
          {data.map((module) => (
            <ModuleCard
              key={module.id}
              module={module}
              onPress={() => onModulePress(module.id)}
            />
          ))}
        </View>
      </View>
    </Screen>
  );
}
