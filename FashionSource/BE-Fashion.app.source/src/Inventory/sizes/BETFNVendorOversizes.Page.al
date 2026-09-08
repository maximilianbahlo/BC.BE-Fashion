/// <summary>
/// [fn-core]
/// Modules: 
/// </summary>
page 5079222 "BET FN Vendor Oversizes"
{
    AccessByPermission = tabledata "BET FN Vendor Oversizes" = r;
    ApplicationArea = All;
    UsageCategory = Lists;
    Caption = 'Vendor Oversizes';
    DataCaptionFields = "Vendor No.", "Size Run";
    PageType = List;
    SourceTable = "BET FN Vendor Oversizes";
    Extensible = true;

    layout
    {
        area(Content)
        {
            repeater(Control1)
            {
                ShowCaption = false;
                field("Size Run"; Rec."Size Run")
                {
                }
                field(Size; Rec.Size)
                {
                }
                field("Oversize Charge %"; Rec."Oversize Charge %")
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

