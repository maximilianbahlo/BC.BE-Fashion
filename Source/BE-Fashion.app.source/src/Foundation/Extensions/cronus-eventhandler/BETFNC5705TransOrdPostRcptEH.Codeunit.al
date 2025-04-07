/// <summary>
/// Codeunit contains event subscribers for codeunit 5705 "TransferOrder-Post Receipt".
/// Modules: [cronus-object-functions] [innercompany] [item-request]
/// </summary>
codeunit 5407871 "BET FN C5705TransOrdPostRcptEH"
{
    Access = Public;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"TransferOrder-Post Receipt", OnBeforePostItemJournalLine, '', false, false)]
    local procedure OnBeforePostItemJournalLine_FN(var ItemJournalLine: Record "Item Journal Line"; TransferLine: Record "Transfer Line"; TransferReceiptHeader: Record "Transfer Receipt Header"; TransferReceiptLine: Record "Transfer Receipt Line"; CommitIsSuppressed: Boolean)
    var
        ItemJnlLineFunctions_LC: Codeunit "BET FN Item Jnl Line Funcs 2";
    begin
        // [cronus-object-functions] FN Felder auf Item Jnl Line übertragen
        ItemJnlLineFunctions_LC.InsertFashionFieldsForTransferRcpt_FN(ItemJournalLine, TransferLine, TransferReceiptLine);
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"TransferOrder-Post Receipt", OnBeforeCheckDimValuePosting, '', false, false)]
    local procedure OnBeforeCheckDimValuePosting_FN(TransferHeader: Record "Transfer Header"; TransferLine: Record "Transfer Line"; var IsHandled: Boolean)
    var
        DimensionMgtFunctions_LC: Codeunit "BET FN Dimension Mgt Funcs";
    begin
        // [cronus-object-functions] FN Dimensionsbehandlung
        DimensionMgtFunctions_LC.CheckDimValuePostingForTransferOrderPost_FN(TransferHeader, TransferLine, IsHandled);
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"TransferOrder-Post Receipt", OnBeforeTransferOrderPostReceipt, '', false, false)]
    local procedure OnBeforeTransferOrderPostReceipt_FN(var TransferHeader: Record "Transfer Header"; CommitIsSuppressed: Boolean)
    var
        InnercompanyPostingMgt_LC: Codeunit "BET FN Innercompany Post Mgt";
        BETFNTransOrdPostRcptFct: Codeunit "BET FN Trans Ord Post Rcpt Fct";
        BETFNTransOrdPostShptFct: Codeunit "BET FN Trans Ord Post Shpt Fct";
    begin
        // [fn-core] Show error if cronus posting codeunit is used without commit.
        BETFNTransOrdPostRcptFct.ShowNoSuppressCommitError(CommitIsSuppressed);

        // [innercompany] Innercompany Umlagerung mit Rechnung/Gutschrift statt Umlagerungs-Artikelposten.
        InnercompanyPostingMgt_LC.CheckAndPostAsSalesShipment(TransferHeader);

        // [cronus-object-functions] Direct transfer must not be booked via COD 5704/5705 if it is to be booked via FN functionality
        BETFNTransOrdPostShptFct.CheckDirectTransferWithFN(TransferHeader);
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"TransferOrder-Post Receipt", OnBeforePostItemJnlLine, '', false, false)]
    local procedure OnBeforePostItemJnlLine_FN(var TransferReceiptHeader: Record "Transfer Receipt Header"; var IsHandled: Boolean)
    var
        InnercompanyPostingMgt_LC: Codeunit "BET FN Innercompany Post Mgt";
    begin
        // [innercompany] Bei Umlagerung mit Rechnung/Gutschrift darf keine Artikelbuchung erfolgen
        InnercompanyPostingMgt_LC.CheckPostItemReceipt(TransferReceiptHeader, IsHandled);
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"TransferOrder-Post Receipt", OnAfterTransLineUpdateQtyReceived, '', false, false)]
    local procedure OnAfterTransLineUpdateQtyReceived(var TransferLine: Record "Transfer Line"; CommitIsSuppressed: Boolean);
    var
        BETFNItemRequestProcess: Codeunit "BET FN Item Request Process";
    begin
        // [item-request] Update "quantity received" on item request line.
        BETFNItemRequestProcess.UpdateItemRequestOnTransferReceipt(TransferLine);
    end;

}

