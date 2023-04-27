import Avatar from "@mui/material/Avatar";

export default function EncabezadoPerfil({ usuario }) {
  return (
    <div style={{ background: "#CCCCCC", paddingTop: "108px" }}>
      <Avatar sx={{ width: "100px !important", height: "100px !important" }}>
        {usuario.nombre[0]}
      </Avatar>
      <h1 style={{ color: "white", textShadow: "0 0 10px rgba(0,0,0,.5)" }}>
        {usuario.nombre}
      </h1>
      <h3 style={{ color: "white" }}>{usuario.correoElectronico}</h3>
      <AyudaLectura />
    </div>
  );
}

export function AyudaLectura() {
  return (
    <div className="listaLectura">
      <ItemAyuda texto="Trabajos" numero={0} />
      <ItemAyuda texto="Lista lectura" numero={0} />
      <ItemAyuda texto="Seguidores" numero={0} />
    </div>
  );
}

export function ItemAyuda({ texto, numero }) {
  return (
    <div>
      <p style={{ color: "white", marginBottom: "5px" }}>{numero}</p>
      <p style={{ color: "white", marginTop: "5px" }}>{texto}</p>
    </div>
  );
}
