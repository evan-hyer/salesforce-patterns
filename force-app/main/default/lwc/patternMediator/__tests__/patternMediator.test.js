import * as p from "c/patternMediator";
it("Mediator", () => {
  const ticket = jest.fn(),
    work = jest.fn();
  p.desk(ticket, work).escalate("Refund");
  expect(ticket).toHaveBeenCalledWith({ Priority: "High" });
  expect(work).toHaveBeenCalledWith({ Subject: "Review Refund" });
});
