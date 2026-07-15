/// <summary>
/// Codeunit contains event subscribers for table 37 "Sales Line".
/// Modules: [cronus-object-functions] [commission] [adv-text] [intercompany] [general-sales] [lot] [freight-costs] [consignment] [price-calculation] [value-added-services]
/// </summary>
codeunit 5407826 "BET FN T37SalesLineEH"
{
    Access = Public;

    [EventSubscriber(ObjectType::Table, Database::"Sales Line", OnAfterInsertEvent, '', false, false)]
    local procedure OnAfterInsertEvent_FN(var Rec: Record "Sales Line"; RunTrigger: Boolean)
    var
        FashionExtendedTextMgt_LC: Codeunit "BET FN Advanced Text Mgt";
        CommissionMgt_LC: Codeunit "BET FN Commission Mgt";
        BETFNValueAddedServMgt_LC: Codeunit "BET FN Value Added Serv. Mgt.";
    begin
        if not Rec.IsTemporary() then
            if RunTrigger then begin
                // [commission] Create sales commission lines for sales line.
                CommissionMgt_LC.CreateSalesCommissionLines(Rec);

                // [adv-text] Adv Text Mgt insert.
                FashionExtendedTextMgt_LC.TraceSalesLineOnInsert(Rec);

                // [value-added-services] insert
                BETFNValueAddedServMgt_LC.TraceSalesLineOnInsert(Rec);
            end;
    end;

    [EventSubscriber(ObjectType::Table, Database::"Sales Line", OnBeforeDeleteEvent, '', false, false)]
    local procedure OnBeforeDeleteEvent_FN(var Rec: Record "Sales Line"; RunTrigger: Boolean)
    var
        BETFNBlockOrderMgt: Codeunit "BET FN Block Order Mgt";
        BETFNICDSSalesMgt: Codeunit "BET FN ICDS Sales Mgt.";
        BETFNIntercompanyPostMgt: Codeunit "BET FN Intercompany Post Mgt";
        BETFNInvoicedQtyMgt: Codeunit "BET FN Invoiced Qty Mgt";
        BETFNWarehouseFrtCstMgt: Codeunit "BET FN Warehouse Frt Cst Mgt";
    begin
        if RunTrigger and not Rec.IsTemporary() then begin
            // [distribution] Set block order quantity if sales order is a block order.
            BETFNBlockOrderMgt.SetBlockOrderQuantity(Rec);

            // [invoiced-qty] Reset "Quantity in Cr. Memo" on return receipt line.
            BETFNInvoicedQtyMgt.ResetQuantityInCrMemo(Rec);

            // [invoiced-qty] Reset "Quantity in Invoice" on sales shipment line.
            BETFNInvoicedQtyMgt.ResetQuantityInInvoice(Rec);

            // [intercompany] Check if action is allowed for linked IC document.
            BETFNIntercompanyPostMgt.SalesLineCheckChange(Rec, 0);

            // [ic-drop-shipping] Check if no purch. return order is assigned.
            BETFNICDSSalesMgt.UpdateAssocPurchaseReturnOrder(Rec);
            BETFNICDSSalesMgt.CheckAssocPurchaseReturnOrder(Rec, '');

            // [freight-costs] Menge in Rechnung auf Frachtkosten setzen.
            BETFNWarehouseFrtCstMgt.UpdateQtyInInvInPostedWhseAdditionalCostsDelete(Rec);
        end;
    end;

    [EventSubscriber(ObjectType::Table, Database::"Sales Line", OnAfterDeleteEvent, '', false, false)]
    local procedure OnAfterDeleteEvent_FN(var Rec: Record "Sales Line"; RunTrigger: Boolean)
    var
        SalesHeader: Record "Sales Header";
        BETFNAdvancedTextMgt: Codeunit "BET FN Advanced Text Mgt";
        BETFNCommissionMgt: Codeunit "BET FN Commission Mgt";
        BETFNLotMgt: Codeunit "BET FN Lot Mgt";
        BETFNSubstituteOrderMgt: Codeunit "BET FN Substitute Order Mgt";
        BETFNValueAddedServMgt: Codeunit "BET FN Value Added Serv. Mgt.";
        BETFNCancelMgt: Codeunit "BET FN Cancel Mgt.";
    begin
        if RunTrigger and not Rec.IsTemporary() then begin
            // [commission] Delete sales commission lines for sales line.
            BETFNCommissionMgt.DeleteSalesDocCommissionLines(Rec);

            // [general-sales] Substitute orders: clear linked sales line.
            BETFNSubstituteOrderMgt.ProcessSubstituteOrder(Rec, SalesHeader, true, true);

            // [lot] Delete all sales lines with same lot code.
            BETFNLotMgt.DeleteLotFromSalesLine_FN(Rec);

            // [adv-text] Adv Text Mgt delete.
            BETFNAdvancedTextMgt.TraceSalesLineOnDelete(Rec);

            // [value-added-services] delete
            BETFNValueAddedServMgt.TraceSalesLineOnDelete(Rec);

            // [cancel-entry] Delete cancel entries.
            BETFNCancelMgt.DeleteSalesCancelEntries(Rec."Document Type", Rec."Document No.", Rec."Line No.");
        end;
    end;

    [EventSubscriber(ObjectType::Table, Database::"Sales Line", OnAfterValidateEvent, Quantity, false, false)]
    local procedure OnAfterValidateQuantityEvent_FN(var Rec: Record "Sales Line"; var xRec: Record "Sales Line"; CurrFieldNo: Integer)
    var
        ICPostingMgt_LC: Codeunit "BET FN Intercompany Post Mgt";
        BETFNInvoicedQtyMgt: Codeunit "BET FN Invoiced Qty Mgt";
        SalesLineFunctions_LC: Codeunit "BET FN Sales Line Functions";
        WhseFreightCostMgt_LC: Codeunit "BET FN Warehouse Frt Cst Mgt";
    begin
        // [cronus-object-functions]  Set "Amount (LCY)" to zero if amount/quantity is zero.
        SalesLineFunctions_LC.ResetAmountLCY(Rec);
        if not Rec.IsTemporary() then begin
            // [intercompany] Check if action is allowed for linked IC document
            ICPostingMgt_LC.SalesLineCheckChange(Rec, Rec.FieldNo(Quantity));

            // [cronus-object-functions] Check item availability.
            SalesLineFunctions_LC.CheckAvailabilityInSalesOrderLine_FN(Rec, CurrFieldNo);

            // [invoiced-qty] Update "Quantity in Invoice" on sales shipment.
            BETFNInvoicedQtyMgt.UpdateQuantityInInvoice(Rec, xRec);

            // [invoiced-qty] Update "Quantity in Cr. Memo" on return receipt.
            BETFNInvoicedQtyMgt.UpdateQuantityInCrMemo(Rec, xRec);

            // [freight-costs] Prüfung Frachtkostenmenge (Menge in Rechnung ändern).
            WhseFreightCostMgt_LC.UpdateQtyInInvInPostedWhseAdditionalCostsChange(Rec, xRec);
        end;
    end;

    [EventSubscriber(ObjectType::Table, Database::"Sales Line", OnValidateNoOnBeforeUpdateDates, '', false, false)]
    local procedure OnValidateNoOnBeforeUpdateDates_FN(var SalesLine: Record "Sales Line"; xSalesLine: Record "Sales Line"; SalesHeader: Record "Sales Header"; CallingFieldNo: Integer; var IsHandled: Boolean)
    var
        SalesLineFunctions_LC: Codeunit "BET FN Sales Line Functions";
    begin
        // [cronus-object-functions] Skip shipment date calculation using calendar.
        SalesLineFunctions_LC.CalcShipmentDate(SalesHeader, SalesLine, IsHandled);
    end;

    [EventSubscriber(ObjectType::Table, Database::"Sales Line", OnAfterAssignHeaderValues, '', false, false)]
    local procedure OnAfterAssignHeaderValues_FN(var SalesLine: Record "Sales Line"; SalesHeader: Record "Sales Header")
    var
        SalesLineFunctions_LC: Codeunit "BET FN Sales Line Functions";
    begin
        // [cronus-object-functions] Copy FN fields from header to line.
        SalesLineFunctions_LC.AssignHeaderValues_FN(SalesLine, SalesHeader);
    end;

    [EventSubscriber(ObjectType::Table, Database::"Sales Line", OnAfterValidateEvent, "Shipment Date", false, false)]
    local procedure OnAfterValidateShipmentDate_FN(var Rec: Record "Sales Line"; var xRec: Record "Sales Line"; CurrFieldNo: Integer)
    var
        BETFNSalesPriceCalcFuncs: Codeunit "BET FN Sales Price Calc Funcs";
    begin
        // [price-calculation] Execute price finding in sales order using shipment date.
        BETFNSalesPriceCalcFuncs.CalcUnitPriceOnChangedShipmentDate(Rec, xRec, CurrFieldNo);

        // [price-calculation] Calc. "Gross Sale Price" using shipment date.
        BETFNSalesPriceCalcFuncs.CalcGrossSalesPriceForShipmentDate(Rec, xRec);
    end;

    [EventSubscriber(ObjectType::Table, Database::"Sales Line", OnAfterValidateEvent, Type, false, false)]
    local procedure OnAfterValidateType_FN(var Rec: Record "Sales Line"; var xRec: Record "Sales Line"; CurrFieldNo: Integer)
    var
        FashionExtendedTextMgt_LC: Codeunit "BET FN Advanced Text Mgt";
        ICPostingMgt_LC: Codeunit "BET FN Intercompany Post Mgt";
    begin
        if not Rec.IsTemporary() then begin
            // [intercompany] Check if action is allowed for linked IC document.
            ICPostingMgt_LC.SalesLineCheckChange(Rec, CurrFieldNo);

            // [adv-text] Adv Text Mgt.
            FashionExtendedTextMgt_LC.TraceSalesLineValidates(Rec, xRec, Rec.FieldNo(Type));
        end;
    end;

    [EventSubscriber(ObjectType::Table, Database::"Sales Line", OnAfterValidateEvent, "No.", false, false)]
    local procedure OnAfterValidateNo_FN(var Rec: Record "Sales Line"; var xRec: Record "Sales Line"; CurrFieldNo: Integer)
    var
        FashionExtendedTextMgt_LC: Codeunit "BET FN Advanced Text Mgt";
        BETFNICDropShippingMgt: Codeunit "BET FN IC Drop Shipping Mgt.";
        ICPostingMgt_LC: Codeunit "BET FN Intercompany Post Mgt";
        SalesLineFunctions_LC: Codeunit "BET FN Sales Line Functions";
        BETFNSalesPriceCalcFuncs: Codeunit "BET FN Sales Price Calc Funcs";
        BETFNValueAddedServMgt_LC: Codeunit "BET FN Value Added Serv. Mgt.";
    begin
        // [cronus-object-functions]  Get() item variant, size run, size or colour if only one of them exists for the item.
        SalesLineFunctions_LC.CallGetSingleFashionAttributesForItemNo(Rec, CurrFieldNo);

        // [price-calculation] Calc. Gross Sale Price for item no.
        BETFNSalesPriceCalcFuncs.CalcGrossSalesPriceForItemNo(Rec, xRec);

        if not Rec.IsTemporary() then begin
            // [intercompany] Check if action is allowed for linked IC document.
            ICPostingMgt_LC.SalesLineCheckChange(Rec, CurrFieldNo);

            // [adv-text] Adv Text Mgt.
            FashionExtendedTextMgt_LC.TraceSalesLineValidates(Rec, xRec, Rec.FieldNo("No."));

            // [value-added-services] validate
            BETFNValueAddedServMgt_LC.TraceSalesLineValidates(Rec, xRec, Rec.FieldNo("No."));

            // [ic-drop-shipping] Set Drop Shipment
            BETFNICDropShippingMgt.SetDropShipmentInSalesLine(Rec);
        end;
    end;

    [EventSubscriber(ObjectType::Table, Database::"Sales Line", OnAfterValidateEvent, "Location Code", false, false)]
    local procedure OnAfterValidateLocationCode_FN(var Rec: Record "Sales Line"; var xRec: Record "Sales Line"; CurrFieldNo: Integer)
    var
        BETFNICDropShippingMgt: Codeunit "BET FN IC Drop Shipping Mgt.";
        ICPostingMgt_LC: Codeunit "BET FN Intercompany Post Mgt";
        BETFNSalesPriceCalcFuncs: Codeunit "BET FN Sales Price Calc Funcs";
    begin
        // [price-calculation] Gross Sale Price.
        BETFNSalesPriceCalcFuncs.CalcGrossSalesPriceForLocationCode(Rec, xRec);

        if not Rec.IsTemporary() then begin
            // [intercompany] Check if action is allowed for linked IC document.
            ICPostingMgt_LC.SalesLineCheckChange(Rec, CurrFieldNo);
            // [ic-drop-shipping] Check change of location
            BETFNICDropShippingMgt.CheckValidateLocationCodeInSalesLine(Rec, xRec);
        end;
    end;

    [EventSubscriber(ObjectType::Table, Database::"Sales Line", OnBeforeValidateEvent, "Variant Code", false, false)]
    local procedure OnBeforeValidateVariant(var Rec: Record "Sales Line"; var xRec: Record "Sales Line"; CurrFieldNo: Integer)
    var
        BETFNDocumentLinesCheck: Codeunit "BET FN Document Lines Check";
    begin
        // [fn core] Checks if the document line is allowed to modify the variant releated fields (variant, colour, size run, size).
        BETFNDocumentLinesCheck.CheckModifyVariantReleatedFieldsAllowed(Database::"Sales Line", xRec, Rec, Rec.FieldNo("Variant Code"));
    end;

    [EventSubscriber(ObjectType::Table, Database::"Sales Line", OnAfterValidateEvent, "Variant Code", false, false)]
    local procedure OnAfterValidateVariant_FN(var Rec: Record "Sales Line"; var xRec: Record "Sales Line"; CurrFieldNo: Integer)
    var
        ICPostingMgt_LC: Codeunit "BET FN Intercompany Post Mgt";
        SalesLineFunctions_LC: Codeunit "BET FN Sales Line Functions";
        BETFNSalesPriceCalcFuncs: Codeunit "BET FN Sales Price Calc Funcs";
    begin
        // [cronus-object-functions] FN Masterdata.
        SalesLineFunctions_LC.VerifyFashionAttributes_FN(Rec, Rec.FieldNo("Variant Code"));

        // [cronus-object-functions]  Set EAN code for item variant.
        SalesLineFunctions_LC.SetEANCode(Rec, xRec);

        // [price-calculation] Calc. Gross Sale Price.
        BETFNSalesPriceCalcFuncs.CalcGrossSalesPriceForVariantCode(Rec, xRec);

        if not Rec.IsTemporary() then
            // [intercompany] Check if action is allowed for linked IC document.
            ICPostingMgt_LC.SalesLineCheckChange(Rec, CurrFieldNo);
    end;

    [EventSubscriber(ObjectType::Table, Database::"Sales Line", OnAfterValidateEvent, "Unit Price", false, false)]
    local procedure OnAfterValidateUnitPrice_FN(var Rec: Record "Sales Line"; var xRec: Record "Sales Line"; CurrFieldNo: Integer)
    var
        SalesLineFunctions_LC: Codeunit "BET FN Sales Line Functions";
    begin
        // [consignment]
        if (Rec."Unit Price" <> xRec."Unit Price") then
            SalesLineFunctions_LC.CalcUnitCostConsignment(Rec);
    end;

    [EventSubscriber(ObjectType::Table, Database::"Sales Line", OnAfterValidateEvent, "Posting Date", false, false)]
    local procedure OnAfterValidatePostingDate_FN(var Rec: Record "Sales Line"; var xRec: Record "Sales Line"; CurrFieldNo: Integer)
    var
        SalesLineFunctions_LC: Codeunit "BET FN Sales Line Functions";
    begin
        // [consignment]
        if (Rec."Posting Date" <> xRec."Posting Date") then
            SalesLineFunctions_LC.CalcUnitCostConsignment(Rec);
    end;

    [EventSubscriber(ObjectType::Table, Database::"Sales Line", OnAfterValidateEvent, "Unit of Measure Code", false, false)]
    local procedure OnAfterValidateUnitOfMeasureCode_FN(var Rec: Record "Sales Line"; var xRec: Record "Sales Line"; CurrFieldNo: Integer)
    var
        BETFNIntercompanyPostMgt: Codeunit "BET FN Intercompany Post Mgt";
        BETFNSalesPriceCalcFuncs: Codeunit "BET FN Sales Price Calc Funcs";
    begin
        if not Rec.IsTemporary() then
            // [intercompany] Check if action is allowed for linked IC document
            BETFNIntercompanyPostMgt.SalesLineCheckChange(Rec, CurrFieldNo);

        // [price-calculation] Calc. Gross Sale Price.
        BETFNSalesPriceCalcFuncs.CalcGrossSalesPriceForUnitOfMeasureCode(Rec, xRec);
    end;


    [EventSubscriber(ObjectType::Table, Database::"Sales Line", OnAfterUpdateAmounts, '', false, false)]
    local procedure OnAfterUpdateAmounts_FN(var SalesLine: Record "Sales Line"; var xSalesLine: Record "Sales Line"; CurrentFieldNo: Integer)
    var
        SalesLineFunctions_LC: Codeunit "BET FN Sales Line Functions";
        BETFNFeatureKeyMgt: Codeunit "BET FN Feature Key Mig";
    begin
        // [cronus-object-functions] Calculate "Amount (LCY)".
        SalesLineFunctions_LC.CalcAmountLCY(SalesLine);

        // [cronus-object-functions] Calculate "Canceled Amount (LCY)".
        if BETFNFeatureKeyMgt.IsCancelEntryEnabled() then
            SalesLineFunctions_LC.UpdateCanceledAmounts(SalesLine)
        else
            SalesLineFunctions_LC.UpdCanceledAmountLCY_FN(SalesLine);

        // [cronus-object-functions]  Calculate "Discount Amount Gross (LCY)".
        SalesLineFunctions_LC.CalcRealizedGrossSalesPrice_FN(SalesLine);
    end;

    [EventSubscriber(ObjectType::Table, Database::"Sales Line", OnAfterUpdateBaseAmounts, '', false, false)]
    local procedure OnAfterUpdateBaseAmounts_FN(var SalesLine: Record "Sales Line"; var xSalesLine: Record "Sales Line"; CurrentFieldNo: Integer)
    var
        SalesLineFunctions_LC: Codeunit "BET FN Sales Line Functions";
    begin
        // [cronus-object-functions]  Calculate "Amount (LCY)".
        SalesLineFunctions_LC.CalcAmountLCY(SalesLine);
    end;

    [EventSubscriber(ObjectType::Table, Database::"Sales Line", OnAfterAssignItemUOM, '', false, false)]
    local procedure OnAfterAssignItemUOM_FN(var SalesLine: Record "Sales Line"; Item: Record Item; CurrentFieldNo: Integer)
    var
        SalesLineFunctions_LC: Codeunit "BET FN Sales Line Functions";
    begin
        // [cronus-object-functions]  Set weight fields for item/item variant.
        SalesLineFunctions_LC.GetWeights_FN(SalesLine, Item);
    end;

    [EventSubscriber(ObjectType::Table, Database::"Sales Line", OnAfterInitOutstandingAmount, '', false, false)]
    local procedure OnAfterInitOutstandingAmount_FN(var SalesLine: Record "Sales Line"; SalesHeader: Record "Sales Header"; Currency: Record Currency)
    var
        SalesLineFunctions_LC: Codeunit "BET FN Sales Line Functions";
    begin
        // [cronus-object-functions] Calc FN outstanding amount fields.
        SalesLineFunctions_LC.InitOutstandingAmount_FN(SalesLine, Currency);
    end;

    [EventSubscriber(ObjectType::Table, Database::"Sales Line", OnAfterCopyFromItem, '', false, false)]
    local procedure OnAfterCopyFromItem_FN(var SalesLine: Record "Sales Line"; Item: Record Item; CurrentFieldNo: Integer)
    var
        ConsignmentMgt_LC: Codeunit "BET FN Consignment Mgt";
        SalesLineFunctions_LC: Codeunit "BET FN Sales Line Functions";
    begin
        // [cronus-object-functions] Copy attributes from item to salesline.
        SalesLineFunctions_LC.CopyFromItem_FN(SalesLine, Item);

        // [consignment] Konsignationstyp & ggf. abweichende Buchungsgruppen holen.
        ConsignmentMgt_LC.SetConsignmentValuesOnSalesLine(SalesLine, SalesLine.FieldNo("No."));

        // [cronus-object-functions] Set innercompany fields.
        SalesLineFunctions_LC.CallSetIsInnerCompanyPosting(SalesLine);
    end;

    [EventSubscriber(ObjectType::Table, Database::"Sales Line", OnUpdateUnitPriceOnBeforeFindPrice, '', false, false)]
    local procedure OnUpdateUnitPriceOnBeforeFindPrice_FN(SalesHeader: Record "Sales Header"; var SalesLine: Record "Sales Line"; CalledByFieldNo: Integer; CallingFieldNo: Integer; var IsHandled: Boolean)
    var
        SalesLineFunctions_LC: Codeunit "BET FN Sales Line Functions";
    begin
        // [cronus-object-functions] Get() unit price for sales return order from last posted invoice.
        SalesLineFunctions_LC.GetUnitPriceForReturnOrder(SalesLine, IsHandled);
    end;

    [EventSubscriber(ObjectType::Table, Database::"Sales Line", OnBeforeValidateEvent, "Unit Price", false, false)]
    local procedure OnBeforeValidateUnitPrice_FN(var Rec: Record "Sales Line"; var xRec: Record "Sales Line"; CurrFieldNo: Integer)
    var
        SalesLineFunctions_LC: Codeunit "BET FN Sales Line Functions";
    begin
        // [cronus-object-functions] TestStatusOpen before validating the unit price
        SalesLineFunctions_LC.TestStatusOpen(Rec);
    end;

    [EventSubscriber(ObjectType::Table, Database::"Sales Line", OnBeforeGetUnitCost, '', false, false)]
    local procedure OnBeforeGetUnitCost_FN(var SalesLine: Record "Sales Line"; var IsHandled: Boolean)
    var
        SalesLineFunctions_LC: Codeunit "BET FN Sales Line Functions";
    begin
        // [cronus-object-functions] Set correct unit cost on return order.
        SalesLineFunctions_LC.GetUnitCost_FN(SalesLine, 0, IsHandled);
    end;

    [EventSubscriber(ObjectType::Table, Database::"Sales Line", OnBeforeUpdateDates, '', false, false)]
    local procedure OnBeforeUpdateDates_FN(var SalesLine: Record "Sales Line"; var IsHandled: Boolean)
    var
        FashionSetup_LT: Record "BET FN Fashion Setup";
        BETFNHelpersSetup_LC: Codeunit "BET FN Helpers - Setup";
    begin
        // [cronus-object-functions] Skip date updates in sales order.
        BETFNHelpersSetup_LC.GetFashionSetup(FashionSetup_LT);
        if not FashionSetup_LT."Use Calendar for Sale" then
            IsHandled := true;
    end;

    [EventSubscriber(ObjectType::Table, Database::"Sales Line", OnBeforeCheckItemAvailable, '', false, false)]
    local procedure OnBeforeCheckItemAvailable_FN(var SalesLine: Record "Sales Line"; CalledByFieldNo: Integer; var IsHandled: Boolean; CurrentFieldNo: Integer; xSalesLine: Record "Sales Line")
    var
        BETFNSalesLineFunctions: Codeunit "BET FN Sales Line Functions";
    begin
        // [cronus-object-functions]
        // BETFNSalesLineFunctions.OnAfterCreateDimTableIDs_FN(SalesLine, CallingFieldNo, TableID, No);
        BETFNSalesLineFunctions.HideCronusAvailabilityNotification(SalesLine, IsHandled);
    end;

    [EventSubscriber(ObjectType::Table, Database::"Sales Line", OnBeforeCheckAssocPurchOrder, '', false, false)]
    local procedure OnBeforeCheckAssocPurchOrder(var SalesLine: Record "Sales Line"; TheFieldCaption: Text[250]; var IsHandled: Boolean; xSalesLine: Record "Sales Line")
    var
        BETFNICDSPurchaseMgt: Codeunit "BET FN ICDS Purchase Mgt.";
    begin
        // [ic-drop-shipping]
        BETFNICDSPurchaseMgt.CheckSalesLineForICDropShippingException(SalesLine, IsHandled, xSalesLine);
    end;

    [EventSubscriber(ObjectType::Table, Database::"Sales Line", OnBeforeValidateEvent, Type, false, false)]
    local procedure OnBeforeValidateType(var Rec: Record "Sales Line"; var xRec: Record "Sales Line"; CurrFieldNo: Integer)
    var
        BETFNICDSSalesMgt: Codeunit "BET FN ICDS Sales Mgt.";
    begin
        if not Rec.IsTemporary() then
            // [ic-drop-shipping]
            BETFNICDSSalesMgt.CheckAssocPurchaseReturnOrder(Rec, CopyStr(Rec.FieldCaption(Type), 1, 250));
    end;

    [EventSubscriber(ObjectType::Table, Database::"Sales Line", OnBeforeValidateEvent, "No.", false, false)]
    local procedure OnBeforeValidateNo(var Rec: Record "Sales Line"; var xRec: Record "Sales Line"; CurrFieldNo: Integer)
    var
        BETFNICDSSalesMgt: Codeunit "BET FN ICDS Sales Mgt.";
    begin
        if not Rec.IsTemporary() then
            // [ic-drop-shipping]
            BETFNICDSSalesMgt.CheckAssocPurchaseReturnOrder(Rec, CopyStr(Rec.FieldCaption("No."), 1, 250));
    end;

    [EventSubscriber(ObjectType::Table, Database::"Sales Line", OnBeforeValidateEvent, "Variant Code", false, false)]
    local procedure OnBeforeValidateVariantCode(var Rec: Record "Sales Line"; var xRec: Record "Sales Line"; CurrFieldNo: Integer)
    var
        BETFNICDSSalesMgt: Codeunit "BET FN ICDS Sales Mgt.";
    begin
        if not Rec.IsTemporary() then
            // [ic-drop-shipping]
            BETFNICDSSalesMgt.CheckAssocPurchaseReturnOrder(Rec, CopyStr(Rec.FieldCaption("Variant Code"), 1, 250));
    end;

    [EventSubscriber(ObjectType::Table, Database::"Sales Line", OnBeforeValidateEvent, "Location Code", false, false)]
    local procedure OnBeforeValidateLocationCode(var Rec: Record "Sales Line"; var xRec: Record "Sales Line"; CurrFieldNo: Integer)
    var
        BETFNICDSSalesMgt: Codeunit "BET FN ICDS Sales Mgt.";
    begin
        if not Rec.IsTemporary() then
            // [ic-drop-shipping]
            BETFNICDSSalesMgt.CheckAssocPurchaseReturnOrder(Rec, CopyStr(Rec.FieldCaption("Location Code"), 1, 250));
    end;

    [EventSubscriber(ObjectType::Table, Database::"Sales Line", OnBeforeValidateEvent, "Unit of Measure Code", false, false)]
    local procedure OnBeforeValidateUnitOfMeasureCode(var Rec: Record "Sales Line"; var xRec: Record "Sales Line"; CurrFieldNo: Integer)
    var
        BETFNICDSSalesMgt: Codeunit "BET FN ICDS Sales Mgt.";
    begin
        if not Rec.IsTemporary() then
            // [ic-drop-shipping]
            BETFNICDSSalesMgt.CheckAssocPurchaseReturnOrder(Rec, CopyStr(Rec.FieldCaption("Unit of Measure Code"), 1, 250));
    end;

    [EventSubscriber(ObjectType::Table, Database::"Sales Line", OnBeforeValidateEvent, "Purchasing Code", false, false)]
    local procedure OnBeforeValidatePurchasingCode(var Rec: Record "Sales Line"; var xRec: Record "Sales Line"; CurrFieldNo: Integer)
    var
        BETFNICDSSalesMgt: Codeunit "BET FN ICDS Sales Mgt.";
    begin
        if not Rec.IsTemporary() then
            // [ic-drop-shipping]
            BETFNICDSSalesMgt.CheckAssocPurchaseReturnOrder(Rec, CopyStr(Rec.FieldCaption("Purchasing Code"), 1, 250));
    end;

    [EventSubscriber(ObjectType::Table, Database::"Sales Line", OnAfterInitDefaultDimensionSources, '', false, false)]
    local procedure OnAfterInitDefaultDimensionSources_FN(var SalesLine: Record "Sales Line"; var DefaultDimSource: List of [Dictionary of [Integer, Code[20]]]; FieldNo: Integer)
    var
        BETFNSalesLineFunctions: Codeunit "BET FN Sales Line Functions";
    begin
        BETFNSalesLineFunctions.OnAfterInitDefaultDimensionSources_FN(SalesLine, DefaultDimSource, FieldNo);
    end;

    [EventSubscriber(ObjectType::Table, Database::"Sales Line", OnCreateDimFromDefaultDimOnBeforeCreateDim, '', false, false)]
    local procedure OnCreateDimFromDefaultDimOnBeforeCreateDim_FN(var SalesHeader: Record "Sales Header"; var SalesLine: Record "Sales Line"; var ShouldCreateDim: Boolean)
    var
        BETFNSalesLineFunctions: Codeunit "BET FN Sales Line Functions";
    begin
        BETFNSalesLineFunctions.OnCreateDimFromDefaultDimOnBeforeCreateDim_FN(SalesHeader, SalesLine, ShouldCreateDim);
    end;

    [EventSubscriber(ObjectType::Table, Database::"Sales Line", OnAfterModifyEvent, '', false, false)]
    local procedure OnAfterModify_FN(var Rec: Record "Sales Line"; RunTrigger: Boolean)
    var
        BETFNCommissionMgt: Codeunit "BET FN Commission Mgt";
    begin
        if RunTrigger and not Rec.IsTemporary() then
            BETFNCommissionMgt.CreateSalesCommissionLinesFromModify(Rec, RunTrigger);
    end;

    [EventSubscriber(ObjectType::Table, Database::"Sales Line", OnBeforeInsertEvent, '', false, false)]
    local procedure OnBeforeInsertSalesLine_FN(var Rec: Record "Sales Line"; RunTrigger: Boolean)
    var
        SalesHeader: Record "Sales Header";
        SalesHeaderFunctions: Codeunit "BET FN Sales Header Functions";
    begin
        if Rec.IsTemporary() then
            exit;
        if not RunTrigger then
            exit;
        if SalesHeader.Get(Rec."Document Type", Rec."Document No.") then
            SalesHeaderFunctions.CheckOrderTypeMandatory(SalesHeader);
    end;

}
