public with sharing class PatternCommand {
  public interface Action {
    void execute();
  }
  public class Escalate implements Action {
    private Case ticket;
    public Escalate(Case ticket) {
      this.ticket = ticket;
    }
    public void execute() {
      ticket.Priority = 'High';
    }
  }
}
