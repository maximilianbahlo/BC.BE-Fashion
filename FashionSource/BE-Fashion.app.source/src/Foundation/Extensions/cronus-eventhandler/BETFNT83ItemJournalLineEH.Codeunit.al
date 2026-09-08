/// <summary>
/// Codeunit contains event subscribers for table 83 "Item Journal Line".
/// Modules: [cronus-object-functions] [consignment] [sales-bonus] [price-calculation]
/// </summary>
codeunit 5407850 "BET FN T83ItemJournalLineEH"
{
    Access = Public;

    [EventSubscriber(ObjectType::Table, Database::"Item Journal Line", OnAfterCopyItemJnlLineFromSalesLine, '', false, false)]
    local procedure ItemJournalLine_OnAfterCopyItemJnlLineFromSalesLine(var ItemJnlLine: Record "Item Journal Line"; SalesLine: Record "Sales Line")
    var
        ItemJournalLineFunctions_LC: Codeunit "BET FN Item Jnl Line Funcs";
    begin
        // [cronus-object-functions] Fill FN fields in CopyFromSalesLine().
        ItemJournalLineFunctions_LC.FillFNFieldsInItemJrnlLineFromSalesLine(ItemJnlLine, SalesLine);
    end;

    [EventSubscriber(ObjectType::Table, Database::"Item Journal Line", OnAfterCopyItemJnlLineFromPurchLine, '', false, false)]
    local procedure ItemJournalLine_OnAfterCopyItemJnlLineFromPurchLine(var ItemJnlLine: Record "Item Journal Line"; PurchLine: Record "Purchase Line")
    var
        ItemJournalLineFunctions_LC: Codeunit "BET FN Item Jnl Line Funcs";
    begin
        // [cronus-object-functions] Fill FN fields in CopyFromPurchLine().
        ItemJournalLineFunctions_LC.FillFNFieldsInItemJrnlLineFromPurchLine(ItemJnlLine, PurchLine);
    end;

    [EventSubscriber(ObjectType::Table, Database::"Item Journal Line", OnAfterCopyItemJnlLineFromSalesHeader, '', false, false)]
    local procedure ItemJournalLine_OnAfterCopyItemJnlLineFromSalesHeader(var ItemJnlLine: Record "Item Journal Line"; SalesHeader: Record "Sales Header")
    var
        ItemJournalLineFunctions_LC: Codeunit "BET FN Item Jnl Line Funcs";
    begin
        // [cronus-object-functions] Fill FN fields in CopyFromSalesHeader().
        ItemJournalLineFunctions_LC.FillFNFieldsInItemJnlLineFromSalesHeader(ItemJnlLine, SalesHeader);
    end;

    [EventSubscriber(ObjectType::Table, Database::"Item Journal Line", OnAfterCopyItemJnlLineFromPurchHeader, '', false, false)]
    local procedure ItemJournalLine_OnAfterCopyItemJnlLineFromPurchHeader(var ItemJnlLine: Record "Item Journal Line"; PurchHeader: Record "Purchase Header")
    var
        ItemJournalLineFunctions_LC: Codeunit "BET FN Item Jnl Line Funcs";
    begin
        // [cronus-object-functions] Fill FN fields in CopyFromPurchHeader().
        ItemJournalLineFunctions_LC.FillFNFieldsInItemJnlLineFromPurchHeader(ItemJnlLine, PurchHeader);
    end;

    [EventSubscriber(ObjectType::Table, Database::"Item Journal Line", OnValidateItemNoOnAfterGetItem, '', false, false)]
    local procedure ItemJournalLine_OnValidateItemNoOnAfterGetItem(var ItemJournalLine: Record "Item Journal Line"; Item: Record Item)
    var
        ItemJournalLineFunctions_LC: Codeunit "BET FN Item Jnl Line Funcs";
    begin
        // [cronus-object-functions] Fill FN fields on item journal line from item.
        ItemJournalLineFunctions_LC.FillFNFieldsInItemJnlLineFromItem(ItemJournalLine, Item);
    end;

    [EventSubscriber(ObjectType::Table, Database::"Item Journal Line", OnBeforeValidateEvent, "Item No.", false, false)]
    local procedure ItemJournalLine_OnBeforeValidateEvent_ItemNo(var Rec: Record "Item Journal Line"; var xRec: Record "Item Journal Line")
    var
        ItemJournalLineFunctions_LC: Codeunit "BET FN Item Jnl Line Funcs";
    begin
        // [cronus-object-functions] Clear FN fields.
        if Rec."Item No." <> xRec."Item No." then
            ItemJournalLineFunctions_LC.ClearFields_FN(Rec);
    end;

    [EventSubscriber(ObjectType::Table, Database::"Item Journal Line", OnAfterValidateEvent, "Item No.", false, false)]
    local procedure ItemJournalLine_OnAfterValidateEvent_ItemNo(var Rec: Record "Item Journal Line"; var xRec: Record "Item Journal Line"; CurrFieldNo: Integer)
    var
        ConsignmentMgt_LC: Codeunit "BET FN Consignment Mgt";
        ItemJournalLineFunctions_LC: Codeunit "BET FN Item Jnl Line Funcs";
    begin
        // Bei Ergänzungen in diesem Subscriber muss geprüft werden, ob diese in codeunit 5407900 "BET FN C5884PhysInvtOrdPostEH"
        // OnBeforeItemJnlPostLine_FN() nachgezogen werden müssen.

        // [cronus-object-functions] Get() item variant, size run, size or colour if only one of them exists for the item.
        if CurrFieldNo = Rec.FieldNo("Item No.") then
            ItemJournalLineFunctions_LC.GetSingleFashionAttributes_FN(Rec);

        // [cronus-object-functions] Get EAN.
        ItemJournalLineFunctions_LC.GetGTIN(Rec);

        // [cronus-object-functions] Get Gen. Bus. Posting Group from Fashion Setup.
        ItemJournalLineFunctions_LC.FillGenBusPostingGroup(Rec);

        // [consignment] Get consignment types and posting groups.
        ConsignmentMgt_LC.SetConsignmentValuesOnItemJnlLine(Rec, Rec.FieldNo("Item No."));

        // [shadow-stock] Validate Shadow Stock Location if manually changed in Item Journal Line.
        ItemJournalLineFunctions_LC.ValidateShadowStock(Rec, xRec, CurrFieldNo);
    end;

    [EventSubscriber(ObjectType::Table, Database::"Item Journal Line", OnAfterValidateEvent, "Posting Date", false, false)]
    local procedure ItemJournalLine_OnAfterValidateEvent_PostingDate(var Rec: Record "Item Journal Line"; var xRec: Record "Item Journal Line")
    var
        ItemJournalLineFunctions_LC: Codeunit "BET FN Item Jnl Line Funcs";
    begin
        // [cronus-object-functions] Get Gross Sales Price for Posting Date.
        ItemJournalLineFunctions_LC.CalcGrossSalesPricesForPostingDate(Rec, xRec);

        // [consignment]
        if (Rec."Posting Date" <> xRec."Posting Date") then
            ItemJournalLineFunctions_LC.CalcUnitCostConsignment(Rec);
    end;

    [EventSubscriber(ObjectType::Table, Database::"Item Journal Line", OnAfterValidateEvent, "Unit of Measure Code", false, false)]
    local procedure ItemJournalLine_OnAfterValidateEvent_UnitOfMeasureCode(var Rec: Record "Item Journal Line"; var xRec: Record "Item Journal Line")
    var
        ItemJournalLineFunctions_LC: Codeunit "BET FN Item Jnl Line Funcs";
    begin
        // [cronus-object-functions] Get Gross Sales Price for Unit Of Measure Code.
        ItemJournalLineFunctions_LC.CalcGrossSalesPricesForUnitOfMeasureCode(Rec, xRec);
    end;

    [EventSubscriber(ObjectType::Table, Database::"Item Journal Line", OnAfterValidateEvent, "Location Code", false, false)]
    local procedure ItemJournalLine_OnAfterValidateEvent_LocationCode(var Rec: Record "Item Journal Line"; var xRec: Record "Item Journal Line"; CurrFieldNo: Integer)
    var
        ItemJournalLineFunctions_LC: Codeunit "BET FN Item Jnl Line Funcs";
    begin
        // [cronus-object-functions] Get Gross Sales Price for location.
        ItemJournalLineFunctions_LC.CalcGrossSalesPricesForLocationCode(Rec, xRec);

        // [shadow-stock] Validate Shadow Stock Location if manually changed in Item Journal Line.
        ItemJournalLineFunctions_LC.ValidateShadowStock(Rec, xRec, CurrFieldNo);
    end;

    [EventSubscriber(ObjectType::Table, Database::"Item Journal Line", OnAfterValidateEvent, "New Location Code", false, false)]
    local procedure ItemJournalLine_OnAfterValidateEvent_NewLocationCode(var Rec: Record "Item Journal Line"; var xRec: Record "Item Journal Line"; CurrFieldNo: Integer)
    var
        ItemJournalLineFunctions_LC: Codeunit "BET FN Item Jnl Line Funcs";
    begin
        // [cronus-object-functions] Get Gross Sales Price for New Location.
        ItemJournalLineFunctions_LC.CalcGrossSalesPricesForNewLocationCode(Rec, xRec);

        // [shadow-stock] Validate Shadow Stock Location if manually changed in Item Journal Line.
        ItemJournalLineFunctions_LC.ValidateShadowStock(Rec, xRec, CurrFieldNo);
    end;

    [EventSubscriber(ObjectType::Table, Database::"Item Journal Line", OnAfterValidateEvent, "Variant Code", false, false)]
    local procedure ItemJournalLine_OnAfterValidateEvent_VariantCode(var Rec: Record "Item Journal Line"; var xRec: Record "Item Journal Line")
    var
        ItemJournalLineFunctions_LC: Codeunit "BET FN Item Jnl Line Funcs";
    begin
        // Bei Ergänzungen in diesem Subscriber muss geprüft werden, ob diese in codeunit 5407900 "BET FN C5884PhysInvtOrdPostEH" 
        // OnBeforeItemJnlPostLine_FN() nachgezogen werden müssen.

        // [cronus-object-functions] Get Gross Sales Price.
        ItemJournalLineFunctions_LC.CalcGrossSalesPrices_FN(Rec);

        // [cronus-object-functions] Check if item variant is blocked for purchase.
        ItemJournalLineFunctions_LC.CheckIfVariantBlockedForPurchase(Rec);

        // [cronus-object-functions] Fill FN Fields.
        ItemJournalLineFunctions_LC.FillFNFieldsInItemJnlLineFromItemVariant(Rec, xRec);
    end;

    [EventSubscriber(ObjectType::Table, Database::"Item Journal Line", OnAfterValidateEvent, Quantity, false, false)]
    local procedure ItemJournalLine_OnAfterValidateEvent_Quantity(var Rec: Record "Item Journal Line")
    var
        ItemJournalLineFunctions_LC: Codeunit "BET FN Item Jnl Line Funcs";
        SalesBonusMgt_LC: Codeunit "BET FN Sales Bonus Mgt";
    begin
        // [cronus-object-functions] Clear Discount Amount Gross.
        ItemJournalLineFunctions_LC.ClearDiscountAmountGross(Rec);

        // [sales-bonus] Get Sales Bonus Code.
        SalesBonusMgt_LC.GetSalesBonus_FN(Rec);
    end;

    [EventSubscriber(ObjectType::Table, Database::"Item Journal Line", OnAfterValidateEvent, "Bin Code", false, false)]
    local procedure ItemJournalLine_OnAfterValidateEvent_BinCode(var Rec: Record "Item Journal Line")
    var
        ItemJournalLineFunctions_LC: Codeunit "BET FN Item Jnl Line Funcs";
    begin
        // [cronus-object-functions] Get Zone Code For Bin.
        ItemJournalLineFunctions_LC.GetZoneCodeForBin(Rec);
    end;

    [EventSubscriber(ObjectType::Table, Database::"Item Journal Line", OnAfterValidateEvent, "New Bin Code", false, false)]
    local procedure ItemJournalLine_OnAfterValidateEvent_NewBinCode(var Rec: Record "Item Journal Line")
    var
        ItemJournalLineFunctions_LC: Codeunit "BET FN Item Jnl Line Funcs";
    begin
        // [cronus-object-functions] Get New Zone Code For New Bin.
        ItemJournalLineFunctions_LC.GetNewZoneCodeForNewBin(Rec);
    end;

    [EventSubscriber(ObjectType::Table, Database::"Item Journal Line", OnBeforeRetrieveCosts, '', false, false)]
    local procedure ItemJournalLine_OnBeforeRetrieveCosts(var ItemJournalLine: Record "Item Journal Line"; var UnitCost: Decimal; var IsHandled: Boolean)
    var
        BETFNItemJnlLineFuncs: Codeunit "BET FN Item Jnl Line Funcs";
    begin
        // [price-calculation] Set Unit Cost for Serial No and Lot No
        BETFNItemJnlLineFuncs.SetUnitCostforSerialNoAndLotNo(ItemJournalLine, UnitCost, IsHandled)
    end;

    [EventSubscriber(ObjectType::Table, Database::"Item Journal Line", OnBeforeGetUnitAmount, '', false, false)]
    local procedure ItemJournalLine_OnBeforeGetUnitAmount(var ItemJournalLine: Record "Item Journal Line"; CalledByFieldNo: Integer; var IsHandled: Boolean)
    var
        BETFNItemJnlLineFuncs: Codeunit "BET FN Item Jnl Line Funcs";
    begin
        // // [cronus-object-functions] Get Unit Amount.
        // ItemJournalLineFunctions_LC.GetUnitAmount_FN(ItemJournalLine, CalledByFieldNo, IsHandled);

        // [price-calculation] Set Unit Cost for Serial No and Lot No
        BETFNItemJnlLineFuncs.SkipGetUnitAmountForSerialNoAndLotNo(ItemJournalLine, IsHandled);

        // [price-calculation] Calc unit amount for positive adjustment (replaces cronus)
        BETFNItemJnlLineFuncs.CalcUnitAmountForPositiveAdjustment(ItemJournalLine, CalledByFieldNo, IsHandled);
    end;

    [EventSubscriber(ObjectType::Table, Database::"Item Journal Line", OnAfterInitDefaultDimensionSources, '', false, false)]
    local procedure ItemJournalLine_OnAfterInitDefaultDimensionSources(var ItemJournalLine: Record "Item Journal Line"; var DefaultDimSource: List of [Dictionary of [Integer, Code[20]]]; FieldNo: Integer)
    var
        ItemJnlLineFuncs: Codeunit "BET FN Item Jnl Line Funcs";
    begin
        ItemJnlLineFuncs.AddLocation2DefDimSourceItmJnlLine(ItemJournalLine, DefaultDimSource, FieldNo);
    end;

    [EventSubscriber(ObjectType::Table, Database::"Item Journal Line", OnAfterValidateEvent, "Entry Type", false, false)]
    local procedure ItemJournalLine_OnAfterValidateEvent_EntryType(var Rec: Record "Item Journal Line"; var xRec: Record "Item Journal Line"; CurrFieldNo: Integer)
    var
        ItemJnlLineFuncs: Codeunit "BET FN Item Jnl Line Funcs";
    begin
        // [shadow-stock] Validate Shadow Stock Location if manually changed in Item Journal Line.
        // Event is used if "Entry Type" field is directly changed in Item Journal Line. Further event exists in page 40 "Item Journal" for validation of second "EntryType" field.
        ItemJnlLineFuncs.ValidateShadowStock(Rec, xRec, CurrFieldNo);
    end;
}

