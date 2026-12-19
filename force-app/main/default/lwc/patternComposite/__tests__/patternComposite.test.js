import * as p from "c/patternComposite";
it("Composite", () => {
  expect(p.bundle([]).total()).toBe(0);
  expect(p.bundle([p.bundle([p.line(3000)]), p.line(500)]).total()).toBe(3500);
});
