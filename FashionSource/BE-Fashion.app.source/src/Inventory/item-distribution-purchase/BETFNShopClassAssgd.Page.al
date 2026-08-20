/// <summary>
/// [item-distribution-purchase]
/// Modules: 
/// </summary>
page 5079317 "BET FN Shop Class Assgd"
{
    ObsoleteState = Pending;
    ObsoleteReason = '#48479. Pending removal - Reason: Field "Location Code" Should be Code[10] instead of Code[20]. Use Page "BET FN Shop Class Assigned" instead.';
    ObsoleteTag = '28.4';
    ApplicationArea = All;
    UsageCategory = None;
    Caption = 'Shop Classes Assigned';
    PageType = List;
    SourceTable = "BET FN Shop Class Assgd";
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
                ObsoleteState = Pending;
                ObsoleteReason = '#48479. Pending removal - Reason: Field "Location Code" Should be Code[10] instead of Code[20]. Use Page "BET FN Shop Class Assigned" instead.';
                ObsoleteTag = '28.4';
                Caption = 'Recalculate Shop Classes';
                ToolTip = 'Recalculate Shop Classes';
                Image = CalculateHierarchy;

                trigger OnAction()
                begin
#pragma warning disable AL0432
                    Rec.CalcTurnoverDistribution(Rec.GetFilter("Location Code"), Rec.GetFilter("Item Category Code"));
#pragma warning restore AL0432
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

