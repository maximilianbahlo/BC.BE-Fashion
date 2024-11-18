/// <summary>
/// [fn-core]
/// Modules: 
/// </summary>
page 5232532 "BET FN Cancel Reason"
{
    ApplicationArea = All;
    Caption = 'Cancel Reason';
    PageType = List;
    SourceTable = "BET FN Cancel Reason";
    UsageCategory = Lists;

    layout
    {
        area(Content)
        {
            repeater(Control1119402000)
            {
                ShowCaption = false;
                field("Code"; Rec.Code)
                {
                    ToolTip = 'Specifies the Code.';
                }
                field(Description; Rec.Description)
                {
                    ToolTip = 'Specifies the Description.';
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
                Visible = false;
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

        CurrPage.Editable(not CurrPage.LookupMode());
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

