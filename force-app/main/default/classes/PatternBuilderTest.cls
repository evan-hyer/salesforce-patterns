@IsTest
private class PatternBuilderTest {
  @IsTest
  static void patternBuilderScenario() {
    PatternBuilder b = new PatternBuilder();
    try {
      b.build();
      Assert.fail('Expected input validation to reject the draft');
    } catch (PatternBuilder.InvalidDraftException e) {
      Assert.areEqual('Subject required', e.getMessage());
    }
    Case first = b.titled('Outage').build();
    Assert.areEqual('High', b.urgent().build().Priority);
    Assert.isNull(first.Priority);
  }
}
