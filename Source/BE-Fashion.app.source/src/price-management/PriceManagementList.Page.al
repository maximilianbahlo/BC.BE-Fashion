/// <summary>
/// [price-management]
/// Modules: 
/// </summary>
page 5079251 "Price Management List"
{
    // BEDAV CZ Mai 2013 komplett überarbeitet
    // BEDAV USC 11.06.13 Anpassung für Entwicklungs-DB vorgenommen

    ApplicationArea = All;
    Caption = 'Price Management List';
    CardPageID = "Price Management";
    Editable = false;
    PageType = List;
    SourceTable = "Price Management";
    UsageCategory = Lists;

    layout
    {
        area(content)
        {
            repeater(Control5079210)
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
                field(Status; Status)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Status.';
                    Editable = false;
                }
                field("Created by User"; "Created by User")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the creating user.';
                }
                field("Creation Date"; "Creation Date")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Creation Date.';
                }
                field("Expected Reduction Amount"; "Expected Reduction Amount")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Expected Reduction Amount.';
                }
                field("Expected Inventory Sales Value"; "Expected Inventory Sales Value")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Expected Inventory Sales Value.';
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
                action("Detail Lines")
                {
                    ApplicationArea = All;
                    Caption = 'Detail Lines';
                    Tooltip = 'Detail Lines';
                    Image = AllLines;
                    Promoted = true;
                    PromotedOnly = true;
                    PromotedCategory = Process;
                    RunObject = Page "Price Management Detail Lines";
                    RunPageLink = "Document No." = FIELD("No.");
                    ShortCutKey = 'Ctrl+F5';
                }
            }
        }
    }
}

