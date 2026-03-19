/// <summary>
/// [warehouse-receipt]
/// Modules: 
/// </summary>
codeunit 5138702 "BET FN Warehouse Rcpt Ln Funcs"
{
    Access = Public;
    Permissions = tabledata "BET FN Advice Line" = r,
                      tabledata "BET FN Colours Assigned" = r,
                      tabledata "BET FN Size Runs Assigned" = r,
                      tabledata "BET FN Sizes Assigned" = r,
                      tabledata "Currency Exchange Rate" = r,
                      tabledata "Item" = r,
                      tabledata "Item Variant" = r,
                      tabledata "Purchase Header" = rm,
                      tabledata "Purchase Line" = rm,
                      tabledata "Warehouse Receipt Header" = rm;

    /// <summary>
    /// FillFNFieldsInSalesLine2ReceiptLine.
    /// </summary>
    /// <param name="WhseReceiptLine_PT">VAR Record "Warehouse Receipt Line".</param>
    /// <param name="SalesLine_PT">Record "Sales Line".</param>
    procedure FillFNFieldsInSalesLine2ReceiptLine(var WhseReceiptLine_PT: Record "Warehouse Receipt Line"; SalesLine_PT: Record "Sales Line")
    begin
        WhseReceiptLine_PT.Validate(WhseReceiptLine_PT."Item No.", SalesLine_PT."No.");
        WhseReceiptLine_PT.Validate(WhseReceiptLine_PT."Variant Code", SalesLine_PT."Variant Code");
        WhseReceiptLine_PT."BET FN GTIN Code" := SalesLine_PT."BET FN GTIN Code";
        WhseReceiptLine_PT."BET FN Retail Consignment Type" := SalesLine_PT."BET FN Retail Consignment Type";
    end;

    /// <summary>
    /// FillFNFieldsInPurchLine2Receipt.
    /// </summary>
    /// <param name="WhseReceiptLine_PT">VAR Record "Warehouse Receipt Line".</param>
    /// <param name="PurchLine_PT">Record "Purchase Line".</param>
    procedure FillFNFieldsInPurchLine2Receipt(var WhseReceiptLine_PT: Record "Warehouse Receipt Line"; PurchLine_PT: Record "Purchase Line")
    begin
        WhseReceiptLine_PT.Validate(WhseReceiptLine_PT."Item No.", PurchLine_PT."No.");
        WhseReceiptLine_PT.Validate(WhseReceiptLine_PT."Variant Code", PurchLine_PT."Variant Code");
        WhseReceiptLine_PT."BET FN GTIN Code" := PurchLine_PT."BET FN GTIN Code";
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
        FillWhseRcptLineFields_FN(WarehouseReceiptLine_PT, PurchaseLine_PT);
    end;

    /// <summary>
    /// FillFNFieldsInTransLine2Receipt.
    /// </summary>
    /// <param name="WhseReceiptLine_PT">VAR Record "Warehouse Receipt Line".</param>
    /// <param name="TransLine_PT">Record "Transfer Line".</param>
    procedure FillFNFieldsInTransLine2Receipt(var WhseReceiptLine_PT: Record "Warehouse Receipt Line"; TransLine_PT: Record "Transfer Line")
    begin
        WhseReceiptLine_PT.Validate(WhseReceiptLine_PT."Item No.", TransLine_PT."Item No.");
        WhseReceiptLine_PT.Validate(WhseReceiptLine_PT."Variant Code", TransLine_PT."Variant Code");
        WhseReceiptLine_PT."BET FN GTIN Code" := TransLine_PT."BET FN GTIN Code";
        WhseReceiptLine_PT."BET FN Retail Consignment Type" := TransLine_PT."BET FN Retail Consignment Type";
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
        IsHandled: Boolean;
    begin
        IsHandled := false;
        OnBeforeValidateVariantCode_BETFN(WarehouseReceiptLine_PT, xWarehouseReceiptLine_PT, CurrFieldNo_P, IsHandled);
        if IsHandled then
            exit;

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
        // Übernommen aus TAB7317 "Warehouse Receipt Line" Item No. - OnValidate().
        if (CurrFieldNo_P = WarehouseReceiptLine_PT.FieldNo(WarehouseReceiptLine_PT."Item No.")) and (WarehouseReceiptLine_PT."Item No." <> xWarehouseReceiptLine_PT."Item No.") then
            WarehouseReceiptLine_PT.TestField(WarehouseReceiptLine_PT."Source No.", '');

        if Item_LT.Get(WarehouseReceiptLine_PT."Item No.") then begin
            WarehouseReceiptLine_PT."BET FN Vendor No" := Item_LT."Vendor No.";
            WarehouseReceiptLine_PT."BET FN Vendor Item No 50" := Item_LT."Vendor Item No.";
            WarehouseReceiptLine_PT.Description := Item_LT.Description;

            WhseRcptHeader_LT.Get(WarehouseReceiptLine_PT."No.");
            WarehouseReceiptLine_PT."BET FN Vendor No" := WhseRcptHeader_LT."BET FN Vendor No";
            WarehouseReceiptLine_PT."Location Code" := WhseRcptHeader_LT."Location Code";

            if (CurrFieldNo_P = WarehouseReceiptLine_PT.FieldNo(WarehouseReceiptLine_PT."Item No."))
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
        IsHandled: Boolean;
        IncreaseOrderQuantityQst: Label 'Increase Order Quantity from %1 up to %2 ?', Comment = '%1 %2';
    begin
        // Übernommen aus TAB7317 "Warehouse Receipt Line" Qty. to Receive - OnValidate().
        IsHandled := false;
        OnBeforeValidateQtytoReceive_BETFN(WarehouseReceiptLine_PT, xWarehouseReceiptLine_PT, CurrFieldNo_P, IsHandled);
        if IsHandled then
            exit;

        CheckQuantities_FN(WarehouseReceiptLine_PT);

        case WarehouseReceiptLine_PT."Source Type" of
            Database::"Purchase Line":
                begin
                    if not WarehouseReceiptHeader_LT.Get(WarehouseReceiptLine_PT."No.") then
                        exit;

                    if WarehouseReceiptLine_PT."Qty. to Receive" > WarehouseReceiptLine_PT."Qty. Outstanding" then
                        if (not WarehouseReceiptHeader_LT."BET FN Allowance Overship") and (CurrFieldNo_P = WarehouseReceiptLine_PT.FieldNo(WarehouseReceiptLine_PT."Qty. to Receive")) then
                            if ConfirmManagement.GetResponse(StrSubstNo(IncreaseOrderQuantityQst, WarehouseReceiptLine_PT."Qty. Outstanding", WarehouseReceiptLine_PT."Qty. to Receive"), false) then begin
                                // OverShipAllowed_G :=true;
                                WarehouseReceiptHeader_LT."BET FN Allowance Overship" := true;
                                WarehouseReceiptHeader_LT.Modify();
                            end else
                                Error('');  // this is necessary here since no error here would result in an endless loop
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
        IsHandled: Boolean;
    begin
        IsHandled := false;
        OnBeforeGetVariant(WhsReceiptLine_PT, IsHandled);
        if IsHandled then
            exit;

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

        OnAfterGetVariant(WhsReceiptLine_PT);
    end;

    [Obsolete('Replaced by Crouns Over-Receipt module', '26.5')]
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
#pragma warning disable AL0432
        OnBeforeChangeOutstandQty_FN(WarehouseReceiptLine_PT, IsHandled);
#pragma warning restore AL0432

        if IsHandled then
            exit;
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
        WhseRcptLine_PT."BET FN Direct Unit Cost" := PurchLine_PT."Direct Unit Cost";
        WhseRcptLine_PT."BET FN Line Discount Pctg" := PurchLine_PT."Line Discount %";

        if PurchLine_PT.Quantity <> 0 then begin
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
        end;

        WhseRcptLine_PT."BET FN Currency Code" := PurchLine_PT."Currency Code";

        WhseRcptLine_PT."BET FN Order No" := PurchLine_PT."Document No.";
        WhseRcptLine_PT."BET FN Order Line No" := PurchLine_PT."Line No.";
        if WhseRcptLine_PT."BET FN Size" <> '' then begin
            SizesAss_LT.Reset();
            SizesAss_LT.Get(WhseRcptLine_PT."BET FN Size Run", WhseRcptLine_PT."BET FN Size");
            WhseRcptLine_PT."BET FN Size Sequence" := SizesAss_LT.Sequence;
        end;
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
        WhseReceiptLine_PT."BET FN Quantity To Rc Part QM" := 0;
    end;

    procedure UpdateColourInfo_FN(var WhsReceiptLine_PT: Record "Warehouse Receipt Line")
    var
        ColAss_LT: Record "BET FN Colours Assigned";
    begin
        if WhsReceiptLine_PT."BET FN Colour" <> '' then begin
            ColAss_LT.Reset();
            ColAss_LT.Get(WhsReceiptLine_PT."Item No.", WhsReceiptLine_PT."BET FN Colour");
            WhsReceiptLine_PT."BET FN Colour Description" := ColAss_LT."Colour Description";
            WhsReceiptLine_PT."BET FN Statistic Colour Code" := ColAss_LT."Statistic Colour Code";
        end else begin
            WhsReceiptLine_PT."BET FN Colour Description" := '';
            WhsReceiptLine_PT."BET FN Statistic Colour Code" := '';
        end;
    end;

    procedure LookupVendorItemNo50_FN(var WhsReceiptLine_PT: Record "Warehouse Receipt Line")
    var
        Item_LT: Record Item;
        WhsReceiptHeader_LT: Record "Warehouse Receipt Header";
    begin
        if WhsReceiptLine_PT."BET FN Vendor Item No 50" <> '' then begin
            WhsReceiptHeader_LT.Get(WhsReceiptLine_PT."No.");
            if WhsReceiptLine_PT."BET FN Vendor No" = '' then
                WhsReceiptLine_PT."BET FN Vendor No" := WhsReceiptHeader_LT."BET FN Vendor No";
            Item_LT.SetCurrentKey("Vendor Item No.", Item_LT."Vendor No.");
            Item_LT.SetRange("Vendor Item No.", WhsReceiptLine_PT."BET FN Vendor Item No 50");
            Item_LT.SetRange("Vendor No.", WhsReceiptLine_PT."BET FN Vendor No");
            if Item_LT.Find('-') then
                if Page.RunModal(Page::"BET FN Fashion Items By Vendor", Item_LT) = Action::LookupOK then
                    WhsReceiptLine_PT.Validate("Item No.", Item_LT."No.");
        end else begin
            WhsReceiptHeader_LT.Get(WhsReceiptLine_PT."No.");
            if WhsReceiptLine_PT."BET FN Vendor No" = '' then
                WhsReceiptLine_PT."BET FN Vendor No" := WhsReceiptHeader_LT."BET FN Vendor No";
            Item_LT.SetCurrentKey("Vendor No.");
            Item_LT.SetRange("Vendor No.", WhsReceiptLine_PT."BET FN Vendor No");
            if Item_LT.Find('-') then
                if Page.RunModal(Page::"BET FN Fashion Items By Vendor", Item_LT) = Action::LookupOK then
                    WhsReceiptLine_PT.Validate("Item No.", Item_LT."No.");
        end;
    end;

    procedure ValidateVendorItemNo_FN(var WhsReceiptLine_PT: Record "Warehouse Receipt Line"; CurrFieldNo: Integer)
    var
        Item_LT: Record Item;
        WhsReceiptHeader_LT: Record "Warehouse Receipt Header";
        VendorItemNoAlreadyInUseErr: Label 'Vendor Item No. is used by %1 another Vendor.', Comment = '%1';
        VendorItemNoInvalidErr: Label 'Vendor Item No. of Item No. %1 is %2, not %3.', Comment = '%1, %2, %3';
    begin
        WhsReceiptHeader_LT.Get(WhsReceiptLine_PT."No.");


        if (WhsReceiptLine_PT."BET FN Vendor Item No 50" <> '') and (CurrFieldNo = WhsReceiptLine_PT.FieldNo("BET FN Vendor Item No 50")) then begin
            if WhsReceiptLine_PT."Item No." <> '' then begin
                Item_LT.Get(WhsReceiptLine_PT."Item No.");
                if WhsReceiptLine_PT."BET FN Vendor Item No 50" <> Item_LT."Vendor Item No." then
                    Error(VendorItemNoInvalidErr, WhsReceiptLine_PT."Item No.", Item_LT."Vendor Item No.", WhsReceiptLine_PT."BET FN Vendor Item No 50");
            end;
            if WhsReceiptLine_PT."BET FN Vendor No" = '' then
                WhsReceiptLine_PT."BET FN Vendor No" := WhsReceiptHeader_LT."BET FN Vendor No";
            Item_LT.SetCurrentKey("Vendor Item No.");
            Item_LT.SetRange("Vendor Item No.", WhsReceiptLine_PT."BET FN Vendor Item No 50");
            Item_LT.SetRange("Vendor No.", WhsReceiptLine_PT."BET FN Vendor No");
            if Item_LT.Find('-') then begin
                if Item_LT.Next() = 0 then
                    WhsReceiptLine_PT.Validate("Item No.", Item_LT."No.")
                else begin
                    Commit();
                    if Page.RunModal(Page::"BET FN Fashion Items By Vendor", Item_LT) = Action::LookupOK then
                        WhsReceiptLine_PT.Validate("Item No.", Item_LT."No.");
                end;
            end else
                if CurrFieldNo = WhsReceiptLine_PT.FieldNo("BET FN Vendor Item No 50") then begin
                    Item_LT.SetRange("Vendor No.");
                    if Item_LT.Find('-') then
                        Message(VendorItemNoAlreadyInUseErr, Item_LT.Count());
                end;
        end;
    end;

    procedure UpdateOutstandingQty_FN(var WhsReceiptLine_PT: Record "Warehouse Receipt Line"; CurrFieldNo: Integer)
    var
        BETFNFashionSetup: Record "BET FN Fashion Setup";
        PurchaseLine_LT: Record "Purchase Line";
        PurchaseLineBuffer_LT: Record "Purchase Line";
        PurchaseLineFlags_LC: Codeunit "BET FN Purchase Line Flags";
        ConfirmManagement: Codeunit "Confirm Management";
        BETFNFeatureKeyMig: Codeunit "BET FN Feature Key Mig";
        BETFNHelpersSetup: Codeunit "BET FN Helpers - Setup";
        SetOutstandingQtyToZeroQst: Label 'Do You really want to set the outstanding quantity to "0"?';
    begin
        if WhsReceiptLine_PT."BET FN Change Outstanding Qty" then
            if WhsReceiptLine_PT."Qty. to Receive" + WhsReceiptLine_PT."Qty. Received" < WhsReceiptLine_PT.Quantity then begin
                if CurrFieldNo <> 0 then
                    if not ConfirmManagement.GetResponse(SetOutstandingQtyToZeroQst, false) then
                        Error('');

                BETFNHelpersSetup.GetFashionSetup(BETFNFashionSetup);
                BETFNFashionSetup.TestField("Under-Rec. Cancel Reason Code");

                WhsReceiptLine_PT.Validate(Quantity, WhsReceiptLine_PT."Qty. to Receive" + WhsReceiptLine_PT."Qty. Received");

                PurchaseLine_LT.ReadIsolation := PurchaseLine_LT.ReadIsolation::UpdLock;

                if (WhsReceiptLine_PT."Source Type" = Database::"Purchase Line") and PurchaseLine_LT.Get(WhsReceiptLine_PT."Source Subtype", WhsReceiptLine_PT."Source No.", WhsReceiptLine_PT."Source Line No.") then
                    if Abs(WhsReceiptLine_PT.Quantity) < Abs(PurchaseLine_LT.Quantity) then begin
                        // Restmenge stornieren
                        PurchaseLine_LT.SuspendStatusCheck(true); // replaces SetCallFromWhsReceipt_FN
                        PurchaseLineFlags_LC.SetFashionWHAllowChangeQty(true);

                        PurchaseLine_LT."BET FN Cancel Reason Code" := BETFNFashionSetup."Under-Rec. Cancel Reason Code";
                        if not BETFNFeatureKeyMig.IsCancelEntryEnabled() then
                            PurchaseLine_LT.Validate("BET FN Canceled Quantity", PurchaseLine_LT."BET FN Canceled Quantity" + Abs(PurchaseLine_LT.Quantity) - Abs(WhsReceiptLine_PT.Quantity))
                        else
                            PurchaseLine_LT.Validate("BET FN Qty. to Cancel", Abs(PurchaseLine_LT.Quantity) - Abs(WhsReceiptLine_PT.Quantity));

                        PurchaseLineBuffer_LT := PurchaseLine_LT;
                        PurchaseLine_LT.Validate(Quantity, WhsReceiptLine_PT.Quantity);
                        PurchaseLine_LT.Validate("Direct Unit Cost", PurchaseLineBuffer_LT."Direct Unit Cost");
                        PurchaseLine_LT.Validate("Line Discount %", PurchaseLineBuffer_LT."Line Discount %");
                        PurchaseLine_LT.Modify();

                        PurchaseLineFlags_LC.SetFashionWHAllowChangeQty(false);
                    end;
            end;
    end;

    procedure LookupItemNo2_FN(var WhsReceiptLine_PT: Record "Warehouse Receipt Line")
    var
        Item_LT: Record Item;
    begin
        Item_LT.Reset();
        Item_LT.Get(WhsReceiptLine_PT."Item No.");
        if Page.RunModal(0, Item_LT) = Action::LookupOK then;
    end;

    procedure ValidateItemNo2_FN(var WhsReceiptLine_PT: Record "Warehouse Receipt Line"; CurrFieldNo: Integer)
    var
        Item_LT: Record Item;
        NoIsNotUniqueErr: Label 'No. 2 is not unique.';
    begin
        if WhsReceiptLine_PT."BET FN Item No 2" <> '' then begin
            Item_LT.Reset();
            Item_LT.SetCurrentKey("No. 2");
            Item_LT.SetRange("No. 2", WhsReceiptLine_PT."BET FN Item No 2");
            if Item_LT.Find('-') and (Item_LT.Next() = 0) then begin
                WhsReceiptLine_PT.Validate("Item No.", Item_LT."No.");
                if CurrFieldNo = WhsReceiptLine_PT.FieldNo("BET FN Item No 2") then
                    GetSingleFashionAttributes_FN(WhsReceiptLine_PT);
            end else
                Error(NoIsNotUniqueErr);
        end;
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

    [Obsolete('Replaced by Crouns Over-Receipt module', '26.5')]
    [IntegrationEvent(false, false)]
    local procedure OnBeforeChangeOutstandQty_FN(WarehouseReceiptLine_PT: Record "Warehouse Receipt Line"; var IsHandled: Boolean)
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnBeforeValidateVariantCode_BETFN(var WarehouseReceiptLine: Record "Warehouse Receipt Line"; var xWarehouseReceiptLine: Record "Warehouse Receipt Line"; CurrFieldNo: Integer; var IsHandled: Boolean)
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnBeforeValidateQtytoReceive_BETFN(var WarehouseReceiptLine: Record "Warehouse Receipt Line"; var xWarehouseReceiptLine: Record "Warehouse Receipt Line"; CurrFieldNo: Integer; var IsHandled: Boolean)
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnBeforeGetVariant(var WhsReceiptLine: Record "Warehouse Receipt Line"; var IsHandled: Boolean)
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnAfterGetVariant(var WhsReceiptLine: Record "Warehouse Receipt Line")
    begin
    end;
}

