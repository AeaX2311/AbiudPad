import { Container } from "@mui/material";
import CardPremium from "./CardPremium";
import CardPremiumPlus from "./CardPremiumPlus";

export default function Premium() {
  return (
    <>
      <div className="divCardsPremium">
        <CardPremium />
        <CardPremiumPlus />
      </div>
    </>
  );
}
