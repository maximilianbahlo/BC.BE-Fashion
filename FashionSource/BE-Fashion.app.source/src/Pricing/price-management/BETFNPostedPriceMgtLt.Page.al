/// <summary>
/// [price-management]
/// Modules: 
/// </summary>
page 5232621 "BET FN Posted Price Mgt Lt"
{
    AccessByPermission = tabledata "BET FN Price Mgt Header" = R;
    ApplicationArea = All;
    Caption = 'Posted Price Managements';
    CardPageId = "BET FN Posted Price Mgt";
    Editable = false;
    PageType = List;
    SourceTable = "BET FN Posted Price Mgt Header";
    UsageCategory = History;
    Extensible = true;

    layout
    {
        area(Content)
        {
            repeater(Control5079208)
            {
                ShowCaption = false;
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
                }
                field("Reduction Amount"; Rec."Reduction Amount")
                {
                }
                field("Inventory Sales Value"; Rec."Inventory Sales Value")
                {
                }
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
                    ToolTip = 'Shows Posted Price Mgt. Entries.';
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

