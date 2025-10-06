/// <summary>
/// Codeunit contains event subscribers for codeunit 5884 "BET FN Phys. Invt. Order-Post".
/// Modules: [cronus-object-functions] [consignment]
/// </summary>
codeunit 5407900 "BET FN C5884PhysInvtOrdPostEH"
{
    Access = Public;
    Permissions = tabledata "Item Journal Line" = r;
    // SKe 25.08.2021 - #14998 Nachahmung der Variantenvalidierung in OnBeforeItemJnlPostLine_FN()

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Phys. Invt. Order-Post", OnAfterOnRun, '', false, false)]
    local procedure OnAfterOnRun_FN(var PhysInvtOrderHeader: Record "Phys. Invt. Order Header"; var PstdPhysInvtOrderHdr: Record "Pstd. Phys. Invt. Order Hdr")
    var
        BETFNConsPhysInvMgt: Codeunit "BET FN Cons. Phys. Inv. Mgt.";
        PhysInvtOrderPostFunct_LC: Codeunit "BET FN Phys Invt Ord Post Func";
    begin
        // [cronus-object-functions] Inventurterminverwaltung aktualisieren.
        PhysInvtOrderPostFunct_LC.CalcDifferenceValue(PhysInvtOrderHeader, PstdPhysInvtOrderHdr);

        // [cronus-object-functions] Differenzbetrag berechnen.
        PhysInvtOrderPostFunct_LC.UpdatePhysInventoryManagement(PhysInvtOrderHeader, PstdPhysInvtOrderHdr);

        // [consignment] post pos. adjustments as purchase receipt
        BETFNConsPhysInvMgt.PostBuffer(PstdPhysInvtOrderHdr);
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Phys. Invt. Order-Post", OnBeforeItemJnlPostLine, '', false, false)]
    local procedure OnBeforeItemJnlPostLine_FN(var ItemJournalLine: Record "Item Journal Line"; PhysInvtOrderLine: Record "Phys. Invt. Order Line")
    var
        xItemJournalLine: Record "Item Journal Line";
        BETFNConsignmentMgt: Codeunit "BET FN Consignment Mgt";
        BETFNItemJnlLineFuncs: Codeunit "BET FN Item Jnl Line Funcs";
        BETFNPhysInvtOrdPostFunc: Codeunit "BET FN Phys Invt Ord Post Func";
    begin
        // Validierung der Item No. und Variante ist an dieser Stelle nicht zulässig, da alle sonst die Mengen neu validiert werden würden
        // Daher werden alle Funktionen, die nach Validierung der Variante ausgeführt werden, hier manuell ausgeführt.
        // [cronus-object-functions] Create FN dimensions for item no.

        // [cronus-object-functions] Get EAN.
        BETFNItemJnlLineFuncs.GetGTIN(ItemJournalLine);

        // [cronus-object-functions] Get Gen. Bus. Posting Group from Fashion Setup.
        BETFNItemJnlLineFuncs.FillGenBusPostingGroup(ItemJournalLine);

        // [consignment] Get consignment types and posting groups.
        BETFNConsignmentMgt.SetConsignmentValuesOnItemJnlLine(ItemJournalLine, ItemJournalLine.FieldNo("Item No."));

        // analog codeunit 5407850 "BET FN T83ItemJournalLineEH" OnAfterValidateVariantCode()
        // [cronus-object-functions] Get Gross Sales Price.
        BETFNItemJnlLineFuncs.CalcGrossSalesPrices_FN(ItemJournalLine);

        // [cronus-object-functions] Check if item variant is blocked for purchase.
        BETFNItemJnlLineFuncs.CheckIfVariantBlockedForPurchase(ItemJournalLine);

        // [cronus-object-functions] Fill FN Fields.
        BETFNItemJnlLineFuncs.FillFNFieldsInItemJnlLineFromItemVariant(ItemJournalLine, xItemJournalLine);

        // [cronus-object-functions] Fill additional FN fields.
        BETFNPhysInvtOrdPostFunc.FillFNFieldsOnItemJnlPostLine(ItemJournalLine, PhysInvtOrderLine);
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Phys. Invt. Order-Post", OnBeforeCode, '', false, false)]
    local procedure OnBeforeCode_FN(var PhysInvtOrderHeader: Record "Phys. Invt. Order Header"; var HideProgressWindow: Boolean; var SuppressCommit: Boolean)
    var
        BETFNConsPhysInvMgt: Codeunit "BET FN Cons. Phys. Inv. Mgt.";
        BETFNSalesPostingFunctions: Codeunit "BET FN Sales Posting Functions";
    begin
        // [fn-core] Show error if cronus posting codeunit is used without commit.
        // #30574 commented out: breaks preview posting. PreviewMode-Flag currently not available in event publishers.
        // PhysInvtOrderPostFunct_LC.ShowNoSuppressCommitError(SuppressCommit);
        BETFNSalesPostingFunctions.SuppressCommit(SuppressCommit);

        // [consignment] post pos. adjustments as purchase receipt
        BETFNConsPhysInvMgt.ClearBuffer();
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Phys. Invt. Order-Post", OnPostPhysInventoryOrderLineOnAfterInsertPostedLine, '', false, false)]
    local procedure OnPostPhysInventoryOrderLineOnAfterInsertPostedLine(PhysInvtOrderLine: Record "Phys. Invt. Order Line"; var IsHandled: Boolean)
    var
        BETFNConsPhysInvMgt: Codeunit "BET FN Cons. Phys. Inv. Mgt.";
    begin
        // [consignment] post pos. adjustments as purchase receipt
        if IsHandled then
            exit;

        IsHandled := BETFNConsPhysInvMgt.AddLineToBuffer(PhysInvtOrderLine);
    end;
}

