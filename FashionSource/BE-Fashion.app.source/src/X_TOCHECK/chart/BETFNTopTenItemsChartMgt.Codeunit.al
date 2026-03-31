/// <summary>
/// [chart]
/// Modules: 
/// </summary>
codeunit 5407511 "BET FN Top Ten Items Chart Mgt"
{
    Access = Public;
    Permissions = tabledata "Item" = r;

    var
        AllOtherItemsTxt: Label 'All Other Items', MaxLength = 100;
        ItemXCaptionTxt: Label 'Item Name';
        SalesLCYYCaptionTxt: Label 'Sales (LCY)';

    procedure UpdateChart(var BusChartBuf_PT: Record "Business Chart Buffer")
    var
        SalesLCY_L: array[11] of Decimal;
        ColumnIndex_L: Integer;
        ItemDescription_L: array[11] of Text[50];
    begin
        BusChartBuf_PT.Initialize();
        BusChartBuf_PT.AddMeasure(SalesLCYYCaptionTxt, 1, BusChartBuf_PT."Data Type"::Decimal, BusChartBuf_PT."Chart Type"::StackedColumn.AsInteger());
        BusChartBuf_PT.SetXAxis(ItemXCaptionTxt, BusChartBuf_PT."Data Type"::String);
        CalcTopTenSalesItems(ItemDescription_L, SalesLCY_L);
        for ColumnIndex_L := 1 to 11 do begin
            BusChartBuf_PT.AddColumn(ItemDescription_L[ColumnIndex_L]);
            BusChartBuf_PT.SetValueByIndex(0, ColumnIndex_L - 1, SalesLCY_L[ColumnIndex_L]);
        end;

    end;

    procedure DrillDown(var BusChartBuf_PT: Record "Business Chart Buffer")
    var
        ItemDescription_L: Variant;
    begin
        BusChartBuf_PT.GetXValue(BusChartBuf_PT."Drill-Down X Index", ItemDescription_L);
        // drill down only for top 10 Items
        // for the 11th column "all other Items", it drills down to Item list of all other Items
        if (BusChartBuf_PT."Drill-Down Measure Index" = 0) and (BusChartBuf_PT."Drill-Down X Index" < 10) then
            DrillDownItem(Format(ItemDescription_L));
        if (BusChartBuf_PT."Drill-Down Measure Index" = 0) and (BusChartBuf_PT."Drill-Down X Index" = 10) then
            DrillDownOtherItemList();
    end;

    local procedure CalcTopTenSalesItems(var ItemDescription_P: array[11] of Text[100]; var SalesLCY_P: array[11] of Decimal)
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
                // Return Sales (LCY) for top 10 Item, and as 11th measure - the sum of Sales (LCY) for all other Items
                if ColumnIndex_L <= 10 then begin
                    ItemDescription_P[ColumnIndex_L] := Item_LT.Description;
                    SalesLCY_P[ColumnIndex_L] := Item_LT."Sales (LCY)";
                end else
                    SalesLCY_P[11] += Item_LT."Sales (LCY)";
                ColumnIndex_L := ColumnIndex_L + 1;
            until Item_LT.Next() = 0;
        ItemDescription_P[11] := AllOtherItemsTxt;
    end;

    local procedure DrillDownItem(DrillDownDescription_P: Text[50])
    var
        Item_LT: Record Item;
    begin
        Item_LT.SetRange(Description, DrillDownDescription_P);
        Item_LT.FindFirst();
        Page.Run(Page::"Item Card", Item_LT);
    end;

    local procedure DrillDownOtherItemList()
    var
        Item_LT: Record Item;
        PageManagement: Codeunit "Page Management";
    begin
        Item_LT.SetFilter("No.", GetFilterToExcludeTopTenItems());
        Item_LT.SetCurrentKey(Description);
        Item_LT.Ascending(true);
        Page.Run(PageManagement.GetDefaultLookupPageIDByVar(Item_LT), Item_LT);
    end;

    local procedure GetFilterToExcludeTopTenItems(): Text
    var
        Item_LT: Record Item;
        ItemCounter_L: Integer;
        FilterToExcludeTopTenItems_L: Text;
    begin
        ItemCounter_L := 1;
        Item_LT.CalcFields("Sales (LCY)");
        Item_LT.SetCurrentKey("Sales (LCY)");
        Item_LT.Ascending(false);
        if Item_LT.Find('-') then
            repeat
                if ItemCounter_L = 1 then
                    FilterToExcludeTopTenItems_L := StrSubstNo('<>%1', Item_LT."No.")
                else
                    FilterToExcludeTopTenItems_L += StrSubstNo('&<>%1', Item_LT."No.");
                ItemCounter_L := ItemCounter_L + 1;
            until (Item_LT.Next() = 0) or (ItemCounter_L = 11);
        exit(FilterToExcludeTopTenItems_L);
    end;
}

