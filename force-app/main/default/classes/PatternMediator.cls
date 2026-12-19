public with sharing class PatternMediator {
  private Case ticket;
  private Task followUp;
  public PatternMediator(Case ticket, Task followUp) {
    this.ticket = ticket;
    this.followUp = followUp;
  }
  public void escalate() {
    ticket.Priority = 'High';
    followUp.Subject = 'Review ' + ticket.Subject;
  }
}
