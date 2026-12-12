import { useState } from "react";
import { styled } from "@mui/material/styles";
import Box from "@mui/material/Box";
import Typography from "@mui/material/Typography";
import AddPhotoAlternateIcon from "@mui/icons-material/AddPhotoAlternate";
import { Button } from "@mui/material";

/** Cover picker with preview. Without `onChange` it only shows `currentUrl`. */
export default function CoverUpload({ currentUrl, onChange, error }) {
  const [previewUrl, setPreviewUrl] = useState(null);
  const url = previewUrl ?? currentUrl ?? null;

  const handleFileChange = (event) => {
    const file = event.target.files[0];
    if (!file) return;
    setPreviewUrl(URL.createObjectURL(file));
    onChange(file);
  };

  return (
    <>
      <Box sx={{ display: "flex", flexWrap: "wrap", width: 244, height: 400 }}>
        <Button
          style={{ width: "100%" }}
          component="label"
          aria-label="Agregar portada"
        >
          <UploadedBackgroundImage style={{ backgroundImage: `url(${url})` }} />
          <UnuploadedBackground className="MuiImageBackdrop-root" />
          <Image>
            {!url && (
              <div style={{ textAlign: "center" }}>
                <AddPhotoAlternateIcon
                  sx={{ color: "#6f6f6f", fontSize: 70 }}
                />
                <Typography variant="subtitle1" color="#6f6f6f">
                  Agregar portada
                </Typography>
              </div>
            )}
          </Image>
          {onChange && (
            <input
              type="file"
              accept="image/jpeg,image/png,image/webp"
              hidden
              onChange={handleFileChange}
            />
          )}
        </Button>
      </Box>
      {error && <p className="fieldError">{error}</p>}
    </>
  );
}

const UploadedBackgroundImage = styled("span")({
  position: "absolute",
  left: 0,
  right: 0,
  top: 0,
  bottom: 0,
  backgroundSize: "cover",
  backgroundPosition: "center 40%",
});

const Image = styled("span")(({ theme }) => ({
  position: "absolute",
  left: 0,
  right: 0,
  top: 0,
  bottom: 0,
  display: "flex",
  alignItems: "center",
  justifyContent: "center",
  color: theme.palette.common.white,
}));

const UnuploadedBackground = styled("span")(({ theme }) => ({
  position: "absolute",
  left: 0,
  right: 0,
  top: 0,
  bottom: 0,
  backgroundColor: theme.palette.common.black,
  opacity: 0.1,
  transition: theme.transitions.create("opacity"),
}));
