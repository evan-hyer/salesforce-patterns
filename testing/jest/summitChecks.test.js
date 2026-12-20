import QuotePreview from "c/quotePreview";
import { cached } from "c/patternProxy";
import quote from "@salesforce/apex/PatternFacade.quote";
import {
  capture,
  change,
  cleanup,
  deferred,
  matchers,
  mount,
  waitFor,
} from "@evan-hyer/lwc-jest";

jest.mock(
  "@salesforce/apex/PatternFacade.quote",
  () => ({ default: jest.fn() }),
  { virtual: true },
);
expect.extend(matchers);
afterEach(() => {
  cleanup();
  jest.resetAllMocks();
});

function preview() {
  const el = mount("c-quote-preview", QuotePreview);
  const find = (selector) => el.shadowRoot.querySelector(selector);
  return { el, find, click: () => find("lightning-button").click() };
}

it("submits one pending partner quote and emits once", async () => {
  const { el, find, click } = preview();
  const events = capture(el, "quotepreviewed");
  const pending = deferred();
  quote.mockReturnValueOnce(pending.promise);
  change(
    find('lightning-input[type="checkbox"]') ||
      el.shadowRoot.querySelectorAll("lightning-input")[1],
    true,
  );
  click();
  click();
  expect(quote).toHaveBeenCalledTimes(1);
  expect(quote).toHaveBeenCalledWith({ cents: 10000, partner: true });
  await waitFor(() => expect(find("lightning-button").disabled).toBe(true));
  expect(events).toHaveEmittedTimes(0);
  pending.resolve(90);
  await waitFor(() => expect(find('[data-id="result"]')?.value).toBe(90));
  expect(events).toHaveEmittedTimes(1);
  expect(quote).toHaveBeenCalledTimes(1);
});

it.each(["", "0", "1.001", "1000001"])(
  "blocks invalid price %s",
  async (value) => {
    const { find, click } = preview();
    change(find("lightning-input"), value);
    click();
    await waitFor(() => expect(find('[role="alert"]')).not.toBeNull());
    expect(quote).not.toHaveBeenCalled();
  },
);

it("hides sensitive server errors and permits retry", async () => {
  const { find, click } = preview();
  quote.mockRejectedValueOnce(Error("sensitive")).mockResolvedValueOnce(100);
  click();
  await waitFor(() =>
    expect(find('[role="alert"]')?.textContent).toContain("try again"),
  );
  expect(find('[role="alert"]').textContent).not.toContain("sensitive");
  expect(find("lightning-button").disabled).toBe(false);
  click();
  await waitFor(() => expect(find('[data-id="result"]')?.value).toBe(100));
  expect(find('[role="alert"]')).toBeNull();
});

it("caches a valid zero and preserves separate keys", () => {
  const source = jest.fn((zone) => (zone === "East" ? 0 : 9));
  const rate = cached(source);
  expect(["East", "East", "West", "East"].map(rate)).toEqual([0, 0, 9, 0]);
  expect(source.mock.calls).toEqual([["East"], ["West"]]);
  expect(cached(source)("East")).toBe(0);
  expect(source).toHaveBeenCalledTimes(3);
});
