/// <summary>
/// [collection]
/// Modules: 
/// </summary>
page 5138730 "BET FN Collection Delivery Tms"
{
    ApplicationArea = All;
    UsageCategory = Lists;
    Caption = 'Collection Delivery Terms';
    DelayedInsert = true;
    PageType = List;
    PopulateAllFields = true;
    SourceTable = "BET FN Collection Delivery Tms";

    layout
    {
        area(content)
        {
            repeater(Control1117300000)
            {
                ShowCaption = false;
                field("First Delivery Date"; Rec."First Delivery Date")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the First Delivery Date.';
                }
                field("Last Delivery Date"; Rec."Last Delivery Date")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Last Delivery Date.';
                }
                field("Order Date"; Rec."Order Date")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Order Date.';
                }
                field(Blocked; Rec.Blocked)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies if the Delivery Term is blocked.';
                    Visible = false;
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
                Visible = true;
            }
        }
    }

    actions
    {
    }
}

