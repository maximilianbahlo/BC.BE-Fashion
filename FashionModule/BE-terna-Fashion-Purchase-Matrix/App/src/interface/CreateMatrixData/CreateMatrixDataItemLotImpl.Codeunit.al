namespace BeTerna.Fashion.Purchase.OrderMatrix.Implementation;

using BeTerna.Fashion.Purchase.OrderMatrix.Document;
using Microsoft.Purchases.Document;

codeunit 5618896 CreateMatrixDataItemLotImpl implements ICreateMatrixData
{
    Access = Internal;

    procedure CreateMatrixDataFromPurchaseLine(PurchaseHeader: Record "Purchase Header"; PurchaseLine: Record "Purchase Line"; var TempPurchMatrixHeader: Record "Purch Matrix Header" temporary; var TempPurchMatrixLine: Record "Purch Matrix Line" temporary; var TempPurchaseOrderMatrixEntry: Record "Purchase Order Matrix Entry" temporary)
    var
        CreateMatrixDataItemLot: Codeunit CreateMatrixDataItemLot;
    begin
        CreateMatrixDataItemLot.CreateMatrixDataFromPurchaseLine(PurchaseHeader, PurchaseLine, TempPurchMatrixHeader, TempPurchMatrixLine, TempPurchaseOrderMatrixEntry);
    end;
}