/// <summary>
/// [lot]
/// Modules: 
/// </summary>
page 5079213 "BET FN Lot List"
{
    // BEDAV THK 14.04.16 - Ticket 665: Überarbeitung Lot-Datenmodell

    ApplicationArea = All;
    UsageCategory = Administration;
    Caption = 'Lot List';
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
                field("Item No."; "Item No.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Item No.';
                }
                field("Lot Code"; "Lot Code")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Lot Code.';
                }
                field("Lot Description"; "Lot Description")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Lot Description.';
                }
                field("Size Run Group"; "Size Run Group")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Size Run Group.';
                }
                field("Size Run"; "Size Run")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Size Run.';
                }
                field("Shop Class Code"; "Shop Class Code")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Shop Class Code.';
                }
                field("Lot Type"; "Lot Type")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Lot Type.';
                }
                field("No. of Colours"; "No. of Colours")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the number of Colours.';
                }
                field("Total Quantity (Base)"; "Total Quantity (Base)")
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
}

