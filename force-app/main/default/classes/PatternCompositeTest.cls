@IsTest
private class PatternCompositeTest {
  @IsTest
  static void patternCompositeScenario() {
    PatternComposite.Bundle kit = new PatternComposite.Bundle();
    Assert.areEqual(0, kit.total());
    kit.items.add(new PatternComposite.Line(30));
    PatternComposite.Bundle order = new PatternComposite.Bundle();
    order.items.add(kit);
    order.items.add(new PatternComposite.Line(5));
    Assert.areEqual(35, order.total());
  }
}
