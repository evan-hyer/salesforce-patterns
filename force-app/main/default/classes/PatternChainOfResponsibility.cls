public with sharing class PatternChainOfResponsibility {
  private Integer cap;
  private String roleName;
  private PatternChainOfResponsibility successor;
  public PatternChainOfResponsibility(
    String roleName,
    Integer cap,
    PatternChainOfResponsibility successor
  ) {
    this.roleName = roleName;
    this.cap = cap;
    this.successor = successor;
  }
  public String route(Integer pct) {
    if (pct <= cap)
      return roleName;
    return successor == null ? 'Review' : successor.route(pct);
  }
}
