namespace BeTerna.Fashion.Purchase.OrderMatrix.Interface.PurchaseOrderMatrixSourceType;

using BeTerna.Fashion.Inventory.Lot.Document;
using BeTerna.Fashion.Purchase.OrderMatrix.Document;

codeunit 5618885 FPurchMatrixSourceType
{
    Access = Public;

    /// <summary>
    /// Sets the filter on the "Purch Order Matrix Rec Lock" table to check if the purchase order matrix is locked for the given variant record. This function is used to determine if any operations can be performed on the purchase order matrix based on its lock status. The variant record typically contains information that identifies the specific context (such as a purchase order or item) for which the lock status is being checked.
    /// </summary>
    /// <param name="PurchMatrixSourceType">The source type of the purchase matrix.</param>
    /// <param name="VariantRecord">The variant record containing information to identify the context for the lock check.</param>
    /// <param name="PurchOrderMatrixRecLock">The purchase order matrix record lock to be checked.</param>
    procedure SetFilterCheckIfPurchaseOrderMatrixIsLocked(PurchMatrixSourceType: Enum "Purch Matrix Source Type"; VariantRecord: Variant; var PurchOrderMatrixRecLock: Record "Purch Order Matrix Rec Lock")
    begin
        GetInterfaceImplementation(PurchMatrixSourceType).SetFilterCheckIfPurchaseOrderMatrixIsLocked(VariantRecord, PurchOrderMatrixRecLock);
    end;

    /// <summary>
    /// Sets the filter on the "Purch Order Matrix Rec Lock" table to delete the lock for the given variant record. This function is used to remove the lock on the purchase order matrix, allowing operations to be performed on it. The variant record typically contains information that identifies the specific context (such as a purchase order or item) for which the lock should be removed.
    /// </summary>
    /// <param name="PurchMatrixSourceType">The source type of the purchase matrix.</param>
    /// <param name="VariantRecord">The variant record containing information to identify the context for the lock deletion.</param>
    /// <param name="PurchOrderMatrixRecLock">The purchase order matrix record lock to be deleted.</param>
    procedure SetFilterToDeletePurchaseOrderMatrixRecordingLock(PurchMatrixSourceType: Enum "Purch Matrix Source Type"; VariantRecord: Variant; var PurchOrderMatrixRecLock: Record "Purch Order Matrix Rec Lock")
    begin
        GetInterfaceImplementation(PurchMatrixSourceType).SetFilterToDeletePurchaseOrderMatrixRecordingLock(VariantRecord, PurchOrderMatrixRecLock);
    end;

    /// <summary>
    /// Initializes a new lock record in the "Purch Order Matrix Rec Lock" table for the given variant record. This function is used to create a lock on the purchase order matrix, preventing operations from being performed on it. The variant record typically contains information that identifies the specific context (such as a purchase order or item) for which the lock should be created.
    /// </summary>
    /// <param name="PurchMatrixSourceType">The source type of the purchase matrix.</param>
    /// <param name="VariantRecord">The variant record containing information to identify the context for the lock creation.</param>
    /// <param name="PurchOrderMatrixRecLock">The purchase order matrix record lock to be initialized.</param>
    procedure InitPurchaseOrderMatrixRecordingLock(PurchMatrixSourceType: Enum "Purch Matrix Source Type"; VariantRecord: Variant; var PurchOrderMatrixRecLock: Record "Purch Order Matrix Rec Lock")
    begin
        GetInterfaceImplementation(PurchMatrixSourceType).InitPurchaseOrderMatrixRecordingLock(VariantRecord, PurchOrderMatrixRecLock);
    end;

    /// <summary>
    /// Sets the filter on the "Purch Matrix Header" table to check if purchase order matrix headers exist for the given variant record. This function is used to determine if there are any existing headers in the purchase order matrix that match the criteria defined in the variant record. The presence of headers can indicate that there are existing records in the purchase order matrix that may need to be considered before performing certain operations.
    /// </summary>
    /// <param name="PurchMatrixSourceType">The source type of the purchase matrix.</param>
    /// <param name="VariantRecord">The variant record containing information to identify the context for the header check.</param>
    /// <param name="PurchMatrixHeader">The purchase matrix header record to be filtered.</param>
    procedure SetFilterCheckIfPurchMatrixHeadersExist(PurchMatrixSourceType: Enum "Purch Matrix Source Type"; VariantRecord: Variant; var PurchMatrixHeader: Record "Purch Matrix Header")
    begin
        GetInterfaceImplementation(PurchMatrixSourceType).SetFilterCheckIfPurchaseOrderMatrixHeadersExist(VariantRecord, PurchMatrixHeader);
    end;

    /// <summary>
    /// Sets the filter on the "Purch Matrix Line" table to check if purchase order matrix lines exist for the given variant record. This function is used to determine if there are any existing lines in the purchase order matrix that match the criteria defined in the variant record. The presence of lines can indicate that there are existing records in the purchase order matrix that may need to be considered before performing certain operations.
    /// </summary>
    /// <param name="PurchMatrixSourceType">The source type of the purchase matrix.</param>
    /// <param name="VariantRecord">The variant record containing information to identify the context for the line check.</param>
    /// <param name="PurchMatrixLine">The purchase matrix line record to be filtered.</param>
    procedure SetFilterCheckIfPurchMatrixLinesExist(PurchMatrixSourceType: Enum "Purch Matrix Source Type"; VariantRecord: Variant; var PurchMatrixLine: Record "Purch Matrix Line")
    begin
        GetInterfaceImplementation(PurchMatrixSourceType).SetFilterCheckIfPurchaseOrderMatrixLinesExist(VariantRecord, PurchMatrixLine);
    end;

    /// <summary>
    /// Sets the filter on the "Purchase Order Matrix Entry" table to check if purchase order matrix entries exist for the given variant record. This function is used to determine if there are any existing entries in the purchase order matrix that match the criteria defined in the variant record. The presence of entries can indicate that there are existing records in the purchase order matrix that may need to be considered before performing certain operations.
    /// </summary>
    /// <param name="PurchMatrixSourceType">The source type of the purchase matrix.</param>
    /// <param name="VariantRecord">The variant record containing information to identify the context for the entry check.</param>
    /// <param name="PurchaseOrderMatrixEntry">The purchase order matrix entry record to be filtered.</param>
    procedure SetFilterCheckIfPurchMatrixEntriesExist(PurchMatrixSourceType: Enum "Purch Matrix Source Type"; VariantRecord: Variant; var PurchaseOrderMatrixEntry: Record "Purchase Order Matrix Entry")
    begin
        GetInterfaceImplementation(PurchMatrixSourceType).SetFilterCheckIfPurchaseOrderMatrixEntriesExist(VariantRecord, PurchaseOrderMatrixEntry);
    end;

    local procedure GetInterfaceImplementation(PurchMatrixSourceType: Enum "Purch Matrix Source Type"): Interface IPurchMatrixSourceType
    begin
        exit(PurchMatrixSourceType);
    end;
}
