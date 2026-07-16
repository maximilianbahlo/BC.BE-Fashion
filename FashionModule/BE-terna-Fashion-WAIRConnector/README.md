# BE-terna Fashion WAIR Connector

## What is the purpose of this module

The Fashion WAIR Connector integrates BE-terna Fashion in Microsoft Dynamics 365 Business Central with the WAIR platform. It exchanges fashion master data, historic transactions, current operational data, and replenishment recommendations through the WAIR Connector App provided by AI4R B.V.

The outbound integration sends master data such as brands, merchandise categories, collections, colors, units of measure, materials, seasons, sizes, items, item images, locations, and stock targets. It also sends historic sales and stock mutations, together with operational transfers, purchases, and stock balances.

The inbound integration retrieves WAIR stock target and transfer recommendations. Recommendations are stored as internal header and line documents so users can inspect, validate, process, ignore individual lines, or abandon a recommendation. Processed stock targets update Fashion keep-in-stock quantities, while processed transfer recommendations create Fashion restacking data.

The module supports assisted setup, manual execution from the `Fashion-WAIR Setup` page, recurring execution through batch codeunits, a dedicated WAIR role center, and event logging for integration runs. Export and import implementations are selected through extensible enums and interfaces, allowing the default behavior to be replaced by another implementation.

## Architecture overview

```mermaid
flowchart TD
    fashionData["Business Central and BE-terna Fashion data"]
    changes["Master-data event subscribers"]
    syncFlags["Sync with WAIR flags"]
    setup["Fashion-WAIR Setup"]
    wizard["Fashion-WAIR assisted setup"]
    manual["Setup page actions"]
    batches["Job queue batch codeunits"]
    exportFactory["Export Mgt."]
    importFactory["Import Mgt."]
    exportInterfaces["Master, historic, and operational export interfaces"]
    importInterfaces["Stock target and transfer import interfaces"]
    defaultExports["Default export codeunits"]
    defaultImports["Default recommendation retrieval codeunits"]
    wairApp["Wair Connector App / WAIR platform"]
    recommendationDocs["WR stock target and transfer documents"]
    fashionTargets["Keep-in-stock quantities and restacking data"]
    eventLog[("WAIR Event Log")]
    extensionEvents["Integration events"]

    wizard --> setup
    fashionData --> changes
    changes --> syncFlags
    setup -- "selects implementations and processing options" --> exportFactory
    setup -- "selects implementations and processing options" --> importFactory
    manual --> exportFactory
    manual --> importFactory
    batches --> exportFactory
    batches --> importFactory
    exportFactory --> exportInterfaces
    importFactory --> importInterfaces
    exportInterfaces --> defaultExports
    importInterfaces --> defaultImports
    fashionData --> defaultExports
    syncFlags --> defaultExports
    defaultExports --> wairApp
    wairApp --> defaultImports
    defaultImports --> recommendationDocs
    recommendationDocs --> fashionTargets
    defaultExports --> eventLog
    defaultImports --> eventLog
    extensionEvents --> defaultExports
    extensionEvents --> defaultImports
```

The main responsibilities are split as follows:

- `Fashion-WAIR Setup` stores the implementation selections, export checkpoints, chunk sizes, sales sources, import-processing switches, and number series used by the connector.
- `Fashion-WAIR Wizard` registers and opens the assisted setup. The Business Central checklist also exposes assisted and manual setup entries for the connector role.
- `Export Mgt.` resolves the configured implementation for master, historic, or operational exports through the corresponding interface.
- `Import Mgt.` resolves the configured implementation for stock target or transfer recommendation imports.
- `Export Master Data`, `Export Historic Data`, and `Export Operational Data` contain the default outbound mappings and send data through the dependent Wair Connector App.
- `Retrieve WR Stock Targets` and `Retrieve WR Transfers` retrieve recommendations, create internal recommendation documents, validate their lines, and process accepted recommendations into Fashion data.
- The batch codeunits provide job queue entry points for recurring exports and imports.
- `WAIR Management` provides shared identifier lookup, synchronization reset, and event-log initialization and completion helpers.
- `WAIR Event Log` records the interface, event, data and transaction types, start and end times, result, and processed record count.
- Master-data table extensions and event subscribers maintain the `Sync with WAIR` state used for incremental exports.
- Integration events in the default handlers allow extensions to filter source records, adjust buffers and recommendation documents, replace processing, and react before or after key operations.

## Data Flows

### Outbound Master Data

The master-data handler exports:

- Brands
- Merchandise categories based on divisions, main waregroups, and item categories
- Collections
- Colors
- Units of measure
- Materials
- Seasons
- Sizes
- Items, variants, barcodes, units of measure, attributes, and item images
- Locations
- Stock targets

