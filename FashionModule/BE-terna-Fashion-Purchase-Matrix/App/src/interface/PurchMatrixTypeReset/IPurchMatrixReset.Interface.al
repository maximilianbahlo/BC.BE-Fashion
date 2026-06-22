namespace BeTerna.Fashion.Purchase.OrderMatrix.Implementation;

using Microsoft.Purchases.Document;

interface IPurchMatrixReset
{
    Access = Public;

    /// <summary>
    /// Deletes all matrix entries and purchase lines of a purchase order, this cannot be undone
    /// </summary>
    /// <param name="PurchaseHeader">the purchase order header</param>
    /// <param name="AskConfirm">if true, prompts the user for confirmation, otherwise the process starts without confirmation</param>
    procedure DeleteAllPurchMatrixData(PurchaseHeader: Record "Purchase Header"; AskConfirm: Boolean);
}