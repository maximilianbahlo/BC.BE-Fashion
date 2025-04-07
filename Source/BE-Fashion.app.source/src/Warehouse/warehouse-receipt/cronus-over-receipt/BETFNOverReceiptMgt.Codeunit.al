codeunit 5079446 "BET FN Over-Receipt Mgt."
{
    Access = Public;

    trigger OnRun()
    begin
    end;

    procedure CheckMinMaxValue(var OverReceiptCode: Record "Over-Receipt Code"): Boolean
    var
        BETFNFeatureKeyMgt: Codeunit "BET FN Feature Key Mgt";
        BETFNOverReceiptCheck: Interface "BET FN Over Receipt Check";
    begin
        if not BETFNFeatureKeyMgt.IsCronusOverReceiptHandlingEnabled() then
            exit(false);

        BETFNOverReceiptCheck := OverReceiptCheckTypeFactory();

        exit(BETFNOverReceiptCheck.IsOverReceiptPercentAllowedForOverReceiptCode(OverReceiptCode));
    end;

    procedure VerifyOverReceiptQuantity(PurchaseLine: Record "Purchase Line"; xPurchaseLine: Record "Purchase Line"): Boolean
    var
        OverReceiptCode: Record "Over-Receipt Code";
        BETFNFashionSetup: Record "BET FN Fashion Setup";
        BETFNFeatureKeyMgt: Codeunit "BET FN Feature Key Mgt";
        OverReceiptMgt: Codeunit "Over-Receipt Mgt.";
        BETFNPurchaseLineFlags: Codeunit "BET FN Purchase Line Flags";
        BETFNHelpersSetup: Codeunit "BET FN Helpers - Setup";
        BETFNOverReceiptCheck: Interface "BET FN Over Receipt Check";
        OverReceiptIsOnlyAllowedFromWhseReceiptErr: Label 'Over-Receipt is only allowed from Warehouse Receipt.';
    begin
        if not BETFNFeatureKeyMgt.IsCronusOverReceiptHandlingEnabled() then
            exit(false);

        if not BETFNPurchaseLineFlags.GetWhseAllowOvership() then begin
            BETFNHelpersSetup.GetFashionSetup(BETFNFashionSetup);

            if not BETFNFashionSetup."Allow O.-Rec. without Wh. Rec." then
                Error(OverReceiptIsOnlyAllowedFromWhseReceiptErr);    // allow over-receipt only from warehouse receipt
        end;

        if not OverReceiptMgt.IsOverReceiptAllowed() then
            exit(false);

        if (xPurchaseLine.Quantity - xPurchaseLine."Over-Receipt Quantity") <= 0 then
            exit(true); // over-receipt is always allowed when the original quantity of the purchase line was zero (which happens if a new line is added from a warehouse receipt)

        BETFNOverReceiptCheck := OverReceiptCheckTypeFactory();

        OverReceiptCode.Get(PurchaseLine."Over-Receipt Code");

        exit(BETFNOverReceiptCheck.IsOverReceiptAllowedForPurchaseLine(PurchaseLine, xPurchaseLine, OverReceiptCode));
    end;

    procedure OnValidateWhseReceiptOverReceiptQuantity(var WarehouseReceiptLine: Record "Warehouse Receipt Line"; xWarehouseReceiptLine: Record "Warehouse Receipt Line"; CalledByFieldNo: Integer): Boolean
    var
        PurchaseLine: Record "Purchase Line";
        OverReceiptMgt: Codeunit "Over-Receipt Mgt.";
        BETFNFeatureKeyMgt: Codeunit "BET FN Feature Key Mgt";
    begin
        if not BETFNFeatureKeyMgt.IsCronusOverReceiptHandlingEnabled() then
            exit(false);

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
        if not OverReceiptMgt.IsOverReceiptAllowed() then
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
        BETFNFeatureKeyMgt: Codeunit "BET FN Feature Key Mgt";
        BETFNPurchaseLineFlags: Codeunit "BET FN Purchase Line Flags";
    begin
        if not BETFNFeatureKeyMgt.IsCronusOverReceiptHandlingEnabled() then
            exit;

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

    local procedure OverReceiptCheckTypeFactory(): Interface "BET FN Over Receipt Check"
    var
        BETFNFashionSetup: Record "BET FN Fashion Setup";
        BETFNHelpersSetup: Codeunit "BET FN Helpers - Setup";
    begin
        BETFNHelpersSetup.GetFashionSetup(BETFNFashionSetup);

        exit(BETFNFashionSetup."Over-Receipt Percent Handling");
    end;
}