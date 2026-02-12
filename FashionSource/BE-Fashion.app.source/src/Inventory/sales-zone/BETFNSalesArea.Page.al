/// <summary>
/// [sales-zone]
/// Modules: 
/// </summary>
page 5079389 "BET FN Sales Area"
{
    ApplicationArea = All;
    UsageCategory = Lists;
    Caption = 'Sales Area';
    PageType = List;
    SourceTable = "BET FN Sales Area";
    Extensible = true;

    layout
    {
        area(Content)
        {
            repeater(Control1)
            {
                ShowCaption = false;
                field("Area Code"; Rec."Area Code")
                {
                }
                field("Location Code"; Rec."Location Code")
                {
                }
                field("Start Date"; Rec."Start Date")
                {
                }
                field(Type; Rec.Type)
                {
                }
                field("Code"; Rec.Code)
                {
                }
                field(Description; Rec.Description)
                {
                }
                field("Area"; Rec.Area)
                {
                }
            }
        }
        area(FactBoxes)
        {
            systempart(Control1900383207; Links)
            {
                Visible = false;
            }
            systempart(Control1905767507; Notes)
            {
                Visible = true;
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

