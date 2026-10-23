/// <summary>
/// [component-providing]
/// Modules: 
/// </summary>
page 5407830 "BET FN Providing Setup"
{

    ApplicationArea = All;
    Caption = 'Providing Setup';
    PageType = Card;
    SourceTable = "BET FN Providing Setup";
    UsageCategory = Administration;
    Extensible = true;

    layout
    {
        area(Content)
        {
            group(Allgemein)
            {
                Caption = 'General';
                field("Component Providing active"; Rec."Component Providing active")
                {
                }
                field("Prod. Component Location Code"; Rec."Prod. Component Location Code")
                {
                }
                field("Purch. Component Order Type"; Rec."Purch. Component Order Type")
                {
                }
                field("Component Providing Nos."; Rec."Component Providing Nos.")
                {
                }
                field("Comp. Transfer GenB.Post. Grp."; Rec."Comp. Transfer GenB.Post. Grp.")
                {
                }
                field("Comp. neg.Adj. GenB.Post. Grp."; Rec."Comp. neg.Adj. GenB.Post. Grp.")
                {
                }
                field("Comp. neg.Adj. Reason Code"; Rec."Comp. neg.Adj. Reason Code")
                {
                }
                field("Comp. neg.Adj. Nos."; Rec."Comp. neg.Adj. Nos.")
                {
                }
                field("Unit Cost Type"; Rec."Unit Cost Type")
                {
                }
                field("Post Consumption with NAS"; Rec."Post Consumption with NAS")
                {
                }
                field("Enable Standard Bom Component"; Rec."Enable Standard Bom Component")
                {
                }
                field("Journal Template Name"; Rec."Journal Template Name")
                { }
                field("Journal Batch Name"; Rec."Journal Batch Name")
                { }
                field("Enable Ext. Comp. Prov. Logic"; Rec."Enable Ext. Comp. Prov. Logic")
                {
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

