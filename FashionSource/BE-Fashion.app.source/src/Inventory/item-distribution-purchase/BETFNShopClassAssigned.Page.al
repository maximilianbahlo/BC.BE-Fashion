/// <summary>
/// [item-distribution-purchase]
/// Modules: 
/// </summary>
page 5079360 "BET FN Shop Class Assigned"
{
    ApplicationArea = All;
    UsageCategory = None;
    Caption = 'Shop Classes Assigned';
    PageType = List;
    SourceTable = "BET FN Shop Class Assigned";
    Extensible = true;

    layout
    {
        area(Content)
        {
            repeater(Group)
            {
                field("Location Code"; Rec."Location Code")
                {
                }
                field("Item Category Code"; Rec."Item Category Code")
                {
                }
                field("Item Category Description"; Rec."Item Category Description")
                {
                }
                field("Shop Class Code"; Rec."Shop Class Code")
                {
                }
                field("Location Active"; Rec."Location Active")
                {
                }
            }
        }
    }

    actions
    {
        area(Processing)
        {
            action(CalcOverall)
            {
                Caption = 'Recalculate Shop Classes';
                ToolTip = 'Recalculate Shop Classes';
                Image = CalculateHierarchy;

                trigger OnAction()
                begin
                    Rec.CalcTurnoverDistribution(Rec.GetFilter("Location Code"), Rec.GetFilter("Item Category Code"));
                end;
            }
        }
        area(Promoted)
        {
            group(Category_Process)
            {
                Caption = 'Process';

                actionref(CalcOverall_Promoted; CalcOverall)
                {
                }
            }
        }
    }
}