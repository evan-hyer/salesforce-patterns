import * as p from "c/patternProxy";
it("Proxy", () => {
  const source = jest.fn(() => 0);
  const rate = p.cached(source);
  expect(rate("East")).toBe(0);
  rate("East");
  rate("West");
  expect(source).toHaveBeenCalledTimes(2);
});
