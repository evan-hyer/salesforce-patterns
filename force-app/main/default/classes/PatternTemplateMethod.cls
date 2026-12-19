public with sharing class PatternTemplateMethod {
  public abstract class Importer {
    public String normalize(String raw) {
      if (String.isBlank(raw))
        return null;
      return makeKey(raw.trim());
    }
    protected abstract String makeKey(String clean);
  }
  public class Company extends Importer {
    protected override String makeKey(String clean) {
      return clean.toUpperCase();
    }
  }
}
