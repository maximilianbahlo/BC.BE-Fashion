/// <summary>
/// [be-commerce]
/// Modules: 
/// </summary>
page 5407590 "BET FN WS Shipping Agent IDs"
{
    // [be-commerce]

    ApplicationArea = All;
    Caption = 'Webshop Shipping Agent IDs';
    PageType = List;
    SourceTable = "BET FN WS Shipping Agent ID";
    UsageCategory = Lists;

    layout
    {
        area(content)
        {
            repeater(Group)
            {
                field("Webshop Channel Code"; Rec."Webshop Channel Code")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Webshop Channel Code.';
                }
                field("Shipping Method ID"; Rec."Shipping Method ID")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Shipping Method ID.';
                }
                field("Country/Region Code"; Rec."Country/Region Code")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Country/Region Code.';
                    Visible = false;
                }
                field("Shipping Agent Code"; Rec."Shipping Agent Code")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Shipping Agent Code.';
                }
                field("Shipping Agent Service Code"; Rec."Shipping Agent Service Code")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Shipping Agent Service Code.';
                }
            }
        }
        area(factboxes)
        {
            systempart(Control5079201; Links)
            {
                ApplicationArea = All;
                Visible = false;
            }
            systempart(Control5079200; Notes)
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

