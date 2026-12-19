export const approver =
  (name, cap, next = () => "Review") =>
  (pct) =>
    pct <= cap ? name : next(pct);
