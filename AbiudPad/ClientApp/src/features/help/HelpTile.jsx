export default function HelpTile({ title, content, icon, onClick }) {
  return (
    <button type="button" className="helpTile" onClick={onClick}>
      {icon}
      <h4>{title}</h4>
      <p>{content}</p>
    </button>
  );
}
