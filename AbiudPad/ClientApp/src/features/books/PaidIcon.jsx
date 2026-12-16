import PaidOutlinedIcon from "@mui/icons-material/PaidOutlined";

/** Marks a paid story (Premium+ only). */
export default function PaidIcon({ fontSize }) {
  return (
    <PaidOutlinedIcon
      titleAccess="Historia de paga"
      sx={{ fontSize, color: "#977516" }}
    />
  );
}
