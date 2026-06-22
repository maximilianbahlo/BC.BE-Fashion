namespace BeTerna.Fashion.Purchase.OrderMatrix.Implementation;

using BeTerna.Fashion.Purchase.OrderMatrix.Document;
using BeTerna.Fashion.Purchase.OrderMatrix.Utility;
using Microsoft.Inventory.Item;
using Microsoft.Inventory.Location;
using Microsoft.Purchases.Document;
using System.Utilities;


codeunit 5618897 CreateMatrixDataItemSize
{
    Access = Internal;
    Permissions =
        tabledata Location = R;
    procedure CreateMatrixDataFromPurchaseLine(PurchaseHeader: Record "Purchase Header"; PurchaseLine: Record "Purchase Line"; var TempPurchMatrixHeader: Record "Purch Matrix Header" temporary; var TempPurchMatrixLine: Record "Purch Matrix Line" temporary; var TempPurchaseOrderMatrixEntry: Record "Purchase Order Matrix Entry" temporary)
    var
        TempLocation: Record Location temporary;
        TempDate: Record Date temporary;
        TempItemVariant: Record "Item Variant" temporary;
        Location: Record Location;
        PurchaseOrderMatrixMgt: Codeunit "Purchase Order Matrix Mgt";
        PurchOrderMatrixItemSize: Codeunit "Purch Order Matrix Item Size";
        POMErrorHelper: Codeunit "POM Error Helper";
    begin
        PurchaseHeader.TestField("Document Type");
        PurchaseHeader.TestField("No.");
        PurchaseHeader.TestField("BET FN Matrix Recording Type");
        PurchaseHeader.TestField("BET FN Distribution Direction", PurchaseHeader."BET FN Distribution Direction"::"Top Down");
        PurchaseHeader.TestField("Location Code");

        PurchaseLine.TestField("Document Type", PurchaseLine."Document Type"::Order);
        PurchaseLine.TestField("Document No.");
        PurchaseLine.TestField(Type, PurchaseLine.Type::Item);
        PurchaseLine.TestField("No.");
        PurchaseLine.TestField(Quantity);
        PurchaseLine.TestField("Location Code");
        PurchaseLine.TestField("Variant Code");

        TempPurchMatrixHeader.Reset();
        TempPurchMatrixHeader.SetRange("Source Type", PurchaseLine."Document Type");
        TempPurchMatrixHeader.SetRange("Source No.", PurchaseLine."Document No.");
        TempPurchMatrixHeader.SetRange("Item No.", PurchaseLine."No.");

        if TempPurchMatrixHeader.IsEmpty() then begin
            TempPurchMatrixHeader.Reset();
            PurchaseOrderMatrixMgt.CreateMatrixHeaders(PurchaseHeader, PurchaseLine, TempPurchMatrixHeader);

            TempPurchMatrixHeader.Reset();
            TempPurchMatrixHeader.SetRange("Source Type", PurchaseLine."Document Type");
            TempPurchMatrixHeader.SetRange("Source No.", PurchaseLine."Document No.");
            TempPurchMatrixHeader.SetRange("Item No.", PurchaseLine."No.");
            if not TempPurchMatrixHeader.Find('-') then
                POMErrorHelper.ThrowPurchMatrixHeaderNotLoadedError();

            Clear(TempDate);
            TempDate."Period Start" := PurchaseHeader."Expected Receipt Date";
            TempDate.Insert(false);

            Clear(TempLocation);
            if not Location.Get(PurchaseHeader."Location Code") then
                POMErrorHelper.ThrowItemNotFoundError(PurchaseHeader."Location Code");
            TempLocation := Location;
            TempLocation.Insert(false);

            repeat
                PurchOrderMatrixItemSize.GetItemVariants(TempPurchMatrixHeader, TempItemVariant);
                PurchOrderMatrixItemSize.GenerateMatrixLines(TempPurchMatrixHeader, TempDate, TempLocation, TempPurchMatrixLine, TempItemVariant);
            until TempPurchMatrixHeader.Next() = 0;
        end;

        TempPurchMatrixHeader.Reset();
        TempPurchMatrixHeader.SetRange("Source Type", PurchaseLine."Document Type");
        TempPurchMatrixHeader.SetRange("Source No.", PurchaseLine."Document No.");
        TempPurchMatrixHeader.SetRange("Item No.", PurchaseLine."No.");
        TempPurchMatrixHeader.SetRange(Colour, PurchaseLine."BET FN Colour");
        if not TempPurchMatrixHeader.FindFirst() then
            POMErrorHelper.ThrowPurchMatrixHeaderNotLoadedError();

        TempPurchMatrixLine.Reset();
        TempPurchMatrixLine.SetRange("Source Type", PurchaseLine."Document Type");
        TempPurchMatrixLine.SetRange("Source No.", PurchaseLine."Document No.");
        TempPurchMatrixLine.SetRange("Item No.", PurchaseLine."No.");
        TempPurchMatrixLine.SetRange(Colour, PurchaseLine."BET FN Colour");

        if TempPurchMatrixHeader."Matrix Recording Type" = TempPurchMatrixHeader."Matrix Recording Type"::"Size Run Vertical" then
            TempPurchMatrixLine.SetRange("Size Run", PurchaseLine."BET FN Size Run");

        if not TempPurchMatrixLine.FindFirst() then
            POMErrorHelper.ThrowPurchMatrixLocationLineNotFoundError(PurchaseLine."BET FN Colour", PurchaseLine."BET FN Size Run", PurchaseLine."Expected Receipt Date");

        PurchOrderMatrixItemSize.SaveValueFromMatrix(TempPurchMatrixHeader, TempPurchMatrixLine, PurchaseLine."Variant Code", PurchaseLine.Quantity, TempPurchaseOrderMatrixEntry, false);

        TempPurchMatrixHeader.Reset();
        TempPurchMatrixLine.Reset();
        TempPurchaseOrderMatrixEntry.Reset();
    end;
}