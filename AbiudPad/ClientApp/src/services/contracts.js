// The service contracts (JSDoc only, no runtime code). Every data source in src/services/<source>/
// implements these objects with the same shapes; components and hooks only see these types.
// Every method is async and rejects with ServiceError (src/services/errors.js).

/**
 * @typedef {"Writer" | "Reader"} Role
 * @typedef {1 | 2 | 3} MembershipTier 1 Basic, 2 Premium, 3 Premium+
 *
 * @typedef {object} User
 * @property {number} id
 * @property {string} name
 * @property {string} email
 * @property {string} birthDate "yyyy-MM-dd"
 * @property {Role} role
 * @property {MembershipTier} membershipTier
 *
 * @typedef {object} Category
 * @property {number} id
 * @property {string} name
 *
 * @typedef {object} ChapterSummary
 * @property {number} id Numbered per book; ids can have gaps after a delete.
 * @property {string} title
 *
 * @typedef {object} Chapter
 * @property {number} id
 * @property {number} bookId
 * @property {string} title
 * @property {string} content Paragraphs separated by "\n".
 *
 * @typedef {object} Book
 * @property {number} id
 * @property {string} title
 * @property {string | null} coverUrl
 * @property {string} description
 * @property {number} views
 * @property {number} rating
 * @property {number} estimatedReadingHours
 * @property {boolean} isPaid
 * @property {string} updatedAt ISO date-time
 * @property {{ id: number, name: string }} author
 * @property {Category[]} categories
 * @property {ChapterSummary[]} chapters In reading order, without content.
 *
 * @typedef {object} BookInput
 * @property {string} title Up to 100 characters.
 * @property {string} description Up to 500 characters.
 * @property {boolean} isPaid
 * @property {number[]} categoryIds Ids from categoryService.list(); internal categories a book already has are kept.
 *
 * @typedef {object} ChapterInput
 * @property {string} title Up to 50 characters.
 * @property {string} content
 *
 * @typedef {object} RegisterInput
 * @property {string} name
 * @property {string} email
 * @property {string} birthDate "yyyy-MM-dd"
 * @property {string} password 6 to 100 characters.
 * @property {Role} role
 */

/**
 * @typedef {object} AuthService
 * @property {() => boolean} hasSession Whether a stored session exists (it may still be expired).
 * @property {(email: string, password: string) => Promise<void>} login Starts a session; 401 on wrong credentials.
 * @property {() => Promise<void>} logout
 * @property {(handler: () => void) => void} onSessionExpired Called when a request finds the session invalid.
 */

/**
 * @typedef {object} UserService
 * @property {() => Promise<User>} getCurrent The signed-in user; 401 without a valid session.
 * @property {(input: RegisterInput) => Promise<User>} register 409 when the e-mail is taken. Does not sign in.
 * @property {(tier: MembershipTier) => Promise<User>} changeMembership Returns the updated user.
 */

/**
 * @typedef {object} CategoryService
 * @property {() => Promise<Category[]>} list The categories a writer can pick.
 */

/**
 * @typedef {object} BookService
 * @property {() => Promise<Book[]>} list
 * @property {(bookId: number | string) => Promise<Book>} get 404 when it does not exist.
 * @property {(input: BookInput) => Promise<Book>} create Writers only; the signed-in user is the author.
 * @property {(bookId: number | string, input: BookInput) => Promise<void>} update Owner only (403).
 * @property {(bookId: number | string) => Promise<void>} remove Owner only; deletes chapters and cover too.
 * @property {(bookId: number | string, file: File | string) => Promise<string>} uploadCover Owner only; returns the new cover URL
 *   (a path or a data URL). A string must be one of `coverPresets`.
 * @property {string[]} [coverPresets] Preset cover URLs a writer can pick instead of uploading (local source only).
 * @property {(bookId: number | string, chapterId: number | string) => Promise<Chapter>} getChapter
 * @property {(bookId: number | string, input: ChapterInput) => Promise<Chapter>} createChapter Owner only.
 * @property {(bookId: number | string, chapterId: number | string, input: ChapterInput) => Promise<void>} updateChapter Owner only.
 * @property {(bookId: number | string, chapterId: number | string) => Promise<void>} removeChapter Owner only.
 */

/**
 * The signed-in user's reading list and current reads. Every method needs a session (401).
 * The api source has no endpoint for this: every call rejects with 501 and a Spanish `userMessage`.
 * @typedef {object} Library
 * @property {Book[]} readingList In the order they were added.
 * @property {{ book: Book, chapterId: number | undefined }[]} currentReads Most recent first; `chapterId` is the
 *   last chapter opened (the first one if that was deleted, undefined if the book has none).
 *
 * @typedef {object} LibraryService
 * @property {() => Promise<Library>} get
 * @property {(bookId: number | string) => Promise<void>} addToReadingList 404 for an unknown book.
 * @property {(bookId: number | string) => Promise<void>} removeFromReadingList
 * @property {(bookId: number | string, chapterId: number | string) => Promise<void>} markRead 404 for an unknown chapter.
 */

/**
 * Extras of the local (demo) source only.
 * @typedef {object} Demo
 * @property {{ reader: { email: string, password: string }, writer: { email: string, password: string } }} credentials
 *   Demo logins for the login dialog's quick-fill.
 * @property {() => void} reset Removes every AbiudPad key from local and session storage; reload afterwards.
 */

export {};
