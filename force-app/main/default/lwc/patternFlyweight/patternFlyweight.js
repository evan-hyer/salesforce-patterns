const pool = new Map();
export function currency(code) {
  const key = code.toUpperCase();
  if (!["USD", "EUR"].includes(key)) return null;
  if (!pool.has(key)) pool.set(key, Object.freeze({ code: key }));
  return pool.get(key);
}
