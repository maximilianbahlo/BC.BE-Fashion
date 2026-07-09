# BE-terna Fashion Number Series Management

This app provides a central administration surface for Business Central no. series that are stored in setup tables. It scans table relation metadata for setup fields that reference `No. Series`, creates administration lines per company, and can create or update no. series records and setup field assignments from those administration lines.

The app is part of BE-terna Fashion and depends on the main `BE-terna Fashion` app.

## Purpose

Business Central solutions often store no. series references across many setup tables and companies. Maintaining those references manually is error-prone, especially when a rollout needs consistent no. series codes, prefixes, start values, and line definitions across multiple companies.

This app provides:

- A cross-company administration table for no. series setup assignments.
- Initialization from table relation metadata for setup fields that reference `No. Series`.
- A blacklist for table/field combinations that should not be administered.
- Optional initialization from existing no. series assignments and no. series line values.
- Processing actions that create missing no. series, create no. series lines, and write the no. series code back to the referenced setup record.
- Public facade APIs for invoking the administration workflows from pages, tests, or other application code.

## Main Objects

| Object | Purpose |
| --- | --- |
| `No. Series Administration` table | Stores the company, setup table, setup field, no. series code, generated numbers, and processing state. The table is `DataPerCompany = false`, so it can manage multiple companies centrally. |
| `No. Series Admin. Black List` table | Stores company/table/field combinations that should be skipped during initialization. |
| `No. Series Administrations` page | Main administration page for initializing, reviewing, marking, processing, and opening setup records. |
| `No. Series Admin. Black List` page | Maintains the blacklist used by initialization. |
| `No Series Admin Management` codeunit | Public facade for the supported workflows. |
| `No Series Admin Event Bridge` codeunit | Publishes integration events for customization points. |

## Architecture

`No Series Admin Management` is the public facade. It intentionally contains only public workflow methods and delegates implementation to internal concern codeunits:

| Codeunit | Responsibility |
| --- | --- |
| `No Series Admin Metadata Mgt` | Metadata checks for blacklist entries, missing tables or fields, obsolete tables or fields, and setup record lookup. |
| `No Series Admin Nos Builder` | Calculates starting, ending, and warning numbers from prefix settings. |
| `No Series Admin Initialization` | Creates administration lines, recreates blacklist lines, and fills administration lines from existing no. series data. |
| `No Series Admin Processing` | Creates no. series and no. series lines, updates setup records, and marks administration lines as processed. |
| `No Series Admin Actions` | Handles page/action workflows such as setting flags, copying lines between companies, and opening setup records. |

Keep external calls on the facade unless there is a deliberate reason to change the public contract. The internal codeunits are implementation details and can evolve more freely.

## How To Use

### 1. Maintain The Blacklist

Open `No. Series Administrations` and use `Define Black List (if it is necessary)` to open the blacklist page.

Use `Initialize all` on the blacklist page to recreate blacklist entries from setup table relation metadata. Add or keep entries for table/field combinations that should not receive managed no. series assignments.

### 2. Initialize Administration Lines

On `No. Series Administrations`, run `Initialize All`.

This deletes existing administration lines when confirmed, asks for the companies to process, scans setup table relation metadata for fields that reference `No. Series`, and creates one administration line per valid company/table/field combination. Blacklisted combinations are skipped.

### 3. Optionally Fill From Existing Data

Run `Initialize with existing data` to read the current no. series value from each setup record and fill matching administration lines with existing no. series details. This helps bootstrap the administration table from an already configured environment.

### 4. Review And Adjust Lines

Review or edit these fields on `No. Series Administrations`:

- `Company Name`
- `Table No.` and `Field No.`
- `No. Series Code`
- `No. Series Description`
- `No. Series Prefix Sequence`
- `No. Series Prefix`
- `No. Series Company Sign`
- `No. Series Year Sign`
- `No. Series No. Length`
- `Starting Date`
- `Starting No.`, `Ending No.`, and `Warning No.`
- `Increment-by No.`
- `Default Nos.`, `Manual Nos.`, `Date Order`, and `Implementation`

Changing the prefix sequence, prefix values, or number length recalculates `Starting No.`, `Ending No.`, and `Warning No.`.

### 5. Mark Lines For Processing

Select the lines to process and run `Set To Process`. Use `Reset To Process` if a line should be excluded again.

### 6. Create No. Series And Update Setups

Run one of the processing actions:

- `Create No. Series and Assign to setups (delete existing No. Serie lines)` deletes existing no. series lines for matching no. series codes and recreates them.
- `Create No. Series and Assign to setups (update existing No. Serie lines)` keeps existing lines and appends new lines.

Processing only handles administration lines where `To Process = true`, `Processed = false`, `No. Series Code` is set, and `Starting No.` is set. After successful processing, the line is marked as processed and the referenced setup field is updated with the no. series code.

### 7. Open The Related Setup Record

Use `Open Setup Table` from an administration line to open the setup record behind the selected table/field combination. If the setup record does not exist, the action can initialize it after confirmation.

## Public Facade API

Use codeunit `No Series Admin Management` for supported workflow calls:

