@IsTest
private class PatternChainOfResponsibilityTest {
  @IsTest
  static void patternChainOfResponsibilityScenario() {
    PatternChainOfResponsibility chain = new PatternChainOfResponsibility(
      'Rep',
      5,
      new PatternChainOfResponsibility('Manager', 20, null)
    );
    Assert.areEqual('Rep', chain.route(5));
    Assert.areEqual('Manager', chain.route(6));
    Assert.areEqual('Review', chain.route(21));
  }
}
