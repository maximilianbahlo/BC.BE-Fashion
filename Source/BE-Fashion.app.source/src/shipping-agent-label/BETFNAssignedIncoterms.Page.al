/// <summary>
/// [shipping-agent-label]
/// Modules: 
/// </summary>
page 5232695 "BET FN Assigned Incoterms"
{
    // beterna bsf 29.10.2018 Objekte erstellt

    ApplicationArea = All;
    UsageCategory = Administration;
    Caption = 'Assigned Incoterms';
    PageType = List;
    SourceTable = "BET FN Assigned Incoterm";

    layout
    {
        area(content)
        {
            repeater(Group)
            {
                field("Ship. Method Code"; "Ship. Method Code")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Ship. Method Code.';
                }
                field(Incoterm; Incoterm)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Incoterm.';
                }
                field(Description; Description)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Description.';
                }
            }
        }
    }

    actions
    {
    }
}

