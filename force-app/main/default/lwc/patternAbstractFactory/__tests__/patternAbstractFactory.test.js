import * as p from "c/patternAbstractFactory";
it("Abstract Factory", () => {
  expect(p.intake(p.partner)).toEqual([
    { LeadSource: "Partner Referral" },
    { Subject: "Call partner" },
  ]);
  expect(p.intake(p.web)[1].Subject).toBe("Email buyer");
});
