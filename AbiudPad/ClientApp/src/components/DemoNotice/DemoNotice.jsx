import {
  createContext,
  useContext,
  useEffect,
  useMemo,
  useRef,
  useState,
} from "react";
import Button from "@mui/material/Button";
import Snackbar from "@mui/material/Snackbar";
import ResetDemoData from "../ResetDemoData";
import { DEMO_NOTICE } from "./demoNotice.config";
import "./DemoNotice.css";

// Namespaced: the demo reset clears every `abiudpad:` key, so the bar shows again after it.
const STORAGE_KEY = "abiudpad:demoNoticeClosed";
const NOT_AVAILABLE = "No disponible en esta demo";

// No-op default, so components still render without the provider (unit tests).
const DemoNoticeContext = createContext({
  openDetails() {},
  notAvailable() {},
});

/** `openDetails()` opens the demo dialog; `notAvailable` (an onClick handler) shows "No disponible en esta demo". */
export const useDemoNotice = () => useContext(DemoNoticeContext);
export const useNotAvailable = () => useDemoNotice().notAvailable;

function wasClosed() {
  try {
    return sessionStorage.getItem(STORAGE_KEY) === "1";
  } catch {
    return false; // no storage: show it anyway
  }
}

/** Demo bar + details dialog + the shared "not available" snackbar. Mount once at the app root. */
export function DemoNoticeProvider({ children, notice = DEMO_NOTICE }) {
  const [barVisible, setBarVisible] = useState(() => !wasClosed());
  const [snackbarOpen, setSnackbarOpen] = useState(false);
  const barRef = useRef(null);
  const dialogRef = useRef(null);
  // The control that showed the snackbar, to get focus back after the dialog (the snackbar is gone by then).
  const triggerRef = useRef(null);

  // Reserves room below the body equal to the bar height.
  useEffect(() => {
    if (!barRef.current) return;
    const root = document.documentElement;
    const observer = new ResizeObserver(([entry]) =>
      root.style.setProperty(
        "--demo-bar-height",
        `${entry.target.offsetHeight}px`,
      ),
    );
    observer.observe(barRef.current);
    document.body.classList.add("has-demo-bar");
    return () => {
      observer.disconnect();
      document.body.classList.remove("has-demo-bar");
      root.style.removeProperty("--demo-bar-height");
    };
  }, [barVisible, notice]);

  const value = useMemo(
    () => ({
      openDetails() {
        const dialog = dialogRef.current;
        if (dialog && !dialog.open) dialog.showModal();
      },
      notAvailable(event) {
        triggerRef.current = event?.currentTarget ?? null;
        setSnackbarOpen(true);
      },
    }),
    [],
  );

  function closeBar() {
    setBarVisible(false);
    try {
      sessionStorage.setItem(STORAGE_KEY, "1");
    } catch {
      /* ignore */
    }
  }

  function closeSnackbar(event, reason) {
    if (reason !== "clickaway") setSnackbarOpen(false);
  }

  return (
    <DemoNoticeContext.Provider value={value}>
      {children}

      {notice && barVisible && (
        <div className="demo-bar" role="note" ref={barRef}>
          <span className="demo-bar__badge">Demo</span>
          <span className="demo-bar__text">{notice.summary}</span>
          <button
            type="button"
            className="demo-bar__more"
            aria-haspopup="dialog"
            onClick={value.openDetails}
          >
            {notice.moreLabel}
          </button>
          <button
            type="button"
            className="demo-bar__close"
            aria-label="Cerrar aviso"
            onClick={closeBar}
          >
            ×
          </button>
        </div>
      )}

      {notice && (
        // Backdrop clicks land on the <dialog> itself (the body fills the box): close then. Escape is native.
        // eslint-disable-next-line jsx-a11y/click-events-have-key-events, jsx-a11y/no-noninteractive-element-interactions
        <dialog
          ref={dialogRef}
          className="demo-dialog"
          aria-labelledby="demo-dialog-title"
          onClick={(e) =>
            e.target === e.currentTarget && e.currentTarget.close()
          }
          onClose={() => {
            if (document.activeElement === document.body)
              triggerRef.current?.focus();
          }}
        >
          <div className="demo-dialog__body">
            <div className="demo-dialog__thread" />
            <h2 id="demo-dialog-title" className="demo-dialog__title">
              {notice.title}
            </h2>
            {notice.paragraphs.map((text) => (
              <p key={text} className="demo-dialog__text">
                {text}
              </p>
            ))}
            <div className="demo-dialog__actions">
              <button
                type="button"
                className="demo-dialog__close"
                onClick={() => dialogRef.current.close()}
              >
                {notice.closeLabel}
              </button>
              <a
                className="demo-dialog__link"
                href={notice.repository.url}
                target="_blank"
                rel="noopener noreferrer"
              >
                {notice.repository.label}
              </a>
              <ResetDemoData>
                {(open) =>
                  open && (
                    <button
                      type="button"
                      className="demo-dialog__link demo-dialog__reset"
                      onClick={() => {
                        // The MUI confirmation cannot sit above a modal <dialog> (top layer, rest inert).
                        dialogRef.current.close();
                        open();
                      }}
                    >
                      {notice.resetLabel}
                    </button>
                  )
                }
              </ResetDemoData>
            </div>
            <p className="demo-dialog__legal">{notice.legal}</p>
          </div>
        </dialog>
      )}

      {/* Always mounted, so screen readers announce the change; the snackbar is the visual part. */}
      <div role="status" aria-live="polite" className="demo-sr-only">
        {snackbarOpen ? NOT_AVAILABLE : ""}
      </div>
      <Snackbar
        open={snackbarOpen}
        autoHideDuration={6000}
        onClose={closeSnackbar}
        message={NOT_AVAILABLE}
        ContentProps={{ role: "presentation" }}
        action={
          <Button
            size="small"
            className="demo-snackbar__action"
            onClick={() => {
              setSnackbarOpen(false);
              value.openDetails();
            }}
          >
            Más información
          </Button>
        }
        // Above the demo bar while it is shown.
        sx={{
          bottom: {
            xs: "calc(var(--demo-bar-height, 0px) + 8px)",
            sm: "calc(var(--demo-bar-height, 0px) + 24px)",
          },
        }}
      />
    </DemoNoticeContext.Provider>
  );
}

/** A line saying a section is not part of the demo, with the "Más información" link. */
export function NotAvailableNote({ children }) {
  const { openDetails } = useDemoNotice();
  return (
    <p>
      {children}{" "}
      <Button size="small" onClick={openDetails}>
        Más información
      </Button>
    </p>
  );
}
