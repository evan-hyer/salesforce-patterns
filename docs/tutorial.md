# Build a partner quote preview

After the walkthrough, [test the quote preview](testing.md) with a pending request, a failed attempt and a successful retry.

A rep wants an immediate estimate and a server check before discussing a discount. The same screen should work in a clean scratch org and a sandbox that uses Nebula Logger. Start with the [setup commands](../README.md#run-locally).

## 1. Specify the pricing rule

Open [the strategy test](../force-app/main/default/lwc/patternStrategy/__tests__/patternStrategy.test.js). For a partner, 105 cents becomes 94.5 cents and rounds to 95. Standard pricing keeps all 105 cents. Run the focused test.

```sh
npm test -- -t Strategy
sf apex run test --class-names PatternStrategyTest --target-org summit --result-format human --wait 10
```

Compare [the JS functions](../force-app/main/default/lwc/patternStrategy/patternStrategy.js) with [the Apex implementations](../force-app/main/default/classes/PatternStrategy.cls). A JS caller passes a function to estimate. Apex assigns a Pricing implementation and calls net. Keeping the rule separate lets another screen reuse it. Two implementations can drift, so add the same rounding cases to both test suites when changing percentages.

## 2. Make the server responsible for the final amount

Read [PatternFacade](../force-app/main/default/classes/PatternFacade.cls). Its public method rejects amounts outside 1 through 100,000,000 cents, converts to Decimal dollars, selects the policy and passes the result to [PatternAdapter](../force-app/main/default/classes/PatternAdapter.cls) for final rounding and completion logging. The method has side effects, so the card invokes Apex imperatively without caching.

Run this in the Developer Console Execute Anonymous window after deployment.

```apex
Assert.areEqual(0.95, PatternFacade.quote(105, true));
Assert.areEqual(1.05, PatternFacade.quote(105, false));
```

The checkbox simulates eligibility. Before attaching this to real opportunities, replace the flag with a record ID, query eligible terms and list price in user mode, and enforce approval rules before saving. Sharing alone does not check field access.

## 3. Connect the Lightning card

Open [the template](../force-app/main/default/lwc/quotePreview/quotePreview.html) beside [the controller](../force-app/main/default/lwc/quotePreview/quotePreview.js). Trace the input change through cents and localTotal. Enter 1.05, select the partner option and check the $0.95 estimate. Click **Check price**. The [client facade](../force-app/main/default/lwc/patternFacade/patternFacade.js) sends the named parameters and converts the response. Editing the amount clears the previous result.

The busy flag disables inputs and prevents a second request. A successful request dispatches a local quotepreviewed event without a customer payload. A rejection clears the busy flag and offers a retry. Run the [DOM tests](../force-app/main/default/lwc/quotePreview/__tests__/quotePreview.test.js) to exercise both paths.

```sh
npm test -- quotePreview
```

## 4. Log through ILogger with Nebula

[PatternAdapter](../force-app/main/default/classes/PatternAdapter.cls) resolves NebulaQuoteLog by name and exposes it as [ILogger](../force-app/main/default/classes/ILogger.cls). Preview calls `audit.info('QUOTE_PREVIEWED')` without passing prices or customer data. PatternFacade calls `audit.flush()` once at the end of the request. Only [the vendor adapter](../nebula/main/default/classes/NebulaQuoteLog.cls) calls `Logger.info` and `Logger.saveLog`. The [spy test](../force-app/main/default/classes/PatternAdapterTest.cls) verifies the event and flush order.

If the adapter is absent, NullLogger discards events so a clean scratch org can run the card. An installed adapter's errors propagate. When upgrading an org with the old QuoteLog interface, deploy both directories in the same command so the implementation and its callers change together.

For a training org, install the **unlocked** version from [Nebula Logger](https://github.com/jongpie/NebulaLogger#installation). These commands use version 4.19.5. The managed package has a namespace and requires adapting the vendor calls.

```sh
sf package install --package 04tg7000000IzRdAAK --target-org summit --wait 30 --publish-wait 10 --no-prompt
sf project deploy start --source-dir force-app --source-dir nebula --target-org summit --test-level RunLocalTests --wait 45
sf apex run test --class-names NebulaQuoteLogTest --target-org summit --result-format human --wait 10
```

Configure the package permissions and INFO logging for the training user. Check a quote, then look for QUOTE_PREVIEWED in Nebula after event processing. The smoke test checks that the quote succeeds with the integration installed. Log visibility also depends on the org settings. The sample propagates logger failures to the card. Decide whether logging failures should block a real transaction. For batches buffer entries and flush once at the transaction boundary.

## 5. Extend it

Add a reseller strategy with 15% off. First assert that 1,000 cents yields 850 and 105 cents yields 89. Add the rule in both languages, replace the checkbox with a tier selector and reject unknown tiers in Apex. Update the mocked call contract and run both suites. If discounts now require approval, try the [approval chain](catalog.md#chain-of-responsibility) before adding another condition to the screen.

For a deployment rehearsal use the [GitHub workflow instructions](../README.md#deployment). To validate locally without saving metadata, append `--dry-run` to the deploy command.
