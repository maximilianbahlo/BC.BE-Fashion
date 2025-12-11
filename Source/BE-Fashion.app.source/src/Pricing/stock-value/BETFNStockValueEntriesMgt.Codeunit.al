/// <summary>
/// [stock-value]
/// Modules: 
/// </summary>
codeunit 5232589 "BET FN Stock Value Entries Mgt"
{
    Access = Public;
    Permissions = tabledata "BET FN Fashion Setup" = r,
                      tabledata "BET FN Stock Value Entry" = ri,
                      tabledata "Item" = r,
                      tabledata "Item Application Entry" = r,
                      tabledata "Item Ledger Entry" = r,
                      tabledata "Location" = r;

    var
        BETFNFashionSetup: Record "BET FN Fashion Setup";
        StockValueEntry_GT: Record "BET FN Stock Value Entry";
        GotFashionSetup: Boolean;

    procedure InsertEntriesFromItemLedgerEntry(ItemLedgerEntry_PT: Record "Item Ledger Entry")
    begin
        GetFashionSetup();
        if BETFNFashionSetup."Skip Stock Value Entries" then
            exit;

        InitGrossSalesValueEntry(ItemLedgerEntry_PT);
        InsertGrossSalesValueEntry(ItemLedgerEntry_PT);
    end;

    procedure InitGrossSalesValueEntry(ItemLedgerEntry_PT: Record "Item Ledger Entry")
    var
        Item_LT: Record Item;
        SequenceNoMgt: Codeunit "Sequence No. Mgt.";
    begin
        StockValueEntry_GT.Init();
        StockValueEntry_GT."Entry No." := SequenceNoMgt.GetNextSeqNo(Database::"BET FN Stock Value Entry");
        StockValueEntry_GT."Posting Date" := ItemLedgerEntry_PT."Posting Date";
        StockValueEntry_GT."Item No." := ItemLedgerEntry_PT."Item No.";
        StockValueEntry_GT."Variant Code" := ItemLedgerEntry_PT."Variant Code";
        StockValueEntry_GT."Location Code" := ItemLedgerEntry_PT."Location Code";
        StockValueEntry_GT."Item Ledger Entry Type" := ItemLedgerEntry_PT."Entry Type";
        StockValueEntry_GT."Item Ledger Entry No." := ItemLedgerEntry_PT."Entry No.";
        StockValueEntry_GT.Positive := ItemLedgerEntry_PT.Positive;
        StockValueEntry_GT."Equation Location Code" := ItemLedgerEntry_PT."BET FN Equation Location Code";
        StockValueEntry_GT."Document No." := ItemLedgerEntry_PT."Document No.";
        StockValueEntry_GT."Size Run" := ItemLedgerEntry_PT."BET FN Size Run";
        StockValueEntry_GT.Size := ItemLedgerEntry_PT."BET FN Size";
        StockValueEntry_GT.Colour := ItemLedgerEntry_PT."BET FN Colour";
        StockValueEntry_GT."GTIN Code" := ItemLedgerEntry_PT."BET FN GTIN Code";
        Item_LT.Get(ItemLedgerEntry_PT."Item No.");
        StockValueEntry_GT."Ident Numbers Type Enum" := Item_LT."BET FN Ident Nos Type Enum";
        StockValueEntry_GT."Serial No." := ItemLedgerEntry_PT."Serial No.";
        StockValueEntry_GT."Lot No." := ItemLedgerEntry_PT."Lot No.";
    end;

    procedure InsertGrossSalesValueEntry(ItemLedgerEntry_PT: Record "Item Ledger Entry")
    var
        ReductionAct_L: Decimal;
        ReductionExp_L: Decimal;
        TotalApplQty_L: Decimal;
        ValuationPrice_L: Decimal;
        NonGrossSalesValueFoundForPostingErr: Label 'Non Gross Sales Value found for posting %1 (Item %2, Variant %3, Quantity %4).', Comment = '%1 %2 %3 %4';
    begin
        ValuationPrice_L := 0;
        ReductionExp_L := 0;
        ReductionAct_L := 0;
        // VK Lagerbewertung
        if ItemLedgerEntry_PT."Entry Type" <> ItemLedgerEntry_PT."Entry Type"::Transfer then begin
            StockValueEntry_GT."Stock Value Entry Type" := StockValueEntry_GT."Stock Value Entry Type"::"Stock Value";
            StockValueEntry_GT."Valued Quantity" := ItemLedgerEntry_PT.Quantity;
            if StockValueEntry_GT."Valued Quantity" >= 0 then begin
                StockValueEntry_GT."Valuation Price" := ItemLedgerEntry_PT."BET FN Valuation Price";
                StockValueEntry_GT."Reduction (Actual)" := 0;
            end else
                if ItemLedgerEntry_PT.Quantity <> ItemLedgerEntry_PT."Remaining Quantity" then begin
                    // ein Ausgleich ist vorhanden
                    FindAppliedEntries(ItemLedgerEntry_PT, ValuationPrice_L, ReductionExp_L, ReductionAct_L, TotalApplQty_L);
                    StockValueEntry_GT."Valuation Price" := ValuationPrice_L;
                    if StockValueEntry_GT."Valued Quantity" < 0 then
                        if ItemLedgerEntry_PT."Entry Type" = ItemLedgerEntry_PT."Entry Type"::Sale then begin
                            if (StockValueEntry_GT."Valued Quantity" * -1) <= TotalApplQty_L then begin
                                StockValueEntry_GT."Reduction (Expected)" := ReductionExp_L * StockValueEntry_GT."Valued Quantity";
                                StockValueEntry_GT."Reduction (Actual)" := ReductionExp_L * StockValueEntry_GT."Valued Quantity" * -1;
                                if (StockValueEntry_GT."Reduction (Expected)" <> 0) or (StockValueEntry_GT."Reduction (Actual)" <> 0) then
                                    StockValueEntry_GT."Reduction Quantity" := StockValueEntry_GT."Valued Quantity";
                            end else begin
                                StockValueEntry_GT."Reduction (Expected)" := ReductionExp_L * TotalApplQty_L * -1;
                                StockValueEntry_GT."Reduction (Actual)" := ReductionExp_L * TotalApplQty_L;
                                if (StockValueEntry_GT."Reduction (Expected)" <> 0) or (StockValueEntry_GT."Reduction (Actual)" <> 0) then
                                    StockValueEntry_GT."Reduction Quantity" := TotalApplQty_L * -1;
                            end;
                        end else
                            if (StockValueEntry_GT."Valued Quantity" * -1) <= TotalApplQty_L then begin
                                StockValueEntry_GT."Reduction (Expected)" := ReductionExp_L * StockValueEntry_GT."Valued Quantity";
                                if (StockValueEntry_GT."Reduction (Expected)" <> 0) or (StockValueEntry_GT."Reduction (Actual)" <> 0) then
                                    StockValueEntry_GT."Reduction Quantity" := StockValueEntry_GT."Valued Quantity";
                            end else begin
                                StockValueEntry_GT."Reduction (Expected)" := ReductionExp_L * TotalApplQty_L * -1;
                                if (StockValueEntry_GT."Reduction (Expected)" <> 0) or (StockValueEntry_GT."Reduction (Actual)" <> 0) then
                                    StockValueEntry_GT."Reduction Quantity" := TotalApplQty_L * -1;
                            end;
                end else
                    // kein Ausgleich, Bewertung mit Preis
                    StockValueEntry_GT."Valuation Price" := ItemLedgerEntry_PT."BET FN Valuation Price";
            StockValueEntry_GT."Sales Stock Value" := StockValueEntry_GT."Valuation Price" * StockValueEntry_GT."Valued Quantity";
        end else begin
            // Transfer
            if ItemLedgerEntry_PT.Correction and (not ItemLedgerEntry_PT."BET FN Transfer Correction") then  // When undoing transfer shipment, no applied entries will be found at this moment.
                exit;

            if not BETFNFashionSetup.Get() then
                exit;
            StockValueEntry_GT."Stock Value Entry Type" := StockValueEntry_GT."Stock Value Entry Type"::"Stock Value";
            StockValueEntry_GT."Valued Quantity" := ItemLedgerEntry_PT.Quantity;
            FindAppliedEntries(ItemLedgerEntry_PT, ValuationPrice_L, ReductionExp_L, ReductionAct_L, TotalApplQty_L);
            StockValueEntry_GT."Valuation Price" := ValuationPrice_L;
            StockValueEntry_GT."Sales Stock Value" := StockValueEntry_GT."Valuation Price" * StockValueEntry_GT."Valued Quantity";
            if BETFNFashionSetup."Reduction realized by transfer" then begin
                // abgebender Lagerort realisiert die geplante Abschrift
                if ItemLedgerEntry_PT.Quantity < 0 then begin
                    // Abgang
                    StockValueEntry_GT."Reduction (Expected)" := ReductionExp_L * StockValueEntry_GT."Valued Quantity";
                    StockValueEntry_GT."Reduction (Actual)" := ReductionExp_L * StockValueEntry_GT."Valued Quantity" * -1;
                    if (StockValueEntry_GT."Reduction (Expected)" <> 0) or (StockValueEntry_GT."Reduction (Actual)" <> 0) then
                        StockValueEntry_GT."Reduction Quantity" := StockValueEntry_GT."Valued Quantity";
                end else begin
                    // Zugang, neuer Lagerort hat keine geplante Abschrift
                    StockValueEntry_GT."Reduction (Expected)" := 0;
                    StockValueEntry_GT."Reduction (Actual)" := 0;
                    StockValueEntry_GT."Reduction Quantity" := 0;
                end;
            end else begin
                // geplante Abschrift wird an den neuen Lagerort übergeben
                StockValueEntry_GT."Reduction (Expected)" := ReductionExp_L * StockValueEntry_GT."Valued Quantity";
                StockValueEntry_GT."Reduction (Actual)" := 0;
                if (StockValueEntry_GT."Reduction (Expected)" <> 0) or (StockValueEntry_GT."Reduction (Actual)" <> 0) then
                    StockValueEntry_GT."Reduction Quantity" := StockValueEntry_GT."Valued Quantity";
            end;
        end;
        // Prüfung, dass bei Zugängen jeglicher Art ein Lagerwert VK-Eingetragen ist....
        if StockValueEntry_GT."Valued Quantity" > 0 then
            if not BETFNFashionSetup."Non Gross Sales Price necess." then
                if StockValueEntry_GT."Sales Stock Value" = 0 then
                    Error(NonGrossSalesValueFoundForPostingErr, StockValueEntry_GT."Item Ledger Entry Type", StockValueEntry_GT."Item No.", StockValueEntry_GT."Variant Code", StockValueEntry_GT."Valued Quantity");

        StockValueEntry_GT.Insert();

        if (StockValueEntry_GT."Valued Quantity" >= 0) and
           (ItemLedgerEntry_PT.Quantity <> ItemLedgerEntry_PT."Remaining Quantity")
        then
            // Ausgleich von offen negativen Posten
            FindAppliedEntriesToAdjust(ItemLedgerEntry_PT, StockValueEntry_GT."Valuation Price", StockValueEntry_GT."Reduction (Expected)");

    end;

    local procedure FindAppliedEntries(ItemLedgerEntry_PT: Record "Item Ledger Entry"; var StockValue_P: Decimal; var ReductionExp_P: Decimal; var ReductionAct_P: Decimal; var TotalApplQty_P: Decimal)
    var
        ItemApplicationEntry_LT: Record "Item Application Entry";
        FromItemLedgerEntry_LT: Record "Item Ledger Entry";
        FromLocation_LT: Record Location;
        ToLocation_LT: Record Location;
        //OldTotalQuantity_L: Decimal;
        //OldTotalReductionAct_L: Decimal;
        //OldTotalReductionExp_L: Decimal;
        //OldTotalStockValue_L: Decimal;
        TotalQuantity_L: Decimal;
        TotalReductionAct_L: Decimal;
        TotalReductionExp_L: Decimal;
        TotalStockValue_L: Decimal;
    begin
        // Holt Bewertungspreis und wieder freizugebende Erwartete Abschrift über die zugehörigen Artikelausgleichsposten
        TotalQuantity_L := 0;
        TotalStockValue_L := 0;
        TotalReductionExp_L := 0;
        TotalReductionAct_L := 0;

        ItemApplicationEntry_LT.Reset();

        if ItemLedgerEntry_PT.Positive then begin
            ItemApplicationEntry_LT.Reset();
            ItemApplicationEntry_LT.SetCurrentKey("Inbound Item Entry No.", "Outbound Item Entry No.", "Cost Application");
            ItemApplicationEntry_LT.SetRange("Inbound Item Entry No.", ItemLedgerEntry_PT."Entry No.");
            ItemApplicationEntry_LT.SetFilter("Outbound Item Entry No.", '<>%1', 0);
            if ItemLedgerEntry_PT."Entry Type" = ItemLedgerEntry_PT."Entry Type"::Transfer then
                // statt: ItemApplicationEntry_LT.SetFilter("Transferred-from Entry No.",'<>%1',0);
                ItemApplicationEntry_LT.SetFilter("BET FN Fashion Old Entry No", '<>%1', 0);
            if ItemApplicationEntry_LT.FindSet() then
                repeat
                    if ItemLedgerEntry_PT."Entry Type" <> ItemLedgerEntry_PT."Entry Type"::Transfer then
                        CalcValues(ItemApplicationEntry_LT."Outbound Item Entry No.",
                                   TotalStockValue_L,
                                   TotalReductionExp_L,
                                   TotalReductionAct_L,
                                   ItemApplicationEntry_LT.Quantity)
                    else
                        CalcValues(ItemApplicationEntry_LT."BET FN Fashion Old Entry No",
                                   TotalStockValue_L,
                                   TotalReductionExp_L,
                                   TotalReductionAct_L,
                                   ItemApplicationEntry_LT.Quantity);
                    TotalQuantity_L := TotalQuantity_L + ItemApplicationEntry_LT.Quantity;
                until ItemApplicationEntry_LT.Next() = 0;
            // Bei Umlagerung zw. Lagerorten mit unterschiedlicher Preisgruppe, muss für den Zugang der NEUE Lagerwert VK verwendet werden
            // Im Feld "Valuation Price" wird in der C22 der New Valuation Price bei Umlagerung gefüllt
            // ACHTUNG: Aktuell funktioniert das ganze mit folgenden Einschränkungen:
            //          - Reduzierung wird bei Umlagerung realisiert = JA
            //          - Differenz Brutto VK zw. Abgebendem Lagerort & Empfangenden Lagerort wird NICHT ausgewiesen und in KEINEN Posten geschrieben!!!
            if ItemLedgerEntry_PT."Entry Type" = ItemLedgerEntry_PT."Entry Type"::Transfer then begin
                // statt: FromItemLedgerEntry_LT.Get(ItemApplicationEntry_LT."Transferred-from Entry No.");
                if ItemLedgerEntry_PT."BET FN Transfer Correction" then
                    FromLocation_LT.Get(ItemLedgerEntry_PT."BET FN Equation Location Code")
                else begin
                    FromItemLedgerEntry_LT.Get(ItemApplicationEntry_LT."BET FN Fashion Old Entry No");
                    FromLocation_LT.Get(FromItemLedgerEntry_LT."Location Code");
                end;
                ToLocation_LT.Get(ItemLedgerEntry_PT."Location Code");
                if FromLocation_LT."BET FN Location Price Group" <> ToLocation_LT."BET FN Location Price Group" then begin

                    BETFNFashionSetup.TestField("Reduction realized by transfer");
                    // Werte von der Artikelbuchblattzeile neu holen und nicht aus den Ausgleich Lagerwertposten
                    // Hier können zu einem späteren Zeitpunkt die Differenzen zwischengespeichert und weiter unten behandelt werden....
                    //OldTotalQuantity_L := TotalQuantity_L;
                    //OldTotalStockValue_L := TotalStockValue_L;
                    //OldTotalReductionExp_L := TotalReductionExp_L;
                    //OldTotalReductionAct_L := TotalReductionAct_L;

                    TotalQuantity_L := ItemLedgerEntry_PT.Quantity;
                    TotalStockValue_L := Round(ItemLedgerEntry_PT.Quantity * ItemLedgerEntry_PT."BET FN Valuation Price", 0.01);

                    TotalReductionExp_L := 0;
                    TotalReductionAct_L := 0;
                    // Hier können zu einem späteren Zeitpunkt die Differenzen behandelt werden zw. Abgebendem und empfangenden Lagerort....
                    // if TotalStockValue_L <> OldTotalStockValue_L then begin
                    // end;
                end;
            end;
        end else begin
            ItemApplicationEntry_LT.Reset();
            ItemApplicationEntry_LT.SetCurrentKey("Outbound Item Entry No.", "Item Ledger Entry No.", "Cost Application");
            ItemApplicationEntry_LT.SetRange("Outbound Item Entry No.", ItemLedgerEntry_PT."Entry No.");
            ItemApplicationEntry_LT.SetRange("Item Ledger Entry No.", ItemLedgerEntry_PT."Entry No.");
            if ItemApplicationEntry_LT.FindSet() then
                repeat
                    CalcValues(ItemApplicationEntry_LT."Inbound Item Entry No.",
                               TotalStockValue_L,
                               TotalReductionExp_L,
                               TotalReductionAct_L,
                               (ItemApplicationEntry_LT.Quantity * -1));
                    TotalQuantity_L := TotalQuantity_L + (ItemApplicationEntry_LT.Quantity * -1);
                until ItemApplicationEntry_LT.Next() = 0;
        end;

        if TotalQuantity_L <> 0 then begin
            StockValue_P := TotalStockValue_L / TotalQuantity_L;
            ReductionExp_P := TotalReductionExp_L / TotalQuantity_L;
            ReductionAct_P := TotalReductionAct_L / TotalQuantity_L;
            TotalApplQty_P := TotalQuantity_L;
        end else begin
            StockValue_P := 0;
            ReductionExp_P := 0;
            ReductionAct_P := 0;
            TotalApplQty_P := 0;
        end;
    end;

    local procedure CalcValues(ItemLedgerEntryNo_P: Integer; var TotalStockValue_P: Decimal; var TotalReductionExp_P: Decimal; var TotalReductionAct_P: Decimal; ItemApplicationEntryQuantity_P: Decimal)
    var
        StockValueEntry_LT: Record "BET FN Stock Value Entry";
    begin
        // Holt Bewertungspreis und wieder freizugebende Erwartete Abschrift über die zugehörigen Artikelausgleichsposten
        StockValueEntry_LT.Reset();
        StockValueEntry_LT.SetCurrentKey("Item Ledger Entry No.", Adjustment);
        StockValueEntry_LT.SetRange("Item Ledger Entry No.", ItemLedgerEntryNo_P);
        StockValueEntry_LT.SetRange(Adjustment, false);
        if not StockValueEntry_LT.IsEmpty() then begin
            StockValueEntry_LT.FindSet();
            repeat
                if StockValueEntry_LT."Valued Quantity" * ItemApplicationEntryQuantity_P <> 0 then begin
                    TotalStockValue_P := TotalStockValue_P + (StockValueEntry_LT."Sales Stock Value" / StockValueEntry_LT."Valued Quantity" * ItemApplicationEntryQuantity_P);
                    TotalReductionExp_P := TotalReductionExp_P + (StockValueEntry_LT."Reduction (Expected)" / StockValueEntry_LT."Valued Quantity" * ItemApplicationEntryQuantity_P);
                    if StockValueEntry_LT."Reduction Quantity" <> 0 then  // TK 21.06.13
                        TotalReductionAct_P := TotalReductionAct_P + (StockValueEntry_LT."Reduction (Actual)" / StockValueEntry_LT."Reduction Quantity" * ItemApplicationEntryQuantity_P);  // TK 21.06.2013 statt StockValueEntry_LT."Valued Quantity"
                end;
            until StockValueEntry_LT.Next() = 0;
        end;
    end;

    [Obsolete('#38796 Pending removal - not needed anymore after refactoring to sequence no mgt call in init', '26.4')]
    procedure InsertEntriesFromReduction2(ItemLedgerEntry_PT: Record "Item Ledger Entry"; PostingDate_P: Date; ValuationPrice_P: Decimal; DocumentNo_P: Code[20]; var NextEntryNo_P: Integer; PriceCorrection: Boolean)
    var
        Item_LT: Record Item;
        SequenceNoMgt: Codeunit "Sequence No. Mgt.";
    begin
        // VK-Lagerwertposten aus Brutto-Preisabschrift
        StockValueEntry_GT.Init();
        StockValueEntry_GT."Entry No." := SequenceNoMgt.GetNextSeqNo(Database::"BET FN Stock Value Entry");
        StockValueEntry_GT."Posting Date" := PostingDate_P;
        StockValueEntry_GT."Item No." := ItemLedgerEntry_PT."Item No.";
        StockValueEntry_GT."Variant Code" := ItemLedgerEntry_PT."Variant Code";
        StockValueEntry_GT."Location Code" := ItemLedgerEntry_PT."Location Code";
        StockValueEntry_GT."Item Ledger Entry Type" := ItemLedgerEntry_PT."Entry Type";
        StockValueEntry_GT."Item Ledger Entry No." := ItemLedgerEntry_PT."Entry No.";
        StockValueEntry_GT.Positive := ItemLedgerEntry_PT.Positive;
        StockValueEntry_GT."Stock Value Entry Type" := StockValueEntry_GT."Stock Value Entry Type"::Reduction;
        StockValueEntry_GT."Valued Quantity" := ItemLedgerEntry_PT."Remaining Quantity";
        StockValueEntry_GT."Valuation Price" := ValuationPrice_P;
        StockValueEntry_GT."Sales Stock Value" := StockValueEntry_GT."Valued Quantity" * StockValueEntry_GT."Valuation Price";
        StockValueEntry_GT."Reduction (Expected)" := -StockValueEntry_GT."Sales Stock Value";
        StockValueEntry_GT."Reduction (Actual)" := 0;
        StockValueEntry_GT."Reduction Quantity" := ItemLedgerEntry_PT."Remaining Quantity";
        StockValueEntry_GT.Expected := true;
        StockValueEntry_GT."Equation Location Code" := ItemLedgerEntry_PT."BET FN Equation Location Code";
        StockValueEntry_GT."Document No." := DocumentNo_P;
        StockValueEntry_GT."Size Run" := ItemLedgerEntry_PT."BET FN Size Run";
        StockValueEntry_GT.Size := ItemLedgerEntry_PT."BET FN Size";
        StockValueEntry_GT.Colour := ItemLedgerEntry_PT."BET FN Colour";
        StockValueEntry_GT."GTIN Code" := ItemLedgerEntry_PT."BET FN GTIN Code";
        Item_LT.Get(ItemLedgerEntry_PT."Item No.");
        StockValueEntry_GT."Ident Numbers Type Enum" := Item_LT."BET FN Ident Nos Type Enum";
        StockValueEntry_GT."Serial No." := ItemLedgerEntry_PT."Serial No.";
        StockValueEntry_GT."Lot No." := ItemLedgerEntry_PT."Lot No.";
        StockValueEntry_GT."Price Correction" := PriceCorrection;
        if StockValueEntry_GT."Price Correction" then
            StockValueEntry_GT."Reduction (Expected)" := 0;
        StockValueEntry_GT.Insert();
    end;

    internal procedure InsertEntriesFromReduction2(ItemLedgerEntry_PT: Record "Item Ledger Entry"; PostingDate_P: Date; ValuationPrice_P: Decimal; DocumentNo_P: Code[20]; PriceCorrection: Boolean)
    var
        Item_LT: Record Item;
        SequenceNoMgt: Codeunit "Sequence No. Mgt.";
    begin
        // VK-Lagerwertposten aus Brutto-Preisabschrift
        StockValueEntry_GT.Init();
        StockValueEntry_GT."Entry No." := SequenceNoMgt.GetNextSeqNo(Database::"BET FN Stock Value Entry");
        StockValueEntry_GT."Posting Date" := PostingDate_P;
        StockValueEntry_GT."Item No." := ItemLedgerEntry_PT."Item No.";
        StockValueEntry_GT."Variant Code" := ItemLedgerEntry_PT."Variant Code";
        StockValueEntry_GT."Location Code" := ItemLedgerEntry_PT."Location Code";
        StockValueEntry_GT."Item Ledger Entry Type" := ItemLedgerEntry_PT."Entry Type";
        StockValueEntry_GT."Item Ledger Entry No." := ItemLedgerEntry_PT."Entry No.";
        StockValueEntry_GT.Positive := ItemLedgerEntry_PT.Positive;
        StockValueEntry_GT."Stock Value Entry Type" := StockValueEntry_GT."Stock Value Entry Type"::Reduction;
        StockValueEntry_GT."Valued Quantity" := ItemLedgerEntry_PT."Remaining Quantity";
        StockValueEntry_GT."Valuation Price" := ValuationPrice_P;
        StockValueEntry_GT."Sales Stock Value" := StockValueEntry_GT."Valued Quantity" * StockValueEntry_GT."Valuation Price";
        StockValueEntry_GT."Reduction (Expected)" := -StockValueEntry_GT."Sales Stock Value";
        StockValueEntry_GT."Reduction (Actual)" := 0;
        StockValueEntry_GT."Reduction Quantity" := ItemLedgerEntry_PT."Remaining Quantity";
        StockValueEntry_GT.Expected := true;
        StockValueEntry_GT."Equation Location Code" := ItemLedgerEntry_PT."BET FN Equation Location Code";
        StockValueEntry_GT."Document No." := DocumentNo_P;
        StockValueEntry_GT."Size Run" := ItemLedgerEntry_PT."BET FN Size Run";
        StockValueEntry_GT.Size := ItemLedgerEntry_PT."BET FN Size";
        StockValueEntry_GT.Colour := ItemLedgerEntry_PT."BET FN Colour";
        StockValueEntry_GT."GTIN Code" := ItemLedgerEntry_PT."BET FN GTIN Code";
        Item_LT.Get(ItemLedgerEntry_PT."Item No.");
        StockValueEntry_GT."Ident Numbers Type Enum" := Item_LT."BET FN Ident Nos Type Enum";
        StockValueEntry_GT."Serial No." := ItemLedgerEntry_PT."Serial No.";
        StockValueEntry_GT."Lot No." := ItemLedgerEntry_PT."Lot No.";
        StockValueEntry_GT."Price Correction" := PriceCorrection;
        if StockValueEntry_GT."Price Correction" then
            StockValueEntry_GT."Reduction (Expected)" := 0;
        StockValueEntry_GT.Insert();
    end;

    procedure FindAppliedEntriesToAdjust(ItemLedgerEntry_PT: Record "Item Ledger Entry"; StockValue_P: Decimal; ReductionExp_P: Decimal)
    var
        ItemApplicationEntry_LT: Record "Item Application Entry";
        ItemLedgerEntry_LT: Record "Item Ledger Entry";
        ReductionPrice_L: Decimal;
        TotalReductionAct_L: Decimal;
        TotalReductionExp_L: Decimal;
        TotalStockValue_L: Decimal;
    begin
        // Holt Bewertungspreis und wieder freizugebende Erwartete Abschrift über die zugehörigen Artikelausgleichsposten

        ItemApplicationEntry_LT.Reset();
        if ItemLedgerEntry_PT.Positive then begin
            ItemApplicationEntry_LT.Reset();
            ItemApplicationEntry_LT.SetCurrentKey("Inbound Item Entry No.", "Outbound Item Entry No.", "Cost Application");
            ItemApplicationEntry_LT.SetRange("Inbound Item Entry No.", ItemLedgerEntry_PT."Entry No.");
            ItemApplicationEntry_LT.SetFilter("Outbound Item Entry No.", '<>%1', 0);
            if ItemLedgerEntry_PT."Entry Type" = ItemLedgerEntry_PT."Entry Type"::Transfer then begin
                ItemApplicationEntry_LT.SetRange("Transferred-from Entry No.", 0);
                ItemApplicationEntry_LT.SetRange("BET FN Fashion Old Entry No", 0);
            end;
            if ItemApplicationEntry_LT.FindSet() then
                repeat
                    Clear(TotalStockValue_L);
                    Clear(TotalReductionExp_L);
                    Clear(TotalReductionAct_L);
                    CalcValues(ItemApplicationEntry_LT."Outbound Item Entry No.",
                               TotalStockValue_L,
                               TotalReductionExp_L,
                               TotalReductionAct_L,
                               ItemApplicationEntry_LT.Quantity);

                    if ((TotalStockValue_L / ItemApplicationEntry_LT.Quantity) <> StockValue_P) or
                       ((TotalReductionExp_L / ItemApplicationEntry_LT.Quantity) <> (ReductionExp_P / ItemLedgerEntry_PT.Quantity))
                    then begin
                        ItemLedgerEntry_LT.Get(ItemApplicationEntry_LT."Outbound Item Entry No.");
                        InitGrossSalesValueEntry(ItemLedgerEntry_LT);
                        StockValueEntry_GT."Stock Value Entry Type" := StockValueEntry_GT."Stock Value Entry Type"::"Stock Value";
                        StockValueEntry_GT."Valuation Price" := StockValue_P - (TotalStockValue_L / ItemApplicationEntry_LT.Quantity);
                        StockValueEntry_GT."Valued Quantity" := ItemApplicationEntry_LT.Quantity;
                        StockValueEntry_GT."Sales Stock Value" := StockValueEntry_GT."Valuation Price" * ItemApplicationEntry_LT.Quantity;

                        if (TotalReductionExp_L / ItemApplicationEntry_LT.Quantity) <> (ReductionExp_P / ItemLedgerEntry_PT.Quantity) then begin
                            ReductionPrice_L := (TotalReductionExp_L / ItemApplicationEntry_LT.Quantity) - (ReductionExp_P / ItemLedgerEntry_PT.Quantity);

                            if ItemLedgerEntry_LT."Entry Type" = ItemLedgerEntry_LT."Entry Type"::Sale then begin
                                StockValueEntry_GT."Reduction (Expected)" := ReductionPrice_L * StockValueEntry_GT."Valued Quantity" * -1;
                                StockValueEntry_GT."Reduction (Actual)" := ReductionPrice_L * StockValueEntry_GT."Valued Quantity";
                                if (StockValueEntry_GT."Reduction (Expected)" <> 0) or (StockValueEntry_GT."Reduction (Actual)" <> 0) then
                                    StockValueEntry_GT."Reduction Quantity" := StockValueEntry_GT."Valued Quantity";
                            end else begin
                                StockValueEntry_GT."Reduction (Expected)" := ReductionPrice_L * StockValueEntry_GT."Valued Quantity" * -1;
                                if (StockValueEntry_GT."Reduction (Expected)" <> 0) or (StockValueEntry_GT."Reduction (Actual)" <> 0) then
                                    StockValueEntry_GT."Reduction Quantity" := StockValueEntry_GT."Valued Quantity";
                            end;
                        end;
                        StockValueEntry_GT.Adjustment := true;
                        StockValueEntry_GT.Insert();
                    end;
                until ItemApplicationEntry_LT.Next() = 0;
        end;
    end;

    [Obsolete('#38796 Pending removal - not needed anymore after refactoring to sequence no mgt call in init', '26.4')]
    procedure InsertStockValueEntryForPriceMgtDetailLine(ItemLedgerEntry_PT: Record "Item Ledger Entry"; var PriceMgtDetailLine_PT: Record "BET FN Price Mgt Detail Line"; PstdPriceManagement_PT: Record "BET FN Posted Price Mgt Header"; var NextStockValueEntryNo_P: Integer)
    var
        StockValueEntry_LT: Record "BET FN Stock Value Entry";
        NewValuationPrice_L: Decimal;
        OldValuationPrice_L: Decimal;
    begin
        BETFNFashionSetup.Get();
        if BETFNFashionSetup."Skip Stock Value Entries" then
            exit;
        // Insert stock value entries for posted price mgt detail line.
        StockValueEntry_LT.Reset();
        StockValueEntry_LT.SetRange("Item Ledger Entry No.", ItemLedgerEntry_PT."Entry No.");
        if not StockValueEntry_LT.IsEmpty() then begin
            StockValueEntry_LT.CalcSums("Valuation Price");
            OldValuationPrice_L := StockValueEntry_LT."Valuation Price";
        end else
            Clear(OldValuationPrice_L);

        NewValuationPrice_L := PriceMgtDetailLine_PT."New Gross Sales Price (LCY)" - OldValuationPrice_L;

        PriceMgtDetailLine_PT.Quantity := PriceMgtDetailLine_PT.Quantity + ItemLedgerEntry_PT."Remaining Quantity";

        PriceMgtDetailLine_PT."Inventory Sales Value" := PriceMgtDetailLine_PT."Inventory Sales Value"
                                                          + OldValuationPrice_L * ItemLedgerEntry_PT."Remaining Quantity";
        PriceMgtDetailLine_PT."New Inventory Sales Value" := PriceMgtDetailLine_PT."New Inventory Sales Value"
                                                              + (PriceMgtDetailLine_PT."New Gross Sales Price (LCY)" * ItemLedgerEntry_PT."Remaining Quantity");

        PriceMgtDetailLine_PT."Reduction Amount" := PriceMgtDetailLine_PT."Reduction Amount"
                                                    - (NewValuationPrice_L * ItemLedgerEntry_PT."Remaining Quantity");

        if NewValuationPrice_L <> 0 then
            InsertEntriesFromReduction2(ItemLedgerEntry_PT, WorkDate(), NewValuationPrice_L, PstdPriceManagement_PT."No.", PstdPriceManagement_PT."Price Correction");
    end;

    internal procedure InsertStockValueEntryForPriceMgtDetailLine(ItemLedgerEntry_PT: Record "Item Ledger Entry"; var PriceMgtDetailLine_PT: Record "BET FN Price Mgt Detail Line"; PstdPriceManagement_PT: Record "BET FN Posted Price Mgt Header")
    var
        StockValueEntry_LT: Record "BET FN Stock Value Entry";
        NewValuationPrice_L: Decimal;
        OldValuationPrice_L: Decimal;
    begin
        BETFNFashionSetup.Get();
        if BETFNFashionSetup."Skip Stock Value Entries" then
            exit;
        // Insert stock value entries for posted price mgt detail line.
        StockValueEntry_LT.Reset();
        StockValueEntry_LT.SetRange("Item Ledger Entry No.", ItemLedgerEntry_PT."Entry No.");
        if not StockValueEntry_LT.IsEmpty() then begin
            StockValueEntry_LT.CalcSums("Valuation Price");
            OldValuationPrice_L := StockValueEntry_LT."Valuation Price";
        end else
            Clear(OldValuationPrice_L);

        NewValuationPrice_L := PriceMgtDetailLine_PT."New Gross Sales Price (LCY)" - OldValuationPrice_L;

        PriceMgtDetailLine_PT.Quantity := PriceMgtDetailLine_PT.Quantity + ItemLedgerEntry_PT."Remaining Quantity";

        PriceMgtDetailLine_PT."Inventory Sales Value" := PriceMgtDetailLine_PT."Inventory Sales Value"
                                                          + OldValuationPrice_L * ItemLedgerEntry_PT."Remaining Quantity";
        PriceMgtDetailLine_PT."New Inventory Sales Value" := PriceMgtDetailLine_PT."New Inventory Sales Value"
                                                              + (PriceMgtDetailLine_PT."New Gross Sales Price (LCY)" * ItemLedgerEntry_PT."Remaining Quantity");

        PriceMgtDetailLine_PT."Reduction Amount" := PriceMgtDetailLine_PT."Reduction Amount"
                                                    - (NewValuationPrice_L * ItemLedgerEntry_PT."Remaining Quantity");

        if NewValuationPrice_L <> 0 then
            InsertEntriesFromReduction2(ItemLedgerEntry_PT, WorkDate(), NewValuationPrice_L, PstdPriceManagement_PT."No.", PstdPriceManagement_PT."Price Correction");
    end;

    procedure InsertStockValueEntryForTransferCorrection(var ItemLedgerEntry: Record "Item Ledger Entry")
    begin
        // Just to fix the stock value entries for undoing transfer shipments.
        if (ItemLedgerEntry."Entry Type" = ItemLedgerEntry."Entry Type"::Transfer) and ItemLedgerEntry.Correction then begin
            ItemLedgerEntry."BET FN Transfer Correction" := true;
            InsertEntriesFromItemLedgerEntry(ItemLedgerEntry);
        end;
    end;

    [Obsolete('#38796 Pending removal - not needed anymore after refactoring to sequence no mgt call in init', '26.4')]
    procedure GetLastStockValueEntryNo(): Decimal
    var
        SequenceNoMgt: Codeunit "Sequence No. Mgt.";
    begin
        exit(SequenceNoMgt.GetNextSeqNo(Database::"BET FN Stock Value Entry"));
    end;

    local procedure GetFashionSetup()
    var
        BETFNHelpersSetup: Codeunit "BET FN Helpers - Setup";
    begin
        if not GotFashionSetup then begin
            BETFNHelpersSetup.GetFashionSetup(BETFNFashionSetup);
            GotFashionSetup := true;
        end;
    end;
}

