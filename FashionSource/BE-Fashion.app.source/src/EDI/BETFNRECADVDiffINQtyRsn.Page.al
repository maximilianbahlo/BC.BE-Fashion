/// <summary>
/// [edi]
/// Modules: 
/// </summary>
page 5232664 "BET FN RECADV Diff IN Qty Rsn"
{

    ApplicationArea = All;
    UsageCategory = Lists;
    Caption = 'RECADV Diff. in Qty. Reason';
    PageType = List;
    SourceTable = "BET FN RECADV Diff IN Qty Rsn";
    Extensible = true;
    ObsoleteState = Pending;
    ObsoleteReason = '#37393 Pending - OUT RECADV message will be omitted from the system.';
    ObsoleteTag = '25.5';

    layout
    {
        area(Content)
        {
            repeater(Group)
            {
                field("Code"; Rec.Code)
                {
                }
                field(Description; Rec.Description)
                {
                }
            }
        }
    }

    actions
    {
    }
}