import Button from "@mui/material/Button";
import Dialog from "@mui/material/Dialog";
import DialogActions from "@mui/material/DialogActions";
import DialogContent from "@mui/material/DialogContent";
import DialogContentText from "@mui/material/DialogContentText";
import DialogTitle from "@mui/material/DialogTitle";

/** Asks before a destructive action. */
export default function ConfirmDialog({
  open,
  title,
  message,
  confirmLabel,
  pending = false,
  onConfirm,
  onClose,
}) {
  return (
    <Dialog open={open} onClose={pending ? undefined : onClose}>
      <DialogTitle className="dialogTitle">{title}</DialogTitle>
      <DialogContent>
        <DialogContentText className="dialogText">{message}</DialogContentText>
      </DialogContent>
      <DialogActions>
        <Button onClick={onClose} disabled={pending}>
          Cancelar
        </Button>
        <Button onClick={onConfirm} disabled={pending} color="error">
          {confirmLabel}
        </Button>
      </DialogActions>
    </Dialog>
  );
}
