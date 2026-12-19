@IsTest
private class PatternAbstractFactoryTest {
  @IsTest
  static void patternAbstractFactoryScenario() {
    PatternAbstractFactory.Intake kit = new PatternAbstractFactory.Partner();
    Assert.areEqual('Partner Referral', kit.prospect().LeadSource);
    Assert.areEqual('Call partner', kit.welcome().Subject);
  }
}
