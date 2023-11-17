/// <summary>
/// [item-distribution-purchase]
/// Modules: 
/// </summary>
page 5079317 "BET FN Shop Class Assgd"
{
    ApplicationArea = All;
    UsageCategory = Lists;
    Caption = 'Shop Classes Assigned';
    PageType = List;
    SourceTable = "BET FN Shop Class Assgd";

    layout
    {
        area(Content)
        {
            repeater(Group)
            {
                field("Location Code"; Rec."Location Code")
                {
                    ToolTip = 'Specifies the Location Code.';
                }
                field("Item Category Code"; Rec."Item Category Code")
                {
                    ToolTip = 'Specifies the Item Category Code.';
                }
                field("Item Category Description"; Rec."Item Category Description")
                {
                    ToolTip = 'Specifies the Item Category Description.';
                }
                field("Shop Class Code"; Rec."Shop Class Code")
                {
                    ToolTip = 'Specifies the Shop Class Code.';
                }
                field("Location Active"; Rec."Location Active")
                {
                    ToolTip = 'Specifies if the location is active.';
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

