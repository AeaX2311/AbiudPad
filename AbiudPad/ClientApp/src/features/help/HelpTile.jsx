export default function HelpTile({ title, content, icon }) {
  return (
    <div className="helpTile">
      {icon}
      <h4>{title}</h4>
      <p>{content}</p>
    </div>
  );
}
