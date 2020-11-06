/// <summary>
/// [item-distribution-purchase]
/// Modules: 
/// </summary>
page 5079317 "Shop Classes Assigned"
{
    ApplicationArea = All;
    UsageCategory = Administration;
    Caption = 'Shop Classes Assigned';
    PageType = List;
    SourceTable = "Shop Classes Assigned";

    layout
    {
        area(content)
        {
            repeater(Group)
            {
                field("Location Code"; "Location Code")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Location Code.';
                }
                field("Item Category Code"; "Item Category Code")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Item Category Code.';
                }
                field("Item Category Description"; "Item Category Description")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Item Category Description.';
                }
                field("Shop Class Code"; "Shop Class Code")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Shop Class Code.';
                }
                field("Location Active"; "Location Active")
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
                Promoted = true;
                PromotedOnly = true;
                PromotedCategory = Process;
                PromotedIsBig = true;

                trigger OnAction()
                begin
                    CalcTurnoverDistribution(GetFilter("Location Code"), GetFilter("Item Category Code"));
                end;
            }
        }
    }
}

