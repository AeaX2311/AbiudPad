import Link from "@mui/material/Link";
import Container from "@mui/material/Container";
import AppBar from "@mui/material/AppBar";
import ResetDemoData from "../ResetDemoData";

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

// The links have no destination yet (see "Non-functional buttons and links" in PROGRESS.md).
export default function Footer() {
  return (
    <AppBar position="sticky" component="footer">
      <Container maxWidth={false} className="navbar">
        <div className="footer">
          {linkRows.map((row, rowIndex) => (
            <ul className="footerLinks" key={rowIndex}>
              {row.map((label) => (
                <li key={label}>
                  <Link
                    sx={{
                      my: 2,
                      color: "black",
                      fontSize: "13px",
                      fontWeight: "700",
                    }}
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
                            // A button, so the global `a` rule does not apply: same look by hand.
                            sx={{
                              color: "#222",
                              fontSize: "16px",
                              lineHeight: "18px",
                              fontWeight: 600,
                            }}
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
