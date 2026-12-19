import * as p from "c/patternStrategy";
it("Strategy", () => {
  expect(p.estimate(10000, p.partner)).toBe(9000);
  expect(p.estimate(105, p.partner)).toBe(95);
  expect(p.estimate(105, p.standard)).toBe(105);
});
