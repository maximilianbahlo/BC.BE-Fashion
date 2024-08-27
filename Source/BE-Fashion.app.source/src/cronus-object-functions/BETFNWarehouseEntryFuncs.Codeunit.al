/// <summary>
/// [cronus-object-functions]
/// Modules: 
/// </summary>
codeunit 5138667 "BET FN Warehouse Entry Funcs"
{
    // beterna CLI 07.05.19 Objekt angelegt, Code-Isolierung: FN-Code aus COD7301 ausgelagert, Fkt. SetDontCheckNegativeInventory und
    // beterna KWE 07.01.2020 - Event aus bc15cu2 übernommen

    Permissions = tabledata "Warehouse Entry" = rm;


    /// <summary>
    /// FillFNFieldsOnWhseEntry.
    /// </summary>
    /// <param name="WarehouseEntry_PT">VAR Record "Warehouse Entry".</param>
    /// <param name="WarehouseJournalLine_PT">Record "Warehouse Journal Line".</param>
    procedure FillFNFieldsOnWhseEntry(var WarehouseEntry_PT: Record "Warehouse Entry"; WarehouseJournalLine_PT: Record "Warehouse Journal Line")
    begin
        // beterna CLI 07.05.19
        if WarehouseJournalLine_PT."Phys. Inventory" then begin
            WarehouseEntry_PT."Registering Date" := WarehouseJournalLine_PT."Registering Date";
            WarehouseEntry_PT."BET FN Registering Time" := 0T;
        end else begin
            WarehouseEntry_PT."Registering Date" := WorkDate();
            WarehouseEntry_PT."BET FN Registering Time" := Time();
        end;
        // Fashion WHS...
        WarehouseEntry_PT."BET FN Item Ledger Entry No" := WarehouseJournalLine_PT."BET FN Item Ledger Entry No";
        WarehouseEntry_PT."BET FN Item No 2" := WarehouseJournalLine_PT."BET FN Item No 2";
        WarehouseEntry_PT.Description := WarehouseJournalLine_PT.Description;
#pragma warning disable AL0432
        WarehouseEntry_PT."BET FN Vendor Item No" := WarehouseJournalLine_PT."BET FN Vendor Item No";
#pragma warning restore AL0432
        WarehouseEntry_PT."BET FN Vendor Item No 50" := WarehouseJournalLine_PT."BET FN Vendor Item No 50";
        WarehouseEntry_PT."BET FN Size Run" := WarehouseJournalLine_PT."BET FN Size Run";
        WarehouseEntry_PT."BET FN Size" := WarehouseJournalLine_PT."BET FN Size";
        WarehouseEntry_PT."BET FN Colour" := WarehouseJournalLine_PT."BET FN Colour";
        WarehouseEntry_PT."BET FN Item Category Code" := WarehouseJournalLine_PT."BET FN Item Category Code";
        // beterna MTH 13.03.18 ...
        //statt: WarehouseEntry_PT.Open := true;
        WarehouseEntry_PT."BET FN Open" := (WarehouseEntry_PT.Quantity <> 0);
        // ... beterna MTH 13.03.18
        WarehouseEntry_PT."BET FN Positive" := (WarehouseEntry_PT.Quantity > 0);
        WarehouseEntry_PT."BET FN Remaining Quantity" := WarehouseEntry_PT.Quantity;
        WarehouseEntry_PT."BET FN Remaining Quantity Base" := WarehouseEntry_PT."Qty. (Base)";

    end;

    /// <summary>
    /// CloseEntry.
    /// </summary>
    /// <param name="WhseEntry_PT">VAR Record "Warehouse Entry".</param>
    procedure CloseEntry(var WhseEntry_PT: Record "Warehouse Entry")
    var
        WhseEntry1_LT: Record "Warehouse Entry";
        WhseEntry2_LT: Record "Warehouse Entry";
    begin
        // beterna CLI 07.05.19
        // Fashion WHS...
        WhseEntry1_LT.Reset();
        // Faschion YB 25.11.16 ...
        // statt ..  WhseEntry1_LT.SetCurrentKey("Item No.","Bin Code","Variant Code","Location Code","Unit of Measure Code",Positive,Open);
        WhseEntry1_LT.SetCurrentKey("Location Code", "Bin Code", "Item No.", "Variant Code", "BET FN Open");
        //.. Faschion YB 25.11.16
        WhseEntry1_LT.SetRange("BET FN Open", true);
        WhseEntry1_LT.SetRange("BET FN Positive", not WhseEntry_PT."BET FN Positive");
        WhseEntry1_LT.SetRange("Location Code", WhseEntry_PT."Location Code");
        WhseEntry1_LT.SetRange("Bin Code", WhseEntry_PT."Bin Code");
        WhseEntry1_LT.SetRange("Item No.", WhseEntry_PT."Item No.");
        WhseEntry1_LT.SetRange("Variant Code", WhseEntry_PT."Variant Code");
        WhseEntry1_LT.SetRange("Unit of Measure Code", WhseEntry_PT."Unit of Measure Code");
        if WhseEntry1_LT.FindSet(true) then
            repeat
                WhseEntry2_LT.Get(WhseEntry1_LT."Entry No.");
                if (Abs(WhseEntry2_LT."BET FN Remaining Quantity") > Abs(-WhseEntry_PT."BET FN Remaining Quantity")) then begin
                    WhseEntry2_LT."BET FN Remaining Quantity" := WhseEntry2_LT."BET FN Remaining Quantity" + WhseEntry_PT."BET FN Remaining Quantity";
                    WhseEntry2_LT."BET FN Remaining Quantity Base" := WhseEntry2_LT."BET FN Remaining Quantity Base" +
                                                                 WhseEntry_PT."BET FN Remaining Quantity Base";
                    WhseEntry_PT."BET FN Remaining Quantity" := 0;
                    WhseEntry_PT."BET FN Remaining Quantity Base" := 0;
                    WhseEntry_PT."BET FN Open" := false;
                    WhseEntry_PT."BET FN To Location Code" := '';

                    WhseEntry_PT."BET FN Closed By Entry No" := WhseEntry2_LT."Entry No."
                end else
                    if (Abs(WhseEntry2_LT."BET FN Remaining Quantity") < Abs(-WhseEntry_PT."BET FN Remaining Quantity")) then begin
                        WhseEntry_PT."BET FN Remaining Quantity" := WhseEntry_PT."BET FN Remaining Quantity" + WhseEntry2_LT."BET FN Remaining Quantity";
                        WhseEntry_PT."BET FN Remaining Quantity Base" := WhseEntry_PT."BET FN Remaining Quantity Base" +
                                                                    WhseEntry2_LT."BET FN Remaining Quantity Base";
                        WhseEntry2_LT."BET FN Remaining Quantity" := 0;
                        WhseEntry2_LT."BET FN Remaining Quantity Base" := 0;
                        WhseEntry2_LT."BET FN Open" := false;
                        WhseEntry2_LT."BET FN To Location Code" := '';
                        WhseEntry2_LT."BET FN Closed By Entry No" := WhseEntry_PT."Entry No."
                    end else begin
                        // Posten gleichen sich gegenseitig aus
                        WhseEntry2_LT."BET FN Remaining Quantity" := 0;
                        WhseEntry2_LT."BET FN Remaining Quantity Base" := 0;
                        WhseEntry_PT."BET FN Remaining Quantity" := 0;
                        WhseEntry_PT."BET FN Remaining Quantity Base" := 0;
                        WhseEntry2_LT."BET FN Open" := false;
                        WhseEntry2_LT."BET FN To Location Code" := '';
                        WhseEntry_PT."BET FN Open" := false;
                        WhseEntry_PT."BET FN To Location Code" := '';
                        WhseEntry2_LT."BET FN Closed By Entry No" := WhseEntry_PT."Entry No.";
                        WhseEntry_PT."BET FN Closed By Entry No" := WhseEntry2_LT."Entry No.";
                    end;
                WhseEntry2_LT.Modify();
            until (WhseEntry1_LT.Next() = 0) or (not WhseEntry_PT."BET FN Open");
        // ...Fashion WHS
    end;

    /// <summary>
    /// FillFNFieldsInInsertToBinContent.
    /// </summary>
    /// <param name="BinContent">VAR Record "Bin Content".</param>
    /// <param name="WarehouseEntry">Record "Warehouse Entry".</param>
    procedure FillFNFieldsInInsertToBinContent(var BinContent: Record "Bin Content"; WarehouseEntry: Record "Warehouse Entry")
    var
        Item_LT: Record Item;
        Zone_LT: Record Zone;
    begin
        // beterna SKe 24.07.2019
        // FN Felder füllen in COD 7301 "Whse. Jnl.-Register Line" InsertToBinContent()
        BinContent."BET FN Size Run" := WarehouseEntry."BET FN Size Run";
        BinContent."BET FN Size" := WarehouseEntry."BET FN Size";
        BinContent."BET FN Colour" := WarehouseEntry."BET FN Colour";
        BinContent."BET FN Item Category Code" := WarehouseEntry."BET FN Item Category Code";
        Item_LT.Get(BinContent."Item No.");
        BinContent."BET FN Item Description" := Item_LT.Description;
        BinContent."BET FN Item No 2" := WarehouseEntry."BET FN Item No 2";
        BinContent."BET FN Registering Date" := WarehouseEntry."Registering Date";  // beterna CLI 12.08.19

        // Wenn keine gesteuerte Einlagerung, dann soll der BinContent nicht pauschal auf fixed gesetzt werden
        // NUR wenn auf die Zone das Kennzeichen Fixed hat, wird dieses auf den Bin Content übernommen, da weiter oben Fixed auch auf True aus der Produktion gesetzt werden kann, obwohl die Zone evtl. nicht das Kennzeichen fixied hat
        if Zone_LT.Get(BinContent."Location Code", BinContent."Zone Code") and Zone_LT."BET FN Fixed" then
            BinContent.Fixed := true
        else
            BinContent.Fixed := false;
    end;

    /// <summary>
    /// UpdateBinIsEmpty.
    /// </summary>
    /// <param name="WhseEntry_PT">Record "Warehouse Entry".</param>
    /// <param name="Bin_PT">VAR Record Bin.</param>
    /// <param name="IsHandled_P">VAR Boolean.</param>
    procedure UpdateBinIsEmpty(WhseEntry_PT: Record "Warehouse Entry"; var Bin_PT: Record Bin; var IsHandled_P: Boolean)
    var
        WhseEntry2_LT: Record "Warehouse Entry";
    begin
        // beterna SKe 30.07.2019
        // FN Bin Update per FN Postenausgleich
        if WhseEntry_PT.Quantity > 0 then begin
            if Bin_PT.Empty then begin
                Bin_PT.Empty := false;
                Bin_PT.Modify();
            end;
        end else begin
            WhseEntry2_LT.SetCurrentKey("Location Code", "Bin Code", "Item No.", "Variant Code", "BET FN Open");
            // Fashion YB 25.11.16
            WhseEntry2_LT.SetRange("Bin Code", WhseEntry_PT."Bin Code");
            WhseEntry2_LT.SetRange("Location Code", WhseEntry_PT."Location Code");
            WhseEntry2_LT.SetRange("BET FN Open", true);
            if WhseEntry2_LT.IsEmpty() then begin
                if not Bin_PT.Empty then begin
                    Bin_PT.Empty := true;
                    Bin_PT.Modify();
                end;
            end else
                if Bin_PT.Empty then begin
                    Bin_PT.Empty := false;
                    Bin_PT.Modify();
                end;
        end;

        IsHandled_P := true;
    end;
}

