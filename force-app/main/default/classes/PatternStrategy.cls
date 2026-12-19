public with sharing class PatternStrategy {
  public interface Pricing {
    Decimal net(Decimal gross);
  }
  public class Standard implements Pricing {
    public Decimal net(Decimal gross) {
      return gross;
    }
  }
  public class Partner implements Pricing {
    public Decimal net(Decimal gross) {
      return gross * 0.90;
    }
  }
}
