public with sharing class PatternVisitor {
  public interface Report {
    String callLabel(Task item);
    String meetingLabel(Event item);
  }
  public interface ActivityItem {
    String accept(Report report);
  }
  public class PhoneCall implements ActivityItem {
    private Task item;
    public PhoneCall(Task item) {
      this.item = item;
    }
    public String accept(Report report) {
      return report.callLabel(item);
    }
  }
  public class Meeting implements ActivityItem {
    private Event item;
    public Meeting(Event item) {
      this.item = item;
    }
    public String accept(Report report) {
      return report.meetingLabel(item);
    }
  }
  public class ExportLabels implements Report {
    public String callLabel(Task item) {
      return 'Call ' + item.Subject;
    }
    public String meetingLabel(Event item) {
      return 'Meet ' + item.Subject;
    }
  }
}
