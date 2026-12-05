import { useState, useCallback } from "react";
import { enquiryService } from "../services/enquiryService";

export const useEnquiry = () => {
  const [submitting, setSubmitting] = useState(false);
  const [successMessage, setSuccessMessage] = useState("");
  const [errorMessage, setErrorMessage] = useState("");

  const resetMessages = useCallback(() => {
    setSuccessMessage("");
    setErrorMessage("");
  }, []);

  const submit = useCallback(
    async (formData) => {
      if (submitting) return false;
      setSubmitting(true);
      resetMessages();

      try {
        await enquiryService.submitEnquiry(formData);
        setSuccessMessage("✦ Thank you for your enquiry! We will get back to you within 48 hours.");
        return true;
      } catch (err) {
        setErrorMessage(err.message || "Failed to submit enquiry. Please check your details and try again.");
        return false;
      } finally {
        setSubmitting(false);
      }
    },
    [submitting, resetMessages]
  );

  return {
    submitting,
    successMessage,
    errorMessage,
    submit,
    resetMessages,
  };
};
