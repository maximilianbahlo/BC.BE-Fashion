/// <summary>
/// [gratification]
/// Modules: 
/// </summary>
page 5079247 "BET FN Gratification List"
{
    // BEDAV THK 23.04.14 - komplett überarbeitet

    ApplicationArea = All;
    Caption = 'Gratifications';
    CardPageId = "BET FN Gratification Document";
    DataCaptionFields = "No.", Description;
    ModifyAllowed = false;
    PageType = List;
    SourceTable = "BET FN Gratification Header";
    UsageCategory = Lists;

    layout
    {
        area(Content)
        {
            repeater(Control1)
            {
                ShowCaption = false;
                field("No."; Rec."No.")
                {
                    ToolTip = 'Specifies the No.';
                }
                field(Description; Rec.Description)
                {
                    ToolTip = 'Specifies the Description.';
                }
                field(Status; Rec.Status)
                {
                    ToolTip = 'Specifies the Status.';
                }
                field("Evaluation Period"; Rec."Evaluation Period")
                {
                    ToolTip = 'Specifies the Evaluation Period.';
                    Enabled = false;
                    Visible = false;
                }
                field("Calculated Grat. Amount (LCY)"; Rec."Calculated Grat. Amount (LCY)")
                {
                    ToolTip = 'Specifies the Calculated Grat. Amount (LCY).';
                }
                field("Starting Date"; Rec."Starting Date")
                {
                    ToolTip = 'Specifies the Starting Date.';
                }
                field("Ending Date"; Rec."Ending Date")
                {
                    ToolTip = 'Specifies the Ending Date.';
                }
                field("Creation Date"; Rec."Creation Date")
                {
                    ToolTip = 'Specifies the Creation Date.';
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

