namespace BeTerna.Fashion.Demo.Purchase;

using BeTerna.Fashion.Demo.Inventory;
using Microsoft.Purchases.Vendor;
using BeTerna.Fashion.Demo.Tool;
using Microsoft.Purchases.Setup;

codeunit 5240939 "Purchase No. Series Setup"
{
    Access = Internal;
    Permissions =
                    tabledata "Purchases & Payables Setup" = m;

    var
        PurchasesPayablesSetup: Record "Purchases & Payables Setup";
        InventoryLabelMgmt: Codeunit "Inventory Label Mgmt";

    trigger OnRun()

    begin
        CreateVendorPostingGroupInland();
        CreateVendorPostingGroupAusland();
        PurchasesAndPayablesNoSeries();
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

    local procedure CreateVendorPostingGroupEU()
    begin
        CreateVendorPostingGroup(
            InventoryLabelMgmt.GetEULbl(),
            InventoryLabelMgmt.GetEULbl()
        );
    end;

    local procedure CreateVendorPostingGroup(Code: Code[10]; Description: Text[100])
    var
        VendorPostingGroup: Record "Vendor Posting Group";
        VendorPostingGroup2: Record "Vendor Posting Group";
    begin
        VendorPostingGroup2.FindFirst();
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



    local procedure PurchasesAndPayablesNoSeries()
    var
        LibraryUtility: Codeunit "Library - Utility";
    begin
        PurchasesPayablesSetup.Validate("Order Nos.", 'P-ORD');
        PurchasesPayablesSetup.Validate("Price List Nos.", 'P-PL');
        PurchasesPayablesSetup.Validate("Posted Receipt Nos.", 'P-RCPT');
        PurchasesPayablesSetup.Validate("Invoice Nos.", 'P-INV');
        PurchasesPayablesSetup.Validate("Posted Invoice Nos.", 'P-INV+');

        if LibraryUtility.NoSeriesExists('KRED') then
            PurchasesPayablesSetup.Validate("Vendor Nos.", 'KRED')
        else
            PurchasesPayablesSetup.Validate("Vendor Nos.", 'VEND');

        PurchasesPayablesSetup.Modify();
    end;
}