import Link from "@mui/material/Link";
import Container from "@mui/material/Container";
import AppBar from "@mui/material/AppBar";
import ResetDemoData from "../ResetDemoData";
import { useNotAvailable } from "../DemoNotice/DemoNotice";

const linkRows = [
  [
    "Historias pagadas",
    "Prueba premium",
    "Obtener la app",
    "Idioma",
    "Escritores",
    "Negocio",
    "Acerca de",
  ],
  ["Terminos", "Privacidad", "Accesibilidad", "Ayuda"],
];

// Buttons, so the global `a` rule does not apply: the same look by hand.
const linkSx = {
  color: "#222",
  fontSize: "16px",
  lineHeight: "18px",
  fontWeight: 600,
};

// None of the footer destinations is part of the demo: every link shows the "not available" notice.
export default function Footer() {
  const notAvailable = useNotAvailable();
  return (
    <AppBar position="sticky" component="footer">
      <Container maxWidth={false} className="navbar">
        <div className="footer">
          {linkRows.map((row, rowIndex) => (
            <ul className="footerLinks" key={rowIndex}>
              {row.map((label) => (
                <li key={label}>
                  <Link
                    component="button"
                    onClick={notAvailable}
                    sx={linkSx}
                    underline="hover"
                  >
                    {label}
                  </Link>
                </li>
              ))}
              {rowIndex === linkRows.length - 1 && (
                <>
                  <ResetDemoData>
                    {(open) =>
                      open && (
                        <li>
                          <Link
                            component="button"
                            onClick={open}
                            sx={linkSx}
                            underline="hover"
                          >
                            Restablecer datos de la demo
                          </Link>
                        </li>
                      )
                    }
                  </ResetDemoData>
                  <li>© 2023 AbiudPad</li>
                </>
              )}
            </ul>
          ))}
        </div>
      </Container>
    </AppBar>
  );
}
