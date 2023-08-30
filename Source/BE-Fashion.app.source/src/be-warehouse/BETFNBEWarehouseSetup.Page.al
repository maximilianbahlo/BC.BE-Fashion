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
        area(content)
        {
            group(General)
            {
                Caption = 'General';
                field("Fashion Whse. Entry Posting"; Rec."Fashion Whse. Entry Posting")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies if "Fashion Warehouse Entry Posting" is used.';
                }
                field("Unique Bin Code"; Rec."Unique Bin Code")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies if the Bin Code must be unique.';
                }
                #region [pmde]
                group("Warehouse Correction")
                {
                    Caption = 'Warehouse Correction';
                    field("Item Jnl. Template Name"; Rec."Item Jnl. Template Name")
                    {
                        ApplicationArea = All;
                        Caption = 'Item Journal Template Name';
                        ToolTip = 'Specifies the Item Journal Template Name.';
                    }
                    field("Item Jnl. Batch Name"; Rec."Item Jnl. Batch Name")
                    {
                        ApplicationArea = All;
                        Caption = 'Item Journal Batch Name';
                        ToolTip = 'Specifies the Item Journal Batch Name.';
                    }
                    field("Whse. Cor. J. Template"; Rec."Whse. Cor. J. Template")
                    {
                        ApplicationArea = All;
                        Caption = 'Warehouse Correction Journal Template';
                        ToolTip = 'Specifies the Warehouse Correction Journal Template.';
                    }
                    field("Whse. Cor. J. Batch Name"; Rec."Whse. Cor. J. Batch Name")
                    {
                        ApplicationArea = All;
                        Caption = 'Warehouse Correction Journal Batch Name';
                        ToolTip = 'Specifies the Warehouse Correction Journal Batch Name.';
                    }
                }
                #endregion [pmde]
                field("Field Length Bin Level 1"; Rec."Field Length Bin Level 1")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Field Length Bin Level 1.';
                }
                field("Field Length Bin Level 2"; Rec."Field Length Bin Level 2")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Field Length Bin Level 2.';
                }
                field("Field Length Bin Level 3"; Rec."Field Length Bin Level 3")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Field Length Bin Level 3.';
                }
                field("Field Length Bin Level 4"; Rec."Field Length Bin Level 4")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Field Length Bin Level 4.';
                }
                field("Field Length Bin Level 5"; Rec."Field Length Bin Level 5")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Field Length Bin Level 5.';
                }
                field("Field Length Bin Level 6"; Rec."Field Length Bin Level 6")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Field Length Bin Level 6.';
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
                    ApplicationArea = All;
                    Caption = 'Max. Permitted Weight Deviation';
                    ToolTip = 'Specifies the Maximum Permitted Weight Deviation.';
                }
                field("Weight Shipment No Weight Che."; Rec."Weight Shipment No Weight Che.")
                {
                    ApplicationArea = All;
                    Caption = 'Weight Shipment No. Weight Che.';
                    ToolTip = 'Weight Shipment No. Weight Che.';
                }
                field("Scan Code Weight"; Rec."Scan Code Weight")
                {
                    ApplicationArea = All;
                    Caption = 'Scan Code Weight';
                    ToolTip = 'Specifies the Scan Code Weight.';
                }
            }
            group("Phone MDE Setups")
            {
                Caption = 'Phone MDE Setups';
                field("MDE Error as Confirm"; Rec."MDE Error as Confirm")
                {
                    ToolTip = 'Show Errors during MDE Process as confirm message';
                    ApplicationArea = All;
                }
                field("MDE Disable Sound Feedback"; Rec."MDE Disable Sound Feedback")
                {
                    ToolTip = 'Specifies that a sound feedback should appear after scanning.';
                    ApplicationArea = All;
                }
                group(Single)
                {
                    Caption = 'Single';
                    field("MDE Default Shipping Unit"; Rec."MDE Default Shipping Unit")
                    {
                        ApplicationArea = All;
                        Caption = 'MDE Default Shipping Unit';
                        ToolTip = 'Specifies the MDE Default Shipping Unit.';
                    }
                    field("No.of.Whse. Activity(Single)"; Rec."No.of.Whse. Activity(Single)")
                    {
                        ApplicationArea = All;
                        Caption = 'No. of Warehouse Activity (Single)';
                        ToolTip = 'Specifies the number of warehouse activity (single).';
                    }
                }
                group(Multi)
                {
                    Caption = 'Multi';
                    field("Mulit Order Max.No.Of.Pos.Whse"; Rec."Mulit Order Max.No.Of.Pos.Whse")
                    {
                        ApplicationArea = All;
                        Caption = 'Multi Order Maximum No. of Pos. Warehouse';
                        ToolTip = 'Specifies the Multi Order Maximum Number of Pos Warehouse.';
                    }
                    field("Mulit Order Max.No.Of.Qty.Whse"; Rec."Mulit Order Max.No.Of.Qty.Whse")
                    {
                        ApplicationArea = All;
                        Caption = 'Multi Order Maximum No. of Quantity Warehouse';
                        ToolTip = 'Specifies the Multi Order Maximum Number of Quantity Warehouse.';
                    }
                    field("No.of.Whse. Activity(Multi)"; Rec."No.of.Whse. Activity(Multi)")
                    {
                        ApplicationArea = All;
                        Caption = 'No. of Warehouse Activity';
                        ToolTip = 'Specifies the number of warehouse activity (multi).';
                    }
                }
                group("One Item Order")
                {
                    Caption = 'One Item Order';
                    field("Activate One Item Orders"; Rec."Activate One Item Orders")
                    {
                        ApplicationArea = All;
                        Caption = 'Activate One Item Orders';
                        ToolTip = 'Specifies whether to activate one item orders.';
                    }
                    field("No. of. Order per Pick"; Rec."No. of. Order per Pick")
                    {
                        ApplicationArea = All;
                        Caption = 'No. of Order per Pick';
                        ToolTip = 'Specifies the number of order per pick.';
                    }
                    field("No.of.Whse. Activity(One Item)"; Rec."No.of.Whse. Activity(One Item)")
                    {
                        ApplicationArea = All;
                        Caption = 'No. of Warehouse Activities (One Item)';
                        ToolTip = 'Specifies the number of warehouse activity (one item).';
                    }
                }
                group(Inventory)
                {
                    Caption = 'Inventory';
                    field("MDE Whse. J. Template"; Rec."MDE Whse. J. Template")
                    {
                        ApplicationArea = All;
                        Caption = 'MDE Warehouse Journal Template';
                        ToolTip = 'Specifies the MDE Warehouse Journal Template.';
                    }
                    field("MDE Whse. J. Batch Name"; Rec."MDE Whse. J. Batch Name")
                    {
                        ApplicationArea = All;
                        Caption = 'MDE Warehouse Journal Batch Name';
                        ToolTip = 'Specifies the MDE Warehouse Journal Batch Name.';
                    }
                    field("Phys. Invt. W. T. Name"; Rec."Phys. Invt. W. T. Name")
                    {
                        ApplicationArea = All;
                        Caption = 'Physical Inventory Warehouse Template Name';
                        ToolTip = 'Specifies the Physical Inventory Warehouse Template Name.';
                    }
                    field("Phys. Invt. W. B. Name"; Rec."Phys. Invt. W. B. Name")
                    {
                        ApplicationArea = All;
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

