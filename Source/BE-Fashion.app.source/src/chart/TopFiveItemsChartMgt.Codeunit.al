codeunit 5407510 "Top Five Items Chart Mgt."
{
    // BEDAV FD 16.03.16 New object to display top 5 items by sale pie chart


    trigger OnRun()
    begin
    end;

    var
        ItemXCaptionTxt: Label 'Item Name';
        SalesLCYYCaptionTxt: Label 'Sales (LCY)';
        AllOtherItemsTxt: Label 'All Other Items';

    [Scope('OnPrem')]
    procedure UpdateChart(var BusChartBuf_PT: Record "Business Chart Buffer")
    var
        ColumnIndex: Integer;
        ItemDescription: array[11] of Text[50];
        SalesLCY: array[11] of Decimal;
    begin
        with BusChartBuf_PT do begin
            Initialize();
            AddMeasure(SalesLCYYCaptionTxt, 1, "Data Type"::Decimal, "Chart Type"::Pie);
            SetXAxis(ItemXCaptionTxt, "Data Type"::String);
            CalcTopFiveSalesItems(ItemDescription, SalesLCY);
            for ColumnIndex := 1 to 6 do begin
                AddColumn(ItemDescription[ColumnIndex]);
                SetValueByIndex(0, ColumnIndex - 1, SalesLCY[ColumnIndex]);
            end;
        end;
    end;

    [Scope('OnPrem')]
    procedure DrillDown(var BusChartBuf_PT: Record "Business Chart Buffer")
    var
        ItemDescription_L: Variant;
    begin
        BusChartBuf_PT.GetXValue(BusChartBuf_PT."Drill-Down X Index", ItemDescription_L);
        // drill down only for top 5 items
        // for the 6th column "all other items", it drills down to item list of all other items
        if (BusChartBuf_PT."Drill-Down Measure Index" = 0) and (BusChartBuf_PT."Drill-Down X Index" < 5) then
            DrillDownItems(Format(ItemDescription_L));
        if (BusChartBuf_PT."Drill-Down Measure Index" = 0) and (BusChartBuf_PT."Drill-Down X Index" = 5) then
            DrillDownOtherItemList();
    end;

    local procedure CalcTopFiveSalesItems(var ItemDescription_P: array[6] of Text[50]; var SalesLCY_P: array[6] of Decimal)
    var
        Item_LT: Record Item;
        ColumnIndex_L: Integer;
    begin
        ColumnIndex_L := 1;
        Item_LT.CalcFields("Sales (LCY)");
        Item_LT.SetCurrentKey("Sales (LCY)");
        Item_LT.Ascending(false);
        with Item_LT do begin
            if Find('-') then
                repeat
                    // Return Sales (LCY) for top 5 items, and as 6th measure - the sum of Sales (LCY) for all other items
                    if ColumnIndex_L <= 5 then begin
                        ItemDescription_P[ColumnIndex_L] := Description;
                        SalesLCY_P[ColumnIndex_L] := "Sales (LCY)";
                    end else
                        SalesLCY_P[6] += "Sales (LCY)";
                    ColumnIndex_L := ColumnIndex_L + 1;
                until Next() = 0;
            ItemDescription_P[6] := AllOtherItemsTxt;
        end;
    end;

    local procedure DrillDownItems(DrillDownName_P: Text[50])
    var
        Item_LT: Record Item;
    begin
        Item_LT.SetRange(Description, DrillDownName_P);
        Item_LT.FindFirst();
        Page.Run(Page::"Item Card", Item_LT);
    end;

    local procedure DrillDownOtherItemList()
    var
        Item_LT: Record Item;
    begin
        Item_LT.SetFilter("No.", GetFilterToExcludeTopFiveItems());
        Item_LT.SetCurrentKey(Description);
        Item_LT.Ascending(true);
        Page.Run(0, Item_LT);
    end;

    local procedure GetFilterToExcludeTopFiveItems(): Text
    var
        Item_LT: Record Item;
        ItemCounter_L: Integer;
        FilterToExcludeTopFiveItems_L: Text;
    begin
        ItemCounter_L := 1;
        Item_LT.CalcFields("Sales (LCY)");
        Item_LT.SetCurrentKey("Sales (LCY)");
        Item_LT.Ascending(false);
        with Item_LT do
            if Find('-') then
                repeat
                    if ItemCounter_L = 1 then
                        FilterToExcludeTopFiveItems_L := StrSubstNo('<>%1', "No.")
                    else
                        FilterToExcludeTopFiveItems_L += StrSubstNo('&<>%1', "No.");
                    ItemCounter_L := ItemCounter_L + 1;
                until (Next() = 0) or (ItemCounter_L = 6);
        exit(FilterToExcludeTopFiveItems_L);
    end;
}

