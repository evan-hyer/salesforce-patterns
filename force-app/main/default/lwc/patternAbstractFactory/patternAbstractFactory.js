export const partner = {
  prospect: () => ({ LeadSource: "Partner Referral" }),
  welcome: () => ({ Subject: "Call partner" }),
};
export const web = {
  prospect: () => ({ LeadSource: "Web" }),
  welcome: () => ({ Subject: "Email buyer" }),
};
export function intake(kit) {
  return [kit.prospect(), kit.welcome()];
}
