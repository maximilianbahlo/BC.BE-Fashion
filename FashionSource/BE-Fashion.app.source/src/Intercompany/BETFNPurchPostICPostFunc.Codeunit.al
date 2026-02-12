/// <summary>
/// [intercompany]
/// Modules: 
/// </summary>
/// <summary>
/// Codeunit contains functions that are called from: - codeunit 90 "Purch-Post" 
/// Module: [intercompany]
/// </summary>
codeunit 5079226 "BET FN Purch Post IC Post Func"
{
    Access = Public;
    Permissions = tabledata "BET FN Intercompany Setup" = r,
                      tabledata "Purchase Line" = r,
                      tabledata "Warehouse Receipt Header" = r;

    /// <summary>
    /// IC Rücksendung für Einkaufsreklamation erstellen.
    /// </summary>
    /// <param name="PurchHeader"></param>
    /// <param name="ReturnShptHeader"></param>
    procedure CreateICReturnShipmentForReturnOrder(var PurchHeader: Record "Purchase Header"; var ReturnShptHeader: Record "Return Shipment Header")
    var
        ICSetup: Record "BET FN Intercompany Setup";
        ICPostingMgt_LC: Codeunit "BET FN Intercompany Post Mgt";
    begin
        if not ICSetup.Get() then
            exit;

        if not ICSetup."Use Fashion IC" then
            exit;

        if (PurchHeader."Document Type" = PurchHeader."Document Type"::"Return Order") then
            if PurchHeader.Ship then
                ICPostingMgt_LC.CreateReturnShpmtTrans(ReturnShptHeader);
    end;

    /// <summary>
    /// Cronus-Standard deaktivieren wenn Fashion IC genutzt wird.
    /// </summary>
    /// <param name="PurchaseHeader_PT"></param>
    /// <param name="ModifyHeader_PT"></param>
    /// <param name="IsHandled_P">true</param>
#pragma warning disable AA0150
    procedure DeactivateSendICDocument(var PurchaseHeader_PT: Record "Purchase Header"; var ModifyHeader_PT: Boolean; var IsHandled_P: Boolean)
#pragma warning restore AA0150
    var
        ICSetup_LT: Record "BET FN Intercompany Setup";
    begin
        if ICSetup_LT.Get() then
            IsHandled_P := ICSetup_LT."Use Fashion IC"
        else
            IsHandled_P := false;
    end;

    /// <summary>
    /// Cronus-Standard deaktivieren wenn Fashion IC genutzt wird
    /// </summary>
    /// <param name="PurchaseHeader_PT"></param>
    /// <param name="IsHandled_P">true</param>
    procedure DeactivateUpdateHandledICInboxTransaction(var PurchaseHeader_PT: Record "Purchase Header"; var IsHandled_P: Boolean)
    var
        ICSetup_LT: Record "BET FN Intercompany Setup";
    begin
        if ICSetup_LT.Get() then
            IsHandled_P := ICSetup_LT."Use Fashion IC"
        else
            IsHandled_P := false;
    end;

    /// <summary>
    /// IC-Prüfungen vor Buchung.
    /// </summary>
    /// <param name="PurchaseHeader_PT"></param>
    /// <param name="WarehouseReceiptHeader_PT">true</param>
    procedure CheckICPartnerCode(var PurchaseHeader_PT: Record "Purchase Header"; WarehouseReceiptHeader_PT: Record "Warehouse Receipt Header")
    var
        ICSetup: Record "BET FN Intercompany Setup";
        BETFNICDropShippingMgt: Codeunit "BET FN IC Drop Shipping Mgt.";
    begin
        if not ICSetup.Get() then
            exit;

        if not ICSetup."Use Fashion IC" then
            exit;

        if BETFNICDropShippingMgt.IsFNICDropShipping(PurchaseHeader_PT."Location Code") then
            exit;

        if (PurchaseHeader_PT."Buy-from IC Partner Code" <> '') and (PurchaseHeader_PT."Document Type" = PurchaseHeader_PT."Document Type"::Order) then
            if WarehouseReceiptHeader_PT.IsEmpty() then
                PurchaseHeader_PT.TestField(PurchaseHeader_PT."Buy-from IC Partner Code", '')
            else
                WarehouseReceiptHeader_PT.TestField("BET FN Crtd Frm ICInbx Transac");
    end;

    /// <summary>
    /// IC-Prüfungen vor Freigabe.
    /// </summary>
    /// <param name="PurchHeader_PT"></param>
    procedure CheckICDocument(PurchHeader_PT: Record "Purchase Header")
    var
        ICSetup_LT: Record "BET FN Intercompany Setup";
        PurchLine_LT: Record "Purchase Line";
        OnlyDocumentTypesCanBeTransferredIcErr: Label 'Only document types %1 or %2 can be transferred intercompany.', Comment = '%1 %2';
        OnlyItemsCanBeTransferredIcErr: Label 'Only items can be transferred intercompany.';
    begin
        if not ICSetup_LT.Get() then
            exit;

        if not ICSetup_LT."Use Fashion IC" then
            exit;

        if PurchHeader_PT."Buy-from IC Partner Code" = '' then
            exit;

        if (PurchHeader_PT."Pay-to IC Partner Code" = '') or PurchHeader_PT."BET FN Crtd Frm ICInbx Transac" then
            exit;

        if not (PurchHeader_PT."Document Type" in [PurchHeader_PT."Document Type"::Order, PurchHeader_PT."Document Type"::"Return Order"]) then
            Error(OnlyDocumentTypesCanBeTransferredIcErr, Format(PurchHeader_PT."Document Type"::Order), Format(PurchHeader_PT."Document Type"::"Return Order"));

        PurchLine_LT.Reset();
        PurchLine_LT.SetCurrentKey("Document No.", "Line No.", "Document Type");
        PurchLine_LT.SetRange("Document Type", PurchHeader_PT."Document Type");
        PurchLine_LT.SetRange("Document No.", PurchHeader_PT."No.");
        PurchLine_LT.SetFilter(Type, '<>%1', PurchLine_LT.Type::Item);
        if not PurchLine_LT.IsEmpty() then
            Error(OnlyItemsCanBeTransferredIcErr);
    end;
}
