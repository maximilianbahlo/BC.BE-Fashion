/// <summary>
/// [depreciated-objects]
/// Modules: 
/// </summary>
page 5079414 "Purchase per Periode"
{
    ApplicationArea = All;
    Caption = 'Purchase per Periode';
    PageType = Card;
    SaveValues = true;
    SourceTable = Vendor;
    UsageCategory = ReportsAndAnalysis;

    layout
    {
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
                Visible = true;
            }
        }
    }

    actions
    {
    }

}

