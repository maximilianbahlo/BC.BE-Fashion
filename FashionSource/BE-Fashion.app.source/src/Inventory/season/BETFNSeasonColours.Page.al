/// <summary>
/// [fn-core]
/// Modules: 
/// </summary>
page 5232535 "BET FN Season Colours"
{
    AccessByPermission = tabledata "BET FN Season Colour" = R;
    ApplicationArea = All;
    UsageCategory = Lists;
    Caption = 'Season Colours';
    DelayedInsert = true;
    PageType = List;
    SourceTable = "BET FN Season Colour";
    Extensible = true;

    layout
    {
        area(Content)
        {
            repeater(Control1119402000)
            {
                ShowCaption = false;
                field("Item No."; Rec."Item No.")
                {
                    Visible = false;
                }
                field("Colour Code"; Rec."Colour Code")
                {
                }
                field("Season Code"; Rec."Season Code")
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

        CurrPage.Editable(not CurrPage.LookupMode());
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

