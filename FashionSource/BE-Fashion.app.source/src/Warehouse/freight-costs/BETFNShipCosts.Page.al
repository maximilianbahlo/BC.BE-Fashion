/// <summary>
/// [freight-costs]
/// Modules: 
/// </summary>
page 5594088 "BET FN Ship. Costs"
{
    AccessByPermission = tabledata "BET FN Ship. Cost" = R;
    ApplicationArea = All;
    Caption = 'Shipping Costs';
    DelayedInsert = true;
    PageType = List;
    SourceTable = "BET FN Ship. Cost";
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
    var
        BETFNLicenseCheckMgt: Codeunit "BET FN License Check Mgt";
    begin
        // [licensing]
        BETFNLicenseCheckMgt.CheckLicense();
    end;
}

