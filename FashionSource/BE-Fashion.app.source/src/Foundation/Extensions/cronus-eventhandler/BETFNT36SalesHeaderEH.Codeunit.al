/// <summary>
/// Codeunit contains event subscribers for table 36 "Sales Header".
/// Modules: [cronus-object-functions] [commission] [intercompany] [transfer-customer] [customer-block] [value-added-services]
/// </summary>
codeunit 5407803 "BET FN T36SalesHeaderEH"
{
    Access = Public;
    Permissions = tabledata "BET FN Fashion Setup" = r;

    // SKe 31.08.2021 - #15537 added RunTrigger and IsTemporary to OnDelete-subscribers.

    [EventSubscriber(ObjectType::Table, Database::"Sales Header", OnAfterInsertEvent, '', false, false)]
    local procedure SalesHeader_OnAfterInsertEvent(var Rec: Record "Sales Header")
    var
        BETFNValueAddedServMgt_LC: Codeunit "BET FN Value Added Serv. Mgt.";
        FashionExtendedTextMgt_LC: Codeunit "BET FN Advanced Text Mgt";
    begin
        if not Rec.IsTemporary() then begin
            // [value-added-services]
            BETFNValueAddedServMgt_LC.TraceSalesHeaderOnInsert(Rec);

            // [adv-text] Adv Text Mgt insert.
            FashionExtendedTextMgt_LC.TraceSalesHeaderOnInsert(Rec);
        end;
    end;

    [EventSubscriber(ObjectType::Table, Database::"Sales Header", OnBeforeDeleteEvent, '', false, false)]
    local procedure SalesHeader_OnBeforeDeleteEvent(var Rec: Record "Sales Header"; RunTrigger: Boolean)
    var
        BETFNICDSDeletePurchase: Codeunit "BET FN ICDS Delete Purchase";
        SalesHeaderFunctions_LC: Codeunit "BET FN Sales Header Functions";
    begin
        if RunTrigger then begin
            // [cronus-object-functions] Set "Deleted Manually" on record.
            SalesHeaderFunctions_LC.SetDeletedManually(Rec);

            // [ic-drop-shipping]
            Clear(BETFNICDSDeletePurchase);  // Single Instance CU
            BETFNICDSDeletePurchase.SetPurchaseDocsToDelete(Rec);
        end;
    end;

    [EventSubscriber(ObjectType::Table, Database::"Sales Header", OnAfterDeleteEvent, '', false, false)]
    local procedure SalesHeader_OnAfterDeleteEvent(var Rec: Record "Sales Header"; RunTrigger: Boolean)
    var
        CommissionMgt_LC: Codeunit "BET FN Commission Mgt";
        BETFNICDSDeletePurchase: Codeunit "BET FN ICDS Delete Purchase";
        ICPostingMgt_LC: Codeunit "BET FN Intercompany Post Mgt";
        BETFNValueAddedServMgt_LC: Codeunit "BET FN Value Added Serv. Mgt.";
        FashionExtendedTextMgt_LC: Codeunit "BET FN Advanced Text Mgt";
    begin
        if RunTrigger and not Rec.IsTemporary() then begin
            // [commission] Set "commission calculation header" status to closed.
            if (Rec."Document Type" = Rec."Document Type"::"Credit Memo") then
                CommissionMgt_LC.ResetCommissionHeaderClosed(2, Rec."No.");

            // [intercompany] Verknüpfte Einkaufsbestellung löschen, wenn Verkaufsauftrag gelöscht wird.
            ICPostingMgt_LC.SendICSalesOrderOnSalesHeaderDelete(Rec);

            // [value-added-services]
            BETFNValueAddedServMgt_LC.TraceSalesHeaderOnDelete(Rec);

            // [adv-text] Adv Text Mgt delete.
            FashionExtendedTextMgt_LC.TraceSalesHeaderOnDelete(Rec);

            // [ic-drop-shipping]
            BETFNICDSDeletePurchase.DeletePurchaseDocuments(Rec);
        end;
    end;

    [EventSubscriber(ObjectType::Table, Database::"Sales Header", OnAfterValidateEvent, "BET FN Customer Block Rsn Code", false, false)]
    local procedure SalesHeader_OnAfterValidateEvent_BETFNCustomerBlockRsnCode(var Rec: Record "Sales Header"; var xRec: Record "Sales Header"; CurrFieldNo: Integer)
    var
        CustomerBlockReasonMgt_LC: Codeunit "BET FN Customer Block Rsn Mgt";
    begin
        // [customer-block] Create change log entry.
        CustomerBlockReasonMgt_LC.CreateChangeLogEntryForSalesHeader(Rec, xRec, CurrFieldNo);
    end;

    [EventSubscriber(ObjectType::Table, Database::"Sales Header", OnAfterInitRecord, '', false, false)]
    local procedure SalesHeader_OnAfterInitRecord(var SalesHeader: Record "Sales Header")
    var
        SalesHeaderFunctions_LC: Codeunit "BET FN Sales Header Functions";
    begin
        // [cronus-object-functions] Initialize FN fields on new sales header.
        SalesHeaderFunctions_LC.InitSalesHeader_FN(SalesHeader);
    end;

    [EventSubscriber(ObjectType::Table, Database::"Sales Header", OnUpdateSalesLineByChangedFieldName, '', false, false)]
    local procedure SalesHeader_OnUpdateSalesLineByChangedFieldName(SalesHeader: Record "Sales Header"; var SalesLine: Record "Sales Line"; ChangedFieldName: Text[100])
    var
        SalesHeaderFunctions_LC: Codeunit "BET FN Sales Header Functions";
    begin
        // [cronus-object-functions] Update sales line fields with values from sales header.
        SalesHeaderFunctions_LC.UpdateSalesLineByChangedFieldName_FN(SalesHeader, SalesLine, ChangedFieldName);
    end;


    [EventSubscriber(ObjectType::Table, Database::"Sales Header", OnAfterValidateEvent, "Promised Delivery Date", false, false)]
    local procedure SalesHeader_OnAfterValidateEvent_PromisedDeliveryDate(var Rec: Record "Sales Header"; var xRec: Record "Sales Header"; CurrFieldNo: Integer)
    var
        BETFNFashionSetup: Record "BET FN Fashion Setup";
        SalesHeaderFunctions_LC: Codeunit "BET FN Sales Header Functions";
    begin
        // [cronus-object-functions] Validate "Shipmend Date" with "Promised Delivery Date".
        BETFNFashionSetup.Get();
        if not BETFNFashionSetup."Use Calendar for Sale" then
            SalesHeaderFunctions_LC.OnAfterValidatePromisedDeliveryDate_FN(Rec, xRec, CurrFieldNo);
    end;

    [EventSubscriber(ObjectType::Table, Database::"Sales Header", OnAfterValidateEvent, "Ship-to Country/Region Code", false, false)]
    local procedure SalesHeader_OnAfterValidateEvent_ShipToCountryRegionCode(var Rec: Record "Sales Header"; var xRec: Record "Sales Header"; CurrFieldNo: Integer)
    var
        SalesHeaderFunctions_LC: Codeunit "BET FN Sales Header Functions";
        BETFNWhseShptHdrFuncs: Codeunit "BET FN Whse Shpt Hdr Funcs";
    begin
        // [cronus-object-functions] Update "Ship-to Country/Region Code" on sales line.
        SalesHeaderFunctions_LC.UpdateShiptoCountryRegionCodeOnSalesLines(Rec, xRec, CurrFieldNo);

        // [cronus-object-functions] Update "Ship-to Country/Region Code" on Warehouse Shipment Header.
        BETFNWhseShptHdrFuncs.UpdateWarehouseShipmentAddress(Rec, Rec.FieldNo("Ship-to Country/Region Code"));
    end;

    [EventSubscriber(ObjectType::Table, Database::"Sales Header", OnAfterValidateEvent, "Document Date", false, false)]
    local procedure SalesHeader_OnAfterValidateEvent_DocumentDate(var Rec: Record "Sales Header"; var xRec: Record "Sales Header"; CurrFieldNo: Integer)
    var
        SalesHeaderFunctions_LC: Codeunit "BET FN Sales Header Functions";
    begin
        // [cronus-object-functions] Validate "Valuta Days".
        SalesHeaderFunctions_LC.ValidateValutaDays(Rec, xRec, CurrFieldNo);
    end;

    [EventSubscriber(ObjectType::Table, Database::"Sales Header", OnAfterValidateEvent, "Shipment Method Code", false, false)]
    local procedure SalesHeader_OnAfterValidateEvent_ShipmentMethodCode(var Rec: Record "Sales Header"; var xRec: Record "Sales Header"; CurrFieldNo: Integer)
    var
        SalesHeaderFunctions_LC: Codeunit "BET FN Sales Header Functions";
    begin
        // [cronus-object-functions] Validate "Valuta Days".
        SalesHeaderFunctions_LC.ValidateValutaDays2(Rec, xRec, CurrFieldNo);
    end;

    [EventSubscriber(ObjectType::Table, Database::"Sales Header", OnAfterValidateEvent, "Order Date", false, false)]
    local procedure SalesHeader_OnAfterValidateEvent_OrderDate(var Rec: Record "Sales Header"; var xRec: Record "Sales Header"; CurrFieldNo: Integer)
    var
        SalesHeaderFunctions_LC: Codeunit "BET FN Sales Header Functions";
    begin
        // [cronus-object-functions] Update "Order Date" on sales line.
        SalesHeaderFunctions_LC.UpdateOrderDateOnSalesLines(Rec, xRec, CurrFieldNo);
    end;

    [EventSubscriber(ObjectType::Table, Database::"Sales Header", OnAfterValidateEvent, "Ship-to Code", false, false)]
    local procedure SalesHeader_OnAfterValidateEvent_ShipToCode(var Rec: Record "Sales Header"; var xRec: Record "Sales Header"; CurrFieldNo: Integer)
    var
        SalesHeaderFunctions_LC: Codeunit "BET FN Sales Header Functions";
        BETFNWhseShptHdrFuncs: Codeunit "BET FN Whse Shpt Hdr Funcs";
    begin
        // [cronus-object-functions] Update "Ship-to Code" on sales line.
        SalesHeaderFunctions_LC.UpdateShipToCodeOnSalesLines(Rec, xRec, CurrFieldNo);

        // [cronus-object-functions] Update "Ship-to Code" on Warehouse Shipment Header.
        BETFNWhseShptHdrFuncs.UpdateWarehouseShipmentAddress(Rec, Rec.FieldNo("Ship-to Code"));
    end;

    [EventSubscriber(ObjectType::Table, Database::"Sales Header", OnAfterValidateEvent, "Due Date", false, false)]
    local procedure SalesHeader_OnAfterValidateEvent_DueDate(var Rec: Record "Sales Header"; var xRec: Record "Sales Header"; CurrFieldNo: Integer)
    var
        SalesHeaderFunctions_LC: Codeunit "BET FN Sales Header Functions";
    begin
        // [cronus-object-functions] update "Due Date" on sales line.
        SalesHeaderFunctions_LC.UpdateDueDateOnSalesLines(Rec, xRec, CurrFieldNo);
    end;

    [EventSubscriber(ObjectType::Table, Database::"Sales Header", OnAfterValidateEvent, "Shipment Date", false, false)]
    local procedure SalesHeader_OnAfterValidateEvent_ShipmentDate(var Rec: Record "Sales Header"; var xRec: Record "Sales Header"; CurrFieldNo: Integer)
    var
        SalesHeaderFunctions_LC: Codeunit "BET FN Sales Header Functions";
    begin
        // [cronus-object-functions] Validate "Valuta Days".
        SalesHeaderFunctions_LC.ValidateValutaDays(Rec, xRec, CurrFieldNo);
    end;

    [EventSubscriber(ObjectType::Table, Database::"Sales Header", OnValidatePaymentTermsCodeOnBeforeCalcDueDate, '', false, false)]
    local procedure SalesHeader_OnValidatePaymentTermsCodeOnBeforeCalcDueDate(var SalesHeader: Record "Sales Header"; var xSalesHeader: Record "Sales Header"; CalledByFieldNo: Integer; CallingFieldNo: Integer; var IsHandled: Boolean)
    var
        SalesHeaderFunctions_LC: Codeunit "BET FN Sales Header Functions";
    begin
        // [cronus-object-functions] "Due Date"-calculation using payment terms.
        SalesHeaderFunctions_LC.CalcDueDate2_FN(SalesHeader, xSalesHeader, CalledByFieldNo, CallingFieldNo, IsHandled);
    end;

    [EventSubscriber(ObjectType::Table, Database::"Sales Header", OnValidatePaymentTermsCodeOnBeforeCalcPmtDiscDate, '', false, false)]
    local procedure SalesHeader_OnValidatePaymentTermsCodeOnBeforeCalcPmtDiscDate(var SalesHeader: Record "Sales Header"; var xSalesHeader: Record "Sales Header"; CalledByFieldNo: Integer; CallingFieldNo: Integer; var IsHandled: Boolean)
    var
        SalesHeaderFunctions_LC: Codeunit "BET FN Sales Header Functions";
    begin
        // [cronus-object-functions] "Pmt. Discount Date"-calculation using payment terms.
        SalesHeaderFunctions_LC.CalcPmtDiscDate_FN(SalesHeader, xSalesHeader, CalledByFieldNo, CallingFieldNo, IsHandled);
    end;

    [EventSubscriber(ObjectType::Table, Database::"Sales Header", OnValidatePaymentTermsCodeOnBeforeValidateDueDate, '', false, false)]
    local procedure SalesHeader_OnValidatePaymentTermsCodeOnBeforeValidateDueDate(var SalesHeader: Record "Sales Header"; xSalesHeader: Record "Sales Header"; CurrentFieldNo: Integer; var IsHandled: Boolean)
    var
        SalesHeaderFunctions_LC: Codeunit "BET FN Sales Header Functions";
    begin
        // [cronus-object-functions] "Due Date"-calculation using payment terms.
        SalesHeaderFunctions_LC.CalcDueDate_FN(SalesHeader, xSalesHeader, CurrentFieldNo, IsHandled);
    end;

    [EventSubscriber(ObjectType::Table, Database::"Sales Header", OnValidatePaymentTermsCodeOnBeforeValidateDueDateWhenBlank, '', false, false)]
    local procedure SalesHeader_OnValidatePaymentTermsCodeOnBeforeValidateDueDateWhenBlank(var SalesHeader: Record "Sales Header"; xSalesHeader: Record "Sales Header"; CurrentFieldNo: Integer; var IsHandled: Boolean)
    var
        SalesHeaderFunctions_LC: Codeunit "BET FN Sales Header Functions";
    begin
        // [cronus-object-functions] "Due Date"-calculation using payment terms.
        SalesHeaderFunctions_LC.CalcDueDate_FN(SalesHeader, xSalesHeader, CurrentFieldNo, IsHandled);
    end;

    [EventSubscriber(ObjectType::Table, Database::"Sales Header", OnAfterCheckSellToCust, '', false, false)]
    local procedure SalesHeader_OnAfterCheckSellToCust(var SalesHeader: Record "Sales Header"; Customer: Record Customer; CurrentFieldNo: Integer)
    var
        BETFNBlockOrderMgt: Codeunit "BET FN Block Order Mgt";
        CustomerBlockReasonMgt_LC: Codeunit "BET FN Customer Block Rsn Mgt";
        SalesHeaderFunctions_LC: Codeunit "BET FN Sales Header Functions";
    begin
        // [customer-block] Set "Customer Block Reason Code".
        CustomerBlockReasonMgt_LC.SetBlockReasonFromCustomer(SalesHeader, Customer);

        // [customer-block] Notify user about customer block reason restrictions.
        CustomerBlockReasonMgt_LC.NotifyCustomerBlockReasonRestrictions(SalesHeader, Customer);

        // [distribution] Set "Block Order".
        BETFNBlockOrderMgt.SetBlockOrderFromCustomer(SalesHeader, Customer);

        // [cronus-object-functions] Set "Priority".
        SalesHeaderFunctions_LC.SetPriorityFromCustomer(SalesHeader, Customer);

        // [cronus-object-functions] Set "Customer Type",
        SalesHeaderFunctions_LC.SetCustomerTypeFromCustomer(SalesHeader, Customer);

        // [cronus-object-functions] Set "Business Type".
        SalesHeaderFunctions_LC.SetBusinessTypeFromCustomer(SalesHeader, Customer);

        // [cronus-object-functions] Set "Invoice Copies". #deprecated
        SalesHeaderFunctions_LC.SetInvoiceSettingsFromCustomer(SalesHeader, Customer);

        // [cronus-object-functions] Set "Agent No.".
        SalesHeaderFunctions_LC.SetAgentNoFromCustomer(SalesHeader, Customer);

        // [cronus-object-functions] Set "Supplier Condition".
        SalesHeaderFunctions_LC.SetSupplierConditionFromCustomer(SalesHeader, Customer);

        // [cronus-object-functions] Set "Def. Ship-To-Address".
        //obsolet 23.5 replaced by standard
        //SalesHeaderFunctions_LC.SetDefShipToAddrFromCustomer(SalesHeader, Customer);

        // Set "Ship-to Country/Region Code"
        // SalesHeaderFunctions_LC.SetShipToCountryRegionCodeFromCustomer(SalesHeader,Customer);

        // [cronus-object-functions] Set whse ship settings.
        SalesHeaderFunctions_LC.SetWhseShipSettingsFromCustomer(SalesHeader, Customer);

        // [cronus-object-functions] Check if additional shipping adresses exist.
        if CurrentFieldNo <> 0 then
            SalesHeaderFunctions_LC.CheckIfShipToAddressesExist(Customer);

    end;

    [EventSubscriber(ObjectType::Table, Database::"Sales Header", OnBeforeUpdateSalesLineAmounts, '', false, false)]
    local procedure SalesHeader_OnBeforeUpdateSalesLineAmounts(var SalesHeader: Record "Sales Header"; xSalesHeader: Record "Sales Header"; CurrentFieldNo: Integer; var IsHandled: Boolean)
    var
        SalesHeaderFunctions_LC: Codeunit "BET FN Sales Header Functions";
    begin
        // [cronus-object-functions] Skip update amounts on sales line for performance reasons.
        SalesHeaderFunctions_LC.SkipUpdateAmounts(SalesHeader, xSalesHeader, CurrentFieldNo, IsHandled);
    end;

    [EventSubscriber(ObjectType::Table, Database::"Sales Header", OnBeforeCheckCreditLimitIfLineNotInsertedYet, '', false, false)]
    local procedure SalesHeader_OnBeforeCheckCreditLimitIfLineNotInsertedYet(var SalesHeader: Record "Sales Header"; var IsHandled: Boolean)
    var
        SalesHeaderFunctions_LC: Codeunit "BET FN Sales Header Functions";
    begin
        // [cronus-object-functions] Skip credit limit check for temporary records (FN price finding uses temporary sales header).
        if SalesHeader.IsTemporary() then
            SalesHeaderFunctions_LC.SkipCheckCreditLimit(SalesHeader, IsHandled);
    end;

    [EventSubscriber(ObjectType::Table, Database::"Sales Header", OnAfterInsertTempSalesLine, '', false, false)]
    local procedure SalesHeader_OnAfterInsertTempSalesLine(SalesLine: Record "Sales Line")
    var
        CommissionMgt_LC: Codeunit "BET FN Commission Mgt";
    begin
        // [commission] Fill document commission line buffer.
        CommissionMgt_LC.SaveSalesLineCommissionLinesInBuffer(SalesLine);
    end;

    [EventSubscriber(ObjectType::Table, Database::"Sales Header", OnAfterRecreateSalesLine, '', false, false)]
    local procedure SalesHeader_OnAfterRecreateSalesLine(var SalesLine: Record "Sales Line"; var TempSalesLine: Record "Sales Line" temporary)
    var
        CommissionMgt_LC: Codeunit "BET FN Commission Mgt";
    begin
        // [commission] Rewrite document commission line for new renumbered sales line from document commission line buffer.
        CommissionMgt_LC.RewriteSalesLineCommissionLinesFromBuffer(TempSalesLine, SalesLine);
    end;

    [EventSubscriber(ObjectType::Table, Database::"Sales Header", OnBeforeRecreateSalesLinesHandler, '', false, false)]
    local procedure SalesHeader_OnBeforeRecreateSalesLinesHandler()
    var
        DocCommissionLineBuffer_LC: Codeunit "BET FN Document Comm Ln Buf";
    begin
        // [commission] Clear single instance buffer before RecreateSalesLines().
        DocCommissionLineBuffer_LC.ClearBuffer();
    end;

    [EventSubscriber(ObjectType::Table, Database::"Sales Header", OnAfterValidateEvent, "Sell-to Customer No.", false, false)]
    local procedure SalesHeader_OnAfterValidateEvent_SellToCustomerNo(var Rec: Record "Sales Header"; var xRec: Record "Sales Header")
    var
        BETFNValueAddedServMgt_LC: Codeunit "BET FN Value Added Serv. Mgt.";
        FashionExtendedTextMgt_LC: Codeunit "BET FN Advanced Text Mgt";
    begin
        // [value-added-services]
        BETFNValueAddedServMgt_LC.TraceSalesHeaderValidates(Rec, xRec, Rec.FieldNo("Sell-to Customer No."));

        // [adv-text] Adv Text Mgt.
        FashionExtendedTextMgt_LC.TraceSalesHeaderValidates(Rec, xRec, Rec.FieldNo("Sell-to Customer No."));
    end;

    [EventSubscriber(ObjectType::Table, Database::"Sales Header", OnAfterValidateEvent, "BET FN Shadow Loc Customer", false, false)]
    local procedure SalesHeader_OnAfterValidateEvent_BETFNShadowLocCustomer(var Rec: Record "Sales Header"; var xRec: Record "Sales Header"; CurrFieldNo: Integer)
    var
        SalesHeaderFunctions: Codeunit "BET FN Sales Header Functions";
    begin
        // [shadow-stock]
        SalesHeaderFunctions.OnAfterValidateShadowLocationCustomer_FN(Rec, xRec, CurrFieldNo);
    end;

    [EventSubscriber(ObjectType::Table, Database::"Sales Header", OnAfterValidateEvent, "BET FN Shadow Location Code", false, false)]
    local procedure SalesHeader_OnAfterValidateEvent_BETFNShadowLocationCode(var Rec: Record "Sales Header"; var xRec: Record "Sales Header"; CurrFieldNo: Integer)
    var
        SalesHeaderFunctions: Codeunit "BET FN Sales Header Functions";
    begin
        // [shadow-stock]
        SalesHeaderFunctions.OnAfterValidateShadowLocationCode_FN(Rec, xRec, CurrFieldNo);
    end;

    [EventSubscriber(ObjectType::Table, Database::"Sales Header", OnBeforeValidateEvent, "BET FN Transfer Customer", false, false)]
    local procedure SalesHeader_OnBeforeValidateEvent_BETFNTransferCustomer(var Rec: Record "Sales Header"; var xRec: Record "Sales Header")
    var
        SalesHeaderFunctions: Codeunit "BET FN Sales Header Functions";
    begin
        // [shadow-stock]
        SalesHeaderFunctions.CheckTransferAndShadowCustomer(Rec, xRec);
    end;

    [EventSubscriber(ObjectType::Table, Database::"Sales Header", OnBeforeValidateEvent, "BET FN Shadow Loc Customer", false, false)]
    local procedure SalesHeader_OnBeforeValidateEvent_BETFNShadowLocCustomer(var Rec: Record "Sales Header"; var xRec: Record "Sales Header")
    var
        SalesHeaderFunctions: Codeunit "BET FN Sales Header Functions";
    begin
        // [shadow-stock]
        SalesHeaderFunctions.CheckTransferAndShadowCustomer(Rec, xRec);
    end;

    [EventSubscriber(ObjectType::Table, Database::"Sales Header", OnAfterInitDefaultDimensionSources, '', false, false)]
    local procedure SalesHeader_OnAfterInitDefaultDimensionSources(var SalesHeader: Record "Sales Header"; var DefaultDimSource: List of [Dictionary of [Integer, Code[20]]]; FieldNo: Integer)
    var
        BETFNSalesHeaderFunctions: Codeunit "BET FN Sales Header Functions";
    begin
        BETFNSalesHeaderFunctions.OnAfterInitDefaultDimensionSources_FN(SalesHeader, DefaultDimSource, FieldNo);
    end;

    [EventSubscriber(ObjectType::Table, Database::"Sales Header", OnBeforeValidateEvent, "Location Code", false, false)]
    local procedure SalesHeader_OnBeforeValidateEvent_LocationCode(var Rec: Record "Sales Header"; var xRec: Record "Sales Header")
    var
        BETFNICDropShippingMgt: Codeunit "BET FN IC Drop Shipping Mgt.";
        BETFNSalesHeaderFunctions: Codeunit "BET FN Sales Header Functions";
    begin
        // [multi-channel]
        BETFNSalesHeaderFunctions.CheckLocationForSalesChannel(Rec, true);

        // [ic-drop-shipping] Check change of location
        BETFNICDropShippingMgt.CheckValidateLocationCodeInSalesHeader(Rec, xRec);
    end;

    [EventSubscriber(ObjectType::Table, Database::"Sales Header", OnAfterValidateEvent, "Ship-to Address", false, false)]
    local procedure SalesHeader_OnAfterValidateEvent_ShipToAddress(var Rec: Record "Sales Header")
    var
        BETFNWhseShptHdrFuncs: Codeunit "BET FN Whse Shpt Hdr Funcs";
    begin
        // [cronus-object-functions] Update "Ship-to Address" on Warehouse Shipment Header.
        BETFNWhseShptHdrFuncs.UpdateWarehouseShipmentAddress(Rec, Rec.FieldNo("Ship-to Address"));
    end;

    [EventSubscriber(ObjectType::Table, Database::"Sales Header", OnAfterValidateEvent, "Ship-to Address 2", false, false)]
    local procedure SalesHeader_OnAfterValidateEvent_ShipToAddress2(var Rec: Record "Sales Header")
    var
        BETFNWhseShptHdrFuncs: Codeunit "BET FN Whse Shpt Hdr Funcs";
    begin
        // [cronus-object-functions] Update "Ship-to Address 2" on Warehouse Shipment Header.
        BETFNWhseShptHdrFuncs.UpdateWarehouseShipmentAddress(Rec, Rec.FieldNo("Ship-to Address 2"));
    end;

    [EventSubscriber(ObjectType::Table, Database::"Sales Header", OnAfterValidateEvent, "Ship-to Name", false, false)]
    local procedure SalesHeader_OnAfterValidateEvent_ShipToName(var Rec: Record "Sales Header")
    var
        BETFNWhseShptHdrFuncs: Codeunit "BET FN Whse Shpt Hdr Funcs";
    begin
        // [cronus-object-functions] Update "Ship-to Name" on Warehouse Shipment Header.
        BETFNWhseShptHdrFuncs.UpdateWarehouseShipmentAddress(Rec, Rec.FieldNo("Ship-to Name"));
    end;

    [EventSubscriber(ObjectType::Table, Database::"Sales Header", OnAfterValidateEvent, "Ship-to Name 2", false, false)]
    local procedure SalesHeader_OnAfterValidateEvent_ShipToName2(var Rec: Record "Sales Header")
    var
        BETFNWhseShptHdrFuncs: Codeunit "BET FN Whse Shpt Hdr Funcs";
    begin
        // [cronus-object-functions] Update "Ship-to Name 2" on Warehouse Shipment Header.
        BETFNWhseShptHdrFuncs.UpdateWarehouseShipmentAddress(Rec, Rec.FieldNo("Ship-to Name 2"));
    end;

    [EventSubscriber(ObjectType::Table, Database::"Sales Header", OnAfterValidateEvent, "Ship-to Contact", false, false)]
    local procedure SalesHeader_OnAfterValidateEvent_ShipToContact(var Rec: Record "Sales Header")
    var
        BETFNWhseShptHdrFuncs: Codeunit "BET FN Whse Shpt Hdr Funcs";
    begin
        // [cronus-object-functions] Update "Ship-to Contact" on Warehouse Shipment Header.
        BETFNWhseShptHdrFuncs.UpdateWarehouseShipmentAddress(Rec, Rec.FieldNo("Ship-to Contact"));
    end;

    [EventSubscriber(ObjectType::Table, Database::"Sales Header", OnAfterValidateEvent, "Ship-to City", false, false)]
    local procedure SalesHeader_OnAfterValidateEvent_ShipToCity(var Rec: Record "Sales Header")
    var
        BETFNWhseShptHdrFuncs: Codeunit "BET FN Whse Shpt Hdr Funcs";
    begin
        // [cronus-object-functions] Update "Ship-to City" on Warehouse Shipment Header.
        BETFNWhseShptHdrFuncs.UpdateWarehouseShipmentAddress(Rec, Rec.FieldNo("Ship-to City"));
    end;

    [EventSubscriber(ObjectType::Table, Database::"Sales Header", OnAfterValidateEvent, "Ship-to County", false, false)]
    local procedure SalesHeader_OnAfterValidateEvent_ShipToCounty(var Rec: Record "Sales Header")
    var
        BETFNWhseShptHdrFuncs: Codeunit "BET FN Whse Shpt Hdr Funcs";
    begin
        // [cronus-object-functions] Update "Ship-to County" on Warehouse Shipment Header.
        BETFNWhseShptHdrFuncs.UpdateWarehouseShipmentAddress(Rec, Rec.FieldNo("Ship-to County"));
    end;

    [EventSubscriber(ObjectType::Table, Database::"Sales Header", OnAfterValidateEvent, "Ship-to Post Code", false, false)]
    local procedure SalesHeader_OnAfterValidateEvent_ShipToPostCode(var Rec: Record "Sales Header")
    var
        BETFNWhseShptHdrFuncs: Codeunit "BET FN Whse Shpt Hdr Funcs";
    begin
        // [cronus-object-functions] Update "Ship-to Post Code" on Warehouse Shipment Header.
        BETFNWhseShptHdrFuncs.UpdateWarehouseShipmentAddress(Rec, Rec.FieldNo("Ship-to Post Code"));
    end;

    [EventSubscriber(ObjectType::Table, Database::"Sales Header", OnAfterValidateEvent, "Sell-to Address", false, false)]
    local procedure SalesHeader_OnAfterValidateEvent_SellToAddress(var Rec: Record "Sales Header")
    var
        BETFNWhseShptHdrFuncs: Codeunit "BET FN Whse Shpt Hdr Funcs";
    begin
        // [cronus-object-functions] Update "Sell-to Address" on Warehouse Shipment Header.
        BETFNWhseShptHdrFuncs.UpdateWarehouseShipmentAddress(Rec, Rec.FieldNo("Ship-to Address"));
    end;

    [EventSubscriber(ObjectType::Table, Database::"Sales Header", OnAfterValidateEvent, "Sell-to Address 2", false, false)]
    local procedure SalesHeader_OnAfterValidateEvent_SellToAddress2(var Rec: Record "Sales Header")
    var
        BETFNWhseShptHdrFuncs: Codeunit "BET FN Whse Shpt Hdr Funcs";
    begin
        // [cronus-object-functions] Update "Sell-to Address 2" on Warehouse Shipment Header.
        BETFNWhseShptHdrFuncs.UpdateWarehouseShipmentAddress(Rec, Rec.FieldNo("Ship-to Address 2"));
    end;

    [EventSubscriber(ObjectType::Table, Database::"Sales Header", OnAfterValidateEvent, "Sell-to City", false, false)]
    local procedure SalesHeader_OnAfterValidateEvent_SellToCity(var Rec: Record "Sales Header")
    var
        BETFNWhseShptHdrFuncs: Codeunit "BET FN Whse Shpt Hdr Funcs";
    begin
        // [cronus-object-functions] Update "Sell-to City" on Warehouse Shipment Header.
        BETFNWhseShptHdrFuncs.UpdateWarehouseShipmentAddress(Rec, Rec.FieldNo("Ship-to City"));
    end;

    [EventSubscriber(ObjectType::Table, Database::"Sales Header", OnAfterValidateEvent, "Sell-to Post Code", false, false)]
    local procedure SalesHeader_OnAfterValidateEvent_SellToPostCode(var Rec: Record "Sales Header")
    var
        BETFNWhseShptHdrFuncs: Codeunit "BET FN Whse Shpt Hdr Funcs";
    begin
        // [cronus-object-functions] Update "Sell-to Post Code" on Warehouse Shipment Header.
        BETFNWhseShptHdrFuncs.UpdateWarehouseShipmentAddress(Rec, Rec.FieldNo("Ship-to Post Code"));
    end;

    [EventSubscriber(ObjectType::Table, Database::"Sales Header", OnAfterValidateEvent, "Sell-to Country/Region Code", false, false)]
    local procedure SalesHeader_OnAfterValidateEvent_SellToCountryRegionCode(var Rec: Record "Sales Header")
    var
        BETFNWhseShptHdrFuncs: Codeunit "BET FN Whse Shpt Hdr Funcs";
    begin
        // [cronus-object-functions] Update "Sell-to Country/Region Code" on Warehouse Shipment Header.
        BETFNWhseShptHdrFuncs.UpdateWarehouseShipmentAddress(Rec, Rec.FieldNo("Ship-to Country/Region Code"));
    end;

    [EventSubscriber(ObjectType::Table, Database::"Sales Header", OnValidateSellToCustomerNoOnBeforeValidateLocationCode, '', false, false)]
    local procedure SalesHeader_OnValidateSellToCustomerNoOnBeforeValidateLocationCode(var SalesHeader: Record "Sales Header"; var Cust: Record Customer)
    var
        TransferCustomerMgt: Codeunit "BET FN Transfer Customer Mgt";
    begin
        // [transfer-customer] Set transfer customer fields.
        TransferCustomerMgt.SetTransferCustomerFields(SalesHeader, Cust);
    end;

    [EventSubscriber(ObjectType::Table, Database::"Sales Header", OnValidateSellToCustomerNoOnBeforeGetCust, '', false, false)]
    local procedure SalesHeader_OnValidateSellToCustomerNoOnBeforeGetCust(var SalesHeader: Record "Sales Header"; var xSalesHeader: Record "Sales Header")
    var
        SalesHeaderFunctions_LC: Codeunit "BET FN Sales Header Functions";
    begin
        // [cronus-object-functions] Clear "Supplier Condition" before GetCust() to avoid nested reentry issue.
        SalesHeaderFunctions_LC.ClearSupplierConditions(SalesHeader, xSalesHeader);
    end;
}

