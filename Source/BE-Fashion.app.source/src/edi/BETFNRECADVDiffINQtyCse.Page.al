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
        area(Content)
        {
            repeater(Group)
            {
                field("Code"; Rec.Code)
                {
                    ToolTip = 'Specifies the Code.';
                }
                field(Description; Rec.Description)
                {
                    ToolTip = 'Specifies the Description.';
                }
                field("Reason Code"; Rec."Reason Code")
                {
                    ToolTip = 'Specifies the Reason Code.';
                }
                field(Type; Rec.Type)
                {
                    ToolTip = 'Specifies the Type.';
                }
                field("Reason Description"; Rec."Reason Description")
                {
                    ToolTip = 'Specifies the Reason Description.';
                }
                field("Type Description"; Rec."Type Description")
                {
                    ToolTip = 'Specifies the Type Description.';
                }
            }
        }
    }

    actions
    {
    }
}