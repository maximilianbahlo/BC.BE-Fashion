codeunit 5407804 C_414_ReleaseSalesDoc_EH
{
    // beterna MTH 12.03.18 Provisionsfunktionen


    trigger OnRun()
    begin
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Release Sales Document", 'OnBeforeReleaseSalesDoc', '', false, false)]
    local procedure OnBeforeReleaseSalesDoc_FN(var SalesHeader: Record "Sales Header"; PreviewMode: Boolean)
    var
        CustomerBlockReasonMgt_LC: Codeunit "Customer Block Reason Mgt.";
        ReleaseSalesDocumentFcts_LC: Codeunit "Release Sales Document Fcts.";
        SalesPostFunctions_LC: Codeunit "Sales-Post Functions";
    begin
        // Allgemeine FN Prüfungen
        ReleaseSalesDocumentFcts_LC.GeneralFNChecks(SalesHeader);

        // Prüfen, ob Debitor für Aufträge gesperrt ist
        CustomerBlockReasonMgt_LC.OnBeforeReleaseSalesDoc_FN(SalesHeader, PreviewMode);

        // Prüfung auf nicht aufgelöste Kombiartikel
        ReleaseSalesDocumentFcts_LC.CheckExistsNotExplodeCombiItems_FN(SalesHeader);

        // Prüfen ob alle Verkaufszeilen einen Verkaufspreis enthalten
        ReleaseSalesDocumentFcts_LC.CheckPriceExists_FN(SalesHeader);

        // Reklamation, Gutschrift: prüfen ob alle Verkaufszeilen einen Reklagrund enthalten
        SalesPostFunctions_LC.CheckReturnReason_FN(SalesHeader);

        // IC - Prüfungen
        ReleaseSalesDocumentFcts_LC.CheckICDoc_FN(SalesHeader);
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Release Sales Document", 'OnAfterReleaseSalesDoc', '', false, false)]
    local procedure OnAfterReleaseSalesDoc_FN(var SalesHeader: Record "Sales Header"; PreviewMode: Boolean; LinesWereModified: Boolean)
    var
        CommissionMgt_LC: Codeunit "Commission Mgt.";
        ReleaseSalesDocumentFcts_LC: Codeunit "Release Sales Document Fcts.";
    begin
        if not PreviewMode then begin
            // Provisionszeilen erstellen
            CommissionMgt_LC.CalculateSalesCommissionLines(SalesHeader); // beterna MTH 12.03.18

            // EDI Exportposten erstellen (OUT PRICAT, OUT ORDRSP)
            ReleaseSalesDocumentFcts_LC.SendEdiOUTDocuments_FN(SalesHeader);
        end;

        // Status auf Sales Lines setzen
        ReleaseSalesDocumentFcts_LC.SetStatusOnSalesLinesOnRelease(SalesHeader, LinesWereModified);

        // IC Source Company füllen
        ReleaseSalesDocumentFcts_LC.SetICSourceCompanyInSalesDoc(SalesHeader);
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Release Sales Document", 'OnAfterReopenSalesDoc', '', false, false)]
    local procedure OnAfterReopenSalesDoc_FN(var SalesHeader: Record "Sales Header"; PreviewMode: Boolean)
    var
        CommissionMgt_LC: Codeunit "Commission Mgt.";
        ReleaseSalesDocumentFcts_LC: Codeunit "Release Sales Document Fcts.";
    begin
        // Provisionszeilen zurücksetzen
        CommissionMgt_LC.ResetSalesCommissionLines(SalesHeader); // beterna MTH 12.03.18

        // Status auf Sales Lines setzen
        ReleaseSalesDocumentFcts_LC.SetStatusOnSalesLinesOnReopen(SalesHeader);

        // IC Source Company zurücksetzen
        ReleaseSalesDocumentFcts_LC.ResetICSourceCompanyInSalesDoc(SalesHeader);
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Release Sales Document", 'OnAfterManualReleaseSalesDoc', '', false, false)]
    local procedure OnAfterManualReleaseSalesDoc_FN(var SalesHeader: Record "Sales Header"; PreviewMode: Boolean)
    var
        ReleaseSalesDocumentFcts_LC: Codeunit "Release Sales Document Fcts.";
    begin
        // beterna SKe 19.06.2019
        // IC: Verkaufsauftrag per IC senden bei Freigabe
        if not PreviewMode then
            ReleaseSalesDocumentFcts_LC.SendICSalesOrder(SalesHeader);
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Release Sales Document", 'OnBeforeManualReOpenSalesDoc', '', false, false)]
    local procedure OnBeforeManualReOpenSalesDoc_FN(var SalesHeader: Record "Sales Header"; PreviewMode: Boolean)
    var
        ICPostingMgt_LC: Codeunit "IC Posting Mgt.";
    begin
        // beterna SKe 25.06.2019
        // IC: Prüfen, ob Inbox verarbeitet ist.
        ICPostingMgt_LC.CheckBeforeSalesHeaderReopen(SalesHeader);
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Release Sales Document", 'OnBeforeManualReleaseSalesDoc', '', false, false)]
    local procedure OnBeforeManualReleaseSalesDoc_FN(var SalesHeader: Record "Sales Header"; PreviewMode: Boolean)
    var
        ReleaseSalesDocumentFcts_LC: Codeunit "Release Sales Document Fcts.";
    begin
        // beterna SKe 08.07.2019
        // FN Prüfungen für Prepayment
        ReleaseSalesDocumentFcts_LC.CheckFNPrepayment(SalesHeader);
    end;
}

