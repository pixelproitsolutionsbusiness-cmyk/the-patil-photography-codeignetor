import { useState, useEffect, useCallback } from "react";
import { galleryService } from "../services/galleryService";

export const useGallery = (limit = 28) => {
  const [images, setImages] = useState([]);
  const [loading, setLoading] = useState(true);
  const [error, setError] = useState(null);

  const fetchImages = useCallback(async () => {
    try {
      setLoading(true);
      setError(null);
      const data = await galleryService.getGallery(limit);
      setImages(data);
    } catch (err) {
      setError(err.message || "Failed to load gallery images");
    } finally {
      setLoading(false);
    }
  }, [limit]);

  useEffect(() => {
    fetchImages();
  }, [fetchImages]);

  return { images, loading, error, refetch: fetchImages };
};
