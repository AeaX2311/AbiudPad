// Self-hosted (no third-party requests); the font family is set in index.html.
import "@fontsource-variable/open-sans/wght.css";
import "./styles/index.css";
import "./styles/layout.css";
import "./styles/common.css";
import "./styles/forms.css";
import "./styles/home.css";
import "./styles/carousel.css";
import "./styles/books.css";
import "./styles/author.css";
import "./styles/premium.css";
import "./styles/help.css";
import { createRoot } from "react-dom/client";
import App from "./app/App";

createRoot(document.getElementById("root")).render(<App />);
