/// <summary>
/// [commission]
/// Modules: 
/// </summary>
page 5079326 "BET FN Commission Lines"
{
    ApplicationArea = All;
    UsageCategory = Lists;
    Caption = 'Commission Lines';
    PageType = List;
    SourceTable = "BET FN Commission Line";

    layout
    {
        area(content)
        {
            repeater(Group)
            {
                field("Commission Code"; Rec."Commission Code")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Commission Code.';
                    Editable = false;
                }
                field("Minimum Amount (Document)"; Rec."Minimum Amount (Document)")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Minimum Amount.';
                }
                field("Maximum Line Discount %"; Rec."Maximum Line Discount %")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Maximum Line Discount.';
                }
                field("Commission %"; Rec."Commission %")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Commission.';
                }
            }
        }
        area(factboxes)
        {
            systempart(Control5079207; Links)
            {
                ApplicationArea = All;
                Visible = false;
            }
            systempart(Control5079206; Notes)
            {
                ApplicationArea = All;
            }
        }
    }

    actions
    {
    }
}

