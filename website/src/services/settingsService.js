import { apiClient } from "../lib/apiClient";

export const settingsService = {
  /**
   * Fetches global business branding and system settings.
   */
  async getSettings() {
    try {
      const data = await apiClient.get("/api/settings");
      return data || null;
    } catch {
      return null;
    }
  },
};
