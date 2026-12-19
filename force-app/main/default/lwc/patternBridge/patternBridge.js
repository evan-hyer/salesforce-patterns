export class Notice {
  constructor(channel) {
    this.channel = channel;
  }
  send(body) {
    return this.channel(body);
  }
}
export class Urgent extends Notice {
  send(body) {
    return super.send("URGENT " + body);
  }
}
