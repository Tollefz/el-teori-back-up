import * as Linking from "expo-linking";

import { supabase } from "@/infrastructure/supabase/client";

type ParsedAuthParams = {
  accessToken: string | null;
  refreshToken: string | null;
  code: string | null;
  type: string | null;
  error: string | null;
  errorDescription: string | null;
};

function parseHashParams(url: string): Record<string, string> {
  const hashIndex = url.indexOf("#");
  if (hashIndex === -1) return {};

  const hash = url.slice(hashIndex + 1);
  const params: Record<string, string> = {};

  for (const part of hash.split("&")) {
    const [rawKey, rawValue] = part.split("=");
    if (!rawKey) continue;
    params[decodeURIComponent(rawKey)] = decodeURIComponent(rawValue ?? "");
  }

  return params;
}

export function parseAuthCallbackUrl(url: string): ParsedAuthParams {
  const hashParams = parseHashParams(url);
  const parsed = Linking.parse(url);
  const query = parsed.queryParams ?? {};

  const readQuery = (key: string) => {
    const value = query[key];
    return typeof value === "string" ? value : null;
  };

  return {
    accessToken: hashParams.access_token ?? readQuery("access_token"),
    refreshToken: hashParams.refresh_token ?? readQuery("refresh_token"),
    code: hashParams.code ?? readQuery("code"),
    type: hashParams.type ?? readQuery("type"),
    error: hashParams.error ?? readQuery("error"),
    errorDescription:
      hashParams.error_description ?? readQuery("error_description"),
  };
}

export async function createSessionFromCallbackUrl(url: string) {
  console.log("[authCallback] Processing URL:", url);

  const params = parseAuthCallbackUrl(url);

  if (params.error) {
    throw new Error(params.errorDescription ?? params.error);
  }

  if (params.code) {
    console.log("[authCallback] Exchanging PKCE code for session");
    const { data, error } = await supabase.auth.exchangeCodeForSession(params.code);
    if (error) throw error;
    console.log("[authCallback] Session created via code exchange");
    return data.session;
  }

  if (params.accessToken && params.refreshToken) {
    console.log("[authCallback] Setting session from access/refresh tokens");
    const { data, error } = await supabase.auth.setSession({
      access_token: params.accessToken,
      refresh_token: params.refreshToken,
    });
    if (error) throw error;
    console.log("[authCallback] Session created via token pair, type:", params.type);
    return data.session;
  }

  throw new Error("Ingen gyldige autentiseringsdata i callback-lenken.");
}
