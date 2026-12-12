import Avatar from "@mui/material/Avatar";

// The counters are placeholders until works, reading lists and followers exist (PROGRESS.md).
const stats = ["Trabajos", "Lista lectura", "Seguidores"];

export default function ProfileHeader({ user }) {
  return (
    <div style={{ background: "#CCCCCC", paddingTop: "108px" }}>
      <Avatar sx={{ width: "100px !important", height: "100px !important" }}>
        {user.name[0]}
      </Avatar>
      <h1 style={{ color: "white", textShadow: "0 0 10px rgba(0,0,0,.5)" }}>
        {user.name}
      </h1>
      <h3 style={{ color: "white" }}>{user.email}</h3>
      <div className="profileStats">
        {stats.map((label) => (
          <div key={label}>
            <p style={{ color: "white", marginBottom: "5px" }}>0</p>
            <p style={{ color: "white", marginTop: "5px" }}>{label}</p>
          </div>
        ))}
      </div>
    </div>
  );
}
