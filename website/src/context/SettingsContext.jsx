import React, { createContext, useContext, useState, useEffect } from "react";
import { settingsService } from "../services/settingsService";
import { getImageUrl } from "../lib/apiClient";

const SettingsContext = createContext({
  settings: null,
  loading: true,
  error: null,
  refetch: () => {},
});

export const SettingsProvider = ({ children }) => {
  const [settings, setSettings] = useState(null);
  const [loading, setLoading] = useState(true);
  const [error, setError] = useState(null);

  const fetchSettings = async () => {
    try {
      setLoading(true);
      setError(null);
      const data = await settingsService.getSettings();
      setSettings(data);

      if (data) {
        if (data.businessName) {
          document.title = data.businessName;
        }
        const faviconUrl = data.secondaryLogo || data.primaryLogo;
        if (faviconUrl) {
          const resolvedFavicon = getImageUrl(faviconUrl);
          if (window.setFavicon) {
            window.setFavicon(resolvedFavicon);
          } else {
            let link = document.querySelector("link[rel~='icon']");
            if (!link) {
              link = document.createElement("link");
              link.rel = "icon";
              document.getElementsByTagName("head")[0].appendChild(link);
            }
            link.href = resolvedFavicon;
          }
        }
      }
    } catch (err) {
      setError(err);
    } finally {
      setLoading(false);
    }
  };

  useEffect(() => {
    fetchSettings();
  }, []);

  return (
    <SettingsContext.Provider value={{ settings, loading, error, refetch: fetchSettings }}>
      {children}
    </SettingsContext.Provider>
  );
};

export const useSettings = () => useContext(SettingsContext);
