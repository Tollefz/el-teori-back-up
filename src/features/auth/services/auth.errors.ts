import type { AuthError } from "@supabase/supabase-js";

const AUTH_ERROR_MESSAGES: Record<string, string> = {
  invalid_credentials: "Feil e-post eller passord",
  user_already_exists: "En bruker med denne e-posten finnes allerede",
  email_not_confirmed: "Bekreft e-posten din før du logger inn",
  over_request_rate_limit: "For mange forsøk. Prøv igjen senere",
  weak_password: "Passordet er for svakt",
  same_password: "Nytt passord kan ikke være likt det gamle",
};

export function mapAuthError(error: AuthError | Error): string {
  if ("code" in error && error.code && AUTH_ERROR_MESSAGES[error.code]) {
    return AUTH_ERROR_MESSAGES[error.code];
  }

  const message = error.message.toLowerCase();

  if (message.includes("invalid login credentials")) {
    return AUTH_ERROR_MESSAGES.invalid_credentials;
  }

  if (message.includes("user already registered")) {
    return AUTH_ERROR_MESSAGES.user_already_exists;
  }

  if (message.includes("email not confirmed")) {
    return AUTH_ERROR_MESSAGES.email_not_confirmed;
  }

  if (message.includes("rate limit")) {
    return AUTH_ERROR_MESSAGES.over_request_rate_limit;
  }

  return error.message || "Noe gikk galt. Prøv igjen.";
}
