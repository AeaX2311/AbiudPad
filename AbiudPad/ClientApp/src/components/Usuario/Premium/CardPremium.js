import { useContext, useState } from "react";
import { WUsuarioContext } from "../../../context/WUsuarioContext";
import Alert from "../../Alertas/Alert";
import StyledPremiumCard from "./StyledPremiumCard";

export default function CardPremium() {
  const [alerta, setAlerta] = useState(null);
  const { setTipoMembresia } = useContext(WUsuarioContext);

  return (
    <>
      <StyledPremiumCard
        urlHeader="/resources/PremiumLogo.svg"
        cost="$4.99/mes USD"
        details={details}
        onClick={() => {
          setTipoMembresia(2);
          setAlerta("Felicidades, ya eres un usuario Premium!");
        }}
      />
      <Alert message={alerta} severity="success" />
    </>
  );
}

const details = [
  "Sin interrupcion de anuncios",
  "Historias offline ilimitadas",
  "Temas por color",
];
