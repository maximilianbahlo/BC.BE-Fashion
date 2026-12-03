/// <summary>
/// [be-warehouse]
/// Modules: 
/// </summary>
page 5232650 "BET FN BE Warehouse Setup"
{
    //                      - "Whse. Cor. J. Template" und "Whse. Cor. J. Batch" hinzugefügt

    Caption = 'BE-terna Warehouse Setup';
    DeleteAllowed = false;
    InsertAllowed = false;
    PageType = Card;
    SourceTable = "BET FN BE Warehouse Setup";
    UsageCategory = Administration;
    ApplicationArea = All;
    Extensible = true;
    Permissions = tabledata "BET FN BE Warehouse Setup" = ri;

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
                    Visible = false;
                    ObsoleteState = Pending;
                    ObsoleteReason = '#47111 Pending removal - Not used (29.1)';
                    ObsoleteTag = '27.1';
                }
                #region [pmde]
                group("Warehouse Correction")
                {
                    Caption = 'Warehouse Correction';
                    field("Whse. Cor. J. Template"; Rec."Whse. Cor. J. Template")
                    {
                    }
                    field("Whse. Cor. J. Batch Name"; Rec."Whse. Cor. J. Batch Name")
                    {
                    }
                }
                #endregion [pmde]
                field("Field Length Bin Level 1"; Rec."Field Length Bin Level 1")
                {
                    Visible = false;
                    ObsoleteState = Pending;
                    ObsoleteReason = '#37876 Pending removal - Not useful anymore (will be removed in 30.4)';
                    ObsoleteTag = '28.4';
                }
                field("Field Length Bin Level 2"; Rec."Field Length Bin Level 2")
                {
                    Visible = false;
                    ObsoleteState = Pending;
                    ObsoleteReason = '#37876 Pending removal - Not useful anymore (will be removed in 30.4)';
                    ObsoleteTag = '28.4';
                }
                field("Field Length Bin Level 3"; Rec."Field Length Bin Level 3")
                {
                    Visible = false;
                    ObsoleteState = Pending;
                    ObsoleteReason = '#37876 Pending removal - Not useful anymore (will be removed in 30.4)';
                    ObsoleteTag = '28.4';
                }
                field("Field Length Bin Level 4"; Rec."Field Length Bin Level 4")
                {
                    Visible = false;
                    ObsoleteState = Pending;
                    ObsoleteReason = '#37876 Pending removal - Not useful anymore (will be removed in 30.4)';
                    ObsoleteTag = '28.4';
                }
                field("Field Length Bin Level 5"; Rec."Field Length Bin Level 5")
                {
                    Visible = false;
                    ObsoleteState = Pending;
                    ObsoleteReason = '#37876 Pending removal - Not useful anymore (will be removed in 30.4)';
                    ObsoleteTag = '28.4';
                }
                field("Field Length Bin Level 6"; Rec."Field Length Bin Level 6")
                {
                    Visible = false;
                    ObsoleteState = Pending;
                    ObsoleteReason = '#37876 Pending removal - Not useful anymore (will be removed in 30.4)';
                    ObsoleteTag = '28.4';
                }
            }
            group("No. Series")
            {
                Caption = 'No. Series';
                ObsoleteState = Pending;
                ObsoleteReason = '#37876 Pending removal - Not used (will be removed in 30.4)';
                ObsoleteTag = '28.4';
            }
            #region [pmde]
            group("Phone MDE Setups")
            {
                Caption = 'Phone MDE Setups';

                group("MDE General")
                {
                    Caption = 'General';
                    field("Use Universal Scan Page"; Rec."Use Universal Scan Page")
                    {
                    }
                    field("Use Native Barcode Scanner"; Rec."Use Native Barcode Scanner")
                    {
                    }
                    field("MDE Error as Confirm"; Rec."MDE Error as Confirm")
                    {
                    }
                    field("MDE Disable Sound Feedback"; Rec."MDE Disable Sound Feedback")
                    {
                    }
                    field("Skip SumWhseRegDocument"; Rec."Skip SumWhseRegDocument")
                    {
                    }
                }

                group("Take and Place")
                {
                    Caption = 'Take and Place';
                    field("MDE Whse. J. Template"; Rec."MDE Whse. J. Template")
                    {
                    }
                    field("MDE Whse. J. Batch Name"; Rec."MDE Whse. J. Batch Name")
                    {
                    }
                }

                group(Inventory)
                {
                    Caption = 'Physical Inventory';

                    field("Phys. Invt. W. T. Name"; Rec."Phys. Invt. W. T. Name")
                    {
                    }
                    field("Phys. Invt. W. B. Name"; Rec."Phys. Invt. W. B. Name")
                    {
                    }
                }
                #endregion [pmde]
            }
            group("Whse. Pick")
            {
                Caption = 'Warehouse Pick';
                group(Single)
                {
                    Caption = 'Single';
                    field("MDE Default Shipping Unit"; Rec."MDE Default Shipping Unit")
                    {
                    }
                    field("No.of.Whse. Activity(Single)"; Rec."No.of.Whse. Activity(Single)")
                    {
                    }
                }
                group(Multi)
                {
                    Caption = 'Multi';
                    field("Mulit Order Max.No.Of.Pos.Whse"; Rec."Mulit Order Max.No.Of.Pos.Whse")
                    {
                    }
                    field("Mulit Order Max.No.Of.Qty.Whse"; Rec."Mulit Order Max.No.Of.Qty.Whse")
                    {
                    }
                    field("No.of.Whse. Activity(Multi)"; Rec."No.of.Whse. Activity(Multi)")
                    {
                    }
                }
                group("One Item Order")
                {
                    Caption = 'One Item';
                    field("Activate One Item Orders"; Rec."Activate One Item Orders")
                    {
                    }
                    field("No. of. Order per Pick"; Rec."No. of. Order per Pick")
                    {
                    }
                    field("No.of.Whse. Activity(One Item)"; Rec."No.of.Whse. Activity(One Item)")
                    {
                    }
                }
            }

            group("Weight / Shipment")
            {
                Caption = 'Shipment';

                group("Shipment General")
                {
                    Caption = 'General';
                    field("Play Conf. Sound"; Rec."Play Conf. Sound")
                    {
                    }
                    field("Play Error Sound"; Rec."Play Error Sound")
                    {
                    }
                    field("Main ScanPage enable Ident No."; Rec."Main ScanPage enable Ident No.")
                    {
                    }
                    field("Main ScanPage enable Ref. No."; Rec."Main ScanPage enable Ref. No.")
                    {
                    }
                }
                group(Package)
                {
                    Caption = 'Package';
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

                group(Scale)
                {
                    Caption = 'Scale';
                    field("Scan Code Weight"; Rec."Scan Code Weight")
                    {
                    }
                    field("Weight Shipment No Weight Che."; Rec."Weight Shipment No Weight Che.")
                    {
                    }
                    field("Max.Permitted Weight Deviation"; Rec."Max.Permitted Weight Deviation")
                    {
                    }
                }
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

