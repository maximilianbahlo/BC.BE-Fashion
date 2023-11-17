/// <summary>
/// [pullback]
/// </summary>
page 5594106 "BET FN Pull Back Statistic"
{
    Caption = 'Pull Back Statistic';
    Editable = false;
    PageType = Card;
    SourceTable = "BET FN Pull Back Header";
    ApplicationArea = All;

    layout
    {
        area(Content)
        {
            group(Allgemein)
            {
                field("No."; Rec."No.")
                {
                    ToolTip = 'Specifies the No..';
                }
                field(Description; Rec.Description)
                {
                    ToolTip = 'Specifies the Description.';
                }
                field(Status; Rec.Status)
                {
                    ToolTip = 'Specifies the Status.';
                }
                field(NoOfLocScanNotStarted; Rec."No. of Loc. Scan not started")
                {
                    ToolTip = 'Specifies the No. of Loc. Scan not started.';
                }
                field(NoOfLocScanStartNotFin; Rec."No. of Loc. Scan startNot fin")
                {
                    ToolTip = 'Specifies the No. of Loc. Scan started and not finished.';
                }
                field(NoOfLocScanFinished; Rec."No. of Loc. Scan finished")
                {
                    ToolTip = 'Specifies the No. of Loc. Scan finished.';
                }
                field("No. of Loc. Scan finished"; IndicatorScanFinished_G)
                {
                    Caption = 'No. of Loc. Scans finished';
                    Enabled = false;
                    ExtendedDatatype = Ratio;
                    ToolTip = 'Specifies the No. of Loc. Scans finished.';
                }
            }
            part(Details; "BET FN Pull Back Stat. Detail")
            {
                Caption = 'Details';
            }
        }
        area(FactBoxes)
        {
            systempart(Control5079201; Notes)
            {
            }
            systempart(Control5079200; Links)
            {
            }
        }
    }

    trigger OnAfterGetRecord()
    begin
        CalcValues();
    end;

    trigger OnOpenPage()
    begin
        CurrPage.Details.Page.CalculateValues(Rec);
    end;

    var
        IndicatorScanFinished_G: Decimal;

    procedure CalcValues()
    begin
        Rec.CalcFields("No. of From Locations");
        Rec.CalcFields("No. of Loc. Scan finished");

        if Rec."No. of From Locations" > 0 then
            IndicatorScanFinished_G := Rec."No. of Loc. Scan finished" / Rec."No. of From Locations" * 10000;
    end;
}

