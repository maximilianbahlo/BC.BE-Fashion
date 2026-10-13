namespace BeTerna.Fashion.Demo.Tool;

using Microsoft.DemoTool;
using Microsoft.Finance.Dimension;
using Microsoft.Foundation.Company;
using Microsoft.Inventory.Item;
using Microsoft.Inventory.Journal;
using Microsoft.Purchases.Document;
using Microsoft.Sales.Document;
using System.Automation;

codeunit 5241274 "Demo Tool Event Subscribers"
{
    Access = Internal;
    InherentPermissions = X;
    InherentEntitlements = X;

    // === Demo time reduction ===
    // Enables the single-instance flag IsContosoDemoDataOnCompanyInitTransaction.
    // While the flag is true, the subscribers below skip expensive checks that are unnecessary
    // for demo data generation (no workflows, no real user input).
    // OnAfterGeneratingDemoData resets it to false, so production behavior remains unchanged.
    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Contoso Demo Tool", OnBeforeGeneratingDemoData, '', false, false)]
    local procedure "Contoso Demo Tool_OnBeforeGeneratingDemoData"()
    var
        BETFNContosoDemoToolSI: Codeunit "BET FN Contoso Demo Tool SI";
    begin
        BETFNContosoDemoToolSI.SetIsContosoDemoDataOnCompanyInitTransaction(true);
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Company-Initialize", OnCompanyInitialize, '', false, false)]
    local procedure "Company-Initialize_OnCompanyInitialize"() // Creates default Fashion Demo Data Setup on company init
    var
        DefaultSetupCreation: Codeunit "Default Setup Creation";
    begin
        DefaultSetupCreation.CreateDefaultDemoDataSetup();
    end;

    // === Demo time reduction ===
    // Disables the demo flag again; from here on, all checks run normally again.
    // Additionally, after each completed Microsoft module, Fashion compatibility data is added
    // (for example missing dimension values / default setups) so Microsoft demo documents are Fashion-compliant.
    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Contoso Demo Tool", OnAfterGeneratingDemoData, '', false, false)]
    local procedure "Contoso Demo Tool_OnAfterGeneratingDemoData"()
    var
        BETFNContosoDemoToolSI: Codeunit "BET FN Contoso Demo Tool SI";
        DefaultSetupCreation: Codeunit "Default Setup Creation";
    begin
        BETFNContosoDemoToolSI.SetIsContosoDemoDataOnCompanyInitTransaction(false);
        DefaultSetupCreation.CreateFashionContosoCompatibility();
    end;

    // During Contoso demo data generation, Microsoft demo items can be posted without Fashion gross sales values.
    // Manual postings after generation still run the normal stock-value check.
    [EventSubscriber(ObjectType::Codeunit, Codeunit::"BET FN Stock Value Entries Mgt", OnBeforeCheckNonGrossSalesValueFoundForPosting, '', false, false)]
    local procedure "BET FN Stock Value Entries Mgt_OnBeforeCheckNonGrossSalesValueFoundForPosting"(var IsHandled: Boolean)
    var
        BETFNContosoDemoToolSI: Codeunit "BET FN Contoso Demo Tool SI";
    begin
        if BETFNContosoDemoToolSI.GetIsContosoDemoDataOnCompanyInitTransaction() then
            IsHandled := true;
    end;

    // === Demo time reduction (variant 1, largest single lever: ~3 min saved) ===
    // In demo mode, skips the expensive average unit cost calculation per item journal line.
    // Sets UnitCost := 0 and IsHandled := true so the caller automatically falls back to the ApplyPrice path,
    // which sets the correct demo prices directly from the item card. Functionally equivalent for demo data,
    // because no previous-period history exists for the average lookup during initial inventory.
    [EventSubscriber(ObjectType::Codeunit, Codeunit::"BET FN Key Data Calculate Mgt", OnBeforeGetAverageUnitCostForItemJnlLine, '', false, false)]
    local procedure "BET FN Key Data Calculate Mgt_OnBeforeGetAverageUnitCostForItemJnlLine"(var UnitCost: Decimal; var Result: Boolean; var IsHandled: Boolean)
    var
        BETFNContosoDemoToolSI: Codeunit "BET FN Contoso Demo Tool SI";
    begin
        if not BETFNContosoDemoToolSI.GetIsContosoDemoDataOnCompanyInitTransaction() then
            exit;

        UnitCost := 0;
        Result := false;
        IsHandled := true;
    end;

    // === Demo time reduction ===
    // Suppresses the "copy dimensions from customer?" confirmation dialog when creating
    // sales headers in demo mode. Without this bypass, demo data generation would get stuck
    // on a modal question (Confirmed := false -> as if the user clicked No).
    [EventSubscriber(ObjectType::Table, Database::"Sales Header", OnBeforeConfirmKeepExistingDimensions, '', false, false)]
    local procedure "Sales Header_OnBeforeConfirmKeepExistingDimensions"(var Confirmed: Boolean; var IsHandled: Boolean)
    var
        BETFNContosoDemoToolSI: Codeunit "BET FN Contoso Demo Tool SI";
    begin
        if BETFNContosoDemoToolSI.GetIsContosoDemoDataOnCompanyInitTransaction() then begin
            Confirmed := false;
            IsHandled := true;
        end;
    end;

    // === Demo time reduction ===
    // Counterpart to the above: the same confirmation dialog on purchase headers.
    [EventSubscriber(ObjectType::Table, Database::"Purchase Header", OnBeforeConfirmKeepExistingDimensions, '', false, false)]
    local procedure "Purchase Header_OnBeforeConfirmKeepExistingDimensions"(var Confirmed: Boolean; var IsHandled: Boolean)
    var
        BETFNContosoDemoToolSI: Codeunit "BET FN Contoso Demo Tool SI";
    begin
        if BETFNContosoDemoToolSI.GetIsContosoDemoDataOnCompanyInitTransaction() then begin
            Confirmed := false;
            IsHandled := true;
        end;
    end;

    // === Demo time reduction ===
    // Skips the dimension value posting check (blocked / same-code / mandatory dimensions) during
    // demo data generation. Demo data is curated and contains no inconsistent dimensions;
    // IsChecked := true tells the caller "everything is ok, no further checks needed".
    [EventSubscriber(ObjectType::Codeunit, Codeunit::DimensionManagement, OnBeforeCheckDimValuePosting, '', false, false)]
    local procedure DimensionManagement_OnBeforeCheckDimValuePosting(var IsChecked: Boolean; var IsHandled: Boolean)
    var
        BETFNContosoDemoToolSI: Codeunit "BET FN Contoso Demo Tool SI";
    begin
        if BETFNContosoDemoToolSI.GetIsContosoDemoDataOnCompanyInitTransaction() then begin
            IsChecked := true;
            IsHandled := true;
        end;
    end;

    // === Demo time reduction ===
    // Suppresses the Fashion dimension change validation in Fashion Setup during demo generation.
    // The demo setup builds and rebuilds Fashion dimensions several times; without this bypass, every rewrite
    // would fail on a "dimension is already used" check. The check remains active in production use.
    [EventSubscriber(ObjectType::Codeunit, Codeunit::"BET FN Fashion Dimension Mgt.", OnBeforeCheckFashionDimensionChangeInFashionSetup, '', false, false)]
    local procedure "BET FN Fashion Dimension Mgt._OnBeforeCheckFashionDimensionChangeInFashionSetup"(var IsHandled: Boolean)
    var
        BETFNContosoDemoToolSI: Codeunit "BET FN Contoso Demo Tool SI";
    begin
        if BETFNContosoDemoToolSI.GetIsContosoDemoDataOnCompanyInitTransaction() then
            IsHandled := true;
    end;

    // === Demo time reduction ===
    // Demo documents are created with historical dates (before WORKDATE) so entries are available immediately.
    // Otherwise, the standard "shipment date is before work date" warning would appear
    // for every demo sales line and block the run.
    [EventSubscriber(ObjectType::Table, Database::"Sales Line", OnBeforeCheckShipmentDateBeforeWorkDate, '', false, false)]
    local procedure "Sales Line_OnBeforeCheckShipmentDateBeforeWorkDate"(var IsHandled: Boolean)
    var
        BETFNContosoDemoToolSI: Codeunit "BET FN Contoso Demo Tool SI";
    begin
        if BETFNContosoDemoToolSI.GetIsContosoDemoDataOnCompanyInitTransaction() then
            IsHandled := true;
    end;

#pragma warning disable AL0432
    // === Demo time reduction (correction history, ~50 s saved in the extended run) ===
    // Skips central item correction entries during initial demo data population.
    // The master data values themselves are still validated normally; only the correction history
    // for artificially newly created demo data is not written, and BET FN To Correct remains unchanged.
    [EventSubscriber(ObjectType::Codeunit, Codeunit::"BET FN Correction Mgt Item", OnBeforeCreateEntryLine, '', false, false)]
    local procedure "BET FN Correction Mgt Item_OnBeforeCreateEntryLine"(var IsHandled: Boolean)
    var
        BETFNContosoDemoToolSI: Codeunit "BET FN Contoso Demo Tool SI";
    begin
        if BETFNContosoDemoToolSI.GetIsContosoDemoDataOnCompanyInitTransaction() then
            IsHandled := true;
    end;

    // === Demo time reduction (correction history) ===
    // Counterpart for item variant corrections, for example Description / Description 2. Other business logic in
    // variant validation (for example manual description flags) still runs; only the history entry is suppressed
    // for initial demo data.
    [EventSubscriber(ObjectType::Codeunit, Codeunit::"BET FN Correction Mgt Item", OnBeforeCreateItemVariantEntryLine, '', false, false)]
    local procedure "BET FN Correction Mgt Item_OnBeforeCreateItemVariantEntryLine"(var IsHandled: Boolean)
    var
        BETFNContosoDemoToolSI: Codeunit "BET FN Contoso Demo Tool SI";
    begin
        if BETFNContosoDemoToolSI.GetIsContosoDemoDataOnCompanyInitTransaction() then
            IsHandled := true;
    end;
#pragma warning restore AL0432

    // === Demo time reduction (option 3, ~25 s saved) ===
    // Skips the workflow restriction check ("Restricted Record") on item journal lines.
    // Microsoft's Record Restriction Mgt. reads the system table Restricted Record per posting
    // to check whether the line is blocked by an approval workflow. No workflows run during
    // demo generation, so the check is guaranteed to be empty and can be disabled without loss.
    // Main CPU-profile cost driver of this path: ~24.5 s per demo run.
    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Record Restriction Mgt.", OnBeforeItemJournalLineCheckItemPostRestrictions, '', false, false)]
    local procedure "Record Restriction Mgt._OnBeforeItemJournalLineCheckItemPostRestrictions"(var IsHandled: Boolean)
    var
        BETFNContosoDemoToolSI: Codeunit "BET FN Contoso Demo Tool SI";
    begin
        if BETFNContosoDemoToolSI.GetIsContosoDemoDataOnCompanyInitTransaction() then
            IsHandled := true;
    end;

    // === Demo time reduction (option 3) ===
    // Counterpart to the item journal bypass above on sales headers. Suppresses the Restricted Record lookup
    // before each sales post in demo mode (very small individual contribution, but consistent coverage).
    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Record Restriction Mgt.", OnBeforeSalesHeaderCheckSalesPostRestrictions, '', false, false)]
    local procedure "Record Restriction Mgt._OnBeforeSalesHeaderCheckSalesPostRestrictions"(var IsHandled: Boolean)
    var
        BETFNContosoDemoToolSI: Codeunit "BET FN Contoso Demo Tool SI";
    begin
        if BETFNContosoDemoToolSI.GetIsContosoDemoDataOnCompanyInitTransaction() then
            IsHandled := true;
    end;

    // === Demo time reduction (option 3) ===
    // Counterpart to the item journal bypass above on purchase headers. Suppresses the Restricted Record lookup
    // before each purchase post in demo mode (very small individual contribution, but consistent coverage).
    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Record Restriction Mgt.", OnBeforePurchaseHeaderCheckPurchasePostRestrictions, '', false, false)]
    local procedure "Record Restriction Mgt._OnBeforePurchaseHeaderCheckPurchasePostRestrictions"(var IsHandled: Boolean)
    var
        BETFNContosoDemoToolSI: Codeunit "BET FN Contoso Demo Tool SI";
    begin
        if BETFNContosoDemoToolSI.GetIsContosoDemoDataOnCompanyInitTransaction() then
            IsHandled := true;
    end;
}
