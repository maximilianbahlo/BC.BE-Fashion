codeunit 5407887 C_6620_CopyDocumentMgt_EH
{
    // beterna CLI 18.07.19 Objekt angelegt, Code-Isolierung: FN-Code aus COD6620 ausgelagert
    // beterna CLI 22.07.19 FN-Code aus COD6620 ausgelagert
    // beterna CLI 23.07.19 FN-Code aus COD6620 ausgelagert
    // beterna CLI 09.08.19 Subscriber auf Event aus zukünftigem Release angepasst
    // beterna CLI 13.08.19 Parameter an Event angepasst
    // beterna CLI 13.09.2019 Parameter für EventFunctions nach Upgrade auf BC140CU3 angepasst


    trigger OnRun()
    begin
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Copy Document Mgt.", 'OnAfterInitSalesLineFields', '', false, false)]
    local procedure OnAfterInitSalesLineFields_FN(var SalesLine: Record "Sales Line")
    var
        CopyDocumentMgtFunctions_LC: Codeunit "Copy Document Mgt. Functions";
    begin
        // beterna CLI 18.07.19
        CopyDocumentMgtFunctions_LC.OnAfterInitSalesLineFields_FN(SalesLine);
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Copy Document Mgt.", 'OnAfterSetDefaultValuesToSalesLine', '', false, false)]
    local procedure OnAfterSetDefaultValuesToSalesLine_FN(var ToSalesLine: Record "Sales Line")
    var
        CopyDocumentMgtFunctions_LC: Codeunit "Copy Document Mgt. Functions";
    begin
        // beterna CLI 18.07.19
        CopyDocumentMgtFunctions_LC.ClearSalesLineFashionFields_FN(ToSalesLine);
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Copy Document Mgt.", 'OnAfterSetDefaultValuesToPurchLine', '', false, false)]
    local procedure OnAfterSetDefaultValuesToPurchLine_FN(var ToPurchaseLine: Record "Purchase Line")
    var
        CopyDocumentMgtFunctions_LC: Codeunit "Copy Document Mgt. Functions";
    begin
        // beterna CLI 18.07.19
        CopyDocumentMgtFunctions_LC.ClearPurchLineFashionFields_FN(ToPurchaseLine);
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Copy Document Mgt.", 'OnBeforeCopySalesInvLinesToBuffer', '', false, false)]
    local procedure OnBeforeCopySalesInvLinesToBuffer_FN(var FromSalesLine: Record "Sales Line"; var FromSalesInvLine: Record "Sales Invoice Line")
    var
        CopyDocumentMgtFunctions_LC: Codeunit "Copy Document Mgt. Functions";
    begin
        // beterna CLI 18.07.19
        CopyDocumentMgtFunctions_LC.OnBeforeCopySalesInvLinesToBuffer_FN(FromSalesLine, FromSalesInvLine);
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Copy Document Mgt.", 'OnBeforeCopySalesShptLinesToBuffer', '', false, false)]
    local procedure OnBeforeCopySalesShptLinesToBuffer_FN(var FromSalesLine: Record "Sales Line"; var FromSalesShptLine: Record "Sales Shipment Line"; var ToSalesHeader: Record "Sales Header")
    var
        CopyDocumentMgtFunctions_LC: Codeunit "Copy Document Mgt. Functions";
    begin
        // beterna CLI 18.07.19
        CopyDocumentMgtFunctions_LC.OnBeforeCopySalesShptLinesToBuffer_FN(FromSalesLine, FromSalesShptLine);
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Copy Document Mgt.", 'OnAfterUpdateSalesLine', '', false, false)]
    local procedure OnAfterUpdateSalesLine_FN(var ToSalesHeader: Record "Sales Header"; var ToSalesLine: Record "Sales Line"; var FromSalesHeader: Record "Sales Header"; var FromSalesLine: Record "Sales Line"; var CopyThisLine: Boolean; RecalculateAmount: Boolean; FromSalesDocType: Option; var CopyPostedDeferral: Boolean)
    var
        CopyDocumentMgtFunctions_LC: Codeunit "Copy Document Mgt. Functions";
    begin
        // beterna CLI 22.07.19
        CopyDocumentMgtFunctions_LC.OnUpdateSalesLineOnAfterSetDefaultValuesToSalesLine_FN(ToSalesLine, FromSalesLine, FromSalesDocType);
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Copy Document Mgt.", 'OnCopySalesDocUpdateHeaderOnBeforeUpdateCustLedgerEntry', '', false, false)]
    local procedure OnCopySalesDocUpdateHeaderOnBeforeUpdateCustLedgerEntry_FN(var ToSalesHeader: Record "Sales Header"; FromDocType: Option; FromDocNo: Code[20])
    var
        CopyDocumentMgtFunctions_LC: Codeunit "Copy Document Mgt. Functions";
    begin
        // beterna CLI 09.08.19
        CopyDocumentMgtFunctions_LC.OnAfterCopyFieldsFromOldSalesHeaderOnBeforeUpdateCustLedgerEntry_FN(ToSalesHeader, FromDocNo, FromDocType);
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Copy Document Mgt.", 'OnCopyPurchDocUpdateHeaderOnBeforeUpdateVendLedgerEntry', '', false, false)]
    local procedure OnCopyPurchDocUpdateHeaderOnBeforeUpdateVendLedgerEntry_FN(var ToPurchaseHeader: Record "Purchase Header"; FromDocType: Option; FromDocNo: Code[20])
    var
        CopyDocumentMgtFunctions_LC: Codeunit "Copy Document Mgt. Functions";
    begin
        // beterna CLI 09.08.19
        CopyDocumentMgtFunctions_LC.OnAfterCopyFieldsFromOldPurchHeaderOnBeforeUpdateCustLedgerEntry_FN(ToPurchaseHeader);
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Copy Document Mgt.", 'OnAfterUpdatePurchLine', '', false, false)]
    local procedure OnAfterCopyPurchLines_FN(var ToPurchHeader: Record "Purchase Header"; var ToPurchLine: Record "Purchase Line"; var FromPurchHeader: Record "Purchase Header"; var FromPurchLine: Record "Purchase Line"; var CopyThisLine: Boolean; RecalculateAmount: Boolean; FromPurchDocType: Option; var CopyPostedDeferral: Boolean)
    var
        CopyDocumentMgtFunctions_LC: Codeunit "Copy Document Mgt. Functions";
    begin
        // beterna CLI 22.07.19
        CopyDocumentMgtFunctions_LC.OnAfterCopyPurchLines_FN(FromPurchLine, ToPurchLine);
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Copy Document Mgt.", 'OnAfterRecalculateSalesLine', '', false, false)]
    local procedure OnAfterRecalculateSalesLine_FN(var ToSalesHeader: Record "Sales Header"; var ToSalesLine: Record "Sales Line"; var FromSalesHeader: Record "Sales Header"; var FromSalesLine: Record "Sales Line"; var CopyThisLine: Boolean)
    var
        CopyDocumentMgtFunctions_LC: Codeunit "Copy Document Mgt. Functions";
    begin
        // beterna CLI 22.07.19
        CopyDocumentMgtFunctions_LC.OnAfterRecalculateSalesLine_FN(ToSalesLine);
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Copy Document Mgt.", 'OnAfterRecalculatePurchLine', '', false, false)]
    local procedure OnAfterRecalculatePurchLine_FN(var PurchaseLine: Record "Purchase Line")
    var
        CopyDocumentMgtFunctions_LC: Codeunit "Copy Document Mgt. Functions";
    begin
        // beterna CLI 09.08.19
        CopyDocumentMgtFunctions_LC.OnAfterRecalculatePurchLine_FN(PurchaseLine);
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Copy Document Mgt.", 'OnAfterCopySalesLineFromSalesShptLineBuffer', '', false, false)]
    local procedure OnAfterCopySalesLineFromSalesShptLineBuffer_FN(var ToSalesLine: Record "Sales Line"; FromSalesShipmentLine: Record "Sales Shipment Line"; IncludeHeader: Boolean; RecalculateLines: Boolean; var TempDocSalesLine: Record "Sales Line" temporary; ToSalesHeader: Record "Sales Header"; FromSalesLineBuf: Record "Sales Line")
    var
        CopyDocumentMgtFunctions_LC: Codeunit "Copy Document Mgt. Functions";
    begin
        // beterna CLI 22.07.19
        CopyDocumentMgtFunctions_LC.OnCopySalesShptLinesToBuffer_FN(FromSalesShipmentLine, ToSalesLine, RecalculateLines);
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Copy Document Mgt.", 'OnAfterCopySalesLineFromSalesLineBuffer', '', false, false)]
    local procedure OnAfterCopySalesLineFromSalesLineBuffer_FN(var ToSalesLine: Record "Sales Line"; FromSalesInvLine: Record "Sales Invoice Line"; IncludeHeader: Boolean; RecalculateLines: Boolean; var TempDocSalesLine: Record "Sales Line" temporary; ToSalesHeader: Record "Sales Header"; FromSalesLineBuf: Record "Sales Line")
    var
        CopyDocumentMgtFunctions_LC: Codeunit "Copy Document Mgt. Functions";
    begin
        // beterna CLI 22.07.19
        CopyDocumentMgtFunctions_LC.OnAfterCopySalesLineFromSalesLineBuffer_FN(ToSalesLine, FromSalesInvLine, RecalculateLines, ToSalesHeader, FromSalesLineBuf);
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Copy Document Mgt.", 'OnAfterCopySalesLineFromSalesCrMemoLineBuffer', '', false, false)]
    local procedure OnAfterCopySalesLineFromSalesCrMemoLineBuffer_FN(var ToSalesLine: Record "Sales Line"; FromSalesCrMemoLine: Record "Sales Cr.Memo Line"; IncludeHeader: Boolean; RecalculateLines: Boolean; var TempDocSalesLine: Record "Sales Line" temporary; ToSalesHeader: Record "Sales Header"; FromSalesLineBuf: Record "Sales Line")
    var
        CopyDocumentMgtFunctions_LC: Codeunit "Copy Document Mgt. Functions";
    begin
        // beterna CLI 22.07.19
        CopyDocumentMgtFunctions_LC.OnAfterCopySalesLineFromSalesCrMemoLineBuffer_FN(ToSalesLine, FromSalesCrMemoLine, RecalculateLines, ToSalesHeader, FromSalesLineBuf);
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Copy Document Mgt.", 'OnAfterCopySalesLineFromReturnRcptLineBuffer', '', false, false)]
    local procedure OnAfterCopySalesLineFromReturnRcptLineBuffer_FN(var ToSalesLine: Record "Sales Line"; FromReturnReceiptLine: Record "Return Receipt Line"; IncludeHeader: Boolean; RecalculateLines: Boolean; var TempDocSalesLine: Record "Sales Line" temporary; ToSalesHeader: Record "Sales Header"; FromSalesLineBuf: Record "Sales Line"; CopyItemTrkg: Boolean)
    var
        CopyDocumentMgtFunctions_LC: Codeunit "Copy Document Mgt. Functions";
    begin
        // beterna CLI 23.07.19
        // beterna CLI 13.08.19...
        // CopyDocumentMgtFunctions_LC.OnAfterCopySalesLineFromReturnRcptLineBuffer_FN(ToSalesLine,FromReturnReceiptLine,RecalculateLines,ToSalesHeader,CopyItemTrkg);
        CopyDocumentMgtFunctions_LC.OnAfterCopySalesLineFromReturnRcptLineBuffer_FN(ToSalesLine, FromReturnReceiptLine, RecalculateLines, ToSalesHeader, CopyItemTrkg);
        // ...beterna CLI 13.08.19
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Copy Document Mgt.", 'OnAfterCopyPurchLineFromPurchRcptLineBuffer', '', false, false)]
    local procedure OnAfterCopyPurchLineFromPurchRcptLineBuffer_FN(var ToPurchaseLine: Record "Purchase Line"; FromPurchRcptLine: Record "Purch. Rcpt. Line"; IncludeHeader: Boolean; RecalculateLines: Boolean; var TempDocPurchLine: Record "Purchase Line" temporary; ToPurchHeader: Record "Purchase Header"; FromPurchLineBuf: Record "Purchase Line"; CopyItemTrkg: Boolean)
    var
        CopyDocumentMgtFunctions_LC: Codeunit "Copy Document Mgt. Functions";
    begin
        // beterna CLI 23.07.19
        // beterna CLI 13.08.19...
        // CopyDocumentMgtFunctions_LC.OnAfterCopyPurchLineFromPurchRcptLineBuffer_FN(ToPurchaseLine,FromPurchRcptLine,RecalculateLines,CopyItemTrkg);
        CopyDocumentMgtFunctions_LC.OnAfterCopyPurchLineFromPurchRcptLineBuffer_FN(ToPurchaseLine, FromPurchRcptLine, RecalculateLines, CopyItemTrkg);
        // ...beterna CLI 13.08.19
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Copy Document Mgt.", 'OnAfterCopyPurchLineFromPurchLineBuffer', '', false, false)]
    local procedure OnAfterCopyPurchLineFromPurchLineBuffer_FN(var ToPurchLine: Record "Purchase Line"; FromPurchInvLine: Record "Purch. Inv. Line"; IncludeHeader: Boolean; RecalculateLines: Boolean; var TempDocPurchaseLine: Record "Purchase Line" temporary; ToPurchHeader: Record "Purchase Header"; FromPurchLineBuf: Record "Purchase Line")
    var
        CopyDocumentMgtFunctions_LC: Codeunit "Copy Document Mgt. Functions";
    begin
        // beterna CLI 23.07.19
        CopyDocumentMgtFunctions_LC.OnAfterCopyPurchLineFromPurchLineBuffer_FN(ToPurchLine, FromPurchInvLine, RecalculateLines, ToPurchHeader, FromPurchLineBuf);
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Copy Document Mgt.", 'OnAfterCopyPurchLineFromPurchCrMemoLineBuffer', '', false, false)]
    local procedure OnAfterCopyPurchLineFromPurchCrMemoLineBuffer_FN(var ToPurchaseLine: Record "Purchase Line"; FromPurchCrMemoLine: Record "Purch. Cr. Memo Line"; IncludeHeader: Boolean; RecalculateLines: Boolean; var TempDocPurchLine: Record "Purchase Line" temporary; ToPurchHeader: Record "Purchase Header"; FromPurchLineBuf: Record "Purchase Line")
    var
        CopyDocumentMgtFunctions_LC: Codeunit "Copy Document Mgt. Functions";
    begin
        // beterna CLI 23.07.19
        CopyDocumentMgtFunctions_LC.OnAfterCopyPurchLineFromPurchCrMemoLineBuffer_FN(ToPurchaseLine, FromPurchCrMemoLine, RecalculateLines, FromPurchLineBuf);
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Copy Document Mgt.", 'OnAfterCopyPurchLineFromReturnShptLineBuffer', '', false, false)]
    local procedure OnAfterCopyPurchLineFromReturnShptLineBuffer_FN(var ToPurchaseLine: Record "Purchase Line"; FromReturnShipmentLine: Record "Return Shipment Line"; IncludeHeader: Boolean; RecalculateLines: Boolean; var TempDocPurchLine: Record "Purchase Line" temporary; ToPurchHeader: Record "Purchase Header"; FromPurchLineBuf: Record "Purchase Line"; CopyItemTrkg: Boolean)
    var
        CopyDocumentMgtFunctions_LC: Codeunit "Copy Document Mgt. Functions";
    begin
        // beterna CLI 23.07.19
        // beterna CLI 13.08.19...
        // CopyDocumentMgtFunctions_LC.OnAfterCopyPurchLineFromReturnShptLineBuffer_FN(ToPurchaseLine,FromReturnShipmentLine,RecalculateLines,CopyItemTrkg);
        CopyDocumentMgtFunctions_LC.OnAfterCopyPurchLineFromReturnShptLineBuffer_FN(ToPurchaseLine, FromReturnShipmentLine, RecalculateLines, CopyItemTrkg);
        // ...beterna CLI 13.08.19
    end;
}

