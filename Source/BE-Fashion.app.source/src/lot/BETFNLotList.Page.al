/// <summary>
/// [lot]
/// Modules: 
/// </summary>
page 5079213 "BET FN Lot List"
{
    // BEDAV THK 14.04.16 - Ticket 665: Überarbeitung Lot-Datenmodell

    ApplicationArea = All;
    UsageCategory = Lists;
    Caption = 'Lots';
    CardPageID = "BET FN Lot Card";
    DataCaptionFields = "Item No.", "Lot Code";
    Editable = false;
    PageType = List;
    SourceTable = "BET FN Lot Header";

    layout
    {
        area(content)
        {
            repeater(Control1)
            {
                ShowCaption = false;
                field("Item No."; Rec."Item No.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Item No.';
                }
                field("Lot Code"; Rec."Lot Code")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Lot Code.';
                }
                field("Lot Description"; Rec."Lot Description")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Lot Description.';
                }
                field("Size Run Group"; Rec."Size Run Group")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Size Run Group.';
                }
                field("Size Run"; Rec."Size Run")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Size Run.';
                }
                field("Shop Class Code"; Rec."Shop Class Code")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Shop Class Code.';
                }
                field("Lot Type"; Rec."Lot Type")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Lot Type.';
                }
                field("No. of Colours"; Rec."No. of Colours")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the number of Colours.';
                }
                field("Total Quantity (Base)"; Rec."Total Quantity (Base)")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Total Quantity (Base).';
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

