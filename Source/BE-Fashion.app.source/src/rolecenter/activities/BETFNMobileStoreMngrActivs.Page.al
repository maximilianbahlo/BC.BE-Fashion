/// <summary>
/// [store-manager]
/// Modules:
/// </summary>
page 5232668 "BET FN Mobile Storemngr Activs"
{
    Caption = 'Activities';
    PageType = CardPart;
    SourceTable = "BET FN Store Mgt Cue";

    layout
    {
        area(content)
        {
            cuegroup("Item Managment")
            {
                Caption = 'Item Management';
                actions
                {
                    action("Manager")
                    {
                        ApplicationArea = All;
                        Caption = 'Item Information';
                        ToolTip = 'Item information.';
                        Image = TileViolet;
                        RunObject = Page "BET FN Mobile Item Search";
                        //RunPageMode = Edit;
                    }
                    action("Item Search")
                    {
                        ApplicationArea = All;
                        Caption = 'Item Search';
                        ToolTip = 'Search an item.';
                        Image = TileBlue;

                        RunObject = Page "BET FN Item Search";
                        RunPageMode = Edit;
                    }
                    action("Create Item Request")
                    {
                        ApplicationArea = All;
                        Caption = 'Create Item Request';
                        ToolTip = 'Create item request.';
                        Image = TileRed;

                        RunObject = Page "BET FN Item Request";
                        RunPageMode = Create;
                    }
                }
            }
            cuegroup("Tasks")
            {
                Caption = 'Tasks';
                actions
                {
                    action("Open Tasks")
                    {
                        ApplicationArea = All;
                        Caption = 'Open Tasks';
                        ToolTip = 'View a list of open tasks.';
                        Image = TileLightGreen;

                        RunObject = Page "BET FN Open Tasks";
                        RunPageMode = Edit;
                    }
                }

            }
            cuegroup("Contact")
            {
                Caption = 'Contact';
                actions
                {
                    action("Customer Search")
                    {
                        ApplicationArea = All;
                        Caption = 'Customer Search';
                        ToolTip = 'Search a Contact or Customer.';
                        Image = TileGreen;
                        RunObject = Page "BET FN Customer Search";
                    }
                    action("Create Contact")
                    {
                        ApplicationArea = All;
                        Caption = 'Create Contact';
                        ToolTip = 'Creates new Contact.';
                        Image = TileOrange;
                        RunObject = Page "BET FN Mobile Contact Creation";
                        RunPageMode = Create;
                    }
                }
            }
            cuegroup("Item Request")
            {
                Caption = 'Item Request';
                field("Item Request To Ship"; Rec."Item Request To Ship")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the amount of released transfer orders with an outstanding quantity for an item request.';
                    DrillDownPageID = "Transfer Orders";
                }
                field("Received not informed"; Rec."Received not informed")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the amount of item requests in which the customer has not been informed about the receipt of the item.';
                    DrillDownPageID = "BET FN Item Requests";
                }
                field("Canceled not informed"; Rec."Canceled not informed")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the amount of item requests in which the customer has not been informed about the cancellation.';
                    DrillDownPageID = "BET FN Item Requests";
                }
            }

        }
    }
}
