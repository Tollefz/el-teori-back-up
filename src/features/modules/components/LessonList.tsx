import { Pressable, View } from "react-native";

import type { LessonWithMeta } from "@/infrastructure/supabase/types/database.types";
import { Card } from "@/shared/components/ui/Card";
import { Text } from "@/shared/components/ui/Text";

type LessonListItemProps = {
  lesson: LessonWithMeta;
  index: number;
  onPress?: () => void;
};

function LessonListItem({ lesson, index, onPress }: LessonListItemProps) {
  const content = (
    <View className="flex-row items-start gap-3 border-b border-slate-100 py-3">
      <View className="h-8 w-8 items-center justify-center rounded-full bg-primary-100">
        <Text variant="label" className="text-primary-700">
          {index + 1}
        </Text>
      </View>
      <View className="flex-1">
        <Text variant="label">{lesson.title}</Text>
        {lesson.summary ? (
          <Text variant="caption" className="mt-1 text-slate-500" numberOfLines={2}>
            {lesson.summary}
          </Text>
        ) : null}
        <View className="mt-2 flex-row gap-3">
          {lesson.estimated_minutes ? (
            <Text variant="caption" className="text-slate-400">
              ~{lesson.estimated_minutes} min
            </Text>
          ) : null}
          <Text variant="caption" className="text-slate-400">
            {lesson.question_count} spørsmål
          </Text>
        </View>
      </View>
      {onPress ? (
        <Text variant="caption" className="text-primary-600">
          Les →
        </Text>
      ) : null}
    </View>
  );

  if (!onPress) {
    return content;
  }

  return (
    <Pressable onPress={onPress} className="active:opacity-70">
      {content}
    </Pressable>
  );
}

type LessonListProps = {
  lessons: LessonWithMeta[];
  onLessonPress?: (lesson: LessonWithMeta) => void;
};

export function LessonList({ lessons, onLessonPress }: LessonListProps) {
  if (lessons.length === 0) {
    return (
      <Card>
        <Text variant="body" className="text-slate-500">
          Ingen leksjoner i denne modulen ennå.
        </Text>
      </Card>
    );
  }

  return (
    <Card>
      <Text variant="subtitle">Leksjoner</Text>
      <View className="mt-2">
        {lessons.map((lesson, index) => (
          <LessonListItem
            key={lesson.id}
            lesson={lesson}
            index={index}
            onPress={
              onLessonPress ? () => onLessonPress(lesson) : undefined
            }
          />
        ))}
      </View>
    </Card>
  );
}
