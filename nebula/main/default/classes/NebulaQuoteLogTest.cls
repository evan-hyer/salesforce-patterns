@IsTest
private class NebulaQuoteLogTest {
  @IsTest
  static void previewsWithInstalledAdapter() {
    Test.startTest();
    Decimal net = PatternFacade.quote(12500, true);
    Test.stopTest();
    Assert.areEqual(112.50, net);
  }
}
