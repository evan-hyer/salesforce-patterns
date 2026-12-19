import * as p from "c/patternVisitor";
it("Visitor", () => {
  expect(
    [p.call({ Subject: "buyer" }), p.meeting({ Subject: "team" })].map((item) =>
      item.accept(p.labels),
    ),
  ).toEqual(["Call buyer", "Meet team"]);
});
