import React, { useEffect, useRef, useCallback } from "react";
import { getImageUrl } from "../lib/apiClient";
import ImageWithFallback from "./common/ImageWithFallback";
import "./LuxGallery.css";

let glightboxReady = false;
let glightboxCallbacks = [];

function loadGLightbox(cb) {
  if (glightboxReady) {
    cb();
    return;
  }

  glightboxCallbacks.push(cb);

  if (document.getElementById("pp-glightbox-script")) return;

  const link = document.createElement("link");
  link.rel = "stylesheet";
  link.href =
    "https://cdn.jsdelivr.net/npm/glightbox@3.3.0/dist/css/glightbox.min.css";
  document.head.appendChild(link);

  const script = document.createElement("script");
  script.id = "pp-glightbox-script";
  script.src =
    "https://cdn.jsdelivr.net/npm/glightbox@3.3.0/dist/js/glightbox.min.js";

  script.onload = () => {
    glightboxReady = true;
    glightboxCallbacks.forEach((fn) => fn());
    glightboxCallbacks = [];
  };

  document.head.appendChild(script);
}

const getIsTall = (index, total) => {
  // Prevent the last two items from being tall so the bottom row remains flush
  if (index >= total - 2) return false;
  // Hero first image is tall
  if (index === 0) return true;
  // In 4-column layout, every 7th item (7, 14, 21...) creates balanced 2-row blocks (8 cells each)
  if (total >= 14 && index % 7 === 0) return true;
  // Fallback for smaller image sets
  if (total < 14 && index === 4) return true;
  return false;
};

const LuxGallery = ({ images = [], galleryId = "gallery" }) => {
  const glRef = useRef(null);
  const mountedRef = useRef(true);

  const cleanupGL = useCallback(() => {
    if (glRef.current && typeof glRef.current.destroy === "function") {
      try {
        glRef.current.destroy();
      } catch (err) {
        console.warn("GLightbox destroy error:", err);
      }
      glRef.current = null;
    }
    // Safety: ensure scroll lock classes are cleared
    if (typeof document !== "undefined") {
      document.body.classList.remove("glightbox-open");
      document.documentElement.classList.remove("glightbox-open");
      document.body.style.overflow = "";
    }
  }, []);

  const initGL = useCallback(() => {
    if (!mountedRef.current) return;
    if (!window.GLightbox) return;

    // Clean up previous instance before creating a new one
    cleanupGL();

    const elements = images.map((src) => ({
      href: getImageUrl(src),
      type: "image",
      alt: "",
    }));

    try {
      glRef.current = window.GLightbox({
        elements,
        touchNavigation: true,
        loop: true,
        zoomable: true,
        draggable: true,
        openEffect: "fade",
        closeEffect: "fade",
        slideEffect: "slide",
        closeOnOutsideClick: true,
        autoplayVideos: false,
        svg: {
          close: `
            <svg viewBox="0 0 24 24" xmlns="http://www.w3.org/2000/svg">
              <line x1="4" y1="4" x2="20" y2="20" stroke="currentColor" stroke-width="2" stroke-linecap="round" />
              <line x1="20" y1="4" x2="4" y2="20" stroke="currentColor" stroke-width="2" stroke-linecap="round" />
            </svg>
          `,
          next: `
            <svg viewBox="0 0 24 24" xmlns="http://www.w3.org/2000/svg">
              <path d="M8 4l8 8-8 8" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round" />
            </svg>
          `,
          prev: `
            <svg viewBox="0 0 24 24" xmlns="http://www.w3.org/2000/svg">
              <path d="M16 4l-8 8 8 8" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round" />
            </svg>
          `,
        },
      });

      if (glRef.current && typeof glRef.current.on === "function") {
        glRef.current.on("close", () => {
          if (typeof document !== "undefined") {
            document.body.classList.remove("glightbox-open");
            document.documentElement.classList.remove("glightbox-open");
            document.body.style.overflow = "";
          }
        });
      }
    } catch (e) {
      console.warn("Failed to initialize GLightbox:", e);
    }
  }, [images, cleanupGL]);

  const handleClick = useCallback((e, index) => {
    e.preventDefault();
    if (glRef.current && typeof glRef.current.openAt === "function") {
      glRef.current.openAt(index);
    } else if (window.GLightbox) {
      initGL();
      setTimeout(() => {
        if (glRef.current && typeof glRef.current.openAt === "function") {
          glRef.current.openAt(index);
        }
      }, 50);
    }
  }, [initGL]);

  useEffect(() => {
    mountedRef.current = true;

    if (!images.length) return;

    loadGLightbox(() => {
      initGL();
    });

    return () => {
      mountedRef.current = false;
      cleanupGL();
    };
  }, [images, initGL, cleanupGL]);

  if (!images.length) return null;

  const total = images.length;

  return (
    <div className="pp-gal-grid">
      {images.map((image, index) => {
        const isTall = getIsTall(index, total);

        return (
          <a
            key={`${galleryId}-${index}`}
            href={getImageUrl(image)}
            className={`pp-gal-item ${isTall ? "pp-gal-item--tall" : ""}`}
            onClick={(e) => handleClick(e, index)}
          >
            <ImageWithFallback
              src={image}
              alt={`photo ${index + 1}`}
              loading="lazy"
              decoding="async"
              draggable="false"
            />

            <span className="pp-gal-shine" />

            <div className="pp-gal-overlay">
              <span className="pp-gal-overlay-icon" title="Open Lightbox">
                <svg viewBox="0 0 18 18">
                  <path
                    d="M10.5 3H15V7.5"
                    stroke="currentColor"
                    strokeWidth="1.6"
                    strokeLinecap="round"
                  />
                  <path
                    d="M15 3L9.5 8.5"
                    stroke="currentColor"
                    strokeWidth="1.6"
                    strokeLinecap="round"
                  />
                  <path
                    d="M7.5 15H3V10.5"
                    stroke="currentColor"
                    strokeWidth="1.6"
                    strokeLinecap="round"
                  />
                  <path
                    d="M3 15L8.5 9.5"
                    stroke="currentColor"
                    strokeWidth="1.6"
                    strokeLinecap="round"
                  />
                </svg>
              </span>
            </div>
          </a>
        );
      })}
    </div>
  );
};

export default LuxGallery;
