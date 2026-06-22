namespace BeTerna.Fashion.Purchase.OrderMatrix.Interface.PurchaseOrderMatrixSourceType;

using BeTerna.Fashion.Inventory.Lot.Document;
using BeTerna.Fashion.Purchase.OrderMatrix.Document;
using Microsoft.Purchases.Document;
using Microsoft.Utilities;

codeunit 5618882 T38PurchMatrixSourceType implements IPurchMatrixSourceType
{
    Access = Internal;

    internal procedure SetFilterCheckIfPurchaseOrderMatrixIsLocked(VariantRecord: Variant; var PurchOrderMatrixRecLock: Record "Purch Order Matrix Rec Lock")
    var
        PurchaseHeader: Record "Purchase Header";
    begin
        if not VariantRecord.IsRecord() then
            exit;

        PurchaseHeader := VariantRecord;

        PurchOrderMatrixRecLock.Reset();
        PurchOrderMatrixRecLock.SetCurrentKey("Source No.", "Source Type");
        PurchOrderMatrixRecLock.SetRange("Source Type", PurchaseHeader."Document Type");
        PurchOrderMatrixRecLock.SetRange("Source No.", PurchaseHeader."No.");
    end;

    internal procedure SetFilterToDeletePurchaseOrderMatrixRecordingLock(VariantRecord: Variant; var PurchOrderMatrixRecLock: Record "Purch Order Matrix Rec Lock")
    var
        PurchaseHeader: Record "Purchase Header";
    begin
        if not VariantRecord.IsRecord() then
            exit;

        PurchaseHeader := VariantRecord;

        PurchOrderMatrixRecLock.Reset();
        PurchOrderMatrixRecLock.SetCurrentKey("Source No.", "Source Type");
        PurchOrderMatrixRecLock.SetRange("Source Type", PurchaseHeader."Document Type");
        PurchOrderMatrixRecLock.SetRange("Source No.", PurchaseHeader."No.");
    end;

    internal procedure InitPurchaseOrderMatrixRecordingLock(VariantRecord: Variant; var PurchOrderMatrixRecLock: Record "Purch Order Matrix Rec Lock")
    var
        PurchaseHeader: Record "Purchase Header";
        BETFNHelpersGeneral: Codeunit "BET FN Helpers General";
        FindRecordManagement: Codeunit "Find Record Management";
    begin
        if not VariantRecord.IsRecord() then
            exit;

        PurchaseHeader := VariantRecord;

        PurchOrderMatrixRecLock.Init();
        PurchOrderMatrixRecLock.Validate("Entry No.", FindRecordManagement.GetLastEntryIntFieldValue(PurchOrderMatrixRecLock, PurchOrderMatrixRecLock.FieldNo("Entry No.")) + 1);
        PurchOrderMatrixRecLock.Validate("User ID", BETFNHelpersGeneral.ReturnUserId());
        PurchOrderMatrixRecLock.Validate("Date/Time", CurrentDateTime());
        PurchOrderMatrixRecLock.Validate("Source Type", PurchaseHeader."Document Type");
        PurchOrderMatrixRecLock.Validate("Source No.", PurchaseHeader."No.");
    end;

    procedure SetFilterCheckIfPurchaseOrderMatrixHeadersExist(VariantRecord: Variant; var PurchMatrixHeader: Record "Purch Matrix Header")
    var
        PurchaseHeader: Record "Purchase Header";
    begin
        if not VariantRecord.IsRecord() then
            exit;

        PurchaseHeader := VariantRecord;

        PurchMatrixHeader.Reset();
        PurchMatrixHeader.SetCurrentKey("Source No.", "Source Type");
        PurchMatrixHeader.SetRange("Source Type", PurchaseHeader."Document Type");
        PurchMatrixHeader.SetRange("Source No.", PurchaseHeader."No.");
    end;

    procedure SetFilterCheckIfPurchaseOrderMatrixLinesExist(VariantRecord: Variant; var PurchMatrixLine: Record "Purch Matrix Line")
    var
        PurchaseHeader: Record "Purchase Header";
    begin
        if not VariantRecord.IsRecord() then
            exit;

        PurchaseHeader := VariantRecord;

        PurchMatrixLine.Reset();
        PurchMatrixLine.SetCurrentKey("Source No.", "Source Type");
        PurchMatrixLine.SetRange("Source Type", PurchaseHeader."Document Type");
        PurchMatrixLine.SetRange("Source No.", PurchaseHeader."No.");
    end;

    procedure SetFilterCheckIfPurchaseOrderMatrixEntriesExist(VariantRecord: Variant; var PurchaseOrderMatrixEntry: Record "Purchase Order Matrix Entry")
    var
        PurchaseHeader: Record "Purchase Header";
    begin
        if not VariantRecord.IsRecord() then
            exit;

        PurchaseHeader := VariantRecord;

        PurchaseOrderMatrixEntry.Reset();
        PurchaseOrderMatrixEntry.SetCurrentKey("Source No.", "Source Type");
        PurchaseOrderMatrixEntry.SetRange("Source Type", PurchaseHeader."Document Type");
        PurchaseOrderMatrixEntry.SetRange("Source No.", PurchaseHeader."No.");
    end;
}
