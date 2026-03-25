/// <summary>
/// [cronus-object-functions]
/// Modules: 
/// </summary>
codeunit 5079401 "BET FN Sales Line Functions"
{
    Access = Public;
    Permissions = tabledata "BET FN Cancel Reason" = r,
                              tabledata "BET FN Colours Assigned" = r,
                              tabledata "BET FN Document Commission Ln" = rm,
                              tabledata "BET FN Fashion Setup" = r,
                              tabledata "BET FN Lot Detail Line" = r,
                              tabledata "BET FN Lot Header" = r,
                              tabledata "BET FN Order Type" = r,
#pragma warning disable AL0432
                              tabledata "BET FN Sales Line Matrix" = r,
#pragma warning restore AL0432
                              tabledata "BET FN Season Colour" = r,
                              tabledata "BET FN Size Runs Assigned" = r,
                              tabledata "BET FN Sizes Assigned" = r,
                              tabledata "Currency" = r,
                              tabledata "Currency Exchange Rate" = r,
                              tabledata "General Ledger Setup" = r,
                              tabledata "Item" = r,
                              tabledata "Item Reference" = r,
                              tabledata "Item Variant" = r,
                              tabledata "Return Reason" = r,
                              tabledata "Return Receipt Line" = rm,
                              tabledata "Sales Header" = r,
                              tabledata "Sales Invoice Header" = r,
                              tabledata "Sales Invoice Line" = r,
                              tabledata "Sales Line" = rmi,
                              tabledata "Sales Shipment Line" = rm,
                              tabledata "Warehouse Shipment Line" = rmd;

    /// <summary>
    /// AssignHeaderValues_FN.
    /// </summary>
    /// <param name="SalesLine">VAR Record "Sales Line".</param>
    /// <param name="SalesHeader">Record "Sales Header".</param>
    procedure AssignHeaderValues_FN(var SalesLine: Record "Sales Line"; SalesHeader: Record "Sales Header")
    begin
        // Copy FN fields from header to line
        SalesLine."BET FN Order Date" := SalesHeader."Order Date";
        SalesLine."BET FN Order Season" := SalesHeader."BET FN Order Season";
        SalesLine."BET FN Agent No" := SalesHeader."BET FN Agent No";
        SalesLine."BET FN Option Order" := SalesHeader."BET FN Option Order";
        SalesLine."BET FN Option Order End Date" := SalesHeader."BET FN Option Order End Date";
        SalesLine."BET FN Customer Type" := SalesHeader."BET FN Customer Type";
        SalesLine."BET FN Business Type" := SalesHeader."BET FN Business Type";
        SalesLine."BET FN Order Type Variable" := SalesHeader."BET FN Order Type Variable";
        SalesLine."BET FN Status" := SalesHeader.Status;
        SalesLine."BET FN Priority" := SalesHeader."BET FN Priority";
        SalesLine."BET FN Ship To Code" := SalesHeader."Ship-to Code";
        SalesLine."BET FN Ship To Cntry Rgn Code" := SalesHeader."Ship-to Country/Region Code";

        // [distribution]
        SalesLine."BET FN Block Order" := SalesHeader."BET FN Block Order";

        SalesLine."BET FN Due Date" := SalesHeader."Due Date";
    end;

    /// <summary>
    /// CalcSumQtiesCanceled_FN.
    /// </summary>
    /// <param name="SalesHeader">Record "Sales Header".</param>
    /// <param name="Quantity">VAR Decimal.</param>
    /// <param name="Amount">VAR Decimal.</param>
    procedure CalcSumQtiesCanceled_FN(SalesHeader: Record "Sales Header"; var Quantity: Decimal; var Amount: Decimal)
    var
        SalesLine: Record "Sales Line";
        BETFNFeatureKeyMgt: Codeunit "BET FN Feature Key Mig";
    begin
        SalesLine.Reset();
        SalesLine.SetCurrentKey("Document No.", "Line No.", "Document Type");
        SalesLine.SetRange("Document Type", SalesHeader."Document Type");
        SalesLine.SetRange("Document No.", SalesHeader."No.");
        SalesLine.SetRange("BET FN Canceled", true);
        if SalesLine.Find('-') then
            repeat
                if not BETFNFeatureKeyMgt.IsCancelEntryEnabled() then begin
                    Quantity := Quantity + SalesLine."BET FN Canceled Quantity";
                    Amount := Amount + (SalesLine."Unit Price" * SalesLine."BET FN Canceled Quantity");
                end else begin
                    Quantity := Quantity + SalesLine."BET FN Quantity Canceled";
                    Amount := Amount + (SalesLine."Unit Price" * SalesLine."BET FN Quantity Canceled");
                end;
            until SalesLine.Next() = 0;
    end;

    /// <summary>
    /// ExplodeLot_FN.
    /// </summary>
    /// <param name="SalesLine_PT">VAR Record "Sales Line".</param>
    procedure ExplodeLot_FN(var SalesLine_PT: Record "Sales Line")
    var
        LotDetailLine_LT: Record "BET FN Lot Detail Line";
        LotHead_LT: Record "BET FN Lot Header";
        NewSalesLine_LT: Record "Sales Line";
        SalesLine_LT: Record "Sales Line";
        TempSalesLine_LTT: Record "Sales Line" temporary;
        FirstLineUpdate_L: Boolean;
        LineNo_L: Integer;
    begin
        // orig TAB37 Sales Line THK 14.04.16.
        if (SalesLine_PT."BET FN Lot Code" <> '') and (SalesLine_PT."BET FN Size" = '') then begin
            LotHead_LT.Get(SalesLine_PT."No.", SalesLine_PT."BET FN Lot Code");
            LotDetailLine_LT.Reset();
            LotDetailLine_LT.SetCurrentKey("Item No.", Colour, "Size Run", "Size Sequence", Size);
            LotDetailLine_LT.SetRange("Item No.", SalesLine_PT."No.");
            LotDetailLine_LT.SetRange("Lot Code", SalesLine_PT."BET FN Lot Code");
            if LotDetailLine_LT.FindSet() then begin
                FirstLineUpdate_L := true;
                LineNo_L := SalesLine_PT."Line No.";
                TempSalesLine_LTT := SalesLine_PT;
                repeat
                    if LotDetailLine_LT.Quantity <> 0 then
                        if FirstLineUpdate_L then begin
                            // SalesLine_LT anstatt SalesLine_PT, da werden die Zeilenbeträge nicht validiert
                            SalesLine_LT.Get(SalesLine_PT."Document Type", SalesLine_PT."Document No.", SalesLine_PT."Line No.");
                            SalesLine_LT.Validate("Variant Code", LotDetailLine_LT."Variant Code");
                            SalesLine_LT."BET FN Lot Code" := LotHead_LT."Lot Code";
                            SalesLine_LT."BET FN Lot Quantity" := 1;
                            SalesLine_LT.Validate("BET FN Lot Quantity Base", LotDetailLine_LT.Quantity);
                            SalesLine_LT.Validate(Quantity, LotDetailLine_LT.Quantity);
                            SalesLine_LT.Modify();
                            SalesLine_PT := SalesLine_LT;
                            FirstLineUpdate_L := false;
                        end else begin
                            LineNo_L += 10;
                            NewSalesLine_LT := TempSalesLine_LTT;
                            NewSalesLine_LT."Line No." := LineNo_L;
                            NewSalesLine_LT.Validate("Variant Code", LotDetailLine_LT."Variant Code");
                            NewSalesLine_LT."BET FN Lot Code" := LotHead_LT."Lot Code";
                            NewSalesLine_LT."BET FN Lot Quantity" := 1;
                            NewSalesLine_LT.Validate("BET FN Lot Quantity Base", LotDetailLine_LT.Quantity);
                            NewSalesLine_LT.Validate(Quantity, LotDetailLine_LT.Quantity);
                            while not NewSalesLine_LT.Insert() do begin
                                LineNo_L := LineNo_L + 10;
                                NewSalesLine_LT."Line No." := LineNo_L;
                            end;
                        end;
                until LotDetailLine_LT.Next() = 0;
            end;
        end;
    end;

    /// <summary>
    /// RemoveLotCode_FN.
    /// </summary>
    /// <param name="SalesLine_PT">VAR Record "Sales Line".</param>
    procedure RemoveLotCode_FN(var SalesLine_PT: Record "Sales Line")
    var
        SalesLine_LT: Record "Sales Line";
    begin
        // Übernommen aus TAB37
        SalesLine_LT.Reset();
        SalesLine_LT.SetCurrentKey("Document Type", "Document No.");
        SalesLine_LT.SetRange("Document Type", SalesLine_PT."Document Type");
        SalesLine_LT.SetRange("Document No.", SalesLine_PT."Document No.");
        SalesLine_LT.SetRange("No.", SalesLine_PT."No.");
        SalesLine_LT.SetRange("BET FN Lot Code", SalesLine_PT."BET FN Lot Code");
        if SalesLine_LT.FindSet(true) then
            repeat
                SalesLine_LT."BET FN Lot Code" := '';
                SalesLine_LT."BET FN Lot Quantity" := 0;
                SalesLine_LT."BET FN Lot Quantity Base" := 0;
                SalesLine_LT.Modify();
            until SalesLine_LT.Next() = 0;
    end;

    /// <summary>
    /// UpdateLotQuantity_FN.
    /// </summary>
    /// <param name="SalesLine_PT">VAR Record "Sales Line".</param>
    procedure UpdateLotQuantity_FN(var SalesLine_PT: Record "Sales Line")
    var
        SalesLine_LT: Record "Sales Line";
        SalesLineSave_LT: Record "Sales Line";
    begin
        // Übernommen aus TAB37
        SalesLine_LT.Reset();
        SalesLine_LT.SetRange("Document Type", SalesLine_PT."Document Type");
        SalesLine_LT.SetRange("Document No.", SalesLine_PT."Document No.");
        SalesLine_LT.SetRange(Type, SalesLine_LT.Type::Item);
        SalesLine_LT.SetRange("No.", SalesLine_PT."No.");
        SalesLine_LT.SetRange("BET FN Lot Code", SalesLine_PT."BET FN Lot Code");
        SalesLine_LT.SetFilter("Line No.", '<>%1', SalesLine_PT."Line No.");
        if SalesLine_LT.FindSet(true) then
            repeat
                SalesLineSave_LT := SalesLine_LT;
                SalesLine_LT.Validate("BET FN Lot Quantity", SalesLine_PT."BET FN Lot Quantity");
                // Keep Conditions
                if SalesLine_LT."Unit Price" <> SalesLineSave_LT."Unit Price" then
                    SalesLine_LT.Validate("Unit Price", SalesLineSave_LT."Unit Price");
                if SalesLine_LT."Line Discount %" <> SalesLineSave_LT."Line Discount %" then
                    SalesLine_LT.Validate("Line Discount %", SalesLineSave_LT."Line Discount %");
                SalesLine_LT.Modify();
            until SalesLine_LT.Next() = 0;
    end;

    /// <summary>
    /// GetItemVariant_FN.
    /// </summary>
    /// <param name="ItemVariant_PT">VAR Record "Item Variant".</param>
    /// <param name="ItemNo_P">Code[20].</param>
    /// <param name="SizeRunCode_P">Code[10].</param>
    /// <param name="SizeCode_P">Code[10].</param>
    /// <param name="ColourCode_P">Code[35].</param>
    /// <param name="ThrowError_P">Boolean.</param>
    /// <returns>Return value of type Boolean.</returns>
    procedure GetItemVariant_FN(var ItemVariant_PT: Record "Item Variant"; ItemNo_P: Code[20]; SizeRunCode_P: Code[10]; SizeCode_P: Code[10]; ColourCode_P: Code[35]; ThrowError_P: Boolean): Boolean
    var
        MultipleVariantsErr: Label 'There are multiple variants for %1 %2, %3 %4, %5 %6, %7 %8.', Comment = '%1, %2, %3, %4, %5, %6, %7, %8';
    begin
        // Übernommen aus TAB37
        ItemVariant_PT.Reset();
        ItemVariant_PT.SetCurrentKey("Item No.", "BET FN Size Run", "BET FN Size", "BET FN Colour");
        ItemVariant_PT.SetRange("Item No.", ItemNo_P);
        ItemVariant_PT.SetRange("BET FN Size Run", SizeRunCode_P);
        ItemVariant_PT.SetRange("BET FN Size", SizeCode_P);
        ItemVariant_PT.SetRange("BET FN Colour", ColourCode_P);
        if ThrowError_P then begin
            ItemVariant_PT.FindFirst();
            if ItemVariant_PT.Next() <> 0 then
                Error(MultipleVariantsErr, ItemVariant_PT.FieldCaption("Item No."), ItemVariant_PT."Item No.",
                  ItemVariant_PT.FieldCaption("BET FN Size Run"), ItemVariant_PT."BET FN Size Run",
                  ItemVariant_PT.FieldCaption("BET FN Size"), ItemVariant_PT."BET FN Size",
                  ItemVariant_PT.FieldCaption("BET FN Colour"), ItemVariant_PT."BET FN Colour");
        end else
            if ItemVariant_PT.FindFirst() and (ItemVariant_PT.Next() = 0) then
                exit(true)
            else
                exit(false);
    end;

    /// <summary>
    /// GetEAN_FN.
    /// </summary>
    /// <param name="SalesLine_PT">VAR Record "Sales Line".</param>
    /// <returns>Return value of type Boolean.</returns>
    [Obsolete('#38558: replaced by GetGTIN. Switch to the new function immediately.', '26.3')]
    procedure GetEAN_FN(var SalesLine_PT: Record "Sales Line"): Boolean
    var
#pragma warning disable AL0432    
        EAN_LT: Record "BET FN EAN";
#pragma warning restore AL0432        
        IsHandled: Boolean;
    begin
        IsHandled := false;
#pragma warning disable AL0432        
        OnBeforeGetEANFromSalesLine(SalesLine_PT, IsHandled);
#pragma warning restore AL0432        
        if IsHandled then
            exit;
        // Übernommen aus TAB37
        if ((SalesLine_PT."BET FN Ident Nos Type Enum" <> SalesLine_PT."BET FN Ident Nos Type Enum"::Default) and (SalesLine_PT."Variant Code" = '')) or (SalesLine_PT.Type <> SalesLine_PT.Type::Item) then
            exit;
        if EAN_LT.GetEAN_FN(SalesLine_PT."No.", SalesLine_PT."Variant Code", EAN_LT) then
            SalesLine_PT."BET FN EAN Code" := EAN_LT.Code

    end;

    procedure GetGTIN(var SalesLine: Record "Sales Line"): Boolean
    var
        ItemReference: Record "Item Reference";
        IsHandled: Boolean;
    begin
        IsHandled := false;
        OnBeforeGetGTINFromSalesLine(SalesLine, IsHandled);

        if IsHandled then
            exit;

        if ((SalesLine."BET FN Ident Nos Type Enum" <> SalesLine."BET FN Ident Nos Type Enum"::Default) and (SalesLine."Variant Code" = '')) or (SalesLine.Type <> SalesLine.Type::Item) then
            exit;

        if ItemReference.BETFNGetGTIN(SalesLine."No.", SalesLine."Variant Code", ItemReference) then
            SalesLine."BET FN GTIN Code" := ItemReference."Reference No.";
    end;

    /// <summary>
    /// QtyChangeCheckWhse_FN.
    /// </summary>
    /// <param name="OrigSalesLine_PT">Record "Sales Line".</param>
    /// <param name="SalesLine_PT">Record "Sales Line".</param>
    procedure QtyChangeCheckWhse_FN(OrigSalesLine_PT: Record "Sales Line"; SalesLine_PT: Record "Sales Line")
    var
        WhseShpmtLine_LT: Record "Warehouse Shipment Line";
        DiffQty_L: Decimal;
        ModifyNotPossibleErr: Label 'Modify not possible, because there is almost a higher quantity in shipment (outstanding quantity shipment %1, outstanding quantity order %2).', Comment = '%1 %2';
    begin
        // Übernommen aus TAB37
        if OrigSalesLine_PT."Document Type" in [OrigSalesLine_PT."Document Type"::"Credit Memo", OrigSalesLine_PT."Document Type"::"Return Order"] then
            exit;

        if SalesLine_PT.Quantity < 0 then
            exit;

        DiffQty_L := OrigSalesLine_PT.Quantity - SalesLine_PT.Quantity;

        if DiffQty_L <= 0 then
            exit;

        WhseShpmtLine_LT.Reset();
        WhseShpmtLine_LT.SetCurrentKey("Source Type", "Source Subtype", "Source No.", "Source Line No.");
        WhseShpmtLine_LT.SetRange("Source Type", 37);
        WhseShpmtLine_LT.SetRange("Source Subtype", SalesLine_PT."Document Type");
        WhseShpmtLine_LT.SetRange("Source No.", SalesLine_PT."Document No.");
        WhseShpmtLine_LT.SetRange("Source Line No.", SalesLine_PT."Line No.");
        WhseShpmtLine_LT.CalcSums("Qty. Outstanding");

        if WhseShpmtLine_LT."Qty. Outstanding" > SalesLine_PT."Outstanding Quantity" then
            // Mengen im WA nicht automatisch reduzieren!
            Error(ModifyNotPossibleErr, WhseShpmtLine_LT."Qty. Outstanding", SalesLine_PT."Outstanding Quantity");

        // DiffQty_L := WhseShpmtLine_LT."Qty. Outstanding" - SalesLine_PT."Outstanding Quantity";

        // if WhseShpmtLine_LT.FindSet(true) then
        //     repeat
        //         WhseShpmtLine_LT.CalcFields("Pick Qty.");
        //         DecimalBuffer_L := WhseShpmtLine_LT."Qty. Outstanding" - WhseShpmtLine_LT."Pick Qty.";
        //         if DiffQty_L > DecimalBuffer_L then begin

        //             if WhseShpmtLine_LT.Quantity - DecimalBuffer_L <> 0 then
        //                 WhseShpmtLine_LT.Validate(Quantity, WhseShpmtLine_LT.Quantity - DecimalBuffer_L)
        //             else
        //                 WhseShpmtLine_LT."Qty. Outstanding" := 0;

        //             DiffQty_L := DiffQty_L - DecimalBuffer_L;
        //         end else begin

        //             if WhseShpmtLine_LT.Quantity - DiffQty_L <> 0 then
        //                 WhseShpmtLine_LT.Validate(Quantity, WhseShpmtLine_LT.Quantity - DiffQty_L)
        //             else
        //                 WhseShpmtLine_LT."Qty. Outstanding" := 0;

        //             DiffQty_L := 0;
        //         end;
        //         if WhseShpmtLine_LT."Qty. Outstanding" = 0 then
        //             WhseShpmtLine_LT.Delete(true)
        //         else
        //             WhseShpmtLine_LT.Modify();
        //     until (WhseShpmtLine_LT.Next() = 0) or (DiffQty_L = 0);
        //     if DiffQty_L > 0 then
        //         Error(QualityCouldNotBeReducedErr);
    end;

    /// <summary>
    /// FindLastInvoicePrice_FN.
    /// </summary>
    /// <param name="SalesLine_PT">VAR Record "Sales Line".</param>
    /// <returns>Return value of type Boolean.</returns>
    procedure FindLastInvoicePrice_FN(var SalesLine_PT: Record "Sales Line"): Boolean
    var
        SalesHeader_LT: Record "Sales Header";
        SalesInvoiceHeader_LT: Record "Sales Invoice Header";
        SalesInvoiceLine_LT: Record "Sales Invoice Line";
        IsHandled, Result : Boolean;
    begin
        Clear(IsHandled);
        OnBeforeFindLastInvoicePrice_FN(SalesLine_PT, IsHandled, Result);
        if IsHandled then
            exit(Result);

        // Übernommen aus TAB37
        SalesInvoiceLine_LT.Reset();
        SalesInvoiceLine_LT.SetCurrentKey("No.", "Variant Code", "Bill-to Customer No.", Type);
        // SalesInvoiceLine_LT.SetRange("Sell-to Customer No.", SalesLine_PT."Sell-to Customer No.");
        SalesInvoiceLine_LT.SetRange("Bill-to Customer No.", SalesLine_PT."Bill-to Customer No.");
        SalesInvoiceLine_LT.SetRange(Type, SalesInvoiceLine_LT.Type::Item);
        SalesInvoiceLine_LT.SetRange("No.", SalesLine_PT."No.");
        SalesInvoiceLine_LT.SetRange("Variant Code", SalesLine_PT."Variant Code");
        SalesInvoiceLine_LT.SetRange("BET FN Currency Code", SalesLine_PT."Currency Code");
        SalesInvoiceLine_LT.SetFilter(Quantity, '>%1', 0);
        OnBeforeFindLastInvoicePrice(SalesLine_PT, SalesInvoiceLine_LT);
        if SalesInvoiceLine_LT.FindLast() then begin
            SalesHeader_LT.Get(SalesLine_PT."Document Type", SalesLine_PT."Document No.");
            SalesInvoiceHeader_LT.Get(SalesInvoiceLine_LT."Document No.");
            if (SalesInvoiceLine_LT."VAT %" = SalesLine_PT."VAT %") and
               (SalesInvoiceLine_LT."VAT Calculation Type" = SalesLine_PT."VAT Calculation Type") and
               (SalesHeader_LT."Prices Including VAT" = SalesInvoiceHeader_LT."Prices Including VAT") then begin
                //Ende
                SalesLine_PT.Validate("Unit Price", SalesInvoiceLine_LT."Unit Price");


                if SalesLine_PT."Line Discount %" <> SalesInvoiceLine_LT."Line Discount %" then
                    SalesLine_PT.Validate("Line Discount %", SalesInvoiceLine_LT."Line Discount %");

                SalesLine_PT."BET FN Price From Sales Inv No" := SalesInvoiceLine_LT."Document No.";
                SalesLine_PT."BET FN Pr Frm Sales Inv Ln No" := SalesInvoiceLine_LT."Line No.";

                if SalesInvoiceLine_LT."Inv. Discount Amount" <> 0 then
                    SalesLine_PT."Allow Invoice Disc." := false;
                exit(true);
            end else
                exit(false);
            // Ende Ticket 29
        end;
    end;

    /// <summary>
    /// CallGetSingleFashionAttributesForItemNo.
    /// </summary>
    /// <param name="SalesLine_PT">VAR Record "Sales Line".</param>
    /// <param name="CurrFieldNo_P">Integer.</param>
    procedure CallGetSingleFashionAttributesForItemNo(var SalesLine_PT: Record "Sales Line"; CurrFieldNo_P: Integer)
    begin
        // Call GetSingleFashionAttributes_FN()
        if CurrFieldNo_P = SalesLine_PT.FieldNo("No.") then
            GetSingleFashionAttributes_FN(SalesLine_PT);
    end;

    /// <summary>
    /// GetSingleFashionAttributes_FN.
    /// </summary>
    /// <param name="SalesLine_PT">VAR Record "Sales Line".</param>
    procedure GetSingleFashionAttributes_FN(var SalesLine_PT: Record "Sales Line")
    var
        ColoursAssigned_LT: Record "BET FN Colours Assigned";
        SizeRunsAssigned_LT: Record "BET FN Size Runs Assigned";
        SizesAssigned_LT: Record "BET FN Sizes Assigned";
        ItemVariant_LT: Record "Item Variant";
        IsHandled: Boolean;
    begin
        IsHandled := false;

        this.OnBeforeGetSingleFashionAttributesForItemNo(SalesLine_PT, IsHandled);
        if IsHandled then
            exit;

        // Get() item variant, size run, size or colour if only one of them exists for the item
        if (SalesLine_PT.Type <> SalesLine_PT.Type::Item) or (SalesLine_PT."No." = '') then
            exit;

        ItemVariant_LT.Reset();
        ItemVariant_LT.SetRange("Item No.", SalesLine_PT."No.");
        if ItemVariant_LT.Find('-') and (ItemVariant_LT.Next() = 0) then
            SalesLine_PT.Validate("Variant Code", ItemVariant_LT.Code)
        else begin
            ColoursAssigned_LT.Reset();
            ColoursAssigned_LT.SetRange("Item No.", SalesLine_PT."No.");
            if ColoursAssigned_LT.Find('-') and (ColoursAssigned_LT.Next() = 0) then
                SalesLine_PT.Validate("BET FN Colour", ColoursAssigned_LT."Colour Code");

            SizeRunsAssigned_LT.Reset();
            SizeRunsAssigned_LT.SetRange("Item No.", SalesLine_PT."No.");
            if SizeRunsAssigned_LT.Find('-') and (SizeRunsAssigned_LT.Next() = 0) then begin
                SalesLine_PT.Validate("BET FN Size Run", SizeRunsAssigned_LT."Size Run");

                SizesAssigned_LT.Reset();
                SizesAssigned_LT.SetRange("Size Run", SizeRunsAssigned_LT."Size Run");
                if SizesAssigned_LT.Find('-') and (SizesAssigned_LT.Next() = 0) then
                    SalesLine_PT.Validate("BET FN Size", SizesAssigned_LT.Size);
            end;
        end;
    end;

    /// <summary>
    /// GetUnitCost_FN.
    /// </summary>
    /// <param name="SalesLine_PT">VAR Record "Sales Line".</param>
    /// <param name="CurrFieldNo_P">Integer.</param>
    /// <param name="IsHandled_P">VAR Boolean.</param>
    procedure GetUnitCost_FN(var SalesLine_PT: Record "Sales Line"; CurrFieldNo_P: Integer; var IsHandled_P: Boolean)
    var
        KeyDataCalcMgt_LC: Codeunit "BET FN Key Data Calculate Mgt";
        UnitCostLCY_L: Decimal;
    begin
        // Set correct unit cost on return order
        // Orig: TAB37 Sales Line
        IsHandled_P := false;
        UnitCostLCY_L := 0;
        KeyDataCalcMgt_LC.GetAverageUnitCostReturnOrders(SalesLine_PT, CurrFieldNo_P, UnitCostLCY_L);
        if UnitCostLCY_L <> 0 then begin
            SalesLine_PT.Validate("Unit Cost (LCY)", UnitCostLCY_L * SalesLine_PT."Qty. per Unit of Measure");
            IsHandled_P := true;
        end;
    end;

    /// <summary>
    /// CalcUnitCostConsignment.
    /// </summary>
    /// <param name="SalesLine">VAR Record "Sales Line".</param>
    procedure CalcUnitCostConsignment(var SalesLine: Record "Sales Line")
    var
        Currency: Record Currency;
        CurrExchRate: Record "Currency Exchange Rate";
        GeneralLedgerSetup: Record "General Ledger Setup";
        Item: Record Item;
        SalesHeader: Record "Sales Header";
        BETFNConsgtCalcMgtDef: Codeunit "BET FN Consgt Calc Mgt Def";
        UnitCost, UnitPrice : Decimal;
    begin
        if (SalesLine.Type <> SalesLine.Type::Item) then
            exit;

        if (SalesLine."BET FN Retail Consignment Type" = SalesLine."BET FN Retail Consignment Type"::" ") then
            exit;

        SalesHeader.Get(SalesLine."Document Type", SalesLine."Document No.");
        Item.Get(SalesLine."No.");

        CalcRealizedGrossSalesPrice_FN(SalesLine);

        if SalesHeader."Currency Code" <> '' then begin
            Currency.InitRoundingPrecision();
            UnitPrice := Round(CurrExchRate.ExchangeAmtFCYToLCY(SalesHeader."Posting Date", SalesHeader."Currency Code", SalesLine."Unit Price",
              SalesHeader."Currency Factor"), Currency."Amount Rounding Precision")
        end else
            UnitPrice := SalesLine."Unit Price";

        if SalesHeader."Prices Including VAT" then
            UnitPrice := SalesLine."BET FN Real Gs Sales Pr LCY"
        else begin
            GeneralLedgerSetup.Get();
            UnitPrice := Round(UnitPrice / (1 + SalesLine."VAT %" / 100), GeneralLedgerSetup."Unit-Amount Rounding Precision");
        end;

        UnitCost := BETFNConsgtCalcMgtDef.CalcPurchasePriceFromSalesPriceInclVAT(Item."Vendor No.", '', SalesHeader."Posting Date", SalesLine."VAT Bus. Posting Group", SalesLine."VAT Prod. Posting Group", UnitPrice, SalesLine."BET FN Real Gs Sales Pr LCY");

        if UnitCost <> 0 then
            SalesLine.Validate("Unit Cost (LCY)", UnitCost);
    end;

    /// <summary>
    /// MatrixOpenPrefacing_FN.
    /// </summary>
    /// <param name="SalesLine_PT">Record "Sales Line".</param>
    [Obsolete('#39901 Pending removal - Use Page "BET FN Sales Line Matrix 2" (will be removed on 29)', '26.5')]
    procedure MatrixOpenPrefacing_FN(SalesLine_PT: Record "Sales Line")
    var
#pragma warning disable AL0432
        MatrixLine_LT: Record "BET FN Sales Line Matrix";
        SalesLineMatrix_LP: Page "BET FN Sales Line Matrix";
#pragma warning restore AL0432
    begin
        // Übernommen aus TAB37
        SalesLine_PT.TestField(Type, SalesLine_PT.Type::Item);
        SalesLine_PT.TestField("No.");
        MatrixLine_LT.CreateLines(SalesLine_PT, true);
        Commit();
        SalesLineMatrix_LP.DefPrefacing(SalesLine_PT, true);
        SalesLineMatrix_LP.RunModal();
        Clear(SalesLineMatrix_LP);
    end;

    /// <summary>
    /// CheckAvailabilityInSalesOrderLine_FN.
    /// </summary>
    /// <param name="SalesLine_PT">Record "Sales Line".</param>
    /// <param name="CurrFieldNo_P">Integer.</param>
    procedure CheckAvailabilityInSalesOrderLine_FN(SalesLine_PT: Record "Sales Line"; CurrFieldNo_P: Integer)
    var
        OrderType_LT: Record "BET FN Order Type";
        ItemVariant_LT: Record "Item Variant";
        AvailabilityCalcMgt_LC: Codeunit "BET FN Availability Calc Mgt";
        IsHandled: Boolean;
        AvailQty_L: Decimal;
        AvailableQuantityErr: Label 'The available quantity for item %1 variant %2 is %3.', Comment = '%1: item, %2: variant, %3: quantity';
    begin
        OnBeforeCheckAvailabilityInSalesOrderLine_FN(SalesLine_PT, CurrFieldNo_P, IsHandled);
        if IsHandled then
            exit;
        // Check item availability
        // Prüfung auch bei Validierung Zeilen, wenn Notwendig
        if CurrFieldNo_P = 0 then
            exit;

        if SalesLine_PT."Document Type" <> SalesLine_PT."Document Type"::Order then
            exit;

        if SalesLine_PT.Type <> SalesLine_PT.Type::Item then
            exit;

        if SalesLine_PT."No." = '' then
            exit;

        if SalesLine_PT."Variant Code" = '' then
            exit;

        if SalesLine_PT."BET FN Order Type Variable" = '' then
            exit;
        if SalesLine_PT."Shipment Date" = 0D then
            exit;

        if SalesLine_PT."Outstanding Quantity" = 0 then
            exit;

        OrderType_LT.Get(OrderType_LT.Type::Sale, SalesLine_PT."BET FN Order Type Variable");
        if not OrderType_LT."Check Availability" then
            exit;

        ItemVariant_LT.Get(SalesLine_PT."No.", SalesLine_PT."Variant Code");
        Clear(AvailabilityCalcMgt_LC);

        AvailQty_L := AvailabilityCalcMgt_LC.GetVariantAvailabilityForSalesLine(SalesLine_PT, ItemVariant_LT, SalesLine_PT."Shipment Date", SalesLine_PT."Location Code");

        if SalesLine_PT."Outstanding Quantity" > AvailQty_L then
            Error(AvailableQuantityErr, SalesLine_PT."No.", SalesLine_PT."Variant Code", AvailQty_L);
    end;

    /// <summary>
    /// ProvManualChange_FN.
    /// </summary>
    /// <param name="SalesLine_PT">Record "Sales Line".</param>
    /// <param name="NewCommis_P">Decimal.</param>
    /// <returns>Return variable Changed_L of type Boolean.</returns>
    procedure ProvManualChange_FN(SalesLine_PT: Record "Sales Line"; NewCommis_P: Decimal) Changed_L: Boolean
    var
        DocCommissionLine_LT: Record "BET FN Document Commission Ln";
        SalesHeader_LT: Record "Sales Header";
    begin
        // Orig: TAB37 Sales Line SF 04.05.15
        if (SalesLine_PT."Shipment No." <> '') or (SalesLine_PT."Return Receipt No." <> '') then
            exit;

        SalesHeader_LT.Get(SalesLine_PT."Document Type", SalesLine_PT."Document No.");
        SalesHeader_LT.TestField(Status, SalesHeader_LT.Status::Open);

        DocCommissionLine_LT.SetRange(Type, DocCommissionLine_LT.Type::Sale);
        DocCommissionLine_LT.SetRange("Document Type", SalesLine_PT."Document Type");
        DocCommissionLine_LT.SetRange("Document No.", SalesLine_PT."Document No.");
        DocCommissionLine_LT.SetRange("Document Line No.", SalesLine_PT."Line No.");
        DocCommissionLine_LT.SetRange("Manual Commission", false);   //manuell Änderungen erhalten
        DocCommissionLine_LT.SetRange("Manually Created Line", false);
        if DocCommissionLine_LT.IsEmpty() then
            exit;

        DocCommissionLine_LT.FindSet(true);
        repeat
            if NewCommis_P <> DocCommissionLine_LT."Commission %" then begin
                DocCommissionLine_LT.Validate("Commission %", NewCommis_P);
                DocCommissionLine_LT.Modify();
                Changed_L := true;
            end;
        until DocCommissionLine_LT.Next() = 0;
    end;

    internal procedure InputDialog(LabelCaption: Text) RetVal: Text
    var
        BetFnStandardDialog: Page "BET FN Standard Dialog";
    begin
        Clear(BetFnStandardDialog);
        BetFnStandardDialog.LookupMode(true);
        BetFnStandardDialog.SetUpTextValue(true, LabelCaption, '');
        if not (BetFnStandardDialog.RunModal() = Action::LookupOK) then
            exit;
        RetVal := BetFnStandardDialog.GetValueText();
    end;

    internal procedure BETFNChangeWhseShipmentDate(var SelectedSalesLines: Record "Sales Line"; BetFnOrderTypeVariable: Code[10])
    var
        SalesHeader: Record "Sales Header";
        BetFnSalesHeaderFunctions: Codeunit "BET FN Sales Header Functions";
        WhsShipmentDate: Date;
        IsHandled: Boolean;
        EnterNewWHSShipmentDataTxt: Label 'Please, give a new Warehouse Shipment Date (No of. Lines %1):', Comment = '%1';
        OrderTypeRequiresInventoryCheckErr: Label 'The Input was prevented because the order type %1 requires an inventory check.\\Input in an order type without inventory check are allowed.', Comment = '%1';
        WHSShipmentDateChangedMsg: Label 'Whse. Shipment Date was changed.';
    begin
        if SelectedSalesLines.FindSet(false) then begin
            SalesHeader.Get(SelectedSalesLines."Document Type", SelectedSalesLines."Document No.");

            if BetFnSalesHeaderFunctions.IsReorder_FN(SalesHeader) then
                Error(OrderTypeRequiresInventoryCheckErr, BetFnOrderTypeVariable);

            IsHandled := false;
            this.OnBeforeChangeWhseShipmentDate(SalesHeader, SelectedSalesLines, WhsShipmentDate, IsHandled);
            if not IsHandled then begin
                if (Evaluate(WhsShipmentDate, InputDialog(StrSubstNo(EnterNewWHSShipmentDataTxt, SelectedSalesLines.Count())))) and
                   (WhsShipmentDate <> 0D) then
                    this.ChangeWhseShipmentDateOnSalesLines_FN(SelectedSalesLines, WhsShipmentDate);
                Message(WHSShipmentDateChangedMsg);
            end;
        end;
    end;

    /// <summary>
    /// ChangeWhseShipmentDateOnSalesLines_FN.
    /// </summary>
    /// <param name="SalesLine_PT">VAR Record "Sales Line".</param>
    /// <param name="NewWhsShipmentDate_P">Date.</param>
    procedure ChangeWhseShipmentDateOnSalesLines_FN(var SalesLine_PT: Record "Sales Line"; NewWhsShipmentDate_P: Date)
    begin
        // Orig: TAB37 Sales Line SF 04.05.15
        SalesLine_PT.FindSet(true);
        repeat
            SalesLine_PT.Validate("Shipment Date", NewWhsShipmentDate_P);
            SalesLine_PT.Modify(true);
        until SalesLine_PT.Next() = 0;
    end;

    /// <summary>
    /// ChangeReturnReason_FN.
    /// </summary>
    /// <param name="SalesLine_PT">VAR Record "Sales Line".</param>
    procedure ChangeReturnReason_FN(var SalesLine_PT: Record "Sales Line")
    var
        ReturnReason_LT: Record "Return Reason";
        ConfirmManagement: Codeunit "Confirm Management";
        ReturnReasons_LP: Page "Return Reasons";
        CancelledByUserErr: Label 'Canceled by User.';
        ChangeReturnReasonQst: Label 'Would you like to Change the return reason on the sales lines %1?\Continue.', Comment = '%1';
        ChooseReturnReasonMsg: Label 'Choose Return Reason';
    begin
        // Orig: TAB37 Sales Line SF 04.05.15
        if not ConfirmManagement.GetResponse(StrSubstNo(ChangeReturnReasonQst, SalesLine_PT.Count()), true) then
            Error(CancelledByUserErr);

        Message(ChooseReturnReasonMsg);

        ReturnReasons_LP.LookupMode(true);
        if not (ReturnReasons_LP.RunModal() = Action::LookupOK) then
            Error(CancelledByUserErr);

        ReturnReasons_LP.GetRecord(ReturnReason_LT);

        SalesLine_PT.FindSet();
        repeat
            SalesLine_PT.Validate("Return Reason Code", ReturnReason_LT.Code);
            SalesLine_PT.Modify();
        until SalesLine_PT.Next() = 0;
    end;

    /// <summary>
    /// GetWeights_FN.
    /// </summary>
    /// <param name="SalesLine_PT">VAR Record "Sales Line".</param>
    /// <param name="Item_PT">Record Item.</param>
    procedure GetWeights_FN(var SalesLine_PT: Record "Sales Line"; Item_PT: Record Item)
    var
        ItemVariant_LT: Record "Item Variant";
    begin
        // Set weight fields for item/item variant
        // Orig: TAB37 Sales Line MTH 27.07.18
        if SalesLine_PT.Type <> SalesLine_PT.Type::Item then
            exit;

        if (SalesLine_PT."No." = '') and (SalesLine_PT."Variant Code" = '') then begin
            SalesLine_PT."Gross Weight" := 0;
            SalesLine_PT."Net Weight" := 0;
        end else
            if (SalesLine_PT."Variant Code" <> '') then begin
                ItemVariant_LT.Get(SalesLine_PT."No.", SalesLine_PT."Variant Code");
                SalesLine_PT."Gross Weight" := ItemVariant_LT."BET FN Gross Weight" * SalesLine_PT."Qty. per Unit of Measure";
                SalesLine_PT."Net Weight" := ItemVariant_LT."BET FN Net Weight" * SalesLine_PT."Qty. per Unit of Measure";
            end else begin
                SalesLine_PT."Gross Weight" := Item_PT."Gross Weight" * SalesLine_PT."Qty. per Unit of Measure";
                SalesLine_PT."Net Weight" := Item_PT."Net Weight" * SalesLine_PT."Qty. per Unit of Measure";
            end;

    end;

    /// <summary>
    /// CalcShipmentDate.
    /// </summary>
    /// <param name="SalesHeader_PT">Record "Sales Header".</param>
    /// <param name="SalesLine_PT">VAR Record "Sales Line".</param>
    /// <param name="IsHandled_P">VAR Boolean.</param>
    procedure CalcShipmentDate(SalesHeader_PT: Record "Sales Header"; var SalesLine_PT: Record "Sales Line"; var IsHandled_P: Boolean)
    var
        FashionSetup_LT: Record "BET FN Fashion Setup";
    begin
        // Skip shipment date calculation using calendar
        if FashionSetup_LT.Get() then
            if not FashionSetup_LT."Use Calendar for Sale" then begin
                SalesLine_PT."Shipment Date" := SalesHeader_PT."Shipment Date";
                IsHandled_P := true;
            end;

    end;

    /// <summary>
    /// ResetAmountLCY.
    /// </summary>
    /// <param name="SalesLine_PT">VAR Record "Sales Line".</param>
    procedure ResetAmountLCY(var SalesLine_PT: Record "Sales Line")
    begin
        // Set "Amount (LCY)" to zero if amount/quantity is zero (#745).
        if SalesLine_PT.Amount = 0 then
            SalesLine_PT."BET FN Amount LCY" := 0;
    end;

    /// <summary>
    /// CalcAmountLCY.
    /// </summary>
    /// <param name="SalesLine_PT">VAR Record "Sales Line".</param>
    procedure CalcAmountLCY(var SalesLine_PT: Record "Sales Line")
    var
        Currency_LT: Record Currency;
        CurrExchRate_LT: Record "Currency Exchange Rate";
        SalesHeader_LT: Record "Sales Header";
        Date_L: Date;
    begin
        // Calculate "Amount (LCY)"
        // instead of: SalesHeader.GetDate()
        SalesHeader_LT.Get(SalesLine_PT."Document Type", SalesLine_PT."Document No.");
        if SalesHeader_LT."Posting Date" <> 0D then
            Date_L := SalesHeader_LT."Posting Date"
        else
            Date_L := WorkDate();

        Currency_LT.InitRoundingPrecision();
        if SalesHeader_LT."Currency Code" <> '' then begin
            SalesLine_PT."BET FN Amount LCY" := Round(CurrExchRate_LT.ExchangeAmtFCYToLCY(Date_L, SalesLine_PT."Currency Code", SalesLine_PT.Amount,
              SalesHeader_LT."Currency Factor"), Currency_LT."Amount Rounding Precision");
            SalesLine_PT."BET FN Invoice Disc Amt LCY" := Round(CurrExchRate_LT.ExchangeAmtFCYToLCY(Date_L, SalesLine_PT."Currency Code", SalesLine_PT."Inv. Discount Amount",
              SalesHeader_LT."Currency Factor"), Currency_LT."Amount Rounding Precision");
        end else begin
            SalesLine_PT."BET FN Amount LCY" := Round(SalesLine_PT.Amount, Currency_LT."Amount Rounding Precision");
            SalesLine_PT."BET FN Invoice Disc Amt LCY" := Round(SalesLine_PT."Inv. Discount Amount", Currency_LT."Amount Rounding Precision");
        end;

    end;

    /// <summary>
    /// UpdCanceledAmountLCY_FN.
    /// </summary>
    /// <param name="SalesLine">VAR Record "Sales Line".</param>
    /// <returns>Return value of type Decimal.</returns>
    procedure UpdCanceledAmountLCY_FN(var SalesLine: Record "Sales Line"): Decimal
    var
        Currency: Record Currency;
        CurrencyExchangeRate: Record "Currency Exchange Rate";
        SalesHeader: Record "Sales Header";
        CanceledDiscountAmount: Decimal;
        CanceledLineAmount: Decimal;
    begin
        CanceledDiscountAmount := Round(Round(SalesLine."BET FN Canceled Quantity" * SalesLine."Unit Price",
                                              Currency."Amount Rounding Precision") *
                                        SalesLine."Line Discount %" / 100,
                                        Currency."Amount Rounding Precision");

        CanceledLineAmount := Round(SalesLine."BET FN Canceled Quantity" * SalesLine."Unit Price",
                                    Currency."Amount Rounding Precision") -
                              CanceledDiscountAmount;

        GetSalesHeader(SalesLine, SalesHeader);
        if SalesHeader."Currency Code" <> '' then begin
            Currency.Get(SalesHeader."Currency Code");
            SalesLine."BET FN Canceled Amount LCY" := Round(CurrencyExchangeRate.ExchangeAmtFCYToLCY(SalesLine.GetDate(),
                                                                                                     Currency.Code,
                                                                                                     CanceledLineAmount,
                                                                                                     SalesHeader."Currency Factor"), Currency."Amount Rounding Precision")
        end else
            SalesLine."BET FN Canceled Amount LCY" := CanceledLineAmount;

        SalesLine."BET FN Canceled Amount" := CanceledLineAmount;
    end;

    /// <summary>
    /// UpdateCanceledAmounts.
    /// </summary>
    /// <param name="SalesLine"></param>
    /// <returns></returns>
    procedure UpdateCanceledAmounts(var SalesLine: Record "Sales Line"): Decimal
    var
        Currency: Record Currency;
        CurrencyExchangeRate: Record "Currency Exchange Rate";
        SalesHeader: Record "Sales Header";
        CanceledDiscountAmount: Decimal;
        CanceledLineAmount: Decimal;
    begin
        CanceledDiscountAmount := Round(Round(SalesLine."BET FN Quantity Canceled" * SalesLine."Unit Price",
                                              Currency."Amount Rounding Precision") *
                                        SalesLine."Line Discount %" / 100,
                                        Currency."Amount Rounding Precision");

        CanceledLineAmount := Round(SalesLine."BET FN Quantity Canceled" * SalesLine."Unit Price",
                                    Currency."Amount Rounding Precision") -
                              CanceledDiscountAmount;

        GetSalesHeader(SalesLine, SalesHeader);
        if SalesHeader."Currency Code" <> '' then begin
            Currency.Get(SalesHeader."Currency Code");
            SalesLine."BET FN Canceled Amount LCY" := Round(CurrencyExchangeRate.ExchangeAmtFCYToLCY(SalesLine.GetDate(),
                                                                                                     Currency.Code,
                                                                                                     CanceledLineAmount,
                                                                                                     SalesHeader."Currency Factor"), Currency."Amount Rounding Precision")
        end else
            SalesLine."BET FN Canceled Amount LCY" := CanceledLineAmount;

        SalesLine."BET FN Canceled Amount" := CanceledLineAmount;
    end;

    [Obsolete('#21730 use UpdCanceledAmountLCY_FN instead, procedure will be removed in future updates', '25.2')]
    /// <summary>
    /// CalcCanceledAmountLCY_FN.
    /// </summary>
    /// <param name="SalesLineSave_PT">Record "Sales Line".</param>
    /// <returns>Return value of type Decimal.</returns>
    procedure CalcCanceledAmountLCY_FN(SalesLineSave_PT: Record "Sales Line"): Decimal
    var
        Currency_LT: Record Currency;
        CurrExchRate_LT: Record "Currency Exchange Rate";
        SalesHeader_LT: Record "Sales Header";
        Date_L: Date;
    begin
        // Calculate "Canceled Amount (LCY)"
        // aus Sales Line
        // instead of: SalesHeader.GetDate()
        SalesHeader_LT.Get(SalesLineSave_PT."Document Type", SalesLineSave_PT."Document No.");
        if SalesHeader_LT."Posting Date" <> 0D then
            Date_L := SalesHeader_LT."Posting Date"
        else
            Date_L := WorkDate();

        if SalesLineSave_PT.Quantity <> 0 then begin
            if SalesHeader_LT."Currency Code" <> '' then begin
                Currency_LT.Get(SalesHeader_LT."Currency Code");

                exit(Round(CurrExchRate_LT.ExchangeAmtFCYToLCY(Date_L, SalesLineSave_PT."Currency Code", (SalesLineSave_PT."Line Amount" /
                  SalesLineSave_PT.Quantity) * SalesLineSave_PT."BET FN Canceled Quantity", SalesHeader_LT."Currency Factor"),
                  Currency_LT."Amount Rounding Precision"))
            end else begin
                Currency_LT.InitRoundingPrecision();

                exit(Round((SalesLineSave_PT."Line Amount" / SalesLineSave_PT.Quantity) * SalesLineSave_PT."BET FN Canceled Quantity",
                  Currency_LT."Amount Rounding Precision"));
            end;
        end else
            exit(0);

    end;

    /// <summary>
    /// CalcRealizedGrossSalesPrice_FN.
    /// </summary>
    /// <param name="SalesLine_PT">VAR Record "Sales Line".</param>
    procedure CalcRealizedGrossSalesPrice_FN(var SalesLine_PT: Record "Sales Line")
    var
        Currency_LT: Record Currency;
        CurrExchRate_LT: Record "Currency Exchange Rate";
        SalesHeader_LT: Record "Sales Header";
        Date_L: Date;
        RealizedSalesLineAmount_L: Decimal;
    begin
        // Calculate "Discount Amount Gross (LCY)"
        // aus Sales Line
        if not (SalesLine_PT.Type in [SalesLine_PT.Type::Item, SalesLine_PT.Type::Resource]) then
            exit;

        // instead of: SalesHeader.GetDate()
        SalesHeader_LT.Get(SalesLine_PT."Document Type", SalesLine_PT."Document No.");
        if SalesHeader_LT."Posting Date" <> 0D then
            Date_L := SalesHeader_LT."Posting Date"
        else
            Date_L := WorkDate();

        if SalesHeader_LT."Prices Including VAT" then begin
            RealizedSalesLineAmount_L := SalesLine_PT."Line Amount";
            SalesLine_PT."BET FN Discount Amount Gs LCY" := SalesLine_PT."Line Discount Amount" + SalesLine_PT."Inv. Discount Amount";
        end else begin
            RealizedSalesLineAmount_L := SalesLine_PT."Line Amount" * (1 + SalesLine_PT."VAT %" / 100);
            SalesLine_PT."BET FN Discount Amount Gs LCY" := Round((SalesLine_PT."Line Discount Amount" + SalesLine_PT."Inv. Discount Amount") * (1 + SalesLine_PT."VAT %" / 100));
        end;

        if SalesLine_PT.Quantity <> 0 then
            SalesLine_PT."BET FN Real Gs Sales Pr LCY" := Round(RealizedSalesLineAmount_L / SalesLine_PT.Quantity)
        else
            SalesLine_PT."BET FN Real Gs Sales Pr LCY" := 0;
        if SalesHeader_LT."Currency Code" <> '' then begin
            Currency_LT.Get(SalesHeader_LT."Currency Code");
            Currency_LT.InvoiceRoundingDirection();
            SalesLine_PT."BET FN Discount Amount Gs LCY" :=
              Round(
                CurrExchRate_LT.ExchangeAmtFCYToLCY(
                  Date_L, SalesHeader_LT."Currency Code",
                  SalesLine_PT."BET FN Discount Amount Gs LCY", SalesHeader_LT."Currency Factor"),
                  Currency_LT."Amount Rounding Precision");

            SalesLine_PT."BET FN Real Gs Sales Pr LCY" :=
              Round(
                CurrExchRate_LT.ExchangeAmtFCYToLCY(
                  Date_L, SalesHeader_LT."Currency Code",
                  SalesLine_PT."BET FN Real Gs Sales Pr LCY", SalesHeader_LT."Currency Factor"),
                  Currency_LT."Amount Rounding Precision");

        end;
    end;

    /// <summary>
    /// VerifyFashionAttributes_FN.
    /// </summary>
    /// <param name="SalesLine_PT">VAR Record "Sales Line".</param>
    /// <param name="CalledByFieldNo_P">Integer.</param>
    procedure VerifyFashionAttributes_FN(var SalesLine_PT: Record "Sales Line"; CalledByFieldNo_P: Integer)
    var
        ColoursAssigned_LT: Record "BET FN Colours Assigned";
        Item_LT: Record Item;
        ItemVariant_LT: Record "Item Variant";
        IsHandled: Boolean;
    begin
        OnBeforeVerifyFashionAttributes(SalesLine_PT, CalledByFieldNo_P, IsHandled);
        if IsHandled then
            exit;
        // Get() Size Run, Size, Colour, Item Variant for given attributes
        if not (SalesLine_PT.Type = SalesLine_PT.Type::Item) then
            exit;

        if SalesLine_PT."No." = '' then
            exit;

        if SalesLine_PT."BET FN Ident Nos Type Enum" = SalesLine_PT."BET FN Ident Nos Type Enum"::Default then
            exit;

        case true of
            CalledByFieldNo_P in [SalesLine_PT.FieldNo("Variant Code"), SalesLine_PT.FieldNo("BET FN GTIN Code")]:
                if SalesLine_PT."Variant Code" <> '' then begin
                    ItemVariant_LT.Get(SalesLine_PT."No.", SalesLine_PT."Variant Code");
                    SalesLine_PT."BET FN Size Run" := ItemVariant_LT."BET FN Size Run";
                    SalesLine_PT."BET FN Size" := ItemVariant_LT."BET FN Size";
                    SalesLine_PT."BET FN Colour" := ItemVariant_LT."BET FN Colour";
                    SalesLine_PT.Validate("BET FN Size Run");
                    SalesLine_PT.Validate("BET FN Size");
                    SalesLine_PT.Validate("BET FN Colour");
                end else begin
                    SalesLine_PT.Validate("BET FN Size Run", '');
                    SalesLine_PT.Validate("BET FN Size", '');
                    SalesLine_PT.Validate("BET FN Colour", '');
                end;
            (CalledByFieldNo_P = SalesLine_PT.FieldNo("BET FN Size Run")) or
            (CalledByFieldNo_P = SalesLine_PT.FieldNo("BET FN Size")) or
            (CalledByFieldNo_P = SalesLine_PT.FieldNo("BET FN Colour")):
                begin
                    if (SalesLine_PT."BET FN Size Run" <> '') and (SalesLine_PT."BET FN Size" <> '') and (SalesLine_PT."BET FN Colour" <> '') then begin
                        GetItemVariant_FN(ItemVariant_LT, SalesLine_PT."No.", SalesLine_PT."BET FN Size Run", SalesLine_PT."BET FN Size",
                          SalesLine_PT."BET FN Colour", true);
                        if ItemVariant_LT.Code <> SalesLine_PT."Variant Code" then
                            SalesLine_PT.Validate("Variant Code", ItemVariant_LT.Code);
                    end else
                        if SalesLine_PT."Variant Code" <> '' then
                            SalesLine_PT.Validate("Variant Code", '');

                    SalesLine_PT.UpdateUnitPrice(CalledByFieldNo_P);

                    if CalledByFieldNo_P = SalesLine_PT.FieldNo("BET FN Colour") then
                        if SalesLine_PT."BET FN Colour" <> '' then begin
                            ColoursAssigned_LT.Get(SalesLine_PT."No.", SalesLine_PT."BET FN Colour");
                            SalesLine_PT."BET FN Colour Description" := ColoursAssigned_LT."Colour Description";
                        end else
                            SalesLine_PT."BET FN Colour Description" := '';
                end;
        end;
        CheckSeasonInSalesLine(SalesLine_PT, true);
        Item_LT.Get(SalesLine_PT."No.");
        GetWeights_FN(SalesLine_PT, Item_LT);

        OnAfterVerifyFashionAttributes_FN(SalesLine_PT, CalledByFieldNo_P);
    end;

    /// <summary>
    /// SetEANCode.
    /// </summary>
    /// <param name="SalesLine_PT">VAR Record "Sales Line".</param>
    /// <param name="xSalesLine_PT">Record "Sales Line".</param>
    procedure SetEANCode(var SalesLine_PT: Record "Sales Line"; xSalesLine_PT: Record "Sales Line")
    var
        IsHandled: Boolean;
    begin
        IsHandled := false;
        OnBeforeSetEANCode(SalesLine_PT, xSalesLine_PT, IsHandled);
        if IsHandled then
            exit;
        // Set EAN code for item variant
        if SalesLine_PT."Variant Code" <> xSalesLine_PT."Variant Code" then
            SalesLine_PT."BET FN GTIN Code" := '';

        GetGTIN(SalesLine_PT);
    end;

    /// <summary>
    /// InitOutstandingAmount_FN.
    /// </summary>
    /// <param name="SalesLine_PT">VAR Record "Sales Line".</param>
    /// <param name="Currency_PT">Record Currency.</param>
    procedure InitOutstandingAmount_FN(var SalesLine_PT: Record "Sales Line"; Currency_PT: Record Currency)
    begin
        // Calc FN outstanding amount fields
        if SalesLine_PT.Quantity = 0 then begin
            SalesLine_PT."BET FN Net Outstanding Amount" := 0;
            SalesLine_PT."BET FN Net Outstanding Amt LCY" := 0;
        end else
            SalesLine_PT.Validate(
              SalesLine_PT."BET FN Net Outstanding Amount",
              Round(
                SalesLine_PT.Amount * SalesLine_PT."Outstanding Quantity" / SalesLine_PT.Quantity,
                Currency_PT."Amount Rounding Precision"));
    end;

    /// <summary>
    /// CopyFromItem_FN.
    /// </summary>
    /// <param name="SalesLine_PT">VAR Record "Sales Line".</param>
    /// <param name="Item_PT">Record Item.</param>
    procedure CopyFromItem_FN(var SalesLine_PT: Record "Sales Line"; Item_PT: Record Item)
    begin
        // Copy attributes from item
        SalesLine_PT."BET FN Season" := Item_PT."BET FN Season";
        SalesLine_PT.Validate(SalesLine_PT."BET FN Ident Nos Type Enum", Item_PT."BET FN Ident Nos Type Enum");
        SalesLine_PT."BET FN No 2" := Item_PT."No. 2";
        SalesLine_PT."BET FN Label Price LCY" := Item_PT."BET FN Label Price LCY";
        SalesLine_PT."BET FN Brand" := Item_PT."BET FN Brand";
        SalesLine_PT."BET FN Division" := Item_PT."BET FN Division";
        SalesLine_PT."BET FN Main Waregroup" := Item_PT."BET FN Main Waregroup";
        SalesLine_PT."BET FN FDim1" := Item_PT."BET FN FDim1";
        SalesLine_PT."BET FN FDim2" := Item_PT."BET FN FDim2";
        SalesLine_PT."BET FN FDim3" := Item_PT."BET FN FDim3";
        SalesLine_PT."BET FN FDim4" := Item_PT."BET FN FDim4";
        SalesLine_PT."BET FN FDim5" := Item_PT."BET FN FDim5";
        SalesLine_PT."BET FN FDim6" := Item_PT."BET FN FDim6";
        SalesLine_PT."BET FN FDim7" := Item_PT."BET FN FDim7";
        SalesLine_PT."BET FN FDim8" := Item_PT."BET FN FDim8";
        SalesLine_PT."BET FN FDim9" := Item_PT."BET FN FDim9";
        SalesLine_PT."BET FN FDim10" := Item_PT."BET FN FDim10";
    end;

    /// <summary>
    /// CallSetIsInnerCompanyPosting.
    /// </summary>
    /// <param name="SalesLine_PT">VAR Record "Sales Line".</param>
    procedure CallSetIsInnerCompanyPosting(var SalesLine_PT: Record "Sales Line")
    var
        SalesHeader_LT: Record "Sales Header";
        InnercompanyPostingMgt_LC: Codeunit "BET FN Innercompany Post Mgt";
    begin
        if SalesLine_PT.IsTemporary then
            exit;

        // Set inner company fields
        if SalesHeader_LT.Get(SalesLine_PT."Document Type", SalesLine_PT."Document No.") then
            InnercompanyPostingMgt_LC.SetIsInnerCompanyPostingOnSalesLine(SalesHeader_LT, SalesLine_PT, 1);
    end;

    /// <summary>
    /// GetUnitPriceForReturnOrder.
    /// </summary>
    /// <param name="SalesLine_PT">VAR Record "Sales Line".</param>
    /// <param name="IsHandled_P">VAR Boolean.</param>
    procedure GetUnitPriceForReturnOrder(var SalesLine_PT: Record "Sales Line"; var IsHandled_P: Boolean)
    begin
        // Get() unit price for sales return order from last posted invoice
        IsHandled_P := false;
        if (SalesLine_PT."Document Type" = SalesLine_PT."Document Type"::"Return Order") and (SalesLine_PT."Variant Code" <> '') then
            if FindLastInvoicePrice_FN(SalesLine_PT) then
                IsHandled_P := true;
    end;

    /// <summary>
    /// TestStatusOpen.
    /// </summary>
    /// <param name="SalesLine_PT">VAR Record "Sales Line".</param>
    procedure TestStatusOpen(var SalesLine_PT: Record "Sales Line")
    begin
        // TestStatusOpen
        SalesLine_PT.TestStatusOpen();
    end;

    /// <summary>
    /// SkipUpdateDates.
    /// </summary>
    /// <param name="IsHandled_P">VAR Boolean.</param>
    procedure SkipUpdateDates(var IsHandled_P: Boolean)
    var
        FashionSetup_LT: Record "BET FN Fashion Setup";
        BETFNHelpersSetup_LC: Codeunit "BET FN Helpers - Setup";
    begin
        // Skip date updates in sales order
        IsHandled_P := false;
        BETFNHelpersSetup_LC.GetFashionSetup(FashionSetup_LT);
        if not FashionSetup_LT."Use Calendar for Sale" then
            IsHandled_P := true;
    end;

    /// <summary>
    /// CheckSeasonInSalesLine.
    /// </summary>
    /// <param name="SalesLine_PT">Record "Sales Line".</param>
    /// <param name="ThrowError_P">Boolean.</param>
    /// <returns>Return value of type Boolean.</returns>
    procedure CheckSeasonInSalesLine(SalesLine_PT: Record "Sales Line"; ThrowError_P: Boolean): Boolean
    var
        ColoursAssigned_LT: Record "BET FN Colours Assigned";
        SeasonColour_LT: Record "BET FN Season Colour";
        SalesHeaderFunctions_LC: Codeunit "BET FN Sales Header Functions";
        ColourFromItemNotAssignedToOrderSeasonErr: Label 'The colour "%1" from item "%2" is not assigned to order season "%3".', Comment = '%1 %2 %3';
    begin
        // Check if item is assigned to order season
        if not SalesHeaderFunctions_LC.CheckSeasonColour(1, SalesLine_PT."BET FN Order Type Variable") then
            exit(true);

        if SalesLine_PT."Document Type" <> SalesLine_PT."Document Type"::Order then
            exit(true);

        if SalesLine_PT.Type <> SalesLine_PT.Type::Item then
            exit(true);

        if SalesLine_PT."No." = '' then
            exit(true);

        if SalesLine_PT."BET FN Colour" = '' then
            exit(true);

        if SalesLine_PT."BET FN Order Season" = '' then
            exit(true);

        ColoursAssigned_LT.Get(SalesLine_PT."No.", SalesLine_PT."BET FN Colour");
        if ColoursAssigned_LT.NOS then
            exit(true);

        if not SeasonColour_LT.Get(SalesLine_PT."No.", SalesLine_PT."BET FN Colour", SalesLine_PT."BET FN Order Season") then begin
            if ThrowError_P then
                Error(ColourFromItemNotAssignedToOrderSeasonErr, SalesLine_PT."BET FN Colour", SalesLine_PT."No.", SalesLine_PT."BET FN Order Season");
            exit(false);
        end;

        exit(true);
    end;

    /// <summary>
    /// Skip cronus availability check for sales order lines.
    /// </summary>
    /// <param name="SalesLine"></param>
    /// <param name="IsHandled"></param>
    procedure HideCronusAvailabilityNotification(SalesLine: Record "Sales Line"; var IsHandled: Boolean)
    var
        BETFNOrderType: Record "BET FN Order Type";
    begin
        if not BETFNOrderType.Get(BETFNOrderType.Type::Sale, SalesLine."BET FN Order Type Variable") then
            exit;

        if not BETFNOrderType."Check Availability" then
            IsHandled := true;
    end;

    /// <summary>
    /// 
    /// </summary>
    /// <param name="SalesLine"></param>
    /// <param name="DefaultDimSource"></param>
    /// <param name="FieldNo"></param>
    procedure OnAfterInitDefaultDimensionSources_FN(var SalesLine: Record "Sales Line"; var DefaultDimSource: List of [Dictionary of [Integer, Code[20]]]; FieldNo: Integer)
    var
        SalesHeader: Record "Sales Header";
        DimensionManagement: Codeunit DimensionManagement;
    begin
        SalesHeader.Get(SalesLine."Document Type", SalesLine."Document No.");
        DimensionManagement.AddDimSource(DefaultDimSource, Database::"BET FN Sales Channel", SalesHeader."BET FN Sales Channel Code", FieldNo = SalesHeader.FieldNo("BET FN Sales Channel Code"));
    end;

    /// <summary>
    /// 
    /// </summary>
    /// <param name="SalesHeader"></param>
    /// <param name="SalesLine"></param>
    /// <param name="ShouldCreateDim"></param>
    procedure OnCreateDimFromDefaultDimOnBeforeCreateDim_FN(var SalesHeader: Record "Sales Header"; var SalesLine: Record "Sales Line"; var ShouldCreateDim: Boolean)
    begin
        ShouldCreateDim := true;
    end;

    /// <summary>
    /// FillOriginalQuantity.
    /// </summary>
    /// <param name="SalesLine">VAR Record "Sales Line".</param>
    procedure FillOriginalQuantity(var SalesLine: Record "Sales Line")
    var
        IsHandled: Boolean;
    begin
        IsHandled := false;
        OnBeforeFillOriginalQuantity(SalesLine, IsHandled);
        if IsHandled then
            exit;

        if SalesLine.Type <> SalesLine.Type::Item then
            exit;

        if SalesLine."BET FN Original Quantity" <> 0 then
            exit;

        if SalesLine."BET FN Original Quantity" = SalesLine.Quantity then
            exit;

        SalesLine.Validate("BET FN Original Quantity", SalesLine.Quantity);
        SalesLine.Modify(true);
    end;

    /// <summary>
    /// FillOriginalQuantityFromHeader.
    /// </summary>
    /// <param name="SalesHeader">VAR Record "Sales Header".</param>
    /// <returns>Return value of type Integer.</returns>
    procedure FillOriginalQuantityFromHeader(var SalesHeader: Record "Sales Header"): Integer
    var
        SalesLine: Record "Sales Line";
        ConfirmManagement: Codeunit "Confirm Management";
        UpdatedLines: Integer;
        IsHandled: Boolean;
        Confirmed: Boolean;
        ConfirmFillOriginalQtyQst: Label 'Original Quantity will be filled for item lines. Previous value will be overwritten. Do you want to continue?';
    begin
        IsHandled := false;
        OnBeforeFillOriginalQuantityFromHeader(SalesHeader, IsHandled);
        if IsHandled then
            exit;

        Confirmed := true;
        if GuiAllowed() then
            Confirmed := ConfirmManagement.GetResponse(ConfirmFillOriginalQtyQst, false);
        if not Confirmed then
            exit;

        SalesLine.SetRange("Document Type", SalesHeader."Document Type");
        SalesLine.SetRange("Document No.", SalesHeader."No.");
        SalesLine.SetRange(Type, SalesLine.Type::Item);

        if SalesLine.FindSet(true) then
            repeat
                if SalesLine.Quantity <> SalesLine."BET FN Original Quantity" then begin
                    SalesLine.Validate("BET FN Original Quantity", SalesLine.Quantity);
                    SalesLine.Modify(true);
                    UpdatedLines += 1;
                end;
            until SalesLine.Next() = 0;

        exit(UpdatedLines);
    end;

    /// <summary>
    /// FillOriginalQuantityOnRelease.
    /// </summary>
    /// <param name="SalesHeader">VAR Record "Sales Header".</param>
    /// <param name="LinesWereModified">VAR Boolean.</param>
    procedure FillOriginalQuantityOnRelease(var SalesHeader: Record "Sales Header"; var LinesWereModified: Boolean)
    var
        SalesLine: Record "Sales Line";
        OriginalQuantityBefore: Decimal;
    begin
        SalesLine.SetRange("Document Type", SalesHeader."Document Type");
        SalesLine.SetRange("Document No.", SalesHeader."No.");
        SalesLine.SetRange(Type, SalesLine.Type::Item);
        if SalesLine.FindSet(true) then
            repeat
                OriginalQuantityBefore := SalesLine."BET FN Original Quantity";
                FillOriginalQuantity(SalesLine);
                if SalesLine."BET FN Original Quantity" <> OriginalQuantityBefore then
                    LinesWereModified := true;
            until SalesLine.Next() = 0;
    end;

    /// <summary>
    /// BETFNCancelSelectedLines.
    /// </summary>
    /// <param name="SalesLine">VAR Record "Sales Line".</param>
    /// <param name="IsCancel">Boolean.</param>
    procedure BETFNCancelSelectedLines(var SalesLine: Record "Sales Line"; IsCancel: Boolean)
    var
        BETFNCancelReason: Record "BET FN Cancel Reason";
        SalesHeader: Record "Sales Header";
        SalesLine2: Record "Sales Line";
        BETFNDialogMgt: Codeunit "BET FN Dialog Mgt";
        ConfirmManagement: Codeunit "Confirm Management";
        BETFNFeatureKeyMgt: Codeunit "BET FN Feature Key Mig";
        ActivatingCancelQst: Label 'Activating Cancel for %1 line(s). Continue?', Comment = '%1';
        CancelledTxt: Label 'Canceled...';
        DeactivatingCancelQst: Label 'Deactivating Cancel for %1 line(s). Continue?', Comment = '%1';
        SalesLineCount: Integer;
    begin
        SalesLineCount := SalesLine.Count();
        if SalesLine.FindFirst() then begin
            SalesHeader.Get(SalesLine."Document Type", SalesLine."Document No.");
            BETFNOnCancelSelectedLinesBeforeSlsHdrTestStatusOpen(SalesLine, SalesHeader, IsCancel);
            SalesHeader.TestStatusOpen();

            if IsCancel then begin
                if not (Page.RunModal(Page::"BET FN Cancel Reason", BETFNCancelReason) = Action::LookupOK) then
                    exit;

                if not ConfirmManagement.GetResponse(StrSubstNo(ActivatingCancelQst, SalesLineCount), false) then
                    exit;
            end else begin
                if BETFNFeatureKeyMgt.IsCancelEntryEnabled() then
                    if not (Page.RunModal(Page::"BET FN Cancel Reason", BETFNCancelReason) = Action::LookupOK) then
                        exit;

                if not ConfirmManagement.GetResponse(StrSubstNo(DeactivatingCancelQst, SalesLineCount), false) then
                    exit;
            end;

            SalesLine.FindSet(true);
            Clear(BETFNDialogMgt);
            BETFNDialogMgt.OpenDialog(SalesLineCount, CancelledTxt);
            repeat
                BETFNDialogMgt.UpdateDialog(50);
                SalesLine2 := SalesLine;
                BETFNOnCancelSelectedLineAfterSalesLine2Get(SalesHeader, SalesLine2, IsCancel);

                if BETFNFeatureKeyMgt.IsCancelEntryEnabled() then
                    SalesLine2."BET FN Cancel Reason Code" := BETFNCancelReason.Code;

                if IsCancel then begin
                    SalesLine2.Validate("BET FN Canceled", true);
                    if not BETFNFeatureKeyMgt.IsCancelEntryEnabled() then
                        if SalesLine2."BET FN Canceled Quantity" > 0 then
                            SalesLine2."BET FN Cancel Reason Code" := BETFNCancelReason.Code;
                end else
                    SalesLine2.Validate("BET FN Canceled", false);

                SalesLine2.Modify();
                BETFNOnCancelSelectedLineAfterSalesLine2Modify(SalesHeader, SalesLine2, IsCancel);
            until SalesLine.Next() = 0;
            BETFNDialogMgt.CloseDialog();
        end;
    end;



    /// <summary>
    /// GetSalesHeader.
    /// </summary>
    /// <param name="SalesLine"></param>
    /// <param name="SalesHeader"></param>
    local procedure GetSalesHeader(var SalesLine: Record "Sales Line"; var SalesHeader: Record "Sales Header")
    var
        Currency: Record Currency;
    begin
        SalesLine.TestField(SalesLine."Document No.");
        if (SalesLine."Document Type" <> SalesHeader."Document Type") or (SalesLine."Document No." <> SalesHeader."No.") then begin
            SalesHeader.Get(SalesLine."Document Type", SalesLine."Document No.");
            if SalesHeader."Currency Code" = '' then
                Currency.InitRoundingPrecision()
            else begin
                SalesHeader.TestField("Currency Factor");
                Currency.Get(SalesHeader."Currency Code");
                Currency.TestField("Amount Rounding Precision");
            end;
        end;
    end;

    procedure BETFNCallSalesLineMatrix(SalesLine: Record "Sales Line"; IsCompleteDocument: Boolean; ShowAllColours: Boolean)
    var
        BETFNLicenseCheckMgt: Codeunit "BET FN License Check Mgt";
        BETFNSalesLineMatrix2: Page "BET FN Sales Line Matrix 2";
    begin
        BETFNLicenseCheckMgt.CheckLicense();
        BETFNSalesLineMatrix2.SetSalesLine(SalesLine, IsCompleteDocument, ShowAllColours);
        BETFNSalesLineMatrix2.Run();
    end;

    procedure SetQtyToShipToOutstanding(SalesHeader: Record "Sales Header")
    var
        SalesLine: Record "Sales Line";
    begin
        SalesLine.Reset();
        SalesLine.SetRange("Document Type", SalesHeader."Document Type");
        SalesLine.SetRange("Document No.", SalesHeader."No.");
        if SalesLine.FindSet(true) then
            repeat
                SalesLine.Validate("Qty. to Ship", SalesLine."Outstanding Quantity");
                SalesLine.Modify();
            until SalesLine.Next() = 0;
    end;

    procedure SetQtyToInvoiceFromQtyToShip(SalesHeader: Record "Sales Header")
    var
        SalesLine: Record "Sales Line";
    begin
        SalesLine.Reset();
        SalesLine.SetRange("Document Type", SalesHeader."Document Type");
        SalesLine.SetRange("Document No.", SalesHeader."No.");
        if SalesLine.FindSet(true) then
            repeat
                SalesLine.Validate("Qty. to Invoice", SalesLine."Qty. to Ship");
                SalesLine.Modify();
            until SalesLine.Next() = 0;
    end;

    procedure SetQtyToInvoiceZero(SalesHeader: Record "Sales Header")
    var
        SalesLine: Record "Sales Line";
    begin
        SalesLine.Reset();
        SalesLine.SetRange("Document Type", SalesHeader."Document Type");
        SalesLine.SetRange("Document No.", SalesHeader."No.");
        if SalesLine.FindSet(true) then
            repeat
                SalesLine.Validate("Qty. to Invoice", 0);
                SalesLine.Modify();
            until SalesLine.Next() = 0;
    end;

    procedure SetQtyToInvoiceFromShippedNotInvoiced(SalesHeader: Record "Sales Header")
    var
        SalesLine: Record "Sales Line";
    begin
        SalesLine.Reset();
        SalesLine.SetRange("Document Type", SalesHeader."Document Type");
        SalesLine.SetRange("Document No.", SalesHeader."No.");
        if SalesLine.FindSet(true) then
            repeat
                SalesLine.Validate("Qty. to Invoice", SalesLine."Qty. Shipped Not Invoiced");
                SalesLine.Modify();
            until SalesLine.Next() = 0;
    end;

    procedure SetQtyToReceiveToZero(SalesHeader: Record "Sales Header")
    var
        SalesLine: Record "Sales Line";
    begin
        SalesLine.Reset();
        SalesLine.SetRange("Document Type", SalesHeader."Document Type");
        SalesLine.SetRange("Document No.", SalesHeader."No.");
        if SalesLine.FindSet(true) then
            repeat
                SalesLine.Validate("Qty. to Ship", 0);
                SalesLine.Modify();
            until SalesLine.Next() = 0;
    end;

    procedure ValidateGTINCode(var SalesLine: Record "Sales Line"; var xSalesLine: Record "Sales Line")
    var
        ItemReference: Record "Item Reference";
        SalesLine_LT: Record "Sales Line";
        BETFNFashionCheckMgt: Codeunit "BET FN Fashion Check Mgt";
        BETFNDocumentLinesCheck: Codeunit "BET FN Document Lines Check";
    begin
        // [fn core] Checks if the document line is allowed to modify the variant releated fields (variant, colour, size run, size).
        BETFNDocumentLinesCheck.CheckModifyVariantReleatedFieldsAllowed(Database::"Sales Line", xSalesLine, SalesLine, SalesLine.FieldNo("BET FN GTIN Code"));

        SalesLine.TestField(Type, SalesLine.Type::Item);
        if (SalesLine."BET FN GTIN Code" <> '') and (SalesLine."BET FN GTIN Code" <> xSalesLine."BET FN GTIN Code") then begin
            BETFNFashionCheckMgt.CheckGTINCode(SalesLine."BET FN GTIN Code", true);

            ItemReference.Reset();
            ItemReference.BETFNSetGTINReferenceTypeFilter();
            ItemReference.SetRange("Reference No.", SalesLine."BET FN GTIN Code");
            ItemReference.FindFirst();  // must exist

            ItemReference.TestField("Reference Type", ItemReference."Reference Type"::"BET FN GTIN");

            SalesLine_LT := SalesLine;
            SalesLine.Validate("No.", ItemReference."Item No.");
            SalesLine.Validate("Variant Code", ItemReference."Variant Code");

            SalesLine."BET FN GTIN Code" := SalesLine_LT."BET FN GTIN Code";
            SalesLine.UpdateUnitPrice(SalesLine.FieldNo("BET FN GTIN Code"));
        end;
    end;

    procedure LookupNo2_FN(var SalesLine: Record "Sales Line"; CurrFieldNo: Integer)
    var
        Item: Record Item;
    begin
        Item.Reset();
        if (SalesLine.Type = SalesLine.Type::Item) and (SalesLine."No." <> '') then
            Item.Get(SalesLine."No.");
        if Page.RunModal(0, Item) = Action::LookupOK then begin
            SalesLine.Validate("BET FN No 2", Item."No. 2");
            SalesLine.UpdateUnitPrice(SalesLine.FieldNo("BET FN No 2"));
        end;
    end;

    procedure ValidateNo2_FN(var SalesLine: Record "Sales Line"; CurrFieldNo: Integer)
    var
        Item: Record Item;
        NoIsNotUniqueErr: Label 'No. 2 is not unique.';
    begin
        if SalesLine."BET FN No 2" <> '' then begin
            Item.Reset();
            Item.SetCurrentKey("No. 2");
            Item.SetRange("No. 2", SalesLine."BET FN No 2");
            if Item.Find('-') and (Item.Next() = 0) then begin
                SalesLine.Validate("No.", Item."No.");
                SalesLine.UpdateUnitPrice(SalesLine.FieldNo("BET FN No 2"));
                if CurrFieldNo = SalesLine.FieldNo("BET FN No 2") then
                    GetSingleFashionAttributes_FN(SalesLine);
            end else
                Error(NoIsNotUniqueErr);
        end;
    end;

    procedure ValidateIdentNosType_FN(var SalesLine: Record "Sales Line")
    var
        Item: Record Item;
        ItemCategory: Record "Item Category";
    begin
        // Sync new Enum field back to old Option field for backward compatibility
#pragma warning disable AL0432
        SalesLine."BET FN Identification Nos Type" := SalesLine."BET FN Ident Nos Type Enum".AsInteger();
#pragma warning restore AL0432

        if (SalesLine.Type = SalesLine.Type::Item) then
            if (SalesLine."No." <> '') then begin
                SalesLine.GetItem(Item);
                SalesLine.TestField("BET FN Ident Nos Type Enum", Item."BET FN Ident Nos Type Enum");
            end else
                if SalesLine."Item Category Code" <> '' then begin
                    ItemCategory.Get(SalesLine."Item Category Code");
                    SalesLine.TestField("BET FN Ident Nos Type Enum", ItemCategory."BET FN Def Ident Nos Type Enum");
                end;
    end;

    [Obsolete('#38558: replaced by OnBeforeGetGTINFromSalesLine, switch to the new event immediately', '25.2')]
    [IntegrationEvent(false, false)]
    local procedure OnBeforeGetEANFromSalesLine(var SalesLine_PT: Record "Sales Line"; var IsHandled: Boolean)
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnBeforeGetGTINFromSalesLine(var SalesLine: Record "Sales Line"; var IsHandled: Boolean)
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnBeforeSetEANCode(var SalesLine_PT: Record "Sales Line"; xSalesLine_PT: Record "Sales Line"; var IsHandled: Boolean)
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnBeforeCheckAvailabilityInSalesOrderLine_FN(SalesLine_PT: Record "Sales Line"; CurrFieldNo_P: Integer; var IsHandled: Boolean)
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnAfterVerifyFashionAttributes_FN(var SalesLine_PT: Record "Sales Line"; CalledByFieldNo_P: Integer)
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnBeforeFindLastInvoicePrice(var SalesLine: Record "Sales Line"; var SalesInvoiceLine: Record "Sales Invoice Line")
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnBeforeVerifyFashionAttributes(var SalesLine: Record "Sales Line"; CalledByFieldNo: Integer; var IsHandled: Boolean)
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnBeforeFindLastInvoicePrice_FN(var SalesLine: Record "Sales Line"; var IsHandled: Boolean; var Result: Boolean)
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnBeforeFillOriginalQuantity(var SalesLine: Record "Sales Line"; var IsHandled: Boolean)
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnBeforeFillOriginalQuantityFromHeader(var SalesHeader: Record "Sales Header"; var IsHandled: Boolean)
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure BETFNOnCancelSelectedLinesBeforeSlsHdrTestStatusOpen(var SalesLine: Record "Sales Line"; var SalesHeader: Record "Sales Header"; IsCancel: Boolean)
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure BETFNOnCancelSelectedLineAfterSalesLine2Modify(SalesHeader: Record "Sales Header"; SalesLine: Record "Sales Line"; IsCancel: Boolean)
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure BETFNOnCancelSelectedLineAfterSalesLine2Get(SalesHeader: Record "Sales Header"; SalesLine: Record "Sales Line"; IsCancel: Boolean)
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnBeforeChangeWhseShipmentDate(SalesHeader: Record "Sales Header"; var SelectedSalesLines: Record "Sales Line"; var WhsShipmentDate: Date; var IsHandled: Boolean)
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnBeforeGetSingleFashionAttributesForItemNo(var SalesLine: Record "Sales Line"; var IsHandled: Boolean)
    begin
    end;
}

