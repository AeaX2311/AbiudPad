import { useEffect, useState } from "react";
import Snackbar from "@mui/material/Snackbar";
import MuiAlert from "@mui/material/Alert";

export default function Alert ({ message, severity }) {
  const [open, setOpen] = useState(false);

  useEffect(() => {
    setOpen(message != null && message !== "");
  }, [message]);

  const handleClose = (event, reason) => {
    // if (reason === "clickaway") return;
    setOpen(false);
  };

  return (
    <Snackbar open={open} autoHideDuration={6000} onClose={handleClose}>
      <MuiAlert onClose={handleClose} severity={severity} variant="filled">
        {message}
      </MuiAlert>
    </Snackbar>
  );
};