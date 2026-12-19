import * as p from "c/patternPrototype";
it("Prototype", () => {
  const old = { Id: "006", Name: "Support", StageName: "Closed Won" };
  expect(p.renew(old, "2027-01-01")).toEqual({
    Name: "Support",
    StageName: "Prospecting",
    CloseDate: "2027-01-01",
  });
  expect(old.Id).toBe("006");
});
