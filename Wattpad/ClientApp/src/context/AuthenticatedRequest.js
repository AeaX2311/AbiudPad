const apiBaseUrl = "api";

export default async function makeApiAuthenticatedRequest(
  url,
  method,
  body = null,
  contentType = "application/json; charset=UTF-8",
  extraHeaders = {}
) {
  try {
    return await makeApiRequest(
      url,
      method,
      body,
      contentType,
      true,
      extraHeaders
    );
  } catch (error) {
    throw new Error(error.message);
  }
}

export async function makeApiRequest(
  url,
  method,
  body = null,
  contentType = "application/json; charset=UTF-8",
  withAuth = false,
  extraHeaders = {}
) {
  try {
    const config = {
      method: method,
      headers: {
        ...(withAuth
          ? { Authorization: `Bearer ${localStorage.getItem("accessToken")}` }
          : {}),
        ...(contentType !== "" ? { "Content-Type": contentType } : {}),
        ...extraHeaders,
      },
      ...(body != null ? { body: body } : {}),
    };

    const response = await fetch(`${apiBaseUrl}/${url}`, config);
    if (!response.ok) {
      throw new Error(`${response.status} ${response.statusText}`);
    }

    return await response.json();
  } catch (error) {
    throw new Error(`Error en la petición HTTP: ${error.message}`);
  }
}
