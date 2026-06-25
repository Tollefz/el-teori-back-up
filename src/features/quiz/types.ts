export type QuestionContextType =
  | "lesson"
  | "module_practice"
  | "exam"
  | "diagnostic"
  | "review";

export type QuizPhase = "loading" | "question" | "feedback" | "complete";

export type QuizOption = {
  id: string;
  label: string;
  option_text: string;
  sort_order: number;
};

export type QuizOptionWithAnswer = QuizOption & {
  is_correct: boolean;
};

export type MicroLessonWrongOption = {
  optionText: string;
  reason: string;
};

export type MicroLessonTheory = {
  lessonSlug: string;
  lessonTitle: string;
  theoryRef: string;
  competenceRef: string;
};

/** Sprint D/F — structured quiz explanation (stored in questions.metadata.micro_lesson) */
export type MicroLesson = {
  correctAnswer: string;
  whyCorrect: string;
  concept: string;
  practical: string;
  examTrap: string;
  wrongOptions: MicroLessonWrongOption[];
  rule: string;
  theory: MicroLessonTheory;
};

export type QuizQuestion = {
  id: string;
  module_id: string;
  lesson_id: string | null;
  stem: string;
  explanation: string | null;
  difficulty: number;
  options: QuizOptionWithAnswer[];
  microLesson: MicroLesson | null;
};

export type QuizAnswerRecord = {
  questionId: string;
  selectedOptionId: string;
  isCorrect: boolean;
  timeSpentMs: number;
  difficulty: number;
};

export type SubmitAnswerInput = {
  userId: string;
  question: QuizQuestion;
  selectedOptionId: string;
  timeSpentMs: number;
  contextType: QuestionContextType;
};

export type CompleteLessonQuizInput = {
  userId: string;
  moduleId: string;
  lessonId: string;
};

export type QuizSessionStats = {
  total: number;
  correct: number;
  accuracy: number;
  averageTimeMs: number;
  moduleId: string;
  moduleTitle?: string;
};

export type AnswerOptionVisualState =
  | "default"
  | "selected"
  | "correct"
  | "incorrect"
  | "muted";
