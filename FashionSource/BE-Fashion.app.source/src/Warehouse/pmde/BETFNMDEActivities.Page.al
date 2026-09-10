/// <summary>
/// [pmde]
/// Modules:
///
/// FEATURE FLAG: The four MDE scan processes (Record Whse. Receipt, Put Away,
/// Free Picking, Free Put-away) are opened depending on the setup field
/// "BET FN BE Warehouse Setup"."Use Universal Scan Page", either via the new,
/// parameterizable "BET FN Universal Scan Page" or still via the respective
/// process-specific original page. This allows a gradual rollout without
/// removing the original pages - see IsUniversalScanPageEnabled() below.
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
                        ToolTip = 'Record Whse. Receipt with MDE';

                        trigger OnAction()
                        var
                            BETFNUniversalScanPage: Page "BET FN Universal Scan Page";
                        begin
                            if IsUniversalScanPageEnabled() then begin
                                BETFNUniversalScanPage.SetProcessType(Enum::"BET FN Universal Scan Process"::"Scan Warehouse Receipt");
                                BETFNUniversalScanPage.Run();
                            end else
                                Page.Run(Page::"BET FN MDE Scan Whse Receipt");
                        end;
                    }
                    action("Put Away")
                    {
                        Caption = 'Put Away';
                        Image = TileCyan;
                        ToolTip = 'The Put Away process start with success posting Whse. Receipt.';

                        trigger OnAction()
                        var
                            BETFNUniversalScanPage: Page "BET FN Universal Scan Page";
                        begin
                            if IsUniversalScanPageEnabled() then begin
                                BETFNUniversalScanPage.SetProcessType(Enum::"BET FN Universal Scan Process"::"Put Away");
                                BETFNUniversalScanPage.Run();
                            end else
                                Page.Run(Page::"BET FN MDE Put Away");
                        end;
                    }
                    action("Free Picking")
                    {
                        Caption = 'Free Picking';
                        Image = TileLightGreen;
                        ToolTip = 'Entnahme eines Artikels auf eine Transportlagerplatz bzw. direkt auf das Ziellagerplatz.ENU=Picking a Item to the transport bin or directly to the target bin.';

                        trigger OnAction()
                        var
                            BETFNUniversalScanPage: Page "BET FN Universal Scan Page";
                        begin
                            if IsUniversalScanPageEnabled() then begin
                                BETFNUniversalScanPage.SetProcessType(Enum::"BET FN Universal Scan Process"::"Free Take");
                                BETFNUniversalScanPage.Run();
                            end else
                                Page.Run(Page::"BET FN MDE Free Take");
                        end;
                    }
                    action("Free Put-away")
                    {
                        Caption = 'Free Put-away';
                        Image = TileLightGreen;
                        ToolTip = 'Put Away a Item from the transport bin or directly from the bin."';
                        trigger OnAction()
                        var
                            BETFNUniversalScanPage: Page "BET FN Universal Scan Page";
                        begin
                            if IsUniversalScanPageEnabled() then begin
                                BETFNUniversalScanPage.SetProcessType(Enum::"BET FN Universal Scan Process"::"Free Put Away");
                                BETFNUniversalScanPage.Run();
                            end else
                                Page.Run(Page::"BET FN MDE Free Put Away");
                        end;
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
                        Caption = 'Warehouse Pick';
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
                        Caption = 'Warehouse Correction';
                        RunObject = page "BET FN MDE Whse Cor Selection";
                        ToolTip = 'Record a positive or a negative Warehouse adjustment.';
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

    /// <summary>
    /// Determines whether the universal scan page is enabled in warehouse setup.
    /// </summary>
    /// <returns>True if the universal scan page is enabled; otherwise false.</returns>
    local procedure IsUniversalScanPageEnabled(): Boolean
    var
        BETFNBEWarehouseSetup: Record "BET FN BE Warehouse Setup";
    begin
        BETFNBEWarehouseSetup.SetLoadFields("Use Universal Scan Page");
        BETFNBEWarehouseSetup.Get();
        exit(BETFNBEWarehouseSetup."Use Universal Scan Page");
    end;
}
