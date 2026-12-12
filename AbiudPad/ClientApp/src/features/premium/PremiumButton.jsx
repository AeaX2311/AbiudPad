import { Link } from "react-router-dom";
import BoltIcon from "@mui/icons-material/Bolt";
import { useAuth } from "../auth/AuthContext";
import { MEMBERSHIP } from "../auth/constants";

/** Invitation to upgrade; hidden for Premium+ members. */
export default function PremiumButton() {
  const { user } = useAuth();
  if (user.membershipTier === MEMBERSHIP.premiumPlus) return null;

  return (
    <Link to="/premium" className="premiumButton">
      <div style={{ display: "flex", alignItems: "center", height: "100%" }}>
        <BoltIcon sx={{ color: "var(--ap-premium-light)" }} />
        {user.membershipTier === MEMBERSHIP.premium
          ? "Prueba Premium+"
          : "Cámbiate a Premium"}
      </div>
    </Link>
  );
}
