/// <summary>
/// Codeunit contains event subscribers for codeunit 415 "Release Purchase Document".
/// Modules: [cronus-object-functions] [component-providing] [intercompany] [commission] [edi] [item-distribution-purchase] [purch-freight-cost]
/// </summary>

codeunit 5407843 C_415_ReleasePurchDoc_EH
{
    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Release Purchase Document", 'OnBeforeReleasePurchaseDoc', '', false, false)]
    local procedure OnBeforeReleasePurchaseDoc_FN(var PurchaseHeader: Record "Purchase Header"; PreviewMode: Boolean)
    var
        ProductionMgt_LC: Codeunit "Purchase Component Mgt.";
        ICPostingMgt_LC: Codeunit "IC Posting Mgt.";
        PurchPostICPostingFunct_LC: Codeunit "Purch.-Post IC Posting Funct.";
    begin
        // [component-providing] Berechnung Kosten Einkaufskomponenten.
        ProductionMgt_LC.UpdatePurchHeaderComponentCost(PurchaseHeader, true);

        // [intercompany] Prüfung auf Auftragsart.
        ICPostingMgt_LC.CheckPurchHeaderOrderType(PurchaseHeader);

        // [intercompany] Prüfungen.
        PurchPostICPostingFunct_LC.CheckICDocument(PurchaseHeader);
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Release Purchase Document", 'OnAfterReleasePurchaseDoc', '', false, false)]
    local procedure OnAfterReleasePurchaseDoc_FN(var PurchaseHeader: Record "Purchase Header"; PreviewMode: Boolean; LinesWereModified: Boolean)
    var
        CommissionMgt_LC: Codeunit "Commission Mgt.";
        ReleasePurchDocumentFcts_LC: Codeunit "Release Purch. Document Fcts.";
        EdiExportMgt_LC: Codeunit "Edi Export Mgt.";
    begin
        if not PreviewMode then begin
            // [commission] Berechnung Provision.
            CommissionMgt_LC.CalculatePurchaseCommissionLines(PurchaseHeader);

            // [edi] Als EDI senden.
            EdiExportMgt_LC.SendPurchHeaderAsEDI(PurchaseHeader);
        end;

        // [cronus-object-functions] Status auf Purchase Lines setzen.
        ReleasePurchDocumentFcts_LC.SetStatusOnPurchLinesOnRelease_FN(PurchaseHeader, LinesWereModified);
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Release Purchase Document", 'OnAfterReopenPurchaseDoc', '', false, false)]
    local procedure OnAfterReopenPurchaseDoc_FN(var PurchaseHeader: Record "Purchase Header")
    var
        CommissionMgt_LC: Codeunit "Commission Mgt.";
        ReleasePurchDocumentFcts_LC: Codeunit "Release Purch. Document Fcts.";
    begin
        // [commission] Berechnung Provision.
        CommissionMgt_LC.ResetPurchCommissionLines(PurchaseHeader);

        // [cronus-object-functions] Status auf Purchase Lines setzen.
        ReleasePurchDocumentFcts_LC.SetStatusOnPurchLinesOnReopen_FN(PurchaseHeader);
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Release Purchase Document", 'OnCodeOnAfterCheck', '', false, false)]
    local procedure OnCodeOnAfterCheck_FN(PurchaseHeader: Record "Purchase Header"; var PurchaseLine: Record "Purchase Line"; var LinesWereModified: Boolean)
    var
        ConsignmentMgt_LC: Codeunit "Consignment Mgt.";
        ReleasePurchDocumentFcts_LC: Codeunit "Release Purch. Document Fcts.";
        PurchFreightChargeMgt_LC: Codeunit "Purch. Freight Charge Mgt.";
    begin
        // [purch-freight-cost] Frachkostenzeile hinzufügen nach Betrag für EK-Rechnung.
        PurchFreightChargeMgt_LC.CreateFreightChargeLine_FN(PurchaseHeader, PurchaseHeader."Freight Charge", 2);

        // [consignment] In EK-RG / EK-GS Beleg darf es keine Zeilen mit KONSI Artikeln geben, welche nicht über "Lieferzeilen holen" "Rücklieferzeilen holen" übernommen wurden
        ConsignmentMgt_LC.CheckPurchInvoiceCrMemoConsignmentLines(PurchaseHeader);

        // [consignment] Zur Sicherheit --> Prüfung, dass für Konsi Artikel die Buchungsgruppen im Beleg gleich zum Artikel --> gleich zur Vorgabe in der Artikelkategorie sind
        ConsignmentMgt_LC.CheckPurchLineConsignementDiffPostingGroups(PurchaseHeader, true);
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Release Purchase Document", 'OnCodeOnBeforeModifyHeader', '', false, false)]
    local procedure OnCodeOnBeforeModifyHeader_FN(var PurchaseHeader: Record "Purchase Header"; var PurchaseLine: Record "Purchase Line"; PreviewMode: Boolean; var LinesWereModified: Boolean)
    var
        OUTINVOICMgt_LC: Codeunit "OUT INVOIC Mgt.";
    begin
        // [edi] Rechnungsbetrag Differenz berechnen und EDI IN INVOIC aktualisieren.
        OUTINVOICMgt_LC.UpdateInvoiceDifference(PurchaseHeader);
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Release Purchase Document", 'OnAfterManualReleasePurchaseDoc', '', false, false)]
    local procedure OnAfterManualReleasePurchaseDoc_FN(var PurchaseHeader: Record "Purchase Header"; PreviewMode: Boolean)
    var
        ICPostingMgt_LC: Codeunit "IC Posting Mgt.";
    begin
        if not PreviewMode then
            // [intercompany] Einkaufsbestellung per IC senden bei Freigabe.
            ICPostingMgt_LC.SendICPurchOrder(PurchaseHeader, false);
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Release Purchase Document", 'OnBeforeManualReopenPurchaseDoc', '', false, false)]
    local procedure OnBeforeManualReopenPurchaseDoc_FN(var PurchaseHeader: Record "Purchase Header"; PreviewMode: Boolean)
    var
        ItemDistributionMgt_LC: Codeunit "Item Distribution Mgt.";
    begin
        // [item-distribution-purchase] Prüfen, ob Einkaufsverteiler existiert.
        ItemDistributionMgt_LC.CheckOpenItemDistribution(PurchaseHeader);
    end;
}

