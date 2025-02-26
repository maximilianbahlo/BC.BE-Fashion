/// <summary>
/// [edi]
/// Modules: 
/// </summary>
page 5232665 "BET FN RECADV Diff IN Qty Typ"
{

    ApplicationArea = All;
    UsageCategory = Lists;
    PageType = List;
    SourceTable = "BET FN RECADV Diff IN Qty Typ";
    Caption = 'RECADV Differences in Quantites Types';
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