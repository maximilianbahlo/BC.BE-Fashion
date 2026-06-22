namespace BeTerna.Fashion.Purchase.OrderMatrix.Implementation;

using BeTerna.Fashion.Purchase.OrderMatrix.Document;
using Microsoft.Purchases.Document;

interface ICreateMatrixData
{
    Access = Public;

    /// <summary>
    /// Create matrix data out of a purchase line. The procedure is called for each item line of a purchase order and must fill the temporary records passed as parameters.
    /// </summary>
    /// <param name="PurchaseHeader">the purchase header</param>
    /// <param name="PurchaseLine">the purchase line</param>
    /// <param name="TempPurchMatrixHeader">the matrix header data</param>
    /// <param name="TempPurchMatrixLine">the matrix line data</param>
    /// <param name="TempPurchaseOrderMatrixEntry">the matrix entry data</param>
    procedure CreateMatrixDataFromPurchaseLine(PurchaseHeader: Record "Purchase Header"; PurchaseLine: Record "Purchase Line"; var TempPurchMatrixHeader: Record "Purch Matrix Header" temporary; var TempPurchMatrixLine: Record "Purch Matrix Line" temporary; var TempPurchaseOrderMatrixEntry: Record "Purchase Order Matrix Entry" temporary);
}