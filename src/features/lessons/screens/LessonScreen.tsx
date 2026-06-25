import { ScrollView, StyleSheet, View } from "react-native";
import { useRouter } from "expo-router";

import { LessonBefaringView } from "@/features/lessons/components/LessonBefaringView";
import { LessonDocumentView } from "@/features/lessons/components/LessonDocumentView";
import { useLessonDetail } from "@/features/lessons/hooks/useLessonDetail";
import { EmptyState } from "@/shared/components/feedback/EmptyState";
import { LoadingSkeleton } from "@/shared/components/feedback/LoadingSkeleton";
import { AppHeader } from "@/shared/components/layout/AppHeader";
import { Button } from "@/shared/components/ui/Button";
import { Card } from "@/shared/components/ui/Card";
import { Text } from "@/shared/components/ui/Text";
import { getQueryErrorMessage } from "@/shared/lib/format-error";

type LessonScreenProps = {
  lessonId: string;
};

export function LessonScreen({ lessonId }: LessonScreenProps) {
  const router = useRouter();
  const normalizedLessonId = lessonId.trim();
  const { data, isPending, isFetching, isError, error, refetch } =
    useLessonDetail(normalizedLessonId);

  const goBack = () => router.back();

  const startQuiz = () => {
    if (!data) return;
    router.push({
      pathname: "/quiz/lesson/[lessonId]",
      params: {
        lessonId: data.id,
        moduleId: data.module.id,
        title: data.title,
      },
    });
  };

  if (!normalizedLessonId || isPending || isFetching) {
    return (
      <View style={styles.screen}>
        <AppHeader title="Leksjon" onBack={goBack} />
        <View style={styles.content}>
          <LoadingSkeleton lines={10} />
        </View>
      </View>
    );
  }

  if (isError) {
    return (
      <View style={styles.screen}>
        <AppHeader title="Leksjon" onBack={goBack} />
        <View style={styles.content}>
          <EmptyState
            title="Kunne ikke laste leksjon"
            description={getQueryErrorMessage(
              error,
              "Sjekk nettverksforbindelsen og prøv igjen.",
            )}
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
        <AppHeader title="Leksjon" onBack={goBack} />
        <View style={styles.content}>
          <EmptyState
            title="Leksjon ikke funnet"
            description="Denne leksjonen finnes ikke eller er ikke tilgjengelig."
            actionLabel="Tilbake"
            onAction={goBack}
          />
        </View>
      </View>
    );
  }

  const befaring = data.befaring;
  const legacyDocument = data.content_document;
  const oppdragCount = befaring?.cases.length ?? 0;
  const quizLabel =
    data.question_count > 0
      ? oppdragCount > 0
        ? `Test det på befaringen · ${data.question_count} spørsmål`
        : `Start quiz (${data.question_count} spørsmål)`
      : "Quiz kommer snart";

  return (
    <View style={styles.screen}>
      <AppHeader title={data.title} onBack={goBack} />
      <ScrollView
        style={styles.flex}
        contentContainerStyle={styles.scrollContent}
      >
        <Card className="border-slate-200 bg-slate-50 p-5">
          <Text variant="caption" className="uppercase tracking-wide text-slate-500">
            {data.module.title}
          </Text>
          <Text variant="title" className="mt-2 text-slate-900">
            {data.title}
          </Text>
          <Text variant="caption" className="mt-3 text-slate-500">
            {data.estimated_minutes ? `~${data.estimated_minutes} min` : null}
            {data.estimated_minutes && oppdragCount > 0 ? " · " : null}
            {oppdragCount > 0 ? `${oppdragCount} oppdrag` : null}
          </Text>
        </Card>

        {befaring ? (
          <LessonBefaringView befaring={befaring} />
        ) : legacyDocument ? (
          <LessonDocumentView document={legacyDocument} />
        ) : (
          <>
            {data.key_points.length > 0 ? (
              <Card>
                <Text variant="subtitle">Nøkkelpunkter</Text>
                <View className="mt-3 gap-2">
                  {data.key_points.map((point) => (
                    <View key={point} className="flex-row gap-2">
                      <Text variant="body" className="text-primary-600">
                        •
                      </Text>
                      <Text variant="body" className="flex-1 text-slate-700">
                        {point}
                      </Text>
                    </View>
                  ))}
                </View>
              </Card>
            ) : null}

            <Card>
              <Text variant="subtitle">Teori</Text>
              {data.content ? (
                <Text variant="body" className="mt-2 text-slate-700">
                  {data.content}
                </Text>
              ) : (
                <Text variant="body" className="mt-2 text-slate-500">
                  Teoriinnhold for denne leksjonen er under utarbeidelse.
                </Text>
              )}
            </Card>
          </>
        )}

        {befaring && data.question_count > 0 ? (
          <Text variant="body" className="text-center leading-6 text-slate-600">
            Du har gått gjennom {oppdragCount} oppdrag sammen med montøren. Klar for
            befaringstesten?
          </Text>
        ) : null}

        <Button
          label={quizLabel}
          onPress={startQuiz}
          disabled={data.question_count === 0}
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
    gap: 20,
    padding: 16,
    paddingBottom: 40,
  },
});
