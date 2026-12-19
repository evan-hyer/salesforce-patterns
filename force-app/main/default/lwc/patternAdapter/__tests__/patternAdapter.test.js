import * as p from "c/patternAdapter";
it("Adapter", () => {
  const dispatch = jest.fn();
  p.eventLog(dispatch).completed();
  expect(dispatch.mock.calls[0][0].type).toBe("quotepreviewed");
  expect(dispatch.mock.calls[0][0].detail).toBeNull();
});
