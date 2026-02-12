codeunit 5138654 "BET FN Consignment Cleanup"
{
    Access = Public;
    Permissions = tabledata "BET FN Fashion Setup" = r;

    trigger OnRun()
    begin
    end;

    procedure FindItemLedgerEntriesToCleanup(VendorNo: Code[20]; PostingDateFilter: Text; PostingDate: Date; VendorInvoiceNo: Code[20]; VendorCrMemoNo: Code[20]; var TempPurchaseHeader: Record "Purchase Header" temporary): Boolean
    begin
        exit(ConsignmentCleanupFactory().FindItemLedgerEntriesToCleanup(VendorNo, PostingDateFilter, PostingDate, VendorInvoiceNo, VendorCrMemoNo, TempPurchaseHeader));
    end;

    procedure PostPurchaseDocuments(var TempPurchaseHeader: Record "Purchase Header" temporary)
    begin
        ConsignmentCleanupFactory().PostPurchaseDocuments(TempPurchaseHeader);
    end;

    procedure HandlePurchasePost(PurchaseHeader: Record "Purchase Header"; PurchaseLine: Record "Purchase Line"; RecordVariant: Variant)
    begin
        ConsignmentCleanupFactory().HandlePurchasePost(PurchaseHeader, PurchaseLine, RecordVariant);
    end;

    local procedure ConsignmentCleanupFactory(): Interface "BET FN Consignment Cleanup"
    var
        BETFNFashionSetup: Record "BET FN Fashion Setup";
        BETFNHelpersSetup: Codeunit "BET FN Helpers - Setup";
    begin
        BETFNHelpersSetup.GetFashionSetup(BETFNFashionSetup);

        exit(BETFNFashionSetup."Consignment Cleanup Type");
    end;
}