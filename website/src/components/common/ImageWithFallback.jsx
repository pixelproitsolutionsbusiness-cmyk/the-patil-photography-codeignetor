import React, { useState, useEffect } from "react";
import { getImageUrl } from "../../lib/apiClient";

export const ImageWithFallback = ({
  src,
  alt = "",
  fallbackSrc = "/assets/img/logo.PNG",
  className = "",
  style = {},
  loading = "lazy",
  ...props
}) => {
  const [hasError, setHasError] = useState(false);

  useEffect(() => {
    setHasError(false);
  }, [src]);

  const resolvedSrc = hasError ? getImageUrl(fallbackSrc) : getImageUrl(src);

  return (
    <img
      src={resolvedSrc}
      alt={alt}
      className={className}
      style={style}
      loading={loading}
      onError={() => {
        if (!hasError) setHasError(true);
      }}
      {...props}
    />
  );
};

export default ImageWithFallback;
