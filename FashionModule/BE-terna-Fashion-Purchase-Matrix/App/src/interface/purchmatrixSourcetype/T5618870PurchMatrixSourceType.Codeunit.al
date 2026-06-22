namespace BeTerna.Fashion.Purchase.OrderMatrix.Interface.PurchaseOrderMatrixSourceType;

using BeTerna.Fashion.Inventory.Lot.Document;
using BeTerna.Fashion.Purchase.OrderMatrix.Document;
using Microsoft.Utilities;

codeunit 5618890 T5618870PurchMatrixSourceType implements IPurchMatrixSourceType
{
    Access = Internal;

    internal procedure SetFilterCheckIfPurchaseOrderMatrixIsLocked(VariantRecord: Variant; var PurchOrderMatrixRecLock: Record "Purch Order Matrix Rec Lock")
    var
        PurchMatrixLine: Record "Purch Matrix Line";
    begin
        if not VariantRecord.IsRecord() then
            exit;

        PurchMatrixLine := VariantRecord;

        PurchOrderMatrixRecLock.Reset();
        PurchOrderMatrixRecLock.SetCurrentKey("Source No.", "Source Type");
        PurchOrderMatrixRecLock.SetRange("Source Type", PurchMatrixLine."Source Type");
        PurchOrderMatrixRecLock.SetRange("Source No.", PurchMatrixLine."Source No.");
    end;

    internal procedure SetFilterToDeletePurchaseOrderMatrixRecordingLock(VariantRecord: Variant; var PurchOrderMatrixRecLock: Record "Purch Order Matrix Rec Lock")
    var
        PurchMatrixLine: Record "Purch Matrix Line";
    begin
        if not VariantRecord.IsRecord() then
            exit;

        PurchMatrixLine := VariantRecord;

        PurchOrderMatrixRecLock.Reset();
        PurchOrderMatrixRecLock.SetCurrentKey("Source No.", "Source Type");
        PurchOrderMatrixRecLock.SetRange("Source Type", PurchMatrixLine."Source Type");
        PurchOrderMatrixRecLock.SetRange("Source No.", PurchMatrixLine."Source No.");
    end;

    internal procedure InitPurchaseOrderMatrixRecordingLock(VariantRecord: Variant; var PurchOrderMatrixRecLock: Record "Purch Order Matrix Rec Lock")
    var
        PurchMatrixLine: Record "Purch Matrix Line";
        BETFNHelpersGeneral: Codeunit "BET FN Helpers General";
        FindRecordManagement: Codeunit "Find Record Management";
    begin
        if not VariantRecord.IsRecord() then
            exit;

        PurchMatrixLine := VariantRecord;

        PurchOrderMatrixRecLock.Init();
        PurchOrderMatrixRecLock.Validate("Entry No.", FindRecordManagement.GetLastEntryIntFieldValue(PurchOrderMatrixRecLock, PurchOrderMatrixRecLock.FieldNo("Entry No.")) + 1);
        PurchOrderMatrixRecLock.Validate("User ID", BETFNHelpersGeneral.ReturnUserId());
        PurchOrderMatrixRecLock.Validate("Date/Time", CurrentDateTime());
        PurchOrderMatrixRecLock.Validate("Source Type", PurchMatrixLine."Source Type");
        PurchOrderMatrixRecLock.Validate("Source No.", PurchMatrixLine."Source No.");
    end;

    procedure SetFilterCheckIfPurchaseOrderMatrixHeadersExist(VariantRecord: Variant; var PurchMatrixHeader: Record "Purch Matrix Header")
    var
        PurchMatrixLine: Record "Purch Matrix Line";
    begin
        if not VariantRecord.IsRecord() then
            exit;

        PurchMatrixLine := VariantRecord;

        PurchMatrixHeader.Reset();
        PurchMatrixHeader.SetCurrentKey("Source No.", "Source Type");
        PurchMatrixHeader.SetRange("Source Type", PurchMatrixLine."Source Type");
        PurchMatrixHeader.SetRange("Source No.", PurchMatrixLine."Source No.");
    end;

    procedure SetFilterCheckIfPurchaseOrderMatrixLinesExist(VariantRecord: Variant; var PurchMatrixLine: Record "Purch Matrix Line")
    var
        PurchMatrixLine2: Record "Purch Matrix Line";
    begin
        if not VariantRecord.IsRecord() then
            exit;

        PurchMatrixLine2 := VariantRecord;

        PurchMatrixLine.Reset();
        PurchMatrixLine.SetCurrentKey("Source No.", "Source Type");
        PurchMatrixLine.SetRange("Source Type", PurchMatrixLine2."Source Type");
        PurchMatrixLine.SetRange("Source No.", PurchMatrixLine2."Source No.");
    end;

    procedure SetFilterCheckIfPurchaseOrderMatrixEntriesExist(VariantRecord: Variant; var PurchaseOrderMatrixEntry: Record "Purchase Order Matrix Entry")
    var
        PurchMatrixLine: Record "Purch Matrix Line";
    begin
        if not VariantRecord.IsRecord() then
            exit;

        PurchMatrixLine := VariantRecord;

        PurchaseOrderMatrixEntry.Reset();
        PurchaseOrderMatrixEntry.SetCurrentKey("Source No.", "Source Type");
        PurchaseOrderMatrixEntry.SetRange("Source Type", PurchMatrixLine."Source Type");
        PurchaseOrderMatrixEntry.SetRange("Source No.", PurchMatrixLine."Source No.");
    end;
}
