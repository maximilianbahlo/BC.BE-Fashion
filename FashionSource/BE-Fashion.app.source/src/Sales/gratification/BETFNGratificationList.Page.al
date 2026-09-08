/// <summary>
/// [gratification]
/// Modules: 
/// </summary>
page 5079247 "BET FN Gratification List"
{
    AccessByPermission = tabledata "BET FN Gratification Header" = r;
    ApplicationArea = All;
    Caption = 'Gratifications';
    CardPageId = "BET FN Gratification Document";
    DataCaptionFields = "No.", Description;
    ModifyAllowed = false;
    PageType = List;
    SourceTable = "BET FN Gratification Header";
    UsageCategory = Lists;
    Extensible = true;

    layout
    {
        area(Content)
        {
            repeater(Control1)
            {
                ShowCaption = false;
                field("No."; Rec."No.")
                {
                }
                field(Description; Rec.Description)
                {
                }
                field(Status; Rec.Status)
                {
                }
                field("Evaluation Period"; Rec."Evaluation Period")
                {
                    Enabled = false;
                    Visible = false;
                }
                field("Calculated Grat. Amount (LCY)"; Rec."Calculated Grat. Amount (LCY)")
                {
                }
                field("Starting Date"; Rec."Starting Date")
                {
                }
                field("Ending Date"; Rec."Ending Date")
                {
                }
                field("Creation Date"; Rec."SystemCreatedAt")
                {
                    ToolTip = 'Specifies the date and time when the record was created.';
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

