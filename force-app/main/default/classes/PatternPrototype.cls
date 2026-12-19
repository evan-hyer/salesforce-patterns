public with sharing class PatternPrototype {
  public static Opportunity renew(Opportunity source, Date due) {
    Opportunity draft = source.clone(false, false, false, false);
    draft.CloseDate = due;
    draft.StageName = 'Prospecting';
    return draft;
  }
}
