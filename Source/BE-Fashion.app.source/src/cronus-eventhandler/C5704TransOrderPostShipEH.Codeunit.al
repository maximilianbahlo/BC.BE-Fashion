codeunit 5407870 C_5704_TransOrderPostShip_EH
{
    // beterna CLI 18.06.19 Objekt angelegt
    // beterna CLI 28.06.19 Code-Isolierung: FN-Code aus COD5704 ausgelagert
    // beterna CLI 17.07.19 Subscriber auf Standard-Event aus zukünftigem Release umgestellt
    // beterna CLI 24.07.19 Code-Isolierung: FN-Code aus COD5704 ausgelagert
    // beterna CLI 13.09.2019 - EventFunction in Subscriber OnBeforePostItem_FN nach Upgrade auf BC140CU3 angepasst


    trigger OnRun()
    begin
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"TransferOrder-Post Shipment", 'OnBeforePostItemJournalLine', '', false, false)]
    local procedure OnBeforePostItemJournalLine_FN(var ItemJournalLine: Record "Item Journal Line"; TransferLine: Record "Transfer Line"; TransferShipmentHeader: Record "Transfer Shipment Header"; TransferShipmentLine: Record "Transfer Shipment Line"; CommitIsSuppressed: Boolean)
    var
        ItemJnlLineFunctions_LC: Codeunit "Item Jnl. Line Functions";
    begin
        // beterna CLI 28.06.19
        // FN Felder auf Item Jnl Line übertragen
        ItemJnlLineFunctions_LC.OnBeforePostItemJournalLine_FN(ItemJournalLine, TransferLine);
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"TransferOrder-Post Shipment", 'OnAfterCreateItemJnlLine', '', false, false)]
    local procedure OnAfterCreateItemJnlLine_FN(var ItemJournalLine: Record "Item Journal Line"; TransferLine: Record "Transfer Line"; TransferShipmentHeader: Record "Transfer Shipment Header"; TransferShipmentLine: Record "Transfer Shipment Line")
    var
        ItemJnlLineFunctions_LC: Codeunit "Item Jnl. Line Functions";
    begin
        // beterna CLI 28.06.19
        // FN Felder auf Item Jnl Line übertragen
        ItemJnlLineFunctions_LC.OnAfterCreateItemJnlLine_FN(ItemJournalLine, TransferLine, TransferShipmentLine);
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"TransferOrder-Post Shipment", 'OnBeforeCheckDimValuePosting', '', false, false)]
    local procedure OnBeforeCheckDimValuePosting_FN(TransferHeader: Record "Transfer Header"; TransferLine: Record "Transfer Line"; var IsHandled: Boolean)
    var
        DimensionMgtFunctions_LC: Codeunit "Dimension Mgt. Functions";
    begin
        // beterna CLI 17.07.19
        // FN Dimensionsbehandlung
        DimensionMgtFunctions_LC.CheckDimValuePostingForTransferOrderPost_FN(TransferHeader, TransferLine, IsHandled);
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"TransferOrder-Post Shipment", 'OnBeforeTransferOrderPostShipment', '', false, false)]
    local procedure OnBeforeTransferOrderPostShipment_FN(var TransferHeader: Record "Transfer Header"; CommitIsSuppressed: Boolean)
    var
        TransferHeaderFunctions_LC: Codeunit "Transfer Header Functions";
    begin
        // beterna CLI 24.07.19
        // Innercompany Umlagerung mit Rechnung/Gutschrift statt Umlagerungs-Artikelposten
        TransferHeaderFunctions_LC.CheckAndPostAsSalesShipment(TransferHeader);

        // Direkte Umlagerung darf nicht über COD 5704/5705 gebucht werden, wenn über FN-Funktionalität gebucht werden soll
        TransferHeaderFunctions_LC.CheckDirectTransferWithFN(TransferHeader);
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"TransferOrder-Post Shipment", 'OnBeforePostItem', '', false, false)]
    local procedure OnBeforePostItem_FN(var TransferShipmentHeader: Record "Transfer Shipment Header"; var IsHandled: Boolean)
    var
        TransferHeaderFunctions_LC: Codeunit "Transfer Header Functions";
    begin
        // beterna CLI 24.07.19
        // Bei Umlagerung mit Rechnung/Gutschrift darf keine Artikelbuchung erfolgen
        TransferHeaderFunctions_LC.CheckPostItemShipment(TransferShipmentHeader, IsHandled);
    end;
}

