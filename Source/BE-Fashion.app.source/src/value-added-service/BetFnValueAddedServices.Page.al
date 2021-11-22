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
        area(content)
        {
            repeater(Group)
            {
                field("Code"; Rec.Code)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the Code.';
                }
                field(Description; Rec.Description)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the Description.';
                }
                field(AppliesTo; Rec."Applies-To")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the Applies-To.';
                }
                field(Sequence; Rec.Sequence)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the Sequence.';
                }
            }
        }
        area(factboxes)
        {
            systempart(Control5079207; Notes)
            {
                ApplicationArea = All;
            }
            systempart(Control5079208; Links)
            {
                ApplicationArea = All;
            }
        }
    }

    actions
    {
    }
}

