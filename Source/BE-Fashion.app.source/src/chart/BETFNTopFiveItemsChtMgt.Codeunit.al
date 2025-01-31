/// <summary>
/// [chart]
/// Modules: 
/// </summary>
codeunit 5407510 "BET FN Top Five Items Cht Mgt"
{


    var
        AllOtherItemsTxt: Label 'All Other Items';
        ItemXCaptionTxt: Label 'Item Name';
        SalesLCYYCaptionTxt: Label 'Sales (LCY)';

    procedure UpdateChart(var BusChartBuf_PT: Record "Business Chart Buffer")
    var
        SalesLCY: array[11] of Decimal;
        ColumnIndex: Integer;
        ItemDescription: array[11] of Text[50];
    begin
        BusChartBuf_PT.Initialize();
        BusChartBuf_PT.AddMeasure(SalesLCYYCaptionTxt, 1, BusChartBuf_PT."Data Type"::Decimal, BusChartBuf_PT."Chart Type"::Pie.AsInteger());
        BusChartBuf_PT.SetXAxis(ItemXCaptionTxt, BusChartBuf_PT."Data Type"::String);
        CalcTopFiveSalesItems(ItemDescription, SalesLCY);
        for ColumnIndex := 1 to 6 do begin
            BusChartBuf_PT.AddColumn(ItemDescription[ColumnIndex]);
            BusChartBuf_PT.SetValueByIndex(0, ColumnIndex - 1, SalesLCY[ColumnIndex]);
        end;

    end;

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

    local procedure CalcTopFiveSalesItems(var ItemDescription_P: array[6] of Text[100]; var SalesLCY_P: array[6] of Decimal)
    var
        Item_LT: Record Item;
        ColumnIndex_L: Integer;
    begin
        ColumnIndex_L := 1;
        Item_LT.CalcFields("Sales (LCY)");
        Item_LT.SetCurrentKey("Sales (LCY)");
        Item_LT.Ascending(false);
        if Item_LT.Find('-') then
            repeat
                // Return Sales (LCY) for top 5 items, and as 6th measure - the sum of Sales (LCY) for all other items
                if ColumnIndex_L <= 5 then begin
                    ItemDescription_P[ColumnIndex_L] := Item_LT.Description;
                    SalesLCY_P[ColumnIndex_L] := Item_LT."Sales (LCY)";
                end else
                    SalesLCY_P[6] += Item_LT."Sales (LCY)";
                ColumnIndex_L := ColumnIndex_L + 1;
            until Item_LT.Next() = 0;
        ItemDescription_P[6] := AllOtherItemsTxt;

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
        PageManagement: Codeunit "Page Management";
    begin
        Item_LT.SetFilter("No.", GetFilterToExcludeTopFiveItems());
        Item_LT.SetCurrentKey(Description);
        Item_LT.Ascending(true);
        Page.Run(0, Item_LT);
        if Item_LT.Count = 1 then
            PageManagement.PageRun(Item_LT)
        else
            PageManagement.PageRun(PageManagement.GetDefaultLookupPageIDByVar(Item_LT));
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
        if Item_LT.Find('-') then
            repeat
                if ItemCounter_L = 1 then
                    FilterToExcludeTopFiveItems_L := StrSubstNo('<>%1', Item_LT."No.")
                else
                    FilterToExcludeTopFiveItems_L += StrSubstNo('&<>%1', Item_LT."No.");
                ItemCounter_L := ItemCounter_L + 1;
            until (Item_LT.Next() = 0) or (ItemCounter_L = 6);
        exit(FilterToExcludeTopFiveItems_L);
    end;
}

