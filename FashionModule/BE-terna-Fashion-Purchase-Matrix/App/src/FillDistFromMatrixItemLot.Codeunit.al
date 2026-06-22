namespace BeTerna.Fashion.Purchase.OrderMatrix.Implementation;

using Microsoft.Purchases.Document;

codeunit 5618898 FillDistFromMatrixItemLot
{
    Access = Internal;

    #pragma warning disable LC0095
procedure CopyMatrixEntriesToItemDistribution(var PurchaseHeader: Record "Purchase Header"; var TempBETFNDistributionHdrPurch: Record "BET FN Distribution Hdr Purch" temporary)
    //var
    //    PurchOrderMatrixItemLot: Codeunit "Purch Order Matrix Item Lot";
    begin
        // TODO TJ - this procedure is still open to implement
        //PurchOrderMatrixItemLot.CopyMatrixEntriesToItemDistribution(PurchaseHeader, TempBETFNDistributionHdrPurch);
    end;
    #pragma warning restore LC0095

    procedure CreateDistributionsFromPurchaseOrder(var PurchaseHeader: Record "Purchase Header"; var TempBETFNDistributionHdrPurch: Record "BET FN Distribution Hdr Purch" temporary)
    var
        PurchaseOrderMatrixMgt: Codeunit "Purchase Order Matrix Mgt";
    begin
        PurchaseOrderMatrixMgt.CreateDistributionHeaderFromPurchaseOrder(PurchaseHeader, TempBETFNDistributionHdrPurch);
    end;

    #pragma warning disable LC0095
    procedure StoreItemDistributions(var TempBETFNDistributionHdrPurch: Record "BET FN Distribution Hdr Purch" temporary)
    begin

    end;
    #pragma warning restore LC0095
}
