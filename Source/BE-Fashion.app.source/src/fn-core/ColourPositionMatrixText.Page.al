/// <summary>
/// [fn-core]
/// Modules: 
/// </summary>
page 5138682 "Colour Position Matrix Text"
{
    ApplicationArea = All;
    UsageCategory = Administration;
    AutoSplitKey = true;
    Caption = 'Colour Position Matrix Text';
    DelayedInsert = true;
    MultipleNewLines = true;
    PageType = List;
    PopulateAllFields = true;
    SourceTable = "Colour Position Matrix Text";

    layout
    {
        area(content)
        {
            repeater(Control1117300000)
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

