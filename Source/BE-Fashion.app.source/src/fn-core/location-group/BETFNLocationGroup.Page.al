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

    layout
    {
        area(Content)
        {
            repeater(Control5079206)
            {
                ShowCaption = false;
                field("Code"; Rec.Code)
                {
                    ToolTip = 'Specifies the location group code.';
                }
                field(Description; Rec.Description)
                {
                    ToolTip = 'Specifies the description of the location group.';
                }
                field("No. of Locations assigned"; Rec."No. of Locations assigned")
                {
                    ToolTip = 'Specifies the number of assigned locations.';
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

