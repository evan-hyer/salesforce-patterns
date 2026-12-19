@IsTest
private class PatternAdapterTest {
  private class Spy implements ILogger {
    public List<String> events = new List<String>();
    public void info(String eventName) {
      events.add(eventName);
    }
    public void flush() {
      events.add('flush');
    }
  }
  @IsTest
  static void patternAdapterScenario() {
    Spy spy = new Spy();
    Assert.areEqual(12.35, PatternFacade.preview(12.345, spy));
    Assert.areEqual(new List<String>{ 'QUOTE_PREVIEWED', 'flush' }, spy.events);
  }

  @IsTest
  static void missingAdapterStillAllowsPreview() {
    ILogger audit = PatternAdapter.createLogger(null);
    Assert.areEqual(0.95, PatternFacade.preview(0.945, audit));
  }
}
