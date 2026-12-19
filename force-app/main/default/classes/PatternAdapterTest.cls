@IsTest
private class PatternAdapterTest {
  private class Spy implements PatternAdapter.QuoteLog {
    public Integer calls = 0;
    public void completed() {
      calls++;
    }
  }
  @IsTest
  static void patternAdapterScenario() {
    Spy spy = new Spy();
    Assert.areEqual(12.35, PatternAdapter.preview(12.345, spy));
    Assert.areEqual(1, spy.calls);
    PatternAdapter.preview(1, new PatternAdapter.DebugLog());
  }
}
