# BE-terna Fashion Item Correction

## What is the purpose of this module

The Item Correction module keeps item-related master data consistent across operational and historical Business Central records after an item or item variant is changed.

When a relevant field on an item or item variant changes, the module creates an `Item Correction Entry` with the old value, the new value, and the field that needs correction. Pending correction work is tracked through open correction entries.

During processing, the module replays the pending corrections against supported document and ledger tables such as purchase lines, sales lines, transfer lines, warehouse lines, item ledger entries, value entries, price lines, stockkeeping units, and other Fashion-specific records. After successful processing, the correction entries are marked as done.

The module is controlled by the `BET FN Item Correction` feature key and the `Use Item Correction` switch in Fashion Setup. The feature key controls rollout and upgrade behavior, while the setup switch controls whether item correction entries can be created and processed in daily use. The module also contains data-upgrade logic to migrate processed correction entries between the legacy Fashion table and the new app-owned `Item Correction Entry` table.

## Architecture overview

```mermaid
flowchart TD
    itemChanges["Item / Item Variant field validation"]
    subscribers["Item and Item Variant event subscribers"]
    eh["Item Correction EH"]
    facade["Item Correction Facade"]
    entry[(Item Correction Entry)]
    pages["Item, model, and bundle page extensions"]
    featureKey["BET FN Item Correction feature key"]
    setupSwitch["Fashion Setup: Use Item Correction"]
    mgt["Item Correction Mgt"]
    query["Item Correction query"]
    correctionEnum["Item Correction enum"]
    documentInterface["Item Correction Document interface"]
    implementations["Document implementation codeunits"]
    targetTables["Sales, purchase, transfer, warehouse, ledger, price, and Fashion tables"]
    eventBridge["Event Bridge integration events"]

    featureKey -- "controls visibility and activation" --> pages
    setupSwitch -- "enables entry creation and processing" --> facade
    itemChanges --> subscribers
    subscribers -- "detect relevant field changes" --> eh
    eh -- "CreateEntryLine(...)" --> facade
    facade -- "inserts pending corrections" --> entry
    pages -- "Start Item Correction" --> facade
    facade -- "queries and processes pending entries" --> mgt
    mgt --> query
    query -- "groups open entries by item" --> entry
    mgt -- "iterates all enum values" --> correctionEnum
    correctionEnum -- "selects implementation" --> documentInterface
    documentInterface --> implementations
    implementations -- "copy changed fields via RecordRef" --> targetTables
    implementations -- "allow field-filter and pre-modify adjustments" --> eventBridge
    mgt -- "marks entries done" --> entry
```

The main responsibilities are split as follows:

- `Item Correction Facade` is the public entry point. It starts processing and creates correction entries for item and item variant changes.
- `Item Correction Mgt` owns the processing flow. It finds open entries, loops through the affected items, delegates to every document implementation, and marks entries as processed.
- `Item Correction Entry` stores the correction backlog and audit information.
- `Item Correction` enum maps each supported document type to a codeunit that implements `Item Correction Document`.
- `Item Correction Document` defines the document implementation contract through `ModifyData(...)`.
- The implementation codeunits in `src/Implementation` update one target table each and use `RecordRef` plus `ChangeDataPerFieldInTables(...)` to copy changed values from the current item or item variant.
- `Event Bridge` provides integration events for adding field filters, adjusting target data before modify, and influencing the processing continuation check.
- The feature-key objects register, install, upgrade, and rollback the feature-key-driven activation path.
- `Use Item Correction` is a Fashion Setup switch added by this app. When it is disabled, the facade does not create correction entries or start processing. Interactive starts show an actionable error that navigates to Fashion Setup.

## Feature Key, Setup Switch, and Conditions

The module is rolled out through the `BET FN Item Correction` feature key and can be switched on or off per company with `Use Item Correction` in Fashion Setup. The feature key is registered by the app install and upgrade code and is implemented by `Use Item Correction` for both feature-key registration and feature-key data upgrade handling.

The feature key is created with these settings:

