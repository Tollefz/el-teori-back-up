import { z } from "zod";

export const loginSchema = z.object({
  email: z
    .string()
    .min(1, "E-post er påkrevd")
    .email("Ugyldig e-postadresse"),
  password: z
    .string()
    .min(1, "Passord er påkrevd")
    .min(8, "Passord må være minst 8 tegn"),
});

export const registerSchema = z
  .object({
    displayName: z
      .string()
      .min(1, "Navn er påkrevd")
      .min(2, "Navn må være minst 2 tegn"),
    email: z
      .string()
      .min(1, "E-post er påkrevd")
      .email("Ugyldig e-postadresse"),
    password: z
      .string()
      .min(1, "Passord er påkrevd")
      .min(8, "Passord må være minst 8 tegn"),
    confirmPassword: z.string().min(1, "Bekreft passord"),
  })
  .refine((data) => data.password === data.confirmPassword, {
    message: "Passordene stemmer ikke overens",
    path: ["confirmPassword"],
  });

export const forgotPasswordSchema = z.object({
  email: z
    .string()
    .min(1, "E-post er påkrevd")
    .email("Ugyldig e-postadresse"),
});

export type LoginFormValues = z.infer<typeof loginSchema>;
export type RegisterFormValues = z.infer<typeof registerSchema>;
export type ForgotPasswordFormValues = z.infer<typeof forgotPasswordSchema>;
