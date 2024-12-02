/// <summary>
/// [warehouse-receipt]
/// Modules: 
/// </summary>
codeunit 5138702 "BET FN Warehouse Rcpt Ln Funcs"
{

    /// <summary>
    /// FillFNFieldsInSalesLine2ReceiptLine.
    /// </summary>
    /// <param name="WhseReceiptLine_PT">VAR Record "Warehouse Receipt Line".</param>
    /// <param name="SalesLine_PT">Record "Sales Line".</param>
    procedure FillFNFieldsInSalesLine2ReceiptLine(var WhseReceiptLine_PT: Record "Warehouse Receipt Line"; SalesLine_PT: Record "Sales Line")
    begin
        // beterna CLI 24.07.19 aus COD5750 Fkt. SalesLine2ReceiptLine
        WhseReceiptLine_PT.Validate(WhseReceiptLine_PT."Item No.", SalesLine_PT."No.");
        WhseReceiptLine_PT.Validate(WhseReceiptLine_PT."Variant Code", SalesLine_PT."Variant Code");
        WhseReceiptLine_PT."BET FN EAN Code" := SalesLine_PT."BET FN EAN Code";
        WhseReceiptLine_PT."BET FN Retail Consignment Type" := SalesLine_PT."BET FN Retail Consignment Type";  // BEDAV CZ 12.02.16
    end;

    /// <summary>
    /// FillFNFieldsInPurchLine2Receipt.
    /// </summary>
    /// <param name="WhseReceiptLine_PT">VAR Record "Warehouse Receipt Line".</param>
    /// <param name="PurchLine_PT">Record "Purchase Line".</param>
    procedure FillFNFieldsInPurchLine2Receipt(var WhseReceiptLine_PT: Record "Warehouse Receipt Line"; PurchLine_PT: Record "Purchase Line")
    begin
        // beterna CLI 24.07.19 aus COD5750 Fkt. SalesLine2ReceiptLine
        WhseReceiptLine_PT.Validate(WhseReceiptLine_PT."Item No.", PurchLine_PT."No.");
        WhseReceiptLine_PT.Validate(WhseReceiptLine_PT."Variant Code", PurchLine_PT."Variant Code");
        WhseReceiptLine_PT."BET FN EAN Code" := PurchLine_PT."BET FN EAN Code";
        //beterna MTH 15.02.17...
        WhseReceiptLine_PT."BET FN Vendor Colour Code" := PurchLine_PT."BET FN Vendor Colour Code";
        WhseReceiptLine_PT."BET FN Vendor Colour Desc" := PurchLine_PT."BET FN Vendor Colour Desc";

    end;

    /// <summary>
    /// FillFNFieldsInPurchLine2ReceiptLine.
    /// </summary>
    /// <param name="WarehouseReceiptLine_PT">VAR Record "Warehouse Receipt Line".</param>
    /// <param name="PurchaseLine_PT">Record "Purchase Line".</param>
    procedure FillFNFieldsInPurchLine2ReceiptLine(var WarehouseReceiptLine_PT: Record "Warehouse Receipt Line"; PurchaseLine_PT: Record "Purchase Line")
    begin
        // beterna CLI 24.07.19 aus COD5750 Fkt. PurchLine2ReceiptLine
        FillWhseRcptLineFields_FN(WarehouseReceiptLine_PT, PurchaseLine_PT);
    end;

    /// <summary>
    /// FillFNFieldsInTransLine2Receipt.
    /// </summary>
    /// <param name="WhseReceiptLine_PT">VAR Record "Warehouse Receipt Line".</param>
    /// <param name="TransLine_PT">Record "Transfer Line".</param>
    procedure FillFNFieldsInTransLine2Receipt(var WhseReceiptLine_PT: Record "Warehouse Receipt Line"; TransLine_PT: Record "Transfer Line")
    begin
        // beterna CLI 25.07.19 aus COD5750 Fkt. TransLine2ReceiptLine
        WhseReceiptLine_PT.Validate(WhseReceiptLine_PT."Item No.", TransLine_PT."Item No.");
        WhseReceiptLine_PT.Validate(WhseReceiptLine_PT."Variant Code", TransLine_PT."Variant Code");
        WhseReceiptLine_PT."BET FN EAN Code" := TransLine_PT."BET FN EAN Code";
        WhseReceiptLine_PT."BET FN Retail Consignment Type" := TransLine_PT."BET FN Retail Consignment Type";    // BEDAV CZ 12.02.16
    end;

    /// <summary>
    /// OnBeforeValidateVariantCode_FN.
    /// </summary>
    /// <param name="WarehouseReceiptLine_PT">VAR Record "Warehouse Receipt Line".</param>
    /// <param name="xWarehouseReceiptLine_PT">VAR Record "Warehouse Receipt Line".</param>
    /// <param name="CurrFieldNo_P">Integer.</param>
    procedure OnBeforeValidateVariantCode_FN(var WarehouseReceiptLine_PT: Record "Warehouse Receipt Line"; var xWarehouseReceiptLine_PT: Record "Warehouse Receipt Line"; CurrFieldNo_P: Integer)
    var
        ItemVariant_LT: Record "Item Variant";
    begin
        // beterna KWE 27.08.2019
        // Übernommen aus TAB7317 "Warehouse Receipt Line" Variant Code - OnValidate().
        if (CurrFieldNo_P = WarehouseReceiptLine_PT.FieldNo(WarehouseReceiptLine_PT."Variant Code")) and (WarehouseReceiptLine_PT."Variant Code" <> xWarehouseReceiptLine_PT."Variant Code") then
            WarehouseReceiptLine_PT.TestField(WarehouseReceiptLine_PT."Source No.", '');

        if WarehouseReceiptLine_PT."Variant Code" <> '' then begin
            ItemVariant_LT.Reset();
            ItemVariant_LT.Get(WarehouseReceiptLine_PT."Item No.", WarehouseReceiptLine_PT."Variant Code");
            WarehouseReceiptLine_PT.Validate(WarehouseReceiptLine_PT."BET FN Colour", ItemVariant_LT."BET FN Colour");
            WarehouseReceiptLine_PT.Validate(WarehouseReceiptLine_PT."BET FN Size Run", ItemVariant_LT."BET FN Size Run");
            WarehouseReceiptLine_PT.Validate(WarehouseReceiptLine_PT."BET FN Size", ItemVariant_LT."BET FN Size");
        end else begin
            WarehouseReceiptLine_PT.Validate(WarehouseReceiptLine_PT."BET FN Colour", '');
            WarehouseReceiptLine_PT.Validate(WarehouseReceiptLine_PT."BET FN Size Run", '');
            WarehouseReceiptLine_PT.Validate(WarehouseReceiptLine_PT."BET FN Size", '');
        end;

    end;

    /// <summary>
    /// OnBeforeValidateItemNo_FN.
    /// </summary>
    /// <param name="WarehouseReceiptLine_PT">VAR Record "Warehouse Receipt Line".</param>
    /// <param name="xWarehouseReceiptLine_PT">VAR Record "Warehouse Receipt Line".</param>
    /// <param name="CurrFieldNo_P">Integer.</param>
    procedure OnBeforeValidateItemNo_FN(var WarehouseReceiptLine_PT: Record "Warehouse Receipt Line"; var xWarehouseReceiptLine_PT: Record "Warehouse Receipt Line"; CurrFieldNo_P: Integer)
    var
        Item_LT: Record Item;
        WhseRcptHeader_LT: Record "Warehouse Receipt Header";
    begin
        // beterna KWE 27.08.2019
        // Übernommen aus TAB7317 "Warehouse Receipt Line" Item No. - OnValidate().
        if (CurrFieldNo_P = WarehouseReceiptLine_PT.FieldNo(WarehouseReceiptLine_PT."Item No.")) and (WarehouseReceiptLine_PT."Item No." <> xWarehouseReceiptLine_PT."Item No.") then
            WarehouseReceiptLine_PT.TestField(WarehouseReceiptLine_PT."Source No.", '');

        if Item_LT.Get(WarehouseReceiptLine_PT."Item No.") then begin
            WarehouseReceiptLine_PT."BET FN Vendor No" := Item_LT."Vendor No.";
#pragma warning disable AL0432
            WarehouseReceiptLine_PT."BET FN Vendor Item No" := CopyStr(Item_LT."Vendor Item No.", 1, 35);
#pragma warning restore AL0432
            WarehouseReceiptLine_PT."BET FN Vendor Item No 50" := Item_LT."Vendor Item No.";
            WarehouseReceiptLine_PT.Description := Item_LT.Description;

            WhseRcptHeader_LT.Get(WarehouseReceiptLine_PT."No.");
            WarehouseReceiptLine_PT."BET FN Vendor No" := WhseRcptHeader_LT."BET FN Vendor No";
            WarehouseReceiptLine_PT."Location Code" := WhseRcptHeader_LT."Location Code";

            if (CurrFieldNo_P = WarehouseReceiptLine_PT.FieldNo(WarehouseReceiptLine_PT."Item No."))
#pragma warning disable AL0432
              or (CurrFieldNo_P = WarehouseReceiptLine_PT.FieldNo(WarehouseReceiptLine_PT."BET FN Vendor Item No"))
#pragma warning restore AL0432
              or (CurrFieldNo_P = WarehouseReceiptLine_PT.FieldNo(WarehouseReceiptLine_PT."BET FN Vendor Item No 50"))
            then
                GetSingleFashionAttributes_FN(WarehouseReceiptLine_PT);

            WarehouseReceiptLine_PT."BET FN Item No 2" := Item_LT."No. 2";
        end;

    end;

    /// <summary>
    /// OnBeforeValidateQtytoReceive_FN.
    /// </summary>
    /// <param name="WarehouseReceiptLine_PT">VAR Record "Warehouse Receipt Line".</param>
    /// <param name="xWarehouseReceiptLine_PT">VAR Record "Warehouse Receipt Line".</param>
    /// <param name="CurrFieldNo_P">Integer.</param>
    procedure OnBeforeValidateQtytoReceive_FN(var WarehouseReceiptLine_PT: Record "Warehouse Receipt Line"; var xWarehouseReceiptLine_PT: Record "Warehouse Receipt Line"; CurrFieldNo_P: Integer)
    var
        WarehouseReceiptHeader_LT: Record "Warehouse Receipt Header";
        ConfirmManagement: Codeunit "Confirm Management";
        BETFNFeatureKeyMgt: Codeunit "BET FN Feature Key Mgt";
        IsHandled: Boolean;
        IncreaseOrderQuantityQst: Label 'Increase Order Quantity from %1 up to %2 ?', Comment = '%1 %2';
    begin
        // beterna KWE 27.08.2019
        // Übernommen aus TAB7317 "Warehouse Receipt Line" Qty. to Receive - OnValidate().

        CheckQuantities_FN(WarehouseReceiptLine_PT);

        case WarehouseReceiptLine_PT."Source Type" of
            Database::"Purchase Line":
                begin
                    if not BETFNFeatureKeyMgt.IsCronusOverReceiptHandlingEnabled() then
                        WarehouseReceiptLine_PT."BET FN Change Outstanding Qty" := false;

                    if WarehouseReceiptLine_PT."Qty. to Receive" > WarehouseReceiptLine_PT."Qty. Outstanding" then
                        if BETFNFeatureKeyMgt.IsCronusOverReceiptHandlingEnabled() then begin
                            WarehouseReceiptHeader_LT.Get(WarehouseReceiptLine_PT."No.");
                            if (not WarehouseReceiptHeader_LT."BET FN Allowance Overship") and (CurrFieldNo_P = WarehouseReceiptLine_PT.FieldNo(WarehouseReceiptLine_PT."Qty. to Receive")) then
                                if ConfirmManagement.GetResponse(StrSubstNo(IncreaseOrderQuantityQst, WarehouseReceiptLine_PT."Qty. Outstanding", WarehouseReceiptLine_PT."Qty. to Receive"), false) then begin
                                    // beterna CLI 09.08.19...
                                    // OverShipAllowed_G :=true;
                                    WarehouseReceiptHeader_LT."BET FN Allowance Overship" := true;
                                    WarehouseReceiptHeader_LT.Modify();
                                end else
                                    Error('');  // this is necessary here since no error here would result in an endless loop
                        end else begin
                            // beterna CLI 09.08.19...
                            // if (not OverShipAllowed_G) and (CurrFieldNo = FieldNo("Qty. to Receive")) then
                            WarehouseReceiptHeader_LT.Get(WarehouseReceiptLine_PT."No.");
                            if (not WarehouseReceiptHeader_LT."BET FN Allowance Overship") and (CurrFieldNo_P = WarehouseReceiptLine_PT.FieldNo(WarehouseReceiptLine_PT."Qty. to Receive")) then begin
                                OnBeforeConfirmIncreaseOrderQty(WarehouseReceiptLine_PT, xWarehouseReceiptLine_PT, WarehouseReceiptHeader_LT, CurrFieldNo_P, IsHandled);
                                if IsHandled then
                                    exit;
                                if ConfirmManagement.GetResponse(StrSubstNo(IncreaseOrderQuantityQst, WarehouseReceiptLine_PT."Qty. Outstanding", WarehouseReceiptLine_PT."Qty. to Receive"), false) then
                                    // beterna CLI 09.08.19...
                                    // OverShipAllowed_G :=true;
                                    WarehouseReceiptHeader_LT."BET FN Allowance Overship" := true;

                                WarehouseReceiptHeader_LT.Modify();
                            end;
                            // ...beterna CLI 09.08.19
                            // beterna CLI 09.08.19...
                            // if OverShipAllowed_G then begin

                            if WarehouseReceiptHeader_LT."BET FN Allowance Overship" then begin
                                // ...beterna CLI 09.08.19

                                IsHandled := false;
                                OnBeforeOvershipPurchaseOrderLine(WarehouseReceiptLine_PT, xWarehouseReceiptLine_PT, CurrFieldNo_P, IsHandled);

                                if not IsHandled then begin
                                    WarehouseReceiptLine_PT.Quantity := WarehouseReceiptLine_PT."Qty. to Receive" + WarehouseReceiptLine_PT."Qty. Received";
                                    WarehouseReceiptLine_PT."Qty. Outstanding" := WarehouseReceiptLine_PT.Quantity - WarehouseReceiptLine_PT."Qty. Received";
                                    WarehouseReceiptLine_PT."Qty. (Base)" := CalcBaseQty(WarehouseReceiptLine_PT, WarehouseReceiptLine_PT.Quantity);
                                    WarehouseReceiptLine_PT."Qty. Outstanding (Base)" := CalcBaseQty(WarehouseReceiptLine_PT, WarehouseReceiptLine_PT."Qty. Outstanding");
                                    ChangeOutstandQty_FN(WarehouseReceiptLine_PT);
                                    WarehouseReceiptLine_PT."BET FN Change Outstanding Qty" := true;
                                end;
                            end;
                        end;
                end;

            Database::"BET FN Advice Line":
                if WarehouseReceiptLine_PT."Qty. to Receive" > WarehouseReceiptLine_PT."Qty. Outstanding" then begin
                    WarehouseReceiptLine_PT.Quantity := WarehouseReceiptLine_PT."Qty. to Receive" + WarehouseReceiptLine_PT."Qty. Received";
                    WarehouseReceiptLine_PT."Qty. Outstanding" := WarehouseReceiptLine_PT.Quantity - WarehouseReceiptLine_PT."Qty. Received";
                    WarehouseReceiptLine_PT."Qty. (Base)" := CalcBaseQty(WarehouseReceiptLine_PT, WarehouseReceiptLine_PT.Quantity);
                    WarehouseReceiptLine_PT."Qty. Outstanding (Base)" := CalcBaseQty(WarehouseReceiptLine_PT, WarehouseReceiptLine_PT."Qty. Outstanding");
                end;
        end;
    end;

    /// <summary>
    /// OnAfterValidateQtytoReceive_FN.
    /// </summary>
    /// <param name="WarehouseReceiptLine_PT">VAR Record "Warehouse Receipt Line".</param>
    /// <param name="xWarehouseReceiptLine_PT">VAR Record "Warehouse Receipt Line".</param>
    /// <param name="CurrFieldNo_P">Integer.</param>
    procedure OnAfterValidateQtytoReceive_FN(var WarehouseReceiptLine_PT: Record "Warehouse Receipt Line"; var xWarehouseReceiptLine_PT: Record "Warehouse Receipt Line"; CurrFieldNo_P: Integer)
    begin
        // beterna KWE 27.08.2019
        // Übernommen aus TAB7317 "Warehouse Receipt Line" Qty. to Receive - OnValidate().

        UpdateAmount_FN(WarehouseReceiptLine_PT);
    end;

    /// <summary>
    /// CalcBaseQty.
    /// </summary>
    /// <param name="WarehouseReceiptLine_LT">VAR Record "Warehouse Receipt Line".</param>
    /// <param name="Qty_P">Decimal.</param>
    /// <returns>Return value of type Decimal.</returns>
    procedure CalcBaseQty(var WarehouseReceiptLine_LT: Record "Warehouse Receipt Line"; Qty_P: Decimal): Decimal
    var
        UOMMgt_LC: Codeunit "Unit of Measure Management";
    begin
        // beterna KWE 27.08.2019
        // Übernommen aus TAB7317 "Warehouse Receipt Line" CalcBaseQty().

        WarehouseReceiptLine_LT.TestField(WarehouseReceiptLine_LT."Qty. per Unit of Measure");
        exit(Round(Qty_P * WarehouseReceiptLine_LT."Qty. per Unit of Measure", UOMMgt_LC.QtyRndPrecision()));
    end;

    /// <summary>
    /// GetVariant_FN.
    /// </summary>
    /// <param name="WhsReceiptLine_PT">VAR Record "Warehouse Receipt Line".</param>
    procedure GetVariant_FN(var WhsReceiptLine_PT: Record "Warehouse Receipt Line")
    var
        Variant_LT: Record "Item Variant";
    begin
        // beterna CLI 30.07.19 aus TAB7317 "Warehouse Receipt Line"
        Variant_LT.Reset();
        if (WhsReceiptLine_PT."BET FN Colour" = '') or (WhsReceiptLine_PT."BET FN Size Run" = '') or (WhsReceiptLine_PT."BET FN Size" = '') then begin
            if WhsReceiptLine_PT."Variant Code" <> '' then
                WhsReceiptLine_PT."Variant Code" := '';
        end else
            if WhsReceiptLine_PT."Variant Code" <> '' then begin
                Variant_LT.Get(WhsReceiptLine_PT."Item No.", WhsReceiptLine_PT."Variant Code");
                WhsReceiptLine_PT.TestField("BET FN Colour", Variant_LT."BET FN Colour");
                WhsReceiptLine_PT.TestField("BET FN Size Run", Variant_LT."BET FN Size Run");
                WhsReceiptLine_PT.TestField("BET FN Size", Variant_LT."BET FN Size");
            end else begin
                Variant_LT.SetRange("Item No.", WhsReceiptLine_PT."Item No.");
                Variant_LT.SetRange("BET FN Colour", WhsReceiptLine_PT."BET FN Colour");
                Variant_LT.SetRange("BET FN Size Run", WhsReceiptLine_PT."BET FN Size Run");
                Variant_LT.SetRange("BET FN Size", WhsReceiptLine_PT."BET FN Size");
                Variant_LT.FindFirst();
                WhsReceiptLine_PT."Variant Code" := Variant_LT.Code;
            end;
    end;

    [Obsolete('Replaced by Crouns Over-Receipt module', '24.0')]
    procedure ChangeOutstandQty_FN(WarehouseReceiptLine_PT: Record "Warehouse Receipt Line")
    var
        PurchHeader_LT: Record "Purchase Header";
        PurchLine_LT: Record "Purchase Line";
        PurchaseLineFlags_LC: Codeunit "BET FN Purchase Line Flags";
        ReleasePurchDocument_LC: Codeunit "Release Purchase Document";
        IsHandled: Boolean;
        IsToRelease_L: Boolean;
    begin
        IsHandled := false;
        OnBeforeChangeOutstandQty_FN(WarehouseReceiptLine_PT, IsHandled);

        if IsHandled then
            exit;

        // beterna CLI 30.07.19 aus TAB7317 "Warehouse Receipt Line"
        if (WarehouseReceiptLine_PT."Source Type" = 39) and (WarehouseReceiptLine_PT."Source Subtype" = 1) then begin
            Clear(PurchLine_LT);

            Clear(IsToRelease_L);

            PurchLine_LT.Get(WarehouseReceiptLine_PT."Source Subtype", WarehouseReceiptLine_PT."Source No.", WarehouseReceiptLine_PT."Source Line No.");
            PurchHeader_LT.Get(PurchLine_LT."Document Type", PurchLine_LT."Document No.");

            if (WarehouseReceiptLine_PT."Qty. to Receive" > PurchLine_LT."Outstanding Quantity") and
              (PurchHeader_LT.Status = PurchHeader_LT.Status::Released)
            then begin
                ReleasePurchDocument_LC.Reopen(PurchHeader_LT);
                IsToRelease_L := true;
            end;

            PurchLine_LT.Get(WarehouseReceiptLine_PT."Source Subtype", WarehouseReceiptLine_PT."Source No.", WarehouseReceiptLine_PT."Source Line No.");
            // beterna CLI 08.08.19...
            // PurchLine_LT.NonPriceActualization_FN(true);
            // PurchLine_LT.WareHouseAllowOvership_FN(true);
            // PurchLine_LT.WareHouseAllowChangeQty_FN(true);
            // PurchHeader_LT."No Price Actualization" := true;
            // PurchHeader_LT."Whse. Allow Overship" := true;
            // PurchHeader_LT."Whse. Allow Change Qty." := true;
            // PurchHeader_LT.Modify();
            PurchaseLineFlags_LC.SetFashNoPriceActualizing(true);
            PurchaseLineFlags_LC.SetWhseAllowOvership(true);
            PurchaseLineFlags_LC.SetFashionWHAllowChangeQty(true);
            // ...beterna CLI 08.08.19

            PurchLine_LT.Validate(PurchLine_LT."Qty. to Receive", WarehouseReceiptLine_PT."Qty. to Receive");

            PurchLine_LT.UpdateUnitCost();
            PurchLine_LT.UpdateAmounts();

            PurchLine_LT.Modify();

            // Reset flags
            PurchaseLineFlags_LC.SetFashNoPriceActualizing(false);
            PurchaseLineFlags_LC.SetWhseAllowOvership(false);
            PurchaseLineFlags_LC.SetFashionWHAllowChangeQty(false);

            if IsToRelease_L then
                ReleasePurchDocument_LC.Run(PurchHeader_LT);

            Clear(PurchLine_LT);
        end;
    end;

    /// <summary>
    /// FillWhseRcptLineFields_FN.
    /// </summary>
    /// <param name="WhseRcptLine_PT">VAR Record "Warehouse Receipt Line".</param>
    /// <param name="PurchLine_PT">Record "Purchase Line".</param>
    procedure FillWhseRcptLineFields_FN(var WhseRcptLine_PT: Record "Warehouse Receipt Line"; PurchLine_PT: Record "Purchase Line")
    var
        SizesAss_LT: Record "BET FN Sizes Assigned";
    begin
        // beterna CLI 30.07.19 aus TAB7317 "Warehouse Receipt Line"
        WhseRcptLine_PT."BET FN Direct Unit Cost" := PurchLine_PT."Direct Unit Cost";
        WhseRcptLine_PT."BET FN Line Discount Pctg" := PurchLine_PT."Line Discount %";

        if PurchLine_PT.Quantity <> 0 then begin
            // beterna GVO 11.04.19...
            WhseRcptLine_PT."BET FN Amount" := Round(PurchLine_PT.Amount / PurchLine_PT.Quantity * WhseRcptLine_PT."Qty. Outstanding");
            WhseRcptLine_PT."BET FN Amount LCY" := Round(PurchLine_PT."BET FN Amount LCY" / PurchLine_PT.Quantity * WhseRcptLine_PT."Qty. Outstanding");
            WhseRcptLine_PT."BET FN Amount Quantity To Rc" := Round(PurchLine_PT.Amount / PurchLine_PT.Quantity * WhseRcptLine_PT."Qty. to Receive");
            WhseRcptLine_PT."BET FN Amount LCY Qty To Rc" := Round(PurchLine_PT."BET FN Amount LCY" / PurchLine_PT.Quantity * WhseRcptLine_PT."Qty. to Receive");
            //statt:
            //  WhseRcptLine_PT.Amount := Round(PurchLine_PT.Amount / PurchLine_PT.Quantity) * WhseRcptLine_PT."Qty. Outstanding";
            //  WhseRcptLine_PT."Amount (LCY)" := Round(PurchLine_PT."Amount (LCY)" / PurchLine_PT.Quantity) *
            //                                    WhseRcptLine_PT."Qty. Outstanding";
            //
            //  WhseRcptLine_PT."Amount Qty. to Receive" := Round(PurchLine_PT.Amount / PurchLine_PT.Quantity) *
            //                                              WhseRcptLine_PT."Qty. to Receive";
            //  WhseRcptLine_PT."Amount (LCY) Qty. to Receive" := Round(PurchLine_PT."Amount (LCY)" / PurchLine_PT.Quantity) *
            //                                                   WhseRcptLine_PT."Qty. to Receive";
            // ...beterna GVO 11.04.19
        end;

        WhseRcptLine_PT."BET FN Currency Code" := PurchLine_PT."Currency Code";

        WhseRcptLine_PT."BET FN Order No" := PurchLine_PT."Document No.";
        WhseRcptLine_PT."BET FN Order Line No" := PurchLine_PT."Line No.";

        // BEDAV LT 11.08.15...
        if WhseRcptLine_PT."BET FN Size" <> '' then begin
            SizesAss_LT.Reset();
            SizesAss_LT.Get(WhseRcptLine_PT."BET FN Size Run", WhseRcptLine_PT."BET FN Size");
            WhseRcptLine_PT."BET FN Size Sequence" := SizesAss_LT.Sequence;
        end;
        // ...BEDAV LT 11.08.15
    end;

    /// <summary>
    /// UpdateAmount_FN.
    /// </summary>
    /// <param name="WhsRecLine_PT">VAR Record "Warehouse Receipt Line".</param>
    procedure UpdateAmount_FN(var WhsRecLine_PT: Record "Warehouse Receipt Line")
    var
        AdviceLine_LT: Record "BET FN Advice Line";
        CurrExchangeRate_LT: Record "Currency Exchange Rate";
        PurchHeader_LT: Record "Purchase Header";
        DocNo_L: Code[20];
        TmpBuffer_L: Decimal;
    begin
        // beterna CLI 30.07.19 aus TAB7317 "Warehouse Receipt Line"
        if WhsRecLine_PT."BET FN Direct Unit Cost" <> 0 then begin
            TmpBuffer_L := WhsRecLine_PT."BET FN Direct Unit Cost"
                           - Round(WhsRecLine_PT."BET FN Line Discount Pctg" * WhsRecLine_PT."BET FN Direct Unit Cost" / 100);
            WhsRecLine_PT."BET FN Amount" := TmpBuffer_L * WhsRecLine_PT."Qty. Outstanding";
            WhsRecLine_PT."BET FN Amount Quantity To Rc" := TmpBuffer_L * WhsRecLine_PT."Qty. to Receive";

            if WhsRecLine_PT."BET FN Currency Code" <> '' then begin
                case WhsRecLine_PT."Source Type" of
                    Database::"Purchase Line":
                        DocNo_L := WhsRecLine_PT."Source No.";
                    Database::"BET FN Advice Line":
                        begin
                            AdviceLine_LT.Get(WhsRecLine_PT."Source No.", WhsRecLine_PT."Source Line No.");
                            DocNo_L := AdviceLine_LT."Source No.";
                        end;
                end;
                PurchHeader_LT.Get(PurchHeader_LT."Document Type"::Order, DocNo_L);

                WhsRecLine_PT."BET FN Amount LCY" := CurrExchangeRate_LT.ExchangeAmtFCYToLCY(WorkDate(),
                                                                                        WhsRecLine_PT."BET FN Currency Code",
                                                                                        WhsRecLine_PT."BET FN Amount",
                                                                                        PurchHeader_LT."Currency Factor");

                WhsRecLine_PT."BET FN Amount LCY Qty To Rc" := CurrExchangeRate_LT.ExchangeAmtFCYToLCY(WorkDate(),
                                                                                        WhsRecLine_PT."BET FN Currency Code",
                                                                                        WhsRecLine_PT."BET FN Amount Quantity To Rc",
                                                                                        PurchHeader_LT."Currency Factor");

            end else begin
                WhsRecLine_PT."BET FN Amount LCY" := WhsRecLine_PT."BET FN Amount";
                WhsRecLine_PT."BET FN Amount LCY Qty To Rc" := WhsRecLine_PT."BET FN Amount Quantity To Rc";
            end;
        end else begin
            WhsRecLine_PT."BET FN Amount" := 0;
            WhsRecLine_PT."BET FN Amount LCY" := 0;
            WhsRecLine_PT."BET FN Amount Quantity To Rc" := 0;
            WhsRecLine_PT."BET FN Amount LCY Qty To Rc" := 0;
        end;
    end;

    /// <summary>
    /// GetSingleFashionAttributes_FN.
    /// </summary>
    /// <param name="WhsRecLine_PT">VAR Record "Warehouse Receipt Line".</param>
    procedure GetSingleFashionAttributes_FN(var WhsRecLine_PT: Record "Warehouse Receipt Line")
    var
        ColoursAssigned_LT: Record "BET FN Colours Assigned";
        SizeRunsAssigned_LT: Record "BET FN Size Runs Assigned";
        ItemVariant_LT: Record "Item Variant";
    begin
        // beterna CLI 30.07.19 aus TAB7317 "Warehouse Receipt Line"
        if WhsRecLine_PT."Item No." = '' then
            exit;

        ItemVariant_LT.Reset();
        ItemVariant_LT.SetRange("Item No.", WhsRecLine_PT."Item No.");
        if ItemVariant_LT.FindSet() and (ItemVariant_LT.Next() = 0) then
            WhsRecLine_PT.Validate("Variant Code", ItemVariant_LT.Code)
        else begin
            ColoursAssigned_LT.Reset();
            ColoursAssigned_LT.SetRange("Item No.", WhsRecLine_PT."Item No.");
            if ColoursAssigned_LT.FindSet() and (ColoursAssigned_LT.Next() = 0) then
                WhsRecLine_PT.Validate("BET FN Colour", ColoursAssigned_LT."Colour Code");

            SizeRunsAssigned_LT.Reset();
            SizeRunsAssigned_LT.SetRange("Item No.", WhsRecLine_PT."Item No.");
            if SizeRunsAssigned_LT.FindSet() and (SizeRunsAssigned_LT.Next() = 0) then
                WhsRecLine_PT.Validate("BET FN Size Run", SizeRunsAssigned_LT."Size Run");
        end;
    end;

    /// <summary>
    /// CheckQuantities_FN.
    /// </summary>
    /// <param name="WhseReceiptLine_PT">Record "Warehouse Receipt Line".</param>
    procedure CheckQuantities_FN(WhseReceiptLine_PT: Record "Warehouse Receipt Line")
    var
        CannotBeLargerThanErr: Label '%1 cannot be larger than %2.', Comment = '%1 %2';
    begin
        // beterna CLI 30.07.19 aus TAB7317 "Warehouse Receipt Line"
        if WhseReceiptLine_PT."BET FN Quantity To Rc Part QM" > WhseReceiptLine_PT."Qty. to Receive" then
            Error(CannotBeLargerThanErr, WhseReceiptLine_PT.FieldCaption("BET FN Quantity To Rc Part QM"),
                            WhseReceiptLine_PT.FieldCaption("Qty. to Receive"));

        OnAfterCheckQuantities_FN(WhseReceiptLine_PT);
    end;

    /// <summary>
    /// ClearQtyToRecPartQM.
    /// </summary>
    /// <param name="WhseReceiptLine_PT">VAR Record "Warehouse Receipt Line".</param>
    procedure ClearQtyToRecPartQM(var WhseReceiptLine_PT: Record "Warehouse Receipt Line")
    begin
        // beterna SKe 22.04.2020
        WhseReceiptLine_PT."BET FN Quantity To Rc Part QM" := 0;
    end;

    [Obsolete('replaced by Cronus Over-Receipt module', '24.0')]
    [IntegrationEvent(false, false)]
    local procedure OnBeforeConfirmIncreaseOrderQty(var WarehouseReceiptLine_PT: Record "Warehouse Receipt Line"; xWarehouseReceiptLine_PT: Record "Warehouse Receipt Line"; var WarehouseReceiptHeader_LT: Record "Warehouse Receipt Header"; CurrFieldNo_P: Integer; var IsHandled: Boolean);
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnAfterCheckQuantities_FN(WarehouseReceiptLine: Record "Warehouse Receipt Line")
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnBeforeChangeOutstandQty_FN(WarehouseReceiptLine_PT: Record "Warehouse Receipt Line"; var IsHandled: Boolean)
    begin
    end;

    [Obsolete('replaced by Cronus Over-Receipt module', '24.0')]
    [IntegrationEvent(false, false)]
    local procedure OnBeforeOvershipPurchaseOrderLine(var WarehouseReceiptLine_PT: Record "Warehouse Receipt Line"; var xWarehouseReceiptLine_PT: Record "Warehouse Receipt Line"; CurrFieldNo_P: Integer; var IsHandled: Boolean)
    begin
    end;
}

