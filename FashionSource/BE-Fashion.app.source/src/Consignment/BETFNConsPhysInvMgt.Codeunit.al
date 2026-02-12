/// <summary>
/// Codeunit BET FN Cons. Phys. Inv. Mgt. (ID 5079359).
/// </summary>
codeunit 5079359 "BET FN Cons. Phys. Inv. Mgt."
{
    Access = Public;
    SingleInstance = true;
    Permissions = tabledata "Purchase Line" = rd;

    /// <summary>
    /// ClearBuffer.
    /// </summary>
    procedure ClearBuffer()
    begin
        TempPurchaseLine.Reset();
        TempPurchaseLine.DeleteAll();
    end;

    /// <summary>
    /// AddLineToBuffer.
    /// </summary>
    /// <param name="PstdPhysInvtOrderLine">Record "Phys. Invt. Order Line".</param>
    /// <returns>Return value of type Boolean.</returns>
    procedure AddLineToBuffer(PstdPhysInvtOrderLine: Record "Phys. Invt. Order Line"): Boolean
    var
        BETFNConsignmentMgt: Codeunit "BET FN Consignment Mgt";
    begin
        if (PstdPhysInvtOrderLine."Pos. Qty. (Base)" = 0) or (PstdPhysInvtOrderLine."BET FN Retail Consignment Type" <> PstdPhysInvtOrderLine."BET FN Retail Consignment Type"::"Consignment (Inventory)") then
            exit(false);

        BETFNConsignmentMgt.CreateTempPurchLine(PstdPhysInvtOrderLine, TempPurchaseLine);

        exit(true);
    end;

    /// <summary>
    /// PostBuffer.
    /// </summary>
    /// <param name="PstdPhysInvtOrderHdr">Record "Pstd. Phys. Invt. Order Hdr".</param>
    procedure PostBuffer(PstdPhysInvtOrderHdr: Record "Pstd. Phys. Invt. Order Hdr")
    var
        BETFNConsignmentMgt: Codeunit "BET FN Consignment Mgt";
    begin
        BETFNConsignmentMgt.CreatePurchRcptFromPhysInventory(PstdPhysInvtOrderHdr, TempPurchaseLine);

        ClearBuffer();
    end;

    /// <summary>
    /// CheckPhysInventory.
    /// </summary>
    /// <param name="ItemJnlLine">Record "Item Journal Line".</param>
    /// <returns>Return value of type Boolean.</returns>
    procedure CheckPhysInventory(ItemJnlLine: Record "Item Journal Line"): Boolean
    begin
        // a positive phys. inventory adjustment for a consignment item is posted with a purchase receipt
        // this procedure replaces the same procedure in C21 in this case
        if (ItemJnlLine."BET FN Retail Consignment Type" <> ItemJnlLine."BET FN Retail Consignment Type"::"Consignment (Inventory)") or
           (ItemJnlLine."Entry Type" <> ItemJnlLine."Entry Type"::Purchase) or
           (ItemJnlLine."Document Type" <> ItemJnlLine."Document Type"::"Purchase Receipt") or (ItemJnlLine.Quantity <= 0) then
            exit(false);

        ItemJnlLine.TestField("Document No.");
        ItemJnlLine.TestField("Document Line No.");
        ItemJnlLine.TestField("BET FN Physical Invt Doc No");

        exit(true);
    end;

    var
        TempPurchaseLine: Record "Purchase Line" temporary;
}