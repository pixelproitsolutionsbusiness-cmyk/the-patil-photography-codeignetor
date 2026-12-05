import { apiClient } from "../lib/apiClient";

export const teamService = {
  /**
   * Fetches public team members.
   */
  async getTeam(publicOnly = true) {
    const endpoint = publicOnly ? "/api/team?publicOnly=true" : "/api/team";
    const data = await apiClient.get(endpoint);
    return Array.isArray(data) ? data : [];
  },
};
