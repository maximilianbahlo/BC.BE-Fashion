# Test Lib Mapping (Old -> New)

Generated: 2026-02-24 17:06:25 +01:00

Baseline commit: 7b8973cec10307fd6a71eaafffe8cfc5cbc6ebda
Target: current checkout (working tree)
Scope: FashionSource/BE-Fashion-Tests.app.source/src/*/lib/*.al and src/*/Lib/*.al
Included: lib files only (no IntegrationTest/UnitTest codeunits)

## Summary

- Git rename pairs (R): **26**
- Added lib files (A): **13**
- Deleted lib files (D): **8**
- Mapped rows total: **36**
- 1:1 (git rename): **26**
- 1:1 (id continuity): **7**
- 1:N split (inferred): **3**
- Unmapped old lib files: **0**
- Unmapped new lib files: **3**

## Mapping Table

| Module | Mapping Kind | Old File | Old Type | Old ID | Old Name | New File | New Type | New ID | New Name | Rename Score |
|---|---|---|---|---:|---|---|---|---:|---|---|
| edi | 1:1 (git rename) | FashionSource/BE-Fashion-Tests.app.source/src/edi/lib/BETFNEDISnglInstBuffer.Codeunit.al | codeunit | 92051 | BET FN EDI Sngl Inst Buffer | FashionSource/BE-Fashion-Tests.app.source/src/edi/lib/EDISnglInstBufferHelper.Codeunit.al | codeunit | 92051 | EDISnglInstBufferHelper | R094 |
| edi | 1:1 (git rename) | FashionSource/BE-Fashion-Tests.app.source/src/edi/lib/BETFNLibraryEDI.Codeunit.al | codeunit | 92012 | BET FN Library - EDI | FashionSource/BE-Fashion-Tests.app.source/src/edi/lib/EDIFactory.Codeunit.al | codeunit | 92012 | EDIFactory | R098 |
| edi | 1:1 (git rename) | FashionSource/BE-Fashion-Tests.app.source/src/edi/lib/BETFNLibraryOUTPRIC.Codeunit.al | codeunit | 92050 | BET FN Library OUT PRIC | FashionSource/BE-Fashion-Tests.app.source/src/edi/lib/OUTPRICScenario.Codeunit.al | codeunit | 92050 | OUTPRICScenario | R084 |
| fn-core | 1:1 (git rename) | FashionSource/BE-Fashion-Tests.app.source/src/fn-core/lib/BETFNC130512LibPurchEH.Codeunit.al | codeunit | 92068 | BET FN C130512 LibPurch EH | FashionSource/BE-Fashion-Tests.app.source/src/fn-core/lib/C130512LibPurchEHFixture.Codeunit.al | codeunit | 92068 | C130512LibPurchEHFixture | R066 |
| fn-core | 1:1 (git rename) | FashionSource/BE-Fashion-Tests.app.source/src/fn-core/lib/BETFNC132204LibWarehouseEH.Codeunit.al | codeunit | 92004 | BET FN C132204 LibWarehouse EH | FashionSource/BE-Fashion-Tests.app.source/src/fn-core/lib/C132204LibWarehouseEHFixture.Codeunit.al | codeunit | 92004 | C132204LibWarehouseEHFixture | R085 |
| fn-core | 1:1 (git rename) | FashionSource/BE-Fashion-Tests.app.source/src/fn-core/lib/BETFNC132250LibTestEH.Codeunit.al | codeunit | 92013 | BET FN C132250 LibTest EH | FashionSource/BE-Fashion-Tests.app.source/src/fn-core/lib/C132250LibTestEHFixture.Codeunit.al | codeunit | 92013 | C132250LibTestEHFixture | R095 |
| fn-core | 1:1 (git rename) | FashionSource/BE-Fashion-Tests.app.source/src/fn-core/lib/BETFNPostingGroupHelper.Codeunit.al | codeunit | 92042 | BET FN Posting Group Helper | FashionSource/BE-Fashion-Tests.app.source/src/fn-core/lib/PostingGroupHelperHelper.Codeunit.al | codeunit | 92042 | PostingGroupHelperHelper | R098 |
| intercompany | 1:1 (git rename) | FashionSource/BE-Fashion-Tests.app.source/src/intercompany/lib/BETFNLibraryIntercompany.Codeunit.al | codeunit | 92008 | BET FN Library - Intercompany | FashionSource/BE-Fashion-Tests.app.source/src/intercompany/lib/IntercompanyScenario.Codeunit.al | codeunit | 92008 | IntercompanyScenario | R084 |
| inventory | 1:1 (git rename) | FashionSource/BE-Fashion-Tests.app.source/src/inventory/Lib/BETFNLibraryIndent.Codeunit.al | codeunit | 92045 | BET FN Library Indent | FashionSource/BE-Fashion-Tests.app.source/src/inventory/lib/IndentScenario.Codeunit.al | codeunit | 92045 | IndentScenario | R097 |
| inventory | 1:1 (git rename) | FashionSource/BE-Fashion-Tests.app.source/src/inventory/Lib/BETFNLibraryInventory.Codeunit.al | codeunit | 92001 | BET FN Library - Inventory | FashionSource/BE-Fashion-Tests.app.source/src/inventory/lib/InventoryScenario.Codeunit.al | codeunit | 92001 | InventoryScenario | R091 |
| inventory | 1:1 (git rename) | FashionSource/BE-Fashion-Tests.app.source/src/inventory/Lib/BETFNLibraryTransfer.Codeunit.al | codeunit | 92010 | BET FN Library - Transfer | FashionSource/BE-Fashion-Tests.app.source/src/inventory/lib/TransferScenario.Codeunit.al | codeunit | 92010 | TransferScenario | R058 |
| inventory | 1:1 (git rename) | FashionSource/BE-Fashion-Tests.app.source/src/inventory/Lib/LibInventoryItem.Codeunit.al | codeunit | 92108 | Lib Inventory Item | FashionSource/BE-Fashion-Tests.app.source/src/inventory/lib/InventoryItemFactory.Codeunit.al | codeunit | 92108 | InventoryItemFactory | R096 |
| inventory | 1:1 (git rename) | FashionSource/BE-Fashion-Tests.app.source/src/inventory/Lib/LibraryDefaultLot.Codeunit.al | codeunit | 92114 | Library Default Lot | FashionSource/BE-Fashion-Tests.app.source/src/inventory/lib/DefaultLotFixture.Codeunit.al | codeunit | 92114 | DefaultLotFixture | R098 |
| inventory | 1:1 (id continuity) | FashionSource/BE-Fashion-Tests.app.source/src/inventory/Lib/LibCore.Codeunit.al | codeunit | 92096 | Lib Core | FashionSource/BE-Fashion-Tests.app.source/src/inventory/lib/CoreHelper.Codeunit.al | codeunit | 92096 | CoreHelper | n/a |
| inventory | 1:N split (inferred) | FashionSource/BE-Fashion-Tests.app.source/src/inventory/Lib/BETFNLibraryItemRequest.Codeunit.al | codeunit | 92033 | BET FN Library - Item Request | FashionSource/BE-Fashion-Tests.app.source/src/inventory/lib/InventoryItemRequestHelper.Codeunit.al | codeunit | 92130 | InventoryItemRequestHelper | n/a |
| inventory | 1:N split (inferred) | FashionSource/BE-Fashion-Tests.app.source/src/inventory/Lib/BETFNLibraryItemRequest.Codeunit.al | codeunit | 92033 | BET FN Library - Item Request | FashionSource/BE-Fashion-Tests.app.source/src/inventory/lib/ItemRequestAssert.Codeunit.al | codeunit | 92129 | ItemRequestAssert | n/a |
| inventory | 1:N split (inferred) | FashionSource/BE-Fashion-Tests.app.source/src/inventory/Lib/BETFNLibraryItemRequest.Codeunit.al | codeunit | 92033 | BET FN Library - Item Request | FashionSource/BE-Fashion-Tests.app.source/src/inventory/lib/ItemRequestScenario.Codeunit.al | codeunit | 92128 | ItemRequestScenario | n/a |
| LazySetup | 1:1 (git rename) | FashionSource/BE-Fashion-Tests.app.source/src/LazySetup/BETFNFIXCronus.Codeunit.al | codeunit | 92079 | BET FN FIX Cronus | FashionSource/BE-Fashion-Tests.app.source/src/LazySetup/lib/FixCronusHelper.Codeunit.al | codeunit | 92079 | FixCronusHelper | R093 |
| LazySetup | 1:1 (git rename) | FashionSource/BE-Fashion-Tests.app.source/src/LazySetup/BETFNLazySetup.Codeunit.al | codeunit | 92074 | BET FN Lazy Setup | FashionSource/BE-Fashion-Tests.app.source/src/LazySetup/lib/LazySetupFixture.Codeunit.al | codeunit | 92074 | LazySetupFixture | R090 |
| PDM | 1:1 (git rename) | FashionSource/BE-Fashion-Tests.app.source/src/PDM/lib/LibaryProcessChain.Codeunit.al | codeunit | 92107 | Libary Process Chain | FashionSource/BE-Fashion-Tests.app.source/src/PDM/lib/ProcessChainScenario.Codeunit.al | codeunit | 92107 | ProcessChainScenario | R099 |
| Pricing | 1:1 (git rename) | FashionSource/BE-Fashion-Tests.app.source/src/Pricing/Lib/LibPriceList.Codeunit.al | codeunit | 92112 | Lib Price List | FashionSource/BE-Fashion-Tests.app.source/src/Pricing/Lib/PriceListFactory.Codeunit.al | codeunit | 92112 | PriceListFactory | R099 |
| purchase | 1:1 (git rename) | FashionSource/BE-Fashion-Tests.app.source/src/purchase/lib/BETFNLibraryPurchase.Codeunit.al | codeunit | 92006 | BET FN Library - Purchase | FashionSource/BE-Fashion-Tests.app.source/src/purchase/lib/PurchaseScenario.Codeunit.al | codeunit | 92006 | PurchaseScenario | R096 |
| purchase | 1:1 (git rename) | FashionSource/BE-Fashion-Tests.app.source/src/purchase/lib/BETFNLibrarySPortal.Codeunit.al | codeunit | 92038 | BET FN Library - S. Portal | FashionSource/BE-Fashion-Tests.app.source/src/purchase/lib/SPortalScenario.Codeunit.al | codeunit | 92038 | SPortalScenario | R099 |
| purchase | 1:1 (git rename) | FashionSource/BE-Fashion-Tests.app.source/src/purchase/lib/LibPurchase.Codeunit.al | codeunit | 92095 | Lib Purchase | FashionSource/BE-Fashion-Tests.app.source/src/purchase/lib/PurchaseFactory.Codeunit.al | codeunit | 92095 | PurchaseFactory | R079 |
| sales | 1:1 (git rename) | FashionSource/BE-Fashion-Tests.app.source/src/sales/lib/BETFNLibraryConsignment.Codeunit.al | codeunit | 92059 | BET FN Library - Consignment | FashionSource/BE-Fashion-Tests.app.source/src/sales/lib/ConsignmentScenario.Codeunit.al | codeunit | 92059 | ConsignmentScenario | R092 |
| sales | 1:1 (git rename) | FashionSource/BE-Fashion-Tests.app.source/src/sales/lib/BETFNLibrarySales.Codeunit.al | codeunit | 92000 | BET FN Library - Sales | FashionSource/BE-Fashion-Tests.app.source/src/sales/lib/SalesScenario.Codeunit.al | codeunit | 92000 | SalesScenario | R087 |
| sales | 1:1 (id continuity) | FashionSource/BE-Fashion-Tests.app.source/src/sales/lib/LibSales.Codeunit.al | codeunit | 92071 | Lib Sales | FashionSource/BE-Fashion-Tests.app.source/src/sales/lib/SalesFactory.Codeunit.al | codeunit | 92071 | SalesFactory | n/a |
| warehouse | 1:1 (git rename) | FashionSource/BE-Fashion-Tests.app.source/src/warehouse/lib/BETFNLibraryFreightCosts.Codeunit.al | codeunit | 92027 | BET FN Library - Freight Costs | FashionSource/BE-Fashion-Tests.app.source/src/warehouse/lib/FreightCostsFactory.Codeunit.al | codeunit | 92027 | FreightCostsFactory | R099 |
| warehouse | 1:1 (git rename) | FashionSource/BE-Fashion-Tests.app.source/src/warehouse/lib/BETFNLibraryLblPrntJob.Codeunit.al | codeunit | 92024 | BET FN Library - Lbl Prnt Job | FashionSource/BE-Fashion-Tests.app.source/src/warehouse/lib/LblPrntJobFactory.Codeunit.al | codeunit | 92024 | LblPrntJobFactory | R095 |
| warehouse | 1:1 (git rename) | FashionSource/BE-Fashion-Tests.app.source/src/warehouse/lib/BETFNLibraryPackage.Codeunit.al | codeunit | 92021 | BET FN Library - Package | FashionSource/BE-Fashion-Tests.app.source/src/warehouse/lib/PackageScenario.Codeunit.al | codeunit | 92021 | PackageScenario | R070 |
| warehouse | 1:1 (git rename) | FashionSource/BE-Fashion-Tests.app.source/src/warehouse/lib/BETFNLibraryWhseReceipt.Codeunit.al | codeunit | 92066 | BET FN Library Whse. Receipt | FashionSource/BE-Fashion-Tests.app.source/src/warehouse/lib/WhseReceiptFactory.Codeunit.al | codeunit | 92066 | WhseReceiptFactory | R097 |
| warehouse | 1:1 (id continuity) | FashionSource/BE-Fashion-Tests.app.source/src/warehouse/lib/BETFNLibraryAdvice.Codeunit.al | codeunit | 92015 | BET FN Library - Advice | FashionSource/BE-Fashion-Tests.app.source/src/warehouse/lib/AdviceScenario.Codeunit.al | codeunit | 92015 | AdviceScenario | n/a |
| warehouse | 1:1 (id continuity) | FashionSource/BE-Fashion-Tests.app.source/src/warehouse/lib/BETFNLibraryMDE.Codeunit.al | codeunit | 92047 | BET FN Library MDE | FashionSource/BE-Fashion-Tests.app.source/src/warehouse/lib/MDEScenario.Codeunit.al | codeunit | 92047 | MDEScenario | n/a |
| warehouse | 1:1 (id continuity) | FashionSource/BE-Fashion-Tests.app.source/src/warehouse/lib/BETFNLibraryScanCheck.Codeunit.al | codeunit | 92044 | BET FN Library Scan Check | FashionSource/BE-Fashion-Tests.app.source/src/warehouse/lib/ScanCheckAssert.Codeunit.al | codeunit | 92044 | ScanCheckAssert | n/a |
| warehouse | 1:1 (id continuity) | FashionSource/BE-Fashion-Tests.app.source/src/warehouse/lib/BETFNLibraryWarehouse.Codeunit.al | codeunit | 92057 | BET FN Library - Warehouse | FashionSource/BE-Fashion-Tests.app.source/src/warehouse/lib/WarehouseHelper.Codeunit.al | codeunit | 92057 | WarehouseHelper | n/a |
| warehouse | 1:1 (id continuity) | FashionSource/BE-Fashion-Tests.app.source/src/warehouse/lib/BETFNLibraryWhseShipment.Codeunit.al | codeunit | 92067 | BET FN Library - Whse Shipment | FashionSource/BE-Fashion-Tests.app.source/src/warehouse/lib/WhseShipmentScenario.Codeunit.al | codeunit | 92067 | WhseShipmentScenario | n/a |

## Unmapped New Lib Files (pure additions)

| Module | New File | New Type | New ID | New Name |
|---|---|---|---:|---|
| edi | FashionSource/BE-Fashion-Tests.app.source/src/edi/lib/EDIINPRICATFixture.Codeunit.al | codeunit | 92132 | EDIINPRICATFixture |
| inventory | FashionSource/BE-Fashion-Tests.app.source/src/inventory/lib/InventoryCategoryHelper.Codeunit.al | codeunit | 92125 | InventoryCategoryHelper |
| Pricing | FashionSource/BE-Fashion-Tests.app.source/src/Pricing/Lib/PriceManagementFactory.Codeunit.al | codeunit | 92131 | PriceManagementFactory |

## Unmapped Old Lib Files

- None

## Notes

- `1:1 (git rename)` comes directly from `git diff --name-status --find-renames=50%` (`Rxxx`).
- `1:1 (id continuity)` pairs a deleted and an added lib file with the same object ID/type when git did not emit `Rxxx`.
- `1:N split (inferred)` is used where one deleted lib file was replaced by multiple added libs in the same module (Item Request split).

