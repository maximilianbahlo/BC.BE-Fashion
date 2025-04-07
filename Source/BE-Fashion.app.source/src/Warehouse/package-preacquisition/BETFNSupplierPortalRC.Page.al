page 5581077 "BET FN Supplier Portal RC"
{
    PageType = RoleCenter;
    Caption = 'Supplier Portal';
    ApplicationArea = All;
    Extensible = true;

    layout
    {
        area(RoleCenter)
        {
            group(Packages)
            {
                ShowCaption = false;
                part(ReceiptPackages; "BET FN Supplier Activities")
                {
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
                    Image = InventorySetup;
                    RunObject = page "BET FN Package Pre. Setup";
                }
            }
        }

        area(Embedding)
        {
            action("Package Preacquisitions")
            {
                Caption = 'Package Preacquisitions';
                ToolTip = 'Opens the list of package preacquisitions.';
                RunObject = page "BET FN Package Preacquisitions";
            }

            action("Whse. Receipt Packages")
            {
                Caption = 'Warehouse Receipt Packages';
                ToolTip = 'Opens a list of warehouse receipt packages.';
                RunObject = page "BET FN Whse. Receipt Packages";
            }

            action("BET FN Whse. Rcpt. Fr. Lists")
            {
                Caption = 'Warehouse Receipt Freight Lists';
                ToolTip = 'Opens a list of Warehouse Receipt Freight Lists.';
                RunObject = page "BET FN Whse. Rcpt. Fr. Lists";
            }
        }
    }
}