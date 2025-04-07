/// <summary>
/// [depreciated-objects]
/// Modules: 
/// </summary>
page 5079414 "BET FN Purchase Per Period"
{
    ApplicationArea = All;
    Caption = 'Purchase per Periode';
    PageType = Card;
    SaveValues = true;
    SourceTable = Vendor;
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

