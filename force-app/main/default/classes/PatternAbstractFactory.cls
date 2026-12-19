public with sharing class PatternAbstractFactory {
  public interface Intake {
    Lead prospect();
    Task welcome();
  }
  public class Partner implements Intake {
    public Lead prospect() {
      return new Lead(LeadSource = 'Partner Referral');
    }
    public Task welcome() {
      return new Task(Subject = 'Call partner');
    }
  }
}
