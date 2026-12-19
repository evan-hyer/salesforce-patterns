import * as p from "c/patternMemento";
it("Memento", () => {
  const draft = p.editor();
  draft.set(5);
  const undo = draft.save();
  draft.set(15);
  undo();
  expect(draft.read()).toBe(5);
  draft.set(10);
  undo();
  expect(draft.read()).toBe(5);
});
