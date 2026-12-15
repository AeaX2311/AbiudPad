import { describe, expect, it } from "vitest";
import {
  render,
  screen,
  waitFor,
  waitForElementToBeRemoved,
  within,
} from "@testing-library/react";
import userEvent from "@testing-library/user-event";
import App from "./App";
import { authService, bookService, demo } from "../services";

const { reader, writer } = demo.credentials;

/** Renders the whole app at `path` (pages are lazy, so query them with findBy…). */
function renderAt(path) {
  window.history.pushState({}, "", path);
  const user = userEvent.setup();
  render(<App />);
  return user;
}

async function openLogin(user) {
  // The header renders the button for desktop and for phones.
  await user.click(
    screen.getAllByRole("button", { name: "Iniciar sesión" })[0],
  );
  return screen.findByRole("dialog", { name: "Iniciar sesión en AbiudPad" });
}

describe("login dialog", () => {
  it("signs in with valid credentials", async () => {
    const user = renderAt("/");
    const dialog = await openLogin(user);
    await user.type(
      within(dialog).getByLabelText("Correo electronico"),
      writer.email,
    );
    await user.type(
      within(dialog).getByLabelText("Contraseña"),
      writer.password,
    );
    await user.click(
      within(dialog).getByRole("button", { name: "Iniciar sesión" }),
    );
    await waitForElementToBeRemoved(dialog);
    expect(authService.hasSession()).toBe(true);
  });

  it("shows an error for a wrong password", async () => {
    const user = renderAt("/");
    const dialog = await openLogin(user);
    await user.type(
      within(dialog).getByLabelText("Correo electronico"),
      reader.email,
    );
    await user.type(within(dialog).getByLabelText("Contraseña"), "incorrecta");
    await user.click(
      within(dialog).getByRole("button", { name: "Iniciar sesión" }),
    );
    expect(
      await screen.findByText(/no podemos encontrar una cuenta/),
    ).toBeInTheDocument();
    expect(authService.hasSession()).toBe(false);
  });

  it("quick-fill fills the fields without submitting", async () => {
    const user = renderAt("/");
    const dialog = await openLogin(user);
    await user.click(
      within(dialog).getByRole("button", {
        name: "Iniciar sesión como lector",
      }),
    );
    expect(within(dialog).getByLabelText("Correo electronico")).toHaveValue(
      reader.email,
    );
    expect(within(dialog).getByLabelText("Contraseña")).toHaveValue(
      reader.password,
    );
    expect(dialog).toBeInTheDocument();
    expect(authService.hasSession()).toBe(false);
  });
});

describe("writer pages", () => {
  it("creates a book", async () => {
    await authService.login(writer.email, writer.password);
    const user = renderAt("/write/new");
    await user.type(
      await screen.findByLabelText("Nombre libro"),
      "Libro de prueba",
    );
    await user.type(screen.getByLabelText("Descripción"), "Una descripción");
    await user.click(screen.getByRole("combobox", { name: /Categorías/ }));
    for (const option of (await screen.findAllByRole("option")).slice(0, 3))
      await user.click(option);
    await user.keyboard("{Escape}");
    await user.click(
      screen.getAllByRole("button", { name: /Usar portada/ })[0],
    );
    await user.click(screen.getByRole("button", { name: "Crear libro" }));
    await waitFor(() =>
      expect(window.location.pathname).toMatch(/^\/write\/\d+\/chapters\/new$/),
    );
    const books = await bookService.list();
    expect(books.map((book) => book.title)).toContain("Libro de prueba");
  });

  it("edits and deletes their book", async () => {
    await authService.login(writer.email, writer.password);
    // Book 1 belongs to the demo writer.
    const user = renderAt("/write/1");
    const title = await screen.findByLabelText("Nombre libro");
    await user.clear(title);
    await user.type(title, "Título editado");
    await user.click(screen.getByRole("button", { name: "Guardar cambios" }));
    await waitFor(() => expect(window.location.pathname).toBe("/"));
    expect((await bookService.get(1)).title).toBe("Título editado");

    window.history.pushState({}, "", "/write/1");
    window.dispatchEvent(new PopStateEvent("popstate"));
    await user.click(
      await screen.findByRole("button", { name: "Eliminar historia" }),
    );
    const confirm = await screen.findByRole("dialog", {
      name: "Eliminar historia",
    });
    await user.click(within(confirm).getByRole("button", { name: "Eliminar" }));
    await waitFor(() => expect(window.location.pathname).toBe("/my-stories"));
    await expect(bookService.get(1)).rejects.toMatchObject({ status: 404 });
  });

  it("redirects a reader away from writer routes", async () => {
    await authService.login(reader.email, reader.password);
    renderAt("/write/new");
    await waitFor(() => expect(window.location.pathname).toBe("/"));
    expect(screen.queryByText("Crear nuevo libro")).not.toBeInTheDocument();
  });
});
