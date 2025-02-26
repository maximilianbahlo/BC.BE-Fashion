/// <summary>
/// Codeunit for Handling Adjustment for Transfer Shipment.
/// </summary>
codeunit 5079358 "BET FN Consgt Adjmt Mgt"
{
    Access = Public;

    procedure CheckNegativeInventoryForTransferShipment(var TransferHeader: Record "Transfer Header")
    var
        BETFNFashionSetup: Record "BET FN Fashion Setup";
        TransferLine: Record "Transfer Line";
        Location: Record Location;
        ItemLedgerEntry: Record "Item Ledger Entry";
        Quantity: Decimal;
    begin
        if not CheckLocationAdjustmentIsNecessaryAndAllowed(TransferHeader."Transfer-from Code", Location) then
            exit;

        BETFNFashionSetup.Get();
        BETFNFashionSetup.TestField("BET FN Aut. Adj. Reason Code");

        TransferLine.Reset();
        TransferLine.SetRange("Document No.", TransferHeader."No.");
        if TransferLine.FindSet() then
            repeat
                Quantity := CalculateInventory(TransferLine."Item No.",
                                               TransferLine."Variant Code",
                                               TransferLine."Transfer-from Code",
                                               '', // Serial No muss konzeptionert werden
                                               '') // Lot No muss konzeptionert werden
                                               - TransferLine."Qty. to Ship";

                if Quantity < 0 then begin
                    SetTransferHeaderShipmentNo(TransferHeader);

                    CreateAndPostItemJournalLine(ItemLedgerEntry."Entry Type"::"Positive Adjmt.",
                                                 TransferLine."Item No.",
                                                 TransferLine."Variant Code",
                                                 Location.Code,
                                                 TransferHeader."BET FN Shipment No.",
                                                 TransferHeader."Posting Date",
                                                 '', // Serial No muss konzeptionert werden
                                                 '', // Lot No muss konzeptionert werden
                                                 TransferLine."Shortcut Dimension 1 Code",
                                                 TransferLine."Shortcut Dimension 2 Code",
                                                 Location."BET FN Gen. Bus. PG Aut. Adj.",
                                                 BETFNFashionSetup."BET FN Aut. Adj. Reason Code",
                                                 Abs(Quantity));

                    CreateAndPostItemJournalLine(ItemLedgerEntry."Entry Type"::"Negative Adjmt.",
                                                 TransferLine."Item No.",
                                                 TransferLine."Variant Code",
                                                 Location."BET FN Adj. Location Code",
                                                 TransferHeader."BET FN Shipment No.",
                                                 TransferHeader."Posting Date",
                                                 '', // Serial No muss konzeptionert werden
                                                 '', // Lot No muss konzeptionert werden
                                                 TransferLine."Shortcut Dimension 1 Code",
                                                 TransferLine."Shortcut Dimension 2 Code",
                                                 Location."BET FN Gen. Bus. PG Aut. Adj.",
                                                 BETFNFashionSetup."BET FN Aut. Adj. Reason Code",
                                                 Abs(Quantity));
                end;
            until TransferLine.Next() = 0;

    end;

    local procedure CalculateInventory(ItemNo: Code[20]; VariantCode: Code[10]; LocationCode: Code[10]; SerialNo: Code[20]; LotNo: Code[20]): Decimal
    var
        ItemLedgerEntry: Record "Item Ledger Entry";
    begin
        ItemLedgerEntry.Reset();
        ItemLedgerEntry.SetRange(Open, true);
        ItemLedgerEntry.SetRange("Item No.", ItemNo);
        ItemLedgerEntry.SetRange("Variant Code", VariantCode);
        ItemLedgerEntry.SetRange("Location Code", LocationCode);
        if SerialNo <> '' then
            ItemLedgerEntry.SetRange("Serial No.", SerialNo);
        if LotNo <> '' then
            ItemLedgerEntry.SetRange("Lot No.", LotNo);
        ItemLedgerEntry.CalcSums("Remaining Quantity");

        exit(ItemLedgerEntry."Remaining Quantity");
    end;

    local procedure CheckLocationAdjustmentIsNecessaryAndAllowed(LocationCode: Code[10]; var Location: Record Location): Boolean
    begin
        Location.Get(LocationCode);
        if not Location."BET FN Aut. Adj. Neg. Inv. Tr." then
            exit(false);

        Location.TestField("BET FN Adj. Location Code");
        Location.TestField("BET FN Gen. Bus. PG Aut. Adj.");

        exit(true);
    end;

    local procedure CreateAndPostItemJournalLine(EntryType: Enum "Item Ledger Entry Type"; ItemNo: Code[20]; VariantCode: Code[10]; LocationCode: Code[10]; DocumentNo: Code[20]; PostingDate: Date; SerialNo: Code[20]; LotNo: Code[20]; ShortCutDimension1: Code[20]; ShortCutDimension2: Code[20]; GenBusPostingGroup: Code[20]; ReasonCode: Code[10]; Quantity: Decimal)
    var
        ItemJournalLine: Record "Item Journal Line";
        ItemJnlPostLine: Codeunit "Item Jnl.-Post Line";
        QuantityLessEqualThanZeroErr: Label 'Quantity Less Than or Equal to Zero';
    begin
        if Quantity <= 0 then
            Error(QuantityLessEqualThanZeroErr);

        ItemJournalLine.Init();
        case EntryType of
            EntryType::"Positive Adjmt.":
                ItemJournalLine.Validate("Entry Type", ItemJournalLine."Entry Type"::"Positive Adjmt.");
            EntryType::"Negative Adjmt.":
                ItemJournalLine.Validate("Entry Type", ItemJournalLine."Entry Type"::"Negative Adjmt.");
        end;
        ItemJournalLine.Validate("Posting Date", PostingDate);
        ItemJournalLine.Validate("Item No.", ItemNo);
        ItemJournalLine.Validate("Variant Code", VariantCode);
        ItemJournalLine.Validate("Location Code", LocationCode);
        ItemJournalLine.Validate("Document No.", DocumentNo);
        if SerialNo <> '' then
            ItemJournalLine.Validate("Serial No.", SerialNo);
        if LotNo <> '' then
            ItemJournalLine.Validate("Lot No.", LotNo);
        if GenBusPostingGroup <> '' then
            ItemJournalLine.Validate("Gen. Bus. Posting Group", GenBusPostingGroup);
        if ShortCutDimension1 <> '' then
            ItemJournalLine.Validate("Shortcut Dimension 1 Code", ShortCutDimension1);
        if ShortCutDimension2 <> '' then
            ItemJournalLine.Validate("Shortcut Dimension 2 Code", ShortCutDimension2);
        ItemJournalLine.Validate("Quantity", Quantity);
        ItemJournalLine."Reason Code" := ReasonCode;

        Clear(ItemJnlPostLine);
        ItemJnlPostLine.Run(ItemJournalLine);
    end;

    internal procedure SetTransferHeaderShipmentNo(var TransferHeader: Record "Transfer Header")
    var
        InventorySetup: Record "Inventory Setup";
        NoSeriesCodeunit: Codeunit "No. Series";
    begin
        if TransferHeader."BET FN Shipment No." <> '' then
            exit;

        InventorySetup.Get();
        TransferHeader."BET FN Shipment No." := NoSeriesCodeunit.GetNextNo(InventorySetup."Posted Transfer Shpt. Nos.", TransferHeader."Posting Date");
    end;

    internal procedure SetTransferShipmentHeaderNoFromTransferHeaderShipmentNo(var TransferShipmentHeader: Record "Transfer Shipment Header"; TransferHeader: Record "Transfer Header")
    begin
        if TransferHeader."BET FN Shipment No." <> '' then
            TransferShipmentHeader."No." := TransferHeader."BET FN Shipment No.";
    end;
}