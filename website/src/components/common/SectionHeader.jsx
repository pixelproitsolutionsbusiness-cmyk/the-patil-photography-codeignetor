import React from "react";

export const SectionHeader = ({ eyebrow, title, subtitle, theme = "dark", className = "" }) => {
  const isLight = theme === "light";

  return (
    <div className={`pp-section-head ${isLight ? "pp-section-head--light" : ""} ${className}`} data-aos="fade-up">
      {eyebrow && <span className="pp-eyebrow">{eyebrow}</span>}
      {title && <h2 className="pp-section-title">{title}</h2>}
      {subtitle && <p className="pp-section-sub">{subtitle}</p>}
    </div>
  );
};

export default SectionHeader;
