/// <summary>
/// Codeunit contains event subscribers for table 83 "Item Journal Line".
/// Modules: [cronus-object-functions] [consignment] [sales-bonus] [be-commerce]
/// </summary>
codeunit 5407850 "BET FN T83ItemJournalLineEH"
{
    [EventSubscriber(ObjectType::Table, Database::"Item Journal Line", 'OnAfterCopyItemJnlLineFromSalesLine', '', false, false)]
    local procedure OnAfterCopyItemJnlLineFromSalesLine(var ItemJnlLine: Record "Item Journal Line"; SalesLine: Record "Sales Line")
    var
        ItemJournalLineFunctions_LC: Codeunit "BET FN Item Jnl Line Funcs";
    begin
        // [cronus-object-functions] Fill FN fields in CopyFromSalesLine().
        ItemJournalLineFunctions_LC.FillFNFieldsInItemJrnlLineFromSalesLine(ItemJnlLine, SalesLine);
    end;

    [EventSubscriber(ObjectType::Table, Database::"Item Journal Line", 'OnAfterCopyItemJnlLineFromPurchLine', '', false, false)]
    local procedure OnAfterCopyItemJnlLineFromPurchLine(var ItemJnlLine: Record "Item Journal Line"; PurchLine: Record "Purchase Line")
    var
        ItemJournalLineFunctions_LC: Codeunit "BET FN Item Jnl Line Funcs";
    begin
        // [cronus-object-functions] Fill FN fields in CopyFromPurchLine().
        ItemJournalLineFunctions_LC.FillFNFieldsInItemJrnlLineFromPurchLine(ItemJnlLine, PurchLine);
    end;

    [EventSubscriber(ObjectType::Table, Database::"Item Journal Line", 'OnAfterCopyItemJnlLineFromSalesHeader', '', false, false)]
    [Scope('OnPrem')]
    local procedure OnAfterCopyItemJnlLineFromSalesHeader_FN(var ItemJnlLine: Record "Item Journal Line"; SalesHeader: Record "Sales Header")
    var
        ItemJournalLineFunctions_LC: Codeunit "BET FN Item Jnl Line Funcs";
    begin
        // [cronus-object-functions] Fill FN fields in CopyFromSalesHeader().
        ItemJournalLineFunctions_LC.FillFNFieldsInItemJnlLineFromSalesHeader(ItemJnlLine, SalesHeader);
    end;

    [EventSubscriber(ObjectType::Table, Database::"Item Journal Line", 'OnAfterCopyItemJnlLineFromPurchHeader', '', false, false)]
    [Scope('OnPrem')]
    local procedure OnAfterCopyItemJnlLineFromPurchHeader_FN(var ItemJnlLine: Record "Item Journal Line"; PurchHeader: Record "Purchase Header")
    var
        ItemJournalLineFunctions_LC: Codeunit "BET FN Item Jnl Line Funcs";
    begin
        // [cronus-object-functions] Fill FN fields in CopyFromPurchHeader().
        ItemJournalLineFunctions_LC.FillFNFieldsInItemJnlLineFromPurchHeader(ItemJnlLine, PurchHeader);
    end;

    [EventSubscriber(ObjectType::Table, Database::"Item Journal Line", 'OnValidateItemNoOnAfterGetItem', '', false, false)]
    [Scope('OnPrem')]
    local procedure OnValidateItemNoOnAfterGetItem_FN(var ItemJournalLine: Record "Item Journal Line"; Item: Record Item)
    var
        ItemJournalLineFunctions_LC: Codeunit "BET FN Item Jnl Line Funcs";
        BETFNWSMgt: Codeunit "BET FN WS Mgt";
    begin
        // [cronus-object-functions] Fill FN fields on item journal line from item.
        ItemJournalLineFunctions_LC.FillFNFieldsInItemJnlLineFromItem(ItemJournalLine, Item);

        // [be-commerce]
        BETFNWSMgt.SetWebshopItemFlagOnItemJnlLine(ItemJournalLine, Item);
    end;


    [EventSubscriber(ObjectType::Table, Database::"Item Journal Line", 'OnBeforeValidateEvent', 'Item No.', false, false)]
    [Scope('OnPrem')]
    local procedure OnBeforeValidateItemNo(var Rec: Record "Item Journal Line"; var xRec: Record "Item Journal Line"; CurrFieldNo: Integer)
    var
        ItemJournalLineFunctions_LC: Codeunit "BET FN Item Jnl Line Funcs";
    begin
        // [cronus-object-functions] Clear FN fields.
        ItemJournalLineFunctions_LC.InitFields_FN(Rec);
    end;

    [EventSubscriber(ObjectType::Table, Database::"Item Journal Line", 'OnAfterValidateEvent', 'Item No.', false, false)]
    [Scope('OnPrem')]
    local procedure OnAfterValidateItemNo(var Rec: Record "Item Journal Line"; var xRec: Record "Item Journal Line"; CurrFieldNo: Integer)
    var
        ItemJournalLineFunctions_LC: Codeunit "BET FN Item Jnl Line Funcs";
        ConsignmentMgt_LC: Codeunit "BET FN Consignment Mgt";
    begin
        // [cronus-object-functions] Create FN dimensions for item no.
        ItemJournalLineFunctions_LC.CreateFNDimForItemNo(Rec);

        // [cronus-object-functions] Get EAN.
        ItemJournalLineFunctions_LC.GetEAN_FN(Rec);

        // [cronus-object-functions] Get Gen. Bus. Posting Group from Fashion Setup.
        ItemJournalLineFunctions_LC.FillGenBusPostingGroup(Rec);

        // [consignment] Get consignment types and posting groups.
        ConsignmentMgt_LC.SetConsignmentValuesOnItemJnlLine(Rec, Rec.FieldNo("Item No."));
    end;

    [EventSubscriber(ObjectType::Table, Database::"Item Journal Line", 'OnAfterValidateEvent', 'Posting Date', false, false)]
    [Scope('OnPrem')]
    local procedure OnAfterValidatePostingDate(var Rec: Record "Item Journal Line"; var xRec: Record "Item Journal Line"; CurrFieldNo: Integer)
    var
        ItemJournalLineFunctions_LC: Codeunit "BET FN Item Jnl Line Funcs";
    begin
        // [cronus-object-functions] Get Gross Sales Price for Posting Date.
        ItemJournalLineFunctions_LC.CalcGrossSalesPricesForPostingDate(Rec, xRec);
    end;

    [EventSubscriber(ObjectType::Table, Database::"Item Journal Line", 'OnAfterValidateEvent', 'Location Code', false, false)]
    [Scope('OnPrem')]
    local procedure OnAfterValidateLocationCode(var Rec: Record "Item Journal Line"; var xRec: Record "Item Journal Line"; CurrFieldNo: Integer)
    var
        ItemJournalLineFunctions_LC: Codeunit "BET FN Item Jnl Line Funcs";
    begin
        // [cronus-object-functions] Get Gross Sales Price for location.
        ItemJournalLineFunctions_LC.CalcGrossSalesPricesForLocationCode(Rec, xRec);

        // [cronus-object-functions] Create Dimension for location.
        ItemJournalLineFunctions_LC.CreateDimensionsForLocation(Rec);
    end;

    [EventSubscriber(ObjectType::Table, Database::"Item Journal Line", 'OnAfterValidateEvent', 'New Location Code', false, false)]
    [Scope('OnPrem')]
    local procedure OnAfterValidateNewLocationCode(var Rec: Record "Item Journal Line"; var xRec: Record "Item Journal Line"; CurrFieldNo: Integer)
    var
        ItemJournalLineFunctions_LC: Codeunit "BET FN Item Jnl Line Funcs";
    begin
        // [cronus-object-functions] Get Gross Sales Price for New Location.
        ItemJournalLineFunctions_LC.CalcGrossSalesPricesForNewLocationCode(Rec, xRec);

        // [cronus-object-functions] Create Dimension for New Location.
        ItemJournalLineFunctions_LC.CreateDimensionsForNewLocation(Rec);
    end;

    [EventSubscriber(ObjectType::Table, Database::"Item Journal Line", 'OnAfterValidateEvent', 'Variant Code', false, false)]
    [Scope('OnPrem')]
    local procedure OnAfterValidateVariantCode(var Rec: Record "Item Journal Line"; var xRec: Record "Item Journal Line"; CurrFieldNo: Integer)
    var
        ItemJournalLineFunctions_LC: Codeunit "BET FN Item Jnl Line Funcs";
    begin
        // [cronus-object-functions] Get Gross Sales Price.
        ItemJournalLineFunctions_LC.CalcGrossSalesPrices_FN(Rec);

        // [cronus-object-functions] Check if item variant is blocked for purchase.
        ItemJournalLineFunctions_LC.CheckIfVariantBlockedForPurchase(Rec);

        // [cronus-object-functions] Fill FN Fields.
        ItemJournalLineFunctions_LC.FillFNFieldsInItemJnlLineFromItemVariant(Rec, xRec);
    end;

    [EventSubscriber(ObjectType::Table, Database::"Item Journal Line", 'OnAfterValidateEvent', 'Quantity', false, false)]
    [Scope('OnPrem')]
    local procedure OnAfterValidateQuantity(var Rec: Record "Item Journal Line"; var xRec: Record "Item Journal Line"; CurrFieldNo: Integer)
    var
        ItemJournalLineFunctions_LC: Codeunit "BET FN Item Jnl Line Funcs";
        SalesBonusMgt_LC: Codeunit "BET FN Sales Bonus Mgt";
    begin
        // [cronus-object-functions] Clear Discount Amount Gross.
        ItemJournalLineFunctions_LC.ClearDiscountAmountGross(Rec);

        // [sales-bonus] Get Sales Bonus Code.
        SalesBonusMgt_LC.GetSalesBonus_FN(Rec);
    end;

    [EventSubscriber(ObjectType::Table, Database::"Item Journal Line", 'OnAfterValidateEvent', 'Salespers./Purch. Code', false, false)]
    [Scope('OnPrem')]
    local procedure OnAfterValidateSalespersPurchCode(var Rec: Record "Item Journal Line"; var xRec: Record "Item Journal Line"; CurrFieldNo: Integer)
    var
        ItemJournalLineFunctions_LC: Codeunit "BET FN Item Jnl Line Funcs";
    begin
        // [cronus-object-functions] Create Dimension For Salesperson/Purchaser.
        ItemJournalLineFunctions_LC.CreateDimensionsForSalespersPurchCode(Rec);
    end;

    [EventSubscriber(ObjectType::Table, Database::"Item Journal Line", 'OnAfterValidateEvent', 'Bin Code', false, false)]
    [Scope('OnPrem')]
    local procedure OnAfterValidateBinCode(var Rec: Record "Item Journal Line"; var xRec: Record "Item Journal Line"; CurrFieldNo: Integer)
    var
        ItemJournalLineFunctions_LC: Codeunit "BET FN Item Jnl Line Funcs";
    begin
        // [cronus-object-functions] Get Zone Code For Bin.
        ItemJournalLineFunctions_LC.GetZoneCodeForBin(Rec);
    end;

    [EventSubscriber(ObjectType::Table, Database::"Item Journal Line", 'OnAfterValidateEvent', 'New Bin Code', false, false)]
    [Scope('OnPrem')]
    local procedure OnAfterValidateNewBinCode(var Rec: Record "Item Journal Line"; var xRec: Record "Item Journal Line"; CurrFieldNo: Integer)
    var
        ItemJournalLineFunctions_LC: Codeunit "BET FN Item Jnl Line Funcs";
    begin
        // [cronus-object-functions] Get New Zone Code For New Bin.
        ItemJournalLineFunctions_LC.GetNewZoneCodeForNewBin(Rec);
    end;

    [EventSubscriber(ObjectType::Table, Database::"Item Journal Line", 'OnBeforeGetUnitAmount', '', false, false)]
    [Scope('OnPrem')]
    local procedure OnBeforeGetUnitAmount_FN(var ItemJournalLine: Record "Item Journal Line"; CalledByFieldNo: Integer; var IsHandled: Boolean)
    var
        ItemJournalLineFunctions_LC: Codeunit "BET FN Item Jnl Line Funcs";
    begin
        // [cronus-object-functions] Get Unit Amount.
        ItemJournalLineFunctions_LC.GetUnitAmount_FN(ItemJournalLine, CalledByFieldNo, IsHandled);
    end;

    [EventSubscriber(ObjectType::Table, Database::"Item Journal Line", 'OnAfterCreateDimTableIDs', '', false, false)]
    [Scope('OnPrem')]
    local procedure OnAfterCreateDimTableIDs_FN(var ItemJournalLine: Record "Item Journal Line"; CallingFieldNo: Integer; var TableID: array[10] of Integer; var No: array[10] of Code[20])
    var
        DimensionMgtFunctions_LC: Codeunit "BET FN Dimension Mgt Funcs";
    begin
        // [cronus-object-functions] Create FN dimension.
        DimensionMgtFunctions_LC.CreateItemJnlLineDim(ItemJournalLine, CallingFieldNo, TableID, No);
    end;

}

