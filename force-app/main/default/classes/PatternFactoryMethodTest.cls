@IsTest
private class PatternFactoryMethodTest {
  @IsTest
  static void patternFactoryMethodScenario() {
    Task item = new PatternFactoryMethod.Escalation().draft('Call buyer');
    Assert.areEqual('High', item.Priority);
    Assert.areEqual('Call buyer', item.Subject);
  }
}
