/// <summary>
/// [fn-core]
/// Modules: 
/// </summary>
codeunit 5232655 "BET FN Key Data Calculate Mgt"
{


    /// <summary>
    /// GetAverageUnitCostReturnOrders.
    /// </summary>
    /// <param name="SalesLine_PT">VAR Record "Sales Line".</param>
    /// <param name="CalledByFieldNo_P">Integer.</param>
    /// <param name="UnitCost_P">VAR Decimal.</param>
    /// <returns>Return value of type Boolean.</returns>
    procedure GetAverageUnitCostReturnOrders(var SalesLine_PT: Record "Sales Line"; CalledByFieldNo_P: Integer; var UnitCost_P: Decimal): Boolean
    var
        Item: Record Item;
        ItemJournalLine: Record "Item Journal Line";
    begin
        //Aufruf T37
        if SalesLine_PT."Document Type" in [SalesLine_PT."Document Type"::Invoice,
                                            SalesLine_PT."Document Type"::Order,
                                            SalesLine_PT."Document Type"::Quote]
        then
            exit(false);

        if SalesLine_PT.Type <> SalesLine_PT.Type::Item then
            exit(false);

        if SalesLine_PT."No." = '' then
            exit(false);

        if SalesLine_PT."Variant Code" = '' then
            exit(false);

        if SalesLine_PT."Location Code" = '' then
            exit(false);

        UnitCost_P := CalculateAvarageUnitCost(SalesLine_PT."No.",
                                               SalesLine_PT."Variant Code",
                                               SalesLine_PT."Location Code",
                                               true); //Last positiv Unit Cost


        if UnitCost_P = 0 then begin
            Item.Get(SalesLine_PT."No.");
            Clear(ItemJournalLine);
            ItemJournalLine."Item No." := SalesLine_PT."No.";
            ItemJournalLine."Variant Code" := SalesLine_PT."Variant Code";
            ItemJournalLine."BET FN Vendor No" := Item."Vendor No.";
            ItemJournalLine."Location Code" := SalesLine_PT."Location Code";
            ItemJournalLine."Unit of Measure Code" := SalesLine_PT."Unit of Measure Code";
            ItemJournalLine."Posting Date" := WorkDate();

            ItemJournalLine.ApplyPrice(Enum::"Price Type"::Purchase, 0);

            UnitCost_P := ItemJournalLine."Unit Amount";

            if Item."Indirect Cost %" <> 0 then
                UnitCost_P := UnitCost_P + (UnitCost_P * Item."Indirect Cost %" / 100);
        end;

        exit(true);
    end;

    /// <summary>
    /// GetAverageUnitCostForItemJnlLine.
    /// </summary>
    /// <param name="ItemJournalLine_PT">VAR Record "Item Journal Line".</param>
    /// <param name="CalledByFieldNo_P">Integer.</param>
    /// <param name="UnitCost_P">VAR Decimal.</param>
    /// <returns>Return value of type Boolean.</returns>
    procedure GetAverageUnitCostForItemJnlLine(var ItemJournalLine_PT: Record "Item Journal Line"; CalledByFieldNo_P: Integer; var UnitCost_P: Decimal): Boolean
    var
        DecimalBuffer_L: Decimal;
    begin
        //Aufruf T83
        if ItemJournalLine_PT."Entry Type" <> ItemJournalLine_PT."Entry Type"::"Positive Adjmt." then
            exit(false);

        if ItemJournalLine_PT."Item No." = '' then
            exit(false);

        if ItemJournalLine_PT."Variant Code" = '' then
            exit(false);

        if ItemJournalLine_PT."Location Code" = '' then
            exit(false);

        DecimalBuffer_L := ItemJournalLine_PT."Indirect Cost %";

        UnitCost_P := CalculateAvarageUnitCost(ItemJournalLine_PT."Item No.",
                                               ItemJournalLine_PT."Variant Code",
                                               ItemJournalLine_PT."Location Code",
                                               true);//Last positiv Unit Cost

        if UnitCost_P <= 0 then begin
            ItemJournalLine_PT.ApplyPrice(Enum::"Price Type"::Purchase, CalledByFieldNo_P);

            UnitCost_P := ItemJournalLine_PT."Unit Amount";
            ItemJournalLine_PT."Indirect Cost %" := DecimalBuffer_L;
        end;

        exit(true);
    end;


    /// <summary>
    /// GetAverageUnitCostFromExternal.
    /// </summary>
    /// <param name="ItemNo_P">Code[20].</param>
    /// <param name="VariantCode_P">Code[10].</param>
    /// <param name="Location_P">Code[10].</param>
    /// <param name="DateFilter_P">Text[50].</param>
    /// <param name="LastUnitCost_P">Boolean.</param>
    /// <param name="UnitCost_P">VAR Decimal.</param>
    /// <returns>Return value of type Boolean.</returns>
    procedure GetAverageUnitCostFromExternal(ItemNo_P: Code[20]; VariantCode_P: Code[10]; Location_P: Code[10]; DateFilter_P: Text[50]; LastUnitCost_P: Boolean; var UnitCost_P: Decimal): Boolean
    begin

        if ItemNo_P = '' then
            exit(false);

        if VariantCode_P = '' then
            exit(false);

        if Location_P = '' then
            exit(false);

        UnitCost_P := CalculateAvarageUnitCost(ItemNo_P,
                                               VariantCode_P,
                                               Location_P,
                                               true); //Last positiv Unit Cost


        exit(true)
    end;

    local procedure CalculateAvarageUnitCost(ItemNo_P: Code[20]; VariantCode_P: Code[10]; Location_P: Code[10]; LastUnitCost_P: Boolean): Decimal
    var
        LocationGroup_LT: Record "BET FN Location Group";
        Item_LT: Record Item;
        ItemVariant_LT: Record "Item Variant";
        Location_LT: Record Location;
        UnitCost_L: Decimal;
        LocationFilter_L: Text;
    begin
        if ItemNo_P = '' then
            exit(0);

        if VariantCode_P = '' then
            exit(0);

        if Location_P = '' then
            exit(0);

        Clear(UnitCost_L);
        Clear(LocationFilter_L);
        Item_LT.Get(ItemNo_P);
        ItemVariant_LT.Get(ItemNo_P, VariantCode_P);
        Location_LT.Get(Location_P);

        if Location_LT."BET FN Loc Gr Fltr Ut Cst Calc" <> '' then
            LocationFilter_L := LocationGroup_LT.GetLocationFilter(Location_LT."BET FN Loc Gr Fltr Ut Cst Calc", CompanyName());

        //1.1 Schritt Lagerortgruppe / Artikel / Variante
        if LocationFilter_L <> '' then begin
            SetFilterOnItem(ItemVariant_LT."Item No.", ItemVariant_LT.Code, LocationFilter_L, '', Item_LT);
            UnitCost_L := GetAverageUnitCost(Item_LT, LastUnitCost_P);
            if UnitCost_L > 0 then
                exit(UnitCost_L);
        end;

        //1.2 Schritt Lagerort / Artikel / Variante
        SetFilterOnItem(ItemVariant_LT."Item No.", ItemVariant_LT.Code, Location_LT.Code, '', Item_LT);
        UnitCost_L := GetAverageUnitCost(Item_LT, LastUnitCost_P);
        if UnitCost_L > 0 then
            exit(UnitCost_L);

        //2 Schritt Artikel / Variante
        SetFilterOnItem(ItemVariant_LT."Item No.", ItemVariant_LT.Code, '', '', Item_LT);
        UnitCost_L := GetAverageUnitCost(Item_LT, LastUnitCost_P);
        if UnitCost_L > 0 then
            exit(UnitCost_L);

        //3.1 Schritt Lagerortgruppe / Artikel
        if LocationFilter_L <> '' then begin
            SetFilterOnItem(ItemVariant_LT."Item No.", '', LocationFilter_L, '', Item_LT);
            UnitCost_L := GetAverageUnitCost(Item_LT, LastUnitCost_P);
            if UnitCost_L > 0 then
                exit(UnitCost_L);
        end;

        //3.1 Schritt Lagerort / Artikel
        SetFilterOnItem(ItemVariant_LT."Item No.", '', Location_LT.Code, '', Item_LT);
        UnitCost_L := GetAverageUnitCost(Item_LT, LastUnitCost_P);
        if UnitCost_L > 0 then
            exit(UnitCost_L);

        //4 Schritt Artikel
        SetFilterOnItem(ItemVariant_LT."Item No.", '', '', '', Item_LT);
        UnitCost_L := GetAverageUnitCost(Item_LT, LastUnitCost_P);
        if UnitCost_L > 0 then
            exit(UnitCost_L);

        exit(0);
    end;

    local procedure SetFilterOnItem(ItemNo_P: Code[20]; VariantCode_P: Code[10]; Location_P: Text; DateFilter_P: Text[50]; var Item_PT: Record Item)
    begin
        Clear(Item_PT);
        Item_PT.Get(ItemNo_P);
        Item_PT.SetFilter("Variant Filter", VariantCode_P);
        Item_PT.SetFilter("Location Filter", Location_P);
        if DateFilter_P <> '' then
            Item_PT.SetFilter("Date Filter", DateFilter_P);
    end;

    local procedure GetAverageUnitCost(var Item_PT: Record Item; LastUnitCost_P: Boolean): Decimal
    var
        ItemCostMgt_LC: Codeunit ItemCostManagement;
        AverageCostACY_L: Decimal;
        AverageCostLCY_L: Decimal;
    begin
        Clear(ItemCostMgt_LC);
        if LastUnitCost_P then
            GetLastPostivUnitCost(Item_PT, AverageCostLCY_L) //Letzter
        else
            ItemCostMgt_LC.CalculateAverageCost(Item_PT, AverageCostLCY_L, AverageCostACY_L); //Durchschnitt
                                                                                              //Standard aber local CalcLastAdjEntryAvgCost hole den letzten aktiven (leider aber local)

        if AverageCostLCY_L <= 0 then begin
            AverageCostLCY_L := 0;
            AverageCostACY_L := 0;
        end;

        exit(AverageCostLCY_L);
    end;

    local procedure GetLastPostivUnitCost(var Item_PT: Record Item; var AverageCostLCY_P: Decimal)
    var
        ItemLedgerEntry_LT: Record "Item Ledger Entry";
        ValueEntry_LT: Record "Value Entry";
    begin
        AverageCostLCY_P := 0;
        ItemLedgerEntry_LT.Reset();
        ItemLedgerEntry_LT.SetCurrentKey("Item No.", Open, "Variant Code", Positive, "Location Code", "Posting Date");
        ItemLedgerEntry_LT.SetRange("Item No.", Item_PT."No.");
        ItemLedgerEntry_LT.SetRange(Positive, true);
        ItemLedgerEntry_LT.SetFilter("Location Code", Item_PT.GetFilter("Location Filter"));
        ItemLedgerEntry_LT.SetFilter("Variant Code", Item_PT.GetFilter("Variant Filter"));
        ItemLedgerEntry_LT.SetFilter("Posting Date", Item_PT.GetFilter("Date Filter"));
        if ItemLedgerEntry_LT.FindLast() then begin

            ValueEntry_LT.Reset();
            ValueEntry_LT.SetCurrentKey("Item Ledger Entry No.", "Entry Type");
            ValueEntry_LT.SetRange("Item Ledger Entry No.", ItemLedgerEntry_LT."Entry No.");
            ValueEntry_LT.CalcSums("Item Ledger Entry Quantity");
            if ValueEntry_LT."Item Ledger Entry Quantity" > 0 then begin
                ValueEntry_LT.CalcSums("Cost Amount (Actual)", "Cost Amount (Expected)");
                AverageCostLCY_P := Round(((ValueEntry_LT."Cost Amount (Actual)" + ValueEntry_LT."Cost Amount (Expected)")) / ValueEntry_LT."Item Ledger Entry Quantity");

                if AverageCostLCY_P < 0 then
                    AverageCostLCY_P := 0;
            end;
        end;
    end;
}

