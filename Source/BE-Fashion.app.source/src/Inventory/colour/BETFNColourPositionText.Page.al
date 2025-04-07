/// <summary>
/// [fn-core]
/// Modules: 
/// </summary>
page 5138681 "BET FN Colour Position Text"
{
    ApplicationArea = All;
    UsageCategory = Lists;
    AutoSplitKey = true;
    Caption = 'Colour Position Text';
    MultipleNewLines = true;
    PageType = List;
    PopulateAllFields = true;
    SourceTable = "BET FN Colour Position Text";
    Extensible = true;

    layout
    {
        area(Content)
        {
            repeater(Control1000000000)
            {
                ShowCaption = false;
                field(Description; Rec.Description)
                {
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

