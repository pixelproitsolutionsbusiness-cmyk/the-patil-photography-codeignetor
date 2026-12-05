import { apiClient } from "../lib/apiClient";

export const sliderService = {
  /**
   * Fetches active sliders sorted by order.
   */
  async getActiveSliders() {
    const data = await apiClient.get("/api/slider");
    if (!Array.isArray(data)) return [];

    return data
      .filter((s) => s.status === "Active")
      .sort((a, b) => {
        const orderA = Number(a.order ?? a.display_order ?? 0);
        const orderB = Number(b.order ?? b.display_order ?? 0);
        return orderA - orderB;
      });
  },
};
