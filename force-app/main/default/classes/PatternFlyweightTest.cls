@IsTest
private class PatternFlyweightTest {
  @IsTest
  static void patternFlyweightScenario() {
    Assert.isTrue(
      PatternFlyweight.forCurrency('usd') ===
      PatternFlyweight.forCurrency('USD')
    );
    Assert.areEqual('EUR', PatternFlyweight.forCurrency('EUR').code);
    Assert.isNull(PatternFlyweight.forCurrency('ABC'));
  }
}
