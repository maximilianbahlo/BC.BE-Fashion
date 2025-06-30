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
#pragma warning disable AL0432
    SourceTable = "BET FN Commission Line";
#pragma warning restore AL0432
    Extensible = true;
    ObsoleteState = Pending;
    ObsoleteReason = '#35780: Change in Primary Key. The table "BET FN Commission Line" is no longer used. Use the "BET FN Commission Line 2" table instead.';
    ObsoleteTag = '26.2';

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

