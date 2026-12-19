import * as p from "c/patternFactoryMethod";
it("Factory Method", () => {
  expect(new p.Escalation().draft("Call buyer")).toEqual({
    Priority: "High",
    Subject: "Call buyer",
  });
  expect(new p.FollowUp().draft("Check").Priority).toBe("Normal");
});
