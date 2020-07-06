codeunit 5407871 C_5705_TransOrderPostRcpt_EH
{
    // beterna CLI 18.06.19 Objekt angelegt
    // beterna CLI 28.06.19 Code-Isolierung: FN-Code aus COD5705 ausgelagert
    // beterna CLI 17.07.19 Subscriber auf Standard-Event aus zukünftigem Release umgestellt
    // beterna CLI 24.07.19 Code-Isolierung: FN-Code aus COD5704 ausgelagert
    // beterna CLI 09.08.19  Subscriber auf Standard-Event aus zukünftigem Release umgestellt


    trigger OnRun()
    begin
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"TransferOrder-Post Receipt", 'OnBeforePostItemJournalLine', '', false, false)]
    local procedure OnBeforePostItemJournalLine_FN(var ItemJournalLine: Record "Item Journal Line"; TransferLine: Record "Transfer Line"; TransferReceiptHeader: Record "Transfer Receipt Header"; TransferReceiptLine: Record "Transfer Receipt Line"; CommitIsSuppressed: Boolean)
    var
        ItemJnlLineFunctions_LC: Codeunit "Item Jnl. Line Functions";
    begin
        // beterna CLI 28.06.19
        // FN Felder auf Item Jnl Line übertragen
        ItemJnlLineFunctions_LC.InsertFashionFieldsForTransferRcpt_FN(ItemJournalLine, TransferLine, TransferReceiptLine);
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"TransferOrder-Post Receipt", 'OnBeforeCheckDimValuePosting', '', false, false)]
    local procedure OnBeforeCheckDimValuePosting_FN(TransferHeader: Record "Transfer Header"; TransferLine: Record "Transfer Line"; var IsHandled: Boolean)
    var
        DimensionMgtFunctions_LC: Codeunit "Dimension Mgt. Functions";
    begin
        // beterna CLI 17.07.19
        // FN Dimensionsbehandlung
        DimensionMgtFunctions_LC.CheckDimValuePostingForTransferOrderPost_FN(TransferHeader, TransferLine, IsHandled);
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"TransferOrder-Post Receipt", 'OnBeforeTransferOrderPostReceipt', '', false, false)]
    local procedure OnBeforeTransferOrderPostReceipt_FN(var TransferHeader: Record "Transfer Header"; CommitIsSuppressed: Boolean)
    var
        TransferHeaderFunctions_LC: Codeunit "Transfer Header Functions";
    begin
        // beterna CLI 24.07.19
        // Innercompany Umlagerung mit Rechnung/Gutschrift statt Umlagerungs-Artikelposten.
        TransferHeaderFunctions_LC.CheckAndPostAsSalesShipment(TransferHeader);

        // Direkte Umlagerung darf nicht über COD 5704/5705 gebucht werden, wenn über FN-Funktionalität gebucht werden soll
        TransferHeaderFunctions_LC.CheckDirectTransferWithFN(TransferHeader);
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"TransferOrder-Post Receipt", 'OnBeforePostItemJnlLine', '', false, false)]
    local procedure OnBeforePostItemJnlLine_FN(var TransferReceiptHeader: Record "Transfer Receipt Header"; var IsHandled: Boolean)
    var
        TransferHeaderFunctions_LC: Codeunit "Transfer Header Functions";
    begin
        // beterna CLI 09.08.19
        // Bei Umlagerung mit Rechnung/Gutschrift darf keine Artikelbuchung erfolgen
        TransferHeaderFunctions_LC.CheckPostItemReceipt(TransferReceiptHeader, IsHandled);
    end;
}

