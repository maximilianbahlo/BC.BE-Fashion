namespace BeTerna.Fashion.Purchase.OrderMatrix.Implementation;

using BeTerna.Fashion.Purchase.OrderMatrix.Utility;
using Microsoft.Purchases.Document;

codeunit 5618877 FillDistFromMatrixItemSize
{
    Access = Internal;
    Permissions =
        tabledata "BET FN Distribution Hdr Purch" = R,
        tabledata "Purchase Header" = R;

    procedure CopyMatrixEntriesToItemDistribution(var PurchaseHeader: Record "Purchase Header"; var TempBETFNDistributionHdrPurch: Record "BET FN Distribution Hdr Purch" temporary)
    var
        PurchOrderMatrixItemSize: Codeunit "Purch Order Matrix Item Size";
    begin
        PurchOrderMatrixItemSize.CopyMatrixEntriesToItemDistribution(PurchaseHeader, TempBETFNDistributionHdrPurch);
    end;

    procedure CreateDistributionsFromPurchaseOrder(var PurchaseHeader: Record "Purchase Header"; var TempBETFNDistributionHdrPurch: Record "BET FN Distribution Hdr Purch" temporary)
    var
        PurchaseOrderMatrixMgt: Codeunit "Purchase Order Matrix Mgt";
    begin
        PurchaseOrderMatrixMgt.CreateDistributionHeaderFromPurchaseOrder(PurchaseHeader, TempBETFNDistributionHdrPurch);
    end;

    procedure StoreItemDistributions(var TempBETFNDistributionHdrPurch: Record "BET FN Distribution Hdr Purch" temporary)
    var
        BETFNDistributionHdrPurch: Record "BET FN Distribution Hdr Purch";
        PurchaseHeader: Record "Purchase Header";
        PurchaseOrderMatrixMgt: Codeunit "Purchase Order Matrix Mgt";
        ReleasePurchaseDocument: Codeunit "Release Purchase Document";
        POMErrorHelper: Codeunit "POM Error Helper";
        OrdersToRelease: List of [Code[20]];
        OrderNo: Code[20];
    begin
        Clear(OrdersToRelease);

        TempBETFNDistributionHdrPurch.Reset();

        if not TempBETFNDistributionHdrPurch.Find('-') then
            exit;

        repeat
            BETFNDistributionHdrPurch.ReadIsolation := IsolationLevel::UpdLock;
            if not BETFNDistributionHdrPurch.Get(TempBETFNDistributionHdrPurch."Allocation Type", TempBETFNDistributionHdrPurch."No.") then
                POMErrorHelper.ThrowDistributionHdrPurchNotFoundError(TempBETFNDistributionHdrPurch."Allocation Type", TempBETFNDistributionHdrPurch."No.");

            PurchaseOrderMatrixMgt.StorePurchaseDistribution(BETFNDistributionHdrPurch, OrdersToRelease);
        until TempBETFNDistributionHdrPurch.Next() = 0;

        // release purchase orders
        foreach OrderNo in OrdersToRelease do begin
            PurchaseHeader.ReadIsolation := IsolationLevel::UpdLock;
            if not PurchaseHeader.Get(PurchaseHeader."Document Type"::Order, OrderNo) then
                POMErrorHelper.ThrowPurchaseHeaderNotFoundError(PurchaseHeader."Document Type"::Order, OrderNo);

            Clear(ReleasePurchaseDocument);
            ReleasePurchaseDocument.Run(PurchaseHeader);
        end;
    end;
}