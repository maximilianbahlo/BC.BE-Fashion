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
    Extensible = true;

    layout
    {
        area(Content)
        {
            group(Numbering)
            {
                Caption = 'Numbering';
                field("Commission Nos."; Rec."Commission Nos.")
                {
                }
                field("Account Document Nos."; Rec."Account Document Nos.")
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

        if not Rec.Get() then Rec.Insert();
    end;
}

