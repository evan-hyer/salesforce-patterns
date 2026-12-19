public with sharing class PatternState {
  public interface Stage {
    Stage submit();
  }
  public class Draft implements Stage {
    public Stage submit() {
      return new Pending();
    }
  }
  public class Pending implements Stage {
    public Stage submit() {
      return this;
    }
  }
  private Stage current = new Draft();
  public Boolean submit() {
    Stage prior = current;
    current = current.submit();
    return current !== prior;
  }
}
