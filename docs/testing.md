# Test the same Summit quote two ways

Submit a $100 partner quote twice before the first response arrives. The expected result is one request for 10,000 cents, a $90 server total and one quotepreviewed event. A separate Apex spy verifies that the preview calls QUOTE_PREVIEWED and flushes once. Core deployments discard those calls unless a logger adapter is installed.

| Concern | Native example | Companion example |
| --- | --- | --- |
| Pricing, validation and rounding | [PatternFacadeTest](../force-app/main/default/classes/PatternFacadeTest.cls) | [SummitChecksTest](../testing/main/default/classes/SummitChecksTest.cls) |
| Ordered logger calls | [PatternAdapterTest](../force-app/main/default/classes/PatternAdapterTest.cls) | [Ordered event assertion](../testing/main/default/classes/SummitChecksTest.cls) |
| Pending requests and retry | [QuotePreview](../force-app/main/default/lwc/quotePreview/__tests__/quotePreview.test.js) | [Controlled promise and event capture](../testing/jest/summitChecks.test.js) |
| Cache hits | [PatternProxy](../force-app/main/default/lwc/patternProxy/__tests__/patternProxy.test.js) | [Different rates per zone](../testing/jest/summitChecks.test.js) |

## Run Jest locally

```sh
npm ci
npm test
npm run test:companion
```

Both suites use Salesforce's Jest runner configuration. The optional suite imports [@evan-hyer/lwc-jest](https://www.npmjs.com/package/@evan-hyer/lwc-jest). It holds the mocked price request open and checks that no event fires early. A separate test rejects the first attempt and verifies the successful retry. The mock verifies the UI contract. Apex owns the actual calculation.

## Run the optional Apex tests

Deploy [SfCheck source](https://github.com/evan-hyer/apex-unit-testing-pattern/tree/main/packages/apex) to a development org using the [library instructions](https://github.com/evan-hyer/apex-unit-testing-pattern#apex-in-five-minutes). From this checkout, replace my-dev with that org's alias.

```sh
sf project deploy start --dry-run --target-org my-dev --source-dir force-app --source-dir testing/main/default/classes --test-level RunSpecifiedTests --tests SummitChecksTest --wait 15
```

Add --source-dir nebula only where the unlocked Nebula Logger dependency is installed. Normal force-app deployments have no SfCheck dependency.

## Try a regression

In a disposable checkout replace the cached lookup in patternProxy.js with a constant zero return after loading the rate. The old constant-zero fixture cannot distinguish East from West. The companion test expects [0, 0, 9, 0] and checks that the source receives East and West once each. Restore the lookup and rerun both commands.

For fixtures requiring actual records, see [staging and cache isolation](https://github.com/evan-hyer/apex-unit-testing-pattern/blob/main/docs/fixtures.md).
