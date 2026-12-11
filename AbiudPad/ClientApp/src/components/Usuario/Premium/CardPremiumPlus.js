import { useContext, useState } from "react";
import { WUsuarioContext } from "../../../context/WUsuarioContext";
import StyledPremiumCard from "./StyledPremiumCard";
import Alert from "../../Alertas/Alert";

export default function CardPremiumPlus() {
  const [alerta, setAlerta] = useState(null);
  const { setTipoMembresia } = useContext(WUsuarioContext);

  return (
    <>
      <StyledPremiumCard
        urlHeader="/resources/PremiumPlusLogo.svg"
        cost="$7.49/mes USD"
        details={details}
        onClick={() => {
          setAlerta("Felicidades, ya eres un usuario Premium Plus!");
          setTipoMembresia(3);
        }}
      />
      <Alert message={alerta} severity="success" />
    </>
  );
}

const details = [
  "Acceso a historias exclusivas",
  "Sin interrupcion de anuncios",
  "Historias offline ilimitadas",
  "Temas por color",
];
