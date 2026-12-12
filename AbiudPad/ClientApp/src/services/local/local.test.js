import { beforeEach, describe, expect, it } from "vitest";
import { authService, bookService, demo, userService } from "./index";

const { reader, writer } = demo.credentials;
const input = {
  title: "Nueva",
  description: "",
  isPaid: false,
  categoryIds: [1],
};

describe("local services", () => {
  beforeEach(() => {
    demo.reset();
  });

  it("rejects an unknown e-mail and a wrong password with 401", async () => {
    await expect(
      authService.login("nadie@abiudpad.example", "x"),
    ).rejects.toMatchObject({ status: 401 });
    await expect(
      authService.login(reader.email, "wrong"),
    ).rejects.toMatchObject({ status: 401 });
    expect(authService.hasSession()).toBe(false);
  });

  it("blocks a reader from writer functions", async () => {
    await authService.login(reader.email, reader.password);
    expect((await userService.getCurrent()).role).toBe("Reader");
    await expect(bookService.create(input)).rejects.toMatchObject({
      status: 403,
    });
    await expect(bookService.remove(1)).rejects.toMatchObject({ status: 403 });
    await expect(
      bookService.createChapter(1, { title: "x", content: "" }),
    ).rejects.toMatchObject({ status: 403 });
  });

  it("lets a writer change only their own books", async () => {
    await authService.login(writer.email, writer.password);
    const book = await bookService.create(input);
    const chapter = await bookService.createChapter(book.id, {
      title: "Uno",
      content: "Hola",
    });
    expect((await bookService.get(book.id)).chapters).toEqual([
      { id: chapter.id, title: "Uno" },
    ]);
    // Book 2 belongs to another seed author.
    await expect(bookService.update(2, input)).rejects.toMatchObject({
      status: 403,
    });
    await bookService.remove(book.id);
    await expect(bookService.get(book.id)).rejects.toMatchObject({
      status: 404,
    });
  });

  it("reset restores the seed and clears only AbiudPad keys", async () => {
    localStorage.setItem("other-app", "kept");
    sessionStorage.setItem("abiudpad:v1:x", "gone");
    await authService.login(writer.email, writer.password);
    await bookService.update(1, input);
    expect((await bookService.get(1)).title).toBe("Nueva");
    demo.reset();
    expect(authService.hasSession()).toBe(false);
    expect(localStorage.getItem("other-app")).toBe("kept");
    expect(sessionStorage.length).toBe(0);
    await authService.login(writer.email, writer.password);
    expect((await bookService.get(1)).title).toBe("La Patrulla Cometa");
  });
});
