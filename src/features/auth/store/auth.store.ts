import type { Session, User } from "@supabase/supabase-js";
import { create } from "zustand";

type AuthStoreState = {
  session: Session | null;
  user: User | null;
  isAuthenticated: boolean;
  isInitialized: boolean;
  isLoading: boolean;
  setAuth: (session: Session | null) => void;
  setInitialized: (value: boolean) => void;
  setLoading: (value: boolean) => void;
  reset: () => void;
};

const initialState = {
  session: null,
  user: null,
  isAuthenticated: false,
  isInitialized: false,
  isLoading: false,
};

export const useAuthStore = create<AuthStoreState>((set) => ({
  ...initialState,
  setAuth: (session) =>
    set({
      session,
      user: session?.user ?? null,
      isAuthenticated: session !== null,
    }),
  setInitialized: (value) => set({ isInitialized: value }),
  setLoading: (value) => set({ isLoading: value }),
  reset: () => set({ ...initialState, isInitialized: true }),
}));

export const selectIsAuthenticated = (state: AuthStoreState) =>
  state.isAuthenticated;

export const selectIsInitialized = (state: AuthStoreState) =>
  state.isInitialized;

export const selectAuthUser = (state: AuthStoreState) => state.user;

export const selectAuthSession = (state: AuthStoreState) => state.session;
