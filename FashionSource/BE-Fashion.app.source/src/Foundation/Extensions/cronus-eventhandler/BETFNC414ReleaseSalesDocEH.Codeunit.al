/// <summary>
/// Codeunit contains event subscribers for codeunit 414 "Release Sales Document".
/// Modules: [cronus-object-functions] [customer-block] [commission] [edi] [intercompany]
/// </summary>

codeunit 5407804 "BET FN C414ReleaseSalesDocEH"
{
    Access = Public;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Release Sales Document", OnBeforeReleaseSalesDoc, '', false, false)]
    local procedure ReleaseSalesDocument_OnBeforeReleaseSalesDoc(var SalesHeader: Record "Sales Header"; PreviewMode: Boolean; var SkipCheckReleaseRestrictions: Boolean)
    var
        CustomerBlockReasonMgt_LC: Codeunit "BET FN Customer Block Rsn Mgt";
        ReleaseSalesDocumentFcts_LC: Codeunit "BET FN Release Sales Doc Funcs";
        SalesPostICPostingFunct_LC: Codeunit "BET FN Sales Post IC Post Func";
        SalesPostFunctions_LC: Codeunit "BET FN Sales Posting Functions";
    begin
        OnBeforeOnBeforeReleaseSalesDoc2(SalesHeader, PreviewMode, SkipCheckReleaseRestrictions);

        // [cronus-object-functions] Allgemeine FN Prüfungen.
        ReleaseSalesDocumentFcts_LC.SetSkipCheckReleaseRestrictions(SkipCheckReleaseRestrictions);
        ReleaseSalesDocumentFcts_LC.GeneralFNChecks(SalesHeader);

        // [customer-block] Prüfen, ob Debitor für Aufträge gesperrt ist.
        CustomerBlockReasonMgt_LC.SetSkipCheckReleaseRestrictions(SkipCheckReleaseRestrictions);
        CustomerBlockReasonMgt_LC.CheckCustomerBlockedOnBeforeReleaseSalesDoc(SalesHeader, PreviewMode);

        // [cronus-object-functions] Prüfung auf nicht aufgelöste Kombiartikel.
        ReleaseSalesDocumentFcts_LC.SetSkipCheckReleaseRestrictions(SkipCheckReleaseRestrictions);
        ReleaseSalesDocumentFcts_LC.CheckExistsNotExplodeCombiItems_FN(SalesHeader);

        // [cronus-object-functions] Prüfen ob alle Verkaufszeilen einen Verkaufspreis enthalten.
        ReleaseSalesDocumentFcts_LC.SetSkipCheckReleaseRestrictions(SkipCheckReleaseRestrictions);
        ReleaseSalesDocumentFcts_LC.CheckPriceExists_FN(SalesHeader);

        // [cronus-object-functions] Reklamation, Gutschrift: prüfen ob alle Verkaufszeilen einen Reklagrund enthalten.
        SalesPostFunctions_LC.SetSkipCheckReleaseRestrictions(SkipCheckReleaseRestrictions);
        SalesPostFunctions_LC.CheckReturnReason_FN(SalesHeader);

        // [intercompany] Prüfungen.
        SalesPostICPostingFunct_LC.CheckICDocument(SalesHeader);

        OnBeforeOnAfterReleaseSalesDoc(SalesHeader, PreviewMode, SkipCheckReleaseRestrictions);
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Release Sales Document", OnAfterReleaseSalesDoc, '', false, false)]
    local procedure ReleaseSalesDocument_OnAfterReleaseSalesDoc(var SalesHeader: Record "Sales Header"; PreviewMode: Boolean; var LinesWereModified: Boolean)
    var
        BETFNSalesLineFunctions: Codeunit "BET FN Sales Line Functions";
        CommissionMgt_LC: Codeunit "BET FN Commission Mgt";
        EDIExportMgt_LC: Codeunit "BET FN EDI Export Mgt";
        BETFNICDSPurchaseMgt: Codeunit "BET FN ICDS Purchase Mgt.";
        BETFNMultiChannelMgt: Codeunit "BET FN Multi-Channel Mgt.";
        BETFNPrepaymentFashionMgt: Codeunit "BET FN Prepayment Fashion Mgt";
        ReleaseSalesDocumentFcts_LC: Codeunit "BET FN Release Sales Doc Funcs";
    begin
        OnAfterOnBeforeReleaseSalesDoc(SalesHeader, PreviewMode, LinesWereModified);

        if not PreviewMode then begin
            // [commission] Provisionszeilen erstellen.
            CommissionMgt_LC.CalculateSalesCommissionLines(SalesHeader);

            // [edi] EDI Exportposten erstellen (OUT PRICAT, OUT ORDRSP).
            EDIExportMgt_LC.SendSalesHeaderAsEDI(SalesHeader);

            // [ic-drop-shipping] Sync. Purchase Order with Sales Order
            BETFNICDSPurchaseMgt.SynchICDropShippingPurchase(SalesHeader);

            // [cronus-object-functions] Fill original quantity before release.
            BETFNSalesLineFunctions.FillOriginalQuantityOnRelease(SalesHeader, LinesWereModified);
        end;

        // [cronus-object-functions] Status auf Sales Lines setzen.
        ReleaseSalesDocumentFcts_LC.SetStatusOnSalesLinesOnRelease(SalesHeader, LinesWereModified);

        // [cronus-object-functions] IC Source Company füllen.
        ReleaseSalesDocumentFcts_LC.SetICSourceCompanyInSalesDoc(SalesHeader);

        // [prepayment] Create warehouse request.
        if not PreviewMode then
            BETFNPrepaymentFashionMgt.CreateWhseRequestForPendingPrepayment(SalesHeader);

        // [multi-channel] Create Warehouse Shipment.
        if not PreviewMode then
            BETFNMultiChannelMgt.CheckCreateWhseShipmentForSalesOrder(SalesHeader);

        OnAfterOnAfterReleaseSalesDoc(SalesHeader, PreviewMode, LinesWereModified);
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Release Sales Document", OnAfterReopenSalesDoc, '', false, false)]
    local procedure ReleaseSalesDocument_OnAfterReopenSalesDoc(var SalesHeader: Record "Sales Header")
    var
        CommissionMgt_LC: Codeunit "BET FN Commission Mgt";
        ICPostingMgt_LC: Codeunit "BET FN Intercompany Post Mgt";
        ReleaseSalesDocumentFcts_LC: Codeunit "BET FN Release Sales Doc Funcs";
    begin
        // [commission] Provisionszeilen zurücksetzen.
        CommissionMgt_LC.ResetSalesCommissionLines(SalesHeader);

        // [cronus-object-functions] Status auf Sales Lines setzen.
        ReleaseSalesDocumentFcts_LC.SetStatusOnSalesLinesOnReopen(SalesHeader);

        // [intercompany] IC Source Company zurücksetzen.
        ICPostingMgt_LC.ResetICSourceCompanyInSalesDoc(SalesHeader);
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Release Sales Document", OnAfterManualReleaseSalesDoc, '', false, false)]
    local procedure ReleaseSalesDocument_OnAfterManualReleaseSalesDoc(var SalesHeader: Record "Sales Header"; PreviewMode: Boolean)
    var
        ICPostingMgt_LC: Codeunit "BET FN Intercompany Post Mgt";
    begin
        // [intercompany] Verkaufsauftrag per IC senden bei Freigabe.
        if not PreviewMode then
            ICPostingMgt_LC.SendICSalesOrderOnRelease(SalesHeader);
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Release Sales Document", OnBeforeManualReOpenSalesDoc, '', false, false)]
    local procedure ReleaseSalesDocument_OnBeforeManualReOpenSalesDoc(var SalesHeader: Record "Sales Header")
    var
        BETFNICDSSalesMgt: Codeunit "BET FN ICDS Sales Mgt.";
        ICPostingMgt_LC: Codeunit "BET FN Intercompany Post Mgt";
    begin
        // [intercompany] Prüfen, ob Inbox verarbeitet ist.
        ICPostingMgt_LC.CheckIfInboxIsProcessedBeforeReopen(SalesHeader);

        // [ic-drop-shipping] Changes should only be possible in source sales order
        BETFNICDSSalesMgt.CheckAllowSalesManualReOpen(SalesHeader);
        BETFNICDSSalesMgt.CreateICTransToReOpenSalesDocument(SalesHeader);
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Release Sales Document", OnBeforeManualReleaseSalesDoc, '', false, false)]
    local procedure ReleaseSalesDocument_OnBeforeManualReleaseSalesDoc(var SalesHeader: Record "Sales Header")
    var
        ReleaseSalesDocumentFcts_LC: Codeunit "BET FN Release Sales Doc Funcs";
    begin
        // [cronus-object-functions] FN Prüfungen für Prepayment.
        ReleaseSalesDocumentFcts_LC.CheckIfUnpostedPrepaymentExists(SalesHeader);
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Release Sales Document", OnPerformManualReleaseOnBeforeTestSalesPrepayment, '', false, false)]
    local procedure ReleaseSalesDocument_OnPerformManualReleaseOnBeforeTestSalesPrepayment(var SalesHeader: Record "Sales Header"; PreviewMode: Boolean; var IsHandled: Boolean)
    var
        ReleaseSalesDocumentFcts_LC: Codeunit "BET FN Release Sales Doc Funcs";
    begin
        // Anpassungen FN Prüfungen für Prepayment.
        ReleaseSalesDocumentFcts_LC.OnPerformManualReleaseOnBeforeTestSalesPrepayment(SalesHeader, PreviewMode, IsHandled);
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Release Sales Document", OnCodeOnAfterCalcShouldSetStatusPrepayment, '', false, false)]
    local procedure ReleaseSalesDocument_OnCodeOnAfterCalcShouldSetStatusPrepayment(var SalesHeader: Record "Sales Header"; PreviewMode: Boolean; var ShouldSetStatusPrepayment: Boolean)
    var
        ReleaseSalesDocumentFcts_LC: Codeunit "BET FN Release Sales Doc Funcs";
    begin
        // Anpassungen FN Prüfungen für Prepayment.
        ReleaseSalesDocumentFcts_LC.OnCodeOnAfterCalcShouldSetStatusPrepayment(SalesHeader, PreviewMode, ShouldSetStatusPrepayment);
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Release Sales Document", OnBeforeModifySalesDoc, '', false, false)]
    local procedure ReleaseSalesDocument_OnBeforeModifySalesDoc(var SalesHeader: Record "Sales Header"; var IsHandled: Boolean)
    var
        BETFNMultiChannelMgt: Codeunit "BET FN Multi-Channel Mgt.";
    begin
        // [multi-channel] Check Availability / Item Request.
        BETFNMultiChannelMgt.CheckAvailabilityWithItemRequest(SalesHeader, IsHandled);
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Release Sales Document", OnBeforeSalesLineFind, '', false, false)]
    local procedure ReleaseSalesDocument_OnBeforeSalesLineFind(var SalesLine: Record "Sales Line"; var SalesHeader: Record "Sales Header"; var IsHandled: Boolean)
    var
        BETFNICDSSalesMgt: Codeunit "BET FN ICDS Sales Mgt.";
    begin
        // [ic-drop-shipping] Allow release without quantity in sales lines
        BETFNICDSSalesMgt.CheckAllowRelease(SalesLine, SalesHeader, IsHandled);
    end;

    [IntegrationEvent(false, false)]
    local procedure OnBeforeOnAfterReleaseSalesDoc(var SalesHeader: Record "Sales Header"; PreviewMode: Boolean; SkipCheckReleaseRestrictions: Boolean)
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnAfterOnBeforeReleaseSalesDoc(var SalesHeader: Record "Sales Header"; PreviewMode: Boolean; var LinesWereModified: Boolean)
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnBeforeOnBeforeReleaseSalesDoc2(var SalesHeader: Record "Sales Header"; PreviewMode: Boolean; var SkipCheckReleaseRestrictions: Boolean)
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnAfterOnAfterReleaseSalesDoc(var SalesHeader: Record "Sales Header"; PreviewMode: Boolean; var LinesWereModified: Boolean)
    begin
    end;
}

