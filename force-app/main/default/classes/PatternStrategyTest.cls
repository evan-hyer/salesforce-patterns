@IsTest
private class PatternStrategyTest {
  @IsTest
  static void patternStrategyScenario() {
    PatternStrategy.Pricing rule = new PatternStrategy.Partner();
    Assert.areEqual(90, rule.net(100));
    rule = new PatternStrategy.Standard();
    Assert.areEqual(100, rule.net(100));
  }
}
