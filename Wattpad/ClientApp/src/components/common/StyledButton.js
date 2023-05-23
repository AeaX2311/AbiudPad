export default function StyledButton({ title, content, icon }) {
  return (
    <div className="btnStyled">
      {icon}
      <h4>{title}</h4>
      <p>{content}</p>
    </div>
  );
}
