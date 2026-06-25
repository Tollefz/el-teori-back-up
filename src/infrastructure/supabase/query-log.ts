import type { PostgrestError } from "@supabase/supabase-js";

type SupabaseQueryResult = {
  data: unknown;
  error: PostgrestError | null;
  status?: number;
  count?: number | null;
};

export function logSupabaseQuery(
  table: string,
  operation: string,
  request: Record<string, unknown>,
  result: SupabaseQueryResult,
): void {
  if (result.error) {
    console.error(`[supabase:${table}] ${operation} failed`, {
      table,
      operation,
      request,
      status: result.status,
      code: result.error.code,
      message: result.error.message,
      details: result.error.details,
      hint: result.error.hint,
    });
    return;
  }

  const rowCount = Array.isArray(result.data)
    ? result.data.length
    : result.data
      ? 1
      : (result.count ?? 0);

  console.log(`[supabase:${table}] ${operation} ok`, {
    table,
    operation,
    request,
    rowCount,
    status: result.status,
  });
}

export function throwIfSupabaseError(
  table: string,
  operation: string,
  request: Record<string, unknown>,
  result: SupabaseQueryResult,
): void {
  logSupabaseQuery(table, operation, request, result);
  if (result.error) throw result.error;
}
