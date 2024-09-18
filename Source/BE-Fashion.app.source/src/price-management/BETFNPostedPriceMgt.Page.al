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
    ApplicationArea = All;

    layout
    {
        area(Content)
        {
            group(General)
            {
                Caption = 'General';
                field("No."; Rec."No.")
                {
                    ToolTip = 'Specifies the No.';
                }
                field(Description; Rec.Description)
                {
                    ToolTip = 'Specifies the Description';
                }
                field("Reduction Date"; Rec."Reduction Date")
                {
                    ToolTip = 'Specifies the Reduction Date.';
                }
                field("Posting Date"; Rec."Posting Date")
                {
                    ToolTip = 'Specifies the Posting Date.';
                    Editable = false;
                }
                field("Expected Inventory Sales Value"; Rec."Expected Inventory Sales Value")
                {
                    ToolTip = 'Specifies the Expected Inventory Sales Value.';
                }
                field("Expected Reduction Amount"; Rec."Expected Reduction Amount")
                {
                    ToolTip = 'Specifies the Expected Reduction Amount.';
                }
                field("Inventory Sales Value"; Rec."Inventory Sales Value")
                {
                    ToolTip = 'Specifies the sales value of the inventory.';
                }
                field("Reduction Amount"; Rec."Reduction Amount")
                {
                    ToolTip = 'Specifies the Reduction Amount.';
                }
                field(PriceCorrection; Rec."Price Correction")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the price correction.';
                }
                field("Use Rounded Prices"; Rec."Use Rounded Prices")
                {
                    ToolTip = 'Specifies the value of the Use Rounded Prices field.';
                }
                field("Rounded Price Code"; Rec."Rounded Price Code")
                {
                    ToolTip = 'Specifies the value of the Rounded Price Code field.';
                }
            }
            part(Subf; "BET FN Posted Price Mgt Subp")
            {
                SubPageLink = "Document No." = field("No.");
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
            group("Price Management")
            {
                Caption = 'Price Management';
                action(Entries)
                {
                    Caption = 'Posted Price Mgt. Entries';
                    ToolTip = 'Shows Posted Price Management Entries.';
                    Image = EntriesList;
                    RunObject = page "BET FN Price Mgt Entries";
                    RunPageLink = "Document No." = field("No.");
                    RunPageView = sorting("Entry No.");
                }
                action(StockValueEntries)
                {
                    ApplicationArea = All;
                    Caption = 'Stock Value Entries';
                    ToolTip = 'Shows Stock Value Entries.';
                    Image = EntriesList;
                    RunObject = page "BET FN Stock Value Entries";
                    RunPageLink = "Document No." = field("No.");
                    RunPageView = sorting("Entry No.");
                }
                action("Price Notifications")
                {
                    Caption = 'Price Notifications';
                    ToolTip = 'Price Notifications';
                    Image = ExportMessage;
                    Visible = UsePriceNotifEntry;
                    RunObject = page "BET FN Price Notif. Entries";
                    RunPageLink = "Document No." = field("Source Document No.");
                }
#pragma warning disable AL0432
                action("Location Messages")
                {
                    Caption = 'Location Messages';
                    ToolTip = 'Location Messages';
                    Image = ExportMessage;
                    Visible = false;
                    Enabled = false;
                    ObsoleteState = Pending;
                    ObsoleteTag = '24.0';
                    ObsoleteReason = 'Page BET FN Price Mgt Locs has been removed with 24.0.';

                    trigger OnAction()
                    begin
                        ;
                    end;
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
                actionref(StockValueEnties_Promoted; StockValueEntries)
                {
                }
                actionref("Price Notifications_Promoted"; "Price Notifications")
                {
                }
#pragma warning disable AL0432
                actionref("Location Messages_Promoted"; "Location Messages")
#pragma warning restore AL0432
                {
                    ObsoleteState = Pending;
                    ObsoleteReason = '#33542 Resolve warnings. Page BET FN Price Mgt Locs has been removed.';
                    ObsoleteTag = '24.4';
                    Visible = false;
                }
            }
        }
    }
    trigger OnOpenPage()
    var
        BETFNFashionSetup: Record "BET FN Fashion Setup";
        BETFNHelpersSetup: Codeunit "BET FN Helpers - Setup";
    begin
        BETFNHelpersSetup.GetFashionSetup(BETFNFashionSetup);
#pragma warning disable AL0432
        UsePriceNotifEntry := BETFNFashionSetup."Use Price Notif. Entry";
#pragma warning restore AL0432
    end;

    var
        UsePriceNotifEntry: Boolean;
}