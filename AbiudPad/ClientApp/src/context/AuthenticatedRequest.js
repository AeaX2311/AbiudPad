// Absolute: pages live at nested paths (/AgregarCapitulo/5) and there is no <base> tag since Vite.
const apiBaseUrl = "/api";

export default async function makeApiAuthenticatedRequest(
  url,
  method,
  body = null,
  contentType = "application/json; charset=UTF-8"
) {
  try {
    return await makeApiRequest(url, method, body, contentType, true);
  } catch (error) {
    throw new Error(error.message);
  }
}

export async function makeApiRequest(
  url,
  method,
  body = null,
  contentType = "application/json; charset=UTF-8",
  withAuth = false
) {
  try {
    const config = {
      method: method,
      headers: {
        ...(withAuth
          ? { Authorization: `Bearer ${localStorage.getItem("accessToken")}` }
          : {}),
        ...(contentType !== "" ? { "Content-Type": contentType } : {}),
      },
      ...(body != null ? { body: body } : {}),
    };

    const response = await fetch(`${apiBaseUrl}/${url}`, config);
    if (!response.ok) {
      throw new Error(`${response.status} ${response.statusText}`);
    }

    // 204 No Content (updates and deletes) has no body to parse.
    return response.status === 204 ? null : await response.json();
  } catch (error) {
    throw new Error(`Error en la petición HTTP: ${error.message}`);
  }
}
