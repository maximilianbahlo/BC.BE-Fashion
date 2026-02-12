codeunit 5232618 "BET FN Paym. M. Appl. Impl." implements "BET FN Consignment Cleanup"
{
    Access = Internal;
    Permissions = tabledata "BET FN Fashion Setup" = r;

    trigger OnRun()
    begin
    end;

    procedure FindItemLedgerEntriesToCleanup(VendorNo: Code[20]; PostingDateFilter: Text; PostingDate: Date; VendorInvoiceNo: Code[20]; VendorCrMemoNo: Code[20]; var TempPurchaseHeader: Record "Purchase Header" temporary): Boolean
    var
        BETFNFashionSetup: Record "BET FN Fashion Setup";
        BETFNConsCleanupMgt: Codeunit "BET FN Cons. Cleanup Mgt.";
        BETFNHelpersSetup: Codeunit "BET FN Helpers - Setup";
    begin
        BETFNHelpersSetup.GetFashionSetup(BETFNFashionSetup);

        if BETFNFashionSetup."Cons. Cleanup Paym. Meth. Code" = '' then
            BETFNHelpersSetup.TestSetupFields(Database::"BET FN Fashion Setup", BETFNFashionSetup.FieldNo("Cons. Cleanup Paym. Meth. Code"));

        TempPurchaseHeader.Reset();
        TempPurchaseHeader.DeleteAll();

        if not BETFNConsCleanupMgt.FindItemLedgerEntriesToCleanup(VendorNo, PostingDateFilter, PostingDate, VendorInvoiceNo, VendorCrMemoNo, TempPurchaseHeader, BETFNFashionSetup."Cons. Cleanup Paym. Meth. Code") then
            exit(false);

        TempPurchaseHeader.Reset();

        exit(true);
    end;

    procedure PostPurchaseDocuments(var TempPurchaseHeader: Record "Purchase Header" temporary)
    var
        BETFNConsCleanupMgt: Codeunit "BET FN Cons. Cleanup Mgt.";
    begin
        BETFNConsCleanupMgt.PostPurchaseDocuments(TempPurchaseHeader);
    end;

    procedure HandlePurchasePost(PurchaseHeader: Record "Purchase Header"; PurchaseLine: Record "Purchase Line"; RecordVariant: Variant)
    var
        BETFNConsCleanupMgt: Codeunit "BET FN Cons. Cleanup Mgt.";
    begin
        BETFNConsCleanupMgt.HandlePurchasePost(PurchaseHeader, PurchaseLine, RecordVariant);
    end;
}