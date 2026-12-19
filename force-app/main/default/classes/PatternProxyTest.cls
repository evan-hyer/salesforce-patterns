@IsTest
private class PatternProxyTest {
  private class Rates implements PatternProxy.Freight {
    public Integer calls = 0;
    public Decimal rate(String zone) {
      calls++;
      return 9;
    }
  }
  @IsTest
  static void patternProxyScenario() {
    Rates source = new Rates();
    PatternProxy.Cached cache = new PatternProxy.Cached(source);
    Assert.areEqual(9, cache.rate('East'));
    cache.rate('East');
    cache.rate('West');
    Assert.areEqual(2, source.calls);
  }
}