Most master-data entities use a `Sync with WAIR` field maintained by event subscribers. Incremental exports select changed records, while a full load exports the complete supported data set. The setup page also provides a guarded action for resetting master-data synchronization status.

### Outbound Historic Data

Historic exports send sales and stock movements:

- Sales from Item Ledger Entries
- Sales from Fashion SLSRPT statistics
- Stock mutations from Item Ledger Entries

The setup stores the last processed entry numbers and supports configurable chunk sizes. Sales sources can be enabled independently. Interactive execution can split a transmission into smaller batches, and the corresponding batch codeunits are suitable for scheduled execution.

### Outbound Operational Data

Operational exports send:

- Transfers, including supported transfer orders, transfer-related sales documents, and Fashion restacking requests
- Purchases, including supported purchase orders and Fashion advice documents
- Current stock per item SKU and location

### Inbound Recommendations

The connector retrieves two recommendation types from WAIR:

- Stock target recommendations are stored in `WR Stock Target Header` and `WR Stock Target Line`. Processing updates `BET FN Keep In Stock Qties` records.
- Transfer recommendations are stored in `WR Transfer Header` and `WR Transfer Line`. Processing creates Fashion restacking documents and inbound restacking data.

Both document types support validation before processing, error information on headers and lines, ignoring selected lines, and abandoning recommendations. Setup switches control automatic processing, and separate number series identify the internal recommendation documents.

## Setup and Operation

### Initial Setup

1. Install the required `BE-terna Fashion` and `Wair Connector App` dependencies.
2. Run the `Set up BE-terna Fashion-WAIR Connector` assisted setup from Guided Experience, or open `Fashion-WAIR Setup` for manual configuration.
3. Select the master-data, historic-data, and operational-data export implementations. Select the stock target and transfer import implementations. The app provides a `Default` implementation for each interface.
4. Configure merchandise category levels, discount reasons, attachment types, and the connection settings required by the dependent Wair Connector App.
5. Configure the sales sources, sales and stock-mutation chunk sizes, and the recommendation number series.
6. Decide whether imported stock target and transfer recommendations should be processed automatically.
7. Assign the connector permission sets and, when appropriate, the `Fashion WAIR Connector` profile and role center to operational users.

### Manual Operation

Use the actions on `Fashion-WAIR Setup` to run individual exports and imports. Master-data actions ask whether a full load should be sent. Historic exports can be split into smaller transmissions. Recommendation pages let users check, process, or abandon imported recommendations and mark individual lines to be ignored.

Use `WAIR Event Logs` to review integration activity and results. The connector role center provides cues and navigation for the setup, recommendation documents, and integration monitoring pages.

### Scheduled Operation

Add the required batch codeunits to the Business Central job queue:

- `WAIR Batch Export Master Data`
- `WAIR Batch Export Sales`
- `WAIR Batch Exp. Stock Mutation`
- `WAIR Batch Exp. Transfers`
- `WAIR Batch Exp. Purchases`
- `WAIR Batch Exp. Stocks`
- `WAIR Batch Exp. Stock Targets`
- `WAIR Batch Exp. St. Targ. Full`
- `WAIR Batch Imp. Stock Targets`
- `WAIR Batch Imp. Transfers`

Choose the schedule according to the required freshness and expected data volume. Configure and test the connector in a sandbox before enabling recurring jobs in production, especially when full loads or automatic recommendation processing are enabled.

## How to Extend the Module

### Replace an Export or Import Implementation

1. Create a codeunit that implements the relevant interface: `IExport Master Data Handler`, `IExport Historic Data Handler`, `IExport Operational Data Handler`, `IRetrieve WR Stock Targets Handler`, or `IRetrieve WR Transfers Handler`.
2. Extend the corresponding implementation enum with a new value and map that value to the codeunit through the enum value's `Implementation` property.
3. Select the new implementation on `Fashion-WAIR Setup`.
4. Verify both manual and batch execution, event logging, checkpoint behavior, and error handling for the replacement implementation.

### Adjust the Default Mappings and Processing

Prefer the published integration events when the default implementation remains responsible for the flow:

- Subscribe to `OnBeforeExport...` events to replace an export or modify its temporary WAIR buffer.
- Subscribe to source-filter and `OnBeforeInsert...Buffer` events to include, exclude, or enrich exported data.
- Use `OnBeforeCommitExport` when a caller must control commit or user-message behavior.
- Subscribe to recommendation header and line creation events to enrich imported documents.
- Use the recommendation check and process events to add validation, replace processing, or react after successful handling.

When adding a new mapping, keep the Business Central source record, WAIR buffer, synchronization status, event-log data type, full-load behavior, and incremental checkpoint behavior consistent. Add tests for successful transmission, rejected or incomplete data, retries, and recommendation validation and processing where applicable.