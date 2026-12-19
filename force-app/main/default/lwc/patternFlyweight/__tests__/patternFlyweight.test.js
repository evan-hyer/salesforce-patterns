import * as p from "c/patternFlyweight";
it("Flyweight", () => {
  expect(p.currency("usd")).toBe(p.currency("USD"));
  expect(p.currency("ABC")).toBeNull();
});
