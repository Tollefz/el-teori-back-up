import { View } from "react-native";

import type { MicroLesson } from "@/features/quiz/types";
import { stripSimpleMarkdown } from "@/features/quiz/utils/parse-micro-lesson";
import { Card } from "@/shared/components/ui/Card";
import { Text } from "@/shared/components/ui/Text";

type MicroLessonPanelProps = {
  microLesson: MicroLesson;
  selectedOptionText?: string | null;
};

type SectionProps = {
  title: string;
  content: string;
  accent?: "default" | "rule" | "theory";
};

function Section({ title, content, accent = "default" }: SectionProps) {
  if (!content.trim()) return null;

  const cardClass =
    accent === "rule"
      ? "border-amber-200 bg-amber-50"
      : accent === "theory"
        ? "border-slate-200 bg-slate-50"
        : "border-slate-100 bg-white";

  return (
    <Card className={cardClass}>
      <Text variant="label" className="text-slate-800">
        {title}
      </Text>
      <Text variant="body" className="mt-2 leading-6 text-slate-700">
        {stripSimpleMarkdown(content)}
      </Text>
    </Card>
  );
}

export function MicroLessonPanel({
  microLesson,
  selectedOptionText,
}: MicroLessonPanelProps) {
  return (
    <View className="gap-3">
      <Card className="border-green-200 bg-green-50">
        <Text variant="label" className="text-green-900">
          Riktig svar
        </Text>
        <Text variant="subtitle" className="mt-1 text-green-950">
          {stripSimpleMarkdown(microLesson.correctAnswer)}
        </Text>
      </Card>

      <Section title="Hvorfor riktig svar er riktig" content={microLesson.whyCorrect} />

      <Section title="Hva konseptet betyr" content={microLesson.concept} />

      <Section title="Praktisk eksempel fra elektrikerfaget" content={microLesson.practical} />

      <Section title="Typisk eksamensfelle" content={microLesson.examTrap} />

      {microLesson.wrongOptions.length > 0 ? (
        <Card className="border-slate-100 bg-white">
          <Text variant="label" className="text-slate-800">
            Hvorfor de andre svarene er feil
          </Text>
          <View className="mt-3 gap-3">
            {microLesson.wrongOptions.map((item) => {
              const isSelected =
                !!selectedOptionText &&
                selectedOptionText.trim() === item.optionText.trim();

              return (
                <View
                  key={item.optionText}
                  className={[
                    "rounded-lg border px-3 py-2",
                    isSelected
                      ? "border-red-300 bg-red-50"
                      : "border-slate-100 bg-slate-50",
                  ].join(" ")}
                >
                  <Text
                    variant="body"
                    className={
                      isSelected
                        ? "font-semibold text-red-900"
                        : "font-medium text-slate-800"
                    }
                  >
                    {stripSimpleMarkdown(item.optionText)}
                    {isSelected ? " (ditt svar)" : ""}
                  </Text>
                  <Text variant="body" className="mt-1 leading-6 text-slate-700">
                    {stripSimpleMarkdown(item.reason)}
                  </Text>
                </View>
              );
            })}
          </View>
        </Card>
      ) : null}

      <Section title="Huskeregel" accent="rule" content={microLesson.rule} />

      <Section
        title="Teorikobling"
        accent="theory"
        content={[
          microLesson.theory.lessonTitle,
          microLesson.theory.lessonSlug
            ? `Leksjon: ${microLesson.theory.lessonSlug}`
            : "",
          microLesson.theory.theoryRef
            ? `Utvidet teori: ${microLesson.theory.theoryRef}`
            : "",
          microLesson.theory.competenceRef
            ? `Kompetansemål: ${microLesson.theory.competenceRef}`
            : "",
        ]
          .filter(Boolean)
          .join("\n")}
      />
    </View>
  );
}
