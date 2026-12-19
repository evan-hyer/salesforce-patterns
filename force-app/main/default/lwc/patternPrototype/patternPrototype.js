export function renew(source, CloseDate) {
  const draft = { ...source, CloseDate, StageName: "Prospecting" };
  delete draft.Id;
  return draft;
}
