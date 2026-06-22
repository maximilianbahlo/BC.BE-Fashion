namespace BeTerna.Fashion.Purchase.OrderMatrix.Implementation;

using BeTerna.Fashion.Purchase.OrderMatrix.Document;
using Microsoft.Purchases.Document;

codeunit 5618894 CreateMatrixDataDefaultImpl implements ICreateMatrixData
{
    Access = Internal;

    procedure CreateMatrixDataFromPurchaseLine(PurchaseHeader: Record "Purchase Header"; PurchaseLine: Record "Purchase Line"; var TempPurchMatrixHeader: Record "Purch Matrix Header" temporary; var TempPurchMatrixLine: Record "Purch Matrix Line" temporary; var TempPurchaseOrderMatrixEntry: Record "Purchase Order Matrix Entry" temporary)
    begin
        Error(TheDefaultImplementationMustNotBeUsedErr);
    end;

    var
        TheDefaultImplementationMustNotBeUsedErr: Label 'The default implementation of ICreateMatrixData must not be used. Please implement your own version of the ICreateMatrixData interface.';
}