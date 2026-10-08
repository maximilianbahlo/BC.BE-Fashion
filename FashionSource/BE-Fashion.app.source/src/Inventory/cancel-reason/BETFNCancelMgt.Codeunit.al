codeunit 5079483 "BET FN Cancel Mgt."
{
    Access = Internal;
    Permissions = tabledata "BET FN Purch. Canc. Entry Ar." = id,
        tabledata "BET FN Purchase Cancel Entry" = rid,
        tabledata "BET FN Sales Canc. Entry Ar." = id,
        tabledata "BET FN Sales Cancel Entry" = rid;

    #region [Sales]
    internal procedure DeleteSalesCancelEntries(DocumentType: Enum "Sales Document Type"; DocumentNo: Code[20]; DocumentLineNo: Integer)
    var
        BETFNSalesCancelEntry: Record "BET FN Sales Cancel Entry";
        BETFNFeatureKeyMgt: Codeunit "BET FN Feature Key Mig";
    begin
        if not BETFNFeatureKeyMgt.IsCancelEntryEnabled() then
            exit;

        BETFNSalesCancelEntry.Reset();
        BETFNSalesCancelEntry.SetRange("Document Type", DocumentType);
        BETFNSalesCancelEntry.SetRange("Document No.", DocumentNo);
        BETFNSalesCancelEntry.SetRange("Document Line No.", DocumentLineNo);
        if not BETFNSalesCancelEntry.IsEmpty() then
            BETFNSalesCancelEntry.DeleteAll();
    end;

    internal procedure CreateSalesCancelEntry(DocumentType: Enum "Sales Document Type"; DocumentNo: Code[20]; DocumentLineNo: Integer; Quantity: Decimal; CancelReason: Code[10])
    var
        BETFNSalesCancelEntry: Record "BET FN Sales Cancel Entry";
    begin
        if (Quantity = 0) or (CancelReason = '') then
            exit;

        BETFNSalesCancelEntry.Init();
        BETFNSalesCancelEntry."Document Type" := DocumentType;
        BETFNSalesCancelEntry."Document No." := DocumentNo;
        BETFNSalesCancelEntry."Document Line No." := DocumentLineNo;
        BETFNSalesCancelEntry."Quantity" := Quantity;
        BETFNSalesCancelEntry."Cancel Reason Code" := CancelReason;
        BETFNSalesCancelEntry."Cancel (User)" := CopyStr(UserId(), 1, MaxStrLen(BETFNSalesCancelEntry."Cancel (User)"));
        BETFNSalesCancelEntry."Cancel (Date)" := Today();
        BETFNSalesCancelEntry."Cancel (Time)" := Time();
        BETFNSalesCancelEntry.Insert();
    end;

    internal procedure ArchiveSalesCancelEntries(DocumentType: Enum "Sales Document Type"; DocumentNo: Code[20]; DocNoOccurrence: Integer; VersionNo: Integer)
    var
        BETFNSalesCancelEntry: Record "BET FN Sales Cancel Entry";
        BETFNSalesCancEntryAr: Record "BET FN Sales Canc. Entry Ar.";
        BETFNFeatureKeyMgt: Codeunit "BET FN Feature Key Mig";
    begin
        if not BETFNFeatureKeyMgt.IsCancelEntryEnabled() then
            exit;

        BETFNSalesCancelEntry.Reset();
        BETFNSalesCancelEntry.SetRange("Document Type", DocumentType);
        BETFNSalesCancelEntry.SetRange("Document No.", DocumentNo);
        if BETFNSalesCancelEntry.FindSet() then
            repeat
                BETFNSalesCancEntryAr.Init();
                BETFNSalesCancEntryAr.TransferFields(BETFNSalesCancelEntry);
                BETFNSalesCancEntryAr."Entry No." := 0;
                BETFNSalesCancEntryAr."Doc. No. Occurrence" := DocNoOccurrence;
                BETFNSalesCancEntryAr."Version No." := VersionNo;
                BETFNSalesCancEntryAr.Insert();
            until BETFNSalesCancelEntry.Next() = 0;
    end;

    internal procedure DeleteArchivedSalesCancelEntries(DocumentType: Enum "Sales Document Type"; DocumentNo: Code[20]; DocNoOccurrence: Integer; VersionNo: Integer)
    var
        BETFNSalesCancEntryAr: Record "BET FN Sales Canc. Entry Ar.";
    begin
        BETFNSalesCancEntryAr.SetRange("Document Type", DocumentType);
        BETFNSalesCancEntryAr.SetRange("Document No.", DocumentNo);
        BETFNSalesCancEntryAr.SetRange("Doc. No. Occurrence", DocNoOccurrence);
        BETFNSalesCancEntryAr.SetRange("Version No.", VersionNo);
        BETFNSalesCancEntryAr.DeleteAll();
    end;

    #endregion [Sales]

    #region [Purchase]
    internal procedure DeletePurchaseCancelEntries(DocumentType: Enum "Purchase Document Type"; DocumentNo: Code[20]; DocumentLineNo: Integer)
    var
        BETFNPurchaseCancelEntry: Record "BET FN Purchase Cancel Entry";
        BETFNFeatureKeyMgt: Codeunit "BET FN Feature Key Mig";
    begin
        if not BETFNFeatureKeyMgt.IsCancelEntryEnabled() then
            exit;

        BETFNPurchaseCancelEntry.Reset();
        BETFNPurchaseCancelEntry.SetRange("Document Type", DocumentType);
        BETFNPurchaseCancelEntry.SetRange("Document No.", DocumentNo);
        BETFNPurchaseCancelEntry.SetRange("Document Line No.", DocumentLineNo);
        if not BETFNPurchaseCancelEntry.IsEmpty() then
            BETFNPurchaseCancelEntry.DeleteAll();
    end;


    internal procedure CreatePurchaseCancelEntry(DocumentType: Enum "Purchase Document Type"; DocumentNo: Code[20]; DocumentLineNo: Integer; Quantity: Decimal; CancelReason: Code[10])
    var
        BETFNPurchaseCancelEntry: Record "BET FN Purchase Cancel Entry";
    begin
        if (Quantity = 0) or (CancelReason = '') then
            exit;

        BETFNPurchaseCancelEntry.Init();
        BETFNPurchaseCancelEntry."Document Type" := DocumentType;
        BETFNPurchaseCancelEntry."Document No." := DocumentNo;
        BETFNPurchaseCancelEntry."Document Line No." := DocumentLineNo;
        BETFNPurchaseCancelEntry."Quantity" := Quantity;
        BETFNPurchaseCancelEntry."Cancel Reason Code" := CancelReason;
        BETFNPurchaseCancelEntry."Cancel (User)" := CopyStr(UserId(), 1, MaxStrLen(BETFNPurchaseCancelEntry."Cancel (User)"));
        BETFNPurchaseCancelEntry."Cancel (Date)" := Today();
        BETFNPurchaseCancelEntry."Cancel (Time)" := Time();
        BETFNPurchaseCancelEntry.Insert();
    end;


    internal procedure ArchivePurchaseCancelEntries(DocumentType: Enum "Purchase Document Type"; DocumentNo: Code[20]; DocNoOccurrence: Integer; VersionNo: Integer)
    var
        BETFNPurchaseCancelEntry: Record "BET FN Purchase Cancel Entry";
        BETFNPurchCancEntryAr: Record "BET FN Purch. Canc. Entry Ar.";
        BETFNFeatureKeyMgt: Codeunit "BET FN Feature Key Mig";
    begin
        if not BETFNFeatureKeyMgt.IsCancelEntryEnabled() then
            exit;

        BETFNPurchaseCancelEntry.Reset();
        BETFNPurchaseCancelEntry.SetRange("Document Type", DocumentType);
        BETFNPurchaseCancelEntry.SetRange("Document No.", DocumentNo);
        if BETFNPurchaseCancelEntry.FindSet() then
            repeat
                BETFNPurchCancEntryAr.Init();
                BETFNPurchCancEntryAr.TransferFields(BETFNPurchaseCancelEntry);
                BETFNPurchCancEntryAr."Entry No." := 0;
                BETFNPurchCancEntryAr."Doc. No. Occurrence" := DocNoOccurrence;
                BETFNPurchCancEntryAr."Version No." := VersionNo;
                BETFNPurchCancEntryAr.Insert();
            until BETFNPurchaseCancelEntry.Next() = 0;
    end;

    internal procedure DeleteArchivedPurchaseCancelEntries(DocumentType: Enum "Purchase Document Type"; DocumentNo: Code[20]; DocNoOccurrence: Integer; VersionNo: Integer)
    var
        BETFNPurchCancEntryAr: Record "BET FN Purch. Canc. Entry Ar.";
    begin
        BETFNPurchCancEntryAr.SetRange("Document Type", DocumentType);
        BETFNPurchCancEntryAr.SetRange("Document No.", DocumentNo);
        BETFNPurchCancEntryAr.SetRange("Doc. No. Occurrence", DocNoOccurrence);
        BETFNPurchCancEntryAr.SetRange("Version No.", VersionNo);
        BETFNPurchCancEntryAr.DeleteAll();
    end;
    #endregion [Purchase]
}
