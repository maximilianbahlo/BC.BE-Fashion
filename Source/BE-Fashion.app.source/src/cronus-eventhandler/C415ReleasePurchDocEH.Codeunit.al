codeunit 5407843 C_415_ReleasePurchDoc_EH
{
    // beterna MTH 12.03.18 Provisionsfunktionen
    // beterna MTH 25.07.18 KBS


    trigger OnRun()
    begin
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Release Purchase Document", 'OnBeforeReleasePurchaseDoc', '', false, false)]
    local procedure OnBeforeReleasePurchaseDoc_FN(var PurchaseHeader: Record "Purchase Header"; PreviewMode: Boolean)
    var
        ProductionMgt_LC: Codeunit "Purchase Component Mgt.";
        ICPostingMgt_LC: Codeunit "IC Posting Mgt.";
        ReleasePurchDocumentFcts_LC: Codeunit "Release Purch. Document Fcts.";
    begin
        // Berechnung Kosten Einkaufskomponenten
        ProductionMgt_LC.UpdatePurchHeaderComponentCost(PurchaseHeader, true); // beterna MTH 25.07.18

        // IC: Prüfung auf Auftragsart
        ICPostingMgt_LC.CheckPurchHeaderOrderType(PurchaseHeader);

        // IC - Prüfungen
        ReleasePurchDocumentFcts_LC.CheckICDoc_FN(PurchaseHeader);
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Release Purchase Document", 'OnAfterReleasePurchaseDoc', '', false, false)]
    local procedure OnAfterReleasePurchaseDoc_FN(var PurchaseHeader: Record "Purchase Header"; PreviewMode: Boolean; LinesWereModified: Boolean)
    var
        CommissionMgt_LC: Codeunit "Commission Mgt.";
        ReleasePurchDocumentFcts_LC: Codeunit "Release Purch. Document Fcts.";
    begin
        if not PreviewMode then begin
            // Berechnung Provision
            CommissionMgt_LC.CalculatePurchaseCommissionLines(PurchaseHeader); // beterna MTH 12.03.18

            // Als EDI senden
            ReleasePurchDocumentFcts_LC.SendAsEDI(PurchaseHeader);
        end;

        // Status auf Purchase Lines setzen
        ReleasePurchDocumentFcts_LC.SetStatusOnPurchLinesOnRelease_FN(PurchaseHeader, LinesWereModified);
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Release Purchase Document", 'OnAfterReopenPurchaseDoc', '', false, false)]
    local procedure OnAfterReopenPurchaseDoc_FN(var PurchaseHeader: Record "Purchase Header")
    var
        CommissionMgt_LC: Codeunit "Commission Mgt.";
        ReleasePurchDocumentFcts_LC: Codeunit "Release Purch. Document Fcts.";
    begin
        // Berechnung Provision
        CommissionMgt_LC.ResetPurchCommissionLines(PurchaseHeader); // beterna MTH 12.03.18

        // Status auf Purchase Lines setzen
        ReleasePurchDocumentFcts_LC.SetStatusOnPurchLinesOnReopen_FN(PurchaseHeader);
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Release Purchase Document", 'OnCodeOnAfterCheck', '', false, false)]
    local procedure OnCodeOnAfterCheck_FN(PurchaseHeader: Record "Purchase Header"; var PurchaseLine: Record "Purchase Line"; var LinesWereModified: Boolean)
    var
        ConsignmentMgt_LC: Codeunit "Consignment Mgt.";
        ReleasePurchDocumentFcts_LC: Codeunit "Release Purch. Document Fcts.";
    begin
        // beterna SKe 17.06.2019
        // Frachkostenzeile hinzufügen nach Betrag
        ReleasePurchDocumentFcts_LC.CreateFreightChargeLine_FN(PurchaseHeader, PurchaseHeader."Freight Charge", 2); // FK BEDAV CZ 24.02.16

        // KONSI: In EK-RG / EK-GS Beleg darf es keine Zeilen mit KONSI Artikeln geben, welche nicht über "Lieferzeilen holen" "Rücklieferzeilen holen" übernommen wurden
        ConsignmentMgt_LC.CheckPurchInvoiceCrMemoConsignmentLines(PurchaseHeader); // BEDAV CZ 12.02.16

        // KONSI: Zur Sicherheit --> Prüfung, dass für Konsi Artikel die Buchungsgruppen im Beleg gleich zum Artikel --> gleich zur Vorgabe in der Artikelkategorie sind
        ConsignmentMgt_LC.CheckPurchLineConsignementDiffPostingGroups(PurchaseHeader, true); // BEDAV CZ 12.02.16
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Release Purchase Document", 'OnCodeOnBeforeModifyHeader', '', false, false)]
    local procedure OnCodeOnBeforeModifyHeader_FN(var PurchaseHeader: Record "Purchase Header"; var PurchaseLine: Record "Purchase Line"; PreviewMode: Boolean; var LinesWereModified: Boolean)
    var
        ReleasePurchDocumentFcts_LC: Codeunit "Release Purch. Document Fcts.";
    begin
        // beterna SKe 17.06.2019
        // Rechnungsbetrag Differenz berechnen und EDI IN INVOIC aktualisieren
        ReleasePurchDocumentFcts_LC.UpdateInvoiceDifference(PurchaseHeader);
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Release Purchase Document", 'OnAfterManualReleasePurchaseDoc', '', false, false)]
    local procedure OnAfterManualReleasePurchaseDoc_FN(var PurchaseHeader: Record "Purchase Header"; PreviewMode: Boolean)
    var
        ICPostingMgt_LC: Codeunit "IC Posting Mgt.";
    begin
        // beterna SKe 01.07.2019
        if not PreviewMode then
            // IC: Einkaufsbestellung per IC senden bei Freigabe
            ICPostingMgt_LC.SendICPurchOrder(PurchaseHeader, false);
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Release Purchase Document", 'OnBeforeManualReopenPurchaseDoc', '', false, false)]
    local procedure OnBeforeManualReopenPurchaseDoc_FN(var PurchaseHeader: Record "Purchase Header"; PreviewMode: Boolean)
    var
        ReleasePurchDocumentFcts_LC: Codeunit "Release Purch. Document Fcts.";
    begin
        // beterna SKe 03.07.2019
        // Prüfen, ob Einkaufsverteiler existiert
        ReleasePurchDocumentFcts_LC.CheckOpenItemDistribution_FN(PurchaseHeader);
    end;
}

