/// <summary>
/// 
/// Modules: [shipping-agent-label]
/// </summary>
page 5232695 "BET FN Assigned Incoterms"
{
    ApplicationArea = All;
    UsageCategory = Lists;
    Caption = 'Assigned Incoterms';
    PageType = List;
    SourceTable = "BET FN Assigned Incoterm";
    ObsoleteState = Pending;
    ObsoleteReason = 'Pending removal';
    ObsoleteTag = '20.2';

    layout
    {
        area(content)
        {
            repeater(Group)
            {
                field("Ship. Method Code"; Rec."Ship. Method Code")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Ship. Method Code.';
                }
                field(Incoterm; Rec.Incoterm)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Incoterm.';
                }
                field(Description; Rec.Description)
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

