codeunit 5407826 T_37_SalesLine_EH
{
    // beterna OST 12.01.18 Objekt angelegt
    // beterna USC 01.02.18 Auslagerung aus T37
    // beterna MTH 12.03.18 Provisionsfunktionen
    // beterna KWE 07.01.2020 - Events aus bc15cu2 übernommen


    trigger OnRun()
    begin
    end;

    [EventSubscriber(ObjectType::Table, Database::"Sales Line", 'OnBeforeModifyEvent', '', false, false)]
    local procedure OnBeforeModifyEvent_FN(var Rec: Record "Sales Line"; var xRec: Record "Sales Line"; RunTrigger: Boolean)
    var
        SalesLineFunctions_LC: Codeunit "Sales Line Functions";
    begin
        // beterna SKe 06.09.2019
        if not Rec.IsTemporary() then
            if RunTrigger then
                // Set last modification fields
                SalesLineFunctions_LC.SetModificationFieldsOnSalesLine_FN(Rec);
    end;

    [EventSubscriber(ObjectType::Table, Database::"Sales Line", 'OnAfterInsertEvent', '', false, false)]
    local procedure OnAfterInsertEvent_FN(var Rec: Record "Sales Line"; RunTrigger: Boolean)
    var
        CommissionMgt_LC: Codeunit "Commission Mgt.";
        FashionExtendedTextMgt_LC: Codeunit "Advanced Text Mgt.";
    begin
        if not Rec.IsTemporary() then
            if RunTrigger then begin
                // [PROV] Create sales commission lines for sales line
                CommissionMgt_LC.CreateSalesCommissionLines(Rec);

                // [TB] Adv Text Mgt insert
                FashionExtendedTextMgt_LC.TraceSalesLineOnInsert(Rec);
            end;
    end;

    [EventSubscriber(ObjectType::Table, Database::"Sales Line", 'OnBeforeDeleteEvent', '', false, false)]
    local procedure OnBeforeDeleteEvent_FN(var Rec: Record "Sales Line"; RunTrigger: Boolean)
    var
        SalesLineFunctions_LC: Codeunit "Sales Line Functions";
        ICPostingMgt_LC: Codeunit "IC Posting Mgt.";
    begin
        if not Rec.IsTemporary() then
            if RunTrigger then begin
                // Set block order quantity if sales order is a block order
                SalesLineFunctions_LC.SetBlockOrderQuantity(Rec);

                // Reset "Quantity in Cr. Memo" on return receipt line
                SalesLineFunctions_LC.ResetQuantityInCrMemo(Rec);

                // Reset "Quantity in Invoice" on sales shipment line
                SalesLineFunctions_LC.ResetQuantityInInvoice(Rec);

                // [IC] Check if action is allowed for linked IC document
                ICPostingMgt_LC.SalesLineCheckChange(Rec, 0);
            end;
    end;

    [EventSubscriber(ObjectType::Table, Database::"Sales Line", 'OnAfterDeleteEvent', '', false, false)]
    local procedure OnAfterDeleteEvent_FN(var Rec: Record "Sales Line"; RunTrigger: Boolean)
    var
        CommissionMgt_LC: Codeunit "Commission Mgt.";
        SubstituteOrderMgt_LC: Codeunit "Substitute Order Mgt.";
        WhseFreightCostMgt_LC: Codeunit "Whse. Freight Cost Mgt.";
        LotMgt_LC: Codeunit "Lot Mgt.";
        FashionExtendedTextMgt_LC: Codeunit "Advanced Text Mgt.";
    begin
        if not Rec.IsTemporary() then
            if RunTrigger then begin
                // [PROV] Delete sales commission lines for sales line
                CommissionMgt_LC.DeleteSalesDocCommissionLines(Rec);

                // Substitute orders: clear linked sales line
                SubstituteOrderMgt_LC.DeleteLinksForOrderSalesLines(Rec);
                SubstituteOrderMgt_LC.DeleteLinksForReturnOrderSalesLines(Rec);

                // [FK] BEDAV SF 26.02.16 Menge in Rechnung auf Frachtkosten setzen
                WhseFreightCostMgt_LC.UpdateQtyInInvInPostedWhseAdditionalCostsDelete(Rec);

                // Delete all sales lines with same lot code
                LotMgt_LC.DeleteLotFromSalesLine_FN(Rec);

                // [TB] Adv Text Mgt delete
                FashionExtendedTextMgt_LC.TraceSalesLineOnDelete(Rec);
            end;
    end;

    [EventSubscriber(ObjectType::Table, Database::"Sales Line", 'OnAfterValidateEvent', 'Quantity', false, false)]
    local procedure OnAfterValidateQuantityEvent_FN(var Rec: Record "Sales Line"; var xRec: Record "Sales Line"; CurrFieldNo: Integer)
    var
        SalesLineFunctions_LC: Codeunit "Sales Line Functions";
        WhseFreightCostMgt_LC: Codeunit "Whse. Freight Cost Mgt.";
        WebshopAvailabilityMgt_LC: Codeunit "Webshop Availability Mgt.";
    begin
        // beterna OST 12.01.18
        if not Rec.IsTemporary() then begin
            // Update "Quantity in Invoice" on sales shipment
            SalesLineFunctions_LC.UpdateQuantityInInvoice(Rec, xRec);

            // Update "Quantity in Cr. Memo" on return receipt
            SalesLineFunctions_LC.UpdateQuantityInCrMemo(Rec, xRec);

            // [FK] BEDAV SF 26.02.16 Prüfung Frachtkostenmenge (Menge in Rechnung ändern)
            WhseFreightCostMgt_LC.UpdateQtyInInvInPostedWhseAdditionalCostsChange(Rec, xRec);

            // [BC] Check if webshop availability needs to be updated
            WebshopAvailabilityMgt_LC.UpdateWebshopAvailability(Rec);
        end;
    end;

    [EventSubscriber(ObjectType::Table, Database::"Sales Line", 'OnValidateNoOnBeforeUpdateDates', '', false, false)]
    local procedure OnValidateNoOnBeforeUpdateDates_FN(var SalesLine: Record "Sales Line"; xSalesLine: Record "Sales Line"; SalesHeader: Record "Sales Header"; CallingFieldNo: Integer; var IsHandled: Boolean)
    var
        SalesLineFunctions_LC: Codeunit "Sales Line Functions";
    begin
        // beterna SKe 10.09.2019
        // Skip shipment date calculation using calendar
        SalesLineFunctions_LC.CalcShipmentDate(SalesHeader, SalesLine, IsHandled);
    end;

    [EventSubscriber(ObjectType::Table, Database::"Sales Line", 'OnAfterAssignHeaderValues', '', false, false)]
    local procedure OnAfterAssignHeaderValues_FN(var SalesLine: Record "Sales Line"; SalesHeader: Record "Sales Header")
    var
        SalesLineFunctions_LC: Codeunit "Sales Line Functions";
    begin
        // beterna USC 01.02.18
        // Copy FN fields from header to line
        SalesLineFunctions_LC.AssignHeaderValues_FN(SalesLine, SalesHeader);
    end;

    [EventSubscriber(ObjectType::Table, Database::"Sales Line", 'OnAfterValidateEvent', 'Shipment Date', false, false)]
    [Scope('OnPrem')]
    procedure OnAfterValidateShipmentDate_FN(var Rec: Record "Sales Line"; var xRec: Record "Sales Line"; CurrFieldNo: Integer)
    var
        SalesLineFunctions_LC: Codeunit "Sales Line Functions";
    begin
        // beterna SKe 06.08.2019
        // Execute price finding in sales order using shipment date
        SalesLineFunctions_LC.CalcUnitPriceOnChangedShipmentDate(Rec, xRec, CurrFieldNo);

        // Calc. "Gross Sale Price" using shipment date
        SalesLineFunctions_LC.CalcGrossSalesPriceForShipmentDate(Rec, xRec);
    end;

    [EventSubscriber(ObjectType::Table, Database::"Sales Line", 'OnAfterValidateEvent', 'Type', false, false)]
    local procedure OnAfterValidateType_FN(var Rec: Record "Sales Line"; var xRec: Record "Sales Line"; CurrFieldNo: Integer)
    var
        ICPostingMgt_LC: Codeunit "IC Posting Mgt.";
        FashionExtendedTextMgt_LC: Codeunit "Advanced Text Mgt.";
    begin
        if not Rec.IsTemporary() then begin
            // [IC] Check if action is allowed for linked IC document
            ICPostingMgt_LC.SalesLineCheckChange(Rec, CurrFieldNo);

            // [TB] Adv Text Mgt
            FashionExtendedTextMgt_LC.TraceSalesLineValidates(Rec, xRec, Rec.FieldNo(Type));
        end;
    end;

    [EventSubscriber(ObjectType::Table, Database::"Sales Line", 'OnAfterValidateEvent', 'No.', false, false)]
    local procedure OnAfterValidateNo_FN(var Rec: Record "Sales Line"; var xRec: Record "Sales Line"; CurrFieldNo: Integer)
    var
        ICPostingMgt_LC: Codeunit "IC Posting Mgt.";
        SalesLineFunctions_LC: Codeunit "Sales Line Functions";
        FashionExtendedTextMgt_LC: Codeunit "Advanced Text Mgt.";
    begin
        // Get() item variant, size run, size or colour if only one of them exists for the item
        SalesLineFunctions_LC.CallGetSingleFashionAttributesForItemNo(Rec, CurrFieldNo);

        // Calc. Gross Sale Price for item no.
        SalesLineFunctions_LC.CalcGrossSalesPriceForItemNo(Rec, xRec);

        if not Rec.IsTemporary() then begin
            // [IC] Check if action is allowed for linked IC document
            ICPostingMgt_LC.SalesLineCheckChange(Rec, CurrFieldNo);

            // [TB] Adv Text Mgt
            FashionExtendedTextMgt_LC.TraceSalesLineValidates(Rec, xRec, Rec.FieldNo("No."));
        end;
    end;

    [EventSubscriber(ObjectType::Table, Database::"Sales Line", 'OnAfterValidateEvent', 'Location Code', false, false)]
    local procedure OnAfterValidateLocationCode_FN(var Rec: Record "Sales Line"; var xRec: Record "Sales Line"; CurrFieldNo: Integer)
    var
        ICPostingMgt_LC: Codeunit "IC Posting Mgt.";
        SalesLineFunctions_LC: Codeunit "Sales Line Functions";
    begin
        // Gross Sale Price
        SalesLineFunctions_LC.CalcGrossSalesPriceForLocationCode(Rec, xRec);

        if not Rec.IsTemporary() then begin
            // [IC] Check if action is allowed for linked IC document
            ICPostingMgt_LC.SalesLineCheckChange(Rec, CurrFieldNo);

            // DIM of Location
            SalesLineFunctions_LC.CreateDIMOfLocation(Rec);
        end;
    end;

    [EventSubscriber(ObjectType::Table, Database::"Sales Line", 'OnAfterValidateEvent', 'Quantity', false, false)]
    local procedure OnAfterValidateQuantity_FN(var Rec: Record "Sales Line"; var xRec: Record "Sales Line"; CurrFieldNo: Integer)
    var
        ICPostingMgt_LC: Codeunit "IC Posting Mgt.";
        SalesLineFunctions_LC: Codeunit "Sales Line Functions";
    begin
        if not Rec.IsTemporary() then begin
            // [IC] Check if action is allowed for linked IC document
            ICPostingMgt_LC.SalesLineCheckChange(Rec, CurrFieldNo);

            // Check item availability
            SalesLineFunctions_LC.CheckAvailabilityInSalesOrderLine_FN(Rec, CurrFieldNo);
        end;

        // Set "Amount (LCY)" to zero if amount/quantity is zero
        SalesLineFunctions_LC.ResetAmountLCY(Rec);
    end;

    [EventSubscriber(ObjectType::Table, Database::"Sales Line", 'OnAfterValidateEvent', 'Variant Code', false, false)]
    local procedure OnAfterValidateVariant_FN(var Rec: Record "Sales Line"; var xRec: Record "Sales Line"; CurrFieldNo: Integer)
    var
        ICPostingMgt_LC: Codeunit "IC Posting Mgt.";
        SalesLineFunctions_LC: Codeunit "Sales Line Functions";
    begin
        // FN Masterdata
        SalesLineFunctions_LC.VerifyFashionAttributes_FN(Rec, Rec.FieldNo("Variant Code"));

        // Set EAN code for item variant
        SalesLineFunctions_LC.SetEANCode(Rec, xRec);

        // Calc. Gross Sale Price
        SalesLineFunctions_LC.CalcGrossSalesPriceForVariantCode(Rec, xRec);

        if not Rec.IsTemporary() then
            // [IC] Check if action is allowed for linked IC document
            ICPostingMgt_LC.SalesLineCheckChange(Rec, CurrFieldNo);
    end;

    [EventSubscriber(ObjectType::Table, Database::"Sales Line", 'OnAfterValidateEvent', 'Unit of Measure', false, false)]
    local procedure OnAfterValidateUnitOfMeasureCode_FN(var Rec: Record "Sales Line"; var xRec: Record "Sales Line"; CurrFieldNo: Integer)
    var
        ICPostingMgt_LC: Codeunit "IC Posting Mgt.";
    begin
        if not Rec.IsTemporary() then
            // [IC] Check if action is allowed for linked IC document
            ICPostingMgt_LC.SalesLineCheckChange(Rec, CurrFieldNo);
    end;

    [EventSubscriber(ObjectType::Table, Database::"Sales Line", 'OnAfterUpdateAmounts', '', false, false)]
    local procedure OnAfterUpdateAmounts_FN(var SalesLine: Record "Sales Line"; var xSalesLine: Record "Sales Line"; CurrentFieldNo: Integer)
    var
        SalesLineFunctions_LC: Codeunit "Sales Line Functions";
    begin
        // Calculate "Amount (LCY)"
        SalesLineFunctions_LC.CalcAmountLCY(SalesLine);

        // Calculate "Canceled Amount (LCY)"
        SalesLineFunctions_LC.UpdCanceledAmountLCY_FN(SalesLine);

        // Calculate "Discount Amount Gross (LCY)"
        SalesLineFunctions_LC.CalcRealizedGrossSalesPrice_FN(SalesLine);
    end;

    [EventSubscriber(ObjectType::Table, Database::"Sales Line", 'OnAfterUpdateBaseAmounts', '', false, false)]
    local procedure OnAfterUpdateBaseAmounts_FN(var SalesLine: Record "Sales Line"; var xSalesLine: Record "Sales Line"; CurrentFieldNo: Integer)
    var
        SalesLineFunctions_LC: Codeunit "Sales Line Functions";
    begin
        // Calculate "Amount (LCY)"
        SalesLineFunctions_LC.CalcAmountLCY(SalesLine);
    end;

    [EventSubscriber(ObjectType::Table, Database::"Sales Line", 'OnAfterAssignItemUOM', '', false, false)]
    local procedure OnAfterAssignItemUOM_FN(var SalesLine: Record "Sales Line"; Item: Record Item; CurrentFieldNo: Integer)
    var
        SalesLineFunctions_LC: Codeunit "Sales Line Functions";
    begin
        // beterna SKe 18.09.2019
        // Set weight fields for item/item variant
        SalesLineFunctions_LC.GetWeights_FN(SalesLine, Item);
    end;

    [EventSubscriber(ObjectType::Table, Database::"Sales Line", 'OnAfterInitOutstandingAmount', '', false, false)]
    local procedure OnAfterInitOutstandingAmount_FN(var SalesLine: Record "Sales Line"; SalesHeader: Record "Sales Header"; Currency: Record Currency)
    var
        SalesLineFunctions_LC: Codeunit "Sales Line Functions";
    begin
        // beterna SKe 18.09.2019
        // Calc FN outstanding amount fields
        SalesLineFunctions_LC.InitOutstandingAmount_FN(SalesLine, Currency);
    end;

    [EventSubscriber(ObjectType::Table, Database::"Sales Line", 'OnAfterCopyFromItem', '', false, false)]
    local procedure OnAfterCopyFromItem_FN(var SalesLine: Record "Sales Line"; Item: Record Item; CurrentFieldNo: Integer)
    var
        SalesLineFunctions_LC: Codeunit "Sales Line Functions";
        ConsignmentMgt_LC: Codeunit "Consignment Mgt.";
    begin
        // beterna SKe 18.09.2019
        // Copy attributes from item
        SalesLineFunctions_LC.CopyFromItem_FN(SalesLine, Item);

        // KONSI BEDAV CZ 14.03.16 Konsignationstyp & ggf. abweichende Buchungsgruppen holen
        ConsignmentMgt_LC.SetConsignmentValuesOnSalesLine(SalesLine, SalesLine.FieldNo("No."));

        // Set innercompany fields
        SalesLineFunctions_LC.CallSetIsInnerCompanyPosting(SalesLine);
    end;

    [EventSubscriber(ObjectType::Table, Database::"Sales Line", 'OnUpdateUnitPriceOnBeforeFindPrice', '', false, false)]
    local procedure OnUpdateUnitPriceOnBeforeFindPrice_FN(SalesHeader: Record "Sales Header"; var SalesLine: Record "Sales Line"; CalledByFieldNo: Integer; CallingFieldNo: Integer; var IsHandled: Boolean)
    var
        SalesLineFunctions_LC: Codeunit "Sales Line Functions";
    begin
        // beterna SKe 18.09.2019
        // Get() unit price for sales return order from last posted invoice
        SalesLineFunctions_LC.GetUnitPriceForReturnOrder(SalesLine, IsHandled);
    end;

    [EventSubscriber(ObjectType::Table, Database::"Sales Line", 'OnBeforeGetUnitCost', '', false, false)]
    local procedure OnBeforeGetUnitCost_FN(var SalesLine: Record "Sales Line"; var IsHandled: Boolean)
    var
        SalesLineFunctions_LC: Codeunit "Sales Line Functions";
    begin
        // beterna SKe 19.09.2019
        // Set correct unit cost on return order
        SalesLineFunctions_LC.GetUnitCost_FN(SalesLine, 0, IsHandled);
    end;

    [EventSubscriber(ObjectType::Table, Database::"Sales Line", 'OnBeforeUpdateDates', '', false, false)]
    local procedure OnBeforeUpdateDates_FN(var SalesLine: Record "Sales Line"; var IsHandled: Boolean)
    var
        SalesLineFunctions_LC: Codeunit "Sales Line Functions";
    begin
        // beterna SKe 19.09.2019
        // Skip date updates in sales order
        SalesLineFunctions_LC.SkipUpdateDates(IsHandled);
    end;

    [EventSubscriber(ObjectType::Table, Database::"Sales Line", 'OnAfterCreateDimTableIDs', '', false, false)]
    local procedure OnAfterCreateDimTableIDs_FN(var SalesLine: Record "Sales Line"; CallingFieldNo: Integer; var TableID: array[10] of Integer; var No: array[10] of Code[20])
    var
        SalesLineFunctions_LC: Codeunit "Sales Line Functions";
    begin
        // beterna KWE 24.01.2020
        SalesLineFunctions_LC.OnAfterCreateDimTableIDs_FN(SalesLine, CallingFieldNo, TableID, No);
    end;
}

