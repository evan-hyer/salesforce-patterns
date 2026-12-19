public with sharing class PatternObserver {
  public interface Listener {
    void changed(Decimal amount);
  }
  private List<Listener> listeners = new List<Listener>();
  public void subscribe(Listener subscriber) {
    listeners.add(subscriber);
  }
  public void publish(Decimal amount) {
    for (Listener subscriber : listeners.clone())
      subscriber.changed(amount);
  }
}
