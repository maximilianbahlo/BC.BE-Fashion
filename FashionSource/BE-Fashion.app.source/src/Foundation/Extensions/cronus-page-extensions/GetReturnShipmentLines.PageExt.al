namespace BeTerna.Fashion.Foundation.Extensions.CronusPageExtensions;

using BeTerna.Fashion.Sales.GetShipmentLines;
using Microsoft.Purchases.History;
using Microsoft.Purchases.Setup;

pageextension 5079352 "Get Return Shipment Lines" extends "Get Return Shipment Lines"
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

                field("BET FN Auto Select Receipt"; ShowOnlyReturnShipmentHeaders)
                {
                    ApplicationArea = All;
                    Caption = 'Show Only Return Shipment Headers';
                    ToolTip = 'Toggles whether to select complete return shipments or only individual return shipment lines.';

                    trigger OnValidate()
                    begin
                        GetReturnShipmentLinesSubs.SetShowOnlyReturnShipmentHeaders(ShowOnlyReturnShipmentHeaders);
                        MarkOrUnmarkRecordsForReturnShipmentView();
                        CurrPage.Update(false);
                    end;
                }
            }
        }

        addafter("Document No.")
        {
            field("BET FN Return Order No."; Rec."Return Order No.")
            {
                ApplicationArea = All;
                Visible = ShowOnlyReturnShipmentHeaders;
            }
            field("BET FN Location Code"; Rec."Location Code")
            {
                ApplicationArea = All;
                Visible = ShowOnlyReturnShipmentHeaders;
            }
        }
        addafter("Buy-from Vendor No.")
        {
            field("BET FN Posting Date"; Rec."Posting Date")
            {
                ApplicationArea = All;
                ToolTip = 'Specifies the posting date of the return shipment line.';
                Visible = ShowOnlyReturnShipmentHeaders;
            }
            field("BET FN Due Date"; Rec."BET FN Due Date")
            {
                ApplicationArea = All;
                Visible = ShowOnlyReturnShipmentHeaders;
            }
        }
        modify("No.")
        {
            Visible = not ShowOnlyReturnShipmentHeaders;
        }

        modify("Type")
        {
            Visible = not ShowOnlyReturnShipmentHeaders;
        }

        modify("Description")
        {
            Visible = not ShowOnlyReturnShipmentHeaders;
        }

        modify("Unit of Measure")
        {
            Visible = not ShowOnlyReturnShipmentHeaders;
        }

        modify("Unit of Measure Code")
        {
            Visible = not ShowOnlyReturnShipmentHeaders;
        }

        modify("Variant Code")
        {
            Visible = not ShowOnlyReturnShipmentHeaders;
        }

        modify("Location Code")
        {
            Visible = not ShowOnlyReturnShipmentHeaders;
        }

        modify("Quantity")
        {
            Visible = not ShowOnlyReturnShipmentHeaders;
        }

        modify("Quantity Invoiced")
        {
            Visible = not ShowOnlyReturnShipmentHeaders;
        }

        modify("Return Qty. Shipped Not Invd.")
        {
            Visible = not ShowOnlyReturnShipmentHeaders;
        }

        addafter("Variant Code")
        {
            field("BET FN Colour"; Rec."BET FN Colour")
            {
                ApplicationArea = All;
                Visible = not ShowOnlyReturnShipmentHeaders;
            }
            field("BET FN Colour Description"; Rec."BET FN Colour Description")
            {
                ApplicationArea = All;
                Visible = not ShowOnlyReturnShipmentHeaders;
            }
            field("BET FN Size Run"; Rec."BET FN Size Run")
            {
                ApplicationArea = All;
                Visible = not ShowOnlyReturnShipmentHeaders;
            }
            field("BET FN Size"; Rec."BET FN Size")
            {
                ApplicationArea = All;
                Visible = not ShowOnlyReturnShipmentHeaders;
            }
            field("BET FN Return Shipment Total Qty"; ReturnShipmentTotalQty)
            {
                ApplicationArea = All;
                Caption = 'Return Shipment Total Qty';
                Visible = ShowOnlyReturnShipmentHeaders;
                Editable = false;
                DecimalPlaces = 0 : 5;
                ToolTip = 'Total quantity of items in this posted return shipment.';
            }
            field("BET FN Return Shipment Total Qty Invoiced"; ReturnShipmentTotalQtyInvoiced)
            {
                ApplicationArea = All;
                Caption = 'Return Shipment Total Qty Invoiced';
                Visible = ShowOnlyReturnShipmentHeaders;
                Editable = false;
                DecimalPlaces = 0 : 5;
                ToolTip = 'Total quantity invoiced for this posted return shipment.';
            }
            field("BET FN Return Shipment Total Qty Shpt. Not Invd."; ReturnShipmentTotalQtyShippedNotInvoiced)
            {
                ApplicationArea = All;
                Caption = 'Return Shipment Total Qty Shipped Not Invoiced';
                Visible = ShowOnlyReturnShipmentHeaders;
                Editable = false;
                DecimalPlaces = 0 : 5;
                ToolTip = 'Total quantity shipped but not invoiced for this posted return shipment.';
            }
        }
    }

    trigger OnOpenPage()
    begin
        ShowOnlyReturnShipmentHeaders := PurchasesPayablesSetup.Get() and PurchasesPayablesSetup."BET FN Get Rcpt L. Only Header";
        GetReturnShipmentLinesSubs.SetShowOnlyReturnShipmentHeaders(ShowOnlyReturnShipmentHeaders);

        if ShowOnlyReturnShipmentHeaders then begin
            MarkRecordsForReturnShipmentView();
            if Rec.FindFirst() then
                CalcTotals();
        end;
    end;

    trigger OnAfterGetRecord()
    begin
        if ShowOnlyReturnShipmentHeaders then
            CalcTotals();
    end;

    local procedure MarkOrUnmarkRecordsForReturnShipmentView()
    begin
        if ShowOnlyReturnShipmentHeaders then
            MarkRecordsForReturnShipmentView()
        else
            UnmarkRecordsForReturnShipmentView();
    end;

    local procedure MarkRecordsForReturnShipmentView()
    var
        ReturnShipmentNoList: List of [Code[20]];
    begin
        Clear(ReturnShipmentNoList);
        UnmarkRecordsForReturnShipmentView();

        Rec.SetCurrentKey("Document No.", "Line No.");
        if Rec.FindSet(false) then
            repeat
                if (Rec."Document No." = '') or (not ReturnShipmentNoList.Contains(Rec."Document No.")) then begin
                    Rec.Mark(true);
                    ReturnShipmentNoList.Add(Rec."Document No.");
                end;
            until Rec.Next() = 0;

        Rec.MarkedOnly(true);

        if Rec.FindFirst() then;
    end;

    local procedure UnmarkRecordsForReturnShipmentView()
    begin
        Rec.MarkedOnly(false);
        if Rec.FindSet() then
            repeat
                Rec.Mark(false);
            until Rec.Next() = 0;

        if Rec.FindFirst() then;
    end;

    internal procedure GetShowOnlyReturnShipmentHeaders(): Boolean
    begin
        exit(ShowOnlyReturnShipmentHeaders);
    end;

    local procedure CalcTotals()
    var
        ReturnShipmentLine: Record "Return Shipment Line";
    begin
        ReturnShipmentTotalQty := 0;
        ReturnShipmentTotalQtyInvoiced := 0;
        ReturnShipmentTotalQtyShippedNotInvoiced := 0;

        if Rec."Document No." <> '' then begin
            ReturnShipmentLine.Reset();
            ReturnShipmentLine.SetRange("Document No.", Rec."Document No.");
            ReturnShipmentLine.CalcSums("Quantity", "Quantity Invoiced", "Return Qty. Shipped Not Invd.");

            ReturnShipmentTotalQty := ReturnShipmentLine.Quantity;
            ReturnShipmentTotalQtyInvoiced := ReturnShipmentLine."Quantity Invoiced";
            ReturnShipmentTotalQtyShippedNotInvoiced := ReturnShipmentLine."Return Qty. Shipped Not Invd.";
        end;
    end;

    var
        PurchasesPayablesSetup: Record "Purchases & Payables Setup";
        GetReturnShipmentLinesSubs: Codeunit GetReturnShipmentLinesSubs;
        ShowOnlyReturnShipmentHeaders: Boolean;
        ReturnShipmentTotalQty: Decimal;
        ReturnShipmentTotalQtyInvoiced: Decimal;
        ReturnShipmentTotalQtyShippedNotInvoiced: Decimal;

}
