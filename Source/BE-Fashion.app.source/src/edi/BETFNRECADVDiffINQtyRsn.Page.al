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