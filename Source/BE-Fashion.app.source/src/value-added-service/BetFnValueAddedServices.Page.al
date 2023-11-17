/// <summary>
/// [value-added-services]
/// Modules: 
/// </summary>
page 5594070 "BET FN Value Added Services"
{
    // version FN,VAS

    // beterna FD 02.11.2021  - #16223 Value Added Services

    Caption = 'Value Added Services';
    PageType = List;
    SourceTable = "BET FN Value Added Service";
    UsageCategory = Administration;
    ApplicationArea = All;

    layout
    {
        area(Content)
        {
            repeater(Group)
            {
                field("Code"; Rec.Code)
                {
                    ToolTip = 'Specifies the Code.';
                }
                field(Description; Rec.Description)
                {
                    ToolTip = 'Specifies the Description.';
                }
                field(AppliesTo; Rec."Applies-To")
                {
                    ToolTip = 'Specifies the Applies-To.';
                }
                field(Sequence; Rec.Sequence)
                {
                    ToolTip = 'Specifies the Sequence.';
                }
            }
        }
        area(FactBoxes)
        {
            systempart(Control5079207; Notes)
            {
            }
            systempart(Control5079208; Links)
            {
            }
        }
    }

    actions
    {
    }
}

