import { z } from "zod";

const TEMPLATE_URL = "https://your-project-ref.supabase.co";
const TEMPLATE_KEY = "your-anon-public-key";

const envSchema = z.object({
  EXPO_PUBLIC_SUPABASE_URL: z
    .string({ required_error: "EXPO_PUBLIC_SUPABASE_URL is required" })
    .min(1, "EXPO_PUBLIC_SUPABASE_URL is required")
    .url("EXPO_PUBLIC_SUPABASE_URL must be a valid URL"),
  EXPO_PUBLIC_SUPABASE_ANON_KEY: z
    .string({ required_error: "EXPO_PUBLIC_SUPABASE_ANON_KEY is required" })
    .min(20, "EXPO_PUBLIC_SUPABASE_ANON_KEY is required"),
  EXPO_PUBLIC_POSTHOG_KEY: z.string().optional(),
  EXPO_PUBLIC_APP_ENV: z
    .enum(["development", "staging", "production"])
    .default("development"),
});

export type Env = z.infer<typeof envSchema>;

function formatEnvError(details: z.ZodError): string {
  const fields = Object.entries(details.flatten().fieldErrors)
    .map(([key, messages]) => `  ${key}: ${messages?.join(", ")}`)
    .join("\n");

  return [
    "Supabase environment variables are missing or invalid.",
    "",
    fields,
    "",
    "Fix:",
    "  1. Open .env in the project root (copy from .env.example if needed)",
    "  2. Paste your Supabase Project URL and anon public key",
    "  3. Restart Metro: npx expo start --clear",
  ].join("\n");
}

function parseEnv(): Env {
  console.log(
    "[env] process.env.EXPO_PUBLIC_SUPABASE_URL:",
    process.env.EXPO_PUBLIC_SUPABASE_URL ?? "(undefined)",
  );
  console.log(
    "[env] process.env.EXPO_PUBLIC_SUPABASE_ANON_KEY:",
    process.env.EXPO_PUBLIC_SUPABASE_ANON_KEY
      ? `${process.env.EXPO_PUBLIC_SUPABASE_ANON_KEY.slice(0, 8)}...`
      : "(undefined)",
  );

  const raw = {
    EXPO_PUBLIC_SUPABASE_URL: process.env.EXPO_PUBLIC_SUPABASE_URL,
    EXPO_PUBLIC_SUPABASE_ANON_KEY: process.env.EXPO_PUBLIC_SUPABASE_ANON_KEY,
    EXPO_PUBLIC_POSTHOG_KEY: process.env.EXPO_PUBLIC_POSTHOG_KEY,
    EXPO_PUBLIC_APP_ENV: process.env.EXPO_PUBLIC_APP_ENV,
  };

  const result = envSchema.safeParse(raw);

  if (!result.success) {
    const message = formatEnvError(result.error);
    console.error(`[env] ${message}`);
    throw new Error(message);
  }

  if (
    result.data.EXPO_PUBLIC_SUPABASE_URL === TEMPLATE_URL ||
    result.data.EXPO_PUBLIC_SUPABASE_ANON_KEY === TEMPLATE_KEY
  ) {
    const message = [
      "Supabase environment variables still contain .env.example template values.",
      "",
      "Replace EXPO_PUBLIC_SUPABASE_URL and EXPO_PUBLIC_SUPABASE_ANON_KEY in .env",
      "with values from Supabase Dashboard → Project Settings → API.",
    ].join("\n");
    console.error(`[env] ${message}`);
    throw new Error(message);
  }

  console.log("[env] Loaded Supabase URL:", result.data.EXPO_PUBLIC_SUPABASE_URL);
  console.log(
    "[env] Anon key present:",
    Boolean(result.data.EXPO_PUBLIC_SUPABASE_ANON_KEY),
  );

  return result.data;
}

export const env = parseEnv();

export const isProduction = env.EXPO_PUBLIC_APP_ENV === "production";
