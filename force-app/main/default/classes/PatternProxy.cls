public with sharing class PatternProxy {
  public interface Freight {
    Decimal rate(String zone);
  }
  public class Cached implements Freight {
    private Freight source;
    private Map<String, Decimal> rates = new Map<String, Decimal>();
    public Cached(Freight source) {
      this.source = source;
    }
    public Decimal rate(String zone) {
      if (!rates.containsKey(zone))
        rates.put(zone, source.rate(zone));
      return rates.get(zone);
    }
  }
}
