/// <summary>
/// [fn-core]
/// Modules: 
/// </summary>
page 5079219 "BET FN Statistic Colours"
{
    AccessByPermission = tabledata "BET FN Statistic Colour" = r;
    ApplicationArea = All;
    Caption = 'Statistic Colours';
    PageType = List;
    SourceTable = "BET FN Statistic Colour";
    UsageCategory = Lists;
    Extensible = true;

    layout
    {
        area(Content)
        {
            repeater(Group)
            {
                field("Code"; Rec.Code)
                {
                }
                field(Description; Rec.Description)
                {
                }
#pragma warning disable AW0009
                field(Picture; Rec.Picture)
#pragma warning restore AW0009
                {
                }
                field("RGB Value"; Rec."RGB Value")
                {
                }
                field("RGB Value (Red)"; Rec."RGB Value (Red)")
                {
                }
                field("RGB Value (Green)"; Rec."RGB Value (Green)")
                {
                }
                field("RGB Value (Blue)"; Rec."RGB Value (Blue)")
                {
                }
            }
        }
        area(FactBoxes)
        {
            systempart(Control5079205; Notes)
            {
            }
            systempart(Control5079206; Links)
            {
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

