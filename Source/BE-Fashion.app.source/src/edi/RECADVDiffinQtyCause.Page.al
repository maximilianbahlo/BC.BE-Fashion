/// <summary>
/// [edi]
/// Modules: 
/// </summary>
page 5232666 "RECADV Diff. in Qty. Cause"
{
    // BEDAV USC 20.03.15 aus Pohland übernommen

    ApplicationArea = All;
    UsageCategory = Administration;
    PageType = List;
    SourceTable = "RECADV Diff. in Qty. Cause";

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

