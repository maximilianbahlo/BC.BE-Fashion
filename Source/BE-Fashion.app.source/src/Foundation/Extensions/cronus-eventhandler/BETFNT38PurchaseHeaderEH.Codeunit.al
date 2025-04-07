/// <summary>
/// Codeunit contains event subscribers for table 38 "Purchase Header".
/// Modules: [cronus-object-functions] [purch-header-split] [consignment] [edi] [vendory-type]
/// </summary>
codeunit 5407811 "BET FN T38PurchaseHeaderEH"
{
    Access = Public;

    // SKe 31.08.2021 - #15537 added RunTrigger and IsTemporary to OnDelete-subscribers.
    // SKe 01.09.2021 - #14891 removed OnAfterValidateAgencyNo_FN(), OnAfterValidateFactoryNo_FN().

    [EventSubscriber(ObjectType::Table, Database::"Purchase Header", OnBeforeDeleteEvent, '', false, false)]
    local procedure OnBeforeDeleteEvent_FN(var Rec: Record "Purchase Header"; RunTrigger: Boolean)
    var
        ConsignmentMgt_LC: Codeunit "BET FN Consignment Mgt";
        PurchaseHeaderFunctions_LC: Codeunit "BET FN Purchase Header Funcs";
        PurchOrderSplitMgt_LC: Codeunit "BET FN Purchase Order Spt Mgt";
    begin
        if RunTrigger and not Rec.IsTemporary() then begin
            // [cronus-object-functions] Set "Deleted Manually" on record.
            PurchaseHeaderFunctions_LC.SetDeletedManually(Rec);

            // [purch-header-split] Split Order Verarbeitung nach Löschen einer EK-Bestellung.
            PurchOrderSplitMgt_LC.ProcessSplitHeaderOnPurchHeaderDelete(Rec);

            // [consignment] Reset consignment invoice entries.
            ConsignmentMgt_LC.ResetConsignmentInvoice_FN(Rec);
        end;
    end;

    [EventSubscriber(ObjectType::Table, Database::"Purchase Header", OnAfterDeleteEvent, '', false, false)]
    local procedure OnAfterDeleteEvent_FN(var Rec: Record "Purchase Header"; RunTrigger: Boolean)
    var
        CommissionMgt_LC: Codeunit "BET FN Commission Mgt";
        BETFNICDSFNICMgt: Codeunit "BET FN ICDS FN IC Mgt.";
        BETFNINDESADVMgt: Codeunit "BET FN IN DESADV Mgt";
        ININVOICMgt_LC: Codeunit "BET FN IN INVOIC Mgt";
        ICPostingMgt_LC: Codeunit "BET FN Intercompany Post Mgt";
    begin
        if RunTrigger and not Rec.IsTemporary() then begin
            // [commission] 
            CommissionMgt_LC.CallResetCommissionHeaderClosed(Rec);

            // [intercompany] Verknüpfter Verkaufsauftrag löschen, wenn Einkaufsbestellung gelöscht wird.
            ICPostingMgt_LC.SendICPurchOrderOnPurchHeaderDelete(Rec);

            // [edi] Verknüpfung zu IN INVOIC (Ursprungsbeleg) aufheben.
            ININVOICMgt_LC.UpdateINVOICOnPurchHeaderDelete(Rec);

            // [edi] Remove references on IN DESADV (Source Document)
            BETFNINDESADVMgt.UpdateINDESADVOnPurchaseDelete(Rec);

            // [ic-drop-shipping] Delete assigned ic sales return order
            BETFNICDSFNICMgt.SendICPurchaseReturnOrderOnPurchaseHeaderDelete(Rec);
        end;
    end;

    [EventSubscriber(ObjectType::Table, Database::"Purchase Header", OnAfterValidateEvent, "Buy-from Vendor No.", false, false)]
    local procedure OnAfterValidateBuyFromVendor_FN(var Rec: Record "Purchase Header"; var xRec: Record "Purchase Header"; CurrFieldNo: Integer)
    var
        VendorTypeMgt_LC: Codeunit "BET FN Vendor Type Mgt";
    begin
        // [vendory-type] Fill factory and agency.
        VendorTypeMgt_LC.GetDefaultAgencyAndFactory(Rec, xRec);
    end;

    [EventSubscriber(ObjectType::Table, Database::"Purchase Header", OnAfterInitRecord, '', false, false)]
    local procedure OnAfterInitRecord_FN(var PurchHeader: Record "Purchase Header")
    var
        PurchaseHeaderFunctions_LC: Codeunit "BET FN Purchase Header Funcs";
    begin
        // [cronus-object-functions] Initialize FN fields.
        PurchaseHeaderFunctions_LC.InitPurchaseHeader_FN(PurchHeader);
    end;

    [EventSubscriber(ObjectType::Table, Database::"Purchase Header", OnAfterValidateEvent, "Expected Receipt Date", false, false)]
    local procedure OnAfterValidateExpectedReceiptDate(var Rec: Record "Purchase Header"; var xRec: Record "Purchase Header"; CurrFieldNo: Integer)
    var
        PurchaseHeaderFunctions_LC: Codeunit "BET FN Purchase Header Funcs";
    begin
        // [cronus-object-functions] Date calculations.
        PurchaseHeaderFunctions_LC.OnAfterValidateExpectedReceiptDate_FN(Rec, xRec, CurrFieldNo);
    end;

    [EventSubscriber(ObjectType::Table, Database::"Purchase Header", OnAfterValidateEvent, "Lead Time Calculation", false, false)]
    local procedure OnAfterValidateLeadTimeCalculation(var Rec: Record "Purchase Header"; var xRec: Record "Purchase Header"; CurrFieldNo: Integer)
    var
        PurchaseHeaderFunctions_LC: Codeunit "BET FN Purchase Header Funcs";
    begin
        // [cronus-object-functions] Date calculations.
        PurchaseHeaderFunctions_LC.OnAfterValidateLeadTimeCalculation_FN(Rec, xRec, CurrFieldNo);
    end;

    [EventSubscriber(ObjectType::Table, Database::"Purchase Header", OnBeforeValidateEvent, "Document Date", false, false)]
    local procedure OnBeforeValidateDocumentDate(var Rec: Record "Purchase Header"; var xRec: Record "Purchase Header"; CurrFieldNo: Integer)
    var
        PurchaseHeaderFunctions_LC: Codeunit "BET FN Purchase Header Funcs";
    begin
        // [cronus-object-functions] Date calculations.
        PurchaseHeaderFunctions_LC.OnBeforeValidateDocumentDate_FN(Rec, xRec, CurrFieldNo);
    end;

    [EventSubscriber(ObjectType::Table, Database::"Purchase Header", OnUpdatePurchLinesByChangedFieldName, '', false, false)]
    local procedure OnUpdatePurchLinesByChangedFieldName(PurchHeader: Record "Purchase Header"; var PurchLine: Record "Purchase Line"; ChangedFieldName: Text[100]; ChangedFieldNo: Integer)
    var
        PurchaseHeaderFunctions_LC: Codeunit "BET FN Purchase Header Funcs";
    begin
        // [cronus-object-functions] Extend UpdatePurchLinesByChangedFieldName() for FN fields.
        PurchaseHeaderFunctions_LC.OnUpdatePurchLinesByChangedFieldName_FN(PurchHeader, PurchLine, ChangedFieldName, ChangedFieldNo);
    end;

    [EventSubscriber(ObjectType::Table, Database::"Purchase Header", OnBeforeValidateEvent, "Due Date", false, false)]
    local procedure OnBeforeValidateDueDate(var Rec: Record "Purchase Header"; var xRec: Record "Purchase Header"; CurrFieldNo: Integer)
    var
        PurchaseHeaderFunctions_LC: Codeunit "BET FN Purchase Header Funcs";
    begin
        // [cronus-object-functions] Date calculations.
        PurchaseHeaderFunctions_LC.OnBeforeValidateDueDate_FN(Rec, xRec, CurrFieldNo);
    end;

    [EventSubscriber(ObjectType::Table, Database::"Purchase Header", OnBeforeValidateEvent, "Vendor Order No.", false, false)]
    local procedure OnBeforeValidateVendorOrderNo(var Rec: Record "Purchase Header"; var xRec: Record "Purchase Header"; CurrFieldNo: Integer)
    var
        PurchaseHeaderFunctions_LC: Codeunit "BET FN Purchase Header Funcs";
    begin
        // [cronus-object-functions] Check if Status = Open and update purchase lines.
        PurchaseHeaderFunctions_LC.OnBeforeValidateVendorOrderNo_FN(Rec, xRec, CurrFieldNo);
    end;

    [EventSubscriber(ObjectType::Table, Database::"Purchase Header", OnAfterUpdateInboundWhseHandlingTime, '', false, false)]
    local procedure OnAfterUpdateInboundWhseHandlingTime(var PurchaseHeader: Record "Purchase Header"; CurrentFieldNo: Integer)
    var
        PurchaseHeaderFunctions_LC: Codeunit "BET FN Purchase Header Funcs";
    begin
        // [cronus-object-functions] Update purchase lines.
        PurchaseHeaderFunctions_LC.OnAfterUpdateInboundWhseHandlingTime_FN(PurchaseHeader, CurrentFieldNo);
    end;

    [EventSubscriber(ObjectType::Table, Database::"Purchase Header", OnValidatePaymentTermsCodeOnBeforeValidateDueDate, '', false, false)]
    local procedure OnValidatePaymentTermsCodeOnBeforeValidateDueDate(var PurchaseHeader: Record "Purchase Header"; xPurchaseHeader: Record "Purchase Header"; CurrentFieldNo: Integer; var IsHandled: Boolean)
    var
        PurchaseHeaderFunctions_LC: Codeunit "BET FN Purchase Header Funcs";
    begin
        // [cronus-object-functions] Calc Due Date.
        PurchaseHeaderFunctions_LC.OnValidatePaymentTermsCodeOnBeforeValidateDueDate_FN(PurchaseHeader, xPurchaseHeader, CurrentFieldNo, IsHandled);
    end;

    [EventSubscriber(ObjectType::Table, Database::"Purchase Header", OnValidatePaymentTermsCodeOnBeforeCalcDueDate, '', false, false)]
    local procedure OnValidatePaymentTermsCodeOnBeforeCalcDueDate(var PurchaseHeader: Record "Purchase Header"; var xPurchaseHeader: Record "Purchase Header"; CalledByFieldNo: Integer; CallingFieldNo: Integer; var IsHandled: Boolean)
    var
        PurchaseHeaderFunctions_LC: Codeunit "BET FN Purchase Header Funcs";
    begin
        // [cronus-object-functions] Calc Due Date.
        PurchaseHeaderFunctions_LC.OnValidatePaymentTermsCodeOnBeforeCalcDueDate_FN(PurchaseHeader, xPurchaseHeader, CalledByFieldNo, CallingFieldNo, IsHandled);
    end;

    [EventSubscriber(ObjectType::Table, Database::"Purchase Header", OnValidatePaymentTermsCodeOnBeforeCalcPmtDiscDate, '', false, false)]
    local procedure OnValidatePaymentTermsCodeOnBeforeCalcPmtDiscDate(var PurchaseHeader: Record "Purchase Header"; var xPurchaseHeader: Record "Purchase Header"; CalledByFieldNo: Integer; CallingFieldNo: Integer; var IsHandled: Boolean)
    var
        PurchaseHeaderFunctions_LC: Codeunit "BET FN Purchase Header Funcs";
    begin
        // [cronus-object-functions] Calc Due Date.
        PurchaseHeaderFunctions_LC.OnValidatePaymentTermsCodeOnBeforeCalcPmtDiscDate_FN(PurchaseHeader, xPurchaseHeader, CalledByFieldNo, CallingFieldNo, IsHandled);
    end;

    [EventSubscriber(ObjectType::Table, Database::"Purchase Header", OnValidatePaymentTermsCodeOnBeforeValidateDueDateWhenBlank, '', false, false)]
    local procedure OnValidatePaymentTermsCodeOnBeforeValidateDueDateWhenBlank(var PurchaseHeader: Record "Purchase Header"; xPurchaseHeader: Record "Purchase Header"; CurrentFieldNo: Integer; var IsHandled: Boolean)
    var
        PurchaseHeaderFunctions_LC: Codeunit "BET FN Purchase Header Funcs";
    begin
        // [cronus-object-functions] Calc Due Date.
        PurchaseHeaderFunctions_LC.OnValidatePaymentTermsCodeOnBeforeValidateDueDateWhenBlank_FN(PurchaseHeader, xPurchaseHeader, CurrentFieldNo, IsHandled);
    end;

    [EventSubscriber(ObjectType::Table, Database::"Purchase Header", OnAfterCopyBuyFromVendorFieldsFromVendor, '', false, false)]
    local procedure OnAfterCopyBuyFromVendorFieldsFromVendor_FN(var PurchaseHeader: Record "Purchase Header"; Vendor: Record Vendor; xPurchaseHeader: Record "Purchase Header")
    var
        PurchaseHeaderFunctions_LC: Codeunit "BET FN Purchase Header Funcs";
    begin
        // [cronus-object-functions] Set "Supplier Condition".
        PurchaseHeaderFunctions_LC.SetSupplierConditionOnPurchHeader(PurchaseHeader, Vendor);
    end;

    [EventSubscriber(ObjectType::Table, Database::"Purchase Header", OnBeforeUpdateLocationCode, '', false, false)]
    local procedure OnBeforeUpdateLocationCode_FN(var PurchaseHeader: Record "Purchase Header"; LocationCode: Code[10]; var IsHandled: Boolean)
    var
        PurchaseHeaderFunctions_LC: Codeunit "BET FN Purchase Header Funcs";
    begin
        // [cronus-object-functions] Update Location Code to default return location
        PurchaseHeaderFunctions_LC.SetDefaultReturnLocation(PurchaseHeader, IsHandled);
    end;

    [EventSubscriber(ObjectType::Table, Database::"Purchase Header", OnValidateOrderAddressCodeOnBeforeUpdateLocationCode, '', false, false)]
    local procedure OnValidateOrderAddressCodeOnBeforeUpdateLocationCode_FN(var PurchaseHeader: Record "Purchase Header"; var xPurchaseHeader: Record "Purchase Header"; CurrentFieldNo: Integer; var IsHandled: Boolean)
    var
        PurchaseHeaderFunctions_LC: Codeunit "BET FN Purchase Header Funcs";
    begin
        // [cronus-object-functions] Update Location Code to default return location
        PurchaseHeaderFunctions_LC.SetDefaultReturnLocation(PurchaseHeader, IsHandled);
    end;

    [EventSubscriber(ObjectType::Table, Database::"Purchase Header", OnBeforeUpdatePurchLineAmounts, '', false, false)]
    local procedure OnBeforeUpdatePurchLineAmounts(PurchaseHeader: Record "Purchase Header"; xPurchaseHeader: Record "Purchase Header"; CurrentFieldNo: Integer; var IsHandled: Boolean)
    var
        PurchaseHeaderFunctions_LC: Codeunit "BET FN Purchase Header Funcs";
    begin
        //[cronus-object-functions] Skip update amounts on purchase line for performance reasons.
        // #todo wird zu OnValidateVATBaseAmountPercOnBeforeUpdatePurchAmountLines() in BC16
        PurchaseHeaderFunctions_LC.SkipUpdateAmounts(PurchaseHeader, xPurchaseHeader, CurrentFieldNo, IsHandled);
    end;

    [EventSubscriber(ObjectType::Table, Database::"Purchase Header", OnRecreatePurchLinesOnBeforeTempPurchLineInsert, '', false, false)]
    local procedure OnRecreatePurchLinesOnBeforeTempPurchLineInsert_FN(var TempPurchaseLine: Record "Purchase Line" temporary; PurchaseLine: Record "Purchase Line")
    var
        CommissionMgt_LC: Codeunit "BET FN Commission Mgt";
    begin
        // [commission] Copy commission lines for Purchase line to single instance codeunit with global buffer.
        CommissionMgt_LC.SavePurchLineCommissionLinesInBuffer(TempPurchaseLine);
    end;

    [EventSubscriber(ObjectType::Table, Database::"Purchase Header", OnAfterRecreatePurchLine, '', false, false)]
    local procedure OnAfterRecreatePurchLine_FN(var PurchLine: Record "Purchase Line"; var TempPurchLine: Record "Purchase Line" temporary)
    var
        CommissionMgt_LC: Codeunit "BET FN Commission Mgt";
    begin
        // [commission] Rewrite commission lines for purchase line from single instance codeunit with global buffer.
        CommissionMgt_LC.RewritePurchLineCommissionLinesFromBuffer(TempPurchLine, PurchLine);
    end;

    [EventSubscriber(ObjectType::Table, Database::"Purchase Header", OnBeforeRecreatePurchLines, '', false, false)]
    local procedure OnBeforeRecreatePurchLines_FN(var PurchHeader: Record "Purchase Header")
    var
        DocCommissionLineBuffer_LC: Codeunit "BET FN Document Comm Ln Buf";
    begin
        // [commission] Clear single instance buffer before RecreatePurchLines().
        DocCommissionLineBuffer_LC.ClearBuffer();
    end;

    [EventSubscriber(ObjectType::Table, Database::"Purchase Header", OnBeforeGetNextArchiveDocOccurrenceNo, '', false, false)]
    local procedure OnBeforeGetNextArchiveDocOccurrenceNo(var PurchaseHeader: Record "Purchase Header"; var IsHandled: Boolean)
    begin
        if IsHandled then
            exit;
        // Don't lock temporary Purchase Header Archive, Doc. Occurence No. is not needed anyway
        IsHandled := PurchaseHeader.IsTemporary();
    end;

    [EventSubscriber(ObjectType::Table, Database::"Purchase Header", OnAfterValidateEvent, 'Purchaser Code', false, false)]
    local procedure OnAfterValidatePurchaserCode(var Rec: Record "Purchase Header"; var xRec: Record "Purchase Header"; CurrFieldNo: Integer)
    begin
        Rec.UpdatePurchLines(CopyStr(Rec.FieldCaption("Purchaser Code"), 1, 100), CurrFieldNo <> 0);
    end;
}

