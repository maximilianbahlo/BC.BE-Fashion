namespace BeTerna.Fashion.Foundation.Extensions.CronusPageExtensions;

using BeTerna.Fashion.Purchase.GetReceiptLines;
using Microsoft.Purchases.History;
using Microsoft.Purchases.Setup;

pageextension 5407702 "BET FN Get Receipt Lines Ext" extends "Get Receipt Lines"
{
    Editable = true;
    ModifyAllowed = false;
    InsertAllowed = false;
    DeleteAllowed = false;

    layout
    {
        addfirst(content)
        {
            group("BET FN Selection")
            {
                ShowCaption = false;

                field("BET FN Auto Select Receipt"; ShowOnlyReceiptHeaders)
                {
                    ApplicationArea = All;
                    Caption = 'Show Only Receipt Headers';
                    ToolTip = 'Toggles whether to select complete receipts or only individual receipt lines.';

                    trigger OnValidate()
                    begin
                        BETFNGetRcptLinesSubs.SetShowOnlyReceiptHeaders(ShowOnlyReceiptHeaders);
                        MarkOrUnmarkRecordsForReceiptView();
                        CurrPage.Update(false);
                    end;
                }
            }
        }

        modify("No.")
        {
            Visible = not ShowOnlyReceiptHeaders;
        }

        modify("Type")
        {
            Visible = not ShowOnlyReceiptHeaders;
        }

        modify("Description")
        {
            Visible = not ShowOnlyReceiptHeaders;
        }

        modify("Unit of Measure")
        {
            Visible = not ShowOnlyReceiptHeaders;
        }

        modify("Unit of Measure Code")
        {
            Visible = not ShowOnlyReceiptHeaders;
        }

        modify("Variant Code")
        {
            Visible = not ShowOnlyReceiptHeaders;
        }

        modify("Location Code")
        {
            Visible = not ShowOnlyReceiptHeaders;
        }

        modify("Quantity")
        {
            Visible = not ShowOnlyReceiptHeaders;
        }

        modify("Vendor Item No.")
        {
            Visible = not ShowOnlyReceiptHeaders;
        }

        modify("Quantity Invoiced")
        {
            Visible = not ShowOnlyReceiptHeaders;
        }

        modify("Qty. Rcd. Not Invoiced")
        {
            Visible = not ShowOnlyReceiptHeaders;
        }

        modify(ItemReferenceNo)
        {
            Visible = not ShowOnlyReceiptHeaders;
        }

        addafter("Variant Code")
        {
            field("BET FN Colour"; Rec."BET FN Colour")
            {
                ApplicationArea = All;
                Visible = not ShowOnlyReceiptHeaders;
            }
            field("BET FN Colour Description"; Rec."BET FN Colour Description")
            {
                ApplicationArea = All;
                Visible = not ShowOnlyReceiptHeaders;
            }
            field("BET FN Size Run"; Rec."BET FN Size Run")
            {
                ApplicationArea = All;
                Visible = not ShowOnlyReceiptHeaders;
            }
            field("BET FN Size"; Rec."BET FN Size")
            {
                ApplicationArea = All;
                Visible = not ShowOnlyReceiptHeaders;
            }
            field("BET FN Receipt Total Qty"; ReceiptTotalQty)
            {
                ApplicationArea = All;
                Caption = 'Receipt Total Qty';
                Visible = ShowOnlyReceiptHeaders;
                Editable = false;
                DecimalPlaces = 0:5;
                ToolTip = 'Total quantity of items in this warehouse receipt.';
            }
            field("BET FN Receipt Total Qty Invoiced"; ReceiptTotalQtyInvoiced)
            {
                ApplicationArea = All;
                Caption = 'Receipt Total Qty Invoiced';
                Visible = ShowOnlyReceiptHeaders;
                Editable = false;
                DecimalPlaces = 0:5;
                ToolTip = 'Total quantity invoiced for this warehouse receipt.';
            }
            field("BET FN Receipt Total Qty Received Not Invoiced"; ReceiptTotalQtyReceivedNotInvoiced)
            {
                ApplicationArea = All;
                Caption = 'Receipt Total Qty Received Not Invoiced';
                Visible = ShowOnlyReceiptHeaders;
                Editable = false;
                DecimalPlaces = 0:5;
                ToolTip = 'Total quantity received but not invoiced for this warehouse receipt.';
            }
        }
    }

    trigger OnOpenPage()
    begin
        ShowOnlyReceiptHeaders := PurchasesPayablesSetup.Get() and PurchasesPayablesSetup."BET FN Get Rcpt L. Only Header";
        BETFNGetRcptLinesSubs.SetShowOnlyReceiptHeaders(ShowOnlyReceiptHeaders);

       if ShowOnlyReceiptHeaders then begin
            MarkRecordsForReceiptView();
            if Rec.FindFirst() then
                CalcTotals();
        end;
    end;

    trigger OnAfterGetRecord()
    begin
        if ShowOnlyReceiptHeaders then
            CalcTotals();
    end;

    local procedure MarkOrUnmarkRecordsForReceiptView()
    begin
        if ShowOnlyReceiptHeaders then
            MarkRecordsForReceiptView()
        else
            UnmarkRecordsForReceiptView();
    end;

    local procedure MarkRecordsForReceiptView()
    var
        ReceiptNoList: List of [Code[20]];
    begin
        Clear(ReceiptNoList);
        UnmarkRecordsForReceiptView();

        Rec.SetCurrentKey("Document No.", "Line No.");
        if Rec.FindSet(false) then
            repeat
                if (Rec."Document No." = '') or (not ReceiptNoList.Contains(Rec."Document No.")) then begin
                    Rec.Mark(true);
                    ReceiptNoList.Add(Rec."Document No.");
                end;
            until Rec.Next() = 0;

        Rec.MarkedOnly(true);

        if Rec.FindFirst() then;
    end;


    local procedure UnmarkRecordsForReceiptView()
    begin
        Rec.MarkedOnly(false);
        if Rec.FindSet(false) then
            repeat
                Rec.Mark(false);
            until Rec.Next() = 0;

        if Rec.FindFirst() then;
    end;

    internal procedure GetShowOnlyReceiptHeaders(): Boolean
    begin
        exit(ShowOnlyReceiptHeaders);
    end;

    local procedure CalcTotals()
    var
        PurchRcptLine: Record "Purch. Rcpt. Line";
    begin
        ReceiptTotalQty := 0;
        ReceiptTotalQtyInvoiced := 0;
        ReceiptTotalQtyReceivedNotInvoiced := 0;

        if Rec."Document No." <> '' then begin
            PurchRcptLine.Reset();
            PurchRcptLine.SetRange("Document No.", Rec."Document No.");
            PurchRcptLine.CalcSums("Quantity", "Quantity Invoiced", "Qty. Rcd. Not Invoiced");

            ReceiptTotalQty := PurchRcptLine.Quantity;
            ReceiptTotalQtyInvoiced := PurchRcptLine."Quantity Invoiced";
            ReceiptTotalQtyReceivedNotInvoiced := PurchRcptLine."Qty. Rcd. Not Invoiced";
        end;
    end;

    [Obsolete('#47492 Pending removal - Reason (will be removed in [30.0]) - CalcTotals used instead', '28.0')]
    local procedure CalcReceiptTotalQty(): Decimal
    var
        PurchRcptLine: Record "Purch. Rcpt. Line";
        TotalQty: Decimal;
    begin
        TotalQty := 0;
        if Rec."Document No." <> '' then begin
            PurchRcptLine.Reset();
            PurchRcptLine.SetRange("Document No.", Rec."Document No.");
            if PurchRcptLine.FindSet() then
                repeat
                    TotalQty := TotalQty + PurchRcptLine.Quantity;
                until PurchRcptLine.Next() = 0;
        end;
        exit(TotalQty);
    end;

    [Obsolete('#47492 Pending removal - Reason (will be removed in [30.0]) - CalcTotals used instead', '28.0')]
    local procedure CalcReceiptTotalQtyInvoiced(): Decimal
    var
        PurchRcptLine: Record "Purch. Rcpt. Line";
        TotalQty: Decimal;
    begin
        TotalQty := 0;
        if Rec."Document No." <> '' then begin
            PurchRcptLine.Reset();
            PurchRcptLine.SetRange("Document No.", Rec."Document No.");
            if PurchRcptLine.FindSet() then
                repeat
                    TotalQty := TotalQty + PurchRcptLine."Quantity Invoiced";
                until PurchRcptLine.Next() = 0;
        end;
        exit(TotalQty);
    end;

    [Obsolete('#47492 Pending removal - Reason (will be removed in [30.0]) - CalcTotals used instead', '28.0')]
    local procedure CalcReceiptTotalQtyReceivedNotInvoiced(): Decimal
    var
        PurchRcptLine: Record "Purch. Rcpt. Line";
        TotalQty: Decimal;
    begin
        TotalQty := 0;
        if Rec."Document No." <> '' then begin
            PurchRcptLine.Reset();
            PurchRcptLine.SetRange("Document No.", Rec."Document No.");
            if PurchRcptLine.FindSet() then
                repeat
                    TotalQty := TotalQty + (PurchRcptLine.Quantity - PurchRcptLine."Quantity Invoiced");
                until PurchRcptLine.Next() = 0;
        end;
        exit(TotalQty);
    end;

    var
        PurchasesPayablesSetup: Record "Purchases & Payables Setup";
        BETFNGetRcptLinesSubs: Codeunit "BET FN Get Rcpt Lines Subs";
        ShowOnlyReceiptHeaders: Boolean;
        ReceiptTotalQty: Decimal;
        ReceiptTotalQtyInvoiced: Decimal;
        ReceiptTotalQtyReceivedNotInvoiced: Decimal;
}
