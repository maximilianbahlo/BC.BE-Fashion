/// <summary>
/// Codeunit contains event subscribers for codeunit 6620 "BET FN Copy Document Mgt.".
/// Modules: [cronus-object-functions] [commission] 
/// </summary>
codeunit 5407887 "BET FN C6620CopyDocumentMgtEH"
{
    Access = Public;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Copy Document Mgt.", OnAfterInitSalesLineFields, '', false, false)]
    local procedure OnAfterInitSalesLineFields_FN(var SalesLine: Record "Sales Line")
    var
        CopyDocumentMgtFunctions_LC: Codeunit "BET FN Copy Document Mgt Funcs";
    begin
        // [cronus-object-functions] Fill FN Fields.
        CopyDocumentMgtFunctions_LC.FillFNFieldsOnAfterInitSalesLine(SalesLine);
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Copy Document Mgt.", OnAfterSetDefaultValuesToSalesLine, '', false, false)]
    local procedure OnAfterSetDefaultValuesToSalesLine_FN(var ToSalesLine: Record "Sales Line")
    var
        CopyDocumentMgtFunctions_LC: Codeunit "BET FN Copy Document Mgt Funcs";
    begin
        // [cronus-object-functions] Clear FN Fields.
        CopyDocumentMgtFunctions_LC.ClearSalesLineFashionFields_FN(ToSalesLine);
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Copy Document Mgt.", OnAfterSetDefaultValuesToPurchLine, '', false, false)]
    local procedure OnAfterSetDefaultValuesToPurchLine_FN(var ToPurchaseLine: Record "Purchase Line")
    var
        CopyDocumentMgtFunctions_LC: Codeunit "BET FN Copy Document Mgt Funcs";
    begin
        // [cronus-object-functions] Clear FN Fields.
        CopyDocumentMgtFunctions_LC.ClearPurchLineFashionFields_FN(ToPurchaseLine);
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Copy Document Mgt.", OnAfterUpdateSalesLine, '', false, false)]
    local procedure OnAfterUpdateSalesLine_FN(var ToSalesHeader: Record "Sales Header"; var ToSalesLine: Record "Sales Line"; var FromSalesHeader: Record "Sales Header"; var FromSalesLine: Record "Sales Line"; var CopyThisLine: Boolean; RecalculateAmount: Boolean; FromSalesDocType: Option; var CopyPostedDeferral: Boolean)
    var
        CommissionMgt_LC: Codeunit "BET FN Commission Mgt";
        CopyDocumentMgtFunctions_LC: Codeunit "BET FN Copy Document Mgt Funcs";
    begin
        // [commission] Copy commission.
        CommissionMgt_LC.CopySalesDocCommToDocComm(FromSalesLine, ToSalesLine);

        // [cronus-object-functions] Copy Sales Comment Line.
        CopyDocumentMgtFunctions_LC.CopySalesLineComment_FN(FromSalesLine."Document No.", FromSalesLine."Line No.", Enum::"Sales Comment Document Type".FromInteger(FromSalesDocType), ToSalesLine."Document No.", ToSalesLine."Line No.", ToSalesLine."Document Type");

        // [cronus-object-functions] Set the Location Code if document is copied for invoice cancelling.
        CopyDocumentMgtFunctions_LC.SetLocationForCopyDocCancelling(ToSalesLine);

        // [cronus-object-functions] Set the Return Reason Code if document is copied for invoice cancelling and document type is Credit Memo.
        CopyDocumentMgtFunctions_LC.SetReturnReasonForCopyDocCancelling(ToSalesLine);
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Copy Document Mgt.", OnCopySalesDocUpdateHeaderOnBeforeUpdateCustLedgerEntry, '', false, false)]
    local procedure OnCopySalesDocUpdateHeaderOnBeforeUpdateCustLedgerEntry_FN(var ToSalesHeader: Record "Sales Header"; FromDocType: Option; FromDocNo: Code[20])
    var
        CopyDocumentMgtFunctions_LC: Codeunit "BET FN Copy Document Mgt Funcs";
        CopyDocumentMgt_LC: Codeunit "Copy Document Mgt.";
    begin
        // [cronus-object-functions] Clear FN Fields.
        CopyDocumentMgtFunctions_LC.ClearSalesHeadFashionFields_FN(ToSalesHeader);

        // [cronus-object-functions] Copy Sales Comment Line.
        CopyDocumentMgtFunctions_LC.CopySalesHeaderComment_FN(FromDocNo, "Sales Comment Document Type".FromInteger(CopyDocumentMgt_LC.DeferralTypeForSalesDoc(FromDocType)), ToSalesHeader."No.", ToSalesHeader."Document Type");
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Copy Document Mgt.", OnCopyPurchDocUpdateHeaderOnBeforeUpdateVendLedgerEntry, '', false, false)]
    local procedure OnCopyPurchDocUpdateHeaderOnBeforeUpdateVendLedgerEntry_FN(var ToPurchaseHeader: Record "Purchase Header"; FromDocType: Option; FromDocNo: Code[20])
    var
        CopyDocumentMgtFunctions_LC: Codeunit "BET FN Copy Document Mgt Funcs";
    begin
        // [cronus-object-functions] Clear FN Fields.
        CopyDocumentMgtFunctions_LC.ClearPurchHeadFashionFields_FN(ToPurchaseHeader);
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Copy Document Mgt.", OnAfterUpdatePurchLine, '', false, false)]
    local procedure OnAfterCopyPurchLines_FN(var ToPurchHeader: Record "Purchase Header"; var ToPurchLine: Record "Purchase Line"; var FromPurchHeader: Record "Purchase Header"; var FromPurchLine: Record "Purchase Line"; var CopyThisLine: Boolean; RecalculateAmount: Boolean; FromPurchDocType: Option; var CopyPostedDeferral: Boolean)
    var
        CommissionMgt_LC: Codeunit "BET FN Commission Mgt";
    begin
        // [commission] Copy commission.
        CommissionMgt_LC.CopyPurchDocCommToDocComm(FromPurchLine, ToPurchLine);
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Copy Document Mgt.", OnAfterRecalculateSalesLine, '', false, false)]
    local procedure OnAfterRecalculateSalesLine_FN(var ToSalesHeader: Record "Sales Header"; var ToSalesLine: Record "Sales Line"; var FromSalesHeader: Record "Sales Header"; var FromSalesLine: Record "Sales Line"; var CopyThisLine: Boolean)
    var
        CopyDocumentMgtFunctions_LC: Codeunit "BET FN Copy Document Mgt Funcs";
    begin
        // [cronus-object-functions] Validate "Agent No.".
        CopyDocumentMgtFunctions_LC.ValidateAgentNoOnSalesLine(ToSalesLine);
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Copy Document Mgt.", OnAfterRecalculatePurchLine, '', false, false)]
    local procedure OnAfterRecalculatePurchLine_FN(var PurchaseLine: Record "Purchase Line")
    var
        CopyDocumentMgtFunctions_LC: Codeunit "BET FN Copy Document Mgt Funcs";
    begin
        // [cronus-object-functions] Validate "Agent No.".
        CopyDocumentMgtFunctions_LC.ValidateAgentNoOnPurchLine(PurchaseLine);
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Copy Document Mgt.", OnAfterCopySalesLineFromSalesShptLineBuffer, '', false, false)]
    local procedure OnAfterCopySalesLineFromSalesShptLineBuffer_FN(var ToSalesLine: Record "Sales Line"; FromSalesShipmentLine: Record "Sales Shipment Line"; IncludeHeader: Boolean; RecalculateLines: Boolean; var TempDocSalesLine: Record "Sales Line" temporary; ToSalesHeader: Record "Sales Header"; FromSalesLineBuf: Record "Sales Line")
    var
        CopyDocumentMgtFunctions_LC: Codeunit "BET FN Copy Document Mgt Funcs";
    begin
        // [commission] Copy commission if not RecalculateLines.
        CopyDocumentMgtFunctions_LC.CopySalesPstdDocCommToDocCommForBuffer(FromSalesShipmentLine, ToSalesLine, RecalculateLines);

        // [cronus-object-functions] Copy Sales Comment Line.
        CopyDocumentMgtFunctions_LC.CopySalesLineComment_FN(FromSalesShipmentLine."Document No.", FromSalesShipmentLine."Line No.", "Sales Comment Document Type"::Shipment, ToSalesLine."Document No.", ToSalesLine."Line No.", ToSalesLine."Document Type");
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Copy Document Mgt.", OnAfterCopySalesLineFromSalesLineBuffer, '', false, false)]
    local procedure OnAfterCopySalesLineFromSalesLineBuffer_FN(var ToSalesLine: Record "Sales Line"; FromSalesInvLine: Record "Sales Invoice Line"; IncludeHeader: Boolean; RecalculateLines: Boolean; var TempDocSalesLine: Record "Sales Line" temporary; ToSalesHeader: Record "Sales Header"; var FromSalesLineBuf: Record "Sales Line")
    var
        CopyDocumentMgtFunctions_LC: Codeunit "BET FN Copy Document Mgt Funcs";
    begin
        // [commission] Copy commission.
        CopyDocumentMgtFunctions_LC.CopySalesPstdDocCommToDocCommForSalesLineBuffer(ToSalesLine, FromSalesInvLine, RecalculateLines, ToSalesHeader, FromSalesLineBuf);

        // [cronus-object-functions] Copy Sales Comment Line.
        CopyDocumentMgtFunctions_LC.CopySalesCommentLineForSalesLineBuffer(ToSalesLine, FromSalesInvLine, RecalculateLines, ToSalesHeader, FromSalesLineBuf);
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Copy Document Mgt.", OnAfterCopySalesLineFromSalesCrMemoLineBuffer, '', false, false)]
    local procedure OnAfterCopySalesLineFromSalesCrMemoLineBuffer_FN(var ToSalesLine: Record "Sales Line"; FromSalesCrMemoLine: Record "Sales Cr.Memo Line"; IncludeHeader: Boolean; RecalculateLines: Boolean; var TempDocSalesLine: Record "Sales Line" temporary; ToSalesHeader: Record "Sales Header"; FromSalesLineBuf: Record "Sales Line")
    var
        CopyDocumentMgtFunctions_LC: Codeunit "BET FN Copy Document Mgt Funcs";
    begin
        // [commission] Copy commission.
        CopyDocumentMgtFunctions_LC.CopySalesPstdDocCommToDocCommForSalesCrMemoLineBuffer(ToSalesLine, FromSalesCrMemoLine, RecalculateLines, ToSalesHeader, FromSalesLineBuf);

        // [cronus-object-functions] Copy Sales Comment Line.
        CopyDocumentMgtFunctions_LC.CopySalesLineCommentForSalesCrMemoLineBuffer(ToSalesLine, FromSalesCrMemoLine, ToSalesHeader, FromSalesLineBuf);
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Copy Document Mgt.", OnAfterCopySalesLineFromReturnRcptLineBuffer, '', false, false)]
    local procedure OnAfterCopySalesLineFromReturnRcptLineBuffer_FN(var ToSalesLine: Record "Sales Line"; FromReturnReceiptLine: Record "Return Receipt Line"; IncludeHeader: Boolean; RecalculateLines: Boolean; var TempDocSalesLine: Record "Sales Line" temporary; ToSalesHeader: Record "Sales Header"; FromSalesLineBuf: Record "Sales Line"; CopyItemTrkg: Boolean)
    var
        CopyDocumentMgtFunctions_LC: Codeunit "BET FN Copy Document Mgt Funcs";
    begin
        // [commission] Copy commission.
        CopyDocumentMgtFunctions_LC.CopySalesPstdDocCommToDocCommForReturnRcptLineBuffer(ToSalesLine, FromReturnReceiptLine, RecalculateLines, ToSalesHeader, CopyItemTrkg);

        // [cronus-object-functions] Copy Sales Comment Line.
        CopyDocumentMgtFunctions_LC.CopySalesLineCommentForReturnRcptLineBuffer(ToSalesLine, FromReturnReceiptLine, ToSalesHeader, CopyItemTrkg);
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Copy Document Mgt.", OnAfterCopyPurchLineFromPurchRcptLineBuffer, '', false, false)]
    local procedure OnAfterCopyPurchLineFromPurchRcptLineBuffer_FN(var ToPurchaseLine: Record "Purchase Line"; FromPurchRcptLine: Record "Purch. Rcpt. Line"; IncludeHeader: Boolean; RecalculateLines: Boolean; var TempDocPurchLine: Record "Purchase Line" temporary; ToPurchHeader: Record "Purchase Header"; FromPurchLineBuf: Record "Purchase Line"; CopyItemTrkg: Boolean)
    var
        CopyDocumentMgtFunctions_LC: Codeunit "BET FN Copy Document Mgt Funcs";
    begin
        // [commission] Copy commission.
        CopyDocumentMgtFunctions_LC.CopyPurchPstdDocCommToDocCommFromPurchRcptLineBuffer(ToPurchaseLine, FromPurchRcptLine, RecalculateLines, CopyItemTrkg);
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Copy Document Mgt.", OnAfterCopyPurchLineFromPurchLineBuffer, '', false, false)]
    local procedure OnAfterCopyPurchLineFromPurchLineBuffer_FN(var ToPurchLine: Record "Purchase Line"; FromPurchInvLine: Record "Purch. Inv. Line"; IncludeHeader: Boolean; RecalculateLines: Boolean; var TempDocPurchaseLine: Record "Purchase Line" temporary; ToPurchHeader: Record "Purchase Header"; FromPurchLineBuf: Record "Purchase Line")
    var
        CopyDocumentMgtFunctions_LC: Codeunit "BET FN Copy Document Mgt Funcs";
    begin
        // [commission] Copy commission.
        CopyDocumentMgtFunctions_LC.CopyPurchPstdDocCommToDocCommFromPurchLineBuffer(ToPurchLine, FromPurchInvLine, RecalculateLines, ToPurchHeader, FromPurchLineBuf);
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Copy Document Mgt.", OnAfterCopyPurchLineFromPurchCrMemoLineBuffer, '', false, false)]
    local procedure OnAfterCopyPurchLineFromPurchCrMemoLineBuffer_FN(var ToPurchaseLine: Record "Purchase Line"; FromPurchCrMemoLine: Record "Purch. Cr. Memo Line"; IncludeHeader: Boolean; RecalculateLines: Boolean; var TempDocPurchLine: Record "Purchase Line" temporary; ToPurchHeader: Record "Purchase Header"; FromPurchLineBuf: Record "Purchase Line")
    var
        CopyDocumentMgtFunctions_LC: Codeunit "BET FN Copy Document Mgt Funcs";
    begin
        // [commission] Copy commission.
        CopyDocumentMgtFunctions_LC.CopyPurchPstdDocCommToDocCommFromPurchCrMemoLineBuffer(ToPurchaseLine, FromPurchCrMemoLine, RecalculateLines, FromPurchLineBuf);
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Copy Document Mgt.", OnAfterCopyPurchLineFromReturnShptLineBuffer, '', false, false)]
    local procedure OnAfterCopyPurchLineFromReturnShptLineBuffer_FN(var ToPurchaseLine: Record "Purchase Line"; FromReturnShipmentLine: Record "Return Shipment Line"; IncludeHeader: Boolean; RecalculateLines: Boolean; var TempDocPurchLine: Record "Purchase Line" temporary; ToPurchHeader: Record "Purchase Header"; FromPurchLineBuf: Record "Purchase Line"; CopyItemTrkg: Boolean)
    var
        CopyDocumentMgtFunctions_LC: Codeunit "BET FN Copy Document Mgt Funcs";
    begin
        // [commission] Copy commission.
        CopyDocumentMgtFunctions_LC.CopyPurchPstdDocCommToDocCommFromReturnShptLineBuffer(ToPurchaseLine, FromReturnShipmentLine, RecalculateLines, CopyItemTrkg);
    end;

    //OnAfterInsertToSalesLine
    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Copy Document Mgt.", OnAfterInsertToSalesLine, '', false, false)]
    local procedure OnAfterInsertToSalesLine(var ToSalesLine: Record "Sales Line"; FromSalesLine: Record "Sales Line"; RecalculateLines: Boolean; DocLineNo: Integer; FromSalesDocType: Enum "Sales Document Type From"; FromSalesHeader: Record "Sales Header"; var NextLineNo: Integer; var ToSalesHeader: Record "Sales Header")
    var
        BETFNCommissionMgt_LC: Codeunit "BET FN Commission Mgt";
    begin
        // Create Sales Commission Lines after Copy Doc with recalculate Lines.
        if RecalculateLines then
            BETFNCommissionMgt_LC.CreateSalesCommissionLines(ToSalesLine);
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Copy Document Mgt.", OnBeforeCopySalesDocForInvoiceCancelling, '', false, false)]
    local procedure OnBeforeCopySalesDocForInvoiceCancelling_FN(var ToSalesHeader: Record "Sales Header"; FromDocNo: Code[20])
    var
        CopyDocMgtFuncs: Codeunit "BET FN Copy Document Mgt Funcs";
    begin
        CopyDocMgtFuncs.SetCancellingPropertiesForCopyDocBuffer(ToSalesHeader);
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Copy Document Mgt.", OnAfterCopySalesDocForInvoiceCancelling, '', false, false)]
    local procedure OnAfterCopySalesDocForInvoiceCancelling_FN(FromDocNo: Code[20]; var ToSalesHeader: Record "Sales Header"; IncludeHeader: Boolean; RecalculateLines: Boolean; MoveNegLines: Boolean; CreateToHeader: Boolean; HideDialog: Boolean; ExactCostRevMandatory: Boolean; ApplyFully: Boolean; SkipTestCreditLimit: Boolean; SkipCopyFromDescription: Boolean)
    var
        CopyDocMgtBuffer: Codeunit "Copy Document Mgt. Buf";
    begin
        CopyDocMgtBuffer.ClearCopyDocCancelling();
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Copy Document Mgt.", OnBeforeCopySalesDocForCrMemoCancelling, '', false, false)]
    local procedure OnBeforeCopySalesDocForCrMemoCancelling_FN(var ToSalesHeader: Record "Sales Header"; FromDocNo: Code[20]; var CopyJobData: Boolean)
    var
        CopyDocMgtFuncs: Codeunit "BET FN Copy Document Mgt Funcs";
    begin
        CopyDocMgtFuncs.SetCancellingPropertiesForCopyDocBuffer(ToSalesHeader);
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Copy Document Mgt.", OnAfterCopySalesDocForCrMemoCancelling, '', false, false)]
    local procedure OnAfterCopySalesDocForCrMemoCancelling_FN(FromDocNo: Code[20]; var ToSalesHeader: Record "Sales Header"; IncludeHeader: Boolean; RecalculateLines: Boolean; MoveNegLines: Boolean; CreateToHeader: Boolean; HideDialog: Boolean; ExactCostRevMandatory: Boolean; ApplyFully: Boolean; SkipTestCreditLimit: Boolean; SkipCopyFromDescription: Boolean)
    var
        CopyDocMgtBuffer: Codeunit "Copy Document Mgt. Buf";
    begin
        CopyDocMgtBuffer.ClearCopyDocCancelling();
    end;
}

