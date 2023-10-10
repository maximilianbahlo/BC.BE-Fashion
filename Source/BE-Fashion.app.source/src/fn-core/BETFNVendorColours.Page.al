/// <summary>
/// [fn-core]
/// Modules: 
/// </summary>
page 5079214 "BET FN Vendor Colours"
{
    // BEDAV USC 14.10.15
    // beterna DAN 09.11.17 #1024 Kreditorfarbe als Interne Farbe

    ApplicationArea = All;
    UsageCategory = Lists;
    Caption = 'Vendor Colours';
    PageType = List;
    SourceTable = "BET FN Vendor Colour";

    layout
    {
        area(content)
        {
            repeater(Control1117300000)
            {
                // ShowCaption = false;
                field("Vendor No."; Rec."Vendor No.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Vendor No.';
                }
                field("Vendor Colour Code"; Rec."Vendor Colour Code")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Vendor Colour Code.';
                }
                field("Vendor Colour Description"; Rec."Vendor Colour Description")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Vendor Colour Description.';
                    Visible = false;
                    ObsoleteState = Pending;
                    ObsoleteReason = '#26370 Pending removal - field will be replaced by new field Vendor Colour Description 2';
                    ObsoleteTag = '22.2';
                }
                field("Vendor Colour Description 2"; Rec."Vendor Colour Description 2")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Vendor Colour Description.';
                }
                field("Colour Code"; Rec."Colour Code")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Colour Code.';
                }
                field("Statistic Colour Code"; Rec."Statistic Colour Code")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Statistic Colour Code.';
                    Visible = (NOT UseVendorColourInternal_G);
                }
                field("Edit Statistic Colour Code"; Rec."Edit Statistic Colour Code")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Edit Statistic Colour Code.';
                    Visible = UseVendorColourInternal_G;

                    trigger OnValidate()
                    begin
                        CurrPage.Update(true);
                    end;
                }
                field("Statistic Colour Description"; Rec."Statistic Colour Description")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Statistic Colour Description.';
                    Visible = UseVendorColourInternal_G;
                }
            }
        }
        area(factboxes)
        {
            systempart(Control1900383207; Links)
            {
                ApplicationArea = All;
                Visible = false;
            }
            systempart(Control1905767507; Notes)
            {
                ApplicationArea = All;
                Visible = true;
            }
        }
    }

    actions
    {
    }

    trigger OnInit()
    var
        FashionSetup_LT: Record "BET FN Fashion Setup";
    begin
        FashionSetup_LT.Get();
        UseVendorColourInternal_G := FashionSetup_LT."Use Vendor Colour as Internal";
    end;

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

    var
        UseVendorColourInternal_G: Boolean;
}

