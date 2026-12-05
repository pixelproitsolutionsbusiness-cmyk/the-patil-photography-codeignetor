import { apiClient } from "../lib/apiClient";

export const enquiryService = {
  /**
   * Sanitizes and submits a quotation enquiry to the backend.
   */
  async submitEnquiry(formData) {
    const payload = {
      ...formData,
      eventEndDate: formData.eventEndDate || formData.eventStartDate,
      budget: formData.budget !== "" && formData.budget !== null && formData.budget !== undefined
        ? Number(formData.budget)
        : null,
      services: Array.isArray(formData.services) ? formData.services : [],
      events: Array.isArray(formData.events) ? formData.events : [],
    };

    return await apiClient.post("/api/enquiries", payload);
  },

  /**
   * Submits a general contact form message.
   */
  async submitContact(contactData) {
    return await apiClient.post("/api/contacts", contactData);
  },
};
