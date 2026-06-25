import {
  createContext,
  useCallback,
  useContext,
  useEffect,
  useMemo,
  type PropsWithChildren,
} from "react";
import { useRouter, useSegments, usePathname } from "expo-router";
import * as SplashScreen from "expo-splash-screen";
import type { Session, User } from "@supabase/supabase-js";

import { mapAuthError } from "@/features/auth/services/auth.errors";
import { authService } from "@/features/auth/services/auth.service";
import { useAuthStore } from "@/features/auth/store/auth.store";

SplashScreen.preventAutoHideAsync();

type AuthContextValue = {
  user: User | null;
  session: Session | null;
  isAuthenticated: boolean;
  isInitialized: boolean;
  isLoading: boolean;
  signIn: (email: string, password: string) => Promise<void>;
  signUp: (
    email: string,
    password: string,
    displayName: string,
  ) => Promise<{ needsEmailConfirmation: boolean }>;
  signOut: () => Promise<void>;
  resetPassword: (email: string) => Promise<void>;
};

const AuthContext = createContext<AuthContextValue | null>(null);

function useProtectedRoutes(isAuthenticated: boolean, isInitialized: boolean) {
  const segments = useSegments();
  const pathname = usePathname();
  const router = useRouter();

  useEffect(() => {
    if (!isInitialized) return;

    const inAuthGroup = segments[0] === "(auth)";
    const onLanding = pathname === "/";
    const inProtectedArea =
      segments[0] === "(tabs)" ||
      segments[0] === "module" ||
      segments[0] === "lesson" ||
      segments[0] === "quiz";

    if (!isAuthenticated && inProtectedArea) {
      router.replace("/");
      return;
    }

    if (isAuthenticated && (inAuthGroup || onLanding)) {
      console.log("[AuthProvider] Authenticated — redirecting to tabs");
      router.replace("/(tabs)");
    }
  }, [isAuthenticated, isInitialized, pathname, router, segments]);
}

export function AuthProvider({ children }: PropsWithChildren) {
  const router = useRouter();
  const session = useAuthStore((state) => state.session);
  const user = useAuthStore((state) => state.user);
  const isAuthenticated = useAuthStore((state) => state.isAuthenticated);
  const isInitialized = useAuthStore((state) => state.isInitialized);
  const isLoading = useAuthStore((state) => state.isLoading);
  const setAuth = useAuthStore((state) => state.setAuth);
  const setInitialized = useAuthStore((state) => state.setInitialized);
  const setLoading = useAuthStore((state) => state.setLoading);
  const reset = useAuthStore((state) => state.reset);

  useProtectedRoutes(isAuthenticated, isInitialized);

  useEffect(() => {
    let mounted = true;

    async function initializeAuth() {
      try {
        const existingSession = await authService.getSession();
        if (mounted) {
          setAuth(existingSession);
        }
      } catch {
        if (mounted) {
          setAuth(null);
        }
      } finally {
        if (mounted) {
          setInitialized(true);
          await SplashScreen.hideAsync();
        }
      }
    }

    initializeAuth();

    const unsubscribe = authService.onAuthStateChange((nextSession) => {
      setAuth(nextSession);
      if (!mounted) return;
      setInitialized(true);
    });

    return () => {
      mounted = false;
      unsubscribe();
    };
  }, [setAuth, setInitialized]);

  const signIn = useCallback(
    async (email: string, password: string) => {
      setLoading(true);
      try {
        const { session: nextSession } = await authService.signInWithPassword(
          email,
          password,
        );
        setAuth(nextSession);
        console.log("[AuthProvider.signIn] Success — navigating to tabs");
        router.replace("/(tabs)");
      } catch (error) {
        throw new Error(mapAuthError(error as Error));
      } finally {
        setLoading(false);
      }
    },
    [router, setAuth, setLoading],
  );

  const signUp = useCallback(
    async (email: string, password: string, displayName: string) => {
      setLoading(true);
      try {
        const { session: nextSession, user: nextUser } = await authService.signUp(
          { email, password, displayName },
        );

        if (nextSession) {
          setAuth(nextSession);
          console.log("[AuthProvider.signUp] Session created — navigating to tabs");
          router.replace("/(tabs)");
          return { needsEmailConfirmation: false };
        }

        const needsEmailConfirmation = nextUser !== null && !nextUser.confirmed_at;

        return { needsEmailConfirmation };
      } catch (error) {
        throw new Error(mapAuthError(error as Error));
      } finally {
        setLoading(false);
      }
    },
    [router, setAuth, setLoading],
  );

  const signOut = useCallback(async () => {
    setLoading(true);
    try {
      await authService.signOut();
      reset();
    } catch (error) {
      throw new Error(mapAuthError(error as Error));
    } finally {
      setLoading(false);
    }
  }, [reset, setLoading]);

  const resetPassword = useCallback(
    async (email: string) => {
      setLoading(true);
      try {
        await authService.resetPassword(email);
      } catch (error) {
        throw new Error(mapAuthError(error as Error));
      } finally {
        setLoading(false);
      }
    },
    [setLoading],
  );

  const value = useMemo<AuthContextValue>(
    () => ({
      user,
      session,
      isAuthenticated,
      isInitialized,
      isLoading,
      signIn,
      signUp,
      signOut,
      resetPassword,
    }),
    [
      user,
      session,
      isAuthenticated,
      isInitialized,
      isLoading,
      signIn,
      signUp,
      signOut,
      resetPassword,
    ],
  );

  return <AuthContext.Provider value={value}>{children}</AuthContext.Provider>;
}

export function useAuth(): AuthContextValue {
  const context = useContext(AuthContext);

  if (!context) {
    throw new Error("useAuth must be used within AuthProvider");
  }

  return context;
}
