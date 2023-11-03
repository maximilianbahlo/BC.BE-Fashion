/// <summary>
/// [price-management]
/// Modules: 
/// </summary>
page 5232622 "BET FN Posted Price Mgt"
{
    // BEDAV CZ Mai 2013 komplett überarbeitet
    // BEDAV USC 11.06.13 Anpassung für Entwicklungs-DB vorgenommen
    // BEDAV USC 22.09.15 - PageProperty "DeleteAllowed" auf "No" gesetzt (Sharepoint FehlerID 530)
    // BETERNA PhK 16.03.18 Action Errichte Druckauftrag

    Caption = 'Posted Price Management';
    DeleteAllowed = false;
    Editable = false;
    InsertAllowed = false;
    PageType = Document;
    SourceTable = "BET FN Posted Price Mgt Header";
    SourceTableView = sorting("No.");
    UsageCategory = None;

    layout
    {
        area(content)
        {
            group(General)
            {
                Caption = 'General';
                field("No."; Rec."No.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the No.';
                }
                field("Description"; Rec."Description")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Description';
                }
                field("Reduction Date"; Rec."Reduction Date")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Reduction Date.';
                }
                field("Posting Date"; Rec."Posting Date")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Posting Date.';
                    Editable = false;
                }
                field("Expected Inventory Sales Value"; Rec."Expected Inventory Sales Value")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Expected Inventory Sales Value.';
                }
                field("Expected Reduction Amount"; Rec."Expected Reduction Amount")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Expected Reduction Amount.';
                }
                field("Inventory Sales Value"; Rec."Inventory Sales Value")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the sales value of the inventory.';
                }
                field("Reduction Amount"; Rec."Reduction Amount")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Reduction Amount.';
                }
            }
            part(Subf; "BET FN Posted Price Mgt Subp")
            {
                ApplicationArea = All;
                SubPageLink = "Document No." = field("No.");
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
                    RunObject = Page "BET FN Price Mgt Entries";
                    RunPageLink = "Document No." = field("No.");
                    RunPageView = sorting("Entry No.");
                }
                action("Price Notifications")
                {
                    ApplicationArea = All;
                    Caption = 'Price Notifications';
                    Tooltip = 'Price Notifications';
                    Image = ExportMessage;
                    Visible = UsePriceNotifEntry;
                    RunObject = Page "BET FN Price Notif. Entries";
                    RunPageLink = "Document No." = field("Source Document No.");
                }
#pragma warning disable AL0432
                action("Location Messages")
                {
                    ApplicationArea = All;
                    Caption = 'Location Messages';
                    Tooltip = 'Location Messages';
                    Image = ExportMessage;
                    Visible = not UsePriceNotifEntry;
                    RunObject = Page "BET FN Price Mgt Locs";
                    RunPageLink = "Document No." = field("Source Document No.");
                }
#pragma warning restore AL0432
            }
        }
        area(Promoted)
        {
            group(Category_Process)
            {
                Caption = 'Process';

                actionref(Entries_Promoted; Entries)
                {
                }
                actionref("Price Notifications_Promoted"; "Price Notifications")
                {
                }
                actionref("Location Messages_Promoted"; "Location Messages")
                {
                }
            }
        }
    }
    trigger OnOpenPage()
    var
        BETFNHelpersSetup: Codeunit "BET FN Helpers - Setup";
        BETFNFashionSetup: Record "BET FN Fashion Setup";
    begin
        BETFNHelpersSetup.GetFashionSetup(BETFNFashionSetup);
        UsePriceNotifEntry := BETFNFashionSetup."Use Price Notif. Entry";
    end;

    var
        UsePriceNotifEntry: Boolean;
}

