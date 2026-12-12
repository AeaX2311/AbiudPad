import { useState } from "react";
import Snackbar from "@mui/material/Snackbar";
import MuiAlert from "@mui/material/Alert";

/** A snackbar that opens every time `message` changes to a non-empty value. */
export default function Alert({ message, severity = "error" }) {
  const [shownMessage, setShownMessage] = useState(message);
  const [open, setOpen] = useState(Boolean(message));
  if (message !== shownMessage) {
    setShownMessage(message);
    setOpen(Boolean(message));
  }

  const handleClose = (event, reason) => {
    if (reason === "clickaway") return;
    setOpen(false);
  };

  return (
    <Snackbar open={open} autoHideDuration={3000} onClose={handleClose}>
      <MuiAlert onClose={handleClose} severity={severity} variant="filled">
        {message}
      </MuiAlert>
    </Snackbar>
  );
}
