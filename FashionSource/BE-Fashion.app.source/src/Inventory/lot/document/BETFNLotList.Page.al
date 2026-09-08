namespace BeTerna.Fashion.Inventory.Lot.Document;

page 5079213 "BET FN Lot List"
{
    AccessByPermission = tabledata "BET FN Lot Header" = r;
    ApplicationArea = All;
    UsageCategory = Lists;
    Caption = 'Lots';
    CardPageId = "BET FN Lot Card";
    DataCaptionFields = "Item No.", "Lot Code";
    Editable = false;
    PageType = List;
    SourceTable = "BET FN Lot Header";
    Extensible = true;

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

