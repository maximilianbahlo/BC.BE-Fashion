namespace BeTerna.Fashion.Purchase.OrderMatrix.Interface.PurchaseOrderMatrixSourceType;

using BeTerna.Fashion.Inventory.Lot.Document;
using BeTerna.Fashion.Purchase.OrderMatrix.Document;
using Microsoft.Utilities;

codeunit 5618889 T5618869PurchMatrixSourceType implements IPurchMatrixSourceType
{
    Access = Internal;

    internal procedure SetFilterCheckIfPurchaseOrderMatrixIsLocked(VariantRecord: Variant; var PurchOrderMatrixRecLock: Record "Purch Order Matrix Rec Lock")
    var
        PurchMatrixHeader: Record "Purch Matrix Header";
    begin
        if not VariantRecord.IsRecord() then
            exit;

        PurchMatrixHeader := VariantRecord;

        PurchOrderMatrixRecLock.Reset();
        PurchOrderMatrixRecLock.SetCurrentKey("Source No.", "Source Type");
        PurchOrderMatrixRecLock.SetRange("Source Type", PurchMatrixHeader."Source Type");
        PurchOrderMatrixRecLock.SetRange("Source No.", PurchMatrixHeader."Source No.");
    end;

    internal procedure SetFilterToDeletePurchaseOrderMatrixRecordingLock(VariantRecord: Variant; var PurchOrderMatrixRecLock: Record "Purch Order Matrix Rec Lock")
    var
        PurchMatrixHeader: Record "Purch Matrix Header";
    begin
        if not VariantRecord.IsRecord() then
            exit;

        PurchMatrixHeader := VariantRecord;

        PurchOrderMatrixRecLock.Reset();
        PurchOrderMatrixRecLock.SetCurrentKey("Source No.", "Source Type");
        PurchOrderMatrixRecLock.SetRange("Source Type", PurchMatrixHeader."Source Type");
        PurchOrderMatrixRecLock.SetRange("Source No.", PurchMatrixHeader."Source No.");
    end;

    internal procedure InitPurchaseOrderMatrixRecordingLock(VariantRecord: Variant; var PurchOrderMatrixRecLock: Record "Purch Order Matrix Rec Lock")
    var
        PurchMatrixHeader: Record "Purch Matrix Header";
        BETFNHelpersGeneral: Codeunit "BET FN Helpers General";
        FindRecordManagement: Codeunit "Find Record Management";
    begin
        if not VariantRecord.IsRecord() then
            exit;

        PurchMatrixHeader := VariantRecord;

        PurchOrderMatrixRecLock.Init();
        PurchOrderMatrixRecLock.Validate("Entry No.", FindRecordManagement.GetLastEntryIntFieldValue(PurchOrderMatrixRecLock, PurchOrderMatrixRecLock.FieldNo("Entry No.")) + 1);
        PurchOrderMatrixRecLock.Validate("User ID", BETFNHelpersGeneral.ReturnUserId());
        PurchOrderMatrixRecLock.Validate("Date/Time", CurrentDateTime());
        PurchOrderMatrixRecLock.Validate("Source Type", PurchMatrixHeader."Source Type");
        PurchOrderMatrixRecLock.Validate("Source No.", PurchMatrixHeader."Source No.");
    end;

    procedure SetFilterCheckIfPurchaseOrderMatrixHeadersExist(VariantRecord: Variant; var PurchMatrixHeader: Record "Purch Matrix Header")
    var
        PurchMatrixHeader2: Record "Purch Matrix Header";
    begin
        if not VariantRecord.IsRecord() then
            exit;

        PurchMatrixHeader2 := VariantRecord;

        PurchMatrixHeader.Reset();
        PurchMatrixHeader.SetCurrentKey("Source No.", "Source Type");
        PurchMatrixHeader.SetRange("Source Type", PurchMatrixHeader2."Source Type");
        PurchMatrixHeader.SetRange("Source No.", PurchMatrixHeader2."Source No.");
    end;

    procedure SetFilterCheckIfPurchaseOrderMatrixLinesExist(VariantRecord: Variant; var PurchMatrixLine: Record "Purch Matrix Line")
    var
        PurchMatrixHeader: Record "Purch Matrix Header";
    begin
        if not VariantRecord.IsRecord() then
            exit;

        PurchMatrixHeader := VariantRecord;

        PurchMatrixLine.Reset();
        PurchMatrixLine.SetCurrentKey("Source No.", "Source Type");
        PurchMatrixLine.SetRange("Source Type", PurchMatrixHeader."Source Type");
        PurchMatrixLine.SetRange("Source No.", PurchMatrixHeader."Source No.");
    end;

    procedure SetFilterCheckIfPurchaseOrderMatrixEntriesExist(VariantRecord: Variant; var PurchaseOrderMatrixEntry: Record "Purchase Order Matrix Entry")
    var
        PurchMatrixHeader: Record "Purch Matrix Header";
    begin
        if not VariantRecord.IsRecord() then
            exit;

        PurchMatrixHeader := VariantRecord;

        PurchaseOrderMatrixEntry.Reset();
        PurchaseOrderMatrixEntry.SetCurrentKey("Source No.", "Source Type");
        PurchaseOrderMatrixEntry.SetRange("Source Type", PurchMatrixHeader."Source Type");
        PurchaseOrderMatrixEntry.SetRange("Source No.", PurchMatrixHeader."Source No.");
    end;
}
