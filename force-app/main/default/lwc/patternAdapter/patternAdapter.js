export function eventLog(dispatch) {
  return { completed: () => dispatch(new CustomEvent("quotepreviewed")) };
}
