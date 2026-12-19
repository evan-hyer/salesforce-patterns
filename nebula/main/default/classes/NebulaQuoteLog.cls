public with sharing class NebulaQuoteLog implements ILogger {
  public void info(String eventName) {
    Logger.info(eventName);
  }

  public void flush() {
    Logger.saveLog();
  }
}
