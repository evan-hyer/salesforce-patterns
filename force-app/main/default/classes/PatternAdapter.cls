public with sharing class PatternAdapter {
  // Core-only deployments have no logging dependency.
  private class NullLogger implements ILogger {
    public void info(String eventName) {
    }
    public void flush() {
    }
  }

  public static ILogger resolveLogger() {
    return createLogger(Type.forName('NebulaQuoteLog'));
  }

  @TestVisible
  private static ILogger createLogger(Type adapterType) {
    if (adapterType == null) {
      return new NullLogger();
    }
    return (ILogger) adapterType.newInstance();
  }

  public static Decimal preview(Decimal amount, ILogger audit) {
    Decimal result = amount.setScale(2, RoundingMode.HALF_UP);
    audit.info('QUOTE_PREVIEWED');
    return result;
  }
}
