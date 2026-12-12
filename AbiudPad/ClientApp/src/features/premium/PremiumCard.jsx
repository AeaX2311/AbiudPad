import { useState } from "react";
import { Card } from "@mui/material";
import CardMedia from "@mui/material/CardMedia";
import CheckIcon from "@mui/icons-material/Check";
import { useAuth } from "../auth/AuthContext";
import Alert from "../../components/Alert";
import { errorMessage } from "../../services";

/** A plan: logo, price, features and the (simulated) plan change. */
export default function PremiumCard({ plan }) {
  const { changeMembership } = useAuth();
  const [alert, setAlert] = useState(null);
  const [pending, setPending] = useState(false);

  async function handleClick() {
    setPending(true);
    try {
      await changeMembership(plan.tier);
      setAlert({ message: plan.successMessage, severity: "success" });
    } catch (err) {
      setAlert({
        message: errorMessage(err, "No se pudo cambiar tu plan."),
        severity: "error",
      });
    }
    setPending(false);
  }

  return (
    <>
      <Card sx={{ maxWidth: 345 }} className="premiumCard">
        <CardMedia
          component="img"
          sx={{ width: 151 }}
          image={plan.logoUrl}
          alt="Plan Premium de AbiudPad"
        />
        <h2 style={{ color: "var(--ap-premium)" }}>{plan.cost}</h2>

        <div
          style={{
            display: "flex",
            flexDirection: "column",
            alignContent: "center",
          }}
        >
          {plan.features.map((feature) => (
            <div key={feature} className="premiumFeature">
              <CheckIcon
                sx={{ color: "var(--ap-premium)", fontWeight: "600" }}
              />
              <p className="premiumFeatureText">{feature}</p>
            </div>
          ))}
        </div>

        <button
          type="button"
          onClick={handleClick}
          disabled={pending}
          className="buyButton"
        >
          Cambiar mi plan
        </button>

        <p
          style={{
            color: "#6f6f6f",
            padding: 0,
            margin: "10px 0 0 0",
            fontSize: 12,
          }}
        >
          Cancela cuando quieras
        </p>
      </Card>
      <Alert message={alert?.message} severity={alert?.severity} />
    </>
  );
}
