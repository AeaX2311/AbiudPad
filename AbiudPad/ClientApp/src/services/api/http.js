import { ServiceError } from "../errors";

const TOKEN_KEY = "accessToken";

/** The JWT of the signed-in user. */
export const tokenStore = {
  get: () => localStorage.getItem(TOKEN_KEY),
  set: (token) => localStorage.setItem(TOKEN_KEY, token),
  clear: () => localStorage.removeItem(TOKEN_KEY),
};

let onUnauthorized = () => {};

/** Registers the callback run when a request that carried a token gets 401 (expired or revoked session). */
export function setUnauthorizedHandler(handler) {
  onUnauthorized = handler;
}

/**
 * The only place that calls fetch. Adds the bearer token, sends objects as JSON (FormData as is),
 * parses the JSON answer (null for 204) and turns error responses (ProblemDetails) into ServiceError.
 * @param {string} path Path under /api, without the leading slash.
 * @param {{ method?: string, body?: object | FormData }} [options]
 */
export async function request(path, { method = "GET", body } = {}) {
  const token = tokenStore.get();
  const isJson = body !== undefined && !(body instanceof FormData);
  const response = await fetch(`/api/${path}`, {
    method,
    headers: {
      ...(token ? { Authorization: `Bearer ${token}` } : {}),
      ...(isJson ? { "Content-Type": "application/json" } : {}),
    },
    body: isJson ? JSON.stringify(body) : body,
  });

  if (!response.ok) {
    if (response.status === 401 && token) {
      tokenStore.clear();
      onUnauthorized();
    }
    const problem = await response.json().catch(() => null);
    throw new ServiceError(
      response.status,
      problem?.title ?? response.statusText,
    );
  }

  return response.status === 204 ? null : response.json();
}
