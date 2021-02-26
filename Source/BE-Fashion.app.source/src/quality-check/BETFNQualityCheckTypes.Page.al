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
        area(content)
        {
            repeater(Control5079201)
            {
                ShowCaption = false;
                field("Code"; Rec.Code)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Code.';
                }
                field(Description; Rec.Description)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Description.';
                }
                field("No. of Criterias"; Rec."No. of Criterias")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the number of Criterias.';
                }
            }
        }
        area(factboxes)
        {
            systempart(Control5079205; Links)
            {
                ApplicationArea = All;
            }
            systempart(Control5079204; Notes)
            {
                ApplicationArea = All;
            }
        }
    }

    actions
    {
        area(navigation)
        {
            action("Quality Check Criterias")
            {
                ApplicationArea = All;
                Caption = 'Quality Check Criterias';
                Tooltip = 'Quality Check Criterias';
                Image = Approvals;
                Promoted = true;
                PromotedOnly = true;
                PromotedCategory = Process;
                PromotedIsBig = true;

                trigger OnAction()
                begin
                    CallEvaluationCriteria();
                end;
            }
        }
    }

    [Scope('OnPrem')]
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

