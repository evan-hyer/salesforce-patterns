@IsTest
private class PatternBridgeTest {
  @IsTest
  static void patternBridgeScenario() {
    Assert.areEqual(
      'Email URGENT Recall',
      new PatternBridge.Urgent(new PatternBridge.Email()).send('Recall')
    );
  }
}
