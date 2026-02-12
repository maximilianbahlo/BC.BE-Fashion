/// <summary>
/// [location-group]
/// Modules: 
/// </summary>
page 5232546 "BET FN Location Group"
{
    ApplicationArea = All;
    Caption = 'Location Group';
    PageType = List;
    SourceTable = "BET FN Location Group";
    UsageCategory = Lists;
    Extensible = true;

    layout
    {
        area(Content)
        {
            repeater(Control5079206)
            {
                ShowCaption = false;
                field("Code"; Rec.Code)
                {
                }
                field(Description; Rec.Description)
                {
                }
                field("No. of Locations assigned"; Rec."No. of Locations assigned")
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
        area(Navigation)
        {
            group("&Locationgroup")
            {
                Caption = 'Locationgroup';
                action(Locations)
                {
                    ToolTip = 'Locations';
                    Caption = 'Locations';
                    Image = View;
                    RunObject = page "BET FN Location Assigned";
                    RunPageLink = "Location Group Code" = field(Code);
                }
            }
        }
        area(Promoted)
        {
            group(Category_Process)
            {
                Caption = 'Process';

                actionref(Locations_Promoted; Locations)
                {
                }
            }
        }
    }

    trigger OnOpenPage()
    var
        BETFNLicenseCheckMgt: Codeunit "BET FN License Check Mgt";
    begin
        // [licensing]
        BETFNLicenseCheckMgt.CheckLicense();

        CurrPage.Editable(not CurrPage.LookupMode());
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

