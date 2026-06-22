namespace BeTerna.Fashion.Purchase.OrderMatrix.Implementation;

using BeTerna.Fashion.Purchase.OrderMatrix.Document;
using Microsoft.Purchases.Document;

codeunit 5618895 CreateMatrixDataItemSizeImpl implements ICreateMatrixData
{
    Access = Public;

    /// <summary>
    /// Creates matrix data for item sizes based on the given purchase header and line. The function populates the provided temporary records for matrix header, matrix line, and purchase order matrix entry with the relevant data extracted from the purchase line, specifically for item sizes. This allows for the generation of matrix data that can be used in scenarios where item sizes are a factor in purchase orders.
    /// </summary>
    /// <param name="PurchaseHeader">The purchase header record.</param>
    /// <param name="PurchaseLine">The purchase line record.</param>
    /// <param name="TempPurchMatrixHeader">The temporary purchase matrix header record.</param>
    /// <param name="TempPurchMatrixLine">The temporary purchase matrix line record.</param>
    /// <param name="TempPurchaseOrderMatrixEntry">The temporary purchase order matrix entry record.</param>
    procedure CreateMatrixDataFromPurchaseLine(PurchaseHeader: Record "Purchase Header"; PurchaseLine: Record "Purchase Line"; var TempPurchMatrixHeader: Record "Purch Matrix Header" temporary; var TempPurchMatrixLine: Record "Purch Matrix Line" temporary; var TempPurchaseOrderMatrixEntry: Record "Purchase Order Matrix Entry" temporary)
    var
        CreateMatrixDataItemSize: Codeunit CreateMatrixDataItemSize;
    begin
        CreateMatrixDataItemSize.CreateMatrixDataFromPurchaseLine(PurchaseHeader, PurchaseLine, TempPurchMatrixHeader, TempPurchMatrixLine, TempPurchaseOrderMatrixEntry);
    end;
}