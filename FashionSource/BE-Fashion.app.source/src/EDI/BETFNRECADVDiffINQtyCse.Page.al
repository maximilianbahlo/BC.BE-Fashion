/// <summary>
/// [edi]
/// Modules: 
/// </summary>
page 5232666 "BET FN RECADV Diff IN Qty Cse"
{

    ApplicationArea = All;
    UsageCategory = Lists;
    PageType = List;
    SourceTable = "BET FN RECADV Diff IN Qty Cse";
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