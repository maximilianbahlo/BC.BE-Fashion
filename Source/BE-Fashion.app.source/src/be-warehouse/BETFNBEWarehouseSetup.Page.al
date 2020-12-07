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

    Caption = 'BE.Warehouse Setup';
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
                field("Fashion Whse. Entry Posting"; "Fashion Whse. Entry Posting")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies if "Fashion Warehouse Entry Posting" is used.';
                }
                field("Unique Bin Code"; "Unique Bin Code")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies if the Bin Code must be unique.';
                }
                #region [pmde]
                group("Warehouse Correction")
                {
                    Caption = 'Warehouse Correction';
                    field("Item Jnl. Template Name"; "Item Jnl. Template Name")
                    {
                        ApplicationArea = All;
                    }
                    field("Item Jnl. Batch Name"; "Item Jnl. Batch Name")
                    {
                        ApplicationArea = All;
                    }
                    field("Whse. Cor. J. Template"; "Whse. Cor. J. Template")
                    {
                        ApplicationArea = All;
                    }
                    field("Whse. Cor. J. Batch Name"; "Whse. Cor. J. Batch Name")
                    {
                        ApplicationArea = All;
                    }
                }
                #endregion [pmde]
                field("Field Length Bin Level 1"; "Field Length Bin Level 1")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Field Length Bin Level 1.';
                }
                field("Field Length Bin Level 2"; "Field Length Bin Level 2")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Field Length Bin Level 2.';
                }
                field("Field Length Bin Level 3"; "Field Length Bin Level 3")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Field Length Bin Level 3.';
                }
                field("Field Length Bin Level 4"; "Field Length Bin Level 4")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Field Length Bin Level 4.';
                }
                field("Field Length Bin Level 5"; "Field Length Bin Level 5")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Field Length Bin Level 5.';
                }
                field("Field Length Bin Level 6"; "Field Length Bin Level 6")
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
                field("Max.Permitted Weight Deviation"; "Max.Permitted Weight Deviation")
                {
                    ApplicationArea = All;
                }
                field("Weight Shipment No Weight Che."; "Weight Shipment No Weight Che.")
                {
                    ApplicationArea = All;
                }
                field("Scan Code Weight"; "Scan Code Weight")
                {
                    ApplicationArea = All;
                }
            }
            group("Phone MDE Setups")
            {
                Caption = 'Phone MDE Setups';
                group(Single)
                {
                    Caption = 'Single';
                    field("MDE Default Shipping Unit"; "MDE Default Shipping Unit")
                    {
                        ApplicationArea = All;
                    }
                    field("No.of.Whse. Activity(Single)"; "No.of.Whse. Activity(Single)")
                    {
                    }
                }
                group(Multi)
                {
                    Caption = 'Multi';
                    field("Mulit Order Max.No.Of.Pos.Whse"; "Mulit Order Max.No.Of.Pos.Whse")
                    {
                        ApplicationArea = All;
                    }
                    field("Mulit Order Max.No.Of.Qty.Whse"; "Mulit Order Max.No.Of.Qty.Whse")
                    {
                        ApplicationArea = All;
                    }
                    field("No.of.Whse. Activity(Multi)"; "No.of.Whse. Activity(Multi)")
                    {
                        ApplicationArea = All;
                    }
                }
                group("One Item Order")
                {
                    Caption = 'One Item Order';
                    field("Activate One Item Orders"; "Activate One Item Orders")
                    {
                        ApplicationArea = All;
                    }
                    field("No. of. Order per Pick"; "No. of. Order per Pick")
                    {
                        ApplicationArea = All;
                    }
                    field("No.of.Whse. Activity(One Item)"; "No.of.Whse. Activity(One Item)")
                    {
                        ApplicationArea = All;
                    }
                }
                group(Inventory)
                {
                    Caption = 'Inventory';
                    field("MDE Whse. J. Template"; "MDE Whse. J. Template")
                    {
                        ApplicationArea = All;
                    }
                    field("MDE Whse. J. Batch Name"; "MDE Whse. J. Batch Name")
                    {
                        ApplicationArea = All;
                    }
                    field("Phys. Invt. W. T. Name"; "Phys. Invt. W. T. Name")
                    {
                        ApplicationArea = All;
                    }
                    field("Phys. Invt. W. B. Name"; "Phys. Invt. W. B. Name")
                    {
                        ApplicationArea = All;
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

