import { createElement } from "lwc";
import QuotePreview from "c/quotePreview";
import quote from "@salesforce/apex/PatternFacade.quote";
jest.mock(
  "@salesforce/apex/PatternFacade.quote",
  () => ({ default: jest.fn() }),
  { virtual: true },
);
const flush = () => new Promise((resolve) => setTimeout(resolve, 0));
function mount() {
  const el = createElement("c-quote-preview", { is: QuotePreview });
  document.body.appendChild(el);
  const root = el.shadowRoot;
  const [amount, partner] = root.querySelectorAll("lightning-input");
  return {
    el,
    root,
    amount,
    partner,
    button: root.querySelector("lightning-button"),
  };
}
afterEach(() => {
  document.body.replaceChildren();
  jest.resetAllMocks();
});
it("checks one partner quote and emits one event", async () => {
  const { el, root, partner, button } = mount();
  const done = jest.fn();
  el.addEventListener("quotepreviewed", done);
  partner.checked = true;
  partner.dispatchEvent(new Event("change"));
  quote.mockResolvedValue(90);
  button.click();
  button.click();
  await flush();
  expect(quote).toHaveBeenCalledTimes(1);
  expect(quote).toHaveBeenCalledWith({ cents: 10000, partner: true });
  expect(root.querySelector('[data-id="result"]').value).toBe(90);
  expect(done).toHaveBeenCalledTimes(1);
});
it.each(["", "0", "1.001", "1000001"])(
  "blocks invalid price %s",
  async (value) => {
    const { amount, root, button } = mount();
    amount.value = value;
    amount.dispatchEvent(new Event("change"));
    button.click();
    await flush();
    expect(quote).not.toHaveBeenCalled();
    expect(root.querySelector('[role="alert"]')).toBeTruthy();
  },
);
it("hides server details and permits retry", async () => {
  const { root, button } = mount();
  quote.mockRejectedValueOnce(new Error("internal")).mockResolvedValueOnce(100);
  button.click();
  await flush();
  expect(root.querySelector('[role="alert"]').textContent).toContain(
    "try again",
  );
  expect(button.disabled).toBe(false);
  button.click();
  await flush();
  expect(root.querySelector('[role="alert"]')).toBeNull();
});
