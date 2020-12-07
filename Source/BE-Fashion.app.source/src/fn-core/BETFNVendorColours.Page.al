/// <summary>
/// [fn-core]
/// Modules: 
/// </summary>
page 5079214 "BET FN Vendor Colours"
{
    // BEDAV USC 14.10.15
    // beterna DAN 09.11.17 #1024 Kreditorfarbe als Interne Farbe

    ApplicationArea = All;
    UsageCategory = Administration;
    Caption = 'Vendor Colours';
    PageType = List;
    SourceTable = "BET FN Vendor Colour";

    layout
    {
        area(content)
        {
            repeater(Control1117300000)
            {
                // ShowCaption = false;
                field("Vendor No."; "Vendor No.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Vendor No.';
                }
                field("Vendor Colour Code"; "Vendor Colour Code")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Vendor Colour Code.';
                }
                field("Vendor Colour Description"; "Vendor Colour Description")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Vendor Colour Description.';
                }
                field("Colour Code"; "Colour Code")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Colour Code.';
                }
                field("Statistic Colour Code"; "Statistic Colour Code")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Statistic Colour Code.';
                    Visible = (NOT UseVendorColourInternal_G);
                }
                field("Edit Statistic Colour Code"; "Edit Statistic Colour Code")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Edit Statistic Colour Code.';
                    Visible = UseVendorColourInternal_G;

                    trigger OnValidate()
                    begin
                        CurrPage.Update(true);
                    end;
                }
                field("Statistic Colour Description"; "Statistic Colour Description")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Statistic Colour Description.';
                    Visible = UseVendorColourInternal_G;
                }
            }
        }
        area(factboxes)
        {
            systempart(Control1900383207; Links)
            {
                ApplicationArea = All;
                Visible = false;
            }
            systempart(Control1905767507; Notes)
            {
                ApplicationArea = All;
                Visible = true;
            }
        }
    }

    actions
    {
    }

    trigger OnInit()
    var
        FashionSetup_LT: Record "BET FN Fashion Setup";
    begin
        FashionSetup_LT.Get();
        UseVendorColourInternal_G := FashionSetup_LT."Use Vendor Colour as Internal";
    end;

    var
        UseVendorColourInternal_G: Boolean;
}

