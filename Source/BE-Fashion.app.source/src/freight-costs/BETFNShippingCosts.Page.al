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

    layout
    {
        area(Content)
        {
            repeater(Group)
            {
                field("Type of Calculation"; Rec."Type of Calculation")
                {
                    ToolTip = 'Specifies the Type of Calculation.';
                }
                field("Shipping Agent Code"; Rec."Shipping Agent Code")
                {
                    ToolTip = 'Specifies the Shipping Agent Code.';
                }
                field("Shipping Agent Name"; Rec."Shipping Agent Name")
                {
                    ToolTip = 'Specifies the Shipping Agent Name.';
                }
                field("Shipping Agent Service Code"; Rec."Shipping Agent Service Code")
                {
                    ToolTip = 'Specifies the Shipping Agent Service Code.';
                }
                field("Shipping Unit"; Rec."Shipping Unit")
                {
                    ToolTip = 'Specifies the Shipping Unit.';
                }
                field("Country Code"; Rec."Country Code")
                {
                    ToolTip = 'Specifies the Country Code.';
                }
                field("Weightto/Volumeto/No.ofShUnit"; Rec."Weightto/Volumeto/No.ofShUnit")
                {
                    ToolTip = 'Specifies the Weightto/Volumeto/No.ofShUnit.';
                }
                field("Currency Code"; Rec."Currency Code")
                {
                    ToolTip = 'Specifies the Currency Code.';
                }
                field(Costs; Rec.Costs)
                {
                    ToolTip = 'Specifies the Costs.';
                }
                field(Description; Rec.Description)
                {
                    ToolTip = 'Specifies the Description.';
                }
                field("Inland/Abroad"; Rec."Inland/Abroad")
                {
                    ToolTip = 'Specifies the Inland/Abroad.';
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

