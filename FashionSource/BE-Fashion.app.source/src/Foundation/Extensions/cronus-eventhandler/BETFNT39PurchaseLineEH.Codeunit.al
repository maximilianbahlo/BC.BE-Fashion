/// <summary>
/// Codeunit contains event subscribers for table 39 "Purchase Line".
/// Modules: [cronus-object-functions] [consignment] [adv-text] [component-providing] [advice] [lot] [innercompany]
/// </summary>
codeunit 5407830 "BET FN T39PurchaseLineEH"
{
    Access = Public;
    Permissions = tabledata "BET FN Std Unit Cost" = r,
                      tabledata "Purchase Line" = r;

    // SKe 31.08.2021 - #15537 added RunTrigger and IsTemporary to OnDelete-subscribers.

    [EventSubscriber(ObjectType::Table, Database::"Purchase Line", OnAfterInsertEvent, '', false, false)]
    local procedure OnAfterInsertEvent_FN(var Rec: Record "Purchase Line"; RunTrigger: Boolean)
    var
        FashionExtendedTextMgt_LC: Codeunit "BET FN Advanced Text Mgt";
        CommissionMgt_LC: Codeunit "BET FN Commission Mgt";
    begin
        if not Rec.IsTemporary() then
            if RunTrigger then begin
                // [commission] Create sales commission lines for purchase line.
                CommissionMgt_LC.CreatePurchaseCommissionLines(Rec);

                // [adv-text] Adv Text Mgt insert.
                FashionExtendedTextMgt_LC.TracePurchaseLineOnInsert(Rec);
            end;
    end;

    [EventSubscriber(ObjectType::Table, Database::"Purchase Line", OnAfterModifyEvent, '', false, false)]
    local procedure OnAfterModifyEvent_FN(var Rec: Record "Purchase Line"; var xRec: Record "Purchase Line"; RunTrigger: Boolean)
    begin
        if not Rec.IsTemporary() then;
    end;

    [EventSubscriber(ObjectType::Table, Database::"Purchase Line", OnBeforeDeleteEvent, '', false, false)]
    local procedure OnBeforeDeleteEvent_FN(var Rec: Record "Purchase Line"; RunTrigger: Boolean)
    var
        BETFNAdviceMgt: Codeunit "BET FN Advice Mgt";
        BETFNIntercompanyPostMgt: Codeunit "BET FN Intercompany Post Mgt";
        BETFNInvoicedQtyMgt: Codeunit "BET FN Invoiced Qty Mgt";
    begin
        if RunTrigger and not Rec.IsTemporary() then begin
            // [advice] Check if advice line exists.
            BETFNAdviceMgt.CheckIfDeleteOrderLine(Rec);

            // [intercompany] Check if action is allowed for linked IC document.
            BETFNIntercompanyPostMgt.PurchLineCheckChange(Rec, 0);

            // [[invoiced-qty] Reset "Quantity in Invoice" on purchase receipt line.
            BETFNInvoicedQtyMgt.ResetQuantityInInvoice(Rec);

            // [invoiced-qty] Reset "Quantity in Cr. Memo" on return shipment line.
            BETFNInvoicedQtyMgt.ResetQuantityInCrMemo(Rec);
        end;
    end;

    [EventSubscriber(ObjectType::Table, Database::"Purchase Line", OnAfterDeleteEvent, '', false, false)]
    local procedure OnAfterDeleteEvent_FN(var Rec: Record "Purchase Line"; RunTrigger: Boolean)
    var
        BETFNAdvancedTextMgt: Codeunit "BET FN Advanced Text Mgt";
        BETFNCommissionMgt: Codeunit "BET FN Commission Mgt";
        BETFNConsignmentMgt: Codeunit "BET FN Consignment Mgt";
        BETFNLotMgt: Codeunit "BET FN Lot Mgt";
        BETFNPurchaseComponentMgt: Codeunit "BET FN Purchase Component Mgt";
        BETFNPurchaseLineFunctions: Codeunit "BET FN Purchase Line Functions";
        BETFNCancelMgt: Codeunit "BET FN Cancel Mgt.";
    begin
        if RunTrigger and not Rec.IsTemporary() then begin
            // [commission] Delete sales commission lines for purchase line.
            BETFNCommissionMgt.DeletePurchaseDocCommissionLines(Rec);

            // [component-providing] Create or update Purchase Component Line.
            BETFNPurchaseComponentMgt.DeleteProductionCompLine(Rec, RunTrigger, RunTrigger);

            // [adv-text] Adv Text Mgt delete.
            BETFNAdvancedTextMgt.TracePurchaseLineOnDelete(Rec);

            // [consignment] Reset consignment entries.
            BETFNConsignmentMgt.ResetConsigInvLine_FN(Rec);

            // [cronus-object-functions] Delete Reservation entries.
            BETFNPurchaseLineFunctions.DeleteReservEntryLine_FN(Rec);

            // [lot] Delete all purchase lines with same lot code.
            BETFNLotMgt.DeleteLotFromPurchaseLine_FN(Rec);

            // [cancel-entry] Delete cancel entries.
            BETFNCancelMgt.DeletePurchaseCancelEntries(Rec."Document Type", Rec."Document No.", Rec."Line No.");
        end;
    end;

    [EventSubscriber(ObjectType::Table, Database::"Purchase Line", OnBeforeUpdateDirectUnitCost, '', false, false)]
    local procedure OnBeforeUpdateDirectUnitCost_FN(var PurchLine: Record "Purchase Line"; xPurchLine: Record "Purchase Line"; CalledByFieldNo: Integer; CurrFieldNo: Integer)
    var
        PurchaseLineFunctions_LC: Codeunit "BET FN Purchase Line Functions";
    begin
        // [cronus-object-functions] Update Unit Cost and Amount if item exists.
        PurchaseLineFunctions_LC.BeforeUpdateDirectUnitCost_FN(PurchLine);
    end;

    [EventSubscriber(ObjectType::Table, Database::"Purchase Line", OnAfterUpdateDirectUnitCost, '', false, false)]
    local procedure OnAfterUpdateDirectUnitCost_FN(var PurchLine: Record "Purchase Line"; xPurchLine: Record "Purchase Line"; CalledByFieldNo: Integer; CurrFieldNo: Integer)
    var
        PurchaseLineFunctions_LC: Codeunit "BET FN Purchase Line Functions";
    begin
        // [cronus-object-functions] Do not replace unit cost wenn unit cost is defined by return reason code.
        PurchaseLineFunctions_LC.AfterUpdateDirectUnitCost_FN(PurchLine, xPurchLine, CalledByFieldNo, CurrFieldNo);
    end;

    [EventSubscriber(ObjectType::Table, Database::"Purchase Line", OnBeforeValidateEvent, Type, false, false)]
    local procedure OnBeforeValidateType_FN(var Rec: Record "Purchase Line"; var xRec: Record "Purchase Line"; CurrFieldNo: Integer)
    var
        ICPostingMgt_LC: Codeunit "BET FN Intercompany Post Mgt";
    begin
        if not Rec.IsTemporary() then
            // [intercompany] Check if action is allowed for linked IC document.
            ICPostingMgt_LC.PurchLineCheckChange(Rec, Rec.FieldNo(Rec.Type));
    end;

    [EventSubscriber(ObjectType::Table, Database::"Purchase Line", OnAfterValidateEvent, Type, false, false)]
    local procedure OnAfterValidateType_FN(var Rec: Record "Purchase Line"; var xRec: Record "Purchase Line"; CurrFieldNo: Integer)
    var
        FashionExtendedTextMgt_LC: Codeunit "BET FN Advanced Text Mgt";
    begin
        if not Rec.IsTemporary() then
            // [adv-text] Adv Text Mgt.
            FashionExtendedTextMgt_LC.TracePurchaseLineValidates(Rec, xRec, Rec.FieldNo(Type));
    end;

    [EventSubscriber(ObjectType::Table, Database::"Purchase Line", OnBeforeValidateEvent, "No.", false, false)]
    local procedure OnBeforeValidateNo_FN(var Rec: Record "Purchase Line"; var xRec: Record "Purchase Line"; CurrFieldNo: Integer)
    var
        ICPostingMgt_LC: Codeunit "BET FN Intercompany Post Mgt";
        BETFNPurchaseComponentMgt: Codeunit "BET FN Purchase Component Mgt";
        PurchaseLineFunctions_LC: Codeunit "BET FN Purchase Line Functions";
    begin
        if not Rec.IsTemporary() then begin
            // [intercompany] Check if action is allowed for linked IC document.
            ICPostingMgt_LC.PurchLineCheckChange(Rec, Rec.FieldNo(Rec."No."));

            // [cronus-object-functions] Perform FN checks.
            PurchaseLineFunctions_LC.CheckItemNo(Rec, xRec, CurrFieldNo);

            // [component-providing] Create or update Purchase Component Line.
            BETFNPurchaseComponentMgt.CreateOrUpdateProductionCompLine2(Rec, xRec, CurrFieldNo);
        end;
    end;

    [EventSubscriber(ObjectType::Table, Database::"Purchase Line", OnAfterValidateEvent, "No.", false, false)]
    local procedure OnAfterValidateNo_FN(var Rec: Record "Purchase Line"; var xRec: Record "Purchase Line"; CurrFieldNo: Integer)
    var
        FashionExtendedTextMgt_LC: Codeunit "BET FN Advanced Text Mgt";
        PurchaseLineFunctions_LC: Codeunit "BET FN Purchase Line Functions";
    begin
        if not Rec.IsTemporary() then begin
            // [cronus-object-functions] Set quantity to 1 for gl accounts and ressources.
            PurchaseLineFunctions_LC.SetQtyToOneForGLAccAndRessource(Rec, CurrFieldNo);

            // [adv-text] Adv Text Mgt.
            FashionExtendedTextMgt_LC.TracePurchaseLineValidates(Rec, xRec, Rec.FieldNo("No."));

            // [cronus-object-functions] Calc Gross Sales Profit for No.
            PurchaseLineFunctions_LC.CalculateProfitForNo(Rec);
        end;
    end;

    [EventSubscriber(ObjectType::Table, Database::"Purchase Line", OnBeforeValidateEvent, Quantity, false, false)]
    local procedure OnBeforeValidateQuantity_FN(var Rec: Record "Purchase Line"; var xRec: Record "Purchase Line"; CurrFieldNo: Integer)
    var
        ICPostingMgt_LC: Codeunit "BET FN Intercompany Post Mgt";
        PurchaseLineFunctions_LC: Codeunit "BET FN Purchase Line Functions";
    begin
        if not Rec.IsTemporary() then begin
            // [intercompany] Check if action is allowed for linked IC document
            ICPostingMgt_LC.PurchLineCheckChange(Rec, Rec.FieldNo(Quantity));

            // [cronus-object-functions] Check if purchase line is assigned to lot.
            PurchaseLineFunctions_LC.CheckLotCode(Rec, CurrFieldNo);

            // [cronus-object-functions] Check if consignment invoice entries existing.
            PurchaseLineFunctions_LC.CheckChangeConsiInvLine_FN(Rec, CurrFieldNo);
        end;
    end;

    [EventSubscriber(ObjectType::Table, Database::"Purchase Line", OnAfterValidateEvent, Quantity, false, false)]
    local procedure OnAfterValidateQuantity_FN(var Rec: Record "Purchase Line"; var xRec: Record "Purchase Line"; CurrFieldNo: Integer)
    var
        BETFNInvoicedQtyMgt: Codeunit "BET FN Invoiced Qty Mgt";
        BETFNPurchaseComponentMgt: Codeunit "BET FN Purchase Component Mgt";
        PurchaseLineFunctions_LC: Codeunit "BET FN Purchase Line Functions";
    begin
        if not Rec.IsTemporary() then begin
            // [component-providing] Set "Amount (LCY)" to zero if amount/quantity is zero.
            PurchaseLineFunctions_LC.ResetAmountLCY(Rec);

            // [invoiced-qty] Update "Quantity in Invoice" on.
            BETFNInvoicedQtyMgt.UpdateQuantityInInvoice(Rec, xRec);

            // [invoiced-qty] Update "Quantity in Cr. Memo".
            BETFNInvoicedQtyMgt.UpdateQuantityInCrMemo(Rec, xRec);

            // [component-providing] Create or update Purchase Component Line.
            BETFNPurchaseComponentMgt.CreateOrUpdateProductionCompLine2(Rec, xRec, CurrFieldNo);
        end;
    end;

    [EventSubscriber(ObjectType::Table, Database::"Purchase Line", OnBeforeValidateEvent, "Variant Code", false, false)]
    local procedure OnBeforeValidateVariant(var Rec: Record "Purchase Line"; var xRec: Record "Purchase Line"; CurrFieldNo: Integer)
    var
        BETFNDocumentLinesCheck: Codeunit "BET FN Document Lines Check";
    begin
        // [fn core] Checks if the document line is allowed to modify the variant releated fields (variant, colour, size run, size).
        BETFNDocumentLinesCheck.CheckModifyVariantReleatedFieldsAllowed(Database::"Purchase Line", xRec, Rec, Rec.FieldNo("Variant Code"));
    end;

    [EventSubscriber(ObjectType::Table, Database::"Purchase Line", OnAfterValidateEvent, "Direct Unit Cost", false, false)]
    local procedure OnAfterValidateDirectUnitCost_FN(var Rec: Record "Purchase Line"; var xRec: Record "Purchase Line"; CurrFieldNo: Integer)
    var
        PurchaseLineFunctions_LC: Codeunit "BET FN Purchase Line Functions";
    begin
        if not Rec.IsTemporary() then begin
            // [cronus-object-functions] Calc Gross Sales Profit.
            PurchaseLineFunctions_LC.CalculateProfit_FN(Rec);

            // [cronus-object-functions] Calc Gross Sales Price.
            PurchaseLineFunctions_LC.CalcGrossSalesPriceForDirectUnitCost(Rec, CurrFieldNo);

            // Calc Gross Sales Price for Def. Calculation
            PurchaseLineFunctions_LC.CalcSalesPriceForDefCalculation(Rec);

            // Sync "Direct Unit Cost" in all Lot Lines.
            PurchaseLineFunctions_LC.SyncDirectUnitCostForLotLines(Rec, xRec);
        end;
    end;

    // OnValidateVariantCodeOnAfterValidationChecks
    [EventSubscriber(ObjectType::Table, Database::"Purchase Line", OnValidateVariantCodeOnAfterValidationChecks, '', false, false)]
    local procedure OnValidateVariantCodeOnAfterValidationChecks_FN(var PurchaseLine: Record "Purchase Line"; xPurchaseLine: Record "Purchase Line"; CallingFieldNo: Integer)
    var
        ICPostingMgt_LC: Codeunit "BET FN Intercompany Post Mgt";
    begin
        if not PurchaseLine.IsTemporary() then
            // [intercompany] Check if action is allowed for linked IC document.
            ICPostingMgt_LC.PurchLineCheckChange(PurchaseLine, PurchaseLine.FieldNo(PurchaseLine."Variant Code"));
    end;

    [EventSubscriber(ObjectType::Table, Database::"Purchase Line", OnBeforeValidateEvent, "Unit of Measure Code", false, false)]
    local procedure OnBeforeValidateUnitOfMeasureCode_FN(var Rec: Record "Purchase Line"; var xRec: Record "Purchase Line"; CurrFieldNo: Integer)
    var
        ICPostingMgt_LC: Codeunit "BET FN Intercompany Post Mgt";
        BETFNPurchaseLineFunctions: Codeunit "BET FN Purchase Line Functions";
    begin
        if not Rec.IsTemporary() then
            // [intercompany] Check if action is allowed for linked IC document.
            ICPostingMgt_LC.PurchLineCheckChange(Rec, Rec.FieldNo(Rec."Unit of Measure Code"));

        // [cronus-object-functions] Get Gross Sales Price for Location.
        BETFNPurchaseLineFunctions.CalcGrossSalesPriceForUnitofMeasureCode(Rec, xRec, CurrFieldNo);
    end;

    [EventSubscriber(ObjectType::Table, Database::"Purchase Line", OnBeforeValidateEvent, "Location Code", false, false)]
    local procedure OnBeforeValidateLocationCode_FN(var Rec: Record "Purchase Line"; var xRec: Record "Purchase Line"; CurrFieldNo: Integer)
    var
        ICPostingMgt_LC: Codeunit "BET FN Intercompany Post Mgt";
    begin
        if not Rec.IsTemporary() then
            // [intercompany] Check if action is allowed for linked IC document.
            ICPostingMgt_LC.PurchLineCheckChange(Rec, Rec.FieldNo("Location Code"));
    end;

    [EventSubscriber(ObjectType::Table, Database::"Purchase Line", OnAfterValidateEvent, "Location Code", false, false)]
    local procedure OnAfterValidateLocationCode_FN(var Rec: Record "Purchase Line"; var xRec: Record "Purchase Line"; CurrFieldNo: Integer)
    var
        InnercompanyPostingMgt_LC: Codeunit "BET FN Innercompany Post Mgt";
        PurchaseLineFunctions_LC: Codeunit "BET FN Purchase Line Functions";
    begin
        if not Rec.IsTemporary() then begin
            // [innercompany] Set "Is Innercompany Posting".
            InnercompanyPostingMgt_LC.SetIsInnerCompanyTransferOnPurchaseLine(Rec);

            // [cronus-object-functions] Get() Gross Sales Price for Location.
            PurchaseLineFunctions_LC.CalcGrossSalesPriceForLocationCode(Rec, xRec);
        end;
    end;

    [EventSubscriber(ObjectType::Table, Database::"Purchase Line", OnAfterValidateEvent, "Expected Receipt Date", false, false)]
    local procedure OnAfterValidateExpectedReceiptDate_FN(var Rec: Record "Purchase Line"; var xRec: Record "Purchase Line"; CurrFieldNo: Integer)
    var
        PurchaseLineFunctions_LC: Codeunit "BET FN Purchase Line Functions";
    begin
        if not Rec.IsTemporary() then
            // [cronus-object-functions] Get() Gross Sales Price for Expected Receipt Date.
            PurchaseLineFunctions_LC.CalcGrossSalesPriceForExpectedReceiptDate(Rec, xRec);

        PurchaseLineFunctions_LC.OnAfterValidateExpectedReceiptDate_FN(Rec, xRec, CurrFieldNo);
    end;

    [EventSubscriber(ObjectType::Table, Database::"Purchase Line", OnAfterValidateEvent, "Lead Time Calculation", false, false)]
    local procedure OnAfterValidateLeadTimeCalculation(var Rec: Record "Purchase Line"; var xRec: Record "Purchase Line"; CurrFieldNo: Integer)
    var
        PurchaseLineFunctions_LC: Codeunit "BET FN Purchase Line Functions";
    begin
        // [cronus-object-functions] Date calculations.
        PurchaseLineFunctions_LC.OnAfterValidateLeadTimeCalculation_FN(Rec, xRec, CurrFieldNo);
    end;

    [EventSubscriber(ObjectType::Table, Database::"Purchase Line", OnAfterAssignItemValues, '', false, false)]
    local procedure OnAfterAssignItemValues_FN(var PurchLine: Record "Purchase Line"; Item: Record Item)
    var
        xPurchLine: Record "Purchase Line"; // always empty for CalcGrossSalesPrice()
        ConsignmentMgt_LC: Codeunit "BET FN Consignment Mgt";
        PurchaseLineFunctions_LC: Codeunit "BET FN Purchase Line Functions";
    begin
        if not PurchLine.IsTemporary() then begin
            // [cronus-object-functions] Calc Gross Sales Price for items without variants.
            PurchaseLineFunctions_LC.CalcGrossSalesPrice(PurchLine, xPurchLine);

            // [consignment] Get() Consignment Type and posting groups.
            ConsignmentMgt_LC.SetConsignmentValuesOnPurchLine(PurchLine, PurchLine.FieldNo("No."));

            // [cronus-object-functions] Get() EAN.
            PurchaseLineFunctions_LC.GetGTIN(PurchLine);

            // [cronus-object-functions] Copy FN Fields.
            PurchaseLineFunctions_LC.CopyFromItem_FN(PurchLine, Item);
        end;
    end;

    [EventSubscriber(ObjectType::Table, Database::"Purchase Line", OnAfterValidateEvent, "Variant Code", false, false)]
    local procedure OnAfterValidateVariantCode_FN(var Rec: Record "Purchase Line"; var xRec: Record "Purchase Line"; CurrFieldNo: Integer)
    var
        BETFNPurchaseComponentMgt: Codeunit "BET FN Purchase Component Mgt";
        PurchaseLineFunctions_LC: Codeunit "BET FN Purchase Line Functions";
    begin
        if not Rec.IsTemporary() then begin
            // [cronus-object-functions] Set FN fields after variant validation.
            PurchaseLineFunctions_LC.ValidateVariant_FN(Rec, xRec);

            // [cronus-object-functions] Calc Gross Sales Price.
            PurchaseLineFunctions_LC.CalcGrossSalesPriceForVariantCode(Rec, xRec);

            // [component-providing] Create or update Purchase Component Line.
            BETFNPurchaseComponentMgt.CreateOrUpdateProductionCompLine2(Rec, xRec, CurrFieldNo);
        end;
    end;

    [EventSubscriber(ObjectType::Table, Database::"Purchase Line", OnAfterValidateEvent, "Item Category Code", false, false)]
    local procedure OnAfterValidateItemCategoryCode_FN(var Rec: Record "Purchase Line"; var xRec: Record "Purchase Line"; CurrFieldNo: Integer)
    var
        PurchaseLineFunctions_LC: Codeunit "BET FN Purchase Line Functions";
    begin
        if not Rec.IsTemporary() then
            // [cronus-object-functions] Set FN fields after Item Category Code validation.
            PurchaseLineFunctions_LC.ValidateItemCategoryCode_FN(Rec, xRec, CurrFieldNo);
    end;


    [Obsolete('#37216 Pending removal - replaced by Default G/L Account Quantity in  Purchases & Payables Setup', '25.4')]
    [EventSubscriber(ObjectType::Table, Database::"Purchase Line", OnAfterAssignGLAccountValues, '', false, false)]
    local procedure OnAfterAssignGLAccountValues_FN(var PurchLine: Record "Purchase Line"; GLAccount: Record "G/L Account")
    var
        PurchaseLineFunctions_LC: Codeunit "BET FN Purchase Line Functions";
    begin
        if not PurchLine.IsTemporary() then
            // [cronus-object-functions] Set qty = 1.
#pragma warning disable AL0432
            PurchaseLineFunctions_LC.SetGLQty(PurchLine);
#pragma warning restore AL0432
    end;

    [EventSubscriber(ObjectType::Table, Database::"Purchase Line", OnAfterUpdateBaseAmounts, '', false, false)]
    local procedure OnAfterUpdateBaseAmounts_FN(var PurchLine: Record "Purchase Line"; var xPurchLine: Record "Purchase Line"; CurrFieldNo: Integer)
    var
        PurchaseLineFunctions_LC: Codeunit "BET FN Purchase Line Functions";
    begin
        if not PurchLine.IsTemporary() then
            // [cronus-object-functions] Calc "Amount (LCY)".
            PurchaseLineFunctions_LC.CalcAmountLCY(PurchLine);
    end;

    [EventSubscriber(ObjectType::Table, Database::"Purchase Line", OnAfterUpdateAmountsDone, '', false, false)]
    local procedure OnAfterUpdateAmountsDone_FN(var PurchLine: Record "Purchase Line"; var xPurchLine: Record "Purchase Line"; CurrFieldNo: Integer)
    var
        PurchaseLineFunctions_LC: Codeunit "BET FN Purchase Line Functions";
        BETFNFeatureKeyMgt: Codeunit "BET FN Feature Key Mig";
    begin
        if not PurchLine.IsTemporary() then
            // [cronus-object-functions] Calc "Canceled Amount (LCY).
            if BETFNFeatureKeyMgt.IsCancelEntryEnabled() then
                PurchaseLineFunctions_LC.UpdateCanceledAmounts(PurchLine)
            else
                PurchaseLineFunctions_LC.UpdCanceledAmountLCY_FN(PurchLine);
    end;

    [EventSubscriber(ObjectType::Table, Database::"Purchase Line", OnAfterInitHeaderDefaults, '', false, false)]
    local procedure OnAfterInitHeaderDefaults_FN(var PurchLine: Record "Purchase Line"; PurchHeader: Record "Purchase Header")
    var
        PurchaseLineFunctions_LC: Codeunit "BET FN Purchase Line Functions";
    begin
        if not PurchLine.IsTemporary() then
            // [cronus-object-functions] Copy fields from header to line.
            PurchaseLineFunctions_LC.InitHeaderDefaults_FN(PurchLine, PurchHeader);
    end;

    [EventSubscriber(ObjectType::Table, Database::"Purchase Line", OnAfterInitOutstandingAmount, '', false, false)]
    local procedure OnAfterInitOutstandingAmount_FN(var PurchLine: Record "Purchase Line"; xPurchLine: Record "Purchase Line"; PurchHeader: Record "Purchase Header"; Currency: Record Currency)
    var
        PurchaseLineFunctions_LC: Codeunit "BET FN Purchase Line Functions";
    begin
        if not PurchLine.IsTemporary() then
            // [cronus-object-functions] Calc fn amount fields.
            PurchaseLineFunctions_LC.InitOutstandingAmount_FN(PurchLine, PurchHeader, Currency);
    end;

    [EventSubscriber(ObjectType::Table, Database::"Purchase Line", OnUpdateDirectUnitCostOnBeforeFindPrice, '', false, false)]
    local procedure OnUpdateDirectUnitCostOnBeforeFindPrice_FN(PurchaseHeader: Record "Purchase Header"; var PurchaseLine: Record "Purchase Line"; CalledByFieldNo: Integer; CallingFieldNo: Integer; var IsHandled: Boolean)
    var
        BETFNPurchPriceCalcFuncs: Codeunit "BET FN Purch Price Calc Funcs";
    begin
        if not PurchaseLine.IsTemporary() then
            // [cronus-object-functions] Skip price calculation if qty is updated from matrix
            BETFNPurchPriceCalcFuncs.SkipPurchPriceCalculation(PurchaseHeader, PurchaseLine, CalledByFieldNo, CallingFieldNo, IsHandled);
    end;

    [EventSubscriber(ObjectType::Table, Database::"Purchase Line", OnAfterValidateEvent, "Vendor Item No.", false, false)]
    local procedure OnAfterValidateVendorItemNo(var Rec: Record "Purchase Line"; var xRec: Record "Purchase Line")
    var
        BETFNPurchaseFunctions: Codeunit "BET FN Purchase Line Functions";
    begin
        BETFNPurchaseFunctions.OnAfterValidateVendorItemNo(Rec, xRec);
    end;

    [EventSubscriber(ObjectType::Table, Database::"Purchase Line", OnValidateLineDiscountPercentOnAfterTestStatusOpen, '', false, false)]
    local procedure OnValidateLineDisc_FN(var PurchaseLine: Record "Purchase Line"; var xPurchaseLine: Record "Purchase Line"; CallingFieldNo: Integer; var IsHandled: Boolean)
    var
        PurchaseLineFunctions_LC: Codeunit "BET FN Purchase Line Functions";
    begin
        // [cronus-object-functions] Set Is Handled On OnValidate Line Discount Percent OnAfterTestStatusOpen
        PurchaseLineFunctions_LC.SetIsHandledOnOnValidateLineDiscountPercentOnAfterTestStatusOpen(PurchaseLine, IsHandled);
    end;

    [EventSubscriber(ObjectType::Table, Database::"Purchase Line", OnBeforeCheckApplToItemLedgEntry, '', false, false)]
    local procedure OnBeforeCheckApplToItemLedgEntry(var PurchaseLine: Record "Purchase Line"; ItemLedgEntry: Record "Item Ledger Entry"; var Result: Code[10]; var IsHandled: Boolean)
    var
        BETFNConsignmentMgt: Codeunit "BET FN Consignment Mgt";
    begin
        if IsHandled then
            exit;

        // [cronus-object-functions] Check Application To Item Ledger Entry
        Result := BETFNConsignmentMgt.CheckApplToItemLedgEntry(PurchaseLine);
        IsHandled := true;
    end;

    [EventSubscriber(ObjectType::Table, Database::"Purchase Line", OnValidateQuantityOnBeforePurchaseLineVerifyChange, '', false, false)]
    local procedure OnValidateQuantityOnBeforePurchaseLineVerifyChange(var PurchaseLine: Record "Purchase Line"; StatusCheckSuspended: Boolean; var IsHandled: Boolean)
    var
        FNPurchaseLineFlags: Codeunit "BET FN Purchase Line Flags";
    begin
        // [cronus-object-functions] Get Supress Quantity Validation Check
        if FNPurchaseLineFlags.GetSupressQuantityValidationCheck() then begin
            StatusCheckSuspended := true;
            IsHandled := true;
        end else begin
            StatusCheckSuspended := false;
            IsHandled := false;
        end;
    end;

    [EventSubscriber(ObjectType::Table, Database::"Purchase Line", OnUpdateUnitCostOnAfterCalcStandardUnitCostLCY, '', false, false)]

    local procedure OnUpdateUnitCostOnAfterCalcStandardUnitCostLCY_FN(var PurchaseLine: Record "Purchase Line")
    var
        BETFNStandardUnitCost: Record "BET FN Std Unit Cost";
        BETFNUnitCostMgt: Codeunit "BET FN Unit Cost Mgt.";
    begin
        if BETFNUnitCostMgt.GetFNUnitCosts(PurchaseLine."No.",
                                        PurchaseLine."BET FN Colour",
                                        PurchaseLine."Variant Code",
                                        PurchaseLine."Order Date",
                                        PurchaseLine."BET FN Order Season",
                                        BETFNStandardUnitCost)
        then
            PurchaseLine."Unit Cost (LCY)" := BETFNStandardUnitCost."Unit Cost (LCY)";
    end;

    [EventSubscriber(ObjectType::Table, Database::"Purchase Line", OnValidateQuantityOnBeforeDropShptCheck, '', false, false)]

    local procedure OnValidateQuantityOnBeforeDropShptCheck(var PurchaseLine: Record "Purchase Line"; xPurchaseLine: Record "Purchase Line"; CallingFieldNo: Integer; var IsHandled: Boolean)
    var
        BETFNICDSPurchaseMgt: Codeunit "BET FN ICDS Purchase Mgt.";
    begin
        // [ic-drop-shipping]
        BETFNICDSPurchaseMgt.CheckPurchaseLineForICDropShippingException(PurchaseLine, xPurchaseLine, IsHandled);
    end;

    [EventSubscriber(ObjectType::Table, Database::"Purchase Line", OnAfterValidateLocationCode, '', false, false)]
    local procedure OnAfterValidateLocationCode(var PurchaseLine: Record "Purchase Line"; xPurchaseLine: Record "Purchase Line")
    var
        PurchaseLineFunctions_LC: Codeunit "BET FN Purchase Line Functions";
    begin
        // Use Inbound Whse. Handling Time from Target Location
        PurchaseLineFunctions_LC.ChangeInboundWhseHandlingTime(PurchaseLine, xPurchaseLine);
    end;

    [EventSubscriber(ObjectType::Table, Database::"Purchase Line", OnUpdateVATAmountsOnBeforeValidateLineDiscountPercent, '', false, false)]
    local procedure OnUpdateVATAmountsOnBeforeValidateLineDiscountPercent(PurchaseLine: Record "Purchase Line"; var PurchLine2: Record "Purchase Line")
    var
        BETFNOverReceiptMgt: Codeunit "BET FN Over-Receipt Mgt.";
    begin
        BETFNOverReceiptMgt.OnUpdateVATAmountsOnBeforeValidateLineDiscountPercent(PurchaseLine, PurchLine2);
    end;

    [EventSubscriber(ObjectType::Table, Database::"Purchase Line", OnUpdateVATAmountsOnAfterSetFilters, '', false, false)]
    local procedure OnUpdateVATAmountsOnAfterSetFilters(var PurchaseLine: Record "Purchase Line"; var PurchaseLine2: Record "Purchase Line")
    begin
        // Transfer Suspend Status Check to other Purch. Line Variable
        if PurchaseLine.GetSuspendedStatusCheck() then
            PurchaseLine2.SuspendStatusCheck(true);
    end;

    [EventSubscriber(ObjectType::Table, Database::"Purchase Line", OnValidateDescriptionOnAfterCalcShouldErrorForFindDescription, '', false, false)]
    local procedure OnValidateDescriptionOnAfterCalcShouldErrorForFindDescription(var PurchaseLine: Record "Purchase Line"; var xPurchaseLine: Record "Purchase Line"; var ShouldErrorForFindDescription: Boolean)
    var
        BETFNPurchaseLineFunctions: Codeunit "BET FN Purchase Line Functions";
    begin
        BETFNPurchaseLineFunctions.CheckShouldErrorForFindDescription(PurchaseLine, xPurchaseLine, ShouldErrorForFindDescription);
    end;
}

