/// <summary>
/// [collection]
/// Modules: 
/// </summary>
page 5138730 "BET FN Collection Delivery Tms"
{
    ObsoleteState = Pending;
    ObsoleteReason = '#35451 Pending removal - not used (30.0)';
    ObsoleteTag = '28.0';
    ApplicationArea = All;
    UsageCategory = None;
    Caption = 'Collection Delivery Terms';
    DelayedInsert = true;
    PageType = List;
    PopulateAllFields = true;
    SourceTable = "BET FN Collection Delivery Tms";
    Extensible = true;

    layout
    {
        area(Content)
        {
            repeater(Control1117300000)
            {
                ShowCaption = false;
                field("First Delivery Date"; Rec."First Delivery Date")
                {
                }
                field("Last Delivery Date"; Rec."Last Delivery Date")
                {
                }
                field("Order Date"; Rec."Order Date")
                {
                }
                field(Blocked; Rec.Blocked)
                {
                    Visible = false;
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
                Visible = true;
            }
        }
    }

    actions
    {
    }
}

