import { useState } from "react";
import Dialog from "@mui/material/Dialog";
import Link from "@mui/material/Link";
import Box from "@mui/material/Box";
import TarjetaLibro from "../Listado/TarjetaLibro";
import PaidOutlinedIcon from "@mui/icons-material/PaidOutlined";

export default function DetalleLibroDialog({ libro }) {
  //Dialogo
  const [open, setOpen] = useState(false);
  const handleClickOpen = () => {
    setOpen(true);
  };
  const handleClose = () => {
    setOpen(false);
  };

  return (
    <>
      <Box>
        <Link
          noWrap
          variant="subtitle1"
          sx={{ fontWeight: "600", overflow: "hidden", maxHeight: 20 }}
          underline="hover"
          color="#222"
          onClick={handleClickOpen}
        >
          <div style={{ display: "flex", alignItems: "center" }}>
            {libro.esHistoriaPagada && (
              <PaidOutlinedIcon sx={{ fontSize: "1.1em", color: '#977516' }} />
            )}
            {libro.nombre}
          </div>
        </Link>
      </Box>

      <Dialog
        open={open}
        onClose={handleClose}
        sx={{
          width: "700px !important",
          marginLeft: "calc((100% - 700px) / 2) !important",
        }}
      >
        <TarjetaLibro libro={libro} multiplicador={2} />
      </Dialog>
    </>
  );
}
