export class FollowUp {
  createTask() {
    return { Priority: "Normal" };
  }
  draft(Subject) {
    return { ...this.createTask(), Subject };
  }
}
export class Escalation extends FollowUp {
  createTask() {
    return { Priority: "High" };
  }
}
