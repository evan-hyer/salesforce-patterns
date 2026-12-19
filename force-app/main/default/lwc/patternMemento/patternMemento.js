export function editor() {
  let discount = 0;
  return {
    set(value) {
      discount = value;
    },
    read: () => discount,
    save() {
      const saved = discount;
      return () => {
        discount = saved;
      };
    },
  };
}
