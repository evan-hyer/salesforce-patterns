@IsTest
private class PatternVisitorTest {
  @IsTest
  static void patternVisitorScenario() {
    PatternVisitor.Report labels = new PatternVisitor.ExportLabels();
    Assert.areEqual(
      'Call buyer',
      new PatternVisitor.PhoneCall(new Task(Subject = 'buyer')).accept(labels)
    );
    Assert.areEqual(
      'Meet team',
      new PatternVisitor.Meeting(new Event(Subject = 'team')).accept(labels)
    );
  }
}
