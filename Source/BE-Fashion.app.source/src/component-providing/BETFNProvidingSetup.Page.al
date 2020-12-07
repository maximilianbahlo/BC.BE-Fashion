/// <summary>
/// [component-providing]
/// Modules: 
/// </summary>
page 5407830 "BET FN Providing Setup"
{
    // beterna MTH 25.07.18 Erstellt für Materialbeistellung (KBS)

    ApplicationArea = All;
    Caption = 'Providing Setup';
    PageType = Card;
    SourceTable = "BET FN Providing Setup";
    UsageCategory = Administration;

    layout
    {
        area(content)
        {
            group(Allgemein)
            {
                Caption = 'General';
                field("Component Providing active"; "Component Providing active")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Component Providing active.';
                }
                field("Prod. Component Location Code"; "Prod. Component Location Code")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Prod. Component Location Code.';
                }
                field("Purch. Component Order Type"; "Purch. Component Order Type")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Purch. Component Order Type.';
                }
                field("Component Providing Nos."; "Component Providing Nos.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Component Providing number-series.';
                }
                field("Comp. neg.Adj. GenB.Post. Grp."; "Comp. neg.Adj. GenB.Post. Grp.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Comp. neg.Adj. GenB.Post. Grp.';
                }
                field("Comp. neg.Adj. Reason Code"; "Comp. neg.Adj. Reason Code")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Comp. neg.Adj. Reason Code.';
                }
            }
        }
    }

    actions
    {
    }

    trigger OnOpenPage()
    begin
        if not Get() then begin
            Init();
            Insert();
        end;
    end;
}

