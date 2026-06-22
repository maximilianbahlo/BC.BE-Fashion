namespace BeTerna.Fashion.Purchase.OrderMatrix.Implementation;

using BeTerna.Fashion.Purchase.OrderMatrix.Document;
using Microsoft.Purchases.Document;
using System.Utilities;

codeunit 5618893 "Create Matrix Data Mgt."
{
    Access = Public;
    Permissions =
        tabledata "Purchase Line" = R,
        tabledata "Purchase Order Matrix Entry" = R,
        tabledata "Purch Matrix Header" = R,
        tabledata "Purch Matrix Line" = R;

    trigger OnRun()
    begin
    end;

    internal procedure CreateMatrixDataFromPurchaseLines(PurchaseHeader: Record "Purchase Header"; AskConfirm: Boolean)
    var
        PurchaseLine: Record "Purchase Line";
        TempPurchMatrixHeader: Record "Purch Matrix Header" temporary;
        TempPurchMatrixLine: Record "Purch Matrix Line" temporary;
        TempPurchaseOrderMatrixEntry: Record "Purchase Order Matrix Entry" temporary;
        ConfirmManagement: Codeunit "Confirm Management";
        BETFNDialogMgt: Codeunit "BET FN Dialog Mgt";
        PurchaseOrderMatrixMgt: Codeunit "Purchase Order Matrix Mgt";
        ICreateMatrixData: Interface ICreateMatrixData;
        ReallyCreateMatrixDataFromPurchaseOrderLinesQst: Label 'Matrix data will be created from purchase lines. Do you want to continue?';
        CreatingMatrixDataTxt: Label 'Creating matrix data from purchase lines...';
    begin
        this.CheckPurchaseOrder(PurchaseHeader);

        if AskConfirm then
            if not ConfirmManagement.GetResponse(ReallyCreateMatrixDataFromPurchaseOrderLinesQst, true) then
                exit;

        PurchaseLine.Reset();
#pragma warning disable AA0210
        PurchaseLine.SetRange("Document Type", PurchaseHeader."Document Type");
        PurchaseLine.SetRange("Document No.", PurchaseHeader."No.");
        PurchaseLine.SetRange(Type, PurchaseLine.Type::Item);
        PurchaseLine.SetFilter(Quantity, '<>%1', 0);
#pragma warning restore AA0210

        this.OnCreateMatrixDataFromPurchaseLines_AfterFilterPurchaseLine(PurchaseHeader, PurchaseLine);

        PurchaseLine.FindSet(false);    // must exist

        BETFNDialogMgt.OpenDialog(PurchaseLine.Count(), CreatingMatrixDataTxt);

        TempPurchMatrixHeader.Reset();
        TempPurchMatrixHeader.DeleteAll(false);

        TempPurchMatrixLine.Reset();
        TempPurchMatrixLine.DeleteAll(false);

        TempPurchaseOrderMatrixEntry.Reset();
        TempPurchaseOrderMatrixEntry.DeleteAll(false);

        ICreateMatrixData := PurchaseOrderMatrixMgt.GetItemDistributionCreationType(PurchaseHeader."BET FN Matrix Recording Type");

        repeat
            BETFNDialogMgt.UpdateDialog(0);

            PurchaseLine.TestField("No.");
            PurchaseLine.TestField("Variant Code");

            ICreateMatrixData.CreateMatrixDataFromPurchaseLine(PurchaseHeader, PurchaseLine, TempPurchMatrixHeader, TempPurchMatrixLine, TempPurchaseOrderMatrixEntry);
        until PurchaseLine.Next() = 0;

        PurchaseOrderMatrixMgt.CreatePurchMatrixHeaders(TempPurchMatrixHeader, TempPurchMatrixHeader);
        PurchaseOrderMatrixMgt.CreatePurchMatrixLines(TempPurchMatrixHeader, TempPurchMatrixLine);  // must be called per item
        PurchaseOrderMatrixMgt.CreatePurchMatrixEntries(TempPurchMatrixHeader, TempPurchaseOrderMatrixEntry);

        BETFNDialogMgt.CloseDialog();
    end;

    local procedure CheckPurchaseOrder(PurchaseHeader: Record "Purchase Header")
    var
        PurchaseLine: Record "Purchase Line";
        PurchMatrixHeader: Record "Purch Matrix Header";
        PurchMatrixLine: Record "Purch Matrix Line";
        PurchaseOrderMatrixEntry: Record "Purchase Order Matrix Entry";
        ThereAreAlreadyMatrixDataErr: Label 'Matrix data already exist for this purchase order, matrix data cannot be created from lines.';
        ThereArePurchaseLinesWithDifferentLocationErr: Label 'There are purchase lines with different Location Code than the purchase header. Matrix data cannot be created in this case.';
        ThereAreAlreadyPostedLinesErr: Label 'There are already posted lines for this purchase order. Matrix data cannot be created from order lines.';
        ThereAreNegativeQuantityLinesErr: Label 'There are purchase lines with negative quantity for this purchase order. Matrix data cannot be created from order lines.';
    begin
        PurchaseHeader.TestField("Document Type", PurchaseHeader."Document Type"::Order);
        PurchaseHeader.TestField("No.");
        PurchaseHeader.TestStatusOpen();
        PurchaseHeader.TestField("BET FN Matrix Input Completed", false);
        PurchaseHeader.TestField("Location Code");
        PurchaseHeader.TestField("BET FN Matrix Recording Type");
        PurchaseHeader.TestField("BET FN Distribution Direction", PurchaseHeader."BET FN Distribution Direction"::"Top Down");

        PurchMatrixHeader.Reset();
        PurchMatrixHeader.SetRange("Source Type", PurchaseHeader."Document Type");
        PurchMatrixHeader.SetRange("Source No.", PurchaseHeader."No.");

        if not PurchMatrixHeader.IsEmpty() then
            Error(ThereAreAlreadyMatrixDataErr);

        PurchMatrixLine.Reset();
        PurchMatrixLine.SetRange("Source Type", PurchaseHeader."Document Type");
        PurchMatrixLine.SetRange("Source No.", PurchaseHeader."No.");

        if not PurchMatrixLine.IsEmpty() then
            Error(ThereAreAlreadyMatrixDataErr);

        PurchaseOrderMatrixEntry.Reset();
        PurchaseOrderMatrixEntry.SetRange("Source Type", PurchaseHeader."Document Type");
        PurchaseOrderMatrixEntry.SetRange("Source No.", PurchaseHeader."No.");

        if not PurchaseOrderMatrixEntry.IsEmpty() then
            Error(ThereAreAlreadyMatrixDataErr);

        PurchaseLine.Reset();
        PurchaseLine.SetRange("Document Type", PurchaseHeader."Document Type");
        PurchaseLine.SetRange("Document No.", PurchaseHeader."No.");
        PurchaseLine.SetRange(Type, PurchaseLine.Type::Item);
        PurchaseLine.SetFilter(Quantity, '<>%1', 0);
        PurchaseLine.SetFilter("Location Code", '<>%1', PurchaseHeader."Location Code");

        if not PurchaseLine.IsEmpty() then
            Error(ThereArePurchaseLinesWithDifferentLocationErr);

        // there must be no already posted lines
        PurchaseLine.Reset();
        PurchaseLine.SetRange("Document Type", PurchaseHeader."Document Type");
        PurchaseLine.SetRange("Document No.", PurchaseHeader."No.");
        PurchaseLine.SetFilter("Quantity Received", '<>%1', 0);

        if not PurchaseLine.IsEmpty() then
            Error(ThereAreAlreadyPostedLinesErr);

        PurchaseLine.Reset();
        PurchaseLine.SetRange("Document Type", PurchaseHeader."Document Type");
        PurchaseLine.SetRange("Document No.", PurchaseHeader."No.");
        PurchaseLine.SetRange(Type, PurchaseLine.Type::Item);
        PurchaseLine.SetFilter(Quantity, '<%1', 0);

        if not PurchaseLine.IsEmpty() then
            Error(ThereAreNegativeQuantityLinesErr);

        this.OnAfterCheckPurchaseOrder(PurchaseHeader);
    end;

    [IntegrationEvent(false, false)]
    local procedure OnCreateMatrixDataFromPurchaseLines_AfterFilterPurchaseLine(PurchaseHeader: Record "Purchase Header"; var PurchaseLine: Record "Purchase Line")
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnAfterCheckPurchaseOrder(PurchaseHeader: Record "Purchase Header")
    begin
    end;
}