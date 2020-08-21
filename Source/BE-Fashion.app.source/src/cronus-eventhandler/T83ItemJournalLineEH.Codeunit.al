/// <summary>
/// Codeunit contains event subscribers for table 83 "Item Journal Line".
/// </summary>
codeunit 5407850 T_83_ItemJournalLine_EH
{
    [EventSubscriber(ObjectType::Table, Database::"Item Journal Line", 'OnAfterCopyItemJnlLineFromSalesLine', '', false, false)]
    local procedure OnAfterCopyItemJnlLineFromSalesLine(var ItemJnlLine: Record "Item Journal Line"; SalesLine: Record "Sales Line")
    var
        ItemJournalLineFunctions_LC: Codeunit "Item Journal Line Functions";
    begin
        // Fill FN fields in CopyFromSalesLine().
        ItemJournalLineFunctions_LC.CopyFromSalesLineToItemJrnlLine_FN(ItemJnlLine, SalesLine);
    end;

    [EventSubscriber(ObjectType::Table, Database::"Item Journal Line", 'OnAfterCopyItemJnlLineFromPurchLine', '', false, false)]
    local procedure OnAfterCopyItemJnlLineFromPurchLine(var ItemJnlLine: Record "Item Journal Line"; PurchLine: Record "Purchase Line")
    var
        ItemJournalLineFunctions_LC: Codeunit "Item Journal Line Functions";
    begin
        // Fill FN fields in CopyFromPurchLine().
        ItemJournalLineFunctions_LC.CopyFromPurchLineToItemJrnlLine_FN(ItemJnlLine, PurchLine);
    end;

    [EventSubscriber(ObjectType::Table, Database::"Item Journal Line", 'OnAfterCopyItemJnlLineFromSalesHeader', '', false, false)]
    [Scope('OnPrem')]
    procedure OnAfterCopyItemJnlLineFromSalesHeader_FN(var ItemJnlLine: Record "Item Journal Line"; SalesHeader: Record "Sales Header")
    var
        ItemJournalLineFunctions_LC: Codeunit "Item Journal Line Functions";
    begin
        // beterna SKe 24.04.2019
        // Fill FN fields in CopyFromSalesHeader().
        ItemJournalLineFunctions_LC.CopyItemJnlLineFromSalesHeader_FN(ItemJnlLine, SalesHeader);
    end;

    [EventSubscriber(ObjectType::Table, Database::"Item Journal Line", 'OnAfterCopyItemJnlLineFromPurchHeader', '', false, false)]
    [Scope('OnPrem')]
    procedure OnAfterCopyItemJnlLineFromPurchHeader_FN(var ItemJnlLine: Record "Item Journal Line"; PurchHeader: Record "Purchase Header")
    var
        ItemJournalLineFunctions_LC: Codeunit "Item Journal Line Functions";
    begin
        // beterna KWE 05.08.2019
        // Fill FN fields in CopyFromPurchHeader().
        ItemJournalLineFunctions_LC.CopyItemJnlLineFromPurchHeader_FN(ItemJnlLine, PurchHeader);
    end;

    [EventSubscriber(ObjectType::Table, Database::"Item Journal Line", 'OnValidateItemNoOnAfterGetItem', '', false, false)]
    [Scope('OnPrem')]
    procedure OnValidateItemNoOnAfterGetItem_FN(var ItemJournalLine: Record "Item Journal Line"; Item: Record Item)
    var
        ItemJournalLineFunctions_LC: Codeunit "Item Journal Line Functions";
    begin
        // beterna SKe 28.01.2020
        // Fill FN fields on item journal line from item
        ItemJournalLineFunctions_LC.FillFNFieldsForItemNo(ItemJournalLine, Item);
    end;


    [EventSubscriber(ObjectType::Table, Database::"Item Journal Line", 'OnBeforeValidateEvent', 'Item No.', false, false)]
    [Scope('OnPrem')]
    procedure OnBeforeValidateItemNo(var Rec: Record "Item Journal Line"; var xRec: Record "Item Journal Line"; CurrFieldNo: Integer)
    var
        ItemJournalLineFunctions_LC: Codeunit "Item Journal Line Functions";
    begin
        // beterna SKe 28.01.2020
        // Clear FN fields
        ItemJournalLineFunctions_LC.InitFields_FN(Rec);
    end;

    [EventSubscriber(ObjectType::Table, Database::"Item Journal Line", 'OnAfterValidateEvent', 'Item No.', false, false)]
    [Scope('OnPrem')]
    procedure OnAfterValidateItemNo(var Rec: Record "Item Journal Line"; var xRec: Record "Item Journal Line"; CurrFieldNo: Integer)
    var
        ItemJournalLineFunctions_LC: Codeunit "Item Journal Line Functions";
        ConsignmentMgt_LC: Codeunit "Consignment Mgt.";
    begin
        // beterna SKe 28.01.2020
        // Create FN dimensions for item no.
        ItemJournalLineFunctions_LC.CreateFNDimForItemNo(Rec);

        // Get EAN
        ItemJournalLineFunctions_LC.GetEAN_FN(Rec);

        // Get Gen. Bus. Posting Group from Fashion Setup
        ItemJournalLineFunctions_LC.FillGenBusPostingGroup(Rec);

        // BEDAV CZ 14.03.16 Get consignment types and posting groups
        ConsignmentMgt_LC.SetConsignmentValuesOnItemJnlLine(Rec, Rec.FieldNo("Item No."));
    end;

    [EventSubscriber(ObjectType::Table, Database::"Item Journal Line", 'OnAfterValidateEvent', 'Posting Date', false, false)]
    [Scope('OnPrem')]
    procedure OnAfterValidatePostingDate(var Rec: Record "Item Journal Line"; var xRec: Record "Item Journal Line"; CurrFieldNo: Integer)
    var
        ItemJournalLineFunctions_LC: Codeunit "Item Journal Line Functions";
    begin
        // Get Gross Sales Price for Posting Date
        ItemJournalLineFunctions_LC.CalcGrossSalesPricesForPostingDate(Rec, xRec);
    end;

    [EventSubscriber(ObjectType::Table, Database::"Item Journal Line", 'OnAfterValidateEvent', 'Location Code', false, false)]
    [Scope('OnPrem')]
    procedure OnAfterValidateLocationCode(var Rec: Record "Item Journal Line"; var xRec: Record "Item Journal Line"; CurrFieldNo: Integer)
    var
        ItemJournalLineFunctions_LC: Codeunit "Item Journal Line Functions";
    begin
        // Get Gross Sales Price for Location
        ItemJournalLineFunctions_LC.CalcGrossSalesPricesForLocationCode(Rec, xRec);

        // Create Dimension for Location
        ItemJournalLineFunctions_LC.CreateDimensionsForLocation(Rec);
    end;

    [EventSubscriber(ObjectType::Table, Database::"Item Journal Line", 'OnAfterValidateEvent', 'New Location Code', false, false)]
    [Scope('OnPrem')]
    procedure OnAfterValidateNewLocationCode(var Rec: Record "Item Journal Line"; var xRec: Record "Item Journal Line"; CurrFieldNo: Integer)
    var
        ItemJournalLineFunctions_LC: Codeunit "Item Journal Line Functions";
    begin
        // Get Gross Sales Price for New Location
        ItemJournalLineFunctions_LC.CalcGrossSalesPricesForNewLocationCode(Rec, xRec);

        // Create Dimension for New Location
        ItemJournalLineFunctions_LC.CreateDimensionsForNewLocation(Rec);
    end;

    [EventSubscriber(ObjectType::Table, Database::"Item Journal Line", 'OnAfterValidateEvent', 'Variant Code', false, false)]
    [Scope('OnPrem')]
    procedure OnAfterValidateVariantCode(var Rec: Record "Item Journal Line"; var xRec: Record "Item Journal Line"; CurrFieldNo: Integer)
    var
        ItemJournalLineFunctions_LC: Codeunit "Item Journal Line Functions";
    begin
        // Get Gross Sales Price
        ItemJournalLineFunctions_LC.CalcGrossSalesPrices_FN(Rec);

        // Check blocked for purchase
        ItemJournalLineFunctions_LC.CheckIfVariantBlockedForPurchase(Rec);

        // Get FN fields
        ItemJournalLineFunctions_LC.FillFNFieldsForVariantCode(Rec, xRec);
    end;

    [EventSubscriber(ObjectType::Table, Database::"Item Journal Line", 'OnAfterValidateEvent', 'Quantity', false, false)]
    [Scope('OnPrem')]
    procedure OnAfterValidateQuantity(var Rec: Record "Item Journal Line"; var xRec: Record "Item Journal Line"; CurrFieldNo: Integer)
    var
        ItemJournalLineFunctions_LC: Codeunit "Item Journal Line Functions";
    begin
        // Clear Discount Amount Gross
        ItemJournalLineFunctions_LC.ClearDiscountAmountGross(Rec);

        // Get Sales Bonus Code
        ItemJournalLineFunctions_LC.GetSalesBonus_FN(Rec);
    end;

    [EventSubscriber(ObjectType::Table, Database::"Item Journal Line", 'OnAfterValidateEvent', 'Salespers./Purch. Code', false, false)]
    [Scope('OnPrem')]
    procedure OnAfterValidateSalespersPurchCode(var Rec: Record "Item Journal Line"; var xRec: Record "Item Journal Line"; CurrFieldNo: Integer)
    var
        ItemJournalLineFunctions_LC: Codeunit "Item Journal Line Functions";
    begin
        // Create Dimension For Salesperson/Purchaser
        ItemJournalLineFunctions_LC.CreateDimensionsForSalespersPurchCode(Rec);
    end;

    [EventSubscriber(ObjectType::Table, Database::"Item Journal Line", 'OnAfterValidateEvent', 'Bin Code', false, false)]
    [Scope('OnPrem')]
    procedure OnAfterValidateBinCode(var Rec: Record "Item Journal Line"; var xRec: Record "Item Journal Line"; CurrFieldNo: Integer)
    var
        ItemJournalLineFunctions_LC: Codeunit "Item Journal Line Functions";
    begin
        // Get Zone Code For Bin
        ItemJournalLineFunctions_LC.GetZoneCodeForBin(Rec);
    end;

    [EventSubscriber(ObjectType::Table, Database::"Item Journal Line", 'OnAfterValidateEvent', 'New Bin Code', false, false)]
    [Scope('OnPrem')]
    procedure OnAfterValidateNewBinCode(var Rec: Record "Item Journal Line"; var xRec: Record "Item Journal Line"; CurrFieldNo: Integer)
    var
        ItemJournalLineFunctions_LC: Codeunit "Item Journal Line Functions";
    begin
        // Get New Zone Code For New Bin
        ItemJournalLineFunctions_LC.GetNewZoneCodeForNewBin(Rec);
    end;

    [EventSubscriber(ObjectType::Table, Database::"Item Journal Line", 'OnBeforeGetUnitAmount', '', false, false)]
    [Scope('OnPrem')]
    procedure OnBeforeGetUnitAmount_FN(var ItemJournalLine: Record "Item Journal Line"; CalledByFieldNo: Integer; var IsHandled: Boolean)
    var
        ItemJournalLineFunctions_LC: Codeunit "Item Journal Line Functions";
    begin
        // Get Unit Amount
        ItemJournalLineFunctions_LC.GetUnitAmount_FN(ItemJournalLine, CalledByFieldNo, IsHandled);
    end;

    [EventSubscriber(ObjectType::Table, Database::"Item Journal Line", 'OnAfterCreateDimTableIDs', '', false, false)]
    [Scope('OnPrem')]
    procedure OnAfterCreateDimTableIDs_FN(var ItemJournalLine: Record "Item Journal Line"; CallingFieldNo: Integer; var TableID: array[10] of Integer; var No: array[10] of Code[20])
    var
        DimensionMgtFunctions_LC: Codeunit "Dimension Mgt. Functions";
    begin
        // Create FN dimension
        DimensionMgtFunctions_LC.CreateItemJnlLineDim(ItemJournalLine, CallingFieldNo, TableID, No);
    end;

}

