#if ONPREM
/// <summary>
/// [edi]
/// Modules: 
/// </summary>
page 5232666 "BET FN RECADV Diff IN Qty Cse"
{
    // BEDAV USC 20.03.15 aus Pohland übernommen

    ApplicationArea = All;
    UsageCategory = Lists;
    PageType = List;
    SourceTable = "BET FN RECADV Diff IN Qty Cse";

    layout
    {
        area(content)
        {
            repeater(Group)
            {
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
                field("Reason Code"; Rec."Reason Code")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Reason Code.';
                }
                field(Type; Rec.Type)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Type.';
                }
                field("Reason Description"; Rec."Reason Description")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Reason Description.';
                }
                field("Type Description"; Rec."Type Description")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Type Description.';
                }
            }
        }
    }

    actions
    {
    }
}
#endif