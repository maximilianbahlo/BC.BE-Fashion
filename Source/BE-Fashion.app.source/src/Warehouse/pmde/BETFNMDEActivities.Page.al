/// <summary>
/// [pmde]
/// Modules:
/// </summary>
page 5407673 "BET FN MDE Activities"
{
    Caption = 'Activities';
    PageType = CardPart;
    ApplicationArea = All;
    Extensible = true;

    layout
    {
        area(Content)
        {
            cuegroup(Control5079201)
            {
                ShowCaption = false;

                actions
                {
                    action("Record Whse. Receipt")
                    {
                        Caption = 'Record Whse. Receipt';
                        Image = TileLemon;
                        RunObject = page "BET FN MDE Scan Whse Receipt";
                        ToolTip = 'Record Whse. Receipt with MDE';
                    }
                    action("Put Away")
                    {
                        Caption = 'Put Away';
                        Image = TileCyan;
                        RunObject = page "BET FN MDE Put Away";
                        ToolTip = 'The Put Away process start with success posting Whse. Receipt.';
                    }
                    action("Free Picking")
                    {
                        Caption = 'Free Picking';
                        Image = TileLightGreen;
                        RunObject = page "BET FN MDE Free Take";
                        ToolTip = 'Entnahme eines Artikels auf eine Transportlagerplatz bzw. direkt auf das Ziellagerplatz.ENU=Picking a Item to the transport bin or directly to the target bin.';
                    }
                    action("Free Put-away")
                    {
                        Caption = 'Free Put-away';
                        Image = TileLightGreen;
                        RunObject = page "BET FN MDE Free Put Away";
                        ToolTip = 'Put Away a Item from the transport bin or directly from the bin."';
                    }
                    action("Picking (direct scan)")
                    {
                        Caption = 'Picking (direct scan)';
                        Image = TileGreen;
                        RunObject = page "BET FN MDE Pick Whse Activity";
                        ToolTip = 'Start MDE Picking ';
                        Visible = false;
                    }
                    action("Warehouse Pick (Choosen)")
                    {
                        Caption = 'Warehouse Pick (Choosen)';
                        Image = TileGreen;
                        RunObject = page "BET FN MDE Whse Pick Activs";
                        ToolTip = 'Overview over the status of Picking and the possibility to start the picking.';
                    }
                    action("Phys. Inventory")
                    {
                        Caption = 'Phys. Inventory';
                        RunObject = page "BET FN MDE Phys Invt Activ";
                        ToolTip = 'Start an inventory for bin inventory or inventory order.';
                        Image = TileViolet;
                    }
                    action("Warehouse Neg. Adjustment")
                    {
                        Caption = 'Warehouse Neg. Adjustment';
                        RunObject = page "BET FN MDE Warehouse Cor";
                        RunPageMode = Edit;
                        ToolTip = 'Record a postive or a negative Warehouse adjustment. ';
                        Image = TileBlue;
                    }
                    action(Information)
                    {
                        Caption = 'Information';
                        Image = TileHelp;
                        RunObject = page "BET FN MDE Information";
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

