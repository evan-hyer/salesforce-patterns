public with sharing class PatternBridge {
  public interface Channel {
    String render(String body);
  }
  public class Email implements Channel {
    public String render(String body) {
      return 'Email ' + body;
    }
  }
  public virtual class Notice {
    private Channel route;
    public Notice(Channel route) {
      this.route = route;
    }
    public virtual String send(String body) {
      return route.render(body);
    }
  }
  public class Urgent extends Notice {
    public Urgent(Channel route) {
      super(route);
    }
    public override String send(String body) {
      return super.send('URGENT ' + body);
    }
  }
}
