import Alert from "./Alert";

export default function ErrorAlert({ message }) {
  return <Alert message={message} severity="error"/>;
}