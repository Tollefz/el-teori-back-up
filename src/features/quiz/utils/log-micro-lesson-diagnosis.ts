type MicroLessonDiagnosisInput = {
  id: string;
  explanation: string | null;
  metadata: Record<string, unknown> | null;
  microLessonSource: "metadata" | "explanation_text" | "none";
};

/** Dev-only: trace where micro-lesson content is (or is not) resolved */
export function logMicroLessonDiagnosis(input: MicroLessonDiagnosisInput): void {
  if (!__DEV__) return;

  const md = input.metadata ?? {};
  const hasMicroLessonJson =
    md.micro_lesson != null && typeof md.micro_lesson === "object";

  console.log("[MicroLesson]", {
    questionId: input.id,
    explanationLength: (input.explanation ?? "").length,
    contentVersion: md.content_version ?? null,
    explanationFormat: md.explanation_format ?? null,
    hasMicroLessonJson,
    microLessonSource: input.microLessonSource,
    uiPanel:
      input.microLessonSource === "none" ? "ExplanationPanel" : "MicroLessonPanel",
  });
}
