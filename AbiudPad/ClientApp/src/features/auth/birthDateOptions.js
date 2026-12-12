export const days = Array.from({ length: 31 }, (_, i) => i + 1);

/** [label, month index for Date] */
export const months = [
  "Ene",
  "Feb",
  "Mar",
  "Abr",
  "May",
  "Jun",
  "Jul",
  "Ago",
  "Sep",
  "Oct",
  "Nov",
  "Dic",
].map((label, index) => [label, index]);

/** The last 100 years, newest first. */
export const years = Array.from(
  { length: 100 },
  (_, i) => new Date().getFullYear() - i,
);
