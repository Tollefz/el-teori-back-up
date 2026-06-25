import { StyleSheet, View } from "react-native";

import { Card } from "@/shared/components/ui/Card";
import { Text } from "@/shared/components/ui/Text";

import type { LessonAssignment, LessonBefaring } from "../types/lesson-befaring.types";

type LessonBefaringViewProps = {
  befaring: LessonBefaring;
};

function VoiceLabel({ children }: { children: string }) {
  return (
    <Text variant="caption" className="mb-2 font-semibold uppercase tracking-wide text-slate-500">
      {children}
    </Text>
  );
}

function SituationBlock({ text }: { text: string }) {
  return (
    <View style={styles.situationBox}>
      <VoiceLabel>Situasjon</VoiceLabel>
      <Text variant="body" className="text-slate-800">
        {text}
      </Text>
    </View>
  );
}

function WrongThoughtBlock({ text }: { text: string }) {
  return (
    <View className="mt-5">
      <VoiceLabel>Mange tror</VoiceLabel>
      <Text variant="body" className="italic text-slate-500">
        {text}
      </Text>
    </View>
  );
}

function LearnerPromptBlock({ text }: { text: string }) {
  return (
    <View style={styles.learnerPromptBox} className="mt-5">
      <VoiceLabel>Tenk et øyeblikk</VoiceLabel>
      <Text variant="body" className="leading-6 text-slate-800">
        {text}
      </Text>
    </View>
  );
}

function MontorBlock({ text }: { text: string }) {
  return (
    <View style={styles.montorBox} className="mt-5">
      <VoiceLabel>Montøren forklarer</VoiceLabel>
      <Text variant="body" className="leading-6 text-slate-800">
        {text}
      </Text>
    </View>
  );
}

function ExamTrapBlock({ title, text }: { title: string; text: string }) {
  return (
    <View style={styles.examTrapBox} className="mt-5">
      <VoiceLabel>På prøven</VoiceLabel>
      <Text variant="subtitle" className="text-amber-950">
        ⚠️ {title}
      </Text>
      <Text variant="body" className="mt-2 leading-6 text-amber-950">
        {text}
      </Text>
    </View>
  );
}

function OppdragCard({
  index,
  total,
  assignment,
}: {
  index: number;
  total: number;
  assignment: LessonAssignment;
}) {
  const isCompact = assignment.compact === true;

  return (
    <Card style={styles.oppdragCard} className="border-slate-300 bg-white p-5">
      <View className="mb-4 flex-row items-center justify-between">
        <Text variant="subtitle" className="text-slate-900">
          Oppdrag {index + 1}
        </Text>
        {assignment.tag ? (
          <Text variant="caption" className="text-slate-500">
            {assignment.tag}
          </Text>
        ) : null}
      </View>

      <SituationBlock text={assignment.situation} />

      {!isCompact && assignment.wrong_thought ? (
        <WrongThoughtBlock text={assignment.wrong_thought} />
      ) : null}

      {assignment.learner_prompt ? (
        <LearnerPromptBlock text={assignment.learner_prompt} />
      ) : null}

      <MontorBlock text={assignment.montor_says} />

      {assignment.exam_trap ? (
        <ExamTrapBlock title={assignment.exam_trap.title} text={assignment.exam_trap.text} />
      ) : null}

      {index < total - 1 ? (
        <Text variant="caption" className="mt-6 text-center text-slate-400">
          Neste oppdrag ↓
        </Text>
      ) : null}
    </Card>
  );
}

function TakeawayBlock({ items }: { items: string[] }) {
  return (
    <View style={styles.takeawayBox}>
      <VoiceLabel>Ta med deg</VoiceLabel>
      <View className="mt-1 gap-3">
        {items.map((item) => (
          <View key={item} className="flex-row gap-2">
            <Text variant="body" className="text-emerald-700">
              •
            </Text>
            <Text variant="body" className="flex-1 leading-6 text-emerald-950">
              {item}
            </Text>
          </View>
        ))}
      </View>
    </View>
  );
}

export function LessonBefaringView({ befaring }: LessonBefaringViewProps) {
  return (
    <View style={styles.container}>
      {befaring.hook ? (
        <View style={styles.hookBox}>
          <Text variant="body" className="leading-6 text-slate-700">
            📞 {befaring.hook}
          </Text>
        </View>
      ) : null}

      {befaring.cases.map((assignment, index) => (
        <OppdragCard
          key={`${assignment.tag ?? "case"}-${index}`}
          index={index}
          total={befaring.cases.length}
          assignment={assignment}
        />
      ))}

      <TakeawayBlock items={befaring.takeaway} />
    </View>
  );
}

const styles = StyleSheet.create({
  container: {
    gap: 20,
  },
  hookBox: {
    borderLeftWidth: 3,
    borderLeftColor: "#64748B",
    paddingLeft: 12,
    paddingVertical: 4,
  },
  oppdragCard: {
    shadowColor: "#0F172A",
    shadowOffset: { width: 0, height: 2 },
    shadowOpacity: 0.06,
    shadowRadius: 8,
    elevation: 2,
  },
  situationBox: {
    backgroundColor: "#F8FAFC",
    borderRadius: 12,
    padding: 14,
  },
  montorBox: {
    backgroundColor: "#FFFFFF",
    borderRadius: 12,
    borderWidth: 1,
    borderColor: "#E2E8F0",
    padding: 14,
  },
  learnerPromptBox: {
    backgroundColor: "#F0F9FF",
    borderRadius: 12,
    borderWidth: 1,
    borderColor: "#BAE6FD",
    padding: 14,
  },
  examTrapBox: {
    backgroundColor: "#FFFBEB",
    borderRadius: 12,
    borderWidth: 1,
    borderLeftWidth: 4,
    borderColor: "#FDE68A",
    borderLeftColor: "#F59E0B",
    padding: 14,
  },
  takeawayBox: {
    backgroundColor: "#ECFDF5",
    borderRadius: 16,
    borderWidth: 1,
    borderColor: "#A7F3D0",
    padding: 16,
  },
});
