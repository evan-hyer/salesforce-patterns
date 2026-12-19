@IsTest
private class PatternMediatorTest {
  @IsTest
  static void patternMediatorScenario() {
    Case ticket = new Case(Subject = 'Refund');
    Task work = new Task();
    new PatternMediator(ticket, work).escalate();
    Assert.areEqual('High', ticket.Priority);
    Assert.areEqual('Review Refund', work.Subject);
  }
}
