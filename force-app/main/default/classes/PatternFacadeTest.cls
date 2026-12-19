@IsTest
private class PatternFacadeTest {
  @IsTest
  static void patternFacadeScenario() {
    Assert.areEqual(90, PatternFacade.quote(10000, true));
    Assert.areEqual(100, PatternFacade.quote(10000, false));
    try {
      PatternFacade.quote(0, false);
      Assert.fail('Expected input validation to reject the draft');
    } catch (AuraHandledException e) {
      Assert.isNotNull(e);
    }
  }
}
