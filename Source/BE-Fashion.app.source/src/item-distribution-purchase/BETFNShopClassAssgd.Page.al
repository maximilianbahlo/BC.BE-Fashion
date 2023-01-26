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
        area(content)
        {
            repeater(Group)
            {
                field("Location Code"; Rec."Location Code")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Location Code.';
                }
                field("Item Category Code"; Rec."Item Category Code")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Item Category Code.';
                }
                field("Item Category Description"; Rec."Item Category Description")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Item Category Description.';
                }
                field("Shop Class Code"; Rec."Shop Class Code")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Shop Class Code.';
                }
                field("Location Active"; Rec."Location Active")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies if the location is active.';
                }
            }
        }
    }

    actions
    {
        area(processing)
        {
            action(CalcOverall)
            {
                ApplicationArea = All;
                Caption = 'Recalculate Shop Classes';
                Tooltip = 'Recalculate Shop Classes';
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

