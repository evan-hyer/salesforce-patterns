public with sharing class PatternAdapter {
  public interface QuoteLog {
    void completed();
  }
  public class DebugLog implements QuoteLog {
    public void completed() {
      System.debug(LoggingLevel.INFO, 'QUOTE_PREVIEWED');
    }
  }
  public static Decimal preview(Decimal amount, QuoteLog audit) {
    Decimal result = amount.setScale(2, RoundingMode.HALF_UP);
    audit.completed();
    return result;
  }
}
