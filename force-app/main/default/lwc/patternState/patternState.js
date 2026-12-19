export function approval() {
  const pending = { submit: () => pending };
  let state = { submit: () => pending };
  return {
    submit() {
      const prior = state;
      state = state.submit();
      return prior !== state;
    },
  };
}
