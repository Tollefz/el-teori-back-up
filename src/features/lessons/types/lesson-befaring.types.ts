export type LessonExamTrap = {
  title: string;
  text: string;
};

export type LessonAssignment = {
  tag?: string;
  quiz_ref?: string;
  compact?: boolean;
  situation: string;
  learner_prompt?: string;
  wrong_thought?: string;
  montor_says: string;
  exam_trap?: LessonExamTrap;
};

export type LessonBefaring = {
  schema_version: string;
  locale: string;
  hook?: string;
  cases: LessonAssignment[];
  takeaway: string[];
};
