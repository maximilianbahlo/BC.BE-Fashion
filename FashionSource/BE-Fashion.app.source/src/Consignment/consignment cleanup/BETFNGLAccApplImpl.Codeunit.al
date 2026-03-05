codeunit 5232598 "BET FN G/L Acc. Appl. Impl." implements "BET FN Consignment Cleanup"
{
    Access = Internal;
    Permissions = tabledata "BET FN Fashion Setup" = r,
                      tabledata "Purchase Line" = rmi;

    trigger OnRun()
    begin
    end;

    var
        BETFNGLAccApplImplEH: Codeunit "BET FN G/L Acc. Appl. Impl. EH";

    procedure FindItemLedgerEntriesToCleanup(VendorNo: Code[20]; PostingDateFilter: Text; PostingDate: Date; VendorInvoiceNo: Code[20]; VendorCrMemoNo: Code[20]; var TempPurchaseHeader: Record "Purchase Header" temporary): Boolean
    var
        BETFNFashionSetup: Record "BET FN Fashion Setup";
        BETFNConsCleanupMgt: Codeunit "BET FN Cons. Cleanup Mgt.";
        BETFNHelpersSetup: Codeunit "BET FN Helpers - Setup";
    begin
        BETFNHelpersSetup.GetFashionSetup(BETFNFashionSetup);

        if BETFNFashionSetup."Cons. Cleanup G/L Account No." = '' then
            BETFNHelpersSetup.TestSetupFields(Database::"BET FN Fashion Setup", BETFNFashionSetup.FieldNo("Cons. Cleanup G/L Account No."));

        TempPurchaseHeader.Reset();
        TempPurchaseHeader.DeleteAll();

        if not BETFNConsCleanupMgt.FindItemLedgerEntriesToCleanup(VendorNo, PostingDateFilter, PostingDate, VendorInvoiceNo, VendorCrMemoNo, TempPurchaseHeader, '') then
            exit(false);

        AddGLAccountLinesToDocuments(TempPurchaseHeader, BETFNFashionSetup);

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

    local procedure AddGLAccountLinesToDocuments(var TempPurchaseHeader: Record "Purchase Header" temporary; BETFNFashionSetup: Record "BET FN Fashion Setup")
    begin
        TempPurchaseHeader.Reset();
        TempPurchaseHeader.Find('-');   // must exist

        repeat
            AddGLAccountLinesToDocument(TempPurchaseHeader, BETFNFashionSetup);
        until TempPurchaseHeader.Next() = 0;
    end;

    local procedure AddGLAccountLinesToDocument(PurchaseHeader: Record "Purchase Header"; BETFNFashionSetup: Record "BET FN Fashion Setup")
    var
        PurchaseLine: Record "Purchase Line";
        PurchaseLine2: Record "Purchase Line";
        BETFNDialogMgt: Codeunit "BET FN Dialog Mgt";
        LineNo: Integer;
        AddGLAccountLinesTxt: Label 'Adding G/L Account Lines to %1 %2.', Comment = '%1 document type, %2 document no.';
    begin
        PurchaseHeader.TestField("Document Type");
        PurchaseHeader.TestField("No.");

        PurchaseLine.Reset();
        PurchaseLine.SetRange("Document Type", PurchaseHeader."Document Type");
        PurchaseLine.SetRange("Document No.", PurchaseHeader."No.");
        PurchaseLine.ReadIsolation := IsolationLevel::UpdLock;

        if PurchaseLine.FindLast() then
            LineNo := PurchaseLine."Line No." + 10000
        else
            LineNo := 10000;

        PurchaseLine.Reset();
        PurchaseLine.SetRange("Document Type", PurchaseHeader."Document Type");
        PurchaseLine.SetRange("Document No.", PurchaseHeader."No.");
        PurchaseLine.SetRange(Type, PurchaseLine.Type::Item);
        PurchaseLine.SetFilter(Quantity, '<>%1', 0);
        PurchaseLine.FindSet(false);    // must exist

        BETFNDialogMgt.OpenDialog(PurchaseLine.Count(), StrSubstNo(AddGLAccountLinesTxt, PurchaseHeader."Document Type", PurchaseHeader."No."));

        repeat
            BETFNDialogMgt.UpdateDialog(0);

            Clear(PurchaseLine2);
            PurchaseLine2."Document Type" := PurchaseHeader."Document Type";
            PurchaseLine2."Document No." := PurchaseHeader."No.";
            PurchaseLine2."Line No." := LineNo;
            BETFNGLAccApplImplEH.OnBeforeInsertPurchaseLine_AddGLAccountLinesToDocument(PurchaseHeader, BETFNFashionSetup, PurchaseLine, PurchaseLine2);
            PurchaseLine2.Insert(true);

            PurchaseLine2.Validate(Type, PurchaseLine.Type::"G/L Account");
            PurchaseLine2.Validate("No.", BETFNFashionSetup."Cons. Cleanup G/L Account No.");
            PurchaseLine2."Gen. Prod. Posting Group" := PurchaseLine."Gen. Prod. Posting Group";
            PurchaseLine2.Validate("VAT Prod. Posting Group", PurchaseLine."VAT Prod. Posting Group");
            PurchaseLine2.Validate(Quantity, -PurchaseLine.Quantity);
            PurchaseLine2.Validate("Direct Unit Cost", PurchaseLine."Direct Unit Cost");
            PurchaseLine2.Validate("Line Discount Amount", PurchaseLine."Line Discount Amount");
            PurchaseLine2."Dimension Set ID" := PurchaseLine."Dimension Set ID";
            PurchaseLine2."Shortcut Dimension 1 Code" := PurchaseLine."Shortcut Dimension 1 Code";
            PurchaseLine2."Shortcut Dimension 2 Code" := PurchaseLine."Shortcut Dimension 2 Code";
            PurchaseLine2."Attached to Line No." := PurchaseLine."Line No.";
            PurchaseLine2."BET FN Source Type" := PurchaseLine."BET FN Source Type";
            PurchaseLine2."BET FN Source Subtype" := PurchaseLine."BET FN Source Subtype";
            PurchaseLine2."BET FN Source No" := PurchaseLine."BET FN Source No";
            PurchaseLine2."BET FN Source Line No" := PurchaseLine."BET FN Source Line No";
            PurchaseLine2."BET FN Source Entry No" := PurchaseLine."BET FN Source Entry No";
            BETFNGLAccApplImplEH.OnBeforeModifyPurchaseLine_AddGLAccountLinesToDocument(PurchaseHeader, BETFNFashionSetup, PurchaseLine, PurchaseLine2);
            PurchaseLine2.Modify();

            LineNo += 10000;
        until PurchaseLine.Next() = 0;
    end;

#pragma warning disable LC0018
    [Obsolete('#39573: Moved to codeunit BET FN G/L Acc. Appl. Impl. EH', '27.4')]
    [IntegrationEvent(false, false)]
    local procedure OnBeforeInsertPurchaseLine_AddGLAccountLinesToDocument(PurchaseHeader: Record "Purchase Header"; BETFNFashionSetup: Record "BET FN Fashion Setup"; PurchaseLine: Record "Purchase Line"; var PurchaseLine2: Record "Purchase Line")
    begin
    end;

    [Obsolete('#39573: Moved to codeunit BET FN G/L Acc. Appl. Impl. EH', '27.4')]
    [IntegrationEvent(false, false)]
    local procedure OnBeforeModifyPurchaseLine_AddGLAccountLinesToDocument(PurchaseHeader: Record "Purchase Header"; BETFNFashionSetup: Record "BET FN Fashion Setup"; PurchaseLine: Record "Purchase Line"; var PurchaseLine2: Record "Purchase Line")
    begin
    end;
#pragma warning restore LC0018
}