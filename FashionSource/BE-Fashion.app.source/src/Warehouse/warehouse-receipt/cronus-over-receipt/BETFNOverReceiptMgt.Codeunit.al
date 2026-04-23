codeunit 5079446 "BET FN Over-Receipt Mgt."
{


    Access = Public;
    Permissions = tabledata "BET FN Fashion Setup" = r,
                      tabledata "Over-Receipt Code" = r,
                      tabledata "Purchase Line" = rm,
                      tabledata "Warehouse Receipt Line" = rm;

    var
        QtyToSetCustomDimKeyTxt: Label 'Qty. to Set', Locked = true;

    trigger OnRun()
    begin
    end;

    procedure CheckMinMaxValue(var OverReceiptCode: Record "Over-Receipt Code"): Boolean
    var
        BETFNOverReceiptCheck: Interface "BET FN Over Receipt Check";
    begin
        if not OverReceiptCheckTypeFactory(BETFNOverReceiptCheck) then
            exit(false);

        exit(BETFNOverReceiptCheck.IsOverReceiptPercentAllowedForOverReceiptCode(OverReceiptCode));
    end;

    procedure VerifyOverReceiptQuantity(PurchaseLine: Record "Purchase Line"; xPurchaseLine: Record "Purchase Line"): Boolean
    var
        OverReceiptCode: Record "Over-Receipt Code";
        BETFNFashionSetup: Record "BET FN Fashion Setup";
        OverReceiptMgt: Codeunit "Over-Receipt Mgt.";
        BETFNPurchaseLineFlags: Codeunit "BET FN Purchase Line Flags";
        BETFNHelpersSetup: Codeunit "BET FN Helpers - Setup";
        BETFNOverReceiptCheck: Interface "BET FN Over Receipt Check";
        OverReceiptIsOnlyAllowedFromWhseReceiptErr: Label 'Over-Receipt is only allowed from Warehouse Receipt.';
    begin
        if not BETFNPurchaseLineFlags.GetWhseAllowOvership() then begin
            BETFNHelpersSetup.GetFashionSetup(BETFNFashionSetup);

            if not BETFNFashionSetup."Allow O.-Rec. without Wh. Rec." then
                Error(OverReceiptIsOnlyAllowedFromWhseReceiptErr);    // allow over-receipt only from warehouse receipt
        end;

        if not OverReceiptMgt.IsOverReceiptAllowed() then
            exit(false);

        if (xPurchaseLine.Quantity - xPurchaseLine."Over-Receipt Quantity") <= 0 then
            exit(true); // over-receipt is always allowed when the original quantity of the purchase line was zero (which happens if a new line is added from a warehouse receipt)

        if not OverReceiptCheckTypeFactory(BETFNOverReceiptCheck) then
            exit(false);

        OverReceiptCode.Get(PurchaseLine."Over-Receipt Code");

        exit(BETFNOverReceiptCheck.IsOverReceiptAllowedForPurchaseLine(PurchaseLine, xPurchaseLine, OverReceiptCode));
    end;

    procedure OnValidateWhseReceiptOverReceiptQuantity(var WarehouseReceiptLine: Record "Warehouse Receipt Line"; xWarehouseReceiptLine: Record "Warehouse Receipt Line"; CalledByFieldNo: Integer): Boolean
    var
        PurchaseLine: Record "Purchase Line";
        OverReceiptMgt: Codeunit "Over-Receipt Mgt.";
    begin
        if not OverReceiptMgt.IsOverReceiptAllowed() then begin
            WarehouseReceiptLine."Over-Receipt Quantity" := 0;
            exit(true);
        end;

        if xWarehouseReceiptLine."Over-Receipt Quantity" = WarehouseReceiptLine."Over-Receipt Quantity" then
            exit(true);

        if WarehouseReceiptLine."Source Document" = WarehouseReceiptLine."Source Document"::"BET FN Advice" then
            exit(true); // is handled in validate of Qty. to Receive

        WarehouseReceiptLine.TestField("Source Document", WarehouseReceiptLine."Source Document"::"Purchase Order");

        if WarehouseReceiptLine."Over-Receipt Quantity" <> 0 then begin
            if WarehouseReceiptLine."Over-Receipt Code" = '' then begin
                PurchaseLine.Get(WarehouseReceiptLine."Source Subtype", WarehouseReceiptLine."Source No.", WarehouseReceiptLine."Source Line No."); // must exist
                WarehouseReceiptLine."Over-Receipt Code" := OverReceiptMgt.GetDefaultOverReceiptCode(PurchaseLine);
            end;

            WarehouseReceiptLine.TestField("Over-Receipt Code");
        end;

        WarehouseReceiptLine.Validate(Quantity, WarehouseReceiptLine.Quantity - xWarehouseReceiptLine."Over-Receipt Quantity" + WarehouseReceiptLine."Over-Receipt Quantity");
        WarehouseReceiptLine.Modify();

        UpdatePurchaseLineOverReceiptQuantityFromWarehouseReceiptLine(WarehouseReceiptLine, CalledByFieldNo);

        exit(true);
    end;

    procedure OverReceiptProcessing(var WarehouseReceiptLine: Record "Warehouse Receipt Line"; xWarehouseReceiptLine: Record "Warehouse Receipt Line"): Boolean
    var
        OverReceiptMgt: Codeunit "Over-Receipt Mgt.";
        DiffQty: Decimal;
        OverReceiptQuantity: Decimal;
        QtyToReceive: Decimal;
    begin
        if not OverReceiptMgt.IsOverReceiptAllowed() or (WarehouseReceiptLine."Qty. to Receive" <= WarehouseReceiptLine."Qty. Outstanding") then
            exit(false);

        if WarehouseReceiptLine.BETFNGetFromOverReceiptHandling() then
            exit(false);    // don't do endless loops

        if WarehouseReceiptLine."Qty. to Receive" > xWarehouseReceiptLine."Qty. to Receive" then begin
            if WarehouseReceiptLine."Over-Receipt Quantity" <> (WarehouseReceiptLine."Qty. to Receive" - WarehouseReceiptLine.Quantity + WarehouseReceiptLine."Qty. Received" + WarehouseReceiptLine."Over-Receipt Quantity") then
                WarehouseReceiptLine.Validate("Over-Receipt Quantity", WarehouseReceiptLine."Qty. to Receive" - WarehouseReceiptLine.Quantity + WarehouseReceiptLine."Qty. Received" + WarehouseReceiptLine."Over-Receipt Quantity");
        end else begin
            DiffQty := xWarehouseReceiptLine."Qty. to Receive" - WarehouseReceiptLine."Qty. to Receive";

            OverReceiptQuantity := WarehouseReceiptLine."Over-Receipt Quantity" - DiffQty;

            if OverReceiptQuantity < 0 then
                OverReceiptQuantity := 0;

            if OverReceiptQuantity <> WarehouseReceiptLine."Over-Receipt Quantity" then begin
                QtyToReceive := WarehouseReceiptLine."Qty. to Receive";
                WarehouseReceiptLine.BETFNSetFromOverReceiptHandling(true);
                WarehouseReceiptLine.Validate("Over-Receipt Quantity", OverReceiptQuantity);    // revalidates the Qty. to Receive
                WarehouseReceiptLine.BETFNSetFromOverReceiptHandling(false);
                WarehouseReceiptLine."Qty. to Receive" := QtyToReceive;
            end;
        end;

        exit(true);
    end;

    procedure OnUpdateVATAmountsOnBeforeValidateLineDiscountPercent(PurchaseLine: Record "Purchase Line"; var PurchLine2: Record "Purchase Line")
    var
        BETFNPurchaseLineFlags: Codeunit "BET FN Purchase Line Flags";
    begin
        if BETFNPurchaseLineFlags.GetWhseAllowOvership() then
            PurchLine2.SuspendStatusCheck(true);    // suspend status check from whse. over-receipt since the status is not reset there
    end;

    local procedure UpdatePurchaseLineOverReceiptQuantityFromWarehouseReceiptLine(WarehouseReceiptLine: Record "Warehouse Receipt Line"; CalledFromFieldNo: Integer)
    var
        PurchaseLine: Record "Purchase Line";
        OverReceiptMgt: Codeunit "Over-Receipt Mgt.";
        BETFNPurchaseLineFlags: Codeunit "BET FN Purchase Line Flags";
    begin
        if not OverReceiptMgt.IsOverReceiptAllowed() then
            exit;

        if PurchaseLine.Get(WarehouseReceiptLine."Source Subtype", WarehouseReceiptLine."Source No.", WarehouseReceiptLine."Source Line No.") then begin
            if CalledFromFieldNo <> 0 then begin
                PurchaseLine.ClearFieldCausedPriceCalculation();
                PurchaseLine.PlanPriceCalcByField(CalledFromFieldNo);
            end;

            BETFNPurchaseLineFlags.SetFashNoPriceActualizing(true);
            BETFNPurchaseLineFlags.SetWhseAllowOvership(true);
            BETFNPurchaseLineFlags.SetFashionWHAllowChangeQty(true);

            PurchaseLine.Validate("Over-Receipt Code", WarehouseReceiptLine."Over-Receipt Code");
            PurchaseLine.Validate("Over-Receipt Quantity", WarehouseReceiptLine."Over-Receipt Quantity");

            BETFNPurchaseLineFlags.SetFashNoPriceActualizing(false);
            BETFNPurchaseLineFlags.SetWhseAllowOvership(false);
            BETFNPurchaseLineFlags.SetFashionWHAllowChangeQty(false);

            PurchaseLine.Modify();
        end;
    end;

    local procedure OverReceiptCheckTypeFactory(var BETFNOverReceiptCheck: Interface "BET FN Over Receipt Check"): Boolean
    var
        BETFNFashionSetup: Record "BET FN Fashion Setup";
    begin
        if not BETFNFashionSetup.Get() then
            exit(false);

        BETFNOverReceiptCheck := BETFNFashionSetup."Over-Receipt Percent Handling";
        exit(true);
    end;

    procedure VerifyOverReceiptQtyWithError(var PurchaseLine: Record "Purchase Line"; var xPurchaseLine: Record "Purchase Line")
    var
        OverReceiptCode: Record "Over-Receipt Code";
        BETFNOverReceiptMgt: Codeunit "BET FN Over-Receipt Mgt.";
        OverReceiptMgt: Codeunit "Over-Receipt Mgt.";
        UoMMgt: Codeunit "Unit of Measure Management";
        ErrorMessageManagement: Codeunit "Error Message Management";
        OverReceiptQtyBase: Decimal;
        LineBaseQty: Decimal;
        MaxOverReceiptBaseQtyAllowed: Decimal;
        MaxQtyAllowed: Decimal;
        ShouldCallError: Boolean;
        ActionableErrorInfo: ErrorInfo;
        OverReceiptQuantityErrTitleTxt: Label 'Qty. to Receive isn''t valid.';
        OverReceiptQuantityErrDescriptionTxt: Label 'The selected Over-Receipt Code - %1, allows you to receive up to %2 units.', Comment = '%1 = Over Receipt Code, %2 = numbers of allowed quantity to receive.';
        OverReceiptSetQtyActionCaptionTxt: Label 'Set value to %1', Comment = '%1 = Quantity to set';
        OverReceiptSetQtyActionTooltipTxt: Label 'Corrects %1 value to %2.', Comment = '%1 = FieldCaption Qty. to Receive, %2 = Max Quantity Allowed';
    begin
        if BETFNOverReceiptMgt.VerifyOverReceiptQuantity(PurchaseLine, xPurchaseLine) then
            exit;
        if not OverReceiptMgt.IsOverReceiptAllowed() then
            exit;
        OverReceiptCode.Get(PurchaseLine."Over-Receipt Code");
        OverReceiptQtyBase := UoMMgt.CalcBaseQty(PurchaseLine."Over-Receipt Quantity", PurchaseLine."Qty. per Unit of Measure");
        LineBaseQty := UoMMgt.CalcBaseQty(xPurchaseLine.Quantity - xPurchaseLine."Over-Receipt Quantity", xPurchaseLine."Qty. per Unit of Measure");
        MaxOverReceiptBaseQtyAllowed := UoMMgt.RoundQty(LineBaseQty / 100 * OverReceiptCode."Over-Receipt Tolerance %");
        MaxQtyAllowed := (xPurchaseLine.Quantity - xPurchaseLine."Over-Receipt Quantity") * (1 + OverReceiptCode."Over-Receipt Tolerance %" / 100);
        MaxQtyAllowed := UoMMgt.RoundQty(MaxQtyAllowed, xPurchaseLine."Qty. Rounding Precision", '<');

        ShouldCallError := OverReceiptQtyBase > MaxOverReceiptBaseQtyAllowed;
        if ShouldCallError then
            if MaxQtyAllowed = xPurchaseLine."Qty. to Receive" then
                Error(OverReceiptQuantityErrTitleTxt)
            else begin
                ActionableErrorInfo := ErrorMessageManagement.BuildActionableErrorInfo(OverReceiptQuantityErrTitleTxt,
                    StrSubstNo(OverReceiptQuantityErrDescriptionTxt, OverReceiptCode.Code, MaxQtyAllowed),
                    PurchaseLine.SystemId,
                    StrSubstNo(OverReceiptSetQtyActionCaptionTxt, MaxQtyAllowed),
                    Codeunit::"BET FN Over-Receipt Mgt.",
                    'SetMaxAllowedOverReceiptQtyOnWhseReceiptLine',
                    StrSubstNo(OverReceiptSetQtyActionTooltipTxt, PurchaseLine.FieldCaption("Qty. to Receive"), MaxQtyAllowed));
                ActionableErrorInfo.CustomDimensions().Add(QtyToSetCustomDimKeyTxt, Format(MaxQtyAllowed));
                Error(ActionableErrorInfo);
            end;
    end;

    internal procedure SetMaxAllowedOverReceiptQtyOnWhseReceiptLine(ErrorInfo: ErrorInfo)
    var
        PurchaseLine: Record "Purchase Line";
        WarehouseReceiptLine: Record "Warehouse Receipt Line";
        QtyToReceive: Decimal;
    begin
        Evaluate(QtyToReceive, ErrorInfo.CustomDimensions().Get(QtyToSetCustomDimKeyTxt));
        PurchaseLine.GetBySystemId(ErrorInfo.SystemId());

        WarehouseReceiptLine.SetRange("Source Type", Database::"Purchase Line");
        WarehouseReceiptLine.SetRange("Source Subtype", PurchaseLine."Document Type");
        WarehouseReceiptLine.SetRange("BET FN Order No", PurchaseLine."Document No.");
        WarehouseReceiptLine.SetRange("BET FN Order Line No", PurchaseLine."Line No.");
        if WarehouseReceiptLine.FindFirst() then begin
            WarehouseReceiptLine.Validate("Qty. to Receive", QtyToReceive);
            WarehouseReceiptLine.Modify(true);
        end;
    end;
}