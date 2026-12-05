import { useState, useEffect, useCallback } from "react";
import { filmService } from "../services/filmService";

export const useFilms = () => {
  const [films, setFilms] = useState([]);
  const [categories, setCategories] = useState([]);
  const [loading, setLoading] = useState(true);
  const [error, setError] = useState(null);

  const fetchFilms = useCallback(async () => {
    try {
      setLoading(true);
      setError(null);
      const data = await filmService.getFilmPageData();
      setFilms(data.films);
      setCategories(data.categories);
    } catch (err) {
      setError(err.message || "Failed to load films");
    } finally {
      setLoading(false);
    }
  }, []);

  useEffect(() => {
    fetchFilms();
  }, [fetchFilms]);

  return { films, categories, loading, error, refetch: fetchFilms };
};
