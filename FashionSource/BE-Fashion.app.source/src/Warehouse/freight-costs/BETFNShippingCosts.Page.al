/// <summary>
/// [freight-costs]
/// Modules: 
/// </summary>
page 5079268 "BET FN Shipping Costs"
{
    ObsoleteState = Pending;
    ObsoleteReason = '#47475 - Replaced by "BET FN Shpt. Costs" page.';
    ObsoleteTag = '27.2';
    ApplicationArea = All;
    Caption = 'Shipping Costs';
    DelayedInsert = true;
    PageType = List;
    SourceTable = "BET FN Shipping Cost";
    UsageCategory = None;
    Extensible = true;

    layout
    {
        area(Content)
        {
            repeater(Group)
            {
                field("Type of Calculation"; Rec."Type of Calculation")
                {
                }
                field("Shipping Agent Code"; Rec."Shipping Agent Code")
                {
                }
                field("Shipping Agent Name"; Rec."Shipping Agent Name")
                {
                }
                field("Shipping Agent Service Code"; Rec."Shipping Agent Service Code")
                {
                }
                field("Shipping Unit"; Rec."Shipping Unit")
                {
                }
                field("Country Code"; Rec."Country Code")
                {
                }
                field("Weightto/Volumeto/No.ofShUnit"; Rec."Weightto/Volumeto/No.ofShUnit")
                {
                }
                field("Currency Code"; Rec."Currency Code")
                {
                }
                field(Costs; Rec.Costs)
                {
                }
                field(Description; Rec.Description)
                {
                }
                field("Inland/Abroad"; Rec."Inland/Abroad")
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
        // [licensing]
        BETFNLicenseCheckMgt.CheckLicense();
    end;

    /// <summary>
    /// Check if BE-terna Fashion is licensed.
    /// </summary>
    [Obsolete('#39910 Pending removal - Remove. Use CheckLicense() in CU "BET FN License Check Mgt"', '27.0')]
    local procedure CheckLicence(): Boolean;
    var
        BETFNLicenseCheckMgt: Codeunit "BET FN License Check Mgt";
    begin
        // [licensing]
        BETFNLicenseCheckMgt.CheckLicense();
    end;
}

