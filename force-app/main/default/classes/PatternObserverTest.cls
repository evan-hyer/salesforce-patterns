@IsTest
private class PatternObserverTest {
  private class Recorder implements PatternObserver.Listener {
    public Decimal seen;
    public void changed(Decimal amount) {
      seen = amount;
    }
  }
  @IsTest
  static void patternObserverScenario() {
    Recorder one = new Recorder();
    Recorder two = new Recorder();
    PatternObserver bus = new PatternObserver();
    bus.subscribe(one);
    bus.subscribe(two);
    bus.publish(75);
    Assert.areEqual(75, one.seen);
    Assert.areEqual(75, two.seen);
  }
}
