import * as p from "c/patternCommand";
it("Command", () => {
  const ticket = { Priority: "Low" };
  const command = p.escalate(ticket);
  expect(command.execute().Priority).toBe("High");
  expect(ticket.Priority).toBe("Low");
});
