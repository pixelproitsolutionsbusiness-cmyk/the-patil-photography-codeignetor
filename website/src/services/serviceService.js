import { apiClient } from "../lib/apiClient";

export const DEFAULT_SERVICES = [
  { id: 1, title: "Wedding Photography", description: "Full-day coverage from pre-ceremony to reception — every genuine emotion preserved.", category: "wedding", cta: "/quote" },
  { id: 2, title: "Pre-Wedding Shoots", description: "Cinematic, relaxed portrait sessions at breathtaking outdoor or destination locations.", category: "pre-wedding", cta: "/quote" },
  { id: 3, title: "Cinematic Films", description: "Heartfelt, documentary-style wedding teasers, highlights, and full-length films.", category: "video", cta: "/films" },
  { id: 4, title: "Traditional & Candid", description: "The best of both worlds: timeless family portraits alongside candid stolen moments.", category: "candid", cta: "/quote" },
  { id: 5, title: "Drone Aerial Cinematography", description: "Sweeping 4K aerial views that capture the grand scale and beauty of your venue.", category: "drone", cta: "/quote" },
  { id: 6, title: "Luxury Albums & Keepsakes", description: "Handcrafted heirloom albums printed on archival paper to last for generations.", category: "albums", cta: "/quote" },
];

export const serviceService = {
  /**
   * Fetches dynamic active services, falling back to default services.
   */
  async getServices() {
    try {
      const data = await apiClient.get("/api/services");
      if (Array.isArray(data)) {
        const active = data.filter((s) => s.status === "Active");
        if (active.length > 0) {
          return active.map((s, idx) => ({
            id: s.id || s._id || idx + 1,
            title: s.name || s.title,
            description: s.description || "Professional photography and cinematic excellence tailored to your occasion.",
            cta: s.category === "video" ? "/films" : "/quote",
            category: s.category || "photography",
          }));
        }
      }
      return DEFAULT_SERVICES;
    } catch {
      return DEFAULT_SERVICES;
    }
  },
};
