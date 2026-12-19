@IsTest
private class PatternSingletonTest {
  @IsTest
  static void patternSingletonScenario() {
    Assert.isTrue(PatternSingleton.policy() === PatternSingleton.policy());
    Assert.areEqual(5000, PatternSingleton.policy().approvalLimit());
  }
}
