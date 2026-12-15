import { Link } from "react-router-dom";
import AppBar from "@mui/material/AppBar";
import Box from "@mui/material/Box";
import Button from "@mui/material/Button";
import IconButton from "@mui/material/IconButton";
import ArrowDropDownIcon from "@mui/icons-material/ArrowDropDown";
import AutoStoriesOutlinedIcon from "@mui/icons-material/AutoStoriesOutlined";
import DriveFileRenameOutlineOutlinedIcon from "@mui/icons-material/DriveFileRenameOutlineOutlined";
import ForumOutlinedIcon from "@mui/icons-material/ForumOutlined";
import HomeOutlinedIcon from "@mui/icons-material/HomeOutlined";
import SearchIcon from "@mui/icons-material/Search";
import { useAuth } from "../../features/auth/AuthContext";
import { AuthDialogButton } from "../../features/auth/AuthDialogs";
import { useCategories } from "../../features/books/CategoriesContext";
import PremiumButton from "../../features/premium/PremiumButton";
import SearchField from "../../features/search/SearchField";
import NavMenu from "./NavMenu";
import UserMenu from "./UserMenu";

// The book that holds the community announcements (seed data).
const COMMUNITY_BOOK = "/books/16";

const writeItems = [
  { label: "Crear nueva historia", to: "/write/new" },
  { label: "Ver mis historias", to: "/my-stories" },
];

/** Top bar. Desktop and mobile share the menus; only their triggers differ. */
export default function Header() {
  const { user, isWriter } = useAuth();
  const { categories } = useCategories();
  const readItems = categories.map((category) => ({
    label: category.name,
    to: `/categories/${category.id}`,
  }));

  return (
    <>
      <AppBar position="sticky">
        <div className="navbar">
          <Box
            sx={{ display: { xs: "none", md: "flex" } }}
            className="headerDesktop"
          >
            <div>
              <Button
                component={Link}
                to="/"
                variant="text"
                size="small"
                style={{ display: "inline-flex", flexDirection: "column" }}
              >
                <img
                  src="/resources/Logo.svg"
                  width="150"
                  height="43"
                  alt="AbiudPad"
                />
              </Button>
              {user && (
                <>
                  <NavMenu
                    id="read-menu"
                    items={readItems}
                    trigger={(props) => (
                      <button type="button" className="headerLink" {...props}>
                        Leer
                      </button>
                    )}
                  />
                  <Link to={COMMUNITY_BOOK} className="headerLink">
                    Comunidad
                  </Link>
                  <SearchField className="headerSearch" />
                </>
              )}
            </div>
            <div className="headerActions">
              {user && <PremiumButton />}
              {user === null && (
                <>
                  <AuthDialogButton dialog="register" />
                  <AuthDialogButton dialog="login" />
                </>
              )}
              {isWriter && (
                <NavMenu
                  id="write-menu"
                  items={writeItems}
                  trigger={(props) => (
                    <button type="button" className="headerLink" {...props}>
                      <div style={{ display: "flex", alignItems: "center" }}>
                        Escribir
                        <ArrowDropDownIcon />
                      </div>
                    </button>
                  )}
                />
              )}
              {user && <UserMenu />}
            </div>
          </Box>

          <Box
            sx={{ display: { xs: "flex", md: "none" } }}
            className="headerMobile"
          >
            <Button
              component={Link}
              to="/"
              variant="text"
              size="small"
              aria-label="Inicio"
              style={{ display: "inline-flex", flexDirection: "column" }}
            >
              <HomeOutlinedIcon />
            </Button>
            {user && (
              <>
                <NavMenu
                  id="read-menu-mobile"
                  items={readItems}
                  trigger={(props) => (
                    <IconButton
                      size="large"
                      color="inherit"
                      aria-label="Leer"
                      {...props}
                    >
                      <AutoStoriesOutlinedIcon />
                    </IconButton>
                  )}
                />
                <IconButton
                  component={Link}
                  to={COMMUNITY_BOOK}
                  color="primary"
                  aria-label="Comunidad"
                >
                  <ForumOutlinedIcon />
                </IconButton>
                <IconButton
                  component={Link}
                  to="/search"
                  color="primary"
                  aria-label="Buscar"
                >
                  <SearchIcon />
                </IconButton>
              </>
            )}
            {isWriter && (
              <NavMenu
                id="write-menu-mobile"
                items={writeItems}
                trigger={(props) => (
                  <button
                    type="button"
                    className="headerLink"
                    aria-label="Escribir"
                    {...props}
                  >
                    <DriveFileRenameOutlineOutlinedIcon />
                  </button>
                )}
              />
            )}
            <div className="headerActionsMobile">
              {user === null && (
                <>
                  <AuthDialogButton dialog="register" />
                  <AuthDialogButton dialog="login" />
                </>
              )}
              {user && <UserMenu />}
            </div>
          </Box>
        </div>
      </AppBar>
      <Box
        sx={{
          display: { xs: "flex", md: "none" },
          backgroundColor: "white",
          alignItems: "center",
          justifyContent: "center",
          marginTop: 1,
          marginBottom: 1,
        }}
      >
        {user && <PremiumButton />}
        {/* While a stored session is checked, keep the row's height so the page does not shift down. */}
        {user === undefined && (
          <span className="premiumButton" style={{ visibility: "hidden" }} />
        )}
      </Box>
    </>
  );
}
