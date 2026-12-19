export const standard = (cents) => cents;
export const partner = (cents) => Math.round((cents * 9) / 10);
export const estimate = (cents, rule) => rule(cents);
