/// <summary>
/// [quality-check]
/// Modules: 
/// </summary>
page 5232675 "BET FN Quality Check Typ Crits"
{
    ApplicationArea = All;
    UsageCategory = Lists;
    AutoSplitKey = true;
    Caption = 'Quality Check Type Criterias';
    PageType = List;
    SourceTable = "BET FN Quality Check Type Crit";

    layout
    {
        area(Content)
        {
            repeater(Group)
            {
                field("Quality Check Type"; Rec."Quality Check Type")
                {
                    ToolTip = 'Specifies the Quality Check Type.';
                    Editable = false;
                    Visible = false;
                }
                field("Line No."; Rec."Line No.")
                {
                    ToolTip = 'Specifies the Line No.';
                    Editable = false;
                    Visible = false;
                }
                field("Quality Check Criteria"; Rec."Quality Check Criteria")
                {
                    ToolTip = 'Specifies the Quality Check Criteria.';
                }
                field("Quality Check Criteria Desc."; Rec."Quality Check Criteria Desc.")
                {
                    ToolTip = 'Specifies the Quality Check Criteria Desc.';
                }
                field(Sequence; Rec.Sequence)
                {
                    ToolTip = 'Specifies the Sequence.';
                }
            }
        }
        area(FactBoxes)
        {
            systempart(Control5079203; Links)
            {
            }
            systempart(Control5079202; Notes)
            {
            }
        }
    }

    actions
    {
    }
}

