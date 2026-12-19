import * as p from "c/patternTemplateMethod";
it("Template Method", () => {
  const importer = new p.Company();
  expect(importer.normalize(" Summit ")).toBe("SUMMIT");
  expect(importer.normalize(" ")).toBeNull();
});
