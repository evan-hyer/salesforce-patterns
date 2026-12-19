@IsTest
private class PatternDecoratorTest {
  @IsTest
  static void patternDecoratorScenario() {
    PatternDecorator.Rate baseRate = new PatternDecorator.Ground();
    Assert.areEqual(13, new PatternDecorator.Insured(baseRate).cost());
    Assert.areEqual(10, baseRate.cost());
  }
}
