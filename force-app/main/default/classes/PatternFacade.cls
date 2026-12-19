public with sharing class PatternFacade {
  @AuraEnabled
  public static Decimal quote(Integer cents, Boolean partner) {
    if (cents == null || cents < 1 || cents > 100000000)
      throw new AuraHandledException('Invalid amount');
    PatternStrategy.Pricing rule = new PatternStrategy.Standard();
    if (partner == true)
      rule = new PatternStrategy.Partner();
    return PatternAdapter.preview(rule.net(cents / 100.0), logger());
  }
  private static PatternAdapter.QuoteLog logger() {
    Type adapterType = Type.forName('NebulaQuoteLog');
    if (adapterType != null)
      return (PatternAdapter.QuoteLog) adapterType.newInstance();
    return new PatternAdapter.DebugLog();
  }
}
