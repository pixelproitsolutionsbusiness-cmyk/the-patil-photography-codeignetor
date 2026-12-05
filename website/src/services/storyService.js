import { apiClient } from "../lib/apiClient";
import { normalizeImageField } from "./galleryService";

export const storyService = {
  /**
   * Fetches active love stories with normalized gallery images.
   */
  async getLoveStories() {
    const data = await apiClient.get("/api/love-stories");
    if (!Array.isArray(data)) return [];

    return data
      .filter((s) => s.status === "Active")
      .map((story) => {
        const rawGallery = story.gallery || story.images || [];
        const gallery = normalizeImageField(rawGallery);

        return {
          ...story,
          gallery,
          images: gallery,
          id: story.id || story._id,
        };
      })
      .sort((a, b) => {
        const orderA = Number(a.order ?? a.display_order ?? 0);
        const orderB = Number(b.order ?? b.display_order ?? 0);
        return orderA - orderB;
      });
  },
};
