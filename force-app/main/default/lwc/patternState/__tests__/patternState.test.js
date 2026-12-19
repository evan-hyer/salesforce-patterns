import * as p from "c/patternState";
it("State", () => {
  const request = p.approval();
  expect(request.submit()).toBe(true);
  expect(request.submit()).toBe(false);
});
