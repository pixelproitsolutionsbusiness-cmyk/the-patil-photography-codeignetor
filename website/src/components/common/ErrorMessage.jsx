import React from "react";

export const ErrorMessage = ({ message = "Something went wrong.", onRetry, className = "" }) => {
  return (
    <div className={`text-center py-4 px-3 my-3 ${className}`} style={{ background: "rgba(201, 151, 74, 0.08)", borderRadius: "8px", border: "1px solid rgba(201, 151, 74, 0.25)" }}>
      <p style={{ color: "var(--cream, #f5f0e8)", margin: "0 0 12px 0", fontSize: "0.95rem" }}>
        {message}
      </p>
      {onRetry && (
        <button
          onClick={onRetry}
          className="pp-btn-ghost pp-btn-ghost--gold"
          style={{ padding: "6px 18px", fontSize: "0.85rem", cursor: "pointer" }}
        >
          Try Again
        </button>
      )}
    </div>
  );
};

export default ErrorMessage;
