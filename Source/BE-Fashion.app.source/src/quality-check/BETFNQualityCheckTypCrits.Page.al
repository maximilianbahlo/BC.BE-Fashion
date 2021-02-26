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
        area(content)
        {
            repeater(Group)
            {
                field("Quality Check Type"; Rec."Quality Check Type")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Quality Check Type.';
                    Editable = false;
                    Visible = false;
                }
                field("Line No."; Rec."Line No.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Line No.';
                    Editable = false;
                    Visible = false;
                }
                field("Quality Check Criteria"; Rec."Quality Check Criteria")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Quality Check Criteria.';
                }
                field("Quality Check Criteria Desc."; Rec."Quality Check Criteria Desc.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Quality Check Criteria Desc.';
                }
                field(Sequence; Rec.Sequence)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Sequence.';
                }
            }
        }
        area(factboxes)
        {
            systempart(Control5079203; Links)
            {
                ApplicationArea = All;
            }
            systempart(Control5079202; Notes)
            {
                ApplicationArea = All;
            }
        }
    }

    actions
    {
    }
}

