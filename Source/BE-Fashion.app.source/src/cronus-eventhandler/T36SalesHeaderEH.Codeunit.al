codeunit 5407803 T_36_SalesHeader_EH
{
    // beterna USC 25.04.2017 Datensätze in Sales Header Extended-Tabelle mit anlegen und löschen (#901)
    // beterna USC 01.02.2018 - Auslagerungen aus T36 im Rahmen des Upgrades auf NAV 2018
    // beterna SFI 13.08.18 new OnBeforeModifyEvent_FN
    // beterna CLI 02.11.2018 #1183 Fct. OnAfterModifyEvent_FN deleted
    // beterna KWE 20.08.2019 - "OnBeforeDelete", "OnAfterValidatePromisedDeliveryDate", "OnAfterValidateShiptoCountryRegionCode",
    //                          "OnAfterValidateDocumentDate", "OnAfterValidateShipmentMethodCode", "OnAfterValidateOrderDate",
    //                          "OnAfterValidateShiptoCode", "OnAfterValidateDueDate", "OnAfterValidateShipmentDate",
    //                          "OnValidatePaymentTermsCodeOnBeforeCalcDueDate", "OnValidatePaymentTermsCodeOnBeforeCalcPmtDiscDate",
    //                          "OnValidatePaymentTermsCodeOnBeforeValidateDueDate_FN", "OnValidatePaymentTermsCodeOnBeforeValidateDueDateWhenEmpty_FN" angelegt
    // beterna KWE 07.01.2020 - Events aus bc15cu2 übernommen


    trigger OnRun()
    begin
    end;

    [EventSubscriber(ObjectType::Table, Database::"Sales Header", 'OnAfterInsertEvent', '', false, false)]
    local procedure OnAfterInsertEvent_FN(var Rec: Record "Sales Header"; RunTrigger: Boolean)
    var
        SalesHeaderExtended_LT: Record "Sales Header Extended";
    begin
        if not Rec.IsTemporary() then
            // beterna USC 25.04.2017 Insert Sales Header Extension (#901)
            SalesHeaderExtended_LT.InsertSalesHeaderExtFromSalesHeader(Rec);
    end;

    [EventSubscriber(ObjectType::Table, Database::"Sales Header", 'OnBeforeDeleteEvent', '', false, false)]
    local procedure OnBeforeDeleteEvent_FN(var Rec: Record "Sales Header"; RunTrigger: Boolean)
    var
        SalesHeaderFunctions_LC: Codeunit "Sales Header Functions";
    begin
        if RunTrigger then
            // beterna SKe 02.09.2019 Set "Deleted Manually" on record
            SalesHeaderFunctions_LC.SetDeletedManually(Rec);
    end;

    [EventSubscriber(ObjectType::Table, Database::"Sales Header", 'OnAfterDeleteEvent', '', false, false)]
    local procedure OnAfterDeleteEvent_FN(var Rec: Record "Sales Header"; RunTrigger: Boolean)
    var
        SalesHeaderExtended_LT: Record "Sales Header Extended";
        CommissionMgt_LC: Codeunit "Commission Mgt.";
        ICPostingMgt_LC: Codeunit "IC Posting Mgt.";
    begin
        if not Rec.IsTemporary() then begin
            // beterna USC 25.04.2017 Delete sales header extension (#901)
            SalesHeaderExtended_LT.DeleteSalesHeaderExtFromSalesHeader(Rec);

            if RunTrigger then begin
                // beterna MTH 12.03.18 Set "commission calculation header" status to closed
                if (Rec."Document Type" = Rec."Document Type"::"Credit Memo") then
                    CommissionMgt_LC.ResetCommissionHeaderClosed(2, Rec."No.");

                // beterna SKe 04.09.2019 [IC] Verknüpfte Einkaufsbestellung löschen, wenn Verkaufsauftrag gelöscht wird
                if RunTrigger then
                    ICPostingMgt_LC.SendICSalesOrderOnSalesHeaderDelete(Rec);
            end;
        end;
    end;

    [EventSubscriber(ObjectType::Table, Database::"Sales Header", 'OnAfterValidateEvent', 'Customer Block Reason Code', false, false)]
    local procedure OnAfterValidateBlockReason_FN(var Rec: Record "Sales Header"; var xRec: Record "Sales Header"; CurrFieldNo: Integer)
    var
        CustomerBlockReasonMgt_LC: Codeunit "Customer Block Reason Mgt.";
    begin
        // Create change log entry
        CustomerBlockReasonMgt_LC.OnAfterValidateSalesHeaderBlockReason_FN(Rec, xRec, CurrFieldNo);
    end;

    [EventSubscriber(ObjectType::Table, Database::"Sales Header", 'OnAfterInitRecord', '', false, false)]
    local procedure OnAfterInitRecord_FN(var SalesHeader: Record "Sales Header")
    var
        SalesHeaderFunctions_LC: Codeunit "Sales Header Functions";
    begin
        // beterna USC 01.02.2018 initialize FN fields on new sales header
        SalesHeaderFunctions_LC.InitSalesHeader_FN(SalesHeader);
    end;

    [EventSubscriber(ObjectType::Table, Database::"Sales Header", 'OnUpdateSalesLineByChangedFieldName', '', false, false)]
    local procedure OnUpdateSalesLineByChangedFieldName_FN(SalesHeader: Record "Sales Header"; var SalesLine: Record "Sales Line"; ChangedFieldName: Text[100])
    var
        SalesHeaderFunctions_LC: Codeunit "Sales Header Functions";
    begin
        // beterna USC 01.02.2018 update sales line fields with values from sales header
        SalesHeaderFunctions_LC.UpdateSalesLineByChangedFieldName_FN(SalesHeader, SalesLine, ChangedFieldName);
    end;

    [EventSubscriber(ObjectType::Table, Database::"Sales Header", 'OnBeforeModifyEvent', '', false, false)]
    local procedure OnBeforeModifyEvent_FN(var Rec: Record "Sales Header"; var xRec: Record "Sales Header"; RunTrigger: Boolean)
    var
        SalesHeaderFunctions_LC: Codeunit "Sales Header Functions";
    begin
        // beterna SFI 13.08.18 set modification fields
        if RunTrigger then
            SalesHeaderFunctions_LC.SetModificationFieldsOnSalesHeader_FN(Rec);
    end;

    [EventSubscriber(ObjectType::Table, Database::"Sales Header", 'OnAfterValidateEvent', 'Promised Delivery Date', false, false)]
    local procedure OnAfterValidatePromisedDeliveryDate(var Rec: Record "Sales Header"; var xRec: Record "Sales Header"; CurrFieldNo: Integer)
    var
        SalesHeaderFunctions_LC: Codeunit "Sales Header Functions";
    begin
        // beterna KWE 20.08.2019
        // validate "Shipmend Date" with "Promised Delivery Date"
        SalesHeaderFunctions_LC.OnAfterValidatePromisedDeliveryDate_FN(Rec, xRec, CurrFieldNo);
    end;

    [EventSubscriber(ObjectType::Table, Database::"Sales Header", 'OnAfterValidateEvent', 'Ship-to Country/Region Code', false, false)]
    local procedure OnAfterValidateShiptoCountryRegionCode(var Rec: Record "Sales Header"; var xRec: Record "Sales Header"; CurrFieldNo: Integer)
    var
        SalesHeaderFunctions_LC: Codeunit "Sales Header Functions";
    begin
        // beterna KWE 20.08.2019
        // update "Ship-to Country/Region Code" on sales line
        SalesHeaderFunctions_LC.OnAfterValidateShiptoCountryRegionCode_FN(Rec, xRec, CurrFieldNo);
    end;

    [EventSubscriber(ObjectType::Table, Database::"Sales Header", 'OnAfterValidateEvent', 'Document Date', false, false)]
    local procedure OnAfterValidateDocumentDate(var Rec: Record "Sales Header"; var xRec: Record "Sales Header"; CurrFieldNo: Integer)
    var
        SalesHeaderFunctions_LC: Codeunit "Sales Header Functions";
    begin
        // beterna KWE 20.08.2019
        // validate "Valuta Days"
        SalesHeaderFunctions_LC.OnAfterValidateDocumentDate_FN(Rec, xRec, CurrFieldNo);
    end;

    [EventSubscriber(ObjectType::Table, Database::"Sales Header", 'OnAfterValidateEvent', 'Shipment Method Code', false, false)]
    local procedure OnAfterValidateShipmentMethodCode(var Rec: Record "Sales Header"; var xRec: Record "Sales Header"; CurrFieldNo: Integer)
    var
        SalesHeaderFunctions_LC: Codeunit "Sales Header Functions";
    begin
        // beterna KWE 20.08.2019
        // validate "Valuta Days"
        SalesHeaderFunctions_LC.OnAfterValidateShipmentMethodCode_FN(Rec, xRec, CurrFieldNo);
    end;

    [EventSubscriber(ObjectType::Table, Database::"Sales Header", 'OnAfterValidateEvent', 'Order Date', false, false)]
    local procedure OnAfterValidateOrderDate(var Rec: Record "Sales Header"; var xRec: Record "Sales Header"; CurrFieldNo: Integer)
    var
        SalesHeaderFunctions_LC: Codeunit "Sales Header Functions";
    begin
        // beterna KWE 20.08.2019
        // update "Order Date" on sales line
        SalesHeaderFunctions_LC.OnAfterValidateOrderDate_FN(Rec, xRec, CurrFieldNo);
    end;

    [EventSubscriber(ObjectType::Table, Database::"Sales Header", 'OnAfterValidateEvent', 'Ship-to Code', false, false)]
    local procedure OnAfterValidateShiptoCode(var Rec: Record "Sales Header"; var xRec: Record "Sales Header"; CurrFieldNo: Integer)
    var
        SalesHeaderFunctions_LC: Codeunit "Sales Header Functions";
    begin
        // beterna KWE 20.08.2019
        // update "Ship-to Code" on sales line
        SalesHeaderFunctions_LC.OnAfterValidateShiptoCode_FN(Rec, xRec, CurrFieldNo);
    end;

    [EventSubscriber(ObjectType::Table, Database::"Sales Header", 'OnAfterValidateEvent', 'Due Date', false, false)]
    local procedure OnAfterValidateDueDate(var Rec: Record "Sales Header"; var xRec: Record "Sales Header"; CurrFieldNo: Integer)
    var
        SalesHeaderFunctions_LC: Codeunit "Sales Header Functions";
    begin
        // beterna KWE 20.08.2019
        // update "Due Date" on sales line
        SalesHeaderFunctions_LC.OnAfterValidateDueDate_FN(Rec, xRec, CurrFieldNo);
    end;

    [EventSubscriber(ObjectType::Table, Database::"Sales Header", 'OnAfterValidateEvent', 'Shipment Date', false, false)]
    local procedure OnAfterValidateShipmentDate(var Rec: Record "Sales Header"; var xRec: Record "Sales Header"; CurrFieldNo: Integer)
    var
        SalesHeaderFunctions_LC: Codeunit "Sales Header Functions";
    begin
        // beterna KWE 20.08.2019
        // validate "Valuta Days"
        SalesHeaderFunctions_LC.OnAfterValidateShipmentDate_FN(Rec, xRec, CurrFieldNo);
    end;

    [EventSubscriber(ObjectType::Table, Database::"Sales Header", 'OnValidatePaymentTermsCodeOnBeforeCalcDueDate', '', false, false)]
    local procedure OnValidatePaymentTermsCodeOnBeforeCalcDueDate(var SalesHeader: Record "Sales Header"; var xSalesHeader: Record "Sales Header"; CalledByFieldNo: Integer; CallingFieldNo: Integer; var IsHandled: Boolean)
    var
        SalesHeaderFunctions_LC: Codeunit "Sales Header Functions";
    begin
        // beterna KWE 20.08.2019
        // "Due Date"-calculation using payment terms
        SalesHeaderFunctions_LC.OnValidatePaymentTermsCodeOnBeforeCalcDueDate_FN(SalesHeader, xSalesHeader, CalledByFieldNo, CallingFieldNo, IsHandled);
    end;

    [EventSubscriber(ObjectType::Table, Database::"Sales Header", 'OnValidatePaymentTermsCodeOnBeforeCalcPmtDiscDate', '', false, false)]
    local procedure OnValidatePaymentTermsCodeOnBeforeCalcPmtDiscDate(var SalesHeader: Record "Sales Header"; var xSalesHeader: Record "Sales Header"; CalledByFieldNo: Integer; CallingFieldNo: Integer; var IsHandled: Boolean)
    var
        SalesHeaderFunctions_LC: Codeunit "Sales Header Functions";
    begin
        // beterna KWE 20.08.2019
        // "Due Date"-calculation using payment terms
        SalesHeaderFunctions_LC.OnValidatePaymentTermsCodeOnBeforeCalcPmtDiscDate_FN(SalesHeader, xSalesHeader, CalledByFieldNo, CallingFieldNo, IsHandled);
    end;

    [EventSubscriber(ObjectType::Table, Database::"Sales Header", 'OnValidatePaymentTermsCodeOnBeforeValidateDueDate', '', false, false)]
    local procedure OnValidatePaymentTermsCodeOnBeforeValidateDueDate(var SalesHeader: Record "Sales Header"; xSalesHeader: Record "Sales Header"; CurrentFieldNo: Integer; var IsHandled: Boolean)
    var
        SalesHeaderFunctions_LC: Codeunit "Sales Header Functions";
    begin
        // beterna KWE 20.08.2019
        // "Due Date"-calculation using payment terms
        SalesHeaderFunctions_LC.OnValidatePaymentTermsCodeOnBeforeValidateDueDate_FN(SalesHeader, xSalesHeader, CurrentFieldNo, IsHandled);
    end;

    [EventSubscriber(ObjectType::Table, Database::"Sales Header", 'OnValidatePaymentTermsCodeOnBeforeValidateDueDateWhenBlank', '', false, false)]
    local procedure OnValidatePaymentTermsCodeOnBeforeValidateDueDateWhenBlank_FN(var SalesHeader: Record "Sales Header"; xSalesHeader: Record "Sales Header"; CurrentFieldNo: Integer; var IsHandled: Boolean)
    var
        SalesHeaderFunctions_LC: Codeunit "Sales Header Functions";
    begin
        // beterna KWE 20.08.2019
        // "Due Date"-calculation using payment terms
        SalesHeaderFunctions_LC.OnValidatePaymentTermsCodeOnBeforeValidateDueDate_FN(SalesHeader, xSalesHeader, CurrentFieldNo, IsHandled);
    end;

    [EventSubscriber(ObjectType::Table, Database::"Sales Header", 'OnAfterCheckSellToCust', '', false, false)]
    local procedure OnAfterCheckSellToCust_FN(var SalesHeader: Record "Sales Header"; xSalesHeader: Record "Sales Header"; Customer: Record Customer)
    var
        SalesHeaderFunctions_LC: Codeunit "Sales Header Functions";
    begin
        // beterna SKe 02.09.2019
        // Set transfer customer fields
        SalesHeaderFunctions_LC.SetTransferCustomerFields(SalesHeader, Customer);

        // Set "Customer Block Reason Code"
        SalesHeaderFunctions_LC.SetBlockReasonFromCustomer(SalesHeader, Customer);

        // Set "Block Order"
        SalesHeaderFunctions_LC.SetBlockOrderFromCustomer(SalesHeader, Customer);

        // Set "Priority"
        SalesHeaderFunctions_LC.SetPriorityFromCustomer(SalesHeader, Customer);

        // Set "Customer Type"
        SalesHeaderFunctions_LC.SetCustomerTypeFromCustomer(SalesHeader, Customer);

        // Set "Business Type"
        SalesHeaderFunctions_LC.SetBusinessTypeFromCustomer(SalesHeader, Customer);

        // Set "Invoice Copies" #deprecated
        SalesHeaderFunctions_LC.SetInvoiceSettingsFromCustomer(SalesHeader, Customer);

        // Set "Agent No."
        SalesHeaderFunctions_LC.SetAgentNoFromCustomer(SalesHeader, Customer);

        // Set "Supplier Condition"
        SalesHeaderFunctions_LC.SetSupplierConditionFromCustomer(SalesHeader, Customer);

        // Set "Def. Ship-To-Address"
        SalesHeaderFunctions_LC.SetDefShipToAddrFromCustomer(SalesHeader, Customer);

        // Set "Ship-to Country/Region Code"
        // SalesHeaderFunctions_LC.SetShipToCountryRegionCodeFromCustomer(SalesHeader,Customer);

        // Set whse ship settings.
        SalesHeaderFunctions_LC.SetWhseShipSettingsFromCustomer(SalesHeader, Customer);

        // Check if additional shipping adresses exist
        SalesHeaderFunctions_LC.CheckIfShipToAddressesExist(Customer);

        // Clear "Supplier Condition" - bei nachträglichem Wechsel Debitor, Kondition zurücksetzen, da sonst ggf. falsche Rabatte im Kopf.
        SalesHeaderFunctions_LC.ClearSupplierCondition(SalesHeader, xSalesHeader, Customer);
    end;

    [EventSubscriber(ObjectType::Table, Database::"Sales Header", 'OnAfterCheckBillToCust', '', false, false)]
    local procedure OnAfterCheckBillToCust_FN(var SalesHeader: Record "Sales Header"; xSalesHeader: Record "Sales Header"; Customer: Record Customer)
    var
        SalesHeaderFunctions_LC: Codeunit "Sales Header Functions";
    begin
        // Set "Customer Block Reason Code"
        SalesHeaderFunctions_LC.SetBlockReasonFromCustomer(SalesHeader, Customer);
    end;

    [EventSubscriber(ObjectType::Table, Database::"Sales Header", 'OnBeforeUpdateSalesLineAmounts', '', false, false)]
    local procedure OnBeforeUpdateSalesLineAmounts(SalesHeader: Record "Sales Header"; xSalesHeader: Record "Sales Header"; CurrentFieldNo: Integer; var IsHandled: Boolean)
    var
        SalesHeaderFunctions_LC: Codeunit "Sales Header Functions";
    begin
        // beterna SKe 04.09.2019
        // skip update amounts on sales line for performance reasons
        SalesHeaderFunctions_LC.SkipUpdateAmounts(SalesHeader, xSalesHeader, CurrentFieldNo, IsHandled);
    end;

    [EventSubscriber(ObjectType::Table, Database::"Sales Header", 'OnBeforeCheckCreditLimitIfLineNotInsertedYet', '', false, false)]
    local procedure OnBeforeCheckCreditLimitIfLineNotInsertedYet_FN(var SalesHeader: Record "Sales Header"; var IsHandled: Boolean)
    var
        SalesHeaderFunctions_LC: Codeunit "Sales Header Functions";
    begin
        // beterna SKe 05.09.2019
        // skip credit limit check for temporary records (FN price finding uses temporary sales header).
        if SalesHeader.IsTemporary() then
            SalesHeaderFunctions_LC.SkipCheckCreditLimit(SalesHeader, IsHandled);
    end;

    [EventSubscriber(ObjectType::Table, Database::"Sales Header", 'OnAfterInsertTempSalesLine', '', false, false)]
    local procedure OnAfterInsertTempSalesLine_FN(SalesLine: Record "Sales Line"; var TempSalesLine: Record "Sales Line" temporary)
    var
        CommissionMgt_LC: Codeunit "Commission Mgt.";
    begin
        // beterna SKe 05.09.2019
        // fill document commission line buffer
        CommissionMgt_LC.SaveSalesLineCommissionLinesInBuffer(SalesLine);
    end;

    [EventSubscriber(ObjectType::Table, Database::"Sales Header", 'OnAfterRecreateSalesLine', '', false, false)]
    local procedure OnAfterRecreateSalesLine_FN(var SalesLine: Record "Sales Line"; var TempSalesLine: Record "Sales Line" temporary)
    var
        CommissionMgt_LC: Codeunit "Commission Mgt.";
    begin
        // beterna SKe 05.09.2019
        // rewrite document commission line for new renumbered sales line from document commission line buffer
        CommissionMgt_LC.RewriteSalesLineCommissionLinesFromBuffer(TempSalesLine, SalesLine);
    end;

    [EventSubscriber(ObjectType::Table, Database::"Sales Header", 'OnBeforeRecreateSalesLinesHandler', '', false, false)]
    local procedure OnBeforeRecreateSalesLinesHandler_FN(var SalesHeader: Record "Sales Header"; xSalesHeader: Record "Sales Header"; ChangedFieldName: Text[100]; var IsHandled: Boolean)
    var
        DocCommissionLineBuffer_LC: Codeunit "Doc. Commission Line Buffer";
    begin
        // beterna SKe 30.12.2019
        // clear single instance buffer before RecreateSalesLines()
        DocCommissionLineBuffer_LC.ClearBuffer();
    end;
}

