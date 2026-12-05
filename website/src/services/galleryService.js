import { apiClient } from "../lib/apiClient";

/**
 * Normalizes multi-format image fields into a flat array of image URL strings.
 * Supports: array of strings, "~%~" delimited string, JSON string, or single string.
 */
export const normalizeImageField = (imageField) => {
  if (!imageField) return [];

  if (Array.isArray(imageField)) {
    return imageField.filter(Boolean);
  }

  if (typeof imageField === "string") {
    const trimmed = imageField.trim();
    if (!trimmed) return [];

    if (trimmed.includes("~%~")) {
      return trimmed
        .split("~%~")
        .map((s) => s.trim())
        .filter(Boolean);
    }

    if (trimmed.startsWith("[") && trimmed.endsWith("]")) {
      try {
        const parsed = JSON.parse(trimmed);
        if (Array.isArray(parsed)) {
          return parsed.filter(Boolean);
        }
      } catch {
        // Fall through to single string
      }
    }

    return [trimmed];
  }

  return [];
};

export const galleryService = {
  /**
   * Fetches active gallery items and normalizes extracted images.
   * Defaults to 28 images to match the 4-column luxury grid layout.
   */
  async getGallery(limit = 28) {
    const data = await apiClient.get("/api/gallery");
    const active = Array.isArray(data) ? data.filter((item) => item.status === "Active") : [];

    const extracted = [];
    active.forEach((item) => {
      const images = normalizeImageField(item.image);
      extracted.push(...images);
    });

    return limit ? extracted.slice(0, limit) : extracted;
  },

  /**
   * Fetches full gallery items with categories for the portfolio page.
   */
  async getPortfolioItems() {
    const data = await apiClient.get("/api/gallery");
    if (!Array.isArray(data)) return [];
    return data.filter((item) => item.status === "Active");
  },

  /**
   * Fetches event types.
   */
  async getEventTypes() {
    const data = await apiClient.get("/api/event-types");
    return Array.isArray(data) ? data : [];
  },

  /**
   * Fetches portfolio items and matched categories in parallel.
   */
  async getPortfolioData() {
    const [galleryData, typesData] = await Promise.all([
      apiClient.get("/api/gallery").catch(() => []),
      apiClient.get("/api/event-types").catch(() => []),
    ]);

    const items = Array.isArray(galleryData)
      ? galleryData.filter((item) => item.status === "Active")
      : [];

    const usedCategories = new Set(items.map((item) => item.category).filter(Boolean));
    const categories = Array.isArray(typesData)
      ? typesData.filter((t) => t.isActive && usedCategories.has(t.name))
      : [];

    return { items, categories };
  },
};
