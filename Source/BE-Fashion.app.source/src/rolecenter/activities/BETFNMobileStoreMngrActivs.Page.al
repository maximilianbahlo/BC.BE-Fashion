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
                    action("Item Request")
                    {
                        ApplicationArea = All;
                        Caption = 'Create Item Request';
                        ToolTip = 'Create item request.';
                        Image = TileBlue;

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
        }
    }
}
