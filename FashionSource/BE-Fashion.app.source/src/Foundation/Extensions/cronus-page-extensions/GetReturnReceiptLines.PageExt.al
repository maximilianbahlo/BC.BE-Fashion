namespace BeTerna.Fashion.Foundation.Extensions.CronusPageExtensions;

using BeTerna.Fashion.Purchase.GetReceiptLines;
using Microsoft.Sales.History;
using Microsoft.Sales.Setup;


pageextension 5079353 "Get Return Receipt Lines" extends "Get Return Receipt Lines"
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

                field("BET FN Auto Select Receipt"; ShowOnlyReturnReceiptHeaders)
                {
                    ApplicationArea = All;
                    Caption = 'Show Only Return Receipt Headers';
                    ToolTip = 'Toggles whether to select complete return receipts or only individual return receipt lines.';

                    trigger OnValidate()
                    begin
                        GetReturnReceiptLinesSubs.SetShowOnlyReturnReceiptHeaders(ShowOnlyReturnReceiptHeaders);
                        MarkOrUnmarkRecordsForReturnReceiptView();
                        CurrPage.Update(false);
                    end;
                }
            }
        }

        modify("No.")
        {
            Visible = not ShowOnlyReturnReceiptHeaders;
        }

        modify("Type")
        {
            Visible = not ShowOnlyReturnReceiptHeaders;
        }

        modify("Description")
        {
            Visible = not ShowOnlyReturnReceiptHeaders;
        }

        modify("Unit of Measure")
        {
            Visible = not ShowOnlyReturnReceiptHeaders;
        }

        modify("Unit of Measure Code")
        {
            Visible = not ShowOnlyReturnReceiptHeaders;
        }

        modify("Variant Code")
        {
            Visible = not ShowOnlyReturnReceiptHeaders;
        }

        modify("Location Code")
        {
            Visible = not ShowOnlyReturnReceiptHeaders;
        }

        modify("Quantity")
        {
            Visible = not ShowOnlyReturnReceiptHeaders;
        }

        modify("Quantity Invoiced")
        {
            Visible = not ShowOnlyReturnReceiptHeaders;
        }

        modify("Return Qty. Rcd. Not Invd.")
        {
            Visible = not ShowOnlyReturnReceiptHeaders;
        }

        addafter("Variant Code")
        {
            field("BET FN Colour"; Rec."BET FN Colour")
            {
                ApplicationArea = All;
                Visible = not ShowOnlyReturnReceiptHeaders;
            }
            field("BET FN Colour Description"; Rec."BET FN Colour Description")
            {
                ApplicationArea = All;
                Visible = not ShowOnlyReturnReceiptHeaders;
            }
            field("BET FN Size Run"; Rec."BET FN Size Run")
            {
                ApplicationArea = All;
                Visible = not ShowOnlyReturnReceiptHeaders;
            }
            field("BET FN Size"; Rec."BET FN Size")
            {
                ApplicationArea = All;
                Visible = not ShowOnlyReturnReceiptHeaders;
            }
            field("BET FN Return Receipt Total Qty"; ReturnReceiptTotalQty)
            {
                ApplicationArea = All;
                Caption = 'Return Receipt Total Qty';
                Visible = ShowOnlyReturnReceiptHeaders;
                Editable = false;
                DecimalPlaces = 0 : 5;
                ToolTip = 'Total quantity of items in this posted return receipt.';
            }
            field("BET FN Return Shipment Total Qty Invoiced"; ReturnReceiptTotalQtyInvoiced)
            {
                ApplicationArea = All;
                Caption = 'Return Receipt Total Qty Invoiced';
                Visible = ShowOnlyReturnReceiptHeaders;
                Editable = false;
                DecimalPlaces = 0 : 5;
                ToolTip = 'Total quantity invoiced for this posted return receipt.';
            }
            field("BET FN Return Shipment Total Qty Shpt. Not Invd."; ReturnReceiptTotalQtyShippedNotInvoiced)
            {
                ApplicationArea = All;
                Caption = 'Return Receipt Total Qty Shpt. Not Invd.';
                Visible = ShowOnlyReturnReceiptHeaders;
                Editable = false;
                DecimalPlaces = 0 : 5;
                ToolTip = 'Total quantity shipped but not invoiced for this posted return receipt.';
            }
        }
    }

    trigger OnOpenPage()
    begin
        ShowOnlyReturnReceiptHeaders := SalesReceivablesSetup.Get() and SalesReceivablesSetup."BET FN Get Shpt L. Only Header";
        GetReturnReceiptLinesSubs.SetShowOnlyReturnReceiptHeaders(ShowOnlyReturnReceiptHeaders);

        if ShowOnlyReturnReceiptHeaders then begin
            MarkRecordsForReturnReceiptView();
            if Rec.FindFirst() then
                CalcTotals();
        end;
    end;

    trigger OnAfterGetRecord()
    begin
        if ShowOnlyReturnReceiptHeaders then
            CalcTotals();
    end;

    local procedure MarkOrUnmarkRecordsForReturnReceiptView()
    begin
        if ShowOnlyReturnReceiptHeaders then
            MarkRecordsForReturnReceiptView()
        else
            UnmarkRecordsForReturnReceiptView();
    end;

    local procedure MarkRecordsForReturnReceiptView()
    var
        ReturnReceiptNoList: List of [Code[20]];
    begin
        Clear(ReturnReceiptNoList);
        UnmarkRecordsForReturnReceiptView();

        Rec.SetCurrentKey("Document No.", "Line No.");
        if Rec.FindSet(false) then
            repeat
                if (Rec."Document No." = '') or (not ReturnReceiptNoList.Contains(Rec."Document No.")) then begin
                    Rec.Mark(true);
                    ReturnReceiptNoList.Add(Rec."Document No.");
                end;
            until Rec.Next() = 0;

        Rec.MarkedOnly(true);

        if Rec.FindFirst() then;
    end;

    local procedure UnmarkRecordsForReturnReceiptView()
    begin
        Rec.MarkedOnly(false);
        if Rec.FindSet() then
            repeat
                Rec.Mark(false);
            until Rec.Next() = 0;

        if Rec.FindFirst() then;
    end;

    internal procedure GetShowOnlyReturnReceiptHeaders(): Boolean
    begin
        exit(ShowOnlyReturnReceiptHeaders);
    end;

    local procedure CalcTotals()
    var
        ReturnReceiptLine: Record "Return Receipt Line";
    begin
        ReturnReceiptTotalQty := 0;
        ReturnReceiptTotalQtyInvoiced := 0;
        ReturnReceiptTotalQtyShippedNotInvoiced := 0;

        if Rec."Document No." <> '' then begin
            ReturnReceiptLine.Reset();
            ReturnReceiptLine.SetRange("Document No.", Rec."Document No.");
            ReturnReceiptLine.CalcSums("Quantity", "Quantity Invoiced", "Return Qty. Rcd. Not Invd.");

            ReturnReceiptTotalQty := ReturnReceiptLine.Quantity;
            ReturnReceiptTotalQtyInvoiced := ReturnReceiptLine."Quantity Invoiced";
            ReturnReceiptTotalQtyShippedNotInvoiced := ReturnReceiptLine."Return Qty. Rcd. Not Invd.";
        end;
    end;

    var
        SalesReceivablesSetup: Record "Sales & Receivables Setup";
        GetReturnReceiptLinesSubs: Codeunit GetReturnReceiptLinesSubs;
        ShowOnlyReturnReceiptHeaders: Boolean;
        ReturnReceiptTotalQty: Decimal;
        ReturnReceiptTotalQtyInvoiced: Decimal;
        ReturnReceiptTotalQtyShippedNotInvoiced: Decimal;

}
