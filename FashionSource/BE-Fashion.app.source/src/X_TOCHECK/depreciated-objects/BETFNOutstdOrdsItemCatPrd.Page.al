/// <summary>
/// [depreciated-objects]
/// Modules: 
/// </summary>
page 5079413 "BET FN Outstd Ords ItemCat Prd"
{
    ApplicationArea = All;
    Caption = 'Outst. Orders Item Cat. per Period';
    PageType = Card;
    SaveValues = true;
    SourceTable = "Item Category";
    UsageCategory = ReportsAndAnalysis;
    ObsoleteState = Pending;
    ObsoleteReason = 'This page is no longer used.';
    ObsoleteTag = '25.3';

    layout
    {
        area(FactBoxes)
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

}

