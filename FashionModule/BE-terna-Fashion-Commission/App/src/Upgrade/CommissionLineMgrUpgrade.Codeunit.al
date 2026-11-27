namespace BeTerna.Fashion.Commission.Upgrade;

using Microsoft.Sales.Archive;
using Microsoft.Sales.Document;
using System.Upgrade;
using Microsoft.Purchases.Document;
using Microsoft.Purchases.Archive;
using Microsoft.Purchases.History;
using Microsoft.Sales.History;
using BeTerna.Fashion.Commission.Setup;

#pragma warning disable PC0037 // Upgrade copies persisted values 1:1; field validation and subscribers must not run.
/// <summary>
/// [commission]
/// Install and upgrade steps of the commission app. Called by "Commission Install" and "Commission Upgrade".
/// Copies the data of the obsolete BE-terna Fashion commission tables first (see "Commission Data Migration").
/// Sets "Line Mgr Ext. Mode" = LegacyEvents on companies that used the legacy commission functionality.
/// New installations default to Interface (enum value 0) via the table field default.
/// Customers can switch to Interface once all event subscribers have been replaced
/// by an "ICommission Line Mgr" implementation. Bridge events are removed in 31.0.
///
/// 29.0: Backfills persisted commission fields from legacy Core fields to successor module fields.
/// </summary>
codeunit 5595091 CommissionLineMgrUpgrade
{
#pragma warning disable AL0432
    Access = Internal;

    Permissions =
        tabledata "BET FN Agent" = rm,
        tabledata "BET FN Agents Assigned" = rm,
        tabledata CommissionSetup = rm,
        tabledata "Sales Line" = rm,
        tabledata "Sales Invoice Line" = rm,
        tabledata "Sales Shipment Line" = rm,
        tabledata "Sales Cr.Memo Line" = rm,
        tabledata "Sales Line Archive" = rm,
        tabledata "Purchase Line" = rm,
        tabledata "Purchase Line Archive" = rm,
        tabledata "Purch. Rcpt. Line" = rm,
        tabledata "Purch. Inv. Line" = rm,
        tabledata "Purch. Cr. Memo Line" = rm,
        tabledata "Return Receipt Line" = rm;

    /// <summary>
    /// Runs the install and upgrade steps for the current company. Existing BE-terna Fashion customers get this app
    /// as a new installation, so the same steps run on install and on upgrade; each step runs only once (upgrade tags).
    /// </summary>
    internal procedure RunPerCompany()
    var
        CommissionDataMigration: Codeunit CommissionDataMigration;
        CommissionEmailSetupUpgrade: Codeunit CommissionEmailSetupUpgrade;
    begin
        CommissionDataMigration.UpgradeRateLineNumbers();
        CommissionDataMigration.MigrateLegacyData();
        CommissionDataMigration.UpgradeEntryDocumentDates();
        UpgradeCommissionLineMgrMode();
        UpgradeAgentCommissionFields();
        UpgradeSalesFields();
        UpgradeSalesCrMemoFields();
        UpgradePurchaseFields();
        CommissionEmailSetupUpgrade.RunPerCompany();
    end;

    local procedure UpgradeCommissionLineMgrMode()
    var
        UpgradeTagMgt: Codeunit "Upgrade Tag";
    begin
        if not UpgradeTagMgt.HasUpgradeTag(GetCommissionLineMgrUpgradeTag()) then begin
            SetLegacyModeOnExistingSetup();
            UpgradeTagMgt.SetUpgradeTag(GetCommissionLineMgrUpgradeTag());
        end;
    end;

    local procedure UpgradeAgentCommissionFields()
    var
        UpgradeTagMgt: Codeunit "Upgrade Tag";
    begin
        if not UpgradeTagMgt.HasUpgradeTag(GetAgentCommissionFieldsBackfillTag()) then begin
            BackfillAgentCommissionFields();
            BackfillAgentsAssignedCommissionFields();
            UpgradeTagMgt.SetUpgradeTag(GetAgentCommissionFieldsBackfillTag());
        end;
    end;

    local procedure BackfillAgentCommissionFields()
    var
        Agent: Record "BET FN Agent";
    begin
        Agent.SetLoadFields("Commission Code", "Commission %", "BETFN Commission Code", "BETFN Commission Rate");
        Agent.SetRange("BETFN Commission Code", '');
        Agent.SetRange("BETFN Commission Rate", 0);
        if Agent.FindSet(true) then
            repeat
                if (Agent."Commission Code" <> '') or (Agent."Commission %" <> 0) then begin
                    Agent."BETFN Commission Code" := Agent."Commission Code";
                    Agent."BETFN Commission Rate" := Agent."Commission %";
                    Agent.Modify(false);
                end;
            until Agent.Next() = 0;
    end;

    local procedure BackfillAgentsAssignedCommissionFields()
    var
        AgentsAssigned: Record "BET FN Agents Assigned";
    begin
        AgentsAssigned.SetLoadFields("Commission Code (Sub Agent)", "Commission % (Sub Agent)", "BETFN Comm Code (Sub Agent)", "BETFN Comm Rate (Sub Agent)");
        AgentsAssigned.SetRange("BETFN Comm Code (Sub Agent)", '');
        AgentsAssigned.SetRange("BETFN Comm Rate (Sub Agent)", 0);
        if AgentsAssigned.FindSet(true) then
            repeat
                if (AgentsAssigned."Commission Code (Sub Agent)" <> '') or (AgentsAssigned."Commission % (Sub Agent)" <> 0) then begin
                    AgentsAssigned."BETFN Comm Code (Sub Agent)" := AgentsAssigned."Commission Code (Sub Agent)";
                    AgentsAssigned."BETFN Comm Rate (Sub Agent)" := AgentsAssigned."Commission % (Sub Agent)";
                    AgentsAssigned.Modify(false);
                end;
            until AgentsAssigned.Next() = 0;
    end;

    local procedure UpgradeSalesFields()
    var
        UpgradeTagMgt: Codeunit "Upgrade Tag";
    begin
        if not UpgradeTagMgt.HasUpgradeTag(GetSalesFieldsBackfillTag()) then begin
            BackfillSalesLine();
            BackfillSalesInvoiceLine();
            BackfillSalesShipmentLine();
            BackfillSalesLineArchive();
            UpgradeTagMgt.SetUpgradeTag(GetSalesFieldsBackfillTag());
        end;
    end;

    local procedure UpgradeSalesCrMemoFields()
    var
        UpgradeTagMgt: Codeunit "Upgrade Tag";
    begin
        if not UpgradeTagMgt.HasUpgradeTag(GetSalesCrMemoFieldsBackfillTag()) then begin
            BackfillSalesCrMemoLine();
            UpgradeTagMgt.SetUpgradeTag(GetSalesCrMemoFieldsBackfillTag());
        end;
    end;

    local procedure UpgradePurchaseFields()
    var
        UpgradeTagMgt: Codeunit "Upgrade Tag";
    begin
        if not UpgradeTagMgt.HasUpgradeTag(GetPurchaseFieldsBackfillTag()) then begin
            BackfillPurchaseLine();
            BackfillPurchaseLineArchive();
            BackfillPurchRcptLine();
            BackfillPurchInvLine();
            BackfillPurchCrMemoLine();
            BackfillReturnReceiptLine();
            UpgradeTagMgt.SetUpgradeTag(GetPurchaseFieldsBackfillTag());
        end;
    end;

    local procedure SetLegacyModeOnExistingSetup()
    var
        CommissionSetup: Record CommissionSetup;
        CommissionDataMigration: Codeunit CommissionDataMigration;
    begin
        // Only companies that used the legacy commission functionality can have subscribers to the legacy events.
        if not CommissionDataMigration.HasLegacyCommissionData() then
            exit;
        if CommissionSetup.Get() then begin
            CommissionSetup."Line Mgr Ext. Mode" := CommissionSetup."Line Mgr Ext. Mode"::LegacyEvents;
            CommissionSetup.Modify(false);
        end;
    end;

    local procedure BackfillSalesLine()
    var
        SalesLine: Record "Sales Line";
    begin
        BackfillCommissionCode(Database::"Sales Line", SalesLine.FieldNo("BET FN Commission Code"), SalesLine.FieldNo("BETFN Commission Code"));
    end;

    local procedure BackfillSalesInvoiceLine()
    var
        SalesInvoiceLine: Record "Sales Invoice Line";
    begin
        BackfillCommissionCode(Database::"Sales Invoice Line", SalesInvoiceLine.FieldNo("BET FN Commission Code"), SalesInvoiceLine.FieldNo("BETFN Commission Code"));
    end;

    local procedure BackfillSalesCrMemoLine()
    var
        SalesCrMemoLine: Record "Sales Cr.Memo Line";
    begin
        BackfillCommissionCode(Database::"Sales Cr.Memo Line", SalesCrMemoLine.FieldNo("BET FN Commission Code"), SalesCrMemoLine.FieldNo("BETFN Commission Code"));
    end;

    local procedure BackfillSalesShipmentLine()
    var
        SalesShipmentLine: Record "Sales Shipment Line";
    begin
        BackfillCommissionCode(Database::"Sales Shipment Line", SalesShipmentLine.FieldNo("BET FN Commission Code"), SalesShipmentLine.FieldNo("BETFN Commission Code"));
    end;

    local procedure BackfillSalesLineArchive()
    var
        SalesLineArchive: Record "Sales Line Archive";
    begin
        BackfillCommissionCode(Database::"Sales Line Archive", SalesLineArchive.FieldNo("BET FN Commission Code"), SalesLineArchive.FieldNo("BETFN Commission Code"));
    end;

    local procedure BackfillPurchaseLine()
    var
        PurchaseLine: Record "Purchase Line";
    begin
        BackfillCommissionCode(Database::"Purchase Line", PurchaseLine.FieldNo("BET FN Commission Code"), PurchaseLine.FieldNo("BETFN Commission Code"));
    end;

    local procedure BackfillPurchaseLineArchive()
    var
        PurchaseLineArchive: Record "Purchase Line Archive";
    begin
        BackfillCommissionCode(Database::"Purchase Line Archive", PurchaseLineArchive.FieldNo("BET FN Commission Code"), PurchaseLineArchive.FieldNo("BETFN Commission Code"));
    end;

    local procedure BackfillPurchRcptLine()
    var
        PurchRcptLine: Record "Purch. Rcpt. Line";
    begin
        BackfillCommissionCode(Database::"Purch. Rcpt. Line", PurchRcptLine.FieldNo("BET FN Commission Code"), PurchRcptLine.FieldNo("BETFN Commission Code"));
    end;

    local procedure BackfillPurchInvLine()
    var
        PurchInvLine: Record "Purch. Inv. Line";
    begin
        BackfillCommissionCode(Database::"Purch. Inv. Line", PurchInvLine.FieldNo("BET FN Commission Code"), PurchInvLine.FieldNo("BETFN Commission Code"));
    end;

    local procedure BackfillPurchCrMemoLine()
    var
        PurchCrMemoLine: Record "Purch. Cr. Memo Line";
    begin
        BackfillCommissionCode(Database::"Purch. Cr. Memo Line", PurchCrMemoLine.FieldNo("BET FN Commission Code"), PurchCrMemoLine.FieldNo("BETFN Commission Code"));
    end;

    local procedure BackfillReturnReceiptLine()
    var
        ReturnReceiptLine: Record "Return Receipt Line";
    begin
        BackfillCommissionCode(Database::"Return Receipt Line", ReturnReceiptLine.FieldNo("BET FN Commission Code"), ReturnReceiptLine.FieldNo("BETFN Commission Code"));
    end;

    local procedure BackfillCommissionCode(TableNo: Integer; LegacyFieldNo: Integer; SuccessorFieldNo: Integer)
    var
        DataTransfer: DataTransfer;
    begin
        DataTransfer.SetTables(TableNo, TableNo);
        DataTransfer.AddSourceFilter(SuccessorFieldNo, '=%1', '');
        DataTransfer.AddSourceFilter(LegacyFieldNo, '<>%1', '');
        DataTransfer.AddFieldValue(LegacyFieldNo, SuccessorFieldNo);
        DataTransfer.CopyFields();
    end;

    local procedure GetCommissionLineMgrUpgradeTag(): Code[250]
    begin
        exit('BeFashion-Commission-LineMgrExtMode-LegacyEvents-29.0-20261110');
    end;


    local procedure GetAgentCommissionFieldsBackfillTag(): Code[250]
    begin
        exit('BeFashion-Commission-AgentExtensionFields-29.0-20261110');
    end;

    local procedure GetSalesFieldsBackfillTag(): Code[250]
    begin
        exit('BeFashion-Commission-SalesFields-29.0-20261110');
    end;

    local procedure GetSalesCrMemoFieldsBackfillTag(): Code[250]
    begin
        exit('BeFashion-Commission-SalesCrMemoFields-29.0-20261110');
    end;

    local procedure GetPurchaseFieldsBackfillTag(): Code[250]
    begin
        exit('BeFashion-Commission-PurchaseFields-29.0-20261110');
    end;


    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Upgrade Tag", OnGetPerCompanyUpgradeTags, '', false, false)]
    local procedure "Upgrade Tag_OnGetPerCompanyUpgradeTags"(var PerCompanyUpgradeTags: List of [Code[250]])
    begin
        PerCompanyUpgradeTags.Add(GetCommissionLineMgrUpgradeTag());
        PerCompanyUpgradeTags.Add(GetAgentCommissionFieldsBackfillTag());
        PerCompanyUpgradeTags.Add(GetSalesFieldsBackfillTag());
        PerCompanyUpgradeTags.Add(GetSalesCrMemoFieldsBackfillTag());
        PerCompanyUpgradeTags.Add(GetPurchaseFieldsBackfillTag());
    end;
}
