namespace BeTerna.Fashion.Purchase.OrderMatrix.Implementation;

using Microsoft.Purchases.Document;

codeunit 5618874 FillDistFromMatrixDefImpl implements IFillDistributionFromMatrix
{
    Access = Internal;

    procedure CopyMatrixEntriesToItemDistribution(var PurchaseHeader: Record "Purchase Header"; var TempBETFNDistributionHdrPurch: Record "BET FN Distribution Hdr Purch" temporary)
    begin
        Error(DefaultImplementationOfInterfaceIFillItemDistributionFromMatrixMustNotBeUsedErr);
    end;

    procedure CreateDistributionsFromPurchaseOrder(var PurchaseHeader: Record "Purchase Header"; var TempBETFNDistributionHdrPurch: Record "BET FN Distribution Hdr Purch" temporary)
    begin
        Error(DefaultImplementationOfInterfaceIFillItemDistributionFromMatrixMustNotBeUsedErr);
    end;

    procedure StoreItemDistributions(var TempBETFNDistributionHdrPurch: Record "BET FN Distribution Hdr Purch" temporary)
    begin
        Error(DefaultImplementationOfInterfaceIFillItemDistributionFromMatrixMustNotBeUsedErr);
    end;

    var
        DefaultImplementationOfInterfaceIFillItemDistributionFromMatrixMustNotBeUsedErr: Label 'The default implementation of the interface IFillItemDistributionFromMatrix must not be used.';

}