codeunit 5407830 T_39_PurchaseLine_EH
{
    // beterna USC 01.02.18 Objekt angelegt
    // beterna USC 01.02.18 Auslagerung aus T39
    // beterna MTH 12.03.18 Provisionsfunktionen
    // beterna MTH 15.05.18 #1134
    // beterna MTH 25.07.18 KBS


    trigger OnRun()
    begin
    end;

    [EventSubscriber(ObjectType::Table, Database::"Purchase Line", 'OnAfterInsertEvent', '', false, false)]
    local procedure OnAfterInsertEvent_FN(var Rec: Record "Purchase Line"; RunTrigger: Boolean)
    var
        CommissionMgt_LC: Codeunit "Commission Mgt.";
        ProductionMgt_LC: Codeunit "Purchase Component Mgt.";
        FashionExtendedTextMgt_LC: Codeunit "Advanced Text Mgt.";
    begin
        if not Rec.IsTemporary() then
            if RunTrigger then begin
                // [PROV] Create sales commission lines for purchase line
                CommissionMgt_LC.CreatePurchaseCommissionLines(Rec);

                // beterna MTH 25.07.18: Create or update Purchase Component Line
                ProductionMgt_LC.CreateOrUpdateProductionCompLine(Rec, Rec, RunTrigger);

                // [TB] Adv Text Mgt insert
                FashionExtendedTextMgt_LC.TracePurchaseLineOnInsert(Rec);
            end;
    end;

    [EventSubscriber(ObjectType::Table, Database::"Purchase Line", 'OnAfterModifyEvent', '', false, false)]
    local procedure OnAfterModifyEvent_FN(var Rec: Record "Purchase Line"; var xRec: Record "Purchase Line"; RunTrigger: Boolean)
    var
        PurchaseComponentMgt_LC: Codeunit "Purchase Component Mgt.";
    begin
        if not Rec.IsTemporary() then
            // beterna MTH 25.07.18: Create or update Purchase Component Line
            if RunTrigger then
                PurchaseComponentMgt_LC.CreateOrUpdateProductionCompLine(Rec, xRec, RunTrigger);
    end;

    [EventSubscriber(ObjectType::Table, Database::"Purchase Line", 'OnBeforeDeleteEvent', '', false, false)]
    local procedure OnBeforeDeleteEvent_FN(var Rec: Record "Purchase Line"; RunTrigger: Boolean)
    var
        AdviceMgt_LC: Codeunit "Advice Mgt.";
        ICPostingMgt_LC: Codeunit "IC Posting Mgt.";
        PurchaseLineFunctions_LC: Codeunit "Purchase Line Functions";
    begin
        if not Rec.IsTemporary() then
            if RunTrigger then begin
                // [Advice] Check if advice line exists
                AdviceMgt_LC.CheckIfDeleteOrderLine(Rec);

                // [IC] Check if action is allowed for linked IC document
                ICPostingMgt_LC.PurchLineCheckChange(Rec, 0);

                // Reset "Quantity in Invoice" on purchase receipt line
                PurchaseLineFunctions_LC.ResetQuantityInInvoice(Rec);

                // Reset "Quantity in Cr. Memo" on return shipment line
                PurchaseLineFunctions_LC.ResetQuantityInCrMemo(Rec);
            end;
    end;

    [EventSubscriber(ObjectType::Table, Database::"Purchase Line", 'OnAfterDeleteEvent', '', false, false)]
    local procedure OnAfterDeleteEvent_FN(var Rec: Record "Purchase Line"; RunTrigger: Boolean)
    var
        CommissionMgt_LC: Codeunit "Commission Mgt.";
        PurchaseComponentMgt_LC: Codeunit "Purchase Component Mgt.";
        FashionExtendedTextMgt_LC: Codeunit "Advanced Text Mgt.";
        ConsignmentMgt_LC: Codeunit "Consignment Mgt.";
        PurchaseLineFunctions_LC: Codeunit "Purchase Line Functions";
        LotMgt_LC: Codeunit "Lot Mgt.";
    begin
        if not Rec.IsTemporary() then
            if RunTrigger then begin
                // [PROV] Delete sales commission lines for purchase line
                CommissionMgt_LC.DeletePurchaseDocCommissionLines(Rec);

                // beterna MTH 25.07.18: Create or update Purchase Component Line
                PurchaseComponentMgt_LC.DeleteProductionCompLine(Rec, RunTrigger, RunTrigger);

                // [TB] Adv Text Mgt delete
                FashionExtendedTextMgt_LC.TracePurchaseLineOnDelete(Rec);

                // Reset consigment entries
                ConsignmentMgt_LC.ResetConsigInvLine_FN(Rec);

                // Delete Reservation entries
                PurchaseLineFunctions_LC.DeleteReservEntryLine_FN(Rec);

                // Delete all purchase lines with same lot code
                LotMgt_LC.DeleteLotFromPurchaseLine_FN(Rec);
            end;
    end;

    [EventSubscriber(ObjectType::Table, Database::"Purchase Line", 'OnBeforeUpdateDirectUnitCost', '', false, false)]
    local procedure OnBeforeUpdateDirectUnitCost_FN(var PurchLine: Record "Purchase Line"; xPurchLine: Record "Purchase Line"; CalledByFieldNo: Integer; CurrFieldNo: Integer)
    var
        PurchaseLineFunctions_LC: Codeunit "Purchase Line Functions";
    begin
        // beterna USC 01.02.18 Update Unit Cost and Amount if item exists
        PurchaseLineFunctions_LC.BeforeUpdateDirectUnitCost_FN(PurchLine);
    end;

    [EventSubscriber(ObjectType::Table, Database::"Purchase Line", 'OnAfterUpdateDirectUnitCost', '', false, false)]
    local procedure OnAfterUpdateDirectUnitCost_FN(var PurchLine: Record "Purchase Line"; xPurchLine: Record "Purchase Line"; CalledByFieldNo: Integer; CurrFieldNo: Integer)
    var
        PurchaseLineFunctions_LC: Codeunit "Purchase Line Functions";
    begin
        //beterna MTH 15.05.18 #1134 Do not replace unit cost wenn unit cost is defined by return reason code
        PurchaseLineFunctions_LC.AfterUpdateDirectUnitCost_FN(PurchLine, xPurchLine, CalledByFieldNo, CurrFieldNo);
    end;

    [EventSubscriber(ObjectType::Table, Database::"Purchase Line", 'OnBeforeValidateEvent', 'Type', false, false)]
    local procedure OnBeforeValidateType_FN(var Rec: Record "Purchase Line"; var xRec: Record "Purchase Line"; CurrFieldNo: Integer)
    var
        ICPostingMgt_LC: Codeunit "IC Posting Mgt.";
    begin
        // beterna SKe 30.09.2019
        if not Rec.IsTemporary() then
            // [IC] Check if action is allowed for linked IC document
            ICPostingMgt_LC.PurchLineCheckChange(Rec, Rec.FieldNo(Rec.Type));
    end;

    [EventSubscriber(ObjectType::Table, Database::"Purchase Line", 'OnAfterValidateEvent', 'Type', false, false)]
    local procedure OnAfterValidateType_FN(var Rec: Record "Purchase Line"; var xRec: Record "Purchase Line"; CurrFieldNo: Integer)
    var
        FashionExtendedTextMgt_LC: Codeunit "Advanced Text Mgt.";
    begin
        // beterna SKe 30.09.2019
        if not Rec.IsTemporary() then
            // [TB] Adv Text Mgt
            FashionExtendedTextMgt_LC.TracePurchaseLineValidates(Rec, xRec, Rec.FieldNo(Type));
    end;

    [EventSubscriber(ObjectType::Table, Database::"Purchase Line", 'OnBeforeValidateEvent', 'No.', false, false)]
    local procedure OnBeforeValidateNo_FN(var Rec: Record "Purchase Line"; var xRec: Record "Purchase Line"; CurrFieldNo: Integer)
    var
        ICPostingMgt_LC: Codeunit "IC Posting Mgt.";
        PurchaseLineFunctions_LC: Codeunit "Purchase Line Functions";
    begin
        // beterna SKe 30.09.2019
        if not Rec.IsTemporary() then begin
            // [IC] Check if action is allowed for linked IC document
            ICPostingMgt_LC.PurchLineCheckChange(Rec, Rec.FieldNo(Rec."No."));

            // Perform FN checks
            PurchaseLineFunctions_LC.CheckItemNo(Rec, xRec, CurrFieldNo);
        end;
    end;

    [EventSubscriber(ObjectType::Table, Database::"Purchase Line", 'OnAfterValidateEvent', 'No.', false, false)]
    local procedure OnAfterValidateNo_FN(var Rec: Record "Purchase Line"; var xRec: Record "Purchase Line"; CurrFieldNo: Integer)
    var
        FashionExtendedTextMgt_LC: Codeunit "Advanced Text Mgt.";
        PurchaseLineFunctions_LC: Codeunit "Purchase Line Functions";
    begin
        // beterna SKe 30.09.2019
        if not Rec.IsTemporary() then begin
            // [TB] Adv Text Mgt
            FashionExtendedTextMgt_LC.TracePurchaseLineValidates(Rec, xRec, Rec.FieldNo("No."));

            // Calc Gross Sales Profit for No.
            PurchaseLineFunctions_LC.CalculateProfitForNo(Rec);
        end;
    end;

    [EventSubscriber(ObjectType::Table, Database::"Purchase Line", 'OnBeforeValidateEvent', 'Quantity', false, false)]
    local procedure OnBeforeValidateQuantity_FN(var Rec: Record "Purchase Line"; var xRec: Record "Purchase Line"; CurrFieldNo: Integer)
    var
        ICPostingMgt_LC: Codeunit "IC Posting Mgt.";
        PurchaseLineFunctions_LC: Codeunit "Purchase Line Functions";
    begin
        // beterna SKe 30.09.2019
        if not Rec.IsTemporary() then begin
            // [IC] Check if action is allowed for linked IC document
            ICPostingMgt_LC.PurchLineCheckChange(Rec, Rec.FieldNo(Quantity));

            // Check if purchase line is assigned to lot
            PurchaseLineFunctions_LC.CheckLotCode(Rec, CurrFieldNo);

            // Check if consignment invoice entries existing
            PurchaseLineFunctions_LC.CheckChangeConsiInvLine_FN(Rec, CurrFieldNo);
        end;
    end;

    [EventSubscriber(ObjectType::Table, Database::"Purchase Line", 'OnAfterValidateEvent', 'Quantity', false, false)]
    local procedure OnAfterValidateQuantity_FN(var Rec: Record "Purchase Line"; var xRec: Record "Purchase Line"; CurrFieldNo: Integer)
    var
        PurchaseLineFunctions_LC: Codeunit "Purchase Line Functions";
    begin
        // beterna SKe 30.09.2019
        if not Rec.IsTemporary() then begin
            // Set quantity to 1 for gl accounts and ressources
            PurchaseLineFunctions_LC.SetQtyToOneForGLAccAndRessource(Rec, CurrFieldNo);

            // Set "Amount (LCY)" to zero if amount/quantity is zero
            PurchaseLineFunctions_LC.ResetAmountLCY(Rec);

            // Update "Quantity in Invoice" on
            PurchaseLineFunctions_LC.UpdateQuantityInInvoice(Rec, xRec);

            // Update "Quantity in Cr. Memo"
            PurchaseLineFunctions_LC.UpdateQuantityInCrMemo(Rec, xRec);
        end;
    end;

    [EventSubscriber(ObjectType::Table, Database::"Purchase Line", 'OnAfterValidateEvent', 'Direct Unit Cost', false, false)]
    local procedure OnAfterValidateDirectUnitCost_FN(var Rec: Record "Purchase Line"; var xRec: Record "Purchase Line"; CurrFieldNo: Integer)
    var
        PurchaseLineFunctions_LC: Codeunit "Purchase Line Functions";
    begin
        // beterna SKe 16.01.2020
        if not Rec.IsTemporary() then begin
            // Calc Gross Sales Profit
            PurchaseLineFunctions_LC.CalculateProfit_FN(Rec);

            // Calc Gross Sales Price
            PurchaseLineFunctions_LC.CalcGrossSalesPriceForDirectUnitCost(Rec, CurrFieldNo);
        end;
    end;

    // OnValidateVariantCodeOnAfterValidationChecks
    [EventSubscriber(ObjectType::Table, Database::"Purchase Line", 'OnValidateVariantCodeOnAfterValidationChecks', '', false, false)]
    local procedure OnValidateVariantCodeOnAfterValidationChecks_FN(var PurchaseLine: Record "Purchase Line"; xPurchaseLine: Record "Purchase Line"; CallingFieldNo: Integer)
    var
        ICPostingMgt_LC: Codeunit "IC Posting Mgt.";
    begin
        // beterna SKe 30.09.2019
        if not PurchaseLine.IsTemporary() then
            // [IC] Check if action is allowed for linked IC document
            ICPostingMgt_LC.PurchLineCheckChange(PurchaseLine, PurchaseLine.FieldNo(PurchaseLine."Variant Code"));
    end;

    [EventSubscriber(ObjectType::Table, Database::"Purchase Line", 'OnBeforeValidateEvent', 'Unit of Measure Code', false, false)]
    local procedure OnBeforeValidateUnitOfMeasureCode_FN(var Rec: Record "Purchase Line"; var xRec: Record "Purchase Line"; CurrFieldNo: Integer)
    var
        ICPostingMgt_LC: Codeunit "IC Posting Mgt.";
    begin
        // beterna SKe 30.09.2019
        if not Rec.IsTemporary() then
            // [IC] Check if action is allowed for linked IC document
            ICPostingMgt_LC.PurchLineCheckChange(Rec, Rec.FieldNo(Rec."Unit of Measure Code"));
    end;

    [EventSubscriber(ObjectType::Table, Database::"Purchase Line", 'OnBeforeValidateEvent', 'Location Code', false, false)]
    local procedure OnBeforeValidateLocationCode_FN(var Rec: Record "Purchase Line"; var xRec: Record "Purchase Line"; CurrFieldNo: Integer)
    var
        ICPostingMgt_LC: Codeunit "IC Posting Mgt.";
    begin
        // beterna SKe 30.09.2019
        if not Rec.IsTemporary() then
            // [IC] Check if action is allowed for linked IC document
            ICPostingMgt_LC.PurchLineCheckChange(Rec, Rec.FieldNo("Location Code"));
    end;

    // 
    [EventSubscriber(ObjectType::Table, Database::"Purchase Line", 'OnAfterValidateEvent', 'Location Code', false, false)]
    local procedure OnAfterValidateLocationCode_FN(var Rec: Record "Purchase Line"; var xRec: Record "Purchase Line"; CurrFieldNo: Integer)
    var
        PurchaseLineFunctions_LC: Codeunit "Purchase Line Functions";
        DimensionMgtFunctions_LC: Codeunit "Dimension Mgt. Functions";
    begin
        // beterna SKe 30.09.2019
        if not Rec.IsTemporary() then begin
            // Set "Is Innercompany Posting"
            PurchaseLineFunctions_LC.SetIsInnerCompanyTransfer(Rec);

            // Get() Gross Sales Price for Location
            PurchaseLineFunctions_LC.CalcGrossSalesPriceForLocationCode(Rec, xRec);

            // Create FN dimension for location
            DimensionMgtFunctions_LC.CreatePurchaseLineDimForLocation(Rec);
        end;
    end;

    [EventSubscriber(ObjectType::Table, Database::"Purchase Line", 'OnAfterValidateEvent', 'Expected Receipt Date', false, false)]
    local procedure OnAfterValidateExpectedReceiptDate_FN(var Rec: Record "Purchase Line"; var xRec: Record "Purchase Line"; CurrFieldNo: Integer)
    var
        PurchaseLineFunctions_LC: Codeunit "Purchase Line Functions";
    begin
        // beterna SKe 30.09.2019
        if not Rec.IsTemporary() then
            // Get() Gross Sales Price for Expected Receipt Date
            PurchaseLineFunctions_LC.CalcGrossSalesPriceForExpectedReceiptDate(Rec, xRec);
    end;

    [EventSubscriber(ObjectType::Table, Database::"Purchase Line", 'OnAfterAssignItemValues', '', false, false)]
    local procedure OnAfterAssignItemValues_FN(var PurchLine: Record "Purchase Line"; Item: Record Item)
    var
        xPurchLine: Record "Purchase Line"; // always empty for CalcGrossSalesPrice()
        PurchaseLineFunctions_LC: Codeunit "Purchase Line Functions";
        ConsignmentMgt_LC: Codeunit "Consignment Mgt.";
    begin
        // beterna SKe 17.01.2020
        if not PurchLine.IsTemporary() then begin
            // Calc Gross Sales Price for items without variants
            PurchaseLineFunctions_LC.CalcGrossSalesPrice(PurchLine, xPurchLine);

            // Get() Consignment Type and posting groups
            ConsignmentMgt_LC.SetConsignmentValuesOnPurchLine(PurchLine, PurchLine.FieldNo("No."));

            // Get() EAN
            PurchaseLineFunctions_LC.GetEAN_FN(PurchLine);

            // Copy FN Fields
            PurchaseLineFunctions_LC.CopyFromItem_FN(PurchLine, Item);
        end;
    end;

    [EventSubscriber(ObjectType::Table, Database::"Purchase Line", 'OnAfterValidateEvent', 'Variant Code', false, false)]
    local procedure OnAfterValidateVariantCode_FN(var Rec: Record "Purchase Line"; var xRec: Record "Purchase Line"; CurrFieldNo: Integer)
    var
        PurchaseLineFunctions_LC: Codeunit "Purchase Line Functions";
    begin
        // beterna SKe 20.01.2020
        if not Rec.IsTemporary() then
            // Set FN fields after variant validation
            PurchaseLineFunctions_LC.ValidateVariant_FN(Rec, xRec);
    end;

    [EventSubscriber(ObjectType::Table, Database::"Purchase Line", 'OnAfterValidateEvent', 'Item Category Code', false, false)]
    local procedure OnAfterValidateItemCategoryCode_FN(var Rec: Record "Purchase Line"; var xRec: Record "Purchase Line"; CurrFieldNo: Integer)
    var
        PurchaseLineFunctions_LC: Codeunit "Purchase Line Functions";
    begin
        // beterna SKe 20.01.2020
        if not Rec.IsTemporary() then
            // Set FN fields after Item Category Code validation
            PurchaseLineFunctions_LC.ValidateItemCategoryCode_FN(Rec, xRec, CurrFieldNo);
    end;

    [EventSubscriber(ObjectType::Table, Database::"Purchase Line", 'OnAfterAssignGLAccountValues', '', false, false)]
    local procedure OnAfterAssignGLAccountValues_FN(var PurchLine: Record "Purchase Line"; GLAccount: Record "G/L Account")
    var
        PurchaseLineFunctions_LC: Codeunit "Purchase Line Functions";
    begin
        // beterna SKe 20.01.2020
        if not PurchLine.IsTemporary() then
            // Set qty = 1
            PurchaseLineFunctions_LC.SetGLQty(PurchLine);
    end;

    [EventSubscriber(ObjectType::Table, Database::"Purchase Line", 'OnAfterUpdateBaseAmounts', '', false, false)]
    local procedure OnAfterUpdateBaseAmounts_FN(var PurchLine: Record "Purchase Line"; var xPurchLine: Record "Purchase Line"; CurrFieldNo: Integer)
    var
        PurchaseLineFunctions_LC: Codeunit "Purchase Line Functions";
    begin
        // beterna SKe 20.01.2020
        if not PurchLine.IsTemporary() then
            // Calc "Amount (LCY)"
            PurchaseLineFunctions_LC.CalcAmountLCY(PurchLine);
    end;

    [EventSubscriber(ObjectType::Table, Database::"Purchase Line", 'OnAfterUpdateAmountsDone', '', false, false)]
    local procedure OnAfterUpdateAmountsDone_FN(var PurchLine: Record "Purchase Line"; var xPurchLine: Record "Purchase Line"; CurrFieldNo: Integer)
    var
        PurchaseLineFunctions_LC: Codeunit "Purchase Line Functions";
    begin
        // beterna SKe 20.01.2020
        if not PurchLine.IsTemporary() then
            // Calc Canceled Amount (LCY)
            PurchaseLineFunctions_LC.UpdCanceledAmountLCY_FN(PurchLine);
    end;

    [EventSubscriber(ObjectType::Table, Database::"Purchase Line", 'OnAfterInitHeaderDefaults', '', false, false)]
    local procedure OnAfterInitHeaderDefaults_FN(var PurchLine: Record "Purchase Line"; PurchHeader: Record "Purchase Header")
    var
        PurchaseLineFunctions_LC: Codeunit "Purchase Line Functions";
    begin
        // beterna SKe 16.01.2020
        if not PurchLine.IsTemporary() then
            // Copy fields from header to line
            PurchaseLineFunctions_LC.InitHeaderDefaults_FN(PurchLine, PurchHeader);
    end;

    [EventSubscriber(ObjectType::Table, Database::"Purchase Line", 'OnAfterInitOutstandingAmount', '', false, false)]
    local procedure OnAfterInitOutstandingAmount_FN(var PurchLine: Record "Purchase Line"; xPurchLine: Record "Purchase Line"; PurchHeader: Record "Purchase Header"; Currency: Record Currency)
    var
        PurchaseLineFunctions_LC: Codeunit "Purchase Line Functions";
    begin
        // beterna SKe 27.01.2020
        if not PurchLine.IsTemporary() then
            // Calc fn amount fields
            PurchaseLineFunctions_LC.InitOutstandingAmount_FN(PurchLine, PurchHeader, Currency);
    end;

    [EventSubscriber(ObjectType::Table, Database::"Purchase Line", 'OnUpdateDirectUnitCostOnBeforeFindPrice', '', false, false)]
    local procedure OnUpdateDirectUnitCostOnBeforeFindPrice_FN(PurchaseHeader: Record "Purchase Header"; var PurchaseLine: Record "Purchase Line"; CalledByFieldNo: Integer; CallingFieldNo: Integer; var IsHandled: Boolean)
    var
        PurchaseLineFunctions_LC: Codeunit "Purchase Line Functions";
    begin
        // beterna SKe 27.01.2020
        if not PurchaseLine.IsTemporary() then
            // replaces t39 purchase line UpdateDirectUnitCost()
            PurchaseLineFunctions_LC.UpdateDirectUnitCost_FN(PurchaseHeader, PurchaseLine, CalledByFieldNo, CallingFieldNo, IsHandled)
    end;

    [EventSubscriber(ObjectType::Table, Database::"Purchase Line", 'OnValidateQtyToReceiveOnAfterCheck', '', false, false)]
    local procedure OnValidateQtyToReceiveOnAfterCheck_FN(var PurchaseLine: Record "Purchase Line"; CallingFieldNo: Integer)
    var
        PurchaseLineFunctions_LC: Codeunit "Purchase Line Functions";
    begin
        // beterna SKe 27.01.2020
        if not PurchaseLine.IsTemporary() then
            // Calc "Qty. To Overship"
            PurchaseLineFunctions_LC.CalcQtyToOvership(PurchaseLine, CallingFieldNo);
    end;

    [EventSubscriber(ObjectType::Table, Database::"Purchase Line", 'OnAfterCreateDimTableIDs', '', false, false)]
    local procedure OnAfterCreateDimTableIDs_FN(var PurchLine: Record "Purchase Line"; CallingFieldNo: Integer; var TableID: array[10] of Integer; var No: array[10] of Code[20])
    var
        DimensionMgtFunctions_LC: Codeunit "Dimension Mgt. Functions";
    begin
        // Create FN dimension
        DimensionMgtFunctions_LC.CreatePurchaseLineDim(PurchLine, CallingFieldNo, TableID, No);
    end;

}

