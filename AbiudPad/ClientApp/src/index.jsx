import "./Index.css";
import { createRoot } from "react-dom/client";
import { BrowserRouter } from "react-router-dom";
import { WLibroContextProvider } from "./context/WLibroContext";
import { WUsuarioContextProvider } from "./context/WUsuarioContext";
import { WCategoriaContextProvider } from "./context/WCategoriaContext";
import React from "react";
import WEncabezadoNavbar from "./components/Navbar/WEncabezado/WEncabezadoNavbar";
import WFooterNavBar from "./components/Navbar/WFooter/WFooterNavBar";
import AppRoutes from "./components/Routes/Routes";

const rootElement = document.getElementById("root");
const root = createRoot(rootElement);

root.render(
  <BrowserRouter>
    <WUsuarioContextProvider>
      <WCategoriaContextProvider>
        <WEncabezadoNavbar />

        <WLibroContextProvider>
          <AppRoutes />
        </WLibroContextProvider>
      </WCategoriaContextProvider>
    </WUsuarioContextProvider>

    <WFooterNavBar />
  </BrowserRouter>
);
