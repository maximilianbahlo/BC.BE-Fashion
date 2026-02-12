/// <summary>
/// [cronus-object-functions]
/// Modules: 
/// </summary>
codeunit 5232557 "BET FN Item Ledger Entry Funcs"
{
    Access = Public;
    Permissions = tabledata "Item" = r;

    /// <summary>
    /// CheckIfItemVariantHasInventory.
    /// </summary>
    /// <param name="ItemLedgerEntry_PT">VAR Record "Item Ledger Entry".</param>
    /// <param name="IsHandled_P">Boolean.</param>
    procedure CheckIfItemVariantHasInventory(var ItemLedgerEntry_PT: Record "Item Ledger Entry"; IsHandled_P: Boolean)
    var
        Item_LT: Record Item;
        IsNotOnInventoryErr: Label 'Item %1 Variant %2 Size %3 %4 Colour %5 Lot No. %6 Serial No. %7 Location %8 Remaining Quantity %9 is not on inventory.',
        Comment = '%1 %2 %3 %4 %5 %6 %7 %8 %9';
    begin
        // Übernommen aus TAB32 "Item Ledger Entry" VerifyOnInventory().
        IsHandled_P := true;

        if not ItemLedgerEntry_PT.Open then
            exit;
        if ItemLedgerEntry_PT.Quantity >= 0 then
            exit;
        case ItemLedgerEntry_PT."Entry Type" of
            ItemLedgerEntry_PT."Entry Type"::Consumption, ItemLedgerEntry_PT."Entry Type"::"Assembly Consumption", ItemLedgerEntry_PT."Entry Type"::Transfer:
                Error(IsNotOnInventoryErr, ItemLedgerEntry_PT."Item No.", ItemLedgerEntry_PT."Variant Code", ItemLedgerEntry_PT."BET FN Size Run",
                ItemLedgerEntry_PT."BET FN Size", ItemLedgerEntry_PT."BET FN Colour", ItemLedgerEntry_PT."Lot No.", ItemLedgerEntry_PT."Serial No.",
                ItemLedgerEntry_PT."Location Code", ItemLedgerEntry_PT."Remaining Quantity");
            else begin
                Item_LT.Get(ItemLedgerEntry_PT."Item No.");
                if Item_LT.PreventNegativeInventory() then
                    Error(IsNotOnInventoryErr, ItemLedgerEntry_PT."Item No.", ItemLedgerEntry_PT."Variant Code", ItemLedgerEntry_PT."BET FN Size Run",
                    ItemLedgerEntry_PT."BET FN Size", ItemLedgerEntry_PT."BET FN Colour", ItemLedgerEntry_PT."Lot No.", ItemLedgerEntry_PT."Serial No.",
                    ItemLedgerEntry_PT."Location Code", ItemLedgerEntry_PT."Remaining Quantity");
            end;
        end;

    end;
}

