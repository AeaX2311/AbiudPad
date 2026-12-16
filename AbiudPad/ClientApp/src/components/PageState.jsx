import { Button, Skeleton } from "@mui/material";
import MuiAlert from "@mui/material/Alert";

/** Placeholder while a page loads. */
export function PageSkeleton() {
  return <Skeleton variant="rectangular" height={1000} />;
}

/** A load failed; offers a retry when `onRetry` is given. */
export function ErrorState({
  message = "No se pudo cargar la información.",
  onRetry,
}) {
  return (
    <MuiAlert
      severity="error"
      sx={{ m: 2 }}
      action={
        onRetry && (
          <Button color="inherit" size="small" onClick={onRetry}>
            Reintentar
          </Button>
        )
      }
    >
      {message}
    </MuiAlert>
  );
}

/** Nothing to show. */
export function EmptyState({ children }) {
  return <p>{children}</p>;
}
