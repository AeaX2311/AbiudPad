import { ServiceError } from "../errors";

const MAX_WIDTH = 360;
const MAX_HEIGHT = 560;
const QUALITY = 0.8;
// About 300 KB of data URL: a resized cover is usually 20–80 KB, so this only stops pathological images.
const MAX_DATA_URL_LENGTH = 400_000;

/** Shrinks an uploaded image to fit 360×560 and returns it as a WebP (or JPEG) data URL. */
export async function resizeCover(file) {
  let bitmap;
  try {
    bitmap = await createImageBitmap(file);
  } catch {
    throw new ServiceError(400, "The file is not a valid image.");
  }
  const scale = Math.min(
    1,
    MAX_WIDTH / bitmap.width,
    MAX_HEIGHT / bitmap.height,
  );
  const canvas = document.createElement("canvas");
  canvas.width = Math.round(bitmap.width * scale);
  canvas.height = Math.round(bitmap.height * scale);
  canvas.getContext("2d").drawImage(bitmap, 0, 0, canvas.width, canvas.height);
  bitmap.close();

  let url = canvas.toDataURL("image/webp", QUALITY);
  // Browsers without a WebP encoder return PNG instead; JPEG is much smaller than that.
  if (!url.startsWith("data:image/webp"))
    url = canvas.toDataURL("image/jpeg", QUALITY);
  if (url.length > MAX_DATA_URL_LENGTH)
    throw new ServiceError(
      400,
      "The cover is too large.",
      "La portada es demasiado grande incluso después de reducirla. Prueba con otra imagen.",
    );
  return url;
}
