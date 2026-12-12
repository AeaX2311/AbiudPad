import { createContext, useContext } from "react";
import { categoryService } from "../../services";
import { useAsync } from "../../hooks/useAsync";

const CategoriesContext = createContext(null);

/** The categories writers can pick; the header menus, the book list and the book form need them. */
export function CategoriesProvider({ children }) {
  const { data, error } = useAsync(categoryService.list);
  return (
    <CategoriesContext.Provider value={{ categories: data ?? [], error }}>
      {children}
    </CategoriesContext.Provider>
  );
}

export const useCategories = () => useContext(CategoriesContext);
