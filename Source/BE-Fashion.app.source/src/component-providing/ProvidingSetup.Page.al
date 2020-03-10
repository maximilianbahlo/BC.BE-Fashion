page 5407830 "Providing Setup"
{
    // beterna MTH 25.07.18 Erstellt für Materialbeistellung (KBS)

    Caption = 'Providing Setup';
    PageType = Card;
    SourceTable = "Providing Setup";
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
                }
                field("Prod. Component Location Code"; "Prod. Component Location Code")
                {
                }
                field("Purch. Component Order Type"; "Purch. Component Order Type")
                {
                }
                field("Component Providing Nos."; "Component Providing Nos.")
                {
                }
                field("Comp. neg.Adj. GenB.Post. Grp."; "Comp. neg.Adj. GenB.Post. Grp.")
                {
                }
                field("Comp. neg.Adj. Reason Code"; "Comp. neg.Adj. Reason Code")
                {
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

