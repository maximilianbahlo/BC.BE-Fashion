/// <summary>
/// [fn-core]
/// Modules: 
/// </summary>
codeunit 5232655 "BET FN Key Data Calculate Mgt"
{
    Access = Public;
    Permissions = tabledata "BET FN Location Group" = r,
                      tabledata "General Ledger Setup" = r,
                      tabledata "Item" = r,
                      tabledata "Item Journal Line" = r,
                      tabledata "Item Ledger Entry" = r,
                      tabledata "Item Variant" = r,
                      tabledata "Location" = r,
                      tabledata "Value Entry" = r;

    /// <summary>
    /// GetAverageUnitCostReturnOrders.
    /// </summary>
    /// <param name="SalesLine">VAR Record "Sales Line".</param>
    /// <param name="CalledByFieldNo">Integer.</param>
    /// <param name="UnitCost">VAR Decimal.</param>
    /// <returns>Return value of type Boolean.</returns>
    procedure GetAverageUnitCostReturnOrders(var SalesLine: Record "Sales Line"; CalledByFieldNo: Integer; var UnitCost: Decimal): Boolean
    var
        Item: Record Item;
        ItemJournalLine: Record "Item Journal Line";
    begin
        //Aufruf T37
        if SalesLine."Document Type" in [SalesLine."Document Type"::Invoice,
                                         SalesLine."Document Type"::Order,
                                         SalesLine."Document Type"::Quote]
        then
            exit(false);

        if SalesLine.Type <> SalesLine.Type::Item then
            exit(false);

        if SalesLine."No." = '' then
            exit(false);

        if SalesLine."Variant Code" = '' then
            exit(false);

        if SalesLine."Location Code" = '' then
            exit(false);

        UnitCost := CalculateAvarageUnitCost(SalesLine."No.",
                                             SalesLine."Variant Code",
                                             SalesLine."Location Code",
                                             true); //Last positiv Unit Cost


        if UnitCost = 0 then begin
            Item.Get(SalesLine."No.");
            Clear(ItemJournalLine);
            ItemJournalLine."Item No." := SalesLine."No.";
            ItemJournalLine."Variant Code" := SalesLine."Variant Code";
            ItemJournalLine."BET FN Vendor No" := Item."Vendor No.";
            ItemJournalLine."Location Code" := SalesLine."Location Code";
            ItemJournalLine."Unit of Measure Code" := SalesLine."Unit of Measure Code";
            ItemJournalLine."Posting Date" := WorkDate();

            ItemJournalLine.ApplyPrice(Enum::"Price Type"::Purchase, 0);

            UnitCost := ItemJournalLine."Unit Amount";

            if Item."Indirect Cost %" <> 0 then
                UnitCost := UnitCost + (UnitCost * Item."Indirect Cost %" / 100);
        end;

        exit(true);
    end;

    /// <summary>
    /// GetAverageUnitCostForItemJnlLine.
    /// </summary>
    /// <param name="ItemJournalLine">VAR Record "Item Journal Line".</param>
    /// <param name="CalledByFieldNo">Integer.</param>
    /// <param name="UnitCost">VAR Decimal.</param>
    /// <returns>Return value of type Boolean.</returns>
    procedure GetAverageUnitCostForItemJnlLine(var ItemJournalLine: Record "Item Journal Line"; CalledByFieldNo: Integer; var UnitCost: Decimal): Boolean
    var
        DecimalBuffer: Decimal;
        Result: Boolean;
        IsHandled: Boolean;
    begin
        //Aufruf T83
        if ItemJournalLine."Entry Type" <> ItemJournalLine."Entry Type"::"Positive Adjmt." then
            exit(false);

        if ItemJournalLine."Item No." = '' then
            exit(false);

        if ItemJournalLine."Variant Code" = '' then
            exit(false);

        if ItemJournalLine."Location Code" = '' then
            exit(false);

        IsHandled := false;
        Result := false;

        OnBeforeGetAverageUnitCostForItemJnlLine(ItemJournalLine, CalledByFieldNo, UnitCost, Result, IsHandled);

        if IsHandled then
            exit(Result);

        DecimalBuffer := ItemJournalLine."Indirect Cost %";

        UnitCost := CalculateAvarageUnitCost(ItemJournalLine."Item No.",
                                             ItemJournalLine."Variant Code",
                                             ItemJournalLine."Location Code",
                                             true);//Last positiv Unit Cost

        if UnitCost <= 0 then begin
            ItemJournalLine.ApplyPrice(Enum::"Price Type"::Purchase, CalledByFieldNo);

            UnitCost := ItemJournalLine."Unit Amount";
            ItemJournalLine."Indirect Cost %" := DecimalBuffer;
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
    [Obsolete('#15543 Pending removal - Use GetAverageUnitCostFromExternal2 instead', '25.0')]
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

    /// <summary>
    /// GetAverageUnitCostFromExternal2.
    /// </summary>
    /// <param name="ItemNo"></param>
    /// <param name="VariantCode"></param>
    /// <param name="Location"></param>
    /// <param name="LastUnitCost"></param>
    /// <param name="UnitCost"></param>
    /// <returns></returns>
    procedure GetAverageUnitCostFromExternal2(ItemNo: Code[20]; VariantCode: Code[10]; Location: Code[10]; LastUnitCost: Boolean; var UnitCost: Decimal): Boolean
    begin

        if ItemNo = '' then
            exit(false);

        if VariantCode = '' then
            exit(false);

        if Location = '' then
            exit(false);

        UnitCost := CalculateAvarageUnitCost(ItemNo,
                                               VariantCode,
                                               Location,
                                               true); //Last positiv Unit Cost


        exit(true)
    end;

    /// <summary>
    /// CalculateAvarageUnitCost.
    /// </summary>
    /// <param name="ItemNo"></param>
    /// <param name="VariantCode"></param>
    /// <param name="Location"></param>
    /// <param name="LastUnitCost"></param>
    /// <returns></returns>
    local procedure CalculateAvarageUnitCost(ItemNo: Code[20]; VariantCode: Code[10]; Location: Code[10]; LastUnitCost: Boolean): Decimal
    var
        BETFNLocationGroup: Record "BET FN Location Group";
        Item: Record Item;
        ItemVariant: Record "Item Variant";
        LocationLocal: Record Location;
        UnitCost: Decimal;
        LocationFilter: Text;
    begin
        if ItemNo = '' then
            exit(0);

        if VariantCode = '' then
            exit(0);

        if Location = '' then
            exit(0);

        Clear(UnitCost);
        Clear(LocationFilter);
        Item.Get(ItemNo);
        ItemVariant.Get(ItemNo, VariantCode);
        LocationLocal.Get(Location);

        if LocationLocal."BET FN Loc Gr Fltr Ut Cst Calc" <> '' then
            LocationFilter := BETFNLocationGroup.GetLocationFilter(LocationLocal."BET FN Loc Gr Fltr Ut Cst Calc", CompanyName());

        //1.1 Schritt Lagerortgruppe / Artikel / Variante
        if LocationFilter <> '' then begin
            SetFilterOnItem(ItemVariant."Item No.", ItemVariant.Code, LocationFilter, '', Item);
            UnitCost := GetAverageUnitCost(Item, LastUnitCost);
            if UnitCost > 0 then
                exit(UnitCost);
        end;

        //1.2 Schritt Lagerort / Artikel / Variante
        SetFilterOnItem(ItemVariant."Item No.", ItemVariant.Code, LocationLocal.Code, '', Item);
        UnitCost := GetAverageUnitCost(Item, LastUnitCost);
        if UnitCost > 0 then
            exit(UnitCost);

        //2 Schritt Artikel / Variante
        SetFilterOnItem(ItemVariant."Item No.", ItemVariant.Code, '', '', Item);
        UnitCost := GetAverageUnitCost(Item, LastUnitCost);
        if UnitCost > 0 then
            exit(UnitCost);

        //3.1 Schritt Lagerortgruppe / Artikel
        if LocationFilter <> '' then begin
            SetFilterOnItem(ItemVariant."Item No.", '', LocationFilter, '', Item);
            UnitCost := GetAverageUnitCost(Item, LastUnitCost);
            if UnitCost > 0 then
                exit(UnitCost);
        end;

        //3.1 Schritt Lagerort / Artikel
        SetFilterOnItem(ItemVariant."Item No.", '', LocationLocal.Code, '', Item);
        UnitCost := GetAverageUnitCost(Item, LastUnitCost);
        if UnitCost > 0 then
            exit(UnitCost);

        //4 Schritt Artikel
        SetFilterOnItem(ItemVariant."Item No.", '', '', '', Item);
        UnitCost := GetAverageUnitCost(Item, LastUnitCost);
        if UnitCost > 0 then
            exit(UnitCost);

        exit(0);
    end;

    /// <summary>
    /// SetFilterOnItem.
    /// </summary>
    /// <param name="ItemNo"></param>
    /// <param name="VariantCode"></param>
    /// <param name="Location"></param>
    /// <param name="DateFilter"></param>
    /// <param name="Item"></param>
    local procedure SetFilterOnItem(ItemNo: Code[20]; VariantCode: Code[10]; Location: Text; DateFilter: Text[50]; var Item: Record Item)
    begin
        Clear(Item);
        Item.Get(ItemNo);
        Item.SetFilter("Variant Filter", VariantCode);
        Item.SetFilter("Location Filter", Location);
        if DateFilter <> '' then
            Item.SetFilter("Date Filter", DateFilter);
    end;

    /// <summary>
    /// GetAverageUnitCost.
    /// </summary>
    /// <param name="Item"></param>
    /// <param name="LastUnitCost"></param>
    /// <returns></returns>
    local procedure GetAverageUnitCost(var Item: Record Item; LastUnitCost: Boolean): Decimal
    var
        ItemCostManagement: Codeunit ItemCostManagement;
        AverageCostACY: Decimal;
        AverageCostLCY: Decimal;
    begin
        Clear(ItemCostManagement);
        if LastUnitCost then
            GetLastPostivUnitCost(Item, AverageCostLCY) //Letzter
        else
            ItemCostManagement.CalculateAverageCost(Item, AverageCostLCY, AverageCostACY); //Durchschnitt
                                                                                           //Standard aber local CalcLastAdjEntryAvgCost hole den letzten aktiven (leider aber local)

        if AverageCostLCY <= 0 then begin
            AverageCostLCY := 0;
            AverageCostACY := 0;
        end;

        exit(AverageCostLCY);
    end;

    /// <summary>
    /// GetLastPostivUnitCost.
    /// </summary>
    /// <param name="Item"></param>
    /// <param name="AverageCostLCY"></param>
    local procedure GetLastPostivUnitCost(var Item: Record Item; var AverageCostLCY: Decimal)
    var
        ItemLedgerEntry: Record "Item Ledger Entry";
        ValueEntry: Record "Value Entry";
        GLSetup: Record "General Ledger Setup";
    begin
        AverageCostLCY := 0;
        ItemLedgerEntry.Reset();
        ItemLedgerEntry.SetCurrentKey("Item No.", Open, "Variant Code", Positive, "Location Code", "Posting Date");
        ItemLedgerEntry.SetRange("Item No.", Item."No.");
        ItemLedgerEntry.SetRange(Positive, true);
        ItemLedgerEntry.SetFilter("Location Code", Item.GetFilter("Location Filter"));
        ItemLedgerEntry.SetFilter("Variant Code", Item.GetFilter("Variant Filter"));
        ItemLedgerEntry.SetFilter("Posting Date", Item.GetFilter("Date Filter"));
        if ItemLedgerEntry.FindLast() then begin

            ValueEntry.Reset();
            ValueEntry.SetCurrentKey("Item Ledger Entry No.", "Entry Type");
            ValueEntry.SetRange("Item Ledger Entry No.", ItemLedgerEntry."Entry No.");
            ValueEntry.CalcSums("Item Ledger Entry Quantity");
            if ValueEntry."Item Ledger Entry Quantity" > 0 then begin
                ValueEntry.CalcSums("Cost Amount (Actual)", "Cost Amount (Expected)");
                GLSetup.Get();
                AverageCostLCY := Round(((ValueEntry."Cost Amount (Actual)" + ValueEntry."Cost Amount (Expected)")) / ValueEntry."Item Ledger Entry Quantity", GLSetup."Unit-Amount Rounding Precision");

                if AverageCostLCY < 0 then
                    AverageCostLCY := 0;
            end;
        end;
    end;

    [IntegrationEvent(false, false)]
    local procedure OnBeforeGetAverageUnitCostForItemJnlLine(var ItemJournalLine: Record "Item Journal Line"; CalledByFieldNo: Integer; var UnitCost: Decimal; var Result: Boolean; var IsHandled: Boolean)
    begin
    end;
}

