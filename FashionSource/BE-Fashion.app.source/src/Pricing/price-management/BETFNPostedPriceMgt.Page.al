/// <summary>
/// [price-management]
/// Modules: 
/// </summary>
page 5232622 "BET FN Posted Price Mgt"
{

    Caption = 'Posted Price Management';
    DeleteAllowed = false;
    Editable = false;
    InsertAllowed = false;
    PageType = Document;
    SourceTable = "BET FN Posted Price Mgt Header";
    SourceTableView = sorting("No.");
    UsageCategory = None;
    ApplicationArea = All;
    Extensible = true;
    Permissions = tabledata "BET FN Fashion Setup" = r;

    layout
    {
        area(Content)
        {
            group(General)
            {
                Caption = 'General';
                field("No."; Rec."No.")
                {
                }
                field(Description; Rec.Description)
                {
                }
                field("Reduction Date"; Rec."Reduction Date")
                {
                }
                field("Posting Date"; Rec."Posting Date")
                {
                    Editable = false;
                }
                field("Expected Inventory Sales Value"; Rec."Expected Inventory Sales Value")
                {
                }
                field("Expected Reduction Amount"; Rec."Expected Reduction Amount")
                {
                }
                field("Inventory Sales Value"; Rec."Inventory Sales Value")
                {
                }
                field("Reduction Amount"; Rec."Reduction Amount")
                {
                }
                field(PriceCorrection; Rec."Price Correction")
                {
                }
                field("Use Rounded Prices"; Rec."Use Rounded Prices")
                {
                }
                field("Rounded Price Code"; Rec."Rounded Price Code")
                {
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
                    RunObject = page "BET FN Price Notif. Entries";
                    RunPageLink = "Document No." = field("Source Document No.");
                }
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
            }
        }
    }
}