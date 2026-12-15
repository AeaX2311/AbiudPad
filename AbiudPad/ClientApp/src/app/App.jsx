import { BrowserRouter } from "react-router-dom";
import { AuthProvider } from "../features/auth/AuthContext";
import { AuthDialogsProvider } from "../features/auth/AuthDialogs";
import { CategoriesProvider } from "../features/books/CategoriesContext";
import Header from "../components/layout/Header";
import Footer from "../components/layout/Footer";
import AppRoutes from "./AppRoutes";
import { DemoNoticeProvider } from "../components/DemoNotice/DemoNotice";

export default function App() {
  return (
    <BrowserRouter>
      <DemoNoticeProvider>
        <AuthProvider>
          <CategoriesProvider>
            <AuthDialogsProvider>
              <Header />
              <main>
                <AppRoutes />
              </main>
              <Footer />
            </AuthDialogsProvider>
          </CategoriesProvider>
        </AuthProvider>
      </DemoNoticeProvider>
    </BrowserRouter>
  );
}
