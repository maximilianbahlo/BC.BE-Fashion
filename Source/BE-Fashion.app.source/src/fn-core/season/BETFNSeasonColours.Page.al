/// <summary>
/// [fn-core]
/// Modules: 
/// </summary>
page 5232535 "BET FN Season Colours"
{
    ApplicationArea = All;
    UsageCategory = Lists;
    Caption = 'Season Colours';
    DelayedInsert = true;
    PageType = List;
    SourceTable = "BET FN Season Colour";

    layout
    {
        area(Content)
        {
            repeater(Control1119402000)
            {
                ShowCaption = false;
                field("Item No."; Rec."Item No.")
                {
                    ToolTip = 'Specifies the Item No.';
                    Visible = false;
                }
                field("Colour Code"; Rec."Colour Code")
                {
                    ToolTip = 'Specifies the Colour Code.';
                }
                field("Season Code"; Rec."Season Code")
                {
                    ToolTip = 'Specifies the Season Code.';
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

