/// <summary>
/// [pmde]
/// Modules:
/// </summary>
page 5407673 "BET FN MDE Activities"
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
                        RunObject = Page "BET FN MDE Scan Whse Receipt";
                        ToolTip = 'Record Whse. Receipt with MDE';
                    }
                    action("Put Away")
                    {
                        ApplicationArea = All;
                        Caption = 'Put Away';
                        Image = TileCyan;
                        RunObject = Page "BET FN MDE Put Away";
                        ToolTip = 'The Put Away process start with success posting Whse. Receipt.';
                    }
                    action("Free Picking")
                    {
                        ApplicationArea = All;
                        Caption = 'Free Picking';
                        Image = TileLightGreen;
                        RunObject = Page "BET FN MDE Free Take";
                        ToolTip = 'Entnahme eines Artikels auf eine Transportlagerplatz bzw. direkt auf das Ziellagerplatz.ENU=Picking a Item to the transport bin or directly to the target bin.';
                    }
                    action("Free Put-away")
                    {
                        ApplicationArea = All;
                        Caption = 'Free Put-away';
                        Image = TileLightGreen;
                        RunObject = Page "BET FN MDE Free Put Away";
                        ToolTip = 'Put Away a Item from the transport bin or directly from the bin."';
                    }
                    action("Picking (direct scan)")
                    {
                        ApplicationArea = All;
                        Caption = 'Picking (direct scan)';
                        Image = TileGreen;
                        RunObject = Page "BET FN MDE Pick Whse Activity";
                        ToolTip = 'Start MDE Picking ';
                        Visible = false;
                    }
                    action("Warehouse Pick (Choosen)")
                    {
                        ApplicationArea = All;
                        Caption = 'Warehouse Pick (Choosen)';
                        Image = TileGreen;
                        RunObject = Page "BET FN MDE Whse Pick Activs";
                        ToolTip = 'Overview over the status of Picking and the possibility to start the picking.';
                    }
                    action("Phys. Inventory")
                    {
                        ApplicationArea = All;
                        Caption = 'Phys. Inventory';
                        RunObject = Page "BET FN MDE Phys Invt Activ";
                        ToolTip = 'Start an inventory for bin inventory or inventory order.';
                        Image = TileViolet;
                    }
                    action("Warehouse Neg. Adjustment")
                    {
                        ApplicationArea = All;
                        Caption = 'Warehouse Neg. Adjustment';
                        RunObject = Page "BET FN MDE Warehouse Cor";
                        RunPageMode = View;
                        ToolTip = 'Record a postive or a negative Warehouse adjustment. ';
                        Image = TileBlue;
                    }
                    action(Information)
                    {
                        ApplicationArea = All;
                        Caption = 'Information';
                        Image = TileHelp;
                        RunObject = Page "BET FN MDE Information";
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

