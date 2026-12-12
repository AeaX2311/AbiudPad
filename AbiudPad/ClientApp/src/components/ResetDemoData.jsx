import { useState } from "react";
import { demo } from "../services";
import ConfirmDialog from "./ConfirmDialog";

/**
 * "Restablecer datos de la demo". `children(open)` renders the trigger; `open` is null in api mode
 * (no demo data), so callers render no trigger then. Confirming clears the demo storage and reloads on home.
 */
export default function ResetDemoData({ children }) {
  const [open, setOpen] = useState(false);
  if (!demo) return children(null);

  function reset() {
    demo.reset();
    // A full load drops every in-memory copy (session, categories, pages) and starts from the seed.
    window.location.assign("/");
  }

  return (
    <>
      {children(() => setOpen(true))}
      <ConfirmDialog
        open={open}
        title="Restablecer datos de la demo"
        message="Se borrarán las historias, capítulos, cuentas y cambios que hiciste en esta demo, y se cerrará tu sesión. Los datos de ejemplo volverán a su estado original."
        confirmLabel="Restablecer"
        onConfirm={reset}
        onClose={() => setOpen(false)}
      />
    </>
  );
}
