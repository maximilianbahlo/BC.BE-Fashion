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
                }
                field(Description; Rec.Description)
                {
                }
                field("Reason Code"; Rec."Reason Code")
                {
                }
                field(Type; Rec.Type)
                {
                }
                field("Reason Description"; Rec."Reason Description")
                {
                }
                field("Type Description"; Rec."Type Description")
                {
                }
            }
        }
    }

    actions
    {
    }
}