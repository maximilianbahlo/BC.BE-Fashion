/// <summary>
/// Codeunit contains event subscribers for code_unit 5704 "TransferOrder-Post Shipment".
/// Modules: [cronus-object-functions] [innercompany] [item-request]
/// </summary>
codeunit 5407870 "BET FN C5704TransOrdPostShptEH"
{
    Access = Public;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"TransferOrder-Post Shipment", OnBeforePostItemJournalLine, '', false, false)]
    local procedure TransferOrderPostShipment_OnBeforePostItemJournalLine(var ItemJournalLine: Record "Item Journal Line"; TransferLine: Record "Transfer Line")
    var
        ItemJnlLineFunctions_LC: Codeunit "BET FN Item Jnl Line Funcs";
    begin
        // [cronus-object-functions] FN Felder auf Item Jnl Line übertragen.
        ItemJnlLineFunctions_LC.OnBeforePostItemJournalLine_FN(ItemJournalLine, TransferLine);
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"TransferOrder-Post Shipment", OnAfterCreateItemJnlLine, '', false, false)]
    local procedure TransferOrderPostShipment_OnAfterCreateItemJnlLine(var ItemJournalLine: Record "Item Journal Line"; TransferLine: Record "Transfer Line"; TransferShipmentLine: Record "Transfer Shipment Line")
    var
        ItemJnlLineFunctions_LC: Codeunit "BET FN Item Jnl Line Funcs";
    begin
        // [cronus-object-functions] FN Felder auf Item Jnl Line übertragen.
        ItemJnlLineFunctions_LC.OnAfterCreateItemJnlLine_FN(ItemJournalLine, TransferLine, TransferShipmentLine);
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"TransferOrder-Post Shipment", OnBeforeCheckDimValuePosting, '', false, false)]
    local procedure TransferOrderPostShipment_OnBeforeCheckDimValuePosting(TransferHeader: Record "Transfer Header"; TransferLine: Record "Transfer Line"; var IsHandled: Boolean)
    var
        DimensionMgtFunctions_LC: Codeunit "BET FN Dimension Mgt Funcs";
    begin
        // [cronus-object-functions] FN Dimensionsbehandlung.
        DimensionMgtFunctions_LC.CheckDimValuePostingForTransferOrderPost_FN(TransferHeader, TransferLine, IsHandled);
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"TransferOrder-Post Shipment", OnBeforeOnRun, '', false, false)]
    local procedure TransferOrderPostShipment_OnBeforeOnRun(var SuppressCommit: Boolean)
    var
        BETFNSalesPostingFunctions: Codeunit "BET FN Sales Posting Functions";
    begin
        // [fn-core] Show error if cronus posting codeunit is used without commit.
        BETFNSalesPostingFunctions.SuppressCommit(SuppressCommit);

        // IsHandled not used here
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"TransferOrder-Post Shipment", OnBeforeTransferOrderPostShipment, '', false, false)]
    local procedure TransferOrderPostShipment_OnBeforeTransferOrderPostShipment(var TransferHeader: Record "Transfer Header")
    var
        BETFNInnercompanyPostMgt: Codeunit "BET FN Innercompany Post Mgt";
        BETFNTransOrdPostShptFct: Codeunit "BET FN Trans Ord Post Shpt Fct";
        BETFNConsgtAdjmtMgt: Codeunit "BET FN Consgt Adjmt Mgt";
    begin
        // [Adjustment for Transfer Shipment] Check negative inventory for transfer shipment
        BETFNConsgtAdjmtMgt.CheckNegativeInventoryForTransferShipment(TransferHeader);

        // [innercompany] Innercompany Umlagerung mit Rechnung/Gutschrift statt Umlagerungs-Artikelposten
        BETFNInnercompanyPostMgt.CheckAndPostAsSalesShipment(TransferHeader);

        // [cronus-object-functions] Direct transfer must not be booked via COD 5704/5705 if it is to be booked via FN functionality
        BETFNTransOrdPostShptFct.CheckDirectTransferWithFN(TransferHeader);
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"TransferOrder-Post Shipment", OnBeforePostItem, '', false, false)]
    local procedure TransferOrderPostShipment_OnBeforePostItem(var TransferShipmentHeader: Record "Transfer Shipment Header"; var IsHandled: Boolean)
    var
        InnercompanyPostingMgt_LC: Codeunit "BET FN Innercompany Post Mgt";
    begin
        // [innercompany] Bei Umlagerung mit Rechnung/Gutschrift darf keine Artikelbuchung erfolgen
        InnercompanyPostingMgt_LC.CheckPostItemShipment(TransferShipmentHeader, IsHandled);
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"TransferOrder-Post Shipment", OnAfterTransLineModify, '', false, false)]
    local procedure TransferOrderPostShipment_OnAfterTransLineModify(var TransferLine: Record "Transfer Line")
    var
        BETFNItemRequestProcess: Codeunit "BET FN Item Request Process";
    begin
        // [item-request] Update "Quantity Shipped" on item request line
        BETFNItemRequestProcess.UpdateItemRequestOnTransferShipment(TransferLine);
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"TransferOrder-Post Shipment", OnBeforeGenNextNo, '', false, false)]
    local procedure TransferOrderPostShipment_OnBeforeGenNextNo(var TransferShipmentHeader: Record "Transfer Shipment Header"; TransferHeader: Record "Transfer Header")
    var
        BETFNConsgtAdjmtMgt: Codeunit "BET FN Consgt Adjmt Mgt";
    begin
        // [Adjustment for Transfer Shipment] Set Transfer Shipment Header No.
        BETFNConsgtAdjmtMgt.SetTransferShipmentHeaderNoFromTransferHeaderShipmentNo(TransferShipmentHeader, TransferHeader);
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"TransferOrder-Post Shipment", OnAfterTransferOrderPostShipment, '', false, false)]

    local procedure TransferOrderPostShipment_OnAfterTransferOrderPostShipment(var TransferHeader: Record "Transfer Header"; var TransferShipmentHeader: Record "Transfer Shipment Header")
    var
        BETFNMobileStoremanagerMgt: Codeunit "BET FN Mobile Storemanager Mgt";
        BETFNPostingCompProvMgt: Codeunit "BET FN Posting Comp Prov Mgt";
    begin
        // [storemanager] Create Warehouse Receipt for Transfer Shipment
        BETFNMobileStoremanagerMgt.CreateWarehouseReceiptForTransferShipment(TransferHeader);

        BETFNPostingCompProvMgt.ProcessTransferShipmentHeader(TransferShipmentHeader);
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"BET FN TransfOrd Without Trans", OnFashionPostShipmentAfterInsertTransfShipLines, '', false, false)]
    local procedure BETFNTransfOrdWithoutTrans_OnFashionPostShipmentAfterInsertTransfShipLines(var TransferShipmentHeader: Record "Transfer Shipment Header")
    var
        BETFNPostingCompProvMgt: Codeunit "BET FN Posting Comp Prov Mgt";
    begin
        BETFNPostingCompProvMgt.ProcessTransferShipmentHeader(TransferShipmentHeader);
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"TransferOrder-Post Shipment", OnRunOnBeforeCommit, '', false, false)]
    local procedure TransferOrderPostShipment_OnRunOnBeforeCommit(var SuppressCommit: Boolean)
    var
        SalesPostingFunctions: Codeunit "BET FN Sales Posting Functions";
    begin
        // [fn-core] Show error if cronus posting codeunit is used without suppress commit.
        SalesPostingFunctions.SuppressCommit(SuppressCommit);
    end;
}