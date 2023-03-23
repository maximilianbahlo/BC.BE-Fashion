page 5581077 "BET FN Supplier Portal RC"
{
    PageType = RoleCenter;
    Caption = 'Supplier Portal';

    layout
    {
        area(RoleCenter)
        {
            group(Packages)
            {
                ShowCaption = false;
                part(ReceiptPackages; "BET FN Supplier Activities")
                {
                    ApplicationArea = All;
                }
            }
        }
    }

    actions
    {
        area(Processing)
        {
            group(Administration)
            {
                Caption = 'Administration';
                action("Package Preacquisition Setup")
                {
                    Caption = 'Package Preacquisition Setup';
                    ToolTip = 'Opens the Package Preacquisition Setup.';
                    ApplicationArea = All;
                    Image = InventorySetup;
                    RunObject = Page "BET FN Package Pre. Setup";
                }
            }
        }

        area(Embedding)
        {
            action("Package Preacquisitions")
            {
                Caption = 'Package Preacquisitions';
                ToolTip = 'Opens the list of package preacquisitions.';
                ApplicationArea = All;
                RunObject = Page "BET FN Package Preacquisitions";
            }

            action("Whse. Receipt Packages")
            {
                Caption = 'Warehouse Receipt Packages';
                ToolTip = 'Opens a list of warehouse receipt packages.';
                ApplicationArea = All;
                RunObject = Page "BET FN Whse. Receipt Packages";
            }

            action("BET FN Whse. Rcpt. Fr. Lists")
            {
                Caption = 'Warehouse Receipt Freight Lists';
                ToolTip = 'Opens a list of Warehouse Receipt Freight Lists.';
                ApplicationArea = All;
                RunObject = page "BET FN Whse. Rcpt. Fr. Lists";
            }
        }
    }
}