```al
var
    NoSeriesAdminManagement: Codeunit "No Series Admin Management";
begin
    NoSeriesAdminManagement.NewInitializationNoSeriesAdministrationLines(true, true);
    NoSeriesAdminManagement.InitializationNoSeriesAdministrationLinesWithExistingData(true);
    NoSeriesAdminManagement.CreateNoSeriesAndUpdateSetups(true, false);
end;
```

Available facade methods:

| Method | Use |
| --- | --- |
| `SetNoSeriesNos(var NoSeriesAdministration)` | Recalculate generated no. series numbers for one administration line. |
| `NewInitializationNoSeriesAdministrationLines(AskQuestion, DeleteExisting)` | Initialize administration lines from metadata. |
| `NewInitializationNoSeriesAdministrationBlackList(AskQuestion)` | Recreate blacklist entries from metadata. |
| `InitializationNoSeriesAdministrationLinesWithExistingData(AskQuestion)` | Fill administration lines from existing setup and no. series data. |
| `SetToProcess(var NoSeriesAdministration, ToProcess)` | Set or reset `To Process` on a selected record set. |
| `SetProcessed(var NoSeriesAdministration, Processed)` | Set or reset `Processed` on a selected record set. |
| `CopyLinesFromOneCompanyToOtherCompanies()` | Copy all administration lines from one selected source company to selected target companies. |
| `OpenSetup(NoSeriesAdministration)` | Open or initialize the setup record for one administration line. |
| `CreateNoSeriesAndUpdateSetups(AskQuestion, DeleteExistingNoSerieLines)` | Create/update no. series and assign them to setup fields. |

## How To Extend

### Subscribe To Integration Events

Use `No Series Admin Event Bridge` to customize behavior without modifying the core workflows.

Important events include:

| Event | Use |
| --- | --- |
| `OnSetNoSeriesNos_OnCaseElse` | Handle custom or extended prefix sequence behavior. |
| `OnCreateNoSeriesAdministrationLine_OnBeforeInsert` | Adjust administration lines created during initialization. |
| `OnCreateNoSeriesAdminBlackListLine_OnBeforeInsert` | Adjust blacklist lines created during blacklist initialization. |
| `OnGetPageID_OnBeforeExit` | Override the page that opens for a setup record. |
| `OnFillFieldValuesFromExistingData_OnAfterSetStartingDate` | Adjust the starting date derived from existing no. series data. |
| `OnFillFieldValuesFromExistingData_OnBeforeModify` | Adjust an administration line before existing data initialization modifies it. |
| `OnCreateNoSeriesAndUpdateSetups_OnBeforeFindSet` | Adjust processing filters before lines are found. |
| `OnCreateNoSeriesAndUpdateSetups_OnBeforeInsertNoSeries` | Adjust a no. series record before it is inserted. |
| `OnCreateNoSeriesAndUpdateSetups_OnBeforeInsertNoSeriesLine` | Adjust a no. series line before it is inserted. |
| `OnCreateNoSeriesAndUpdateSetups_OnBeforeModify` | Adjust an administration line before it is marked processed. |

Example subscriber:

```al
[EventSubscriber(ObjectType::Codeunit, Codeunit::"No Series Admin Event Bridge", 'OnCreateNoSeriesAndUpdateSetups_OnBeforeInsertNoSeries', '', false, false)]
local procedure SetDefaultNoSeriesDescription(NoSeriesAdministration: Record "No. Series Administration"; var NoSeries: Record "No. Series")
begin
    if NoSeries.Description = '' then
        NoSeries.Description := NoSeriesAdministration."No. Series Description";
end;
```

### Add New Prefix Behavior

To add a new prefix sequence, extend enum `No. Series Prefix Sequence` and subscribe to `OnSetNoSeriesNos_OnCaseElse`. The standard builder handles the built-in sequence values and raises the event for unsupported values.

### Add New Initialization Rules

Prefer event subscribers over changing `No Series Admin Initialization` directly. Use the before-insert events to change generated administration or blacklist lines. If the selection logic itself must change, keep metadata filtering in `No Series Admin Metadata Mgt` or the initialization codeunit so the facade remains thin.

### Add New Processing Rules

Prefer subscribers to the processing events before inserting no. series, before inserting no. series lines, and before marking administration lines processed. Keep direct setup updates in `No Series Admin Processing` so processing remains auditable from one place.

### Add New UI Actions

Add page actions to `No. Series Administrations` or `No. Series Admin. Black List`, and call the public facade when possible. If the action requires implementation logic, place that logic in an internal concern codeunit and expose only the needed workflow through `No Series Admin Management`.

## Permissions

The app defines two permission sets:

| Permission set | Purpose |
| --- | --- |
| `NoSeries - User` | Read access to no. series administration data and execute access to the pages/codeunits needed for user workflows. |
| `NoSeries - Admin` | Includes `NoSeries - User` and grants insert/modify/delete access for no. series administration tables and no. series data. |

Assign `NoSeries - Admin` to users who initialize, edit, or process administration lines. Assign `NoSeries - User` only where read-oriented access and page/codeunit execution are sufficient.

## Development Notes

- Keep `No Series Admin Management` as the public facade.
- Keep implementation codeunits internal unless a new public API is intentionally required.
- Add new external customization points through `No Series Admin Event Bridge`.
- Add tests against the public facade when possible; the test app is listed in `internalsVisibleTo` for lower-level tests where needed.
- Run an AL package build after changing workflow or permission objects.
