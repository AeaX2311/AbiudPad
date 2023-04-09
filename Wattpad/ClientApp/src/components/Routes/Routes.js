import { Routes, Route } from "react-router-dom";
import { rutasProtegidas } from "./data/RutasProtegidas";
import ProtectedRoute from "./ProtectedRoute";
import NotFound from "../Pages/NotFound";
import Home from "../Home/Home";

export default function AppRoutes() {
  return (
    <Routes>
      <Route path="/" element={<Home />} />
      <Route path="*" element={<NotFound />} />

      {rutasProtegidas.map((ruta) => (
        <Route
          key={ruta.path}
          path={ruta.path}
          element={
            <ProtectedRoute
              withAutorRol={ruta.withAutorRol}
              container={ruta.container}
            >
              {ruta.component}
            </ProtectedRoute>
          }
        />
      ))}
    </Routes>
  );
}
