codeunit 5232557 "Item Ledger Entry Functions"
{
    // beterna KWE 20.08.2019 - angelegt


    trigger OnRun()
    begin
    end;

    [Scope('OnPrem')]
    procedure OnBeforeVerifyOnInventory_FN(var ItemLedgerEntry_PT: Record "Item Ledger Entry"; IsHandled_P: Boolean)
    var
        Item_LT: Record Item;
        IsNotOnInventoryErr: Label 'Item %1 Variant %2 Size %3 %4 Colour %5 Lot No. %6 Serial No. %7 is not on inventory.', Comment = '%1 %2 %3 %4 %5 %6 %7';
    begin
        // beterna KWE 20.08.2019
        // Übernommen aus TAB32 "Item Ledger Entry" VerifyOnInventory().
        with ItemLedgerEntry_PT do begin
            IsHandled_P := true;

            if not Open then
                exit;
            if Quantity >= 0 then
                exit;
            case "Entry Type" of
                "Entry Type"::Consumption, "Entry Type"::"Assembly Consumption", "Entry Type"::Transfer:
                    Error(IsNotOnInventoryErr, "Item No.", "Variant Code", "Size Run", Size, Colour, "Lot No.", "Serial No.");
                else begin
                        Item_LT.Get("Item No.");
                        if Item_LT.PreventNegativeInventory() then
                            Error(IsNotOnInventoryErr, "Item No.", "Variant Code", "Size Run", Size, Colour, "Lot No.", "Serial No.");
                    end;
            end;
        end;
    end;
}

