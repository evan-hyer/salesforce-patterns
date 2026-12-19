@IsTest
private class PatternMementoTest {
  @IsTest
  static void patternMementoScenario() {
    PatternMemento editor = new PatternMemento();
    editor.discount = 5;
    PatternMemento.Snapshot saved = editor.save();
    editor.discount = 20;
    editor.restore(saved);
    Assert.areEqual(5, editor.discount);
  }
}
