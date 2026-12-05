/**
 * Centralized Environment Configuration
 * Provides type-safe and consistent access to environment variables
 * for Development, Staging, and Production environments.
 */

export const ENV = {
  // Base path for router (e.g., "/" in dev/prod, "/stagging/" in staging)
  BASE_URL: (import.meta.env.BASE_URL || "/").trim(),

  // API prefix (e.g., "/api/" or "/stagging/api/")
  API_URL: (typeof import.meta.env.VITE_API_URL === "string" ? import.meta.env.VITE_API_URL : "/api/").trim(),

  // Uploads image base URL
  IMAGE_BASE_URL: (typeof import.meta.env.VITE_IMAGE_BASE_URL === "string" ? import.meta.env.VITE_IMAGE_BASE_URL : "").trim(),

  // Current build mode: "development" | "staging" | "production"
  MODE: import.meta.env.MODE || "development",
  IS_DEV: Boolean(import.meta.env.DEV),
  IS_PROD: Boolean(import.meta.env.PROD),
  IS_STAGING: import.meta.env.MODE === "staging" || (import.meta.env.BASE_URL && import.meta.env.BASE_URL.includes("stagging")),
};

// Clean subfolder prefix without trailing slash (e.g., "/stagging" or "")
export const SUBFOLDER_PREFIX = ENV.BASE_URL.replace(/\/+$/, "");
