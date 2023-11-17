/// <summary>
/// [quality-check]
/// Modules: 
/// </summary>
page 5232674 "BET FN Quality Check Types"
{
    ApplicationArea = All;
    Caption = 'Quality Check Types';
    PageType = List;
    SourceTable = "BET FN Quality Check Type";
    UsageCategory = Lists;

    layout
    {
        area(Content)
        {
            repeater(Control5079201)
            {
                ShowCaption = false;
                field("Code"; Rec.Code)
                {
                    ToolTip = 'Specifies the Code.';
                }
                field(Description; Rec.Description)
                {
                    ToolTip = 'Specifies the Description.';
                }
                field("No. of Criterias"; Rec."No. of Criterias")
                {
                    ToolTip = 'Specifies the number of Criterias.';
                }
            }
        }
        area(FactBoxes)
        {
            systempart(Control5079205; Links)
            {
            }
            systempart(Control5079204; Notes)
            {
            }
        }
    }

    actions
    {
        area(Navigation)
        {
            action("Quality Check Criterias")
            {
                Caption = 'Quality Check Criterias';
                ToolTip = 'Quality Check Criterias';
                Image = Approvals;

                trigger OnAction()
                begin
                    CallEvaluationCriteria();
                end;
            }
        }
        area(Promoted)
        {
            group(Category_Process)
            {
                Caption = 'Process';

                actionref("Quality Check Criterias_Promoted"; "Quality Check Criterias")
                {
                }
            }
        }
    }

    procedure CallEvaluationCriteria()
    var
        QualityCheckTypeCriteria_LT: Record "BET FN Quality Check Type Crit";
    begin

        QualityCheckTypeCriteria_LT.Reset();
        QualityCheckTypeCriteria_LT.FilterGroup(2);
        QualityCheckTypeCriteria_LT.SetRange("Quality Check Type", Rec.Code);
        QualityCheckTypeCriteria_LT.FilterGroup(0);
        Page.RunModal(0, QualityCheckTypeCriteria_LT);
    end;
}

