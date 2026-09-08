/// <summary>
/// Codeunit contains event subscribers for code-unit 5705 "TransferOrder-Post Receipt".
/// Modules: [cronus-object-functions] [innercompany] [item-request]
/// </summary>
codeunit 5407871 "BET FN C5705TransOrdPostRcptEH"
{
    Access = Public;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"TransferOrder-Post Receipt", OnBeforePostItemJournalLine, '', false, false)]
    local procedure TransferOrderPostReceipt_OnBeforePostItemJournalLine(var ItemJournalLine: Record "Item Journal Line"; TransferLine: Record "Transfer Line"; TransferReceiptLine: Record "Transfer Receipt Line")
    var
        ItemJnlLineFunctions_LC: Codeunit "BET FN Item Jnl Line Funcs";
    begin
        // [cronus-object-functions] FN Felder auf Item Jnl Line übertragen
        ItemJnlLineFunctions_LC.InsertFashionFieldsForTransferRcpt_FN(ItemJournalLine, TransferLine, TransferReceiptLine);
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"TransferOrder-Post Receipt", OnBeforeCheckDimValuePosting, '', false, false)]
    local procedure TransferOrderPostReceipt_OnBeforeCheckDimValuePosting(TransferHeader: Record "Transfer Header"; TransferLine: Record "Transfer Line"; var IsHandled: Boolean)
    var
        DimensionMgtFunctions_LC: Codeunit "BET FN Dimension Mgt Funcs";
    begin
        // [cronus-object-functions] FN Dimensionsbehandlung
        DimensionMgtFunctions_LC.CheckDimValuePostingForTransferOrderPost_FN(TransferHeader, TransferLine, IsHandled);
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"TransferOrder-Post Receipt", OnBeforeTransferOrderPostReceipt, '', false, false)]
    local procedure TransferOrderPostReceipt_OnBeforeTransferOrderPostReceipt(var TransferHeader: Record "Transfer Header")
    var
        InnercompanyPostingMgt_LC: Codeunit "BET FN Innercompany Post Mgt";
        BETFNTransOrdPostShptFct: Codeunit "BET FN Trans Ord Post Shpt Fct";
    begin
        // [innercompany] Innercompany Umlagerung mit Rechnung/Gutschrift statt Umlagerungs-Artikelposten.
        InnercompanyPostingMgt_LC.CheckAndPostAsSalesShipment(TransferHeader);

        // [cronus-object-functions] Direct transfer must not be booked via COD 5704/5705 if it is to be booked via FN functionality
        BETFNTransOrdPostShptFct.CheckDirectTransferWithFN(TransferHeader);
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"TransferOrder-Post Receipt", OnBeforePostItemJnlLine, '', false, false)]
    local procedure TransferOrderPostReceipt_OnBeforePostItemJnlLine(var TransferReceiptHeader: Record "Transfer Receipt Header"; var IsHandled: Boolean)
    var
        InnercompanyPostingMgt_LC: Codeunit "BET FN Innercompany Post Mgt";
    begin
        // [innercompany] Bei Umlagerung mit Rechnung/Gutschrift darf keine Artikelbuchung erfolgen
        InnercompanyPostingMgt_LC.CheckPostItemReceipt(TransferReceiptHeader, IsHandled);
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"TransferOrder-Post Receipt", OnAfterTransLineUpdateQtyReceived, '', false, false)]
    local procedure TransferOrderPostReceipt_OnAfterTransLineUpdateQtyReceived(var TransferLine: Record "Transfer Line")
    var
        BETFNItemRequestProcess: Codeunit "BET FN Item Request Process";
    begin
        // [item-request] Update "quantity received" on item request line.
        BETFNItemRequestProcess.UpdateItemRequestOnTransferReceipt(TransferLine);
    end;

}

