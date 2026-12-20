# Salesforce design patterns

**[Testing lab](docs/testing.md)** · Compare the native Apex and Jest tests with fluent checks, controlled promises, and a cache spy. The Apex lab is optional.

Summit Supply is a fictional distributor. Its reps price renewals, route discount requests and follow up on support cases. Explore all 22 patterns in the [Refactoring.Guru catalog](https://refactoring.guru/design-patterns/catalog) through original Salesforce examples. Each entry links to an Apex class, an LWC service module and both tests.

**[Build a quote preview](docs/tutorial.md)** · [Browse the examples](docs/catalog.md) · [Run the workflow](.github/workflows/salesforce.yml)

## Run locally

Use Node.js 22 and npm. The Lightning tests run without Salesforce credentials.

```sh
npm ci
npm test
```

With Salesforce CLI and an authorized Dev Hub, create a disposable org or substitute an existing training sandbox alias for summit. Deploy only the core directory initially. The optional nebula package directory needs an external dependency.

```sh
sf org create scratch --definition-file config/project-scratch-def.json --alias summit --target-dev-hub MyHub --duration-days 1
sf project deploy start --source-dir force-app --target-org summit --test-level RunLocalTests --wait 45
sf org assign permset --name Summit_Preview --target-org summit
sf org open --target-org summit
```

In Lightning App Builder add **Summit Quote Preview** to a Home or App page, save and activate it. Check a $100 partner quote for a $90 server total. This simulation creates no sales records. The [tutorial](docs/tutorial.md) covers logging, test commands and deployment.

## Choose a pattern



**Creational**

[Factory Method](docs/catalog.md#factory-method) · [Abstract Factory](docs/catalog.md#abstract-factory) · [Builder](docs/catalog.md#builder) · [Prototype](docs/catalog.md#prototype) · [Singleton](docs/catalog.md#singleton)

**Structural**

[Adapter](docs/catalog.md#adapter) · [Bridge](docs/catalog.md#bridge) · [Composite](docs/catalog.md#composite) · [Decorator](docs/catalog.md#decorator) · [Facade](docs/catalog.md#facade) · [Flyweight](docs/catalog.md#flyweight) · [Proxy](docs/catalog.md#proxy)

**Behavioral**

[Chain of Responsibility](docs/catalog.md#chain-of-responsibility) · [Command](docs/catalog.md#command) · [Iterator](docs/catalog.md#iterator) · [Mediator](docs/catalog.md#mediator) · [Memento](docs/catalog.md#memento) · [Observer](docs/catalog.md#observer) · [State](docs/catalog.md#state) · [Strategy](docs/catalog.md#strategy) · [Template Method](docs/catalog.md#template-method) · [Visitor](docs/catalog.md#visitor)

## Project layout

- [Apex](force-app/main/default/classes) contains one class and test per pattern. The examples use unsaved standard records and require no seed data.
- [LWC](force-app/main/default/lwc) contains 22 reusable JavaScript modules and one exposed quote card. The card composes Facade, Adapter and Strategy.
- [Nebula](nebula/main/default/classes) implements [ILogger](force-app/main/default/classes/ILogger.cls) for quote logging. [Deploy both directories together](docs/tutorial.md#4-log-through-ilogger-with-nebula) when using Nebula. Core-only installations discard log events.
- [AGENTS.md](AGENTS.md) and [CLAUDE.md](CLAUDE.md) guide future changes.

## Deployment

Pull requests and pushes to main run Jest. **Actions → Salesforce lab → Run workflow** on main also deploys to the fictional `summit-training` environment after Jest passes. Configure its `SUMMIT_SFDX_AUTH_URL` environment secret with a dedicated sandbox SFDX authorization URL before dispatch. Keep the URL private. Enable the Nebula option only after installing the unlocked package. The job runs `RunLocalTests` and fails on deployment or test errors. No org or credentials ship with the project.

The examples illustrate design decisions. A real quoting system should derive eligibility and pricing from authorized records. Picklist values and approval limits here are fictional. See [Salesforce Apex security](https://developer.salesforce.com/docs/platform/lwc/guide/apex-security.html) and [LWC testing](https://developer.salesforce.com/docs/platform/lwc/guide/testing.html).
