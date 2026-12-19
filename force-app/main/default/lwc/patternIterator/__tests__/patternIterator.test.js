import * as p from "c/patternIterator";
it("Iterator", () => {
  expect([
    ...p.openTasks([{ Status: "Completed" }, { Subject: "Call" }]),
  ]).toEqual([{ Subject: "Call" }]);
});
