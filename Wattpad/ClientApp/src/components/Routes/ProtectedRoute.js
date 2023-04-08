import { Navigate } from "react-router-dom";

export default function ProtectedRoute({ rendered, children }) {
  if (rendered) return children;
  else return <Navigate to="/" />;
}
