report 5079215 "BET FN Logistic Correction"
{
    Extensible = true;
    Caption = 'Calculate Logistic Correction Lines';
    ProcessingOnly = true;
    Permissions = tabledata "BET FN Logistic Correction Hdr" = r,
                      tabledata "BET FN Logistic Correction Ln" = r,
                      tabledata "Bin" = r,
                      tabledata Item = r,
                      tabledata "Item Ledger Entry" = r,
                      tabledata "Item Variant" = r,
                      tabledata "Location" = r,
                      tabledata "Warehouse Entry" = r;

    dataset
    {
        dataitem(Item; Item)
        {
            RequestFilterFields = "No.", "Item Category Code", "Location Filter", "BET FN Colour Filter", "BET FN Size Run Filter";
            trigger OnAfterGetRecord()
            var
                ShouldCalcLogisticCorrLines: Boolean;
            begin
                if not HideValidationDialog then
                    BETFNDialogMgt.UpdateDialog(0);

                ShouldCalcLogisticCorrLines := not Item.Blocked;
                if ShouldCalcLogisticCorrLines then
                    CalcLogisticCorrLines()
                else
                    ItemsBlocked := true;
            end;

            trigger OnPostDataItem()
            var
                BlockedItemMsg: Label 'There is at least one blocked item that was skipped.';
                LinesCreatedMsg: Label '%1 new lines have been created.', Comment = '%1 = counter';
            begin
                if not HideValidationDialog then begin
                    BETFNDialogMgt.CloseDialog();
                    if ItemsBlocked then
                        Message(BlockedItemMsg);
                    Message(StrSubstNo(LinesCreatedMsg, LineCount));
                end;
            end;

            trigger OnPreDataItem()
            var
                BETFNLogisticCorrectionLn: Record "BET FN Logistic Correction Ln";
                CalculatingLinesMsg: Label 'Calculating inventory';
            begin
                BETFNLogisticCorrectionHdr.TestField("No.");

                NextLineNo := 0;
                BETFNLogisticCorrectionLn.ReadIsolation(IsolationLevel::UpdLock);
                BETFNLogisticCorrectionLn.Reset();
                BETFNLogisticCorrectionLn.SetRange("Document No.", BETFNLogisticCorrectionHdr."No.");
                if BETFNLogisticCorrectionLn.FindLast() then
                    NextLineNo := BETFNLogisticCorrectionLn."Line No.";

                if not HideValidationDialog then
                    BETFNDialogMgt.OpenDialog(Item.Count(), CalculatingLinesMsg);
                LineCount := 0;
                ItemsBlocked := false;

            end;

        }

    }
    var
        BETFNLogisticCorrectionHdr: Record "BET FN Logistic Correction Hdr";
        BETFNDialogMgt: Codeunit "BET FN Dialog Mgt";
        NextLineNo: Integer;
        LineCount: Integer;
        ItemsBlocked: Boolean;
        HideValidationDialog: Boolean;

    procedure SetBETFNLogisticCorrectionHdr(NewBETFNLogisticCorrectionHdr: Record "BET FN Logistic Correction Hdr")
    begin
        BETFNLogisticCorrectionHdr := NewBETFNLogisticCorrectionHdr;
    end;

    procedure SetHideValidationDialog(NewHideValidationDialog: Boolean)
    begin
        HideValidationDialog := NewHideValidationDialog;
    end;

    local procedure CalcLogisticCorrLines()
    var
        Bin: Record Bin;
        ItemVariant: Record "Item Variant";
        WhseEntry: Record "Warehouse Entry";
        LastWhseEntry: Record "Warehouse Entry";
        BETFNLogisticCorrectionLn: Record "BET FN Logistic Correction Ln";
        ItemLedgEntry: Record "Item Ledger Entry";
        LastItemLedgEntry: Record "Item Ledger Entry";
        BETFNLogisticCorrectionMgt: Codeunit "BET FN Logistic Correction Mgt";
        ItemVariantBlocked: Boolean;
        Quantity: Decimal;
        EntryType: Integer;
    begin
        Clear(LastItemLedgEntry);
        SetItemLedgEntryFilters(ItemLedgEntry);
        if ItemLedgEntry.FindSet(false) then
            repeat
                if IsNewItemLedgEntryGroup(ItemLedgEntry, LastItemLedgEntry) then begin
                    ItemVariantBlocked := false;
                    if ItemLedgEntry."Variant Code" <> '' then begin
                        ItemVariant.SetLoadFields(Blocked);
                        ItemVariant.Get(ItemLedgEntry."Item No.", ItemLedgEntry."Variant Code");
                        ItemVariantBlocked := ItemVariant.Blocked;
                        if ItemVariantBlocked then
                            ItemsBlocked := true;
                    end;

                    LastItemLedgEntry := ItemLedgEntry;
                    if not ItemVariantBlocked then
                        if LocationIsBinMandatory(ItemLedgEntry."Location Code") then begin
                            Clear(LastWhseEntry);
                            SetWhseEntryFilters(ItemLedgEntry, WhseEntry);
                            if WhseEntry.FindSet(false) then
                                repeat
                                    if IsNewWhseEntryGroup(LastWhseEntry, WhseEntry) then begin
                                        LastWhseEntry := WhseEntry;
                                        Bin.SetRange("Location Code", WhseEntry."Location Code");
                                        Bin.SetRange(Code, WhseEntry."Bin Code");
                                        if (not Bin.IsEmpty()) and LogisticCorrectionLnIsEmpty(BETFNLogisticCorrectionHdr."No.", WhseEntry."Location Code", WhseEntry."Bin Code", WhseEntry."Item No.", WhseEntry."Variant Code") then begin
                                            CalcQuantity(WhseEntry."Location Code", WhseEntry."Bin Code", WhseEntry."Item No.", WhseEntry."Variant Code", Quantity);
                                            if Quantity > 0 then begin
                                                BETFNLogisticCorrectionMgt.CreateLogisticCorrectionLine(BETFNLogisticCorrectionHdr, BETFNLogisticCorrectionLn,
                                                NextLineNo, WhseEntry."Location Code", WhseEntry."Bin Code", BETFNLogisticCorrectionHdr."Entry Type",
                                                BETFNLogisticCorrectionHdr."Reason Code", BETFNLogisticCorrectionHdr."Gen. Bus. Posting Group",
                                                WhseEntry."Item No.", WhseEntry."Variant Code", Quantity, 0, 0, '', 0);

                                                LineCount := LineCount + 1;
                                            end;
                                        end;

                                    end;
                                until WhseEntry.Next() = 0;
                        end else
                            if LogisticCorrectionLnIsEmpty(BETFNLogisticCorrectionHdr."No.", ItemLedgEntry."Location Code", '', ItemLedgEntry."Item No.", ItemLedgEntry."Variant Code") then begin
                                CalcQuantity(ItemLedgEntry."Location Code", '', ItemLedgEntry."Item No.", ItemLedgEntry."Variant Code", Quantity);
                                if Quantity <> 0 then begin
                                    if Quantity < 0 then begin
                                        Quantity := -Quantity;
                                        if BETFNLogisticCorrectionHdr."Entry Type" = BETFNLogisticCorrectionHdr."Entry Type"::"Positive Adjmt." then
                                            EntryType := BETFNLogisticCorrectionHdr."Entry Type"::"Negative Adjmt."
                                        else
                                            EntryType := BETFNLogisticCorrectionHdr."Entry Type"::"Positive Adjmt.";
                                    end else
                                        EntryType := BETFNLogisticCorrectionHdr."Entry Type";
                                    BETFNLogisticCorrectionMgt.CreateLogisticCorrectionLine(BETFNLogisticCorrectionHdr, BETFNLogisticCorrectionLn, NextLineNo,
                                    ItemLedgEntry."Location Code", '', EntryType,
                                    BETFNLogisticCorrectionHdr."Reason Code", BETFNLogisticCorrectionHdr."Gen. Bus. Posting Group", ItemLedgEntry."Item No.",
                                    ItemLedgEntry."Variant Code", Quantity, 0, 0, '', 0);

                                    LineCount := LineCount + 1;
                                end;
                            end;

                end;
            until ItemLedgEntry.Next() = 0;
    end;

    local procedure LocationIsBinMandatory(LocationCode: Code[10]): Boolean
    var
        Location: Record Location;
    begin
        if LocationCode = '' then
            exit(false);

        Location.Get(LocationCode);
        exit(Location."Bin Mandatory");
    end;

    local procedure SetItemLedgEntryFilters(var ItemLedgEntry: Record "Item Ledger Entry")
    begin
        Clear(ItemLedgEntry);
        ItemLedgEntry.SetCurrentKey(
          "Item No.", "Entry Type", "Variant Code", "Drop Shipment", "Location Code", "Posting Date", "Entry No.");
        ItemLedgEntry.SetRange("Item No.", Item."No.");
        if Item.GetFilter("Variant Filter") <> '' then
            Item.CopyFilter("Variant Filter", ItemLedgEntry."Variant Code");
        if Item.GetFilter("BET FN Colour Filter") <> '' then
            Item.CopyFilter("BET FN Colour Filter", ItemLedgEntry."BET FN Colour");
        if Item.GetFilter("BET FN Size Run Filter") <> '' then
            Item.CopyFilter("BET FN Size Run Filter", ItemLedgEntry."BET FN Size Run");
        if Item.GetFilter("BET FN Sizes Filter") <> '' then
            Item.CopyFilter("BET FN Sizes Filter", ItemLedgEntry."BET FN Size");
        if Item.GetFilter("Location Filter") <> '' then
            Item.CopyFilter("Location Filter", ItemLedgEntry."Location Code");
        if Item.GetFilter("Date Filter") <> '' then
            Item.CopyFilter("Date Filter", ItemLedgEntry."Posting Date");
    end;

    local procedure IsNewItemLedgEntryGroup(ItemLedgEntry: Record "Item Ledger Entry"; LastItemLedgEntry: Record "Item Ledger Entry"): Boolean
    begin
        exit((LastItemLedgEntry."Item No." <> ItemLedgEntry."Item No.") or
            (LastItemLedgEntry."Variant Code" <> ItemLedgEntry."Variant Code") or
            (LastItemLedgEntry."Location Code" <> ItemLedgEntry."Location Code"))
    end;

    local procedure SetWhseEntryFilters(ItemLedgEntry: Record "Item Ledger Entry"; var WhseEntry: Record "Warehouse Entry")
    begin
        WhseEntry.Reset();
        WhseEntry.SetCurrentKey("Item No.", "Variant Code", "Location Code", "Bin Code");
        WhseEntry.SetRange("Item No.", ItemLedgEntry."Item No.");
        WhseEntry.SetRange("Variant Code", ItemLedgEntry."Variant Code");
        WhseEntry.SetRange("Location Code", ItemLedgEntry."Location Code");
        if Item.GetFilter("Bin Filter") <> '' then
            Item.CopyFilter("Bin Filter", WhseEntry."Bin Code");
    end;

    local procedure IsNewWhseEntryGroup(LastWhseEntry: Record "Warehouse Entry"; WhseEntry: Record "Warehouse Entry"): Boolean
    begin
        exit(LastWhseEntry."Bin Code" <> WhseEntry."Bin Code");
    end;

    local procedure LogisticCorrectionLnIsEmpty(DocumentNo: Code[20]; LocationCode: Code[10]; BinCode: Code[20]; ItemNo: Code[20]; VariantCode: Code[10]): Boolean
    var
        BETFNLogisticCorrectionLn: Record "BET FN Logistic Correction Ln";
    begin
        BETFNLogisticCorrectionLn.Reset();
        BETFNLogisticCorrectionLn.SetRange("Document No.", DocumentNo);
        BETFNLogisticCorrectionLn.SetRange("Item No.", ItemNo);
        BETFNLogisticCorrectionLn.SetRange("Variant Code", VariantCode);
        BETFNLogisticCorrectionLn.SetRange("Location Code", LocationCode);
        BETFNLogisticCorrectionLn.SetRange("Bin Code", BinCode);

        exit(BETFNLogisticCorrectionLn.IsEmpty());
    end;

    local procedure CalcQuantity(LocationCode: Code[10]; BinCode: Code[20]; ItemNo: Code[20]; VariantCode: Code[10]; var QuantitySum: Decimal)
    var
        WhseEntry: Record "Warehouse Entry";
        ItemLedgEntry: Record "Item Ledger Entry";
    begin
        if BinCode <> '' then begin
            WhseEntry.Reset();
            WhseEntry.SetCurrentKey("Location Code", "Bin Code", "Item No.", "Variant Code");
            WhseEntry.SetRange("Location Code", LocationCode);
            WhseEntry.SetRange("Bin Code", BinCode);
            WhseEntry.SetRange("Item No.", ItemNo);
            WhseEntry.SetRange("Variant Code", VariantCode);
            WhseEntry.CalcSums("Qty. (Base)");
            QuantitySum := WhseEntry."Qty. (Base)";
        end else begin
            ItemLedgEntry.Reset();
            ItemLedgEntry.SetRange("Item No.", ItemNo);
            ItemLedgEntry.SetRange("Variant Code", VariantCode);
            ItemLedgEntry.SetRange("Location Code", LocationCode);
            ItemLedgEntry.CalcSums(Quantity);
            QuantitySum := ItemLedgEntry.Quantity;
        end;
    end;
}