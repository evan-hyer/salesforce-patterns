import * as p from "c/patternObserver";
it("Observer", () => {
  const bus = p.quotes(),
    fn = jest.fn();
  const stop = bus.subscribe(fn);
  bus.publish(75);
  stop();
  bus.publish(90);
  expect(fn).toHaveBeenCalledWith(75);
  expect(fn).toHaveBeenCalledTimes(1);
});
