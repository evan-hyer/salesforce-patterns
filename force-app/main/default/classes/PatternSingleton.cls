public with sharing class PatternSingleton {
  private static final PatternSingleton INSTANCE = new PatternSingleton();
  private PatternSingleton() {
  }
  public static PatternSingleton policy() {
    return INSTANCE;
  }
  public Integer approvalLimit() {
    return 5000;
  }
}
