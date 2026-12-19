public with sharing class PatternFactoryMethod {
  public abstract class FollowUp {
    protected abstract Task createTask();
    public Task draft(String subject) {
      Task item = createTask();
      item.Subject = subject;
      return item;
    }
  }
  public class Escalation extends FollowUp {
    protected override Task createTask() {
      return new Task(Priority = 'High');
    }
  }
}
