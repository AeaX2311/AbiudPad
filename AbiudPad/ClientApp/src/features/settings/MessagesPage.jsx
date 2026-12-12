import { useState } from "react";
import { TextField, Dialog, DialogContent, DialogTitle } from "@mui/material";
import { Button, Divider } from "@mui/material";
import AddIcon from "@mui/icons-material/Add";

// Messaging is not implemented: the dialog has no send action yet (PROGRESS.md).
export default function MessagesPage() {
  const [open, setOpen] = useState(false);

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
          className="accentButton"
          onClick={() => setOpen(true)}
        >
          Nuevo mensaje
        </Button>
      </div>
      <Divider />
      <p className="centered">Tu no tienes mensajes</p>

      <Dialog open={open} onClose={() => setOpen(false)} id="newMessageDialog">
        <DialogTitle className="dialogTitle">Nuevo mensaje</DialogTitle>
        <DialogContent className="dialogContent">
          <label className="formLabel" htmlFor="message-recipient">
            Enviar mensaje a:
          </label>
          <TextField
            id="message-recipient"
            type="email"
            sx={{ width: "100%" }}
            size="small"
          />
        </DialogContent>
      </Dialog>
    </>
  );
}
