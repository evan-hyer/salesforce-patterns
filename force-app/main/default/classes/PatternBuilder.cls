public with sharing class PatternBuilder {
  public class InvalidDraftException extends Exception {
  }
  private Case ticket = new Case(Origin = 'Phone');
  public PatternBuilder titled(String title) {
    ticket.Subject = title;
    return this;
  }
  public PatternBuilder urgent() {
    ticket.Priority = 'High';
    return this;
  }
  public Case build() {
    if (String.isBlank(ticket.Subject))
      throw new InvalidDraftException('Subject required');
    return ticket.clone(false, false, false, false);
  }
}
