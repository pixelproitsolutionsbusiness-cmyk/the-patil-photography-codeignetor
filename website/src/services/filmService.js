import { apiClient } from "../lib/apiClient";

/**
 * Extracts YouTube video ID from various YouTube URL formats.
 */
export const getYouTubeId = (url) => {
  if (!url) return "";
  const regExp =
    /(?:youtube\.com\/(?:[^/]+\/.+\/|(?:v|e(?:mbed)?)\/|.*[?&]v=)|youtu\.be\/)([^"&?/ ]{11})/;
  const match = url.match(regExp);
  return match ? match[1] : "";
};

export const filmService = {
  /**
   * Fetches active films and active event categories.
   */
  async getFilms() {
    const data = await apiClient.get("/api/films");
    return Array.isArray(data) ? data.filter((f) => f.status === "Active") : [];
  },

  /**
   * Fetches films and matching event types in parallel.
   */
  async getFilmPageData() {
    const [filmsData, typesData] = await Promise.all([
      apiClient.get("/api/films").catch(() => []),
      apiClient.get("/api/event-types").catch(() => []),
    ]);

    const films = Array.isArray(filmsData)
      ? filmsData.filter((f) => f.status === "Active")
      : [];

    const usedCategories = new Set(films.map((f) => f.category).filter(Boolean));
    const categories = Array.isArray(typesData)
      ? typesData.filter((t) => t.isActive && usedCategories.has(t.name))
      : [];

    return { films, categories };
  },
};
