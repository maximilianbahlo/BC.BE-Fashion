/// <summary>
/// [store-manager]
/// </summary>
page 5407565 "BET FN Loc. Sale Qty. per Mth."
{
    Caption = 'Monthly Item Sales';
    Editable = false;
    PageType = CardPart;
    ShowFilter = false;
    SourceTable = Location;
    UsageCategory = None;
    ApplicationArea = All;
    Extensible = true;
    Permissions = tabledata "Business Chart Buffer" = r,
                      tabledata "Value Entry" = r,
                      tabledata "Warehouse Employee" = r;

    layout
    {
        area(Content)
        {
            usercontrol(Chart; BusinessChart)
            {
                trigger DataPointClicked(point: JsonObject)
                var
                    Measure, Measures, XValueString, YValue, YValues : JsonToken;
                begin
                    point.Get('Measures', Measures);
                    point.Get('XValueString', XValueString);
                    point.Get('YValues', YValues);
                    Measures.AsArray().Get(0, Measure);
                    YValues.AsArray().Get(0, YValue);

                    BusinessChartBufferGlobal.SetDrillDownIndexesByCoordinate(CopyStr(Measure.AsValue().AsText(), 1, 249), CopyStr(XValueString.AsValue().AsText(), 1, 249), YValue.AsValue().AsDecimal());
                    DrillDown(BusinessChartBufferGlobal);
                end;

                trigger AddInReady()
                begin
                    IsChartAddInReady := true;
                    UpdateChart();
                end;

            }
        }
    }

    actions
    {
    }

    trigger OnOpenPage()
    var
        WarehouseEmployee: Record "Warehouse Employee";
        MyNotification: Notification;
        NoDefaultLocationLbl: Label 'No default location defined for employee "%1". Please define one in "Warehouse Employee".', Comment = '%1: user id';
    begin
        WarehouseEmployee.Reset();
        WarehouseEmployee.SetRange("User ID", UserId());
        WarehouseEmployee.SetRange(Default, true);
        if WarehouseEmployee.FindFirst() then begin
            LocationCode := WarehouseEmployee."Location Code";
            Rec.Get(LocationCode);
        end else begin
            MyNotification.Message := StrSubstNo(NoDefaultLocationLbl, UserId());
            MyNotification.Scope := NotificationScope::LocalScope;
            MyNotification.Send();
        end;
    end;

    trigger OnAfterGetRecord()
    begin
        UpdateChart();
    end;

    var
        BusinessChartBufferGlobal: Record "Business Chart Buffer";
        IsChartAddInReady: Boolean;
        LocationCode: Code[10];

    local procedure UpdateChart()
    begin
        if not IsChartAddInReady then
            exit;
        UpdateData(BusinessChartBufferGlobal);
        BusinessChartBufferGlobal.UpdateChart(CurrPage.Chart);
    end;

    /// <summary>
    /// UpdateData.
    /// </summary>
    /// <param name="BusinessChartBuffer">VAR Record "Business Chart Buffer".</param>
    procedure UpdateData(var BusinessChartBuffer: Record "Business Chart Buffer")
    var
        FromDate: array[12] of Date;
        ToDate: array[12] of Date;
        Value: Decimal;
        ColumnNo: Integer;
    begin
        BusinessChartBuffer.Initialize();
        BusinessChartBuffer."Period Length" := BusinessChartBuffer."Period Length"::Month;
        BusinessChartBuffer.SetPeriodXAxis();

        BusinessChartBuffer.AddMeasure('Sales Quantity', 1, BusinessChartBuffer."Data Type"::Decimal, BusinessChartBuffer."Chart Type"::Line.AsInteger());

        if CalcPeriods(FromDate, ToDate, BusinessChartBuffer) then begin
            BusinessChartBuffer.AddPeriods(ToDate[1], ToDate[ArrayLen(ToDate)]);

            for ColumnNo := 1 to ArrayLen(ToDate) do begin
                Value := GetSalesQty(FromDate[ColumnNo], ToDate[ColumnNo]);
                BusinessChartBuffer.SetValueByIndex(0, ColumnNo - 1, Value);
            end;
        end;
    end;

    local procedure CalcPeriods(var FromDate: array[12] of Date; var ToDate: array[12] of Date; var BusinessChartBuffer: Record "Business Chart Buffer"): Boolean
    var
        i_L: Integer;
        MaxPeriodNo_L: Integer;
    begin
        MaxPeriodNo_L := ArrayLen(ToDate);
        ToDate[MaxPeriodNo_L] := WorkDate();
        if ToDate[MaxPeriodNo_L] = 0D then
            exit(false);
        for i_L := MaxPeriodNo_L downto 1 do begin
            FromDate[i_L] := BusinessChartBuffer.CalcFromDate(ToDate[i_L]);
            if i_L > 1 then
                ToDate[i_L - 1] := FromDate[i_L] - 1;
            // end ELSE
            //   FromDate[i_L] := 0D
        end;
        exit(true);
    end;

    local procedure GetSalesQty(FromDate: Date; ToDate: Date) Qty: Decimal
    var
        BETFNItemSaleQtyPerMth: Query "BET FN Item Sale Qty. per Mth";
    begin
        BETFNItemSaleQtyPerMth.SetRange(Posting_Date, FromDate, ToDate);
        BETFNItemSaleQtyPerMth.SetRange(Location_Code, Rec.Code);
        BETFNItemSaleQtyPerMth.Open();
        while BETFNItemSaleQtyPerMth.Read() do
            Qty := -BETFNItemSaleQtyPerMth.Sum_Item_Ledger_Entry_Quantity;
        exit(Qty);
    end;

    /// <summary>
    /// DrillDown.
    /// </summary>
    /// <param name="BusinessChartBuffer">VAR Record "Business Chart Buffer".</param>
    procedure DrillDown(var BusinessChartBuffer: Record "Business Chart Buffer")
    var
        ValueEntry: Record "Value Entry";
        FromDate: Date;
        ToDate: Date;
    begin
        ToDate := BusinessChartBuffer.GetXValueAsDate(BusinessChartBuffer."Drill-Down X Index");
        FromDate := BusinessChartBuffer.CalcFromDate(ToDate);

        ValueEntry.SetCurrentKey("Item No.");
        ValueEntry.SetRange("Item Ledger Entry Type", ValueEntry."Item Ledger Entry Type"::Sale);
        ValueEntry.SetRange("Posting Date", FromDate, ToDate);
        ValueEntry.SetFilter("Location Code", Rec.Code);
        Page.RunModal(Page::"Value Entries", ValueEntry);
    end;
}

