import { useEffect, useState } from "react";
import { ScrollView, StyleSheet, View } from "react-native";
import { useRouter } from "expo-router";

import {
  AnswerOptionList,
  QuizExplanation,
  QuestionCard,
  QuestionFeedback,
  QuizActions,
  QuizProgressHeader,
  SessionSummary,
} from "@/features/quiz/components";
import { useQuizSession } from "@/features/quiz/hooks/useQuizSession";
import { AppHeader } from "@/shared/components/layout/AppHeader";
import { EmptyState } from "@/shared/components/feedback/EmptyState";
import { LoadingSkeleton } from "@/shared/components/feedback/LoadingSkeleton";
import { Text } from "@/shared/components/ui/Text";

type QuizScreenProps = {
  moduleId: string;
  lessonId?: string;
  moduleTitle?: string;
};

export function QuizScreen({ moduleId, lessonId, moduleTitle }: QuizScreenProps) {
  const router = useRouter();
  const [submitError, setSubmitError] = useState<string | null>(null);

  const quiz = useQuizSession({ moduleId, lessonId, moduleTitle });

  useEffect(() => {
    return () => {
      quiz.reset();
    };
  }, [quiz.reset]);

  const handleSubmit = () => {
    setSubmitError(null);
    quiz.submitAnswer({
      onError: (error) => setSubmitError(error.message),
    });
  };

  const handleComplete = () => {
    quiz.reset();
    router.back();
  };

  const headerTitle =
    quiz.phase === "complete"
      ? "Resultater"
      : moduleTitle ?? "Øving";

  const headerBackLabel = quiz.phase === "complete" ? "Tilbake" : "Avslutt";

  if (!quiz.hasValidParams) {
    return (
      <View style={styles.screen}>
        <AppHeader title="Øving" onBack={handleComplete} />
        <View style={styles.content}>
          <EmptyState
            title="Ugyldig quiz-lenke"
            description="Modulen eller leksjonen mangler. Gå tilbake og prøv igjen."
            actionLabel="Tilbake"
            onAction={handleComplete}
          />
        </View>
      </View>
    );
  }

  if (quiz.isLoading || quiz.phase === "loading") {
    return (
      <View style={styles.screen}>
        <AppHeader title="Øving" onBack={handleComplete} backLabel="Avslutt" />
        <View style={styles.content}>
          <LoadingSkeleton lines={8} />
        </View>
      </View>
    );
  }

  if (quiz.isError) {
    return (
      <View style={styles.screen}>
        <AppHeader title="Øving" onBack={handleComplete} backLabel="Avslutt" />
        <View style={styles.content}>
          <EmptyState
            title="Kunne ikke laste spørsmål"
            description="Sjekk nettverksforbindelsen og prøv igjen."
            actionLabel="Prøv igjen"
            onAction={() => quiz.refetch()}
          />
        </View>
      </View>
    );
  }

  if (quiz.questions.length === 0 || quiz.phase === "complete") {
    return (
      <View style={styles.screen}>
        <AppHeader
          title={headerTitle}
          onBack={handleComplete}
          backLabel={headerBackLabel}
        />
        <ScrollView
          style={styles.flex}
          contentContainerStyle={styles.scrollContent}
        >
          {quiz.questions.length === 0 ? (
            <EmptyState
              title="Ingen spørsmål"
              description="Denne modulen har ingen spørsmål ennå."
              actionLabel="Tilbake"
              onAction={handleComplete}
            />
          ) : (
            <SessionSummary
              stats={quiz.sessionStats}
              onDone={handleComplete}
              onRetry={quiz.retrySession}
            />
          )}
        </ScrollView>
      </View>
    );
  }

  if (!quiz.currentQuestion) {
    return (
      <View style={styles.screen}>
        <AppHeader
          title={headerTitle}
          onBack={handleComplete}
          backLabel="Avslutt"
        />
        <View style={styles.content}>
          <EmptyState
            title="Kunne ikke vise spørsmål"
            description="Spørsmålet kunne ikke lastes. Prøv igjen eller gå tilbake."
            actionLabel="Tilbake"
            onAction={handleComplete}
          />
        </View>
      </View>
    );
  }

  const showFeedback = quiz.phase === "feedback";

  const selectedOptionText =
    quiz.selectedOptionId && quiz.currentQuestion
      ? (quiz.currentQuestion.options.find((o) => o.id === quiz.selectedOptionId)
          ?.option_text ?? null)
      : null;

  return (
    <View style={styles.screen}>
      <AppHeader
        title={headerTitle}
        onBack={handleComplete}
        backLabel="Avslutt"
      />
      <ScrollView
        style={styles.flex}
        contentContainerStyle={[styles.scrollContent, styles.questionContent]}
        keyboardShouldPersistTaps="handled"
      >
        <QuizProgressHeader
          currentIndex={quiz.currentIndex}
          total={quiz.questions.length}
          title={moduleTitle}
        />

        <QuestionCard
          stem={quiz.currentQuestion.stem}
          difficulty={quiz.currentQuestion.difficulty}
        />

        <AnswerOptionList
          options={quiz.publicOptions}
          getOptionState={quiz.getOptionState}
          disabled={showFeedback || quiz.isSubmitting}
          onSelect={quiz.selectOption}
        />

        {submitError ? (
          <Text variant="body" className="text-red-600">
            {submitError}
          </Text>
        ) : null}

        {showFeedback && quiz.lastAnswer ? (
          <>
            <QuestionFeedback isCorrect={quiz.lastAnswer.isCorrect} />
            <QuizExplanation
              microLesson={quiz.currentQuestion.microLesson}
              explanation={quiz.currentQuestion.explanation}
              selectedOptionText={selectedOptionText}
            />
          </>
        ) : null}

        <QuizActions
          phase={showFeedback ? "feedback" : "question"}
          canSubmit={!!quiz.selectedOptionId}
          isSubmitting={quiz.isSubmitting}
          isLastQuestion={quiz.isLastQuestion}
          onSubmit={handleSubmit}
          onNext={quiz.goToNextQuestion}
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
    padding: 16,
  },
  questionContent: {
    gap: 16,
    paddingBottom: 32,
  },
});
