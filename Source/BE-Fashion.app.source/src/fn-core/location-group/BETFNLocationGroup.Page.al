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
        area(content)
        {
            repeater(Control5079206)
            {
                ShowCaption = false;
                field("Code"; Rec.Code)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the location group code.';
                }
                field(Description; Rec.Description)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the description of the location group.';
                }
                field("No. of Locations assigned"; Rec."No. of Locations assigned")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the number of assigned locations.';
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
        area(navigation)
        {
            group("&Locationgroup")
            {
                Caption = 'Locationgroup';
                action(Locations)
                {
                    ApplicationArea = All;
                    Tooltip = 'Locations';
                    Caption = 'Locations';
                    Image = View;
                    RunObject = Page "BET FN Location Assigned";
                    RunPageLink = "Location Group Code" = FIELD(Code);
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

