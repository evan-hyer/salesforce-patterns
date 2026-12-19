export async function preview(call, cents, partner) {
  if (!Number.isSafeInteger(cents) || cents < 1 || cents > 100000000)
    throw new Error("Invalid amount");
  return Number(await call({ cents, partner }));
}
