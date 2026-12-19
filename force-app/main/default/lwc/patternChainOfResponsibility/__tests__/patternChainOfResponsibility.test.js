import * as p from "c/patternChainOfResponsibility";
it("Chain of Responsibility", () => {
  const route = p.approver("Rep", 5, p.approver("Manager", 20));
  expect([5, 6, 21].map(route)).toEqual(["Rep", "Manager", "Review"]);
});
