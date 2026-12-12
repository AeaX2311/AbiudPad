import { Navigate, Outlet } from "react-router-dom";
import { Container } from "@mui/material";
import { useAuth } from "../features/auth/AuthContext";
import { PageSkeleton } from "../components/PageState";

/** Signed-in users only. Waits for the stored session to be validated, so a hard refresh keeps the page. */
export function RequireAuth() {
  const { user, loading } = useAuth();
  if (loading) return <PageSkeleton />;
  return user ? <Outlet /> : <Navigate to="/" replace />;
}

/** Users with this role only (UX only: the API enforces roles and ownership). Nest inside RequireAuth. */
export function RequireRole({ role }) {
  const { user } = useAuth();
  return user?.role === role ? <Outlet /> : <Navigate to="/" replace />;
}

/** The white boxed page layout most pages use. */
export function PageContainer() {
  return (
    <Container maxWidth="lg" className="appContainer">
      <Outlet />
    </Container>
  );
}
