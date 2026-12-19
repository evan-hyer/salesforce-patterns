export function quotes() {
  const listeners = new Set();
  return {
    subscribe(fn) {
      listeners.add(fn);
      return () => listeners.delete(fn);
    },
    publish(amount) {
      [...listeners].forEach((fn) => fn(amount));
    },
  };
}
