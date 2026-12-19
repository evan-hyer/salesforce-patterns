public with sharing class PatternComposite {
  public interface Charge {
    Decimal total();
  }
  public class Line implements Charge {
    private Decimal price;
    public Line(Decimal price) {
      this.price = price;
    }
    public Decimal total() {
      return price;
    }
  }
  public class Bundle implements Charge {
    public List<Charge> items = new List<Charge>();
    public Decimal total() {
      Decimal sum = 0;
      for (Charge item : items)
        sum += item.total();
      return sum;
    }
  }
}
