/// <summary>
/// [fn-core]
/// Modules: 
/// </summary>
page 5138712 "BET FN Material List"
{
    ApplicationArea = All;
    Caption = 'Materials';
    CardPageID = "BET FN Material Card";
    Editable = false;
    PageType = List;
    SourceTable = "BET FN Material";
    UsageCategory = Lists;

    layout
    {
        area(content)
        {
            repeater(Control5079208)
            {
                ShowCaption = false;
                field("Code"; Rec.Code)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Code.';
                }
                field(Description; Rec.Description)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Description.';
                }
                field("Nos. Description Lines"; Rec."Nos. Description Lines")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the No of Description Lines.';
                    DrillDown = false;
                }
                field("Class of Material"; Rec."Class of Material")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Class of Material.';
                }
                field("Ingredient Content"; Rec."Ingredient Content")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Ingredient Content.';
                }
            }
        }
        area(factboxes)
        {
            systempart(Control5079201; Links)
            {
                ApplicationArea = All;
                Visible = false;
            }
            systempart(Control5079200; Notes)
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

