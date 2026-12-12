import { BrowserRouter } from "react-router-dom";
import { AuthProvider } from "../features/auth/AuthContext";
import { AuthDialogsProvider } from "../features/auth/AuthDialogs";
import { CategoriesProvider } from "../features/books/CategoriesContext";
import Header from "../components/layout/Header";
import Footer from "../components/layout/Footer";
import AppRoutes from "./AppRoutes";

export default function App() {
  return (
    <BrowserRouter>
      <AuthProvider>
        <CategoriesProvider>
          <AuthDialogsProvider>
            <Header />
            <AppRoutes />
            <Footer />
          </AuthDialogsProvider>
        </CategoriesProvider>
      </AuthProvider>
    </BrowserRouter>
  );
}
