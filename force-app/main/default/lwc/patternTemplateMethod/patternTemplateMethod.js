export class Importer {
  normalize(raw) {
    const clean = raw?.trim();
    return clean ? this.makeKey(clean) : null;
  }
  makeKey(clean) {
    return clean;
  }
}
export class Company extends Importer {
  makeKey(clean) {
    return clean.toUpperCase();
  }
}
