import * as p from "c/patternFacade";
it("Facade", async () => {
  const call = jest.fn().mockResolvedValue("90.00");
  expect(await p.preview(call, 10000, true)).toBe(90);
  expect(call).toHaveBeenCalledWith({ cents: 10000, partner: true });
  await expect(p.preview(call, 0, false)).rejects.toThrow();
  expect(call).toHaveBeenCalledTimes(1);
});
