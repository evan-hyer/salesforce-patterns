public with sharing class PatternFlyweight {
  private static Map<String, PatternFlyweight> pool = new Map<String, PatternFlyweight>();
  public final String code;
  private PatternFlyweight(String code) {
    this.code = code;
  }
  public static PatternFlyweight forCurrency(String code) {
    if (code != 'USD' && code != 'EUR')
      return null;
    String key = code.toUpperCase();
    if (!pool.containsKey(key))
      pool.put(key, new PatternFlyweight(key));
    return pool.get(key);
  }
}
