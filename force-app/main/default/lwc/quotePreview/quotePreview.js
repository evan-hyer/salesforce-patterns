import { LightningElement } from "lwc";
import quote from "@salesforce/apex/PatternFacade.quote";
import { preview } from "c/patternFacade";
import { eventLog } from "c/patternAdapter";
import { estimate, partner, standard } from "c/patternStrategy";
export default class QuotePreview extends LightningElement {
  amount = "100.00";
  isPartner = false;
  busy = false;
  result;
  error;
  get cents() {
    const value = String(this.amount);
    if (!/^\d{1,7}(\.\d{1,2})?$/.test(value)) return 0;
    const [whole, fraction = ""] = value.split(".");
    return Number(whole) * 100 + Number(fraction.padEnd(2, "0"));
  }
  get valid() {
    return this.cents > 0 && this.cents <= 100000000;
  }
  get localTotal() {
    return estimate(this.cents, this.isPartner ? partner : standard) / 100;
  }
  get hasResult() {
    return this.result !== undefined;
  }
  change(event) {
    if (event.target.type === "checkbox") this.isPartner = event.target.checked;
    else this.amount = event.target.value;
    this.result = undefined;
    this.error = undefined;
  }
  async calculate() {
    if (this.busy) return;
    this.error = undefined;
    this.result = undefined;
    if (!this.valid) {
      this.error = "Enter $0.01 to $1,000,000 with up to two decimal places.";
      return;
    }
    this.busy = true;
    try {
      this.result = await preview(quote, this.cents, this.isPartner);
      eventLog((event) => this.dispatchEvent(event)).completed();
    } catch {
      this.error = "Preview unavailable. Please try again.";
    } finally {
      this.busy = false;
    }
  }
}
