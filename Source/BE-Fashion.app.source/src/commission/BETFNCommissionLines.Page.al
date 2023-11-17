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
        area(Content)
        {
            repeater(Group)
            {
                field("Commission Code"; Rec."Commission Code")
                {
                    ToolTip = 'Specifies the Commission Code.';
                    Editable = false;
                }
                field("Minimum Amount (Document)"; Rec."Minimum Amount (Document)")
                {
                    ToolTip = 'Specifies the Minimum Amount.';
                }
                field("Maximum Line Discount %"; Rec."Maximum Line Discount %")
                {
                    ToolTip = 'Specifies the Maximum Line Discount.';
                }
                field("Commission %"; Rec."Commission %")
                {
                    ToolTip = 'Specifies the Commission.';
                }
            }
        }
        area(FactBoxes)
        {
            systempart(Control5079207; Links)
            {
                Visible = false;
            }
            systempart(Control5079206; Notes)
            {
            }
        }
    }

    actions
    {
    }
}

