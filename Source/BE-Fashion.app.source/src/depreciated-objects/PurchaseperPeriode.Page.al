page 5079414 "Purchase per Periode"
{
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

