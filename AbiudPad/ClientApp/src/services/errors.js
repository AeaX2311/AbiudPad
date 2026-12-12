/**
 * Every service rejects with this error. `status` follows HTTP semantics in every implementation
 * (401 wrong credentials or no session, 403 not allowed, 404 not found, 409 conflict, 400 invalid input,
 * 507 browser storage full in the local source), so the UI can pick a message without knowing the data source.
 */
export class ServiceError extends Error {
  /**
   * @param {number} status
   * @param {string} message Technical detail (English).
   * @param {string} [userMessage] Spanish text for the UI when the cause needs explaining (storage full).
   */
  constructor(status, message, userMessage) {
    super(message);
    this.name = "ServiceError";
    this.status = status;
    this.userMessage = userMessage;
  }
}

/** The Spanish message to show for a failed call: the error's own when it has one, else `fallback`. */
export const errorMessage = (error, fallback) => error?.userMessage ?? fallback;
