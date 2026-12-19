import * as p from "c/patternBuilder";
it("Builder", () => {
  const b = p.caseBuilder();
  expect(() => b.build()).toThrow("Subject required");
  const first = b.titled("Outage").build();
  expect(b.urgent().build().Priority).toBe("High");
  expect(first.Priority).toBeUndefined();
});
