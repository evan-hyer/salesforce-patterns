export const call = (item) => ({ accept: (v) => v.callLabel(item) });
export const meeting = (item) => ({ accept: (v) => v.meetingLabel(item) });
export const labels = {
  callLabel: (item) => "Call " + item.Subject,
  meetingLabel: (item) => "Meet " + item.Subject,
};
