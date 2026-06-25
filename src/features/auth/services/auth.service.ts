import type { Session, User } from "@supabase/supabase-js";

import { supabase } from "@/infrastructure/supabase/client";
import { env } from "@/shared/lib/env";
import { AUTH_CALLBACK_URL } from "@/shared/lib/auth-redirect";
export type SignUpParams = {
  email: string;
  password: string;
  displayName: string;
};

export const authService = {
  async getSession(): Promise<Session | null> {
    const { data, error } = await supabase.auth.getSession();
    if (error) throw error;
    return data.session;
  },

  async signInWithPassword(
    email: string,
    password: string,
  ): Promise<{ user: User; session: Session }> {
    const { data, error } = await supabase.auth.signInWithPassword({
      email: email.trim().toLowerCase(),
      password,
    });

    if (error) throw error;
    if (!data.session || !data.user) {
      throw new Error("Innlogging mislyktes");
    }

    return { user: data.user, session: data.session };
  },

  async signUp({
    email,
    password,
    displayName,
  }: SignUpParams): Promise<{ user: User | null; session: Session | null }> {
    console.log("[authService.signUp] Starting signUp for:", email.trim().toLowerCase());
    console.log("[authService.signUp] Supabase URL:", env.EXPO_PUBLIC_SUPABASE_URL);

    console.log("[authService.signUp] emailRedirectTo:", AUTH_CALLBACK_URL);

    const { data, error } = await supabase.auth.signUp({
      email: email.trim().toLowerCase(),
      password,
      options: {
        emailRedirectTo: AUTH_CALLBACK_URL,
        data: {
          display_name: displayName.trim(),
        },
      },
    });

    if (error) {
      console.error("[authService.signUp] Supabase error:", {
        message: error.message,
        name: error.name,
        status: "status" in error ? error.status : undefined,
      });
      throw error;
    }

    console.log("[authService.signUp] Success, user id:", data.user?.id ?? null);

    return { user: data.user, session: data.session };
  },

  async signOut(): Promise<void> {
    const { error } = await supabase.auth.signOut();
    if (error) throw error;
  },

  async resetPassword(email: string): Promise<void> {
    console.log("[authService.resetPassword] redirectTo:", AUTH_CALLBACK_URL);

    const { error } = await supabase.auth.resetPasswordForEmail(
      email.trim().toLowerCase(),
      {
        redirectTo: AUTH_CALLBACK_URL,
      },
    );

    if (error) throw error;
  },

  onAuthStateChange(
    callback: (session: Session | null) => void,
  ): () => void {
    const {
      data: { subscription },
    } = supabase.auth.onAuthStateChange((_event, session) => {
      callback(session);
    });

    return () => subscription.unsubscribe();
  },
};
