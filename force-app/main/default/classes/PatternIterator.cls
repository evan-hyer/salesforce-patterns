public with sharing class PatternIterator {
  public with sharing class OpenTasks implements Iterable<Task> {
    private List<Task> pending = new List<Task>();
    public OpenTasks(List<Task> tasks) {
      for (Task item : tasks)
        if (item.Status != 'Completed')
          pending.add(item);
    }
    public Iterator<Task> iterator() {
      return pending.iterator();
    }
  }
}
