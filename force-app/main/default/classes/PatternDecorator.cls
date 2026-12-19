public with sharing class PatternDecorator {
  public interface Rate {
    Decimal cost();
  }
  public class Ground implements Rate {
    public Decimal cost() {
      return 10;
    }
  }
  public class Insured implements Rate {
    private Rate wrapped;
    public Insured(Rate wrapped) {
      this.wrapped = wrapped;
    }
    public Decimal cost() {
      return wrapped.cost() + 3;
    }
  }
}
