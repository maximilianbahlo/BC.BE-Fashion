page 5232650 "BE.Warehouse Setup"
{
    Caption = 'BE.Warehouse Setup';
    DeleteAllowed = false;
    InsertAllowed = false;
    PageType = Card;
    SourceTable = "BE.Warehouse Setup";
    UsageCategory = Administration;

    layout
    {
        area(content)
        {
            group(General)
            {
                Caption = 'General';
                field("Fashion Whse. Entry Posting"; "Fashion Whse. Entry Posting")
                {
                }
                field("Unique Bin Code"; "Unique Bin Code")
                {
                }
                field("Registering Date Type in Bin C"; "Registering Date Type in Bin C")
                {
                }
                field("MDE Whse. J. Template"; "MDE Whse. J. Template")
                {
                }
                field("MDE Whse. J. Batch Name"; "MDE Whse. J. Batch Name")
                {
                }
                field("Field Length Bin Level 1"; "Field Length Bin Level 1")
                {
                }
                field("Field Length Bin Level 2"; "Field Length Bin Level 2")
                {
                }
                field("Field Length Bin Level 3"; "Field Length Bin Level 3")
                {
                }
                field("Field Length Bin Level 4"; "Field Length Bin Level 4")
                {
                }
                field("Field Length Bin Level 5"; "Field Length Bin Level 5")
                {
                }
                field("Field Length Bin Level 6"; "Field Length Bin Level 6")
                {
                }
            }
            group("No. Series")
            {
                Caption = 'No. Series';
                field("Whse. Repl. Nos."; "Whse. Repl. Nos.")
                {
                }
                field("Inventory Posting - MDE Nos."; "Inventory Posting - MDE Nos.")
                {
                }
            }
            group("MDE Pages")
            {
                Caption = 'MDE Pages';
                field("Phone Client Control Size"; "Phone Client Control Size")
                {
                }
                field("Show Message or Error in Page"; "Show Message or Error in Page")
                {
                }
                field("Style Expression Empty Text"; "Style Expression Empty Text")
                {
                }
                field("Style Expression Entered Text"; "Style Expression Entered Text")
                {
                }
            }
            group("MDE Replenishment")
            {
                Caption = 'MDE Replenishment';
                field("MDE Whs. Re. max. No. of Whse."; "MDE Whs. Re. max. No. of Whse.")
                {
                }
                field("Whse. Repl. max. Lines per D."; "Whse. Repl. max. Lines per D.")
                {
                }
                field("Whse. Repl. max. Qty. per D."; "Whse. Repl. max. Qty. per D.")
                {
                }
            }
            group("Weight / Shipment")
            {
                Caption = 'Weight / Shipment';
                field("Max.Permitted Weight Deviation"; "Max.Permitted Weight Deviation")
                {
                }
                field("Weight Shipment No Weight Che."; "Weight Shipment No Weight Che.")
                {
                }
                field("Scan Code Weight"; "Scan Code Weight")
                {
                }
            }
            group("Sale / Picking")
            {
                Caption = 'Sale / Picking';
                field("MDE Picking max. No. of Whse."; "MDE Picking max. No. of Whse.")
                {
                }
                field("MDE Picking scan diff. Values"; "MDE Picking scan diff. Values")
                {
                }
                field("MDE 2 Ste Pick - max. Docs s."; "MDE 2 Ste Pick - max. Docs s.")
                {
                }
            }
        }
    }

    trigger OnOpenPage()
    var
        BEWarehouseSetup_LT: Record "BE.Warehouse Setup";
    begin
        if not BEWarehouseSetup_LT.Get() then begin
            BEWarehouseSetup_LT.Init();
            BEWarehouseSetup_LT.Insert();
        end;
    end;
}

