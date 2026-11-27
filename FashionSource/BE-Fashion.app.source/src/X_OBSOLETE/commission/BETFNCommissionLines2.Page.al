/// <summary>
/// [commission]
/// Modules: 
/// </summary>
page 5407847 "BET FN Commission Lines 2"
{
    ObsoleteState = Pending;
    ObsoleteReason = '#36047. Pending removal - moved to separate app (will be removed in 31.0)';
    ObsoleteTag = '29.0';
    ApplicationArea = All;
    UsageCategory = None;
    Caption = 'Commission Lines';
    PageType = List;
    SourceTable = "BET FN Commission Line 2";
    Extensible = true;

    layout
    {
        area(Content)
        {
            repeater(Group)
            {
                field("Commission Code"; Rec."Commission Code")
                {
                    Editable = false;
                }
                field("Minimum Amount (Document)"; Rec."Minimum Amount (Document)")
                {
                }
                field("Maximum Line Discount %"; Rec."Maximum Line Discount %")
                {
                }
                field("Commission %"; Rec."Commission %")
                {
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

