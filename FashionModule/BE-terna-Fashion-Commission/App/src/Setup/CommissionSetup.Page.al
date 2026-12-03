namespace BeTerna.Fashion.Commission.Setup;

/// <summary>
/// [commission]
/// Modules: 
/// </summary>
page 5595080 CommissionSetup
{
    ApplicationArea = All;
    Caption = 'Commission Setup';
    DeleteAllowed = false;
    InsertAllowed = false;
    PageType = Card;
    SourceTable = CommissionSetup;
    UsageCategory = Administration;
    Extensible = true;

    layout
    {
        area(Content)
        {
            group(Interfaces)
            {
                Caption = 'Interface Configuration (29.0+)';
                InstructionalText = 'The "Default" implementations reproduce the former "BET FN Commission Mgt" behavior. Rebind supported legacy event subscribers to "Comm Legacy Event Provider" and use LegacyEvents mode (see docu/Commission/Migration-29.0.md). Provide a custom interface implementation when replacing full method behavior.';

            }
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

        if not Rec.Get() then
            Rec.Insert(false);
    end;

    trigger OnModifyRecord(): Boolean
    var
        CommissionSetupCache: Codeunit CommissionSetupCache;
    begin
        CommissionSetupCache.InvalidateCache();
        exit(true);
    end;
}

