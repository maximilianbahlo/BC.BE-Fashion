/// <summary>
/// Codeunit contains event subscribers for codeunit 415 "Release Purchase Document".
/// Modules: [cronus-object-functions] [component-providing] [intercompany] [edi] [item-distribution-purchase] [purch-freight-cost]
/// </summary>

codeunit 5407843 "BET FN C415ReleasePurchDocEH"
{
    Access = Public;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Release Purchase Document", OnBeforeReleasePurchaseDoc, '', false, false)]
    local procedure ReleasePurchaseDocument_OnBeforeReleasePurchaseDoc(var PurchaseHeader: Record "Purchase Header"; PreviewMode: Boolean)
    var
        ICPostingMgt_LC: Codeunit "BET FN Intercompany Post Mgt";
        ProductionMgt_LC: Codeunit "BET FN Purchase Component Mgt";
        PurchPostICPostingFunct_LC: Codeunit "BET FN Purch Post IC Post Func";
        BETFNReleasePurchDocFuncs: Codeunit "BET FN Release Purch Doc Funcs";
    begin
        OnBeforeOnBeforeReleasePurchaseDoc(PurchaseHeader, PreviewMode);

        // [component-providing] Berechnung Kosten Einkaufskomponenten.
        ProductionMgt_LC.UpdatePurchHeaderComponentCost(PurchaseHeader, true);

        // [intercompany] Prüfung auf Auftragsart.
        ICPostingMgt_LC.CheckPurchHeaderOrderType(PurchaseHeader);

        // [intercompany] Prüfungen.
        PurchPostICPostingFunct_LC.CheckICDocument(PurchaseHeader);

        BETFNReleasePurchDocFuncs.CheckDirectUnitCostExists_FN(PurchaseHeader);

        OnBeforeOnAfterReleasePurchaseDoc(PurchaseHeader, PreviewMode);
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Release Purchase Document", OnAfterReleasePurchaseDoc, '', false, false)]
    local procedure ReleasePurchaseDocument_OnAfterReleasePurchaseDoc(var PurchaseHeader: Record "Purchase Header"; PreviewMode: Boolean; var LinesWereModified: Boolean)
    var
        EdiExportMgt_LC: Codeunit "BET FN EDI Export Mgt";
        BETFNPurchaseLineFunctions: Codeunit "BET FN Purchase Line Functions";
        PurchaseDocDiffMgt: Codeunit "BET FN Purchase Doc. Diff. Mgt";
        ReleasePurchDocumentFcts_LC: Codeunit "BET FN Release Purch Doc Funcs";
    begin
        OnAfterOnBeforeReleasePurchaseDoc(PurchaseHeader, PreviewMode, LinesWereModified);

        // [purchase-document-difference] Include automatic balancing lines in posting preview.
        PurchaseDocDiffMgt.ApplyAutomaticDifference(PurchaseHeader, LinesWereModified);

        if not PreviewMode then begin
            // [edi] Als EDI senden.
            EdiExportMgt_LC.SendPurchHeaderAsEDI(PurchaseHeader);

            // [cronus-object-functions] Fill original quantity before release.
            BETFNPurchaseLineFunctions.FillOriginalQuantityOnRelease(PurchaseHeader, LinesWereModified);
        end;

        // [cronus-object-functions] Status auf Purchase Lines setzen.
        ReleasePurchDocumentFcts_LC.SetStatusOnPurchLinesOnRelease_FN(PurchaseHeader, LinesWereModified);

        OnAfterOnAfterReleasePurchaseDoc(PurchaseHeader, PreviewMode, LinesWereModified);
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Release Purchase Document", OnAfterReopenPurchaseDoc, '', false, false)]
    local procedure ReleasePurchaseDocument_OnAfterReopenPurchaseDoc(var PurchaseHeader: Record "Purchase Header")
    var
        PurchaseDocDiffMgt: Codeunit "BET FN Purchase Doc. Diff. Mgt";
        ReleasePurchDocumentFcts_LC: Codeunit "BET FN Release Purch Doc Funcs";
        BETFNDocTotalCheckMgt: Codeunit "BET FN Doc. Total Check Mgt";
    begin
        // [purchase-document-difference] Remove only generated difference lines before the document is edited again.
        PurchaseDocDiffMgt.RemoveGeneratedDifferenceLines(PurchaseHeader);

        // [cronus-object-functions] Status auf Purchase Lines setzen.
        ReleasePurchDocumentFcts_LC.SetStatusOnPurchLinesOnReopen_FN(PurchaseHeader);

        BETFNDocTotalCheckMgt.ClearDocTotalDifferences(PurchaseHeader);
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Release Purchase Document", OnCodeOnAfterCheck, '', false, false)]
    local procedure ReleasePurchaseDocument_OnCodeOnAfterCheck(PurchaseHeader: Record "Purchase Header")
    var
        ConsignmentMgt_LC: Codeunit "BET FN Consignment Mgt";
        PurchFreightChargeMgt_LC: Codeunit "BET FN Purch Freight Chrg Mgt";
    begin
        // [purch-freight-cost] Frachkostenzeile hinzufügen nach Betrag für EK-Rechnung.
        PurchFreightChargeMgt_LC.CreateFreightChargeLine_FN(PurchaseHeader, PurchaseHeader."BET FN Freight Charge", 2);

        // [consignment] In EK-RG / EK-GS Beleg darf es keine Zeilen mit [consignment] Artikeln geben, welche nicht über "Lieferzeilen holen" "Rücklieferzeilen holen" übernommen wurden
        ConsignmentMgt_LC.CheckPurchInvoiceCrMemoConsignmentLines(PurchaseHeader);

        // [consignment] Zur Sicherheit --> Prüfung, dass für Konsi Artikel die Buchungsgruppen im Beleg gleich zum Artikel --> gleich zur Vorgabe in der Artikelkategorie sind
        ConsignmentMgt_LC.CheckPurchLineConsignementDiffPostingGroups(PurchaseHeader, true);
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Release Purchase Document", OnAfterManualReleasePurchaseDoc, '', false, false)]
    local procedure ReleasePurchaseDocument_OnAfterManualReleasePurchaseDoc(var PurchaseHeader: Record "Purchase Header"; PreviewMode: Boolean)
    var
        BETFNICDSFNICMgt: Codeunit "BET FN ICDS FN IC Mgt.";
        ICPostingMgt_LC: Codeunit "BET FN Intercompany Post Mgt";
    begin
        if not PreviewMode then begin
            // [intercompany] Einkaufsbestellung per IC senden bei Freigabe.
            ICPostingMgt_LC.SendICPurchOrder(PurchaseHeader, false);

            // [ic-drop-shipping]
            BETFNICDSFNICMgt.SendICPurchaseReturnOrder(PurchaseHeader, false);
        end;
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Release Purchase Document", OnBeforeManualReopenPurchaseDoc, '', false, false)]
    local procedure ReleasePurchaseDocument_OnBeforeManualReopenPurchaseDoc(var PurchaseHeader: Record "Purchase Header"; PreviewMode: Boolean)
    var
        BETFNICDSPurchaseMgt: Codeunit "BET FN ICDS Purchase Mgt.";
        ItemDistributionMgt_LC: Codeunit "BET FN Item Distribution Mgt";
    begin
        // [item-distribution-purchase] Prüfen, ob Einkaufsverteiler existiert.
        ItemDistributionMgt_LC.CheckOpenItemDistribution(PurchaseHeader);

        // [ic-drop-shipping] Changes should only be possible in source sales order
        if not PreviewMode then
            BETFNICDSPurchaseMgt.CheckAllowPurchaseManualReOpen(PurchaseHeader);
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Release Purchase Document", OnCodeOnBeforeModifyHeader, '', false, false)]
    local procedure ReleasePurchaseDocument_OnCodeOnBeforeModifyHeader(var PurchaseHeader: Record "Purchase Header")
    var
        BETFNDocTotalCheckMgt: Codeunit "BET FN Doc. Total Check Mgt";
    begin
        BETFNDocTotalCheckMgt.CalcDocTotalDifferences(PurchaseHeader);
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Release Purchase Document", OnCodeOnAfterPurchLineSetFilters, '', false, false)]
    local procedure ReleasePurchaseDocument_OnCodeOnAfterPurchLineSetFilters(PurchaseHeader: Record "Purchase Header"; var PurchaseLine: Record "Purchase Line"; var IsHandled: Boolean)
    var
        BETFNICDSPurchaseMgt: Codeunit "BET FN ICDS Purchase Mgt.";
    begin
        BETFNICDSPurchaseMgt.CheckAllowRelease(PurchaseHeader, PurchaseLine, IsHandled);
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Release Purchase Document", OnBeforeCalcInvDiscount, '', false, false)]
    local procedure ReleasePurchaseDocument_OnBeforeCalcInvDiscount(var PurchaseHeader: Record "Purchase Header"; var IsHandled: Boolean)
    var
        BETFNICDSPurchaseMgt: Codeunit "BET FN ICDS Purchase Mgt.";
    begin
        BETFNICDSPurchaseMgt.CheckCalcPurchDisc(PurchaseHeader, IsHandled);
    end;

    [IntegrationEvent(false, false)]
    local procedure OnBeforeOnBeforeReleasePurchaseDoc(var PurchaseHeader: Record "Purchase Header"; PreviewMode: Boolean)
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnBeforeOnAfterReleasePurchaseDoc(var PurchaseHeader: Record "Purchase Header"; PreviewMode: Boolean)
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnAfterOnBeforeReleasePurchaseDoc(var PurchaseHeader: Record "Purchase Header"; PreviewMode: Boolean; var LinesWereModified: Boolean)
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnAfterOnAfterReleasePurchaseDoc(var PurchaseHeader: Record "Purchase Header"; PreviewMode: Boolean; var LinesWereModified: Boolean)
    begin
    end;
}

