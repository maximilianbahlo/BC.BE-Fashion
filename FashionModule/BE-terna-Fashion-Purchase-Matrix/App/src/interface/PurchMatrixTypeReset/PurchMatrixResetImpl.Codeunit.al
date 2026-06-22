namespace BeTerna.Fashion.Purchase.OrderMatrix.Implementation;

using BeTerna.Fashion.Purchase.OrderMatrix.Document;
using BeTerna.Fashion.Purchase.OrderMatrix.Interface.PurchaseOrderMatrixSourceType;
using Microsoft.Purchases.Document;
using System.Utilities;

codeunit 5618872 PurchMatrixResetImpl implements IPurchMatrixReset
{
    Access = Internal;
    Permissions =
        tabledata "Purchase Header" = R,
        tabledata "Purchase Line" = RD,
        tabledata "Purchase Order Matrix Entry" = RD,
        tabledata "Purch Matrix Header" = RD,
        tabledata "Purch Matrix Line" = RD;

    trigger OnRun()
    begin
    end;

    procedure DeleteAllPurchMatrixData(PurchaseHeader: Record "Purchase Header"; AskConfirm: Boolean)
    var
        PurchaseLine: Record "Purchase Line";
        PurchMatrixHeader: Record "Purch Matrix Header";
        PurchMatrixLine: Record "Purch Matrix Line";
        PurchaseOrderMatrixEntry: Record "Purchase Order Matrix Entry";
        ConfirmManagement: Codeunit "Confirm Management";
        PurchaseOrderMatrixMgt: Codeunit "Purchase Order Matrix Mgt";
        ReallyDeleteAllPurchMatrixDataQst: Label 'Are you sure you want to delete all matrix data and purchase lines for this purchase order? This action cannot be undone.\\ There are\ %1 order lines,\ %2 matrix headers,\ %3 matrix lines,\ %4 matrix entries.', Comment = '%1 order line count, %2 matrix header count, %3 matrix line count, %4 matrix entry count';
    begin
        PurchaseHeader.TestField("Document Type", PurchaseHeader."Document Type"::Order);
        PurchaseHeader.TestField("No.");
        PurchaseHeader.TestStatusOpen();

        PurchaseLine.Reset();
        PurchaseLine.SetRange("Document Type", PurchaseHeader."Document Type");
        PurchaseLine.SetRange("Document No.", PurchaseHeader."No.");

        PurchMatrixHeader.Reset();
        PurchMatrixHeader.SetRange("Source Type", PurchaseHeader."Document Type");
        PurchMatrixHeader.SetRange("Source No.", PurchaseHeader."No.");

        PurchMatrixLine.Reset();
        PurchMatrixLine.SetRange("Source Type", PurchaseHeader."Document Type");
        PurchMatrixLine.SetRange("Source No.", PurchaseHeader."No.");

        PurchaseOrderMatrixEntry.Reset();
        PurchaseOrderMatrixEntry.SetRange("Source Type", PurchaseHeader."Document Type");
        PurchaseOrderMatrixEntry.SetRange("Source No.", PurchaseHeader."No.");

        if AskConfirm then
            if not ConfirmManagement.GetResponse(StrSubstNo(ReallyDeleteAllPurchMatrixDataQst,
                                                            PurchaseLine.Count(),
                                                            PurchMatrixHeader.Count(),
                                                            PurchMatrixLine.Count(),
                                                            PurchaseOrderMatrixEntry.Count()), false) then
                exit;

        if PurchaseOrderMatrixMgt.CheckIfPurchMatrixHeadersExist(Enum::"Purch Matrix Source Type"::"Purchase Header", PurchaseHeader, PurchMatrixHeader) then
            PurchMatrixHeader.DeleteAll(true);
        if PurchaseOrderMatrixMgt.CheckIfPurchMatrixLinesExist(Enum::"Purch Matrix Source Type"::"Purchase Header", PurchaseHeader, PurchMatrixLine) then
            PurchMatrixLine.DeleteAll(true);
        if PurchaseOrderMatrixMgt.CheckIfPurchMatrixEntriesExist(Enum::"Purch Matrix Source Type"::"Purchase Header", PurchaseHeader, PurchaseOrderMatrixEntry) then
            PurchaseOrderMatrixEntry.DeleteAll(true);

        PurchaseLine.Reset();
        PurchaseLine.SetRange("Document Type", PurchaseHeader."Document Type");
        PurchaseLine.SetRange("Document No.", PurchaseHeader."No.");
        PurchaseLine.SetRange(Type, PurchaseLine.Type::Item);
        if not PurchaseLine.IsEmpty() then
            PurchaseLine.DeleteAll(true);
    end;
}
