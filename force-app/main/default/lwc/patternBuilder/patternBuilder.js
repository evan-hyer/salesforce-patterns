export function caseBuilder() {
  const ticket = { Origin: "Phone" };
  return {
    titled(title) {
      ticket.Subject = title;
      return this;
    },
    urgent() {
      ticket.Priority = "High";
      return this;
    },
    build() {
      if (!ticket.Subject?.trim()) throw new Error("Subject required");
      return { ...ticket };
    },
  };
}
