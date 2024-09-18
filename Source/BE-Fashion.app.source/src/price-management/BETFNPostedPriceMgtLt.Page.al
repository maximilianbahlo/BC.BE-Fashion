/// <summary>
/// [price-management]
/// Modules: 
/// </summary>
page 5232621 "BET FN Posted Price Mgt Lt"
{
    // BEDAV CZ Mai 2013 komplett überarbeitet
    // BEDAV USC 11.06.13 Anpassung für Entwicklungs-DB vorgenommen

    ApplicationArea = All;
    Caption = 'Posted Price Managements';
    CardPageId = "BET FN Posted Price Mgt";
    Editable = false;
    PageType = List;
    SourceTable = "BET FN Posted Price Mgt Header";
    UsageCategory = History;

    layout
    {
        area(Content)
        {
            repeater(Control5079208)
            {
                ShowCaption = false;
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
                }
                field("Reduction Amount"; Rec."Reduction Amount")
                {
                    ToolTip = 'Specifies the Reduction Amount.';
                }
                field("Inventory Sales Value"; Rec."Inventory Sales Value")
                {
                    ToolTip = 'Specifies the sales value of the inventory.';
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
                    ObsoleteReason = 'Page BET FN Price Mgt Locs has been removed.';
                    ObsoleteTag = '24.0';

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

