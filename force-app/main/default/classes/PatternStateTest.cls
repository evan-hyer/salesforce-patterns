@IsTest
private class PatternStateTest {
  @IsTest
  static void patternStateScenario() {
    PatternState approval = new PatternState();
    Assert.isTrue(approval.submit());
    Assert.isFalse(approval.submit());
  }
}
