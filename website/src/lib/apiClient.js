import { ENV, SUBFOLDER_PREFIX } from "../config/env";

/**
 * Standardized API Error class for consistent error handling across the application.
 */
export class ApiError extends Error {
  constructor(message, status = 500, details = null) {
    super(message);
    this.name = "ApiError";
    this.status = status;
    this.details = details;
  }
}

/**
 * Normalizes an API path into the correct relative or absolute URL based on environment.
 */
export const buildApiUrl = (path) => {
  if (typeof path !== "string") return path;
  if (/^https?:\/\//i.test(path)) return path;

  const cleanPath = path.startsWith("/") ? path : `/${path}`;

  // If already prefixed with subfolder, return as-is
  if (SUBFOLDER_PREFIX && cleanPath.startsWith(`${SUBFOLDER_PREFIX}/`)) {
    return cleanPath;
  }

  // Prepend subfolder if path targets the /api route
  if (SUBFOLDER_PREFIX && (cleanPath === "/api" || cleanPath.startsWith("/api/"))) {
    return `${SUBFOLDER_PREFIX}${cleanPath}`;
  }

  return cleanPath;
};

/**
 * Universal image URL resolver.
 * Handles uploaded DB images, static assets, and prevents duplicate subfolder prefixes.
 */
export const getImageUrl = (url) => {
  if (!url) return "";
  if (typeof url !== "string") return url;
  if (url.startsWith("http://") || url.startsWith("https://") || url.startsWith("data:") || url.startsWith("//")) {
    return url;
  }

  const siteBase = ENV.BASE_URL;
  const rawApiBase = ENV.API_URL;
  const rawImageBase = ENV.IMAGE_BASE_URL;
  const subfolder = SUBFOLDER_PREFIX;

  const prefixSubfolder = (pathStr) => {
    if (!pathStr || !subfolder) return pathStr;
    if (pathStr === subfolder || pathStr.startsWith(`${subfolder}/`)) {
      return pathStr;
    }
    const clean = pathStr.startsWith("/") ? pathStr : `/${pathStr}`;
    return `${subfolder}${clean}`;
  };

  // 1. Uploaded assets from database (uploads/...)
  if (url.startsWith("uploads/") || url.startsWith("/uploads/")) {
    const cleanPath = url.startsWith("/") ? url.substring(1) : url;
    const uploadRelative = cleanPath.replace(/^uploads\//, "");

    if (rawImageBase) {
      const baseWithSub = prefixSubfolder(rawImageBase);
      const normalizedBase = baseWithSub.endsWith("/") ? baseWithSub : `${baseWithSub}/`;
      return `${normalizedBase}${uploadRelative}`;
    }

    // In subfolder staging without explicit image base, serve from subfolder/api/uploads;
    // on root production/dev, serve directly from /uploads/
    return subfolder
      ? prefixSubfolder(`/api/uploads/${uploadRelative}`)
      : `/uploads/${uploadRelative}`;
  }

  // 2. Static root assets (assets/...)
  if (url.startsWith("assets/") || url.startsWith("/assets/")) {
    const cleanPath = url.startsWith("/") ? url.substring(1) : url;
    return prefixSubfolder(`/${cleanPath}`);
  }

  // 3. Fallback
  return prefixSubfolder(url);
};

/**
 * Universal JSON request wrapper with error handling and status checks.
 */
const request = async (endpoint, options = {}) => {
  const url = buildApiUrl(endpoint);

  const defaultHeaders = {
    "Accept": "application/json",
    ...(options.body && typeof options.body === "string" ? { "Content-Type": "application/json" } : {}),
  };

  const config = {
    ...options,
    headers: {
      ...defaultHeaders,
      ...options.headers,
    },
  };

  try {
    const response = await fetch(url, config);
    const contentType = response.headers.get("content-type") || "";
    const isJson = contentType.includes("application/json");

    let data = null;
    if (isJson) {
      data = await response.json().catch(() => null);
    } else {
      data = await response.text().catch(() => null);
    }

    if (!response.ok) {
      const message =
        (data && data.message) ||
        (data && data.messages && typeof data.messages === "object" ? Object.values(data.messages).join(", ") : null) ||
        response.statusText ||
        "Request failed";
      throw new ApiError(message, response.status, data);
    }

    return data;
  } catch (error) {
    if (error instanceof ApiError) {
      throw error;
    }
    throw new ApiError(error.message || "Network connection error", 0, null);
  }
};

export const apiClient = {
  get: (endpoint, options) => request(endpoint, { ...options, method: "GET" }),
  post: (endpoint, body, options) =>
    request(endpoint, {
      ...options,
      method: "POST",
      body: typeof body === "object" ? JSON.stringify(body) : body,
    }),
  put: (endpoint, body, options) =>
    request(endpoint, {
      ...options,
      method: "PUT",
      body: typeof body === "object" ? JSON.stringify(body) : body,
    }),
  delete: (endpoint, options) => request(endpoint, { ...options, method: "DELETE" }),
};
