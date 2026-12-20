# Summit Supply pattern lab

[Try the testing lab](testing.md) for paired examples of Facade, Strategy, Adapter, Proxy and Observer behavior.

Each exercise pairs a server implementation with a Lightning service module. Open the tests to see the inputs and expected results. Run a focused Jest case with `npm test -- -t "Factory Method"` or run the corresponding Apex test using the CLI commands in the README.

## Creational

### Factory Method

A support follow-up needs a different Task from a renewal. Put common subject handling in draft and override createTask to choose the product. Add a renewal creator and verify its priority without changing draft.

[Apex](../force-app/main/default/classes/PatternFactoryMethod.cls) · [Apex test](../force-app/main/default/classes/PatternFactoryMethodTest.cls) · [LWC](../force-app/main/default/lwc/patternFactoryMethod/patternFactoryMethod.js) · [Jest](../force-app/main/default/lwc/patternFactoryMethod/__tests__/patternFactoryMethod.test.js) · [Pattern reference](https://refactoring.guru/design-patterns/factory-method)

### Abstract Factory

Route a partner inquiry with a matching welcome task. Have one factory supply both records so a channel change replaces the whole family. Try a web family and assert both defaults together.

[Apex](../force-app/main/default/classes/PatternAbstractFactory.cls) · [Apex test](../force-app/main/default/classes/PatternAbstractFactoryTest.cls) · [LWC](../force-app/main/default/lwc/patternAbstractFactory/patternAbstractFactory.js) · [Jest](../force-app/main/default/lwc/patternAbstractFactory/__tests__/patternAbstractFactory.test.js) · [Pattern reference](https://refactoring.guru/design-patterns/abstract-factory)

### Builder

Compose a support case in stages. Keep an incomplete draft private, validate at build time and return a copy. Change priority after building and check the first result stays independent.

[Apex](../force-app/main/default/classes/PatternBuilder.cls) · [Apex test](../force-app/main/default/classes/PatternBuilderTest.cls) · [LWC](../force-app/main/default/lwc/patternBuilder/patternBuilder.js) · [Jest](../force-app/main/default/lwc/patternBuilder/__tests__/patternBuilder.test.js) · [Pattern reference](https://refactoring.guru/design-patterns/builder)

### Prototype

Start a renewal from an existing opportunity. Copy the source, clear identity and reset the stage and date. For a real insert, allowlist writable fields and review any custom unique keys.

[Apex](../force-app/main/default/classes/PatternPrototype.cls) · [Apex test](../force-app/main/default/classes/PatternPrototypeTest.cls) · [LWC](../force-app/main/default/lwc/patternPrototype/patternPrototype.js) · [Jest](../force-app/main/default/lwc/patternPrototype/__tests__/patternPrototype.test.js) · [Pattern reference](https://refactoring.guru/design-patterns/prototype)

### Singleton

Share one read-only sales policy across callers. Hide construction in Apex and export one frozen object in JS. Apex statics reset per transaction. Never keep customer data in a shared LWC module.

[Apex](../force-app/main/default/classes/PatternSingleton.cls) · [Apex test](../force-app/main/default/classes/PatternSingletonTest.cls) · [LWC](../force-app/main/default/lwc/patternSingleton/patternSingleton.js) · [Jest](../force-app/main/default/lwc/patternSingleton/__tests__/patternSingleton.test.js) · [Pattern reference](https://refactoring.guru/design-patterns/singleton)

## Structural

### Adapter

Record a completed quote without exposing customer details. Inject [ILogger](../force-app/main/default/classes/ILogger.cls), emit QUOTE_PREVIEWED and flush once in the facade. [NebulaQuoteLog](../nebula/main/default/classes/NebulaQuoteLog.cls) translates the two calls to Nebula’s API. In LWC adapt the event to a component callback.

[Apex](../force-app/main/default/classes/PatternAdapter.cls) · [Apex test](../force-app/main/default/classes/PatternAdapterTest.cls) · [LWC](../force-app/main/default/lwc/patternAdapter/patternAdapter.js) · [Jest](../force-app/main/default/lwc/patternAdapter/__tests__/patternAdapter.test.js) · [Pattern reference](https://refactoring.guru/design-patterns/adapter)

### Bridge

Separate alert urgency from delivery format. Inject a channel into the alert and let urgent alerts add a prefix. Add a second channel without subclassing every alert.

[Apex](../force-app/main/default/classes/PatternBridge.cls) · [Apex test](../force-app/main/default/classes/PatternBridgeTest.cls) · [LWC](../force-app/main/default/lwc/patternBridge/patternBridge.js) · [Jest](../force-app/main/default/lwc/patternBridge/__tests__/patternBridge.test.js) · [Pattern reference](https://refactoring.guru/design-patterns/bridge)

### Composite

Price a bundle containing products or other bundles. Give leaves and groups the same total operation and recurse over children. Test an empty bundle and keep the input tree acyclic.

[Apex](../force-app/main/default/classes/PatternComposite.cls) · [Apex test](../force-app/main/default/classes/PatternCompositeTest.cls) · [LWC](../force-app/main/default/lwc/patternComposite/patternComposite.js) · [Jest](../force-app/main/default/lwc/patternComposite/__tests__/patternComposite.test.js) · [Pattern reference](https://refactoring.guru/design-patterns/composite)

### Decorator

Add optional insurance to shipping. Wrap a rate with another rate that delegates before adding a fee. Check that the base rate remains reusable and decide whether stacking is allowed.

[Apex](../force-app/main/default/classes/PatternDecorator.cls) · [Apex test](../force-app/main/default/classes/PatternDecoratorTest.cls) · [LWC](../force-app/main/default/lwc/patternDecorator/patternDecorator.js) · [Jest](../force-app/main/default/lwc/patternDecorator/__tests__/patternDecorator.test.js) · [Pattern reference](https://refactoring.guru/design-patterns/decorator)

### Facade

Give a rep one call to preview a tier discount. Hide validation, pricing and logging behind the controller. The LWC facade maps the input to Apex parameters and normalizes the result to a number. Exercise both through the quote card below.

[Apex](../force-app/main/default/classes/PatternFacade.cls) · [Apex test](../force-app/main/default/classes/PatternFacadeTest.cls) · [LWC](../force-app/main/default/lwc/patternFacade/patternFacade.js) · [Jest](../force-app/main/default/lwc/patternFacade/__tests__/patternFacade.test.js) · [Pattern reference](https://refactoring.guru/design-patterns/facade)

### Flyweight

Many order lines share a currency descriptor. Pool immutable descriptors by currency and keep amounts on each line. Restrict the pool to supported currencies to bound memory.

[Apex](../force-app/main/default/classes/PatternFlyweight.cls) · [Apex test](../force-app/main/default/classes/PatternFlyweightTest.cls) · [LWC](../force-app/main/default/lwc/patternFlyweight/patternFlyweight.js) · [Jest](../force-app/main/default/lwc/patternFlyweight/__tests__/patternFlyweight.test.js) · [Pattern reference](https://refactoring.guru/design-patterns/flyweight)

### Proxy

Avoid duplicate freight lookups in one quote. Present the same lookup interface and cache per zone. Create a fresh proxy when a quote changes or include all rate inputs in the key.

[Apex](../force-app/main/default/classes/PatternProxy.cls) · [Apex test](../force-app/main/default/classes/PatternProxyTest.cls) · [LWC](../force-app/main/default/lwc/patternProxy/patternProxy.js) · [Jest](../force-app/main/default/lwc/patternProxy/__tests__/patternProxy.test.js) · [Pattern reference](https://refactoring.guru/design-patterns/proxy)

## Behavioral

### Chain of Responsibility

Route discounts to the first approver with enough authority. Order handlers by limit and stop on acceptance. Test the exact cutoff and the case where nobody can approve.

[Apex](../force-app/main/default/classes/PatternChainOfResponsibility.cls) · [Apex test](../force-app/main/default/classes/PatternChainOfResponsibilityTest.cls) · [LWC](../force-app/main/default/lwc/patternChainOfResponsibility/patternChainOfResponsibility.js) · [Jest](../force-app/main/default/lwc/patternChainOfResponsibility/__tests__/patternChainOfResponsibility.test.js) · [Pattern reference](https://refactoring.guru/design-patterns/chain-of-responsibility)

### Command

Queue a case escalation for a later save. Capture the receiver and operation, then execute on demand. Collect edited records for one user-mode DML call outside the loop.

[Apex](../force-app/main/default/classes/PatternCommand.cls) · [Apex test](../force-app/main/default/classes/PatternCommandTest.cls) · [LWC](../force-app/main/default/lwc/patternCommand/patternCommand.js) · [Jest](../force-app/main/default/lwc/patternCommand/__tests__/patternCommand.test.js) · [Pattern reference](https://refactoring.guru/design-patterns/command)

### Iterator

Walk only open tasks in a work queue. Hide the filter behind an iterable so callers can use a normal loop. Keep the input bounded. The Apex example snapshots membership while the JS generator filters lazily.

[Apex](../force-app/main/default/classes/PatternIterator.cls) · [Apex test](../force-app/main/default/classes/PatternIteratorTest.cls) · [LWC](../force-app/main/default/lwc/patternIterator/patternIterator.js) · [Jest](../force-app/main/default/lwc/patternIterator/__tests__/patternIterator.test.js) · [Pattern reference](https://refactoring.guru/design-patterns/iterator)

### Mediator

When a case is escalated, coordinate a ticket and follow-up task in one place. Have the parent own both changes. A child needs only to signal the escalation. Check both outputs together.

[Apex](../force-app/main/default/classes/PatternMediator.cls) · [Apex test](../force-app/main/default/classes/PatternMediatorTest.cls) · [LWC](../force-app/main/default/lwc/patternMediator/patternMediator.js) · [Jest](../force-app/main/default/lwc/patternMediator/__tests__/patternMediator.test.js) · [Pattern reference](https://refactoring.guru/design-patterns/mediator)

### Memento

Undo a draft discount without touching the database. Let the editor capture its own state before a change. Restore the snapshot twice to verify later edits cannot corrupt it.

[Apex](../force-app/main/default/classes/PatternMemento.cls) · [Apex test](../force-app/main/default/classes/PatternMementoTest.cls) · [LWC](../force-app/main/default/lwc/patternMemento/patternMemento.js) · [Jest](../force-app/main/default/lwc/patternMemento/__tests__/patternMemento.test.js) · [Pattern reference](https://refactoring.guru/design-patterns/memento)

### Observer

Notify listeners after a quote changes. Subscribe independent consumers, publish to a snapshot and unsubscribe on teardown. Keep this bus scoped to one owner. Use platform events for cross-transaction delivery.

[Apex](../force-app/main/default/classes/PatternObserver.cls) · [Apex test](../force-app/main/default/classes/PatternObserverTest.cls) · [LWC](../force-app/main/default/lwc/patternObserver/patternObserver.js) · [Jest](../force-app/main/default/lwc/patternObserver/__tests__/patternObserver.test.js) · [Pattern reference](https://refactoring.guru/design-patterns/observer)

### State

Prevent a second submission of an approval. Delegate submit to the current state and replace the state after success. Test a repeated click. For persisted approvals enforce concurrency on the server.

[Apex](../force-app/main/default/classes/PatternState.cls) · [Apex test](../force-app/main/default/classes/PatternStateTest.cls) · [LWC](../force-app/main/default/lwc/patternState/patternState.js) · [Jest](../force-app/main/default/lwc/patternState/__tests__/patternState.test.js) · [Pattern reference](https://refactoring.guru/design-patterns/state)

### Strategy

Switch between list and partner pricing. Pass a pricing object or function into the calculation. Compare both on the same input. Keep JS in integer cents and apply the final monetary rounding in Apex.

[Apex](../force-app/main/default/classes/PatternStrategy.cls) · [Apex test](../force-app/main/default/classes/PatternStrategyTest.cls) · [LWC](../force-app/main/default/lwc/patternStrategy/patternStrategy.js) · [Jest](../force-app/main/default/lwc/patternStrategy/__tests__/patternStrategy.test.js) · [Pattern reference](https://refactoring.guru/design-patterns/strategy)

### Template Method

Normalize imported company names before matching. Keep trim and validation in a fixed workflow and override only the matching key. Try a case-sensitive import with the same blank handling.

[Apex](../force-app/main/default/classes/PatternTemplateMethod.cls) · [Apex test](../force-app/main/default/classes/PatternTemplateMethodTest.cls) · [LWC](../force-app/main/default/lwc/patternTemplateMethod/patternTemplateMethod.js) · [Jest](../force-app/main/default/lwc/patternTemplateMethod/__tests__/patternTemplateMethod.test.js) · [Pattern reference](https://refactoring.guru/design-patterns/template-method)

### Visitor

Produce an export label for each kind of activity. Each element selects its visitor method. Add a second visitor for redaction without editing the elements. Adding a new element requires updating every visitor.

[Apex](../force-app/main/default/classes/PatternVisitor.cls) · [Apex test](../force-app/main/default/classes/PatternVisitorTest.cls) · [LWC](../force-app/main/default/lwc/patternVisitor/patternVisitor.js) · [Jest](../force-app/main/default/lwc/patternVisitor/__tests__/patternVisitor.test.js) · [Pattern reference](https://refactoring.guru/design-patterns/visitor)
