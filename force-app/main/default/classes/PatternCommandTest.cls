@IsTest
private class PatternCommandTest {
  @IsTest
  static void patternCommandScenario() {
    Case ticket = new Case(Priority = 'Low');
    PatternCommand.Action action = new PatternCommand.Escalate(ticket);
    Assert.areEqual('Low', ticket.Priority);
    action.execute();
    Assert.areEqual('High', ticket.Priority);
  }
}
