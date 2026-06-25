import type { PostgrestError } from "@supabase/supabase-js";

import { isProduction } from "@/shared/lib/env";

function formatPostgrestError(error: PostgrestError): string {
  const parts = [error.message];

  if (error.code) parts.push(`(${error.code})`);
  if (error.details) parts.push(error.details);
  if (error.hint) parts.push(`Hint: ${error.hint}`);

  return parts.join(" ");
}

export function getQueryErrorMessage(
  error: unknown,
  fallback: string,
): string {
  if (isProduction) return fallback;

  if (error && typeof error === "object" && "code" in error && "message" in error) {
    return formatPostgrestError(error as PostgrestError);
  }

  if (error instanceof Error) return error.message;

  return fallback;
}
