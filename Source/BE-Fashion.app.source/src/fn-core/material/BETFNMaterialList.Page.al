/// <summary>
/// [fn-core]
/// Modules: 
/// </summary>
page 5138712 "BET FN Material List"
{
    ApplicationArea = All;
    Caption = 'Materials';
    CardPageId = "BET FN Material Card";
    Editable = false;
    PageType = List;
    SourceTable = "BET FN Material";
    UsageCategory = Lists;

    layout
    {
        area(Content)
        {
            repeater(Control5079208)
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
                field("Nos. Description Lines"; Rec."Nos. Description Lines")
                {
                    ToolTip = 'Specifies the No of Description Lines.';
                    DrillDown = false;
                }
                field("Class of Material"; Rec."Class of Material")
                {
                    ToolTip = 'Specifies the Class of Material.';
                }
                field("Ingredient Content"; Rec."Ingredient Content")
                {
                    ToolTip = 'Specifies the Ingredient Content.';
                }
            }
        }
        area(FactBoxes)
        {
            systempart(Control5079201; Links)
            {
                Visible = false;
            }
            systempart(Control5079200; Notes)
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

