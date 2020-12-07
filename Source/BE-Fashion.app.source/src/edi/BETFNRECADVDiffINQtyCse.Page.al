/// <summary>
/// [edi]
/// Modules: 
/// </summary>
page 5232666 "BET FN RECADV Diff IN Qty Cse"
{
    // BEDAV USC 20.03.15 aus Pohland übernommen

    ApplicationArea = All;
    UsageCategory = Administration;
    PageType = List;
    SourceTable = "BET FN RECADV Diff IN Qty Cse";

    layout
    {
        area(content)
        {
            repeater(Group)
            {
                field("Code"; Code)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Code.';
                }
                field(Description; Description)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Description.';
                }
                field("Reason Code"; "Reason Code")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Reason Code.';
                }
                field(Type; Type)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Type.';
                }
                field("Reason Description"; "Reason Description")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Reason Description.';
                }
                field("Type Description"; "Type Description")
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

