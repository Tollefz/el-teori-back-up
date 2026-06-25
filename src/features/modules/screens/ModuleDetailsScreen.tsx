import { ScrollView, StyleSheet, View } from "react-native";
import { useRouter } from "expo-router";
import { useLocalSearchParams } from "expo-router";

import { LearningGoalCard, ModuleHeader } from "@/features/modules/components/ModuleHeader";
import { LessonList } from "@/features/modules/components/LessonList";
import { useModuleDetail } from "@/features/modules/hooks/useModules";
import { EmptyState } from "@/shared/components/feedback/EmptyState";
import { LoadingSkeleton } from "@/shared/components/feedback/LoadingSkeleton";
import { AppHeader } from "@/shared/components/layout/AppHeader";
import { Button } from "@/shared/components/ui/Button";
import { Card } from "@/shared/components/ui/Card";
import { Text } from "@/shared/components/ui/Text";

export function ModuleDetailsScreen() {
  const router = useRouter();
  const { moduleId } = useLocalSearchParams<{ moduleId: string }>();
  const { data, isLoading, isError, refetch } = useModuleDetail(moduleId ?? "");

  const goBack = () => router.back();

  const startQuiz = () => {
    if (!data) return;
    router.push({
      pathname: "/quiz/module/[moduleId]",
      params: { moduleId: data.id, title: data.title },
    });
  };

  const openLesson = (lessonId: string) => {
    router.push({
      pathname: "/lesson/[lessonId]",
      params: { lessonId },
    });
  };

  if (isLoading) {
    return (
      <View style={styles.screen}>
        <AppHeader title="Modul" onBack={goBack} />
        <View style={styles.content}>
          <LoadingSkeleton lines={8} />
        </View>
      </View>
    );
  }

  if (isError) {
    return (
      <View style={styles.screen}>
        <AppHeader title="Modul" onBack={goBack} />
        <View style={styles.content}>
          <EmptyState
            title="Kunne ikke laste modul"
            description="Sjekk nettverksforbindelsen og prøv igjen."
            actionLabel="Prøv igjen"
            onAction={() => refetch()}
          />
        </View>
      </View>
    );
  }

  if (!data) {
    return (
      <View style={styles.screen}>
        <AppHeader title="Modul" onBack={goBack} />
        <View style={styles.content}>
          <EmptyState
            title="Modul ikke funnet"
            description="Denne modulen finnes ikke eller er ikke tilgjengelig."
            actionLabel="Tilbake"
            onAction={goBack}
          />
        </View>
      </View>
    );
  }

  return (
    <View style={styles.screen}>
      <AppHeader title={data.title} onBack={goBack} />
      <ScrollView
        style={styles.flex}
        contentContainerStyle={styles.scrollContent}
      >
        <ModuleHeader module={data} />
        <LearningGoalCard module={data} />

        <Card>
          <Text variant="subtitle">Innhold</Text>
          <View className="mt-3 flex-row flex-wrap gap-6">
            <View>
              <Text variant="caption" className="text-slate-500">
                Leksjoner
              </Text>
              <Text variant="subtitle">{data.lesson_count}</Text>
            </View>
            <View>
              <Text variant="caption" className="text-slate-500">
                Spørsmål
              </Text>
              <Text variant="subtitle">{data.question_count}</Text>
            </View>
            <View>
              <Text variant="caption" className="text-slate-500">
                Vekt i eksamen
              </Text>
              <Text variant="subtitle">
                {Math.round(Number(data.exam_weight) * 100)}%
              </Text>
            </View>
          </View>
        </Card>

        <Button
          label="Start øving"
          onPress={startQuiz}
          disabled={data.question_count === 0}
        />

        <LessonList
          lessons={data.lessons}
          onLessonPress={(lesson) => openLesson(lesson.id)}
        />
      </ScrollView>
    </View>
  );
}

const styles = StyleSheet.create({
  screen: {
    flex: 1,
    backgroundColor: "#F1F5F9",
  },
  flex: {
    flex: 1,
  },
  content: {
    flex: 1,
    padding: 16,
  },
  scrollContent: {
    gap: 16,
    padding: 16,
    paddingBottom: 32,
  },
});
