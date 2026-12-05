import React from "react";

export const LoadingSpinner = ({ label = "Loading...", fullScreen = false }) => {
  const content = (
    <div className="d-flex flex-column align-items-center justify-content-center p-4" role="status" aria-live="polite">
      <div className="spinner-border text-warning" style={{ width: "2.5rem", height: "2.5rem", borderWidth: "0.2rem" }}>
        <span className="visually-hidden">{label}</span>
      </div>
      {label && <p className="mt-3 text-muted" style={{ fontFamily: "var(--ff-body)", fontSize: "0.95rem" }}>{label}</p>}
    </div>
  );

  if (fullScreen) {
    return (
      <div className="d-flex justify-content-center align-items-center" style={{ minHeight: "60vh", width: "100%" }}>
        {content}
      </div>
    );
  }

  return content;
};

export default LoadingSpinner;
