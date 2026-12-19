export function desk(updateCase, updateTask) {
  return {
    escalate(subject) {
      updateCase({ Priority: "High" });
      updateTask({ Subject: "Review " + subject });
    },
  };
}
