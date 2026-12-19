public with sharing class PatternFacade {
  @AuraEnabled
  public static Decimal quote(Integer cents, Boolean partner) {
    if (cents == null || cents < 1 || cents > 100000000)
      throw new AuraHandledException('Invalid amount');
    PatternStrategy.Pricing rule = new PatternStrategy.Standard();
    if (partner == true)
      rule = new PatternStrategy.Partner();
    return preview(rule.net(cents / 100.0), PatternAdapter.resolveLogger());
  }

  @TestVisible
  private static Decimal preview(Decimal amount, ILogger audit) {
    Decimal total = PatternAdapter.preview(amount, audit);
    audit.flush();
    return total;
  }
}
