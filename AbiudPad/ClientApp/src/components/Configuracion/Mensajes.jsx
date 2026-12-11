import React, { useState } from "react";
import { TextField, Dialog, DialogContent, DialogTitle } from "@mui/material";
import { Button, Divider } from "@mui/material";
import AddIcon from "@mui/icons-material/Add";
import "./Configuracion.css";

export default function Mensajes() {
  const [open, setOpen] = useState(false);
  const handleClickOpen = () => {
    setOpen(true);
  };
  const handleClose = () => {
    setOpen(false);
  };
  return (
    <>
      <div
        style={{
          display: "flex",
          justifyContent: "space-between",
          alignItems: "center",
        }}
      >
        <h1>Mis mensajes</h1>
        <Button
          startIcon={<AddIcon />}
          className="btnBanner"
          onClick={handleClickOpen}
        >
          Nuevo mensaje
        </Button>
      </div>
      <Divider />
      <center>
        <p>Tu no tienes mensajes</p>
      </center>

      <Dialog open={open} onClose={handleClose} id="newMessage">
        <DialogTitle className="dialogTittle">Nuevo mensaje</DialogTitle>

        <DialogContent className="dialogContent">
          <h3 className="h3Form">Enviar mensaje a:</h3>
          <TextField
            name="correoElectronico"
            type="text"
            sx={{ width: "100%" }}
            size="small"
          />
        </DialogContent>
      </Dialog>
    </>
  );
}
