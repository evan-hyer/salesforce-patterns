export const line = (cents) => ({ total: () => cents });
export const bundle = (items) => ({
  total: () => items.reduce((sum, item) => sum + item.total(), 0),
});
