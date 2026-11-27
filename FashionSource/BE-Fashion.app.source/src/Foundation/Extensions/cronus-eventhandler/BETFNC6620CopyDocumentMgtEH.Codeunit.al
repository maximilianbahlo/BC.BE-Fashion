/// <summary>
/// Codeunit contains event subscribers for codeunit 6620 "BET FN Copy Document Mgt.".
/// Modules: [cronus-object-functions] [commission] [value-added-services]
/// </summary>
codeunit 5407887 "BET FN C6620CopyDocumentMgtEH"
{
    Access = Public;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Copy Document Mgt.", OnAfterInitSalesLineFields, '', false, false)]
    local procedure CopyDocumentMgt_OnAfterInitSalesLineFields(var SalesLine: Record "Sales Line")
    var
        CopyDocumentMgtFunctions_LC: Codeunit "BET FN Copy Document Mgt Funcs";
    begin
        // [cronus-object-functions] Fill FN Fields.
        CopyDocumentMgtFunctions_LC.FillFNFieldsOnAfterInitSalesLine(SalesLine);
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Copy Document Mgt.", OnAfterSetDefaultValuesToSalesLine, '', false, false)]
    local procedure CopyDocumentMgt_OnAfterSetDefaultValuesToSalesLine(var ToSalesLine: Record "Sales Line")
    var
        CopyDocumentMgtFunctions_LC: Codeunit "BET FN Copy Document Mgt Funcs";
    begin
        // [cronus-object-functions] Clear FN Fields.
        CopyDocumentMgtFunctions_LC.ClearSalesLineFashionFields_FN(ToSalesLine);
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Copy Document Mgt.", OnAfterSetDefaultValuesToPurchLine, '', false, false)]
    local procedure CopyDocumentMgt_OnAfterSetDefaultValuesToPurchLine(var ToPurchaseLine: Record "Purchase Line")
    var
        CopyDocumentMgtFunctions_LC: Codeunit "BET FN Copy Document Mgt Funcs";
    begin
        // [cronus-object-functions] Clear FN Fields.
        CopyDocumentMgtFunctions_LC.ClearPurchLineFashionFields_FN(ToPurchaseLine);
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Copy Document Mgt.", OnAfterUpdateSalesLine, '', false, false)]
    local procedure CopyDocumentMgt_OnAfterUpdateSalesLine(var ToSalesLine: Record "Sales Line"; var FromSalesLine: Record "Sales Line"; FromSalesDocType: Option)
    var
        CopyDocumentMgtFunctions_LC: Codeunit "BET FN Copy Document Mgt Funcs";
    begin
        // [cronus-object-functions] Copy Sales Comment Line.
        CopyDocumentMgtFunctions_LC.CopySalesLineComment_FN(FromSalesLine."Document No.", FromSalesLine."Line No.", Enum::"Sales Comment Document Type".FromInteger(FromSalesDocType), ToSalesLine."Document No.", ToSalesLine."Line No.", ToSalesLine."Document Type");

        // [cronus-object-functions] Set the Location Code if document is copied for invoice cancelling.
        CopyDocumentMgtFunctions_LC.SetLocationForCopyDocCancelling(ToSalesLine);

        // [cronus-object-functions] Set the Return Reason Code if document is copied for invoice cancelling and document type is Credit Memo.
        CopyDocumentMgtFunctions_LC.SetReturnReasonForCopyDocCancelling(ToSalesLine);
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Copy Document Mgt.", OnCopySalesDocUpdateHeaderOnBeforeUpdateCustLedgerEntry, '', false, false)]
    local procedure CopyDocumentMgt_OnCopySalesDocUpdateHeaderOnBeforeUpdateCustLedgerEntry(var ToSalesHeader: Record "Sales Header"; FromDocType: Option; FromDocNo: Code[20])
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
    local procedure CopyDocumentMgt_OnCopyPurchDocUpdateHeaderOnBeforeUpdateVendLedgerEntry(var ToPurchaseHeader: Record "Purchase Header")
    var
        CopyDocumentMgtFunctions_LC: Codeunit "BET FN Copy Document Mgt Funcs";
    begin
        // [cronus-object-functions] Clear FN Fields.
        CopyDocumentMgtFunctions_LC.ClearPurchHeadFashionFields_FN(ToPurchaseHeader);
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Copy Document Mgt.", OnAfterCopySalesLineFromSalesShptLineBuffer, '', false, false)]
    local procedure CopyDocumentMgt_OnAfterCopySalesLineFromSalesShptLineBuffer(var ToSalesLine: Record "Sales Line"; FromSalesShipmentLine: Record "Sales Shipment Line"; RecalculateLines: Boolean)
    var
        CopyDocumentMgtFunctions_LC: Codeunit "BET FN Copy Document Mgt Funcs";
    begin
        // [cronus-object-functions] Copy Sales Comment Line.
        CopyDocumentMgtFunctions_LC.CopySalesLineComment_FN(FromSalesShipmentLine."Document No.", FromSalesShipmentLine."Line No.", "Sales Comment Document Type"::Shipment, ToSalesLine."Document No.", ToSalesLine."Line No.", ToSalesLine."Document Type");
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Copy Document Mgt.", OnAfterCopySalesLineFromSalesLineBuffer, '', false, false)]
    local procedure CopyDocumentMgt_OnAfterCopySalesLineFromSalesLineBuffer(var ToSalesLine: Record "Sales Line"; FromSalesInvLine: Record "Sales Invoice Line"; RecalculateLines: Boolean; ToSalesHeader: Record "Sales Header"; var FromSalesLineBuf: Record "Sales Line")
    var
        CopyDocumentMgtFunctions_LC: Codeunit "BET FN Copy Document Mgt Funcs";
    begin
        // [cronus-object-functions] Copy Sales Comment Line.
        CopyDocumentMgtFunctions_LC.CopySalesCommentLineForSalesLineBuffer(ToSalesLine, FromSalesInvLine, RecalculateLines, ToSalesHeader, FromSalesLineBuf);
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Copy Document Mgt.", OnAfterCopySalesLineFromSalesCrMemoLineBuffer, '', false, false)]
    local procedure CopyDocumentMgt_OnAfterCopySalesLineFromSalesCrMemoLineBuffer(var ToSalesLine: Record "Sales Line"; FromSalesCrMemoLine: Record "Sales Cr.Memo Line"; RecalculateLines: Boolean; ToSalesHeader: Record "Sales Header"; FromSalesLineBuf: Record "Sales Line")
    var
        CopyDocumentMgtFunctions_LC: Codeunit "BET FN Copy Document Mgt Funcs";
    begin
        // [cronus-object-functions] Copy Sales Comment Line.
        CopyDocumentMgtFunctions_LC.CopySalesLineCommentForSalesCrMemoLineBuffer(ToSalesLine, FromSalesCrMemoLine, ToSalesHeader, FromSalesLineBuf);
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Copy Document Mgt.", OnAfterCopySalesLineFromReturnRcptLineBuffer, '', false, false)]
    local procedure CopyDocumentMgt_OnAfterCopySalesLineFromReturnRcptLineBuffer(var ToSalesLine: Record "Sales Line"; FromReturnReceiptLine: Record "Return Receipt Line"; RecalculateLines: Boolean; ToSalesHeader: Record "Sales Header"; CopyItemTrkg: Boolean)
    var
        CopyDocumentMgtFunctions_LC: Codeunit "BET FN Copy Document Mgt Funcs";
    begin
        // [cronus-object-functions] Copy Sales Comment Line.
        CopyDocumentMgtFunctions_LC.CopySalesLineCommentForReturnRcptLineBuffer(ToSalesLine, FromReturnReceiptLine, ToSalesHeader, CopyItemTrkg);
    end;

    //OnAfterInsertToSalesLine
    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Copy Document Mgt.", OnAfterInsertToSalesLine, '', false, false)]
    local procedure CopyDocumentMgt_OnAfterInsertToSalesLine(var ToSalesLine: Record "Sales Line"; RecalculateLines: Boolean)
    var
        BETFNValueAddedServMgt_LC: Codeunit "BET FN Value Added Serv. Mgt.";
    begin
        // [value-added-services] Line is inserted without trigger, so attach VAS from customer and item.
        BETFNValueAddedServMgt_LC.TraceSalesLineOnInsert(ToSalesLine);
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Copy Document Mgt.", OnCopySalesDocWithHeader, '', false, false)]
    local procedure CopyDocumentMgt_OnCopySalesDocWithHeader(var ToSalesHeader: Record "Sales Header")
    var
        BETFNValueAddedServMgt_LC: Codeunit "BET FN Value Added Serv. Mgt.";
    begin
        // [value-added-services] Customer is transferred without validation, so attach VAS from customer.
        BETFNValueAddedServMgt_LC.TraceSalesHeaderOnCopyDocument(ToSalesHeader);
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Copy Document Mgt.", OnBeforeCopySalesDocForInvoiceCancelling, '', false, false)]
    local procedure CopyDocumentMgt_OnBeforeCopySalesDocForInvoiceCancelling(var ToSalesHeader: Record "Sales Header")
    var
        CopyDocMgtFuncs: Codeunit "BET FN Copy Document Mgt Funcs";
    begin
        CopyDocMgtFuncs.SetCancellingPropertiesForCopyDocBuffer(ToSalesHeader);
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Copy Document Mgt.", OnAfterCopySalesDocForInvoiceCancelling, '', false, false)]
    local procedure CopyDocumentMgt_OnAfterCopySalesDocForInvoiceCancelling()
    var
        CopyDocMgtBuffer: Codeunit "Copy Document Mgt. Buf";
    begin
        CopyDocMgtBuffer.ClearCopyDocCancelling();
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Copy Document Mgt.", OnBeforeCopySalesDocForCrMemoCancelling, '', false, false)]
    local procedure CopyDocumentMgt_OnBeforeCopySalesDocForCrMemoCancelling(var ToSalesHeader: Record "Sales Header")
    var
        CopyDocMgtFuncs: Codeunit "BET FN Copy Document Mgt Funcs";
    begin
        CopyDocMgtFuncs.SetCancellingPropertiesForCopyDocBuffer(ToSalesHeader);
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Copy Document Mgt.", OnAfterCopySalesDocForCrMemoCancelling, '', false, false)]
    local procedure CopyDocumentMgt_OnAfterCopySalesDocForCrMemoCancelling()
    var
        CopyDocMgtBuffer: Codeunit "Copy Document Mgt. Buf";
    begin
        CopyDocMgtBuffer.ClearCopyDocCancelling();
    end;
}

