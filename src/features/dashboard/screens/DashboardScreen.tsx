import { View } from "react-native";

import { ContinueLearningCard } from "@/features/dashboard/components/ContinueLearningCard";
import { DailyGoalCard } from "@/features/dashboard/components/DailyGoalCard";
import { ReadinessRing } from "@/features/dashboard/components/ReadinessRing";
import { TopicList } from "@/features/dashboard/components/TopicList";
import { useDashboard } from "@/features/dashboard/hooks/useDashboard";
import { getQueryErrorMessage } from "@/shared/lib/format-error";
import { EmptyState } from "@/shared/components/feedback/EmptyState";
import { LoadingSkeleton } from "@/shared/components/feedback/LoadingSkeleton";
import { Screen } from "@/shared/components/layout/Screen";
import { Card } from "@/shared/components/ui/Card";
import { Text } from "@/shared/components/ui/Text";

export function DashboardScreen() {
  const { data, isLoading, isError, error, refetch, isRefetching } = useDashboard();

  if (isLoading) {
    return (
      <Screen title="El-Teori">
        <LoadingSkeleton lines={6} />
      </Screen>
    );
  }

  if (isError || !data) {
    return (
      <Screen title="El-Teori">
        <EmptyState
          title="Kunne ikke laste dashboard"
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

  return (
    <Screen
      title="El-Teori"
      refreshing={isRefetching}
      onRefresh={refetch}
    >
      <View className="gap-4">
        <Card className="items-center py-6">
          <ReadinessRing score={data.readiness_score} />
        </Card>

        <ContinueLearningCard module={data.continue_module} />

        <DailyGoalCard
          target={data.daily_goal.target}
          answered={data.daily_goal.answered}
          streak={data.daily_goal.streak}
        />

        <TopicList
          title="Sterkeste temaer"
          modules={data.strongest_topics}
          emptyMessage="Svar på spørsmål for å se dine sterkeste temaer."
          variant="strong"
        />

        <TopicList
          title="Svakeste temaer"
          modules={data.weakest_topics}
          emptyMessage="Start å øve for å identifisere svake temaer."
          variant="weak"
        />
      </View>
    </Screen>
  );
}
