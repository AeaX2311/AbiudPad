import { NotAvailableNote } from "../../components/DemoNotice/DemoNotice";

export default function NotesTab() {
  return (
    <div>
      <h1>Notas</h1>
      <NotAvailableNote>
        Las notas de la historia no están disponibles en esta demo.
      </NotAvailableNote>
    </div>
  );
}
