/// <summary>
/// [fn-core]
/// Modules: 
/// </summary>
page 5138681 "BET FN Colour Position Text"
{
    ApplicationArea = All;
    UsageCategory = Administration;
    AutoSplitKey = true;
    Caption = 'Colour Position Text';
    MultipleNewLines = true;
    PageType = List;
    PopulateAllFields = true;
    SourceTable = "BET FN Colour Position Text";

    layout
    {
        area(content)
        {
            repeater(Control1000000000)
            {
                ShowCaption = false;
                field(Description; Description)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Description.';
                }
            }
        }
        area(factboxes)
        {
            systempart(Control1900383207; Links)
            {
                ApplicationArea = All;
                Visible = false;
            }
            systempart(Control1905767507; Notes)
            {
                ApplicationArea = All;
                Visible = false;
            }
        }
    }

    actions
    {
    }
}

