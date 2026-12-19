public with sharing class NebulaQuoteLog implements PatternAdapter.QuoteLog {
  public void completed() {
    Logger.info('QUOTE_PREVIEWED');
    Logger.saveLog();
  }
}
