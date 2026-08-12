/// <summary>
/// [fn-core]
/// Modules: 
/// </summary>
page 5079214 "BET FN Vendor Colours"
{
    AccessByPermission = tabledata "BET FN Vendor Colour" = R;
    ApplicationArea = All;
    UsageCategory = Lists;
    Caption = 'Vendor Colours';
    PageType = List;
    SourceTable = "BET FN Vendor Colour";
    Extensible = true;

    layout
    {
        area(Content)
        {
            repeater(Control1117300000)
            {
                // ShowCaption = false;
                field("Vendor No."; Rec."Vendor No.")
                {
                }
                field("Vendor Colour Code"; Rec."Vendor Colour Code")
                {
                }
                field("Vendor Colour Description 2"; Rec."Vendor Colour Description 2")
                {
                }
                field("Colour Code"; Rec."Colour Code")
                {
                }
                field("Statistic Colour Code"; Rec."Statistic Colour Code")
                {
                    Visible = true;
                }
                field("Edit Statistic Colour Code"; Rec."Edit Statistic Colour Code")
                {
                    Visible = false;
                    ObsoleteState = Pending;
                    ObsoleteReason = '#38220 Pending removal - "Statistic Colour Code" is used instead';
                    ObsoleteTag = '26.3';

                    trigger OnValidate()
                    begin
                        Rec.CalcFields("Statistic Colour Description");
                    end;
                }
                field("Statistic Colour Description"; Rec."Statistic Colour Description")
                {
                    Visible = true;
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
