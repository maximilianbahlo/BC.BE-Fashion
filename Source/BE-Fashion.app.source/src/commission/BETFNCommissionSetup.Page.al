/// <summary>
/// [commission]
/// Modules: 
/// </summary>
page 5232636 "BET FN Commission Setup"
{
    ApplicationArea = All;
    Caption = 'Commission Setup';
    DeleteAllowed = false;
    InsertAllowed = false;
    PageType = Card;
    SourceTable = "BET FN Commission Setup";
    UsageCategory = Administration;

    layout
    {
        area(content)
        {
            group(Numbering)
            {
                Caption = 'Numbering';
                field("Commission Nos."; Rec."Commission Nos.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Commission No. Series.';
                }
                field("Account Document Nos."; Rec."Account Document Nos.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Account Document No. Series.';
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

        if not Rec.Get() then Rec.Insert();
    end;
}

