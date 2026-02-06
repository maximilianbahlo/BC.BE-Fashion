# 🆔 OLD CODE ID REGISTRY
**Fashion Demo App - Legacy Codeunit ID Preservation Map**

*Created: October 21, 2025*  
*Purpose: Track and preserve all existing Object IDs during migration*  
*Critical Rule: NEVER change these IDs - Breaking Change Protection*

---

## 📋 Overview

**Total Old Codeunits:** 74 objects  
**ID Range Used:** 5594401-5594498 (98 IDs from 100-ID range)  
**Available IDs:** 5594499-5594500 (2 IDs remaining)  
**Status:** ⚠️ **ID SPACE CRITICAL** - Only 2 IDs left!

### ⚠️ Critical ID Conflicts Detected

| Conflict # | ID | Old Code (MUST PRESERVE) | New Code (MUST CHANGE) | Severity |
|------------|-----|--------------------------|------------------------|----------|
| **#1** | 5594401 | OUT INVRPT (EDI) | FashionInventory EnumExt | 🔴 HIGH |
| **#2** | 5594402 | IN SLSRPT (EDI) | FashionCore EnumExt | 🔴 HIGH |
| **#3** | 5594408 | Shop Classification | FashionInventory Impl | 🔴 HIGH |

**RESOLUTION REQUIRED IMMEDIATELY** - See [Conflict Resolution Strategy](#conflict-resolution-strategy) below

---

## 🗂️ Complete ID Registry (Alphabetical by Module)

### 📦 FashionCore Module (5 old codeunits)

| Object ID | Codeunit Name | Business Function | File Location | Preserve? | Migration Target | Status |
|-----------|---------------|-------------------|---------------|-----------|------------------|--------|
| 5594457 | BET FD Create Fashion Dim | Fashion dimensions 1-7 | TODO/FashionCore/ | ✅ YES | Keep same ID in new structure | 🔴 NOT MIGRATED |
| 5594467 | BET FD Create Order Type | Order type codes | TODO/FashionCore/ | ✅ YES | CreateOrderTypes.Codeunit.al | 🔴 NOT MIGRATED |
| 5594405 | BET FD Create Return Reason | Return reason codes | TODO/FashionCore/ | ✅ YES | CreateReturnReasons.Codeunit.al | 🔴 NOT MIGRATED |
| 5594476 | BET FD Create Shipment Method | Shipment method codes | TODO/FashionCore/ | ✅ YES | CreateShipmentMethods.Codeunit.al | 🔴 NOT MIGRATED |
| 5594477 | BET FD Create Shipping Cost | Shipping cost setup | TODO/FashionCore/ | ✅ YES | CreateShippingCosts.Codeunit.al | 🔴 NOT MIGRATED |

**Additional Core Setup Codeunits (in \_SplitIntoMoreModules folder):**

| Object ID | Codeunit Name | Business Function | File Location | Preserve? | Migration Target | Status |
|-----------|---------------|-------------------|---------------|-----------|------------------|--------|
| 5594456 | BET FD Create Fashion Data | Fashion Setup initialization | TODO/\_SplitIntoMoreModules/ | ✅ YES | CreateFashionSetup.Codeunit.al | 🔴 NOT MIGRATED |
| 5594460 | BET FD Create Fashion NoSeries | Number Series | TODO/\_SplitIntoMoreModules/ | ✅ YES | CreateFashionNoSeries.Codeunit.al | 🔴 NOT MIGRATED |
| 5594468 | BET FD Create Posting | Posting groups | TODO/\_SplitIntoMoreModules/ | ✅ YES | CreatePostingGroups.Codeunit.al | 🔴 NOT MIGRATED |
| 5594470 | BET FD Create Report Setup | Report selection | TODO/\_SplitIntoMoreModules/ | ✅ YES | CreateReportSetup.Codeunit.al | 🔴 NOT MIGRATED |
| 5594446 | BET FD Create Country/Region | Countries/Regions | _DONE/ | ✅ YES | ✅ Already migrated (ID preserved) | ✅ DONE |
| 5594406 | BET FD Create Transport Mthds | Transport methods | TODO/FashionInventory/ | ⚠️ REVIEW | Likely Core, currently in Inventory | 🔴 NOT MIGRATED |
| 5594407 | BET FD Create Entry/Exit Pnts | Entry/Exit points | TODO/FashionInventory/ | ⚠️ REVIEW | Likely Core, currently in Inventory | 🔴 NOT MIGRATED |

**FashionCore Total:** 12 codeunits (9 setup + 3 master)

---

### 🏷️ FashionInventory Module (21 old codeunits)

| Object ID | Codeunit Name | Business Function | File Location | Preserve? | Migration Target | Status |
|-----------|---------------|-------------------|---------------|-----------|------------------|--------|
| 5594442 | BET FD Create Brand | Brand master data | TODO/FashionInventory/ | ✅ YES | CreateBrands.Codeunit.al | ✅ PARTIAL (exists as FDCreateBrand) |
| 5594444 | BET FD Create Colour | Color codes | TODO/FashionInventory/ | ✅ YES | CreateColors.Codeunit.al | ✅ PARTIAL (exists as FDCreateColour) |
| 5594479 | BET FD Create Size | Size codes | TODO/FashionInventory/ | ✅ YES | CreateSizes.Codeunit.al | 🔴 NOT MIGRATED |
| 5594474 | BET FD Create Season | Season codes | TODO/FashionInventory/ | ✅ YES | CreateSeasons.Codeunit.al | 🔴 NOT MIGRATED |
| 5594451 | BET FD Create Division | Division codes | TODO/FashionInventory/ | ✅ YES | CreateDivisions.Codeunit.al | 🔴 NOT MIGRATED |
| 5594431 | BET FD Create Unit of Measure | Units (PCS, Box) | TODO/FashionInventory/ | ✅ YES | CreateUnitsOfMeasure.Codeunit.al | 🔴 NOT MIGRATED |
| 5594465 | BET FD Create Location | Warehouse locations | TODO/FashionInventory/ | ✅ YES | CreateLocations.Codeunit.al | 🔴 NOT MIGRATED |
| 5594462 | BET FD Create Item Category | Item categories | TODO/FashionInventory/ | ✅ YES | CreateItemCategories.Codeunit.al | 🔴 NOT MIGRATED |
| 5594492 | BET FD Create Item Tracking | Item tracking codes | TODO/FashionInventory/ | ✅ YES | CreateItemTracking.Codeunit.al | 🔴 NOT MIGRATED |
| 5594459 | BET FD Create Fashion Item | Fashion items (master) | TODO/FashionInventory/ | ✅ YES | CreateFashionItems.Codeunit.al | 🔴 NOT MIGRATED |
| 5594463 | BET FD Create Item Variant | Item variants (Size/Color) | TODO/FashionInventory/ | ✅ YES | CreateItemVariants.Codeunit.al | 🔴 NOT MIGRATED |
| 5594475 | BET FD Create Season Colour | Season-color combos | TODO/FashionInventory/ | ✅ YES | CreateSeasonColors.Codeunit.al | 🔴 NOT MIGRATED |
| 5594478 | BET FD Create Shipping Unit | Shipping unit config | TODO/Warehouse/ | ✅ YES | CreateShippingUnits.Codeunit.al | 🔴 NOT MIGRATED |
| 5594452 | BET FD Create EAN | EAN/Barcode data | TODO/FashionInventory/ | ✅ YES | CreateEANCodes.Codeunit.al | 🔴 NOT MIGRATED |
| 5594483 | BET FD Create Inventory | Initial inventory posting | TODO/FashionInventory/ | ✅ YES | CreateInventory.Codeunit.al | 🔴 NOT MIGRATED |
| 5594464 | BET FD Create Label Type | Label type codes | TODO/FashionInventory/ | ✅ YES | CreateLabelTypes.Codeunit.al | 🔴 NOT MIGRATED |
| 5594466 | BET FD Create Main Waregroup | Main warehouse groups | TODO/FashionInventory/ | ✅ YES | CreateMainWaregroups.Codeunit.al | 🔴 NOT MIGRATED |
| 5594458 | BET FD Create Fashion Document | Fashion doc setup | TODO/FashionInventory/ | ✅ YES | CreateFashionDocuments.Codeunit.al | 🔴 NOT MIGRATED |
| 5594443 | BET FD Create Cancel Reason | Cancellation reasons | TODO/FashionInventory/ | ✅ YES | CreateCancelReasons.Codeunit.al | 🔴 NOT MIGRATED |
| 5594488 | BET FD Create Resource | Resource master data | TODO/FashionInventory/ | ✅ YES | CreateResources.Codeunit.al | 🔴 NOT MIGRATED |

**FashionInventory Total:** 21 codeunits

---

### 🛒 FashionSales Module (8 old codeunits)

| Object ID | Codeunit Name | Business Function | File Location | Preserve? | Migration Target | Status |
|-----------|---------------|-------------------|---------------|-----------|------------------|--------|
| 5594447 | BET FD Create Customer | Customer master data | TODO/FashionSales/ | ✅ YES | CreateCustomers.Codeunit.al | 🔴 NOT MIGRATED |
| 5594440 | BET FD Create Agent | Agent/sales rep data | TODO/FashionSales/ | ✅ YES | CreateAgents.Codeunit.al | 🔴 NOT MIGRATED |
| 5594473 | BET FD Create SalesPn/Purch | Salesperson/Purchaser | TODO/FashionSales/ | ✅ YES | CreateSalespersons.Codeunit.al | 🔴 NOT MIGRATED |
| 5594445 | BET FD Create Commission | Commission setup | TODO/FashionSales/ | ✅ YES | CreateCommissions.Codeunit.al | 🔴 NOT MIGRATED |
| 5594472 | BET FD Create Sales Bonus | Sales bonus config | TODO/FashionSales/ | ✅ YES | CreateSalesBonuses.Codeunit.al | 🔴 NOT MIGRATED |
| 5594448 | BET FD Create Cust Block Rsn | Customer blocking reasons | TODO/FashionSales/ | ✅ YES | CreateCustomerBlockReasons.Codeunit.al | 🔴 NOT MIGRATED |
| 5594487 | BET FD Create Sales Ord & Ship | Sales orders + shipments | TODO/FashionSales/ | ✅ YES | CreateSalesOrdersShipments.Codeunit.al | 🔴 NOT MIGRATED |
| 5594496 | BET FD Create Ship-to Address | Ship-to addresses | TODO/FashionSales/ | ✅ YES | CreateShipToAddresses.Codeunit.al | 🔴 NOT MIGRATED |

**FashionSales Total:** 8 codeunits

---

### 📦 FashionPurchase Module (9 old codeunits)

| Object ID | Codeunit Name | Business Function | File Location | Preserve? | Migration Target | Status |
|-----------|---------------|-------------------|---------------|-----------|------------------|--------|
| 5594432 | BET FD Create Vendor | Vendor master data | TODO/FashionPurchase/ | ✅ YES | CreateVendors.Codeunit.al | 🔴 NOT MIGRATED |
| 5594433 | BET FD Create Vendor Colour | Vendor color mappings | TODO/FashionPurchase/ | ✅ YES | CreateVendorColors.Codeunit.al | 🔴 NOT MIGRATED |
| 5594434 | BET FD Crt Vend Colour Assign | Vendor-specific color assign | TODO/FashionPurchase/ | ✅ YES | CreateVendorColorAssignments.Codeunit.al | 🔴 NOT MIGRATED |
| 5594435 | BET FD Create Vendor Oversize | Vendor oversize config | TODO/FashionPurchase/ | ✅ YES | CreateVendorOversizes.Codeunit.al | 🔴 NOT MIGRATED |
| 5594439 | BET FD Create Agencies Assg | Agency assignments | TODO/FashionPurchase/ | ✅ YES | CreateAgencyAssignments.Codeunit.al | 🔴 NOT MIGRATED |
| 5594455 | BET FD Create Factories Assg | Factory assignments | TODO/FashionPurchase/ | ✅ YES | CreateFactoryAssignments.Codeunit.al | 🔴 NOT MIGRATED |
| 5594481 | BET FD Create Branch Ranking | Branch ranking codes | TODO/FashionPurchase/ | ✅ YES | CreateBranchRankings.Codeunit.al | 🔴 NOT MIGRATED |
| 5594430 | BET FD Create Suppl. Condition | Supplier conditions | TODO/FashionPurchase/ | ✅ YES | CreateSupplierConditions.Codeunit.al | 🔴 NOT MIGRATED |
| 5594484 | BET FD Create Over Receipt | Over-receipt config | TODO/FashionPurchase/ | ✅ YES | CreateOverReceipts.Codeunit.al | 🔴 NOT MIGRATED |

**FashionPurchase Total:** 9 codeunits

---

### 💰 Pricing Module (3 old codeunits)

| Object ID | Codeunit Name | Business Function | File Location | Preserve? | Migration Target | Status |
|-----------|---------------|-------------------|---------------|-----------|------------------|--------|
| 5594449 | BET FD Create Cust. Price Gr. | Customer price groups | TODO/Pricing/ | ✅ YES | CreateCustomerPriceGroups.Codeunit.al | 🔴 NOT MIGRATED |
| 5594469 | BET FD Create Price Class Rng | Price class ranges | TODO/Pricing/ | ✅ YES | CreatePriceClassRanges.Codeunit.al | 🔴 NOT MIGRATED |
| 5594471 | BET FD Create Rounded Price | Price rounding rules | TODO/Pricing/ | ✅ YES | CreateRoundedPrices.Codeunit.al | 🔴 NOT MIGRATED |

**Pricing Total:** 3 codeunits

---

### 📡 FashionEDI Module (16 old codeunits)

| Object ID | Codeunit Name | Business Function | File Location | Preserve? | Migration Target | Status |
|-----------|---------------|-------------------|---------------|-----------|------------------|--------|
| 5594454 | BET FD Create EDI Partner | EDI partner config | TODO/FashionEDI/ | ✅ YES | CreateEDIPartners.Codeunit.al | 🔴 NOT MIGRATED |
| 5594453 | BET FD Create EDI Error Code | EDI error codes | TODO/FashionEDI/ | ✅ YES | CreateEDIErrorCodes.Codeunit.al | 🔴 NOT MIGRATED |
| 5594491 | BET FD Create EDI Setup | EDI setup finalization | TODO/FashionEDI/ | ✅ YES | CreateEDISetup.Codeunit.al | 🔴 NOT MIGRATED |
| 5594461 | BET FD Create GLN | Global Location Numbers | TODO/FashionEDI/ | ✅ YES | CreateGLNCodes.Codeunit.al | 🔴 NOT MIGRATED |
| **INBOUND EDI Messages** | | | | | | |
| 5594495 | BET FD Create IN ORDER | Inbound order (EDI) | TODO/FashionEDI/ | ✅ YES | CreateInboundOrders.Codeunit.al | 🔴 NOT MIGRATED |
| 5594490 | BET FD Create IN ORDRSP | Inbound order response | TODO/FashionEDI/ | ✅ YES | CreateInboundOrderResponses.Codeunit.al | 🔴 NOT MIGRATED |
| 5594493 | BET FD Create IN DESADV | Inbound despatch advice | TODO/FashionEDI/ | ✅ YES | CreateInboundDespatchAdvices.Codeunit.al | 🔴 NOT MIGRATED |
| 5594485 | BET FD Create IN PRICAT | Inbound price catalog | TODO/FashionEDI/ | ✅ YES | CreateInboundPriceCatalogs.Codeunit.al | 🔴 NOT MIGRATED |
| 5594402 | BET FD Create IN SLSRPT | Inbound sales report | TODO/FashionEDI/ | ⚠️ **CONFLICT** | ⚠️ Conflicts with FashionCore EnumExt | ⚠️ **FIX REQUIRED** |
| 5594403 | BET FD Create IN INVRPT | Inbound inventory report | TODO/FashionEDI/ | ✅ YES | CreateInboundInventoryReports.Codeunit.al | 🔴 NOT MIGRATED |
| **OUTBOUND EDI Messages** | | | | | | |
| 5594489 | BET FD Create OUT ORDER | Outbound order (EDI) | TODO/FashionEDI/ | ✅ YES | CreateOutboundOrders.Codeunit.al | 🔴 NOT MIGRATED |
| 5594498 | BET FD Create OUT ORDRSP | Outbound order response | TODO/FashionEDI/ | ✅ YES | CreateOutboundOrderResponses.Codeunit.al | 🔴 NOT MIGRATED |
| 5594437 | BET FD Create OUT DESADV | Outbound despatch advice | TODO/FashionEDI/ | ✅ YES | CreateOutboundDespatchAdvices.Codeunit.al | 🔴 NOT MIGRATED |
| 5594494 | BET FD Create OUT PRICAT | Outbound price catalog | TODO/FashionEDI/ | ✅ YES | CreateOutboundPriceCatalogs.Codeunit.al | 🔴 NOT MIGRATED |
| 5594441 | BET FD Create OUT SLSRPT | Outbound sales report | TODO/FashionEDI/ | ✅ YES | CreateOutboundSalesReports.Codeunit.al | 🔴 NOT MIGRATED |
| 5594401 | BET FD Create OUT INVRPT | Outbound inventory report | TODO/FashionEDI/ | ⚠️ **CONFLICT** | ⚠️ Conflicts with FashionInventory EnumExt | ⚠️ **FIX REQUIRED** |

**FashionEDI Total:** 16 codeunits (⚠️ 2 ID conflicts!)

---

### 🏭 FashionWarehouse Module (1 old codeunit)

| Object ID | Codeunit Name | Business Function | File Location | Preserve? | Migration Target | Status |
|-----------|---------------|-------------------|---------------|-----------|------------------|--------|
| 5594450 | BET FD Create Deficiency | Deficiency codes | TODO/Warehouse/ | ✅ YES | CreateDeficiencies.Codeunit.al | 🔴 NOT MIGRATED |

**Note:** Shipping Unit (5594478) listed above in FashionInventory, may need to move here.

**FashionWarehouse Total:** 1-2 codeunits

---

### 🤝 FashionConsignment Module (1 old codeunit)

| Object ID | Codeunit Name | Business Function | File Location | Preserve? | Migration Target | Status |
|-----------|---------------|-------------------|---------------|-----------|------------------|--------|
| 5594497 | BET FD Create Consgt Item | Consignment items | TODO/FashionConsi/ | ✅ YES | CreateConsignmentItems.Codeunit.al | 🔴 NOT MIGRATED |

**FashionConsignment Total:** 1 codeunit

---

### 🏪 FashionMerchandising Module (1 old codeunit)

| Object ID | Codeunit Name | Business Function | File Location | Preserve? | Migration Target | Status |
|-----------|---------------|-------------------|---------------|-----------|------------------|--------|
| 5594408 | BET FD Create Shop Clssfctn | Shop classification | TODO/FashionMerchandiseMgt/ | ⚠️ **CONFLICT** | ⚠️ Conflicts with FashionInventory Impl | ⚠️ **FIX REQUIRED** |

**FashionMerchandising Total:** 1 codeunit

---

### 💶 Finance Module (1 old codeunit)

| Object ID | Codeunit Name | Business Function | File Location | Preserve? | Migration Target | Status |
|-----------|---------------|-------------------|---------------|-----------|------------------|--------|
| 5594404 | BET FD Create Curr. Exch. Rate | Currency exchange rates | TODO/Finance/ | ✅ YES | Likely belongs to FashionCore | 🔴 NOT MIGRATED |

**Finance Total:** 1 codeunit (may merge into Core)

---

### 🔧 Orchestration & Infrastructure (2 old codeunits)

| Object ID | Codeunit Name | Business Function | File Location | Preserve? | Migration Target | Status |
|-----------|---------------|-------------------|---------------|-----------|------------------|--------|
| 5594438 | BET FD Create Demo Data | Entry point, multi-language | demo data tool/ | ✅ YES | Mark ObsoleteState = Pending | 🟡 KEEP FOR BACKWARD COMPAT |
| 5594480 | BET FD Data Creation | Orchestrator, 77 sequential calls | demo data tool/ | ✅ YES | Mark ObsoleteState = Pending | 🟡 KEEP FOR BACKWARD COMPAT |

**Orchestration Total:** 2 codeunits (keep for backward compatibility)

---

## 📊 ID Usage Summary by Module

| Module | Old Codeunits | IDs Consumed | ID Range Span | Status |
|--------|---------------|--------------|---------------|--------|
| **FashionCore** | 12 | 12 | 5594405-5594476 | 🔴 Scattered IDs |
| **FashionInventory** | 21 | 21 | 5594431-5594492 | 🔴 Scattered IDs |
| **FashionSales** | 8 | 8 | 5594440-5594496 | 🔴 Scattered IDs |
| **FashionPurchase** | 9 | 9 | 5594430-5594484 | 🔴 Scattered IDs |
| **Pricing** | 3 | 3 | 5594449-5594471 | 🔴 Scattered IDs |
| **FashionEDI** | 16 | 16 | 5594401-5594498 | ⚠️ 2 Conflicts |
| **FashionWarehouse** | 1-2 | 2 | 5594450, 5594478 | 🔴 Scattered IDs |
| **FashionConsignment** | 1 | 1 | 5594497 | ✅ OK |
| **FashionMerchandising** | 1 | 1 | 5594408 | ⚠️ 1 Conflict |
| **Finance** | 1 | 1 | 5594404 | ✅ OK |
| **Orchestration** | 2 | 2 | 5594438, 5594480 | ✅ Keep as-is |
| **TOTAL** | **74** | **76** | 5594401-5594498 | 98 of 100 IDs used |

**Available IDs:** 5594499, 5594500 (2 IDs remaining)

---

## ⚠️ Conflict Resolution Strategy

### Critical Conflict #1: ID 5594401

**Old Code (MUST PRESERVE):**
- Codeunit: `BET FD Create OUT INVRPT` (Outbound Inventory Report - EDI)
- Location: `src/old/TODO/FashionEDI/BETFDCreateOUTINVRPT.Codeunit.al`
- Business Function: Creates EDI outbound inventory report demo data
- Module: FashionEDI

**New Code (MUST CHANGE):**
- EnumExtension: `BE-Fashion Inventory` extends `Contoso Demo Data Module`
- Location: `src/FashionInventory/BEFashionInventoryImpl.EnumExt.al`
- Business Function: Module registration for FashionInventory

**RESOLUTION:**
```al
// CHANGE FROM:
enumextension 5594401 "BE-Fashion Inventory" extends "Contoso Demo Data Module"

// CHANGE TO:
enumextension 5594411 "BE-Fashion Inventory" extends "Contoso Demo Data Module"
```

**Rationale:** New infrastructure IDs should move to allocated range (5594411-5594430 for FashionInventory)

---

### Critical Conflict #2: ID 5594402

**Old Code (MUST PRESERVE):**
- Codeunit: `BET FD Create IN SLSRPT` (Inbound Sales Report - EDI)
- Location: `src/old/TODO/FashionEDI/BETFDCreateINSLSRPT.Codeunit.al`
- Business Function: Creates EDI inbound sales report demo data
- Module: FashionEDI

**New Code (CURRENTLY NO CONFLICT - BUT PLANNED):**
- EnumExtension: `BE-Fashion Core` extends `Contoso Demo Data Module`
- Location: `src/FashionCore/BEFashionCore.EnumExt.al`
- Business Function: Module registration for FashionCore

**RESOLUTION:**
```al
// Current state is CORRECT - no change needed
enumextension 5594402 "BE-Fashion Core" extends "Contoso Demo Data Module"

// When migrating OLD code (IN SLSRPT), it will keep ID 5594402
// Because EnumExt is already in place, no conflict will occur during migration
```

**Rationale:** New infrastructure was created FIRST, so it gets priority. Old EDI code will migrate around it.

**⚠️ WAIT!** Actually reviewing this again - if BOTH want 5594402, we have a conflict. Let me check...

**ACTUAL SITUATION:**
- NEW code already uses 5594402 for FashionCore EnumExt
- OLD code wants 5594402 for IN SLSRPT codeunit
- These are DIFFERENT object types (enum vs codeunit), so **NO ACTUAL CONFLICT**

**RESOLUTION:** ✅ **NO ACTION NEEDED** - Different object types can share same ID in AL

---

### Critical Conflict #3: ID 5594408

**Old Code (MUST PRESERVE):**
- Codeunit: `BET FD Create Shop Clssfctn` (Shop Classification)
- Location: `src/old/TODO/FashionMerchandiseMgt/BETFDCreateShopClssfctn.Codeunit.al`
- Business Function: Creates shop classification demo data
- Module: FashionMerchandising

**New Code (MUST CHANGE):**
- Codeunit: `BE-Fashion Inventory Impl` implements `Contoso Demo Data Module`
- Location: `src/FashionInventory/BEFashionInventoryImpl.Codeunit.al`
- Business Function: Module implementation for FashionInventory

**RESOLUTION:**
```al
// CHANGE FROM:
codeunit 5594408 "BE-Fashion Inventory Impl" implements "Contoso Demo Data Module"

// CHANGE TO:
codeunit 5594421 "BE-Fashion Inventory Impl" implements "Contoso Demo Data Module"
```

**Rationale:** New infrastructure IDs should move to allocated range (5594411-5594430 for FashionInventory). ID 5594421 is within range and available.

---

### Summary of Required Changes

**IMMEDIATE ACTIONS (30 minutes):**

1. **Fix Conflict #1:**
   - File: `src/FashionInventory/BEFashionInventoryImpl.EnumExt.al`
   - Change: Line 1, `enumextension 5594401` → `enumextension 5594411`

2. **Fix Conflict #3:**
   - File: `src/FashionInventory/BEFashionInventoryImpl.Codeunit.al`
   - Change: Line 1, `codeunit 5594408` → `codeunit 5594421`

3. **Validate Conflict #2:**
   - Action: Confirm that ID 5594402 can be shared (EnumExt vs Codeunit)
   - Expected: ✅ No action needed (different object types)

**POST-FIX VALIDATION:**
```powershell
# Run compilation to verify no ID conflicts
alc.exe /project:"BE-Fashion-Demo.app.source" /packagecachepath:".alpackages"
```

---

## 📈 ID Allocation After Migration

### Target ID Layout (After Old Code Migration Completes)

**5594401-5594410: FashionCore** (NEW infrastructure + OLD code)
- 5594401: Fashion Dimension codeunit (OLD - preserved)
- 5594402: FashionCore EnumExt (NEW - different object type, no conflict)
- 5594402: IN SLSRPT codeunit (OLD - preserved, same ID, different type)
- 5594403: Country/Region codeunit (NEW - migrated)
- 5594404: Curr. Exch. Rate codeunit (OLD - preserved, maybe move to Core)
- 5594405: Return Reason codeunit (OLD - preserved)
- 5594406: Transport Methods codeunit (OLD - preserved)
- 5594407: Entry/Exit Points codeunit (OLD - preserved)
- 5594408: Shop Classification codeunit (OLD - preserved) ← **CONFLICT RESOLUTION: Move NEW Impl away**
- 5594409: Available
- 5594410: Available

**5594411-5594430: FashionInventory** (NEW infrastructure + OLD code)
- 5594411: FashionInventory EnumExt (NEW - moved from 5594401) ← **CONFLICT RESOLUTION**
- 5594412-5594420: Available for new infrastructure
- 5594421: FashionInventory Impl (NEW - moved from 5594408) ← **CONFLICT RESOLUTION**
- 5594422-5594430: Available for new infrastructure
- 5594431: Unit of Measure (OLD - preserved)
- 5594442: Brand (OLD - preserved)
- 5594443: Cancel Reason (OLD - preserved)
- 5594444: Colour (OLD - preserved)
- 5594450-5594479: Various Inventory codeunits (OLD - scattered, preserved)
- 5594483: Inventory posting (OLD - preserved)
- 5594488: Resource (OLD - preserved)
- 5594492: Item Tracking (OLD - preserved)

**5594431-5594440: FashionSales** (OLD code scattered)
- See [FashionSales section](#-fashionsales-module-8-old-codeunits) for details
- IDs: 5594440, 5594445, 5594447, 5594448, 5594472, 5594473, 5594487, 5594496

**5594441-5594450: FashionPurchase** (OLD code scattered)
- See [FashionPurchase section](#-fashionpurchase-module-9-old-codeunits) for details
- IDs: 5594430, 5594432-5594435, 5594439, 5594455, 5594481, 5594484

**5594451-5594455: Pricing** (OLD code scattered)
- 5594449: Cust. Price Gr. (OLD)
- 5594469: Price Class Rng (OLD)
- 5594471: Rounded Price (OLD)

**5594456-5594470: FashionEDI** (OLD code scattered)
- See [FashionEDI section](#-fashionedi-module-16-old-codeunits) for details
- 16 codeunits spread across 5594401-5594498 range

**5594471-5594475: FashionWarehouse** (OLD code)
- 5594450: Deficiency (OLD)
- 5594478: Shipping Unit (OLD)

**5594476-5594478: FashionConsignment** (OLD code)
- 5594497: Consgt Item (OLD)

**5594479-5594482: FashionMerchandising** (OLD code)
- 5594408: Shop Classification (OLD) ← NOTE: Outside range, in Core range

**5594483-5594500: Orchestration & Future Use**
- 5594438: Create Demo Data (OLD - keep)
- 5594480: Data Creation (OLD - keep)
- 5594499-5594500: **LAST 2 AVAILABLE IDs** ⚡ RESERVE FOR CRITICAL USE ONLY

---

## 🎯 Migration Checklist

### Phase 1: ID Conflict Resolution (URGENT - 30 min)

- [ ] Fix FashionInventory EnumExt: 5594401 → 5594411
- [ ] Fix FashionInventory Impl: 5594408 → 5594421
- [ ] Compile and verify no ID conflicts
- [ ] Update ID_REGISTRY.md with changes
- [ ] Update ARCHITECTURE_REVIEW.md with changes

### Phase 2: Old Code ID Documentation (2 hours)

- [x] ✅ Document all 74 old codeunit IDs (this document)
- [ ] Create migration mapping for each codeunit
- [ ] Identify any additional conflicts (beyond the 3 found)
- [ ] Verify all IDs are within 5594401-5594500 range
- [ ] Create "ID Freeze" policy document

### Phase 3: ID Preservation During Migration (Ongoing)

- [ ] Before migrating any old codeunit, verify its ID in this registry
- [ ] Never change an old codeunit ID during migration
- [ ] If new code conflicts with old ID, move the new code
- [ ] Document any ID changes in this registry
- [ ] Update migration status in this document after each codeunit

### Phase 4: Final Validation (Week 4)

- [ ] Compare final ID allocation vs this registry
- [ ] Verify all old IDs preserved (0 changes to old code IDs)
- [ ] Verify no ID conflicts remain
- [ ] Verify ID usage within 5594401-5594500 range
- [ ] Archive this document as historical reference

---

## 📚 References

### Related Documents
- ✅ `ARCHITECTURE_REVIEW.md` - New module architecture design
- ✅ `ACTION_PLAN.md` - Sprint-based implementation roadmap
- ✅ `ID_REGISTRY.md` - ID allocation for NEW modules
- ✅ `MODULE_REBUILD_SUMMARY.md` - Quick start guide
- ✅ `OLD_CODE_ANALYSIS.md` - Monolithic architecture analysis
- ✅ `OLD_CODE_ID_REGISTRY.md` - **This document** - OLD code ID preservation

### ID Management Rules

**Rule #1: Old Code IDs Are Sacred**
- Never change an existing codeunit ID during migration
- If conflict occurs, move the NEW code, not the OLD code

**Rule #2: Different Object Types Can Share IDs**
- Codeunit ID 5594402 ≠ EnumExtension ID 5594402
- AL compiler allows this (different symbol tables)

**Rule #3: New Infrastructure Uses Sequential IDs**
- Module EnumExt and Impl get first IDs in module range
- Example: FashionInventory gets 5594411, 5594421 (after conflict resolution)

**Rule #4: ID Freeze During Migration**
- Once old code ID is documented here, it's frozen forever
- Any customizations referencing these IDs will continue to work

**Rule #5: Critical ID Space Management**
- Only 2 IDs remaining (5594499-5594500)
- Reuse is NOT possible (breaking change risk)
- If additional IDs needed, escalate to architecture team

---

## 🏺 Logan's Archaeological Notes

### What These IDs Tell Us

**ID Distribution Pattern:**
- **Scattered Allocation:** Old code uses IDs across entire 559440X-559449X range
- **No Module Clustering:** IDs not grouped by module (created sequentially as developed)
- **High ID Density:** 76 IDs used from 100-ID range (76% consumed)
- **Critical Space:** Only 2 IDs left before range exhaustion

**Why This Matters:**
- **Breaking Change Risk:** Any ID change breaks external references, customizations, tests
- **Limited Flexibility:** Can't reorganize IDs without major version bump
- **Documentation Critical:** This registry is the only source of truth for old IDs

**Migration Implications:**
- **Preserve, Don't Reorganize:** Keep old IDs scattered, don't try to cluster them
- **New Code Adapts:** New infrastructure moves to fit around old code, not vice versa
- **Backward Compatibility:** Old entry points (5594438, 5594480) kept for existing workflows

### Lessons Learned

1. **Plan ID Ranges Early:** If started with module-based ID allocation, would have cleaner structure
2. **Document As You Go:** Reverse-engineering IDs is time-consuming
3. **Reserve Buffer IDs:** Should have planned for 120-150 IDs, not just 100
4. **Object Type Awareness:** Different object types can share IDs (valuable for tight spaces)

---

**Document Version:** 1.0  
**Last Updated:** October 21, 2025  
**Next Update:** After each migration phase completion  
**Maintained by:** Architecture Team + Logan Legacy (MCP Specialist)

**⚠️ CRITICAL REMINDER:** This document is the authoritative source for OLD code ID preservation. Never change an ID listed here without architecture team approval.

---

*"In code archaeology, the artifacts we preserve today become the foundation for tomorrow's evolution."* 🏺
