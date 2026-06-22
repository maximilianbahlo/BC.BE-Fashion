namespace BeTerna.Fashion.Purchase.OrderMatrix.Implementation;

using BeTerna.Fashion.Purchase.OrderMatrix.Document;
using Microsoft.Purchases.Document;

codeunit 5618899 CreateMatrixDataItemLot
{
    Access = Internal;

    #pragma warning disable LC0095
    procedure CreateMatrixDataFromPurchaseLine(PurchaseHeader: Record "Purchase Header"; PurchaseLine: Record "Purchase Line"; var TempPurchMatrixHeader: Record "Purch Matrix Header" temporary; var TempPurchMatrixLine: Record "Purch Matrix Line" temporary; var TempPurchaseOrderMatrixEntry: Record "Purchase Order Matrix Entry" temporary)
    begin
        // TODO: TJ Implement matrix data creation for Item Lot based on the purchase line.
#pragma warning disable LC0048
        Error('CreateMatrixDataFromPurchaseLine for Item Lot is not implemented.');
#pragma warning restore LC0048
    end;
    #pragma warning restore LC0095
}
