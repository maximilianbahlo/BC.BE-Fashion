/// <summary>
/// [fn-core]
/// Modules: 
/// </summary>
page 5079222 "BET FN Vendor Oversizes"
{
    ApplicationArea = All;
    UsageCategory = Lists;
    Caption = 'Vendor Oversizes';
    DataCaptionFields = "Vendor No.", "Size Run";
    PageType = List;
    SourceTable = "BET FN Vendor Oversizes";

    layout
    {
        area(content)
        {
            repeater(Control1)
            {
                ShowCaption = false;
                field("Size Run"; Rec."Size Run")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Size Run.';
                }
                field(Size; Rec.Size)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Size.';
                }
                field("Oversize Charge %"; Rec."Oversize Charge %")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Oversize Charge Percentage.';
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

