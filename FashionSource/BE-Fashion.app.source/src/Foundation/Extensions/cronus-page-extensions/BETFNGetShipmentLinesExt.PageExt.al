namespace BeTerna.Fashion.Foundation.Extensions.CronusPageExtensions;

using Microsoft.Sales.History;
using BeTerna.Fashion.Sales.GetShipmentLines;
using Microsoft.Sales.Setup;
pageextension 5407703 "BET FN Get Shipment Lines Ext" extends "Get Shipment Lines"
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

                field("BET FN Auto Select Shipment"; ShowOnlyShipmentHeaders)
                {
                    ApplicationArea = All;
                    Caption = 'Show Only Shipment Headers';
                    ToolTip = 'Toggles whether to select complete shipments or only individual shipment lines.';

                    trigger OnValidate()
                    begin
                        BETFNGetShptLinesSubs.SetShowOnlyShipmentHeaders(ShowOnlyShipmentHeaders);
                        MarkOrUnmarkRecordsForShipmentView();
                        CurrPage.Update(false);
                    end;
                }
            }
        }

        modify("No.")
        {
            Visible = not ShowOnlyShipmentHeaders;
        }

        modify("Type")
        {
            Visible = not ShowOnlyShipmentHeaders;
        }

        modify("Description")
        {
            Visible = not ShowOnlyShipmentHeaders;
        }

        modify("Unit of Measure")
        {
            Visible = not ShowOnlyShipmentHeaders;
        }

        modify("Unit of Measure Code")
        {
            Visible = not ShowOnlyShipmentHeaders;
        }

        modify("Variant Code")
        {
            Visible = not ShowOnlyShipmentHeaders;
        }

        modify("Location Code")
        {
            Visible = not ShowOnlyShipmentHeaders;
        }

        modify("Quantity")
        {
            Visible = not ShowOnlyShipmentHeaders;
        }

        modify("Quantity Invoiced")
        {
            Visible = not ShowOnlyShipmentHeaders;
        }

        modify("Qty. Shipped Not Invoiced")
        {
            Visible = not ShowOnlyShipmentHeaders;
        }

        addafter("Variant Code")
        {
            field("BET FN Colour"; Rec."BET FN Colour")
            {
                ApplicationArea = All;
                Visible = not ShowOnlyShipmentHeaders;
            }
            field("BET FN Colour Description"; Rec."BET FN Colour Description")
            {
                ApplicationArea = All;
                Visible = not ShowOnlyShipmentHeaders;
            }
            field("BET FN Size Run"; Rec."BET FN Size Run")
            {
                ApplicationArea = All;
                Visible = not ShowOnlyShipmentHeaders;
            }
            field("BET FN Size"; Rec."BET FN Size")
            {
                ApplicationArea = All;
                Visible = not ShowOnlyShipmentHeaders;
            }
            field("BET FN Shipment Total Qty"; ShipmentTotalQty)
            {
                ApplicationArea = All;
                Caption = 'Shipment Total Qty';
                Visible = ShowOnlyShipmentHeaders;
                Editable = false;
                DecimalPlaces = 0 : 5;
                ToolTip = 'Total quantity of items in this posted shipment.';
            }
            field("BET FN Shipment Total Qty Invoiced"; ShipmentTotalQtyInvoiced)
            {
                ApplicationArea = All;
                Caption = 'Shipment Total Qty Invoiced';
                Visible = ShowOnlyShipmentHeaders;
                Editable = false;
                DecimalPlaces = 0 : 5;
                ToolTip = 'Total quantity invoiced for this posted shipment.';
            }
            field("BET FN Shipment Total Qty Shpt. Not Invd."; ShipmentTotalQtyShippedNotInvoiced)
            {
                ApplicationArea = All;
                Caption = 'Shipment Total Qty Shipped Not Invoiced';
                Visible = ShowOnlyShipmentHeaders;
                Editable = false;
                DecimalPlaces = 0 : 5;
                ToolTip = 'Total quantity shipped but not invoiced for this posted shipment.';
            }
        }
    }

    trigger OnOpenPage()
    begin
        ShowOnlyShipmentHeaders := SalesReceivablesSetup.Get() and SalesReceivablesSetup."BET FN Get Shpt L. Only Header";
                        BETFNGetShptLinesSubs.SetShowOnlyShipmentHeaders(ShowOnlyShipmentHeaders);

        if ShowOnlyShipmentHeaders then begin
            MarkRecordsForShipmentView();
            if Rec.FindFirst() then
                CalcTotals();
        end;
    end;

    trigger OnAfterGetRecord()
    begin
        if ShowOnlyShipmentHeaders then
            CalcTotals();
    end;

    local procedure MarkOrUnmarkRecordsForShipmentView()
    begin
        if ShowOnlyShipmentHeaders then
            MarkRecordsForShipmentView()
        else
            UnmarkRecordsForShipmentView();
    end;

    local procedure MarkRecordsForShipmentView()
    var
        ShipmentNoList: List of [Code[20]];
    begin
        Clear(ShipmentNoList);
        UnmarkRecordsForShipmentView();

        Rec.SetCurrentKey("Document No.", "Line No.");
        if Rec.FindSet(false) then
            repeat
                if (Rec."Document No." = '') or (not ShipmentNoList.Contains(Rec."Document No.")) then begin
                    Rec.Mark(true);
                    ShipmentNoList.Add(Rec."Document No.");
                end;
            until Rec.Next() = 0;

        Rec.MarkedOnly(true);

        if Rec.FindFirst() then;
    end;

    local procedure UnmarkRecordsForShipmentView()
    begin
        Rec.MarkedOnly(false);
        if Rec.FindSet() then
            repeat
                Rec.Mark(false);
            until Rec.Next() = 0;

        if Rec.FindFirst() then;
    end;

    internal procedure GetShowOnlyShipmentHeaders(): Boolean
    begin
        exit(ShowOnlyShipmentHeaders);
    end;

    local procedure CalcTotals()
    var
        SalesShipmentLine: Record "Sales Shipment Line";
    begin
        ShipmentTotalQty := 0;
        ShipmentTotalQtyInvoiced := 0;
        ShipmentTotalQtyShippedNotInvoiced := 0;

        if Rec."Document No." <> '' then begin
            SalesShipmentLine.Reset();
            SalesShipmentLine.SetRange("Document No.", Rec."Document No.");
            SalesShipmentLine.CalcSums("Quantity", "Quantity Invoiced", "Qty. Shipped Not Invoiced");

            ShipmentTotalQty := SalesShipmentLine.Quantity;
            ShipmentTotalQtyInvoiced := SalesShipmentLine."Quantity Invoiced";
            ShipmentTotalQtyShippedNotInvoiced := SalesShipmentLine."Qty. Shipped Not Invoiced";
        end;
    end;

    [Obsolete('#47492 Pending removal - Reason (will be removed in [30.0]) - CalcTotals used instead', '28.0')]
    local procedure CalcShipmentTotalQty(): Decimal
    var
        SalesShptLine: Record "Sales Shipment Line";
        TotalQty: Decimal;
    begin
        TotalQty := 0;
        if Rec."Document No." <> '' then begin
            SalesShptLine.Reset();
            SalesShptLine.SetRange("Document No.", Rec."Document No.");
            if SalesShptLine.FindSet() then
                repeat
                    TotalQty := TotalQty + SalesShptLine.Quantity;
                until SalesShptLine.Next() = 0;
        end;
        exit(TotalQty);
    end;

    [Obsolete('#47492 Pending removal - Reason (will be removed in [30.0]) - CalcTotals used instead', '28.0')]
    local procedure CalcShipmentTotalQtyInvoiced(): Decimal
    var
        SalesShptLine: Record "Sales Shipment Line";
        TotalQty: Decimal;
    begin
        TotalQty := 0;
        if Rec."Document No." <> '' then begin
            SalesShptLine.Reset();
            SalesShptLine.SetRange("Document No.", Rec."Document No.");
            if SalesShptLine.FindSet() then
                repeat
                    TotalQty := TotalQty + SalesShptLine."Quantity Invoiced";
                until SalesShptLine.Next() = 0;
        end;
        exit(TotalQty);
    end;

    [Obsolete('#47492 Pending removal - Reason (will be removed in [30.0]) - CalcTotals used instead', '28.0')]
    local procedure CalcShipmentTotalQtyShippedNotInvoiced(): Decimal
    var
        SalesShptLine: Record "Sales Shipment Line";
        TotalQty: Decimal;
    begin
        TotalQty := 0;
        if Rec."Document No." <> '' then begin
            SalesShptLine.Reset();
            SalesShptLine.SetRange("Document No.", Rec."Document No.");
            if SalesShptLine.FindSet() then
                repeat
                    TotalQty := TotalQty + SalesShptLine."Qty. Shipped Not Invoiced";
                until SalesShptLine.Next() = 0;
        end;
        exit(TotalQty);
    end;

    var
        SalesReceivablesSetup: Record "Sales & Receivables Setup";
        BETFNGetShptLinesSubs: Codeunit "BET FN Get Shpt Lines Subs";
        ShowOnlyShipmentHeaders: Boolean;
        ShipmentTotalQty: Decimal;
        ShipmentTotalQtyInvoiced: Decimal;
        ShipmentTotalQtyShippedNotInvoiced: Decimal;
}
