# Working in this Salesforce DX project

Start with README.md, docs/catalog.md and the matching test. Pick a pattern for a concrete change, such as a new rate policy or a second notification channel. Prefer a direct function when nothing varies.

1. Pair Pattern<Name>.cls and Pattern<Name>Test.cls in force-app/main/default/classes with the corresponding pattern<Name> service and __tests__ under lwc. Include metadata companions at the project API version. Keep service modules unexposed.
2. Preserve the thin PatternFacade entry point. Validate at the server boundary, use explicit sharing, enforce CRUD/FLS with user-mode queries and DML for new persistence, and bulkify record operations. Avoid SOQL, DML and log flushes in loops. Keep tests independent of org data.
3. Use integer cents for client arithmetic, Decimal and explicit rounding on the server. Treat client prices and eligibility as untrusted. Keep mutable UI state per instance, replace changed objects, unsubscribe on disconnect and test DOM behavior with mocked Apex.
4. Inject ILogger into Apex callers. Keep Nebula Logger calls in nebula/main/default/classes/NebulaQuoteLog.cls. Preserve the optional Type.forName contract and the no-op NullLogger fallback. Flush once at the transaction boundary. Use fixed event names. Never log raw records, exception payloads or credentials.
5. Add an observable success assertion and a boundary or failure case where relevant. Update docs/catalog.md, README links and the walkthrough when behavior changes.
6. Run npm ci, npm test and npm run format. Review formatting changes. Validate in an authorized training org with the README deploy command plus --dry-run. Include nebula only with the unlocked dependency installed. Report separately which org checks actually ran. Keep auth files and local CLI state out of Git.
