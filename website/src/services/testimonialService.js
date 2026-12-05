import { apiClient } from "../lib/apiClient";

export const testimonialService = {
  /**
   * Fetches active testimonials, sorted by order.
   */
  async getActiveTestimonials() {
    try {
      const data = await apiClient.get("/api/testimonials?type=active");
      if (!Array.isArray(data)) return [];

      return data
        .map((item) => ({
          ...item,
          coupleName: item.name || item.coupleName || "",
          location: item.role || item.location || "",
          fullDescription: item.text || item.fullDescription || "",
        }))
        .sort((a, b) => (parseInt(a.order, 10) || 0) - (parseInt(b.order, 10) || 0));
    } catch {
      return [];
    }
  },

  /**
   * Submits a customer testimonial/review.
   */
  async submitTestimonial(testimonialData) {
    return await apiClient.post("/api/testimonials", testimonialData);
  },
};
