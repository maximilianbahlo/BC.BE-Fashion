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
    CardPageId = "BET FN Lot Card";
    DataCaptionFields = "Item No.", "Lot Code";
    Editable = false;
    PageType = List;
    SourceTable = "BET FN Lot Header";

    layout
    {
        area(Content)
        {
            repeater(Control1)
            {
                ShowCaption = false;
                field("Item No."; Rec."Item No.")
                {
                }
                field("Lot Code"; Rec."Lot Code")
                {
                }
                field("Lot Description"; Rec."Lot Description")
                {
                }
                field("Size Run Group"; Rec."Size Run Group")
                {
                }
                field("Size Run"; Rec."Size Run")
                {
                }
                field("Shop Class Code"; Rec."Shop Class Code")
                {
                }
                field("Lot Type"; Rec."Lot Type")
                {
                }
                field("No. of Colours"; Rec."No. of Colours")
                {
                }
                field("Total Quantity (Base)"; Rec."Total Quantity (Base)")
                {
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

