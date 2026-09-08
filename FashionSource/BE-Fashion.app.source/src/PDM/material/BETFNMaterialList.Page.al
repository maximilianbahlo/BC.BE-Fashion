/// <summary>
/// [fn-core]
/// Modules: 
/// </summary>
page 5138712 "BET FN Material List"
{
    AccessByPermission = tabledata "BET FN PDM Setup" = r;
    ApplicationArea = All;
    Caption = 'Materials';
    CardPageId = "BET FN Material Card";
    Editable = false;
    PageType = List;
    SourceTable = "BET FN Material";
    UsageCategory = Lists;
    Extensible = true;

    layout
    {
        area(Content)
        {
            repeater(Control5079208)
            {
                ShowCaption = false;
                field("Code"; Rec.Code)
                {
                }
                field(Description; Rec.Description)
                {
                }
                field("Nos. Description Lines"; Rec."Nos. Description Lines")
                {
                    DrillDown = false;
                }
                field("Class of Material"; Rec."Class of Material")
                {
                }
                field("Ingredient Content"; Rec."Ingredient Content")
                {
                }
                field("Ingredient Content Description"; Rec."Ingredient Content Description")
                {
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

