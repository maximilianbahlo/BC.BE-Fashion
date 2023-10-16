page 5594064 "BET FN Whse. Shpt. Statistics"
{
    Caption = 'Whse. Shpt. Statistics';
    Editable = false;
    PageType = CardPart;

    layout
    {
        area(content)
        {
            field(EnableTotaling_G2; EnableTotaling_G)
            {
                ApplicationArea = All;
                Caption = 'Calculate Sums';
                ToolTip = 'Specifies the Calculate Sums.';
                Style = Favorable;
                StyleExpr = EnableTotaling_G;
            }
            field(WarehouseShipmentHeader_GTCOUNT; WarehouseShipmentHeader_GT.Count)
            {
                ApplicationArea = All;
                Caption = 'No. of Whse. Shpts. (filtered)';
                ToolTip = 'Specifies the No. of Whse. Shpts. (filtered).';
            }
            field(TotalQty_G2; TotalQty_G)
            {
                ApplicationArea = All;
                Caption = 'Qty. in Whse. Shpts. (filtered)';
                ToolTip = 'Specifies the Qty. in Whse. Shpts. (filtered).';
                DecimalPlaces = 0 : 5;
            }
            field(TotalAmount_G2; TotalAmount_G)
            {
                ApplicationArea = All;
                Caption = 'Amount in Whse. Shpts. (filtered)';
                ToolTip = 'Specifies the Amount in Whse. Shpts. (filtered).';
            }
        }
    }

    actions
    {
    }

    var
        WarehouseShipmentHeader_GT: Record "Warehouse Shipment Header";
        TotalQty_G: Decimal;
        TotalAmount_G: Decimal;
        EnableTotaling_G: Boolean;
        DisableCalcButton_G: Boolean;

    procedure SetWhseShptTable(var WarehouseShipmentHeader_PT: Record "Warehouse Shipment Header")
    begin
        WarehouseShipmentHeader_GT.CopyFilters(WarehouseShipmentHeader_PT);
        WarehouseShipmentHeader_GT := WarehouseShipmentHeader_PT;

        CalcShptSums();
        CurrPage.Update();
    end;

    procedure SetEnableTotaling(Set_P: Boolean)
    begin
        EnableTotaling_G := Set_P;
    end;

    local procedure CalcShptSums()
    var
        WhseShptHeader_LT: Record "Warehouse Shipment Header";
        WhseShptLine_LT: Record "Warehouse Shipment Line";
    begin
        Clear(TotalQty_G);
        Clear(TotalAmount_G);

        if not EnableTotaling_G then
            exit;

        WhseShptHeader_LT.Reset();
        WhseShptHeader_LT.CopyFilters(WarehouseShipmentHeader_GT);
        if WhseShptHeader_LT.FindSet() then
            repeat
                WhseShptLine_LT.Reset();
                WhseShptLine_LT.SetCurrentKey("No.", "Qty. Outstanding (Base)", "BET FN Amount LCY");
                WhseShptLine_LT.SetRange("No.", WhseShptHeader_LT."No.");
                if not WhseShptLine_LT.IsEmpty() then begin
                    WhseShptLine_LT.CalcSums("Qty. Outstanding (Base)", "BET FN Amount LCY");
                    TotalQty_G += WhseShptLine_LT."Qty. Outstanding (Base)";
                    TotalAmount_G += WhseShptLine_LT."BET FN Amount LCY";
                end;
            until WhseShptHeader_LT.Next() = 0;
    end;

    procedure DisableCalcButton()
    begin
        DisableCalcButton_G := true;
    end;
}

