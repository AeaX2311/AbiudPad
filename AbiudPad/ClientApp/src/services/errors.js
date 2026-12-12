/**
 * Every service rejects with this error. `status` follows HTTP semantics in every implementation
 * (401 wrong credentials or no session, 403 not allowed, 404 not found, 409 conflict, 400 invalid input),
 * so the UI can pick a message without knowing the data source.
 */
export class ServiceError extends Error {
  /**
   * @param {number} status
   * @param {string} message Technical detail (English); the UI shows its own Spanish text.
   */
  constructor(status, message) {
    super(message);
    this.name = "ServiceError";
    this.status = status;
  }
}
