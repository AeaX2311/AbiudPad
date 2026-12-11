import "../NavBar.css";

import Link from "@mui/material/Link";
import Container from "@mui/material/Container";
import AppBar from "@mui/material/AppBar";

const fakeLinks1 = [
  ["Historias pagadas", "/"],
  ["Prueba premium", "/"],
  ["Obtener la app", "/"],
  ["Idioma", "/"],
  ["Escritores", "/"],
  ["Negocio", "/"],
  ["Acerca de", "/"],
];
const fakeLinks2 = [
  ["Terminos", "/"],
  ["Privacidad", "/"],
  ["Accesibilidad", "/"],
  ["Ayuda", "/"],
];

export default function WFooterNavBar() {
  return (
    <AppBar position="sticky">
      <Container maxWidth="false" className="myNavbar">
        <div className="footer">
          <FakeLinks1 />
          <FakeLinks2 />
        </div>
      </Container>
    </AppBar>
  );
}

function FakeLinks1() {
  return (
    <ul className="ulFooter" key="1">
      {fakeLinks1.map((link, it) => (
        <li key={it}>
          <Link
            to={link[1]}
            sx={{ my: 2, color: "black", fontSize: "13px", fontWeight: "700" }}
            underline="hover"
          >
            {link[0]}
          </Link>
        </li>
      ))}
    </ul>
  );
}

function FakeLinks2() {
  return (
    <ul className="ulFooter" key="2">
      {fakeLinks2.map((link, it) => (
        <li key={it + 7}>
          <Link
            to={link[1]}
            sx={{ my: 2, color: "black", fontSize: "13px", fontWeight: "700" }}
            underline="hover"
          >
            {link[0]}
          </Link>
        </li>
      ))}
      <li key="20">© 2023 AbiudPad</li>
    </ul>
  );
}
