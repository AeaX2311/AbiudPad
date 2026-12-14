import Avatar from "@mui/material/Avatar";

// The signed-in user's counters are placeholders until works, reading lists and followers exist (PROGRESS.md).
const placeholderStats = [
  [0, "Trabajos"],
  [0, "Lista lectura"],
  [0, "Seguidores"],
];

/** Grey profile banner: avatar, name, optional subtitle and `[value, label]` counters. */
export default function ProfileHeader({
  name,
  subtitle,
  stats = placeholderStats,
}) {
  return (
    <div style={{ background: "#CCCCCC", paddingTop: "108px" }}>
      <Avatar sx={{ width: "100px !important", height: "100px !important" }}>
        {name[0]}
      </Avatar>
      <h1 style={{ color: "white", textShadow: "0 0 10px rgba(0,0,0,.5)" }}>
        {name}
      </h1>
      {subtitle && <h3 style={{ color: "white" }}>{subtitle}</h3>}
      <div className="profileStats">
        {stats.map(([value, label]) => (
          <div key={label}>
            <p style={{ color: "white", marginBottom: "5px" }}>{value}</p>
            <p style={{ color: "white", marginTop: "5px" }}>{label}</p>
          </div>
        ))}
      </div>
    </div>
  );
}
