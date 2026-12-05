import { useState, useEffect, useCallback } from "react";
import { sliderService } from "../services/sliderService";

export const useSliders = () => {
  const [sliders, setSliders] = useState([]);
  const [loading, setLoading] = useState(true);
  const [error, setError] = useState(null);

  const fetchSliders = useCallback(async () => {
    try {
      setLoading(true);
      setError(null);
      const data = await sliderService.getActiveSliders();
      setSliders(data);
    } catch (err) {
      setError(err.message || "Failed to load sliders");
    } finally {
      setLoading(false);
    }
  }, []);

  useEffect(() => {
    fetchSliders();
  }, [fetchSliders]);

  return { sliders, loading, error, refetch: fetchSliders };
};
