@IsTest
private class PatternIteratorTest {
  @IsTest
  static void patternIteratorScenario() {
    List<Task> tasks = new List<Task>{
      new Task(Status = 'Completed'),
      new Task(Subject = 'Call', Status = 'Not Started')
    };
    Iterator<Task> cursor = new PatternIterator.OpenTasks(tasks).iterator();
    Assert.areEqual('Call', cursor.next().Subject);
    Assert.isFalse(cursor.hasNext());
  }
}
