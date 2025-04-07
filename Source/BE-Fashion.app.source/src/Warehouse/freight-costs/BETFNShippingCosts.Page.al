/// <summary>
/// [freight-costs]
/// Modules: 
/// </summary>
page 5079268 "BET FN Shipping Costs"
{
    ApplicationArea = All;
    Caption = 'Shipping Costs';
    DelayedInsert = true;
    PageType = List;
    SourceTable = "BET FN Shipping Cost";
    UsageCategory = Lists;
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
    begin
        // [licensing]
        CheckLicence();
    end;

    /// <summary>
    /// Check if BE-terna Fashion is licensed.
    /// </summary>
    local procedure CheckLicence(): Boolean;
    var
        BETFNLicenseCheckMgt: Codeunit "BET FN License Check Mgt";
    begin
        // [licensing]
        BETFNLicenseCheckMgt.CheckLicense();
    end;
}

