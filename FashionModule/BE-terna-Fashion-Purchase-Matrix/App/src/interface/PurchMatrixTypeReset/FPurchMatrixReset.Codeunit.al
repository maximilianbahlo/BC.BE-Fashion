namespace BeTerna.Fashion.Purchase.OrderMatrix.Implementation;

using BeTerna.Fashion.Purchase.OrderMatrix.Setup;
using BeTerna.Fashion.Purchase.OrderMatrix.Utility;
using Microsoft.Purchases.Document;

codeunit 5618873 FPurchMatrixReset
{
    Access = Public;
    Permissions =
        tabledata "Purchase Order Matrix Setup" = R;

    trigger OnRun()
    begin
    end;

    /// <summary>
    /// Deletes all purchase matrix data for the given purchase header. This function is responsible for clearing out any existing purchase matrix data associated with the specified purchase header, which may be necessary when resetting the purchase matrix or when making significant changes to the purchase order that require a fresh start with the matrix data. The function also takes a boolean parameter to determine whether to ask for user confirmation before performing the deletion, ensuring that users are aware of the action being taken and can prevent accidental data loss.
    /// </summary>
    /// <param name="PurchaseHeader">The purchase header record containing information about the purchase order.</param>
    /// <param name="AskConfirm">A boolean value indicating whether to ask for user confirmation before deleting the purchase matrix data.</param>
    procedure DeleteAllPurchMatrixData(PurchaseHeader: Record "Purchase Header"; AskConfirm: Boolean)
    begin
        this.GetInterfaceImplementation().DeleteAllPurchMatrixData(PurchaseHeader, AskConfirm);
    end;

    local procedure GetInterfaceImplementation(): Interface IPurchMatrixReset
    var
        PurchaseOrderMatrixSetup: Record "Purchase Order Matrix Setup";
        POMErrorHelper: Codeunit "POM Error Helper";
    begin
        PurchaseOrderMatrixSetup.SetLoadFields("Purch. Order Matrix Reset Type");
        if not PurchaseOrderMatrixSetup.Get() then
            POMErrorHelper.ThrowSetupNotFoundError();
        exit(PurchaseOrderMatrixSetup."Purch. Order Matrix Reset Type");
    end;
}