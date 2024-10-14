/// <summary>
/// [be-warehouse]
/// Modules: 
/// </summary>
page 5232650 "BET FN BE Warehouse Setup"
{
    // beterna SFI 26.04.20 diverse Felder gelöscht, siehe Tabelle
    // beterna THK 29.04.20 - "Phys. Invt. W. T. Name" und "Phys. Invt. W. B. Name" hinzugefügt #PMDE
    // beterna THK 06.05.20 - "Item Jnl. Template Name" und "Item Jnl. Batch Name" hinzugefügt
    //                      - "Whse. Cor. J. Template" und "Whse. Cor. J. Batch" hinzugefügt

    Caption = 'BE-Warehouse Setup';
    DeleteAllowed = false;
    InsertAllowed = false;
    PageType = Card;
    SourceTable = "BET FN BE Warehouse Setup";
    UsageCategory = Administration;
    ApplicationArea = All;

    layout
    {
        area(Content)
        {
            group(General)
            {
                Caption = 'General';
                field("Fashion Whse. Entry Posting"; Rec."Fashion Whse. Entry Posting")
                {
                    ToolTip = 'Specifies if "Fashion Warehouse Entry Posting" is used.';
                }
                field("Unique Bin Code"; Rec."Unique Bin Code")
                {
                    ToolTip = 'Specifies if the Bin Code must be unique.';
                }
                #region [pmde]
                group("Warehouse Correction")
                {
                    Caption = 'Warehouse Correction';
                    field("Item Jnl. Template Name"; Rec."Item Jnl. Template Name")
                    {
                        Caption = 'Item Journal Template Name';
                        ToolTip = 'Specifies the Item Journal Template Name.';
                    }
                    field("Item Jnl. Batch Name"; Rec."Item Jnl. Batch Name")
                    {
                        Caption = 'Item Journal Batch Name';
                        ToolTip = 'Specifies the Item Journal Batch Name.';
                    }
                    field("Whse. Cor. J. Template"; Rec."Whse. Cor. J. Template")
                    {
                        Caption = 'Warehouse Correction Journal Template';
                        ToolTip = 'Specifies the Warehouse Correction Journal Template.';
                    }
                    field("Whse. Cor. J. Batch Name"; Rec."Whse. Cor. J. Batch Name")
                    {
                        Caption = 'Warehouse Correction Journal Batch Name';
                        ToolTip = 'Specifies the Warehouse Correction Journal Batch Name.';
                    }
                }
                #endregion [pmde]
                field("Field Length Bin Level 1"; Rec."Field Length Bin Level 1")
                {
                    ToolTip = 'Specifies the Field Length Bin Level 1.';
                }
                field("Field Length Bin Level 2"; Rec."Field Length Bin Level 2")
                {
                    ToolTip = 'Specifies the Field Length Bin Level 2.';
                }
                field("Field Length Bin Level 3"; Rec."Field Length Bin Level 3")
                {
                    ToolTip = 'Specifies the Field Length Bin Level 3.';
                }
                field("Field Length Bin Level 4"; Rec."Field Length Bin Level 4")
                {
                    ToolTip = 'Specifies the Field Length Bin Level 4.';
                }
                field("Field Length Bin Level 5"; Rec."Field Length Bin Level 5")
                {
                    ToolTip = 'Specifies the Field Length Bin Level 5.';
                }
                field("Field Length Bin Level 6"; Rec."Field Length Bin Level 6")
                {
                    ToolTip = 'Specifies the Field Length Bin Level 6.';
                }
            }
            group("No. Series")
            {
                Caption = 'No. Series';
            }
            #region [pmde]
            group("Weight / Shipment")
            {
                Caption = 'Weight / Shipment';
                field("Play Conf. Sound"; Rec."Play Conf. Sound")
                {
                    ToolTip = 'Play confirm sound on Main Scan Page, when Barcode was sucessfully processed';
                }
                field("Play Error Sound"; Rec."Play Error Sound")
                {
                    ToolTip = 'Play sound in case of error scan in Main Scan Page';
                }
                field("Max.Permitted Weight Deviation"; Rec."Max.Permitted Weight Deviation")
                {
                    Caption = 'Max. Permitted Weight Deviation';
                    ToolTip = 'Specifies the Maximum Permitted Weight Deviation.';
                }
                field("Weight Shipment No Weight Che."; Rec."Weight Shipment No Weight Che.")
                {
                    Caption = 'Weight Shipment No. Weight Che.';
                    ToolTip = 'Weight Shipment No. Weight Che.';
                }
                field("Scan Code Weight"; Rec."Scan Code Weight")
                {
                    Caption = 'Scan Code Weight';
                    ToolTip = 'Specifies the Scan Code Weight.';
                }
                field("Main ScanPage enable Ident No."; Rec."Main ScanPage enable Ident No.")
                {
                    ToolTip = 'Specifies if Ident Nos. can be scanned.';
                }
                field("Main ScanPage enable Ref. No."; Rec."Main ScanPage enable Ref. No.")
                {
                    ToolTip = 'Specifies if Reference Nos. can be scanned.';
                }
                field("Main ScanPage Default ShipUnit"; Rec."Main ScanPage Default ShipUnit")
                {
                    ToolTip = 'Specifies if Shipping Unit has to be scanned (if empty) or is preset if the process does not require to distinguish between different shipping units.';
                }
                field("ShipScanPage Print Pack.DefLbl"; Rec."ShipScanPage Print Pack.DefLbl")
                {
                    ToolTip = 'Specifies if Default Label for Packages is automatically printed when a new package is created by the scanning process in the Whse. Shipment Scanpage (Main Scanpage).';
                }
                field("ShipScanPage select open Pack."; Rec."ShipScanPage select open Pack.")
                {
                    ToolTip = 'Shipment ScanPage automatically reselect the last open package if a Whse. Shipment is scanned. This is especially helpful if you reopen the scanpage to continue the work on a Whse. Shipment or you want to prevent the unintended creation of new packages if you do not have a bacode on your packages to reopen the latest open package for this Whse. Shipment.';
                }
            }
            group("Phone MDE Setups")
            {
                Caption = 'Phone MDE Setups';
                field("MDE Error as Confirm"; Rec."MDE Error as Confirm")
                {
                    ToolTip = 'Show Errors during MDE Process as confirm message';
                }
                field("MDE Disable Sound Feedback"; Rec."MDE Disable Sound Feedback")
                {
                    ToolTip = 'Specifies that a sound feedback should appear after scanning.';
                }
                field("Skip SumWhseRegDocument"; Rec."Skip SumWhseRegDocument")
                {
                    ToolTip = 'Specifies the value of the Skip Summarize Whse. Registered Document field.', Comment = '%';
                }
                group(Single)
                {
                    Caption = 'Single';
                    field("MDE Default Shipping Unit"; Rec."MDE Default Shipping Unit")
                    {
                        Caption = 'MDE Default Shipping Unit';
                        ToolTip = 'Specifies the MDE Default Shipping Unit.';
                    }
                    field("No.of.Whse. Activity(Single)"; Rec."No.of.Whse. Activity(Single)")
                    {
                        Caption = 'No. of Warehouse Activity (Single)';
                        ToolTip = 'Specifies the number of warehouse activity (single).';
                    }
                }
                group(Multi)
                {
                    Caption = 'Multi';
                    field("Mulit Order Max.No.Of.Pos.Whse"; Rec."Mulit Order Max.No.Of.Pos.Whse")
                    {
                        Caption = 'Multi Order Maximum No. of Pos. Warehouse';
                        ToolTip = 'Specifies the Multi Order Maximum Number of Pos Warehouse.';
                    }
                    field("Mulit Order Max.No.Of.Qty.Whse"; Rec."Mulit Order Max.No.Of.Qty.Whse")
                    {
                        Caption = 'Multi Order Maximum No. of Quantity Warehouse';
                        ToolTip = 'Specifies the Multi Order Maximum Number of Quantity Warehouse.';
                    }
                    field("No.of.Whse. Activity(Multi)"; Rec."No.of.Whse. Activity(Multi)")
                    {
                        Caption = 'No. of Warehouse Activity';
                        ToolTip = 'Specifies the number of warehouse activity (multi).';
                    }
                }
                group("One Item Order")
                {
                    Caption = 'One Item Order';
                    field("Activate One Item Orders"; Rec."Activate One Item Orders")
                    {
                        Caption = 'Activate One Item Orders';
                        ToolTip = 'Specifies whether to activate one item orders.';
                    }
                    field("No. of. Order per Pick"; Rec."No. of. Order per Pick")
                    {
                        Caption = 'No. of Order per Pick';
                        ToolTip = 'Specifies the number of order per pick.';
                    }
                    field("No.of.Whse. Activity(One Item)"; Rec."No.of.Whse. Activity(One Item)")
                    {
                        Caption = 'No. of Warehouse Activities (One Item)';
                        ToolTip = 'Specifies the number of warehouse activity (one item).';
                    }
                }
                group(Inventory)
                {
                    Caption = 'Inventory';
                    field("MDE Whse. J. Template"; Rec."MDE Whse. J. Template")
                    {
                        Caption = 'MDE Warehouse Journal Template';
                        ToolTip = 'Specifies the MDE Warehouse Journal Template.';
                        LookupPageId = "Whse. Journal Templates";
                    }
                    field("MDE Whse. J. Batch Name"; Rec."MDE Whse. J. Batch Name")
                    {
                        Caption = 'MDE Warehouse Journal Batch Name';
                        ToolTip = 'Specifies the MDE Warehouse Journal Batch Name.';
                    }
                    field("Phys. Invt. W. T. Name"; Rec."Phys. Invt. W. T. Name")
                    {
                        Caption = 'Physical Inventory Warehouse Template Name';
                        ToolTip = 'Specifies the Physical Inventory Warehouse Template Name.';
                    }
                    field("Phys. Invt. W. B. Name"; Rec."Phys. Invt. W. B. Name")
                    {
                        Caption = 'Physical Inventory Warehouse Batch Name';
                        ToolTip = 'Specifies the Physical Inventory Warehouse Batch Name.';
                    }
                }
                #endregion [pmde]
            }
        }
    }

    trigger OnOpenPage()
    var
        BEWarehouseSetup_LT: Record "BET FN BE Warehouse Setup";
    begin
        if not BEWarehouseSetup_LT.Get() then begin
            BEWarehouseSetup_LT.Init();
            BEWarehouseSetup_LT.Insert();
        end;
    end;
}

