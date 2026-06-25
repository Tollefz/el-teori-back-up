import { View } from "react-native";

import type { LessonDocument } from "../types/lesson-document.types";
import { LessonSectionCard } from "./LessonSectionCard";

type LessonDocumentViewProps = {
  document: LessonDocument;
};

export function LessonDocumentView({ document }: LessonDocumentViewProps) {
  return (
    <View className="gap-4">
      {document.sections.map((section) => (
        <LessonSectionCard key={section.key} section={section} />
      ))}
    </View>
  );
}
