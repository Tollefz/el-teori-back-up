/** Normalize Expo Router params (string | string[] | undefined) to a single string. */
export function normalizeRouteParam(
  value: string | string[] | undefined,
): string {
  if (Array.isArray(value)) return value[0]?.trim() ?? "";
  return value?.trim() ?? "";
}
