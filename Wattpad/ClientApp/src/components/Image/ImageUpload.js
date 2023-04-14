import { useState } from "react";
import { styled } from "@mui/material/styles";
import Box from "@mui/material/Box";
import Typography from "@mui/material/Typography";
import AddPhotoAlternateIcon from "@mui/icons-material/AddPhotoAlternate";
import { Button } from "@mui/material";

const fileModel = {
  title: "",//creo que estye badshfgsjkdlfh
  url: null,
  image: null,// CREO QUE ESTE SE BVA AQUYITAR
};

export default function ImageUpload({ refImagenPortada }) {
  const [file, setFile] = useState(fileModel);

  const handleFileChange = (event) => {
    setFile({
      title: event.target.files[0].name,
      url: URL.createObjectURL(event.target.files[0]),
      image: event.target.files[0],
    });
  };

  return (
    <Box sx={{ display: "flex", flexWrap: "wrap", width: 244, height: 400 }}>
      <Button key={file.title} style={{ width: "100%" }} component="label">
        <UploadedBackgroundImage
          style={{ backgroundImage: `url(${file.url})` }}
        />
        <UnuploadedBackground className="MuiImageBackdrop-root" />
        <Image>
          {file.url == null && (
            <div style={{ textAlign: "center" }}>
              <AddPhotoAlternateIcon sx={{ color: "#6f6f6f", fontSize: 70 }} />
              <Typography variant="subtitle1" color="#6f6f6f">
                Agregar portada
              </Typography>
            </div>
          )}
        </Image>
        <input
          type="file"
          accept="image/*"
          hidden
          id="inputPortada"
          onChange={handleFileChange}
          ref={ refImagenPortada }
        />
      </Button>
    </Box>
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
