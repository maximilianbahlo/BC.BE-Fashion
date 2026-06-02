---
name: auto-demodata
description: 'Generate demo data AL codeunits for BE-Fashion-Demo app. Use when: PR has CreateDemoData label, new tables/enums added to FashionSource, generating Business Central Contoso demo data, creating Process Codeunits for fashion demo modules.'
---

# Auto-DemoData Generation for BE-terna Fashion

## Purpose

Generate demo data AL codeunits for the BE-Fashion-Demo app based on new or changed entities in the main Fashion app (`FashionSource/BE-Fashion.app.source`).

## Context

The BE-terna Fashion Demo app creates realistic demo data for Business Central using the Microsoft Contoso Demo Data framework. Demo data is organized into **modules** (Core, Finance, Inventory, MerchandiseMgt, Pricing, Purchase, Sales, Warehouse) and **phases** (Setup → MasterData → Transactional → Historical).

## Architecture Rules

### Folder Structure

```
src/<Module>/
├── Start/              # Module registration & implementation (implements "Contoso Demo Data Module" interface)
│   ├── BEFashion<Module>.EnumExt.al
│   ├── BEFashion<Module>Impl.Codeunit.al
│   └── Fashion<Module>Demo.PermissionSet.al
├── 1-Setup/            # Setup data Process CUs
├── 2-MasterData/       # Master data Process CUs
├── 3-Transactional/    # Transactional Process CUs
├── 4-Historical/       # Historical Process CUs
└── Label/              # Labels (captions, translations)
```

### Codeunit Patterns

#### Module Implementation (0_Module)
```al
codeunit <ID> "<Module> Impl" implements "Contoso Demo Data Module"
{
    Access = Internal;

    procedure RunConfigurationPage()
    begin
        Page.Run(Page::"Fashion Demo Data Setup");
    end;

    procedure GetDependencies(): List of [Enum "Contoso Demo Data Module"]
    // Return list of dependent modules

    procedure CreateSetupData()
    // Call Setup Process CUs

    procedure CreateMasterData()
    // Call Master Data Process CUs

    procedure CreateTransactionalData()
    // Call Transactional Process CUs

    procedure CreateHistoricalData()
    // Call Historical Process CUs
}
```

#### Process Codeunit (1_Setup, 2_MasterData, etc.)
```al
namespace BeTerna.Fashion.Demo.<Module>;

codeunit <ID> "<Descriptive Name>"
{
    Access = Internal;
    Permissions = tabledata "<Table>" = ri;

    trigger OnRun()
    begin
        CreateData();
    end;

    local procedure CreateData()
    begin
        // Implementation using Contoso patterns
    end;
}
```

### Key Conventions

1. **Namespace**: `BeTerna.Fashion.Demo.<Module>`
2. **Access**: All Process CUs are `Access = Internal`
3. **Permissions**: Declare all table data permissions explicitly
4. **Trigger**: Use `OnRun()` trigger for Process CUs that are called via `.Run()`
5. **Minimal vs Extended**: Check `DemoToolHelper.IsDataCreationTypeMinimal()` to skip extended data
6. **No duplication**: Reuse existing Process CUs; extract shared logic
7. **Object IDs**: Use IDs in assigned Fashion Demo range (5240xxx / 5594xxx)
8. **German locale**: Demo data uses German locale (Language ID 1031) for text values

### Data Generation Guidelines

When generating demo data for a new entity:

1. **Identify the module** the entity belongs to (by namespace/functional area)
2. **Determine the phase** (Setup, MasterData, Transactional, Historical)
3. **Create a Process CU** in the appropriate folder
4. **Registration is automatic** – the script's `Update-ImplCodeunit` step adds the variable and `.Run()` call to the Module Implementation
5. **Use realistic fashion data** (brands, seasons, colors, sizes, styles)
6. **Follow existing patterns** in the same module for consistency
7. **Declare permissions** for all tables accessed

### Example Fashion Demo Data Values

- **Seasons**: SS24, AW24, SS25, AW25
- **Brands**: Various fashion brand codes
- **Colors**: Standard fashion color codes
- **Sizes**: S, M, L, XL or numeric (36-48)
- **Order Types**: NOR (Normal), REP (Replenishment), SAM (Sample)
- **Countries**: DE, AT, CH, IT, FR, US

## Input

The agent receives:
- List of changed/new AL files in the PR (from `FashionSource/BE-Fashion.app.source`)
- The existing demo data structure for context

## Output

The agent produces:
- New Process Codeunit `.al` files in `FashionDemo/BE-Fashion-Demo.app.source/src/`
- All files follow the conventions above

**Automatic registration:** The `Invoke-DemoDataGeneration.ps1` script automatically registers new Process CUs in the Module Implementation codeunit (`BEFashion<Module>Impl.Codeunit.al` in `Start/`) via its `Update-ModuleDependencies` / `Update-ImplCodeunit` steps, which insert both the variable declarations and `.Run()` calls in the appropriate phase procedure. No manual registration is needed.

## Validation Criteria

- [ ] AL files compile (valid syntax)
- [ ] Correct namespace used
- [ ] Correct folder placement
- [ ] Module Implementation updated to call new Process CUs (done automatically by script)
- [ ] Permissions declared for all table access
- [ ] Object IDs in valid range
- [ ] No duplicate logic with existing Process CUs
