codeunit 5138649 "BET FN Cons. Cl. Def. Impl." implements "BET FN Consignment Cleanup"
{
    Access = Internal;
    trigger OnRun()
    begin
    end;

    procedure FindItemLedgerEntriesToCleanup(VendorNo: Code[20]; PostingDateFilter: Text; PostingDate: Date; VendorInvoiceNo: Code[20]; VendorCrMemoNo: Code[20]; var TempPurchaseHeader: Record "Purchase Header" temporary): Boolean
    begin
        Error(NotImplementedErr);
    end;

    procedure PostPurchaseDocuments(var TempPurchaseHeader: Record "Purchase Header" temporary)
    begin
        Error(NotImplementedErr);
    end;

    procedure HandlePurchasePost(PurchaseHeader: Record "Purchase Header"; PurchaseLine: Record "Purchase Line"; RecordVariant: Variant)
    begin
        // no error here, this is called from every purchase posting
    end;

    var
        NotImplementedErr: Label 'The default implementation of the Consignment Calculation interface does not implement anything and must not be used.';
}