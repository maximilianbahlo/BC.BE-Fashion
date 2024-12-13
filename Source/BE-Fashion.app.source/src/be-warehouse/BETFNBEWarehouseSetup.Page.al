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
                }
                field("Unique Bin Code"; Rec."Unique Bin Code")
                {
                }
                #region [pmde]
                group("Warehouse Correction")
                {
                    Caption = 'Warehouse Correction';
                    field("Item Jnl. Template Name"; Rec."Item Jnl. Template Name")
                    {
                        ObsoleteState = Pending;
                        ObsoleteReason = 'AB#25696 Pending - not needed, no calls';
                        ObsoleteTag = '25.1';
                        Caption = 'Item Journal Template Name';
                    }
                    field("Item Jnl. Batch Name"; Rec."Item Jnl. Batch Name")
                    {
                        ObsoleteState = Pending;
                        ObsoleteReason = 'AB#25696 Pending - not needed, no calls';
                        ObsoleteTag = '25.1';
                        Caption = 'Item Journal Batch Name';
                    }
                    field("Whse. Cor. J. Template"; Rec."Whse. Cor. J. Template")
                    {
                        Caption = 'Warehouse Correction Journal Template';
                    }
                    field("Whse. Cor. J. Batch Name"; Rec."Whse. Cor. J. Batch Name")
                    {
                        Caption = 'Warehouse Correction Journal Batch Name';
                    }
                }
                #endregion [pmde]
                field("Field Length Bin Level 1"; Rec."Field Length Bin Level 1")
                {
                }
                field("Field Length Bin Level 2"; Rec."Field Length Bin Level 2")
                {
                }
                field("Field Length Bin Level 3"; Rec."Field Length Bin Level 3")
                {
                }
                field("Field Length Bin Level 4"; Rec."Field Length Bin Level 4")
                {
                }
                field("Field Length Bin Level 5"; Rec."Field Length Bin Level 5")
                {
                }
                field("Field Length Bin Level 6"; Rec."Field Length Bin Level 6")
                {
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
                }
                field("Play Error Sound"; Rec."Play Error Sound")
                {
                }
                field("Max.Permitted Weight Deviation"; Rec."Max.Permitted Weight Deviation")
                {
                    Caption = 'Max. Permitted Weight Deviation';
                }
                field("Weight Shipment No Weight Che."; Rec."Weight Shipment No Weight Che.")
                {
                    Caption = 'Weight Shipment No. Weight Che.';
                }
                field("Scan Code Weight"; Rec."Scan Code Weight")
                {
                    Caption = 'Scan Code Weight';
                }
                field("Main ScanPage enable Ident No."; Rec."Main ScanPage enable Ident No.")
                {
                }
                field("Main ScanPage enable Ref. No."; Rec."Main ScanPage enable Ref. No.")
                {
                }
                field("Main ScanPage Default ShipUnit"; Rec."Main ScanPage Default ShipUnit")
                {
                }
                field("ShipScanPage Print Pack.DefLbl"; Rec."ShipScanPage Print Pack.DefLbl")
                {
                }
                field("ShipScanPage select open Pack."; Rec."ShipScanPage select open Pack.")
                {
                }
            }
            group("Phone MDE Setups")
            {
                Caption = 'Phone MDE Setups';
                field("MDE Error as Confirm"; Rec."MDE Error as Confirm")
                {
                }
                field("MDE Disable Sound Feedback"; Rec."MDE Disable Sound Feedback")
                {
                }
                field("Skip SumWhseRegDocument"; Rec."Skip SumWhseRegDocument")
                {
                }
                group(Single)
                {
                    Caption = 'Single';
                    field("MDE Default Shipping Unit"; Rec."MDE Default Shipping Unit")
                    {
                        Caption = 'MDE Default Shipping Unit';
                    }
                    field("No.of.Whse. Activity(Single)"; Rec."No.of.Whse. Activity(Single)")
                    {
                        Caption = 'No. of Warehouse Activity (Single)';
                    }
                }
                group(Multi)
                {
                    Caption = 'Multi';
                    field("Mulit Order Max.No.Of.Pos.Whse"; Rec."Mulit Order Max.No.Of.Pos.Whse")
                    {
                        Caption = 'Multi Order Maximum No. of Pos. Warehouse';
                    }
                    field("Mulit Order Max.No.Of.Qty.Whse"; Rec."Mulit Order Max.No.Of.Qty.Whse")
                    {
                        Caption = 'Multi Order Maximum No. of Quantity Warehouse';
                    }
                    field("No.of.Whse. Activity(Multi)"; Rec."No.of.Whse. Activity(Multi)")
                    {
                        Caption = 'No. of Warehouse Activity';
                    }
                }
                group("One Item Order")
                {
                    Caption = 'One Item Order';
                    field("Activate One Item Orders"; Rec."Activate One Item Orders")
                    {
                        Caption = 'Activate One Item Orders';
                    }
                    field("No. of. Order per Pick"; Rec."No. of. Order per Pick")
                    {
                        Caption = 'No. of Order per Pick';
                    }
                    field("No.of.Whse. Activity(One Item)"; Rec."No.of.Whse. Activity(One Item)")
                    {
                        Caption = 'No. of Warehouse Activities (One Item)';
                    }
                }
                group(Inventory)
                {
                    Caption = 'Inventory';
                    field("MDE Whse. J. Template"; Rec."MDE Whse. J. Template")
                    {
                        Caption = 'MDE Warehouse Journal Template';
                        LookupPageId = "Whse. Journal Templates";
                    }
                    field("MDE Whse. J. Batch Name"; Rec."MDE Whse. J. Batch Name")
                    {
                        Caption = 'MDE Warehouse Journal Batch Name';
                    }
                    field("Phys. Invt. W. T. Name"; Rec."Phys. Invt. W. T. Name")
                    {
                        Caption = 'Physical Inventory Warehouse Template Name';
                    }
                    field("Phys. Invt. W. B. Name"; Rec."Phys. Invt. W. B. Name")
                    {
                        Caption = 'Physical Inventory Warehouse Batch Name';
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

