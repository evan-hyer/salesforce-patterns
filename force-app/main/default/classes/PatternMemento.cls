public with sharing class PatternMemento {
  public Decimal discount = 0;
  public class Snapshot {
    private Decimal saved;
    public Snapshot(Decimal current) {
      saved = current;
    }
    public Decimal read() {
      return saved;
    }
  }
  public Snapshot save() {
    return new Snapshot(discount);
  }
  public void restore(Snapshot snapshot) {
    discount = snapshot.read();
  }
}
