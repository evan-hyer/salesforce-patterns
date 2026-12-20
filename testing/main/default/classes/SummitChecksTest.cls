@IsTest
private class SummitChecksTest {
  private class Audit implements ILogger {
    List<String> events = new List<String>();
    public void info(String eventName) {
      events.add(eventName);
    }
    public void flush() {
      events.add('flush');
    }
  }
  private class Rates implements PatternProxy.Freight {
    List<String> zones = new List<String>();
    public Decimal rate(String zone) {
      zones.add(zone);
      return zone == 'East' ? 0 : 9;
    }
  }
  private class BadQuote implements SfCheck.Action {
    public void run() {
      PatternFacade.quote(0, false);
    }
  }
  @IsTest
  static void partnerQuote() {
    SfCheck.decimalValue(PatternFacade.quote(10000, true))
      .because('partner USD')
      .isEqualTo(90);
  }
  @IsTest
  static void invalidQuote() {
    SfCheck.throwsType(AuraHandledException.class, new BadQuote());
  }
  @IsTest
  static void roundsAndFlushesOnce() {
    Audit spy = new Audit();
    SfCheck.decimalValue(PatternFacade.preview(12.345, spy)).isEqualTo(12.35);
    SfCheck.strings(spy.events)
      .containsExactly(new List<String>{ 'QUOTE_PREVIEWED', 'flush' });
  }
  @IsTest
  static void cachesZeroWithoutCrossingZones() {
    Rates source = new Rates();
    PatternProxy.Cached cache = new PatternProxy.Cached(source);
    SfCheck.Budget budget = new SfCheck.Budget();
    for (String zone : new List<String>{ 'East', 'East', 'West', 'East' }) {
      SfCheck.decimalValue(cache.rate(zone))
        .because(zone)
        .isEqualTo(zone == 'East' ? 0 : 9);
    }
    SfCheck.strings(source.zones)
      .containsExactly(new List<String>{ 'East', 'West' });
    budget.atMost(0, 0, 0);
  }
}
