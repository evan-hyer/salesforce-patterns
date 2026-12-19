import * as p from "c/patternDecorator";
it("Decorator", () => {
  const ground = () => 1000;
  expect(p.insured(ground)()).toBe(1300);
  expect(ground()).toBe(1000);
});
