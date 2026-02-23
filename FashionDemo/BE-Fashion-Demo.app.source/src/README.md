# BE-terna Fashion Demo Dataset - Developer Guide

> **📖 Looking for user documentation? See [docs/README.md](../docs/README.md)**

## Overview

The **BE-terna Fashion Demo Dataset** app provides comprehensive demo data for exploring and testing BE-terna Fashion capabilities in Business Central. This app creates setup, master data, transactional data, and historical data across all Fashion modules.

**This document is for developers who want to contribute to the demo dataset.**

## Architecture

1. **Demo Tool Layer**: User interface for triggering demo data creation
2. **Interface Layer**: `Fashion Demo Data Module` interface defining the contract (Public)
3. **Module Layer**: Module implementations organized by functional area (Internal)
4. **Process Layer**: Reusable process codeunits for specific data creation logic (Internal)
5. **External Dependencies**: Microsoft Contoso Demo Dataset and BE-terna Fashion base app

### Key Design Principles

- **Interface-based**: All modules implement the `Fashion Demo Data Module` interface for consistency
- **Separation of Concerns**: Module CUs orchestrate, Process CUs implement logic
- **Reusability**: Process CUs are shared across modules to avoid code duplication
- **Phased Data Creation**: Four distinct phases (Setup → Master → Transactional → Historical)
- **Internal Access**: All implementations are internal; only the interface is public

## Folder Structure

```
src/
├── Core/              # Core module implementations
├── DemoTool/          # Demo tool UI and interface definition
├── Finance/           # Finance module demo data
├── Inventory/         # Inventory module demo data
├── MerchandiseMgt/    # Merchandise management demo data
│   ├── 0_Module/      # Module implementation (implements interface)
│   ├── 1_Setup/       # Setup data creation logic
│   ├── 2_MasterData/  # Master data creation logic
│   └── ...
├── Pricing/           # Pricing module demo data
├── Purchase/          # Purchase module demo data
├── Sales/             # Sales module demo data
└── Warehouse/         # Warehouse module demo data
```

## How to Contribute

### 1. Update an Existing Module

To add new demo data to an existing module:

1. **Locate the Module Implementation** in the appropriate module folder (e.g., `MerchandiseMgt/0_Module/`)

2. **Add your calls** to the appropriate procedure:
   - `CreateSetupData()` - for setup tables and configuration
   - `CreateMasterData()` - for master data records
   - `CreateTransactionalData()` - for transactional documents
   - `CreateHistoricalData()` - for historical data

3. **Keep Module CUs clean** - they should only orchestrate calls to Process CUs:
   ```al
   procedure CreateSetupData()
   var 
       SomeLogicOfYourProcess: Codeunit "Some Logic of Your Process";
   begin
       SomeLogicOfYourProcess.CreateSetupData();
   end;
   ```

4. **Create Process CUs** for actual logic implementation (see next section)

5. **Handle dependencies** appropriately - update module dependencies if needed

6. **Support Minimal vs. Full** data creation when relevant:
   ```al
   if DemoToolHelper.IsDataCreationTypeMinimal() then
       exit;
   ```

7. **Test thoroughly** by running the Demo Data Creation from the Demo Tool page

### 2. Create a New Process Codeunit

To create reusable demo data logic:

1. **Create a new Codeunit** in the appropriate folder (e.g., `1_Setup/` or `2_MasterData/`)

2. **Name it descriptively** according to its purpose (e.g., "Update Sales Prices")

3. **Implement the interface** (optional but recommended for consistency):
   ```al
   codeunit 5594805 "Your Process Logic" implements "Fashion Demo Data Module"
   {
       Access = Internal;
       
       procedure CreateSetupData()
       begin
           // Implement setup logic
       end;
       
       procedure CreateMasterData()
       begin
           // Implement master data logic
       end;
       
       procedure CreateTransactionalData()
       begin
           // Implement transactional logic
       end;
       
       procedure CreateHistoricalData()
       begin
           // Implement historical logic
       end;
   }
   ```

4. **Reuse existing code** from standard BC or other demo data codeunits

5. **Return created data** (as List, Dictionary, or Record) for use by dependent processes

6. **Call from Module CU** in the appropriate procedure (do NOT use OnRun trigger):
   ```al
   procedure CreateMasterData()
   var 
       YourProcessLogic: Codeunit "Your Process Logic";
   begin
       YourProcessLogic.CreateMasterData();
   end;
   ```

### 3. Create a New Module

To add a completely new module:

1. **Follow the Microsoft guidelines**: [Getting-Started-Guide](https://github.com/microsoft/ALAppExtensions/blob/main/Apps/W1/ContosoCoffeeDemoDataset/app/Getting-Started.md)

2. **Create the folder structure**:
   ```
   YourModule/
   ├── 0_Module/           # Module implementation
   ├── 1_Setup/            # Setup process CUs
   ├── 2_MasterData/       # Master data process CUs
   ├── 3_Transactional/    # Transactional process CUs
   └── 4_Historical/       # Historical process CUs
   ```

3. **Implement the interface** in your module CU with `Access = Internal`

4. **Register your module** with the Demo Tool orchestrator

## Best Practices

- ✅ **Always implement the interface** for consistency
- ✅ **Keep Module CUs as orchestrators** - they only call Process CUs
- ✅ **Mark implementations as Internal** - only the interface is Public
- ✅ **Return created records** from Process CUs for dependent processes
- ✅ **Reuse existing code** from BC standard or Contoso demo dataset
- ✅ **Test with both Minimal and Full** data creation modes
- ❌ **Don't duplicate code** - extract to reusable Process CUs
- ❌ **Don't break dependencies** - ensure correct call order

