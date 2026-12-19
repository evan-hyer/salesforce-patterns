import * as p from "c/patternSingleton";
it("Singleton", () => {
  expect(p.salesPolicy()).toBe(p.salesPolicy());
  expect(Object.isFrozen(p.salesPolicy())).toBe(true);
});
