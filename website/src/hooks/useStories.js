import { useState, useEffect, useCallback } from "react";
import { storyService } from "../services/storyService";

export const useStories = () => {
  const [stories, setStories] = useState([]);
  const [loading, setLoading] = useState(true);
  const [error, setError] = useState(null);

  const fetchStories = useCallback(async () => {
    try {
      setLoading(true);
      setError(null);
      const data = await storyService.getLoveStories();
      setStories(data);
    } catch (err) {
      setError(err.message || "Failed to load love stories");
    } finally {
      setLoading(false);
    }
  }, []);

  useEffect(() => {
    fetchStories();
  }, [fetchStories]);

  return { stories, loading, error, refetch: fetchStories };
};
