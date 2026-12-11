import { Card } from "@mui/material";
import CardMedia from "@mui/material/CardMedia";
import CheckIcon from "@mui/icons-material/Check";

export default function StyledPremiumCard({
  urlHeader,
  cost,
  details,
  onClick,
}) {
  return (
    <Card sx={{ maxWidth: 345 }} className="premiumCard">
      <CardMedia
        component="img"
        sx={{ width: 151 }}
        image={urlHeader}
        alt="Plan Premium de AbiudPad"
      />
      <h2 style={{ color: "var(--ap-premium)" }}>{cost}</h2>

      <div
        style={{
          display: "flex",
          flexDirection: "column",
          alignContent: "center",
        }}
      >
        {details.map((detail, index) => (
          <StyledDetail key={index} detail={detail} />
        ))}
      </div>

      <button onClick={onClick} className="btnComprar">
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
  );
}

function StyledDetail({ detail }) {
  return (
    <div className="divDetail">
      <CheckIcon sx={{ color: "var(--ap-premium)", fontWeight: "600" }} />
      <p className="divText">{detail}</p>
    </div>
  );
}
