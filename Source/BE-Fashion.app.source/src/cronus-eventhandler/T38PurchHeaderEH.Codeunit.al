codeunit 5407811 T_38_PurchHeader_EH
{
    // beterna USC 28.04.2017 Datensätze in Purchase Header Extended-Tabelle mit anlegen und löschen (#901)
    // beterna FD 23.05.2017  Eventsubscriber OnAfterValidateAgencyCity_FN und OnAfterValidateAgencyPostCode_FN in COD5407821 ausgelagert (Purchase Header Extended)
    // beterna USC 01.02.2018 - Auslagerungen aus T36 im Rahmen des Upgrades auf NAV 2018
    // beterna MTH 12.03.18 Provisionsfunktionen
    // beterna KWE 23.08.2019 - "OnBeforeValidateEmptySellToCustomerAndLocation_FN", "OnAfterValidateExpectedReceiptDate",
    //                          "OnAfterValidateLeadTimeCalculation", "OnBeforeValidateDocumentDate", "OnUpdatePurchLinesByChangedFieldName",
    //                          "OnBeforeValidateDueDate", "OnBeforeValidateVendorOrderNo", "OnAfterUpdateInboundWhseHandlingTime_FN",
    //                          "OnValidatePaymentTermsCodeBeforeValidateDueDate_FN", "OnValidatePaymentTermsCodeOnBeforeCalcDueDate",
    //                          "OnValidatePaymentTermsCodeOnBeforeCalcPmtDiscDate", "OnValidatePaymentTermsCodeOnBeforeValidateDueDateWhenEmpty_FN" angelegt
    // beterna KWE 07.01.2020 - Events aus bc15cu2 übernommen


    trigger OnRun()
    begin
    end;

    [EventSubscriber(ObjectType::Table, Database::"Purchase Header", 'OnAfterInsertEvent', '', false, false)]
    local procedure OnAfterInsertEvent_FN(var Rec: Record "Purchase Header"; RunTrigger: Boolean)
    var
        PurchaseHeaderExtended_LT: Record "Purchase Header Extended";
    begin
        // beterna USC 28.04.2017 (#901)...
        if not Rec.IsTemporary() then
            PurchaseHeaderExtended_LT.InsertPurchHeaderExtFromPurchHeader(Rec);
    end;

    [EventSubscriber(ObjectType::Table, Database::"Purchase Header", 'OnBeforeDeleteEvent', '', false, false)]
    local procedure OnBeforeDeleteEvent_FN(var Rec: Record "Purchase Header"; RunTrigger: Boolean)
    var
        PurchaseHeaderFunctions_LC: Codeunit "Purchase Header Functions";
        PurchOrderSplitMgt_LC: Codeunit "Purch. Order Split Mgt.";
    begin
        // beterna SKe 04.09.2019
        if not Rec.IsTemporary() then
            if RunTrigger then begin
                // Set "Deleted Manually" on record
                PurchaseHeaderFunctions_LC.SetDeletedManually(Rec);

                // Split Order Verarbeitung nach Löschen einer EK-Bestellung
                PurchOrderSplitMgt_LC.ProcessSplitHeaderOnPurchHeaderDelete(Rec);

                // Reset consignment invoice entries
                PurchaseHeaderFunctions_LC.ResetConsignmentInvoice_FN(Rec);
            end;
    end;

    [EventSubscriber(ObjectType::Table, Database::"Purchase Header", 'OnAfterDeleteEvent', '', false, false)]
    local procedure OnAfterDeleteEvent_FN(var Rec: Record "Purchase Header"; RunTrigger: Boolean)
    var
        PurchaseHeaderExtended_LT: Record "Purchase Header Extended";
        CommissionMgt_LC: Codeunit "Commission Mgt.";
        ICPostingMgt_LC: Codeunit "IC Posting Mgt.";
        ININVOICMgt_LC: Codeunit "IN INVOIC Mgt.";
    begin
        // beterna USC 28.04.2017 (#901)...
        if not Rec.IsTemporary() then begin
            PurchaseHeaderExtended_LT.DeletePurchHeaderExtFromPurchHeader(Rec);

            if RunTrigger then begin
                // beterna MTH 12.03.18...
                if (Rec."Document Type" = Rec."Document Type"::Invoice) then begin
                    Clear(CommissionMgt_LC);
                    CommissionMgt_LC.ResetCommissionHeaderClosed(1, Rec."No.");
                end;
                // ...beterna MTH 12.03.18

                // [IC] Verknüpfter Verkaufsauftrag löschen, wenn Einkaufsbestellung gelöscht wird
                ICPostingMgt_LC.SendICPurchOrderOnPurchHeaderDelete(Rec);

                // [EDI] Verknüpfung zu IN INVOIC (Ursprungsbeleg) aufheben.
                ININVOICMgt_LC.UpdateINVOICOnPurchHeaderDelete(Rec);
            end;
        end;
    end;

    [EventSubscriber(ObjectType::Table, Database::"Purchase Header", 'OnAfterValidateEvent', 'Buy-from Vendor No.', false, false)]
    local procedure OnAfterValidateBuyFromVendor_FN(var Rec: Record "Purchase Header"; var xRec: Record "Purchase Header"; CurrFieldNo: Integer)
    var
        VendorTypeMgt_LC: Codeunit "Vendor Type Mgt.";
    begin
        VendorTypeMgt_LC.OnAfterValidateBuyFromVendor(Rec, xRec, CurrFieldNo);
    end;

    [EventSubscriber(ObjectType::Table, Database::"Purchase Header", 'OnAfterValidateEvent', 'Agency No.', false, false)]
    local procedure OnAfterValidateAgencyNo_FN(var Rec: Record "Purchase Header"; var xRec: Record "Purchase Header"; CurrFieldNo: Integer)
    var
        VendorTypeMgt_LC: Codeunit "Vendor Type Mgt.";
    begin
        VendorTypeMgt_LC.OnAfterValidateAgencyNo(Rec, xRec, CurrFieldNo);
    end;

    [EventSubscriber(ObjectType::Table, Database::"Purchase Header", 'OnAfterValidateEvent', 'Factory No.', false, false)]
    local procedure OnAfterValidateFactoryNo_FN(var Rec: Record "Purchase Header"; var xRec: Record "Purchase Header"; CurrFieldNo: Integer)
    var
        VendorTypeMgt_LC: Codeunit "Vendor Type Mgt.";
    begin
        VendorTypeMgt_LC.OnAfterValidateFactoryNo(Rec, xRec, CurrFieldNo);
    end;

    [EventSubscriber(ObjectType::Table, Database::"Purchase Header", 'OnAfterInitRecord', '', false, false)]
    local procedure OnAfterInitRecord_FN(var PurchHeader: Record "Purchase Header")
    var
        PurchaseHeaderFunctions_LC: Codeunit "Purchase Header Functions";
    begin
        // beterna USC 01.02.2018
        PurchaseHeaderFunctions_LC.InitPurchaseHeader_FN(PurchHeader);
    end;

    [EventSubscriber(ObjectType::Table, Database::"Purchase Header", 'OnAfterValidateEvent', 'Expected Receipt Date', false, false)]
    local procedure OnAfterValidateExpectedReceiptDate(var Rec: Record "Purchase Header"; var xRec: Record "Purchase Header"; CurrFieldNo: Integer)
    var
        PurchaseHeaderFunctions_LC: Codeunit "Purchase Header Functions";
    begin
        // beterna KWE 23.08.2019
        PurchaseHeaderFunctions_LC.OnAfterValidateExpectedReceiptDate_FN(Rec, xRec, CurrFieldNo);
    end;

    [EventSubscriber(ObjectType::Table, Database::"Purchase Header", 'OnAfterValidateEvent', 'Lead Time Calculation', false, false)]
    local procedure OnAfterValidateLeadTimeCalculation(var Rec: Record "Purchase Header"; var xRec: Record "Purchase Header"; CurrFieldNo: Integer)
    var
        PurchaseHeaderFunctions_LC: Codeunit "Purchase Header Functions";
    begin
        // beterna KWE 23.08.2019
        PurchaseHeaderFunctions_LC.OnAfterValidateLeadTimeCalculation_FN(Rec, xRec, CurrFieldNo);
    end;

    [EventSubscriber(ObjectType::Table, Database::"Purchase Header", 'OnBeforeValidateEvent', 'Document Date', false, false)]
    local procedure OnBeforeValidateDocumentDate(var Rec: Record "Purchase Header"; var xRec: Record "Purchase Header"; CurrFieldNo: Integer)
    var
        PurchaseHeaderFunctions_LC: Codeunit "Purchase Header Functions";
    begin
        // beterna KWE 23.08.2019
        PurchaseHeaderFunctions_LC.OnBeforeValidateDocumentDate_FN(Rec, xRec, CurrFieldNo);
    end;

    [EventSubscriber(ObjectType::Table, Database::"Purchase Header", 'OnUpdatePurchLinesByChangedFieldName', '', false, false)]
    local procedure OnUpdatePurchLinesByChangedFieldName(PurchHeader: Record "Purchase Header"; var PurchLine: Record "Purchase Line"; ChangedFieldName: Text[100]; ChangedFieldNo: Integer)
    var
        PurchaseHeaderFunctions_LC: Codeunit "Purchase Header Functions";
    begin
        // beterna KWE 23.08.2019
        PurchaseHeaderFunctions_LC.OnUpdatePurchLinesByChangedFieldName_FN(PurchHeader, PurchLine, ChangedFieldName, ChangedFieldNo);
    end;

    [EventSubscriber(ObjectType::Table, Database::"Purchase Header", 'OnBeforeValidateEvent', 'Due Date', false, false)]
    local procedure OnBeforeValidateDueDate(var Rec: Record "Purchase Header"; var xRec: Record "Purchase Header"; CurrFieldNo: Integer)
    var
        PurchaseHeaderFunctions_LC: Codeunit "Purchase Header Functions";
    begin
        // beterna KWE 23.08.2019
        PurchaseHeaderFunctions_LC.OnBeforeValidateDueDate_FN(Rec, xRec, CurrFieldNo);
    end;

    [EventSubscriber(ObjectType::Table, Database::"Purchase Header", 'OnBeforeValidateEvent', 'Vendor Order No.', false, false)]
    local procedure OnBeforeValidateVendorOrderNo(var Rec: Record "Purchase Header"; var xRec: Record "Purchase Header"; CurrFieldNo: Integer)
    var
        PurchaseHeaderFunctions_LC: Codeunit "Purchase Header Functions";
    begin
        // beterna KWE 23.08.2019
        PurchaseHeaderFunctions_LC.OnBeforeValidateVendorOrderNo_FN(Rec, xRec, CurrFieldNo);
    end;

    [EventSubscriber(ObjectType::Table, Database::"Purchase Header", 'OnAfterUpdateInboundWhseHandlingTime', '', false, false)]
    local procedure OnAfterUpdateInboundWhseHandlingTime(var PurchaseHeader: Record "Purchase Header"; CurrentFieldNo: Integer)
    var
        PurchaseHeaderFunctions_LC: Codeunit "Purchase Header Functions";
    begin
        // beterna KWE 23.08.2019
        PurchaseHeaderFunctions_LC.OnAfterUpdateInboundWhseHandlingTime_FN(PurchaseHeader, CurrentFieldNo);
    end;

    [EventSubscriber(ObjectType::Table, Database::"Purchase Header", 'OnValidatePaymentTermsCodeOnBeforeValidateDueDate', '', false, false)]
    local procedure OnValidatePaymentTermsCodeOnBeforeValidateDueDate(var PurchaseHeader: Record "Purchase Header"; xPurchaseHeader: Record "Purchase Header"; CurrentFieldNo: Integer; var IsHandled: Boolean)
    var
        PurchaseHeaderFunctions_LC: Codeunit "Purchase Header Functions";
    begin
        // beterna KWE 23.08.2019
        PurchaseHeaderFunctions_LC.OnValidatePaymentTermsCodeOnBeforeValidateDueDate_FN(PurchaseHeader, xPurchaseHeader, CurrentFieldNo, IsHandled);
    end;

    [EventSubscriber(ObjectType::Table, Database::"Purchase Header", 'OnValidatePaymentTermsCodeOnBeforeCalcDueDate', '', false, false)]
    local procedure OnValidatePaymentTermsCodeOnBeforeCalcDueDate(var PurchaseHeader: Record "Purchase Header"; var xPurchaseHeader: Record "Purchase Header"; CalledByFieldNo: Integer; CallingFieldNo: Integer; var IsHandled: Boolean)
    var
        PurchaseHeaderFunctions_LC: Codeunit "Purchase Header Functions";
    begin
        // beterna KWE 23.08.2019
        PurchaseHeaderFunctions_LC.OnValidatePaymentTermsCodeOnBeforeCalcDueDate_FN(PurchaseHeader, xPurchaseHeader, CalledByFieldNo, CallingFieldNo, IsHandled);
    end;

    [EventSubscriber(ObjectType::Table, Database::"Purchase Header", 'OnValidatePaymentTermsCodeOnBeforeCalcPmtDiscDate', '', false, false)]
    local procedure OnValidatePaymentTermsCodeOnBeforeCalcPmtDiscDate(var PurchaseHeader: Record "Purchase Header"; var xPurchaseHeader: Record "Purchase Header"; CalledByFieldNo: Integer; CallingFieldNo: Integer; var IsHandled: Boolean)
    var
        PurchaseHeaderFunctions_LC: Codeunit "Purchase Header Functions";
    begin
        // beterna KWE 23.08.2019
        PurchaseHeaderFunctions_LC.OnValidatePaymentTermsCodeOnBeforeCalcPmtDiscDate_FN(PurchaseHeader, xPurchaseHeader, CalledByFieldNo, CallingFieldNo, IsHandled);
    end;

    [EventSubscriber(ObjectType::Table, Database::"Purchase Header", 'OnValidatePaymentTermsCodeOnBeforeValidateDueDateWhenBlank', '', false, false)]
    local procedure OnValidatePaymentTermsCodeOnBeforeValidateDueDateWhenBlank(var PurchaseHeader: Record "Purchase Header"; xPurchaseHeader: Record "Purchase Header"; CurrentFieldNo: Integer; var IsHandled: Boolean)
    var
        PurchaseHeaderFunctions_LC: Codeunit "Purchase Header Functions";
    begin
        // beterna KWE 23.08.2019
        PurchaseHeaderFunctions_LC.OnValidatePaymentTermsCodeOnBeforeValidateDueDateWhenBlank_FN(PurchaseHeader, xPurchaseHeader, CurrentFieldNo, IsHandled);
    end;

    [EventSubscriber(ObjectType::Table, Database::"Purchase Header", 'OnAfterCopyBuyFromVendorFieldsFromVendor', '', false, false)]
    local procedure OnAfterCopyBuyFromVendorFieldsFromVendor_FN(var PurchaseHeader: Record "Purchase Header"; Vendor: Record Vendor; xPurchaseHeader: Record "Purchase Header")
    var
        PurchaseHeaderFunctions_LC: Codeunit "Purchase Header Functions";
    begin
        // beterna SKe 20.09.2019
        // Set "Supplier Condition"
        PurchaseHeaderFunctions_LC.SetSupplierCondition(PurchaseHeader, Vendor);
    end;

    [EventSubscriber(ObjectType::Table, Database::"Purchase Header", 'OnBeforeUpdateLocationCode', '', false, false)]
    local procedure OnBeforeUpdateLocationCode_FN(var PurchaseHeader: Record "Purchase Header"; LocationCode: Code[10]; var IsHandled: Boolean)
    var
        PurchaseHeaderFunctions_LC: Codeunit "Purchase Header Functions";
    begin
        // beterna SKe 20.09.2019
        // Update Location Code to default return location
        PurchaseHeaderFunctions_LC.SetDefaultReturnLocation(PurchaseHeader, IsHandled);
    end;

    [EventSubscriber(ObjectType::Table, Database::"Purchase Header", 'OnValidateOrderAddressCodeOnBeforeUpdateLocationCode', '', false, false)]
    local procedure OnValidateOrderAddressCodeOnBeforeUpdateLocationCode_FN(var PurchaseHeader: Record "Purchase Header"; var xPurchaseHeader: Record "Purchase Header"; CurrentFieldNo: Integer; var IsHandled: Boolean)
    var
        PurchaseHeaderFunctions_LC: Codeunit "Purchase Header Functions";
    begin
        // beterna SKe 30.09.2019
        // Update Location Code to default return location
        PurchaseHeaderFunctions_LC.SetDefaultReturnLocation(PurchaseHeader, IsHandled);
    end;

    [EventSubscriber(ObjectType::Table, Database::"Purchase Header", 'OnBeforeUpdatePurchLineAmounts', '', false, false)]
    local procedure OnBeforeUpdatePurchLineAmounts(PurchaseHeader: Record "Purchase Header"; xPurchaseHeader: Record "Purchase Header"; CurrentFieldNo: Integer; var IsHandled: Boolean)
    var
        PurchaseHeaderFunctions_LC: Codeunit "Purchase Header Functions";
    begin
        // beterna SKe 30.09.2019
        // Skip update amounts on purchase line for performance reasons
        // #todo wird zu OnValidateVATBaseAmountPercOnBeforeUpdatePurchAmountLines() in BC16
        PurchaseHeaderFunctions_LC.SkipUpdateAmounts(PurchaseHeader, xPurchaseHeader, CurrentFieldNo, IsHandled);
    end;

    [EventSubscriber(ObjectType::Table, Database::"Purchase Header", 'OnRecreatePurchLinesOnBeforeTempPurchLineInsert', '', false, false)]
    local procedure OnRecreatePurchLinesOnBeforeTempPurchLineInsert_FN(var TempPurchaseLine: Record "Purchase Line" temporary; PurchaseLine: Record "Purchase Line")
    var
        CommissionMgt_LC: Codeunit "Commission Mgt.";
    begin
        // beterna SKe 06.02.2020
        // copy commission lines for Purchase line to single instance codeunit with global buffer
        CommissionMgt_LC.SavePurchLineCommissionLinesInBuffer(TempPurchaseLine);
    end;

    [EventSubscriber(ObjectType::Table, Database::"Purchase Header", 'OnAfterRecreatePurchLine', '', false, false)]
    local procedure OnAfterRecreatePurchLine_FN(var PurchLine: Record "Purchase Line"; var TempPurchLine: Record "Purchase Line" temporary)
    var
        CommissionMgt_LC: Codeunit "Commission Mgt.";
    begin
        // beterna SKe 06.02.2020
        // rewrite commission lines for purchase line from single instance codeunit with global buffer
        CommissionMgt_LC.RewritePurchLineCommissionLinesFromBuffer(TempPurchLine, PurchLine);
    end;

    [EventSubscriber(ObjectType::Table, Database::"Purchase Header", 'OnBeforeRecreatePurchLines', '', false, false)]
    local procedure OnBeforeRecreatePurchLines_FN(var PurchHeader: Record "Purchase Header")
    var
        DocCommissionLineBuffer_LC: Codeunit "Doc. Commission Line Buffer";
    begin
        // beterna SKe 06.02.2020
        // clear single instance buffer before RecreatePurchLines()
        DocCommissionLineBuffer_LC.ClearBuffer();
    end;


}

