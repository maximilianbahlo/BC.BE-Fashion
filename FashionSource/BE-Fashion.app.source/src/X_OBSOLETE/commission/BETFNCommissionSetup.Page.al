/// <summary>
/// [commission]
/// Modules: 
/// </summary>
page 5232636 "BET FN Commission Setup"
{
    ObsoleteState = Pending;
    ObsoleteReason = '#36047. Pending removal - moved to separate app (will be removed in 31.0)';
    ObsoleteTag = '29.0';
    ApplicationArea = All;
    Caption = 'Commission Setup';
    DeleteAllowed = false;
    InsertAllowed = false;
    PageType = Card;
#pragma warning disable AL0432
    SourceTable = "BET FN Commission Setup";
#pragma warning restore AL0432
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

