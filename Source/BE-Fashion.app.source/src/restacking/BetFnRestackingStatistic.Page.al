/// <summary>
/// [restacking]
/// </summary>
page 5594117 "BET FN Restacking Statistic"
{
    Caption = 'Restacking Statistic';
    Editable = false;
    PageType = CardPart;
    SourceTable = "BET FN Restacking Header";
    ApplicationArea = All;

    layout
    {
        area(Content)
        {
            field(NoOfFromLocations; Rec."No. of From Locations")
            {
                ToolTip = 'Specifies the No. of From Locations.';
            }
            field(NoOfToLocations; Rec."No. of To-Locations")
            {
                ToolTip = 'Specifies the No. of To-Locations.';
            }
            field(NoOfItemColours; Rec."No. of Item Colours")
            {
                ToolTip = 'Specifies the No. of Item Colours.';
            }
            field(NoOfLocReqPrinted; Rec."No. of Loc. Req. Printed")
            {
                ToolTip = 'Specifies the No. of Loc. Req. Printed.';
            }
            field(NoOfLocScanNotStarted; Rec."No. of Loc. Scan not started")
            {
                ToolTip = 'Specifies the No. of Loc. Scan not started.';
            }
            field(NoOfLocScanStartNotFin; Rec."No. of Loc. Scan startNot fin")
            {
                ToolTip = 'Specifies the No. of Loc. Scan startNot fin.';
            }
            field(NoOfLocScanFinished; Rec."No. of Loc. Scan finished")
            {
                ToolTip = 'Specifies the No. of Loc. Scan finished.';
            }
            field("No. of Loc. Scan finished Ratio"; IndicatorScanFinished_G)
            {
                Caption = 'No. of Loc. Scan finished';
                Enabled = false;
                ExtendedDatatype = Ratio;
                ToolTip = 'Specifies the No. of Loc. Scan finished.';
            }
        }
    }

    trigger OnAfterGetRecord()
    begin
        CalcValues();
    end;

    var
        IndicatorScanFinished_G: Decimal;

    procedure CalcValues()
    var
        BETFNRestackingMgt_LC: Codeunit "BET FN Restacking Mgt.";
    begin
        Rec.CalcFields("No. of From Locations");
        Rec.CalcFields("No. of Loc. Scan finished");

        IndicatorScanFinished_G := BETFNRestackingMgt_LC.CalcFinishedPercent(Rec);
    end;
}

