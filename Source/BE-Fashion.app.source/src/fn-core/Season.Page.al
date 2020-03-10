page 5079230 Season
{
    // BEDAV CLI 03.08.15 - Fktn. GetSelectionFilter_FN
    // beterna CLI 05.03.19 Code-Isolierung: Variable SelectionFilterManagement_LC in Fkt. "GetSelectionFilter_FN" geändert (COD46 -> COD5079425)

    Caption = 'Season';
    DataCaptionFields = "Code";
    PageType = List;
    SourceTable = Season;
    UsageCategory = Lists;

    layout
    {
        area(content)
        {
            repeater(Control1)
            {
                ShowCaption = false;
                field("Code"; Code)
                {
                }
                field(Description; Description)
                {
                }
                field("Season To Compare"; "Season To Compare")
                {
                }
                field("Season Type"; "Season Type")
                {
                }
                field("Starting Date"; "Starting Date")
                {
                }
                field("End Date"; "End Date")
                {
                }
                field("Reduction %"; "Reduction %")
                {
                }
            }
        }
        area(factboxes)
        {
            systempart(Control1900383207; Links)
            {
                Visible = false;
            }
            systempart(Control1905767507; Notes)
            {
                Visible = true;
            }
        }
    }

    actions
    {
    }

    trigger OnOpenPage()
    begin
        if CurrPage.LookupMode() then
            CurrPage.Editable(false);
    end;

    [Scope('OnPrem')]
    procedure GetSelectionFilter_FN(): Text
    var
        Season_LT: Record Season;
        SelectionFilterManagement_LC: Codeunit "SelectionFilterManagement Fct.";
    begin
        // BEDAV CLI 03.08.15..
        CurrPage.SetSelectionFilter(Season_LT);
        exit(SelectionFilterManagement_LC.GetSelectionFilterForSeason_FN(Season_LT));
        // ..BEDAV CLI 03.08.15
    end;
}

