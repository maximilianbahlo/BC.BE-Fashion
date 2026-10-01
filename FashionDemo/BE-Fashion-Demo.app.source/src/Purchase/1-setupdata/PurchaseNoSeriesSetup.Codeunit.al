namespace BeTerna.Fashion.Demo.Purchase;

using BeTerna.Fashion.Demo.Inventory;
using BeTerna.Fashion.Demo.Tool;
using Microsoft.Purchases.Setup;
using Microsoft.Purchases.Vendor;

codeunit 5241239 "Purchase No. Series Setup"
{
    Access = Internal;
    Permissions =
        tabledata "Vendor Posting Group" = ri;

    var
        InventoryLabelMgmt: Codeunit "Inventory General Label Mgmt";

    trigger OnRun()

    begin
        CreateVendorPostingGroupInland();
        CreateVendorPostingGroupAusland();
    end;

    local procedure CreateVendorPostingGroupInland()
    var
    begin
        CreateVendorPostingGroup(
            InventoryLabelMgmt.GetInlandLbl(),
            InventoryLabelMgmt.GetInlandLbl()
        );
    end;

    local procedure CreateVendorPostingGroupAusland()
    begin
        CreateVendorPostingGroup(
            InventoryLabelMgmt.GetPostingGroupAUSLANDLbl(),
            InventoryLabelMgmt.GetPostingGroupAUSLANDLbl()
        );
    end;

    local procedure CreateVendorPostingGroup(Code: Code[20]; Description: Text[100])
    var
        VendorPostingGroup: Record "Vendor Posting Group";
        VendorPostingGroup2: Record "Vendor Posting Group";
    begin
        if VendorPostingGroup.Get(Code) then
            exit;

        VendorPostingGroup2.SetLoadFields("Payables Account", "Service Charge Acc.", "Invoice Rounding Account", "Debit Curr. Appln. Rndg. Acc.", "Credit Curr. Appln. Rndg. Acc.", "Debit Rounding Account", "Credit Rounding Account");
        if not VendorPostingGroup2.FindFirst() then
            exit;
        VendorPostingGroup.Init();
        VendorPostingGroup.Validate("Code", Code);
        VendorPostingGroup.Validate("Description", Description);
        VendorPostingGroup.Validate("Payables Account", VendorPostingGroup2."Payables Account");
        VendorPostingGroup.Validate("Service Charge Acc.", VendorPostingGroup2."Service Charge Acc.");
        VendorPostingGroup.Validate("Invoice Rounding Account", VendorPostingGroup2."Invoice Rounding Account");
        VendorPostingGroup.Validate("Debit Curr. Appln. Rndg. Acc.", VendorPostingGroup2."Debit Curr. Appln. Rndg. Acc.");
        VendorPostingGroup.Validate("Credit Curr. Appln. Rndg. Acc.", VendorPostingGroup2."Credit Curr. Appln. Rndg. Acc.");
        VendorPostingGroup.Validate("Debit Rounding Account", VendorPostingGroup2."Debit Rounding Account");
        VendorPostingGroup.Validate("Credit Rounding Account", VendorPostingGroup2."Credit Rounding Account");

        VendorPostingGroup.Insert(true);
    end;
}
