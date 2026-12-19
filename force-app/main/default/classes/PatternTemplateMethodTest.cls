@IsTest
private class PatternTemplateMethodTest {
  @IsTest
  static void patternTemplateMethodScenario() {
    PatternTemplateMethod.Company importer = new PatternTemplateMethod.Company();
    Assert.areEqual('SUMMIT', importer.normalize(' Summit '));
    Assert.isNull(importer.normalize('  '));
  }
}
