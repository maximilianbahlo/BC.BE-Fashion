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
                field("Component Providing active"; Rec."Component Providing active")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Component Providing active.';
                }
                field("Prod. Component Location Code"; Rec."Prod. Component Location Code")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Prod. Component Location Code.';
                }
                field("Purch. Component Order Type"; Rec."Purch. Component Order Type")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Purch. Component Order Type.';
                }
                field("Component Providing Nos."; Rec."Component Providing Nos.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Component Providing number-series.';
                }
                field("Comp. Transfer GenB.Post. Grp."; Rec."Comp. Transfer GenB.Post. Grp.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Comp. Transfer GenB.Post. Grp.';
                }
                field("Comp. neg.Adj. GenB.Post. Grp."; Rec."Comp. neg.Adj. GenB.Post. Grp.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Comp. neg.Adj. GenB.Post. Grp.';
                }
                field("Comp. neg.Adj. Reason Code"; Rec."Comp. neg.Adj. Reason Code")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Comp. neg.Adj. Reason Code.';
                }
                field("Unit Cost Type"; Rec."Unit Cost Type")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Unit Cost Type.';
                }
                field("Post Consumption with NAS"; Rec."Post Consumption with NAS")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Post Consumption with NAS.';
                }
                field("Enable Standard Bom Component"; Rec."Enable Standard Bom Component")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Enable Standard Bom Component field.';
                }
            }
        }
    }

    actions
    {
    }

    trigger OnOpenPage()
    var
        BETFNLicenseCheckMgt: Codeunit "BET FN License Check Mgt";
    begin
        BETFNLicenseCheckMgt.CheckLicense();

        if not Rec.Get() then begin
            Rec.Init();
            Rec.Insert();
        end;
    end;
}

