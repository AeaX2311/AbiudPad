import { Suspense } from "react";
import { Navigate, Outlet } from "react-router-dom";
import { Container } from "@mui/material";
import { useAuth } from "../features/auth/AuthContext";
import { PageSkeleton } from "../components/PageState";

/** Signed-in users only. Waits for the stored session to be validated, so a hard refresh keeps the page. */
export function RequireAuth() {
  const { user, loading } = useAuth();
  if (loading) return null;
  // A new Suspense boundary here (not only the one in AppRoutes) lets the header update commit at once
  // when the session resolves, instead of waiting for the page chunk.
  return user ? (
    <Suspense fallback={<PageSkeleton />}>
      <Outlet />
    </Suspense>
  ) : (
    <Navigate to="/" replace />
  );
}

/** Users with this role only (UX only: the API enforces roles and ownership). Nest inside RequireAuth. */
export function RequireRole({ role }) {
  const { user } = useAuth();
  return user?.role === role ? <Outlet /> : <Navigate to="/" replace />;
}

/** The white boxed page layout most pages use. Its own Suspense keeps the loading skeleton inside the box, so the page does not shift when it arrives. */
export function PageContainer() {
  return (
    <Container maxWidth="lg" className="appContainer">
      <Suspense fallback={<PageSkeleton />}>
        <Outlet />
      </Suspense>
    </Container>
  );
}
