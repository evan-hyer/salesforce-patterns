@IsTest
private class PatternPrototypeTest {
  @IsTest
  static void patternPrototypeScenario() {
    Opportunity old = new Opportunity(
      Id = '006000000000001',
      StageName = 'Closed Won',
      Name = 'Support'
    );
    Opportunity draft = PatternPrototype.renew(old, Date.today());
    Assert.isNull(draft.Id);
    Assert.areEqual('Closed Won', old.StageName);
    Assert.areEqual('Support', draft.Name);
  }
}
