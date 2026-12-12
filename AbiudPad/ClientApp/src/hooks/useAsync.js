import { useCallback, useEffect, useState } from "react";

/**
 * Runs `load` (a stable function: wrap it in useCallback) and tracks its result.
 * `loading` is true until the current `load` settles; `reload()` runs it again and keeps
 * the previous data on screen meanwhile.
 * @template T
 * @param {() => Promise<T>} load
 * @returns {{ data: T | undefined, error: Error | null, loading: boolean, reload: () => void }}
 */
export function useAsync(load) {
  const [run, setRun] = useState(0);
  const [result, setResult] = useState({ load: null, run: -1 });

  useEffect(() => {
    let active = true;
    load().then(
      (data) => active && setResult({ load, run, data, error: null }),
      (error) => active && setResult({ load, run, data: undefined, error }),
    );
    return () => {
      active = false;
    };
  }, [load, run]);

  const reload = useCallback(() => setRun((n) => n + 1), []);
  const sameLoad = result.load === load;
  return {
    data: sameLoad ? result.data : undefined,
    error: sameLoad && result.run === run ? result.error : null,
    loading: !sameLoad || result.run !== run,
    reload,
  };
}
