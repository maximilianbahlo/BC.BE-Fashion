/// <summary>
/// [pmde]
/// Modules: 
/// </summary>
/// <summary>
/// 
/// Modules: [pmde]
/// </summary>
page 5407673 "MDE Activities"
{
    Caption = 'Activities';
    PageType = CardPart;

    layout
    {
        area(content)
        {
            cuegroup(Control5079201)
            {
                ShowCaption = false;

                actions
                {
                    action("Record Whse. Receipt")
                    {
                        ApplicationArea = All;
                        Caption = 'Record Whse. Receipt';
                        Image = TileLemon;
                        RunObject = Page "MDE Scan Whse. Receipt";
                        ToolTip = 'Record Whse. Receipt with MDE';
                    }
                    action("Put Away")
                    {
                        ApplicationArea = All;
                        Caption = 'Put Away';
                        Image = TileCyan;
                        RunObject = Page "MDE Put Away";
                        ToolTip = 'The Put Away process start with success posting Whse. Receipt.';
                    }
                    action("Free Picking")
                    {
                        ApplicationArea = All;
                        Caption = 'Free Picking';
                        Image = TileLightGreen;
                        RunObject = Page "MDE Free Take";
                        ToolTip = 'Entnahme eines Artikels auf eine Transportlagerplatz bzw. direkt auf das Ziellagerplatz.ENU=Picking a Item to the transport bin or directly to the target bin.';
                    }
                    action("Free Put-away")
                    {
                        ApplicationArea = All;
                        Caption = 'Free Put-away';
                        Image = TileLightGreen;
                        RunObject = Page "MDE Free Put-away";
                        ToolTip = 'Put Away a Item from the transport bin or directly from the bin."';
                    }
                    action("Picking (direct scan)")
                    {
                        ApplicationArea = All;
                        Caption = 'Picking (direct scan)';
                        Image = TileGreen;
                        RunObject = Page "MDE Pick Whse. Activity";
                        ToolTip = 'Start MDE Picking ';
                        Visible = false;
                    }
                    action("Warehouse Pick (Choosen)")
                    {
                        ApplicationArea = All;
                        Caption = 'Warehouse Pick (Choosen)';
                        Image = TileGreen;
                        RunObject = Page "MDE Warehouse Pick Activities";
                        ToolTip = 'Overview over the status of Picking and the possibility to start the picking.';
                    }
                    action("Phys. Inventory")
                    {
                        ApplicationArea = All;
                        Caption = 'Phys. Inventory';
                        RunObject = Page "MDE Phys. Inventory Activities";
                        ToolTip = 'Start an inventory for bin inventory or inventory order.';
                    }
                    action("Warehouse Neg. Adjustment")
                    {
                        ApplicationArea = All;
                        Caption = 'Warehouse Neg. Adjustment';
                        RunObject = Page "MDE Warehouse Correction";
                        RunPageMode = View;
                        ToolTip = 'Record a postive or a negative Warehouse adjustment. ';
                    }
                    action(Information)
                    {
                        ApplicationArea = All;
                        Caption = 'Information';
                        Image = TileHelp;
                        RunObject = Page "MDE Information";
                        ToolTip = 'Overview about the Topic Logistic Information.';
                    }
                }
            }
        }
    }

    actions
    {
    }
}

