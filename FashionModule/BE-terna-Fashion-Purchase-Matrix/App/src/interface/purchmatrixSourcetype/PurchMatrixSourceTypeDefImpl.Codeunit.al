namespace BeTerna.Fashion.Purchase.OrderMatrix.Interface.PurchaseOrderMatrixSourceType;

using BeTerna.Fashion.Inventory.Lot.Document;
using BeTerna.Fashion.Purchase.OrderMatrix.Document;

codeunit 5618886 PurchMatrixSourceTypeDefImpl implements IPurchMatrixSourceType
{
    Access = Internal;

    procedure SetFilterCheckIfPurchaseOrderMatrixIsLocked(VariantRecord: Variant; var PurchOrderMatrixRecLock: Record "Purch Order Matrix Rec Lock")
    begin
        Error(DefaultImplementationOfInterfaceIPurchMatrixSourceTypeMustNotBeUsedErr);
    end;

    procedure SetFilterToDeletePurchaseOrderMatrixRecordingLock(VariantRecord: Variant; var PurchOrderMatrixRecLock: Record "Purch Order Matrix Rec Lock")
    begin
        Error(DefaultImplementationOfInterfaceIPurchMatrixSourceTypeMustNotBeUsedErr);
    end;

    procedure InitPurchaseOrderMatrixRecordingLock(VariantRecord: Variant; var PurchOrderMatrixRecLock: Record "Purch Order Matrix Rec Lock")
    begin
        Error(DefaultImplementationOfInterfaceIPurchMatrixSourceTypeMustNotBeUsedErr);
    end;

    procedure SetFilterCheckIfPurchaseOrderMatrixHeadersExist(VariantRecord: Variant; var PurchMatrixHeader: Record "Purch Matrix Header")
    begin
        Error(DefaultImplementationOfInterfaceIPurchMatrixSourceTypeMustNotBeUsedErr);
    end;

    procedure SetFilterCheckIfPurchaseOrderMatrixLinesExist(VariantRecord: Variant; var PurchMatrixLine: Record "Purch Matrix Line")
    begin
        Error(DefaultImplementationOfInterfaceIPurchMatrixSourceTypeMustNotBeUsedErr);
    end;

    procedure SetFilterCheckIfPurchaseOrderMatrixEntriesExist(VariantRecord: Variant; var PurchaseOrderMatrixEntry: Record "Purchase Order Matrix Entry")
    begin
        Error(DefaultImplementationOfInterfaceIPurchMatrixSourceTypeMustNotBeUsedErr);
    end;

    var
        DefaultImplementationOfInterfaceIPurchMatrixSourceTypeMustNotBeUsedErr: Label 'The default implementation of the interface IPurchMatrixSourceType must not be used.';

}