- Function: `Faster Item Correction (Fashion).`
- Default status: `Disabled`
- Data upgrade required: `true`
- Rollback allowed: `true`
- Mandatory at: `2027-12-31`
- Learn more link: the pull request that introduced the separate item-correction app

The upgrade condition protects pending correction work. The feature key can only be upgraded when the legacy `BET FN Correction Entry Item` table has no open entries with `Correction Done = false`. This means activation migrates only correction entries that are already processed in the legacy table.

The rollback condition follows the same rule in the opposite direction. Rollback is only allowed when the new `Item Correction Entry` table has no open entries with `Correction Done = false`. This prevents pending corrections from being moved back while the new module still has work in progress.

The data-upgrade step migrates correction entries from the legacy table to the new `Item Correction Entry` table. The rollback step copies entries from the new table back to the legacy table. Both paths preserve the entry number, item number, changed field, old and new values, variant code, correction status, correction user, correction date, correction time, and description.

## Retention Policy

The retention policy is registered per company on app install and app upgrade. It registers `Item Correction Entry` as an allowed retention-policy table when it is not registered yet.

The default filter is mandatory and enabled. It keeps entries where `Correction Done = true` and uses `Correction Done Date` with a retention period of `1 Year`. Open correction entries are not part of this retention filter.

## How to Use and Extend the Module

### How to Use

1. Enable the `BET FN Item Correction` feature key after the upgrade conditions are fulfilled.
2. In Fashion Setup, enable `Use Item Correction`. The field is added by the item-correction app and is enabled by default for new setup records.
3. Change a supported item or item variant field. The module creates an `Item Correction Entry`.
4. Review pending and completed entries with the `Correction Entries` action. This action is available on the Item Card, Item List, Bundle Card, Bundle List, and Model Card when the feature key is enabled.
5. Start processing from the Item Card with the `Start Item Correction` action. The action runs the correction for the selected item and asks for confirmation before processing. If `Use Item Correction` is disabled, the user gets an actionable error with a navigation action to Fashion Setup.
6. After successful processing, the module marks the correction entries as done.
7. Completed correction entries are handled by the retention policy described above.

### How to Extend

To add support for another target document or ledger table:

1. Create a new internal codeunit in `src/Implementation` that implements `Item Correction Document`.
2. Implement `ModifyData(var CorrectionEntryItem: Record "Item Correction Entry"; Item: Record Item): Boolean`.
3. Filter the target table to records for the current item and return `true` when there is nothing to change.
4. Build a field filter for the item or item variant fields your implementation supports.
5. Call `ItemCorrectionMgt.CheckThingsToDo(FieldFilter, CorrectionEntryItem)` before scanning the target table.
6. Use `RecordRef` and `ItemCorrectionMgt.ChangeDataPerFieldInTables(...)` for each field mapping from the source item or item variant to the target record.
7. Call `EventBridge.OnBeforeModifyData(...)` before modifying the target record so existing subscribers can adjust the change.
8. Modify the target record only when something changed, and call `ItemCorrectionMgt.GoOnPossible()` inside longer loops.
9. Add a value to the `Item Correction` enum and set its `Implementation` to the new codeunit.
10. Add or update tests that cover the correction-entry creation, processing, and completion state for the new target table.

To add another corrected item field:

1. Add an event subscriber for the item or item variant validation event if no suitable subscriber exists yet.
2. Add a handler in `Item Correction EH` that compares `Rec` and `xRec` and calls `CreateEntryLine(...)` on `Item Correction Facade` when the value changed.
3. Add the field number to the relevant implementation `BuildFieldFilter(...)` methods, or use the `Event Bridge` field-filter event when extending the filter through an event subscriber.
4. Add the field mapping to each target implementation that must receive the corrected value.
5. Verify that the correction entry contains the right field number and that processing changes only the intended target records.

To adjust the existing flow without adding a new document implementation, prefer the published integration events:

- Use the facade events to intercept or react to starting the correction process and creating correction entries.
- Use `Event Bridge` to add supported field numbers, adjust a target record before it is modified, or override the continuation rule used by long-running processing.