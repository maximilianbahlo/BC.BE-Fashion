/// <summary>
/// [fn-core]
/// Modules: 
/// </summary>
page 5138682 "BET FN Colour Position Mtx Txt"
{
    ApplicationArea = All;
    UsageCategory = Lists;
    AutoSplitKey = true;
    Caption = 'Colour Position Matrix Text';
    DelayedInsert = true;
    MultipleNewLines = true;
    PageType = List;
    PopulateAllFields = true;
    SourceTable = "BET FN Colour Position Mtx Txt";

    layout
    {
        area(Content)
        {
            repeater(Control1117300000)
            {
                ShowCaption = false;
                field(Description; Rec.Description)
                {
                    ToolTip = 'Specifies the Description.';
                }
            }
        }
        area(FactBoxes)
        {
            systempart(Control1900383207; Links)
            {
                Visible = false;
            }
            systempart(Control1905767507; Notes)
            {
                Visible = false;
            }
        }
    }

    actions
    {
    }
}

