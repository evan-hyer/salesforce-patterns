export const escalate = (ticket) => ({
  execute: () => ({ ...ticket, Priority: "High" }),
});
