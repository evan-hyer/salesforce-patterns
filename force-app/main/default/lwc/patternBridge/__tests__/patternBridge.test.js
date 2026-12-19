import * as p from "c/patternBridge";
it("Bridge", () => {
  expect(new p.Urgent((x) => "Email " + x).send("Recall")).toBe(
    "Email URGENT Recall",
  );
  expect(new p.Notice((x) => "SMS " + x).send("Ready")).toBe("SMS Ready");
});
