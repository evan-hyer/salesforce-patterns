export function cached(rate) {
  const rates = new Map();
  return (zone) => {
    if (!rates.has(zone)) rates.set(zone, rate(zone));
    return rates.get(zone);
  };
}
