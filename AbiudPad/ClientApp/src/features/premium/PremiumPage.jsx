import { MEMBERSHIP } from "../auth/constants";
import PremiumCard from "./PremiumCard";

const plans = [
  {
    tier: MEMBERSHIP.premium,
    logoUrl: "/resources/PremiumLogo.svg",
    cost: "$49/mes MXN",
    features: [
      "Sin interrupcion de anuncios",
      "Historias offline ilimitadas",
      "Temas por color",
    ],
    successMessage: "Felicidades, ya eres un usuario Premium!",
  },
  {
    tier: MEMBERSHIP.premiumPlus,
    logoUrl: "/resources/PremiumPlusLogo.svg",
    cost: "$79/mes MXN",
    features: [
      "Acceso a historias exclusivas",
      "Sin interrupcion de anuncios",
      "Historias offline ilimitadas",
      "Temas por color",
    ],
    successMessage: "Felicidades, ya eres un usuario Premium Plus!",
  },
];

export default function PremiumPage() {
  return (
    <div className="premiumCards">
      {plans.map((plan) => (
        <PremiumCard key={plan.tier} plan={plan} />
      ))}
    </div>
  );
}
