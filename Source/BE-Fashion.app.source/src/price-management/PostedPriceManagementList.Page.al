/// <summary>
/// [price-management]
/// Modules: 
/// </summary>
page 5232621 "Posted Price Management List"
{
    // BEDAV CZ Mai 2013 komplett überarbeitet
    // BEDAV USC 11.06.13 Anpassung für Entwicklungs-DB vorgenommen

    ApplicationArea = All;
    Caption = 'Posted Price Management List';
    CardPageID = "Posted Price Management";
    Editable = false;
    PageType = List;
    SourceTable = "Posted Price Management";
    UsageCategory = History;

    layout
    {
        area(content)
        {
            repeater(Control5079208)
            {
                ShowCaption = false;
                field("No."; "No.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the No.';
                }
                field("Reduction Date"; "Reduction Date")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Reduction Date.';
                }
                field("Posting Date"; "Posting Date")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Posting Date.';
                }
                field("Reduction Amount"; "Reduction Amount")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Reduction Amount.';
                }
                field("Inventory Sales Value"; "Inventory Sales Value")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the sales value of the inventory.';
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
            group("Price Management")
            {
                Caption = 'Price Management';
                action(Entries)
                {
                    ApplicationArea = All;
                    Caption = 'Entries';
                    Tooltip = 'Entries';
                    Image = EntriesList;
                    Promoted = true;
                    PromotedCategory = Process;
                    RunObject = Page "Price Management Entries";
                    RunPageLink = "Document No." = FIELD("No.");
                    RunPageView = SORTING("Entry No.");
                }
                action("Location Messages")
                {
                    ApplicationArea = All;
                    Caption = 'Location Messages';
                    Tooltip = 'Location Messages';
                    Image = ExportMessage;
                    Promoted = true;
                    PromotedOnly = true;
                    PromotedCategory = Process;
                    RunObject = Page "Price Management Locations";
                    RunPageLink = "Document No." = FIELD("Source Document No.");
                }
            }
        }
    }
}

