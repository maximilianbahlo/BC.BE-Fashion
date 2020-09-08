/// <summary>
/// Codeunit contains event subscribers for codeunit 414 "Release Sales Document".
/// Modules: [cronus-object-functions] [customer-block] [commission] [edi] [intercompany]
/// </summary>

codeunit 5407804 C_414_ReleaseSalesDoc_EH
{
    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Release Sales Document", 'OnBeforeReleaseSalesDoc', '', false, false)]
    local procedure OnBeforeReleaseSalesDoc_FN(var SalesHeader: Record "Sales Header"; PreviewMode: Boolean)
    var
        CustomerBlockReasonMgt_LC: Codeunit "Customer Block Reason Mgt.";
        ReleaseSalesDocumentFcts_LC: Codeunit "Release Sales Document Fcts.";
        SalesPostFunctions_LC: Codeunit "Sales-Post Functions";
        SalesPostICPostingFunct_LC: Codeunit "Sales-Post IC-Posting Funct.";
    begin
        // [cronus-object-functions] Allgemeine FN Prüfungen.
        ReleaseSalesDocumentFcts_LC.GeneralFNChecks(SalesHeader);

        // [customer-block] Prüfen, ob Debitor für Aufträge gesperrt ist.
        CustomerBlockReasonMgt_LC.CheckCustomerBlockedOnBeforeReleaseSalesDoc(SalesHeader, PreviewMode);

        // [cronus-object-functions] Prüfung auf nicht aufgelöste Kombiartikel.
        ReleaseSalesDocumentFcts_LC.CheckExistsNotExplodeCombiItems_FN(SalesHeader);

        // [cronus-object-functions] Prüfen ob alle Verkaufszeilen einen Verkaufspreis enthalten.
        ReleaseSalesDocumentFcts_LC.CheckPriceExists_FN(SalesHeader);

        // [cronus-object-functions] Reklamation, Gutschrift: prüfen ob alle Verkaufszeilen einen Reklagrund enthalten.
        SalesPostFunctions_LC.CheckReturnReason_FN(SalesHeader);

        // [intercompany] Prüfungen.
        SalesPostICPostingFunct_LC.CheckICDocument(SalesHeader);
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Release Sales Document", 'OnAfterReleaseSalesDoc', '', false, false)]
    local procedure OnAfterReleaseSalesDoc_FN(var SalesHeader: Record "Sales Header"; PreviewMode: Boolean; var LinesWereModified: Boolean)
    var
        CommissionMgt_LC: Codeunit "Commission Mgt.";
        ReleaseSalesDocumentFcts_LC: Codeunit "Release Sales Document Fcts.";
        EDIExportMgt_LC: Codeunit "EDI Export Mgt.";
    begin
        if not PreviewMode then begin
            // [commission] Provisionszeilen erstellen.
            CommissionMgt_LC.CalculateSalesCommissionLines(SalesHeader);

            // [edi] EDI Exportposten erstellen (OUT PRICAT, OUT ORDRSP).
            EDIExportMgt_LC.SendSalesHeaderAsEDI(SalesHeader);
        end;

        // [cronus-object-functions] Status auf Sales Lines setzen.
        ReleaseSalesDocumentFcts_LC.SetStatusOnSalesLinesOnRelease(SalesHeader, LinesWereModified);

        // [cronus-object-functions] IC Source Company füllen.
        ReleaseSalesDocumentFcts_LC.SetICSourceCompanyInSalesDoc(SalesHeader);
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Release Sales Document", 'OnAfterReopenSalesDoc', '', false, false)]
    local procedure OnAfterReopenSalesDoc_FN(var SalesHeader: Record "Sales Header"; PreviewMode: Boolean)
    var
        CommissionMgt_LC: Codeunit "Commission Mgt.";
        ReleaseSalesDocumentFcts_LC: Codeunit "Release Sales Document Fcts.";
        ICPostingMgt_LC: Codeunit "IC Posting Mgt.";
    begin
        // [commission] Provisionszeilen zurücksetzen.
        CommissionMgt_LC.ResetSalesCommissionLines(SalesHeader);

        // [cronus-object-functions] Status auf Sales Lines setzen.
        ReleaseSalesDocumentFcts_LC.SetStatusOnSalesLinesOnReopen(SalesHeader);

        // [intercompany] IC Source Company zurücksetzen.
        ICPostingMgt_LC.ResetICSourceCompanyInSalesDoc(SalesHeader);
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Release Sales Document", 'OnAfterManualReleaseSalesDoc', '', false, false)]
    local procedure OnAfterManualReleaseSalesDoc_FN(var SalesHeader: Record "Sales Header"; PreviewMode: Boolean)
    var
        ICPostingMgt_LC: Codeunit "IC Posting Mgt.";
    begin
        // [intercompany] Verkaufsauftrag per IC senden bei Freigabe.
        if not PreviewMode then
            ICPostingMgt_LC.SendICSalesOrderOnRelease(SalesHeader);
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Release Sales Document", 'OnBeforeManualReOpenSalesDoc', '', false, false)]
    local procedure OnBeforeManualReOpenSalesDoc_FN(var SalesHeader: Record "Sales Header"; PreviewMode: Boolean)
    var
        ICPostingMgt_LC: Codeunit "IC Posting Mgt.";
    begin
        // [intercompany] Prüfen, ob Inbox verarbeitet ist.
        ICPostingMgt_LC.CheckIfInboxIsProcessedBeforeReopen(SalesHeader);
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Release Sales Document", 'OnBeforeManualReleaseSalesDoc', '', false, false)]
    local procedure OnBeforeManualReleaseSalesDoc_FN(var SalesHeader: Record "Sales Header"; PreviewMode: Boolean)
    var
        ReleaseSalesDocumentFcts_LC: Codeunit "Release Sales Document Fcts.";
    begin
        // [cronus-object-functions] FN Prüfungen für Prepayment.
        ReleaseSalesDocumentFcts_LC.CheckIfUnpostedPrepaymentExists(SalesHeader);
    end;
}

