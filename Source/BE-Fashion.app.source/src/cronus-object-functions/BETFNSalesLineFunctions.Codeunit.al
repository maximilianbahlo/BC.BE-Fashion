/// <summary>
/// [cronus-object-functions]
/// Modules: 
/// </summary>
codeunit 5079401 "BET FN Sales Line Functions"
{
    // USC 01.02.2018 - Objekt angelegt.
    // USC 01.02.2018 - Quellcode aus T37 in Fkt. AfterAssignHeaderValues_FN.
    // USC 01.02.2018 - Quellcode aus T111 in Fkt. BeforeInsertInvLineFromShptLine_FN.
    // USC 01.02.2018 - Quellcode aus C80 in Fkt. BeforeInsertInvLineFromSalesLine_FN.
    // USC 22.07.2015 - keine Lieferungsnr. und Lieferungszeilennr. eintragen, wenn nichts fakturiert wird (ID 484).
    // USC 29.12.2016 - Liefernr. in Rechnung (#801).
    // USC 01.02.2018 - Quellcode aus C80 in Fkt. BeforeInsertCrMemoLineFromSalesLine_FN.
    // USC 29.12.2016 - Retourenbelegnr. in VK-Gutschrift (#797).
    // USC 02.02.2018 - Quellcode aus C442 in Fkt. BeforeInsertSalesInvLineFromPrepayment_FN.
    // SF  15.03.2016 - Vorauszahlung.
    // SFI 09.07.2018 - Saisonfarben prüfen, new fkt.CheckSeasonInSalesLine.
    // KWE 22.07.2019 - Fkt. "GetItem" angelegt.
    // KWE 24.07.2019 - Fkt. "CalcSumQtiesCanceled_FN" angelegt.
    // KWE 05.08.2019 - Fkt. "ExplodeLot_FN", "RemoveLotCode_FN", "UpdateLotQuantity_FN" aus TAB37 ausgelagert.
    // KWE 06.08.2019 - Fkt. "GetItemVariant_FN", "GetEAN_FN", "QtyChangeCheckWhse_FN", "FindLastInvoicePrice_FN",
    //                          "GetSingleFashionAttributes_FN", "ReservationIsDisabled_FN", "GetUnitCost_FN",
    //                          "MatrixOpenPrefacing_FN", "CheckAvailabilityInSalesOrderLine_FN", "ProvManualChange_FN",
    //                          "ChangeWhseShipmentDateOnSalesLines_FN", "ChangeReturnReason_FN", "GetWeights_FN" aus TAB37 ausgelagert.
    // SKe 30.08.2021 - #14759 Disable cronus availability notification.

    Permissions = TableData "Sales Shipment Line" = rm,
                  TableData "Return Receipt Line" = rm;

    var
        BETFNHelpersGeneral: Codeunit "BET FN Helpers General";

    /// <summary>
    /// AssignHeaderValues_FN.
    /// </summary>
    /// <param name="SalesLine">VAR Record "Sales Line".</param>
    /// <param name="SalesHeader">Record "Sales Header".</param>
    procedure AssignHeaderValues_FN(var SalesLine: Record "Sales Line"; SalesHeader: Record "Sales Header")
    begin
        // beterna USC 01.02.2018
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

        SalesLine."BET FN Due Date" := SalesHeader."Due Date";  // beterna USC 28.11.17 #1049
    end;

    /// <summary>
    /// CalcSumQtiesCanceled_FN.
    /// </summary>
    /// <param name="SalesHeader_PT">Record "Sales Header".</param>
    /// <param name="Quantity_P">VAR Decimal.</param>
    /// <param name="Amount_P">VAR Decimal.</param>
    procedure CalcSumQtiesCanceled_FN(SalesHeader_PT: Record "Sales Header"; var Quantity_P: Decimal; var Amount_P: Decimal)
    var
        SalesLine_LT: Record "Sales Line";
    begin
        // beterna KWE 24.07.2019
        SalesLine_LT.SetCurrentKey("Document No.", "Line No.", "Document Type");
        SalesLine_LT.Reset();
        SalesLine_LT.SetRange("Document Type", SalesHeader_PT."Document Type");
        SalesLine_LT.SetRange("Document No.", SalesHeader_PT."No.");
        SalesLine_LT.SetRange("BET FN Canceled", true);
        if SalesLine_LT.Find('-') then
            repeat
                Quantity_P := Quantity_P + SalesLine_LT."BET FN Canceled Quantity";
                Amount_P := Amount_P + (SalesLine_LT."Unit Price" * SalesLine_LT."BET FN Canceled Quantity");
            until SalesLine_LT.Next() = 0;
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
        // beterna KWE 05.08.2019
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
        // beterna KWE 05.08.2019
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
    begin
        // beterna KWE 05.08.2019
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
                SalesLine_LT.Validate("BET FN Lot Quantity", SalesLine_PT."BET FN Lot Quantity");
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
        // beterna KWE 06.08.2019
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
    procedure GetEAN_FN(var SalesLine_PT: Record "Sales Line"): Boolean
    var
        EAN_LT: Record "BET FN EAN";
        IsHandled: Boolean;
    begin
        IsHandled := false;
        OnBeforeGetEANFromSalesLine(SalesLine_PT, IsHandled);
        if IsHandled then
            exit;

        // beterna KWE 06.08.2019
        // Übernommen aus TAB37
        if ((SalesLine_PT."BET FN Identification Nos Type" <> SalesLine_PT."BET FN Identification Nos Type"::Default) and (SalesLine_PT."Variant Code" = '')) or (SalesLine_PT.Type <> SalesLine_PT.Type::Item) then
            exit;
        // BEDAV SF 22.02.16...
        if EAN_LT.GetEAN_FN(SalesLine_PT."No.", SalesLine_PT."Variant Code", EAN_LT) then
            SalesLine_PT."BET FN EAN Code" := EAN_LT.Code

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
        // beterna KWE 06.08.2019
        // Übernommen aus TAB37
        // beterna BL 30.07.2018 (#1125) ...
        if OrigSalesLine_PT."Document Type" in [OrigSalesLine_PT."Document Type"::"Credit Memo", OrigSalesLine_PT."Document Type"::"Return Order"] then
            exit;
        // ... beterna BL 30.07.2018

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
    begin
        // beterna KWE 06.08.2019
        // Übernommen aus TAB37
        SalesInvoiceLine_LT.Reset();
        SalesInvoiceLine_LT.SetCurrentKey("No.", "Variant Code", "Bill-to Customer No.", Type);
        // SalesInvoiceLine_LT.SetRange("Sell-to Customer No.", SalesLine_PT."Sell-to Customer No.");
        SalesInvoiceLine_LT.SetRange("Bill-to Customer No.", SalesLine_PT."Bill-to Customer No.");
        SalesInvoiceLine_LT.SetRange(Type, SalesInvoiceLine_LT.Type::Item);
        SalesInvoiceLine_LT.SetRange("No.", SalesLine_PT."No.");
        SalesInvoiceLine_LT.SetRange("Variant Code", SalesLine_PT."Variant Code");
        SalesInvoiceLine_LT.SetRange("BET FN Currency Code", SalesLine_PT."Currency Code");
        SalesInvoiceLine_LT.SetFilter(Quantity, '>%1', 0);  // BEDAV LT 30.10.14
        OnBeforeFindLastInvoicePrice(SalesLine_PT, SalesInvoiceLine_LT);
        if SalesInvoiceLine_LT.FindLast() then begin

            // BEDAV TK 07.08.2015 Ticket 29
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
                // BEDAV TK 07.08.2015 Ticket 29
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
        // beterna SKe 18.09.2019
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
    begin
        // beterna KWE 06.08.2019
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
        // beterna KWE 06.08.2019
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
    procedure MatrixOpenPrefacing_FN(SalesLine_PT: Record "Sales Line")
    var
        MatrixLine_LT: Record "BET FN Sales Line Matrix";
        SalesLineMatrix_LP: Page "BET FN Sales Line Matrix";
    begin
        // beterna KWE 06.08.2019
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

        // beterna KWE 06.08.2019
        // Check item availability
        // Prüfung auch bei Validierung Zeilen, wenn Notwendig
        // Orig: TAB37 Sales Line BEDAV SF 22.04.15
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

        // beterna CLI 30.04.2020...#1358
        if SalesLine_PT."Shipment Date" = 0D then
            exit;

        if SalesLine_PT."Outstanding Quantity" = 0 then
            exit;
        // ...beterna CLI 30.04.2020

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
        // beterna KWE 06.08.2019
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

    /// <summary>
    /// ChangeWhseShipmentDateOnSalesLines_FN.
    /// </summary>
    /// <param name="SalesLine_PT">VAR Record "Sales Line".</param>
    /// <param name="NewWhsShipmentDate_P">Date.</param>
    procedure ChangeWhseShipmentDateOnSalesLines_FN(var SalesLine_PT: Record "Sales Line"; NewWhsShipmentDate_P: Date)
    begin
        // beterna KWE 06.08.2019
        // Orig: TAB37 Sales Line SF 04.05.15
        SalesLine_PT.FindSet();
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
        // beterna KWE 06.08.2019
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
        // beterna KWE 06.08.2019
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
    /// SetModificationFieldsOnSalesLine_FN.
    /// </summary>
    /// <param name="SalesLine_PT">VAR Record "Sales Line".</param>
    [Obsolete('#15009 Pending removal - fields will be replaced with System fields', '22.4')]
    procedure SetModificationFieldsOnSalesLine_FN(var SalesLine_PT: Record "Sales Line")
    begin
        // beterna SKe 06.09.2019
        // Set last modification fields
        SalesLine_PT."BET FN Last Modn User ID" := BETFNHelpersGeneral.ReturnUserId();
        SalesLine_PT."BET FN Last Modification Date" := WorkDate();
        SalesLine_PT."BET FN Last Modification Time" := Time();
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
        // beterna SKe 10.09.2019
        // Skip shipment date calculation using calendar
        FashionSetup_LT.Get();
        if not FashionSetup_LT."Use Calendar for Sale" then begin
            SalesLine_PT."Shipment Date" := SalesHeader_PT."Shipment Date";
            IsHandled_P := true;
        end;

    end;

    /// <summary>
    /// CreateDIMOfLocation.
    /// </summary>
    /// <param name="SalesLine_PT">VAR Record "Sales Line".</param>
    [Obsolete('#27354 Pending removal - procedure will be deleted in future updates', '22.5')]
    procedure CreateDIMOfLocation(var SalesLine_PT: Record "Sales Line")
    var
        DimensionManagement: Codeunit DimensionManagement;
        DimSource: List of [Dictionary of [Integer, Code[20]]];
    begin
        // beterna SKe 11.09.2019
        // DIM of Location
        DimensionManagement.AddDimSource(DimSource, DimensionManagement.SalesLineTypeToTableID(SalesLine_PT.Type), SalesLine_PT."No.", true);
        DimensionManagement.AddDimSource(DimSource, Database::Job, SalesLine_PT."Job No.");
        DimensionManagement.AddDimSource(DimSource, Database::"Responsibility Center", SalesLine_PT."Responsibility Center");
        SalesLine_PT.CreateDim(DimSource);
    end;

    /// <summary>
    /// ResetAmountLCY.
    /// </summary>
    /// <param name="SalesLine_PT">VAR Record "Sales Line".</param>
    procedure ResetAmountLCY(var SalesLine_PT: Record "Sales Line")
    begin
        // beterna SKe 11.09.2019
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
        // beterna SKe 11.09.2019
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
    /// <param name="SalesLine_PT">VAR Record "Sales Line".</param>
    /// <returns>Return value of type Decimal.</returns>
    procedure UpdCanceledAmountLCY_FN(var SalesLine_PT: Record "Sales Line"): Decimal
    var
        Currency_LT: Record Currency;
        CurrExchRate_LT: Record "Currency Exchange Rate";
        SalesHeader_LT: Record "Sales Header";
        Date_L: Date;
        DiscountAmount_L: Decimal;
        LineAmount_L: Decimal;
    begin
        // beterna SKe 11.09.2019
        // Update "Canceled Amount (LCY)"
        // aus Sales Line
        if not SalesLine_PT."BET FN Canceled" then
            exit;
        // instead of: SalesHeader.GetDate()
        SalesHeader_LT.Get(SalesLine_PT."Document Type", SalesLine_PT."Document No.");
        if SalesHeader_LT."Posting Date" <> 0D then
            Date_L := SalesHeader_LT."Posting Date"
        else
            Date_L := WorkDate();

        DiscountAmount_L := Round(Round(SalesLine_PT."BET FN Canceled Quantity" * SalesLine_PT."Unit Price", Currency_LT."Amount Rounding Precision")
        *
          SalesLine_PT."Line Discount %" / 100, Currency_LT."Amount Rounding Precision");

        LineAmount_L := Round(SalesLine_PT."BET FN Canceled Quantity" * SalesLine_PT."Unit Price", Currency_LT."Amount Rounding Precision") -
          DiscountAmount_L;

        Currency_LT.InitRoundingPrecision();

        if SalesHeader_LT."Currency Code" <> '' then
            SalesLine_PT."BET FN Canceled Amount LCY" := Round(CurrExchRate_LT.ExchangeAmtFCYToLCY(Date_L, SalesLine_PT."Currency Code", LineAmount_L,
              SalesHeader_LT."Currency Factor"), Currency_LT."Amount Rounding Precision")
        else
            SalesLine_PT."BET FN Canceled Amount LCY" := Round(LineAmount_L, Currency_LT."Amount Rounding Precision");

    end;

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
        // beterna SKe 11.09.2019
        // Calculate "Canceled Amount (LCY)"
        // aus Sales Line
        // instead of: SalesHeader.GetDate()
        SalesHeader_LT.Get(SalesLineSave_PT."Document Type", SalesLineSave_PT."Document No.");
        if SalesHeader_LT."Posting Date" <> 0D then
            Date_L := SalesHeader_LT."Posting Date"
        else
            Date_L := WorkDate();

        if SalesLineSave_PT.Quantity <> 0 then begin
            Currency_LT.InitRoundingPrecision();
            if SalesHeader_LT."Currency Code" <> '' then
                exit(Round(CurrExchRate_LT.ExchangeAmtFCYToLCY(Date_L, SalesLineSave_PT."Currency Code", (SalesLineSave_PT."Line Amount" /
                  SalesLineSave_PT.Quantity) * SalesLineSave_PT."BET FN Canceled Quantity", SalesHeader_LT."Currency Factor"),
                  Currency_LT."Amount Rounding Precision"))
            else
                exit(Round((SalesLineSave_PT."Line Amount" / SalesLineSave_PT.Quantity) * SalesLineSave_PT."BET FN Canceled Quantity",
                  Currency_LT."Amount Rounding Precision"));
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
        // beterna SKe 12.09.2019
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

        // BEDAV LT 20.04.15 Wenn Währung <> '' dann in MW umrechnen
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
    /// SetBlockOrderQuantity.
    /// </summary>
    /// <param name="SalesLine_PT">VAR Record "Sales Line".</param>
    [Obsolete('replaced by BETFNBlockOrderMgt.SetBlockOrderQuantity()', '23.1')]
    procedure SetBlockOrderQuantity(var SalesLine_PT: Record "Sales Line")
    var
        BETFNBlockOrderMgt: Codeunit "BET FN Block Order Mgt";
    begin
        BETFNBlockOrderMgt.SetBlockOrderQuantity(SalesLine_PT);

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
    begin
        // Get() Size Run, Size, Colour, Item Variant for given attributes
        if not (SalesLine_PT.Type = SalesLine_PT.Type::Item) then
            exit;

        if SalesLine_PT."No." = '' then
            exit;

        if SalesLine_PT."BET FN Identification Nos Type" = SalesLine_PT."BET FN Identification Nos Type"::Default then
            exit;

        case true of
            CalledByFieldNo_P in [SalesLine_PT.FieldNo("Variant Code"), SalesLine_PT.FieldNo("BET FN EAN Code")]:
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
        // beterna SFI 09.07.18 Check if item is assigned to order season
        CheckSeasonInSalesLine(SalesLine_PT, true);
        // beterna MTH 27.07.18 Set weight fields for item/item variant #1158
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

        // beterna SKe 17.09.2019
        // Set EAN code for item variant
        if SalesLine_PT."Variant Code" <> xSalesLine_PT."Variant Code" then
            SalesLine_PT."BET FN EAN Code" := '';

        GetEAN_FN(SalesLine_PT);
    end;

    /// <summary>
    /// InitOutstandingAmount_FN.
    /// </summary>
    /// <param name="SalesLine_PT">VAR Record "Sales Line".</param>
    /// <param name="Currency_PT">Record Currency.</param>
    procedure InitOutstandingAmount_FN(var SalesLine_PT: Record "Sales Line"; Currency_PT: Record Currency)
    begin
        // beterna SKe 18.09.2019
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
        // beterna SKe 18.09.2019
        // Copy attributes from item
        SalesLine_PT."BET FN Season" := Item_PT."BET FN Season";
        SalesLine_PT.Validate(SalesLine_PT."BET FN Identification Nos Type", Item_PT."BET FN Identification Nos Type");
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
        // beterna SKe 18.09.2019
        // Set inner company fields
        SalesHeader_LT.Get(SalesLine_PT."Document Type", SalesLine_PT."Document No.");
        InnercompanyPostingMgt_LC.SetIsInnerCompanyPostingOnSalesLine(SalesHeader_LT, SalesLine_PT, 1);
    end;

    /// <summary>
    /// GetUnitPriceForReturnOrder.
    /// </summary>
    /// <param name="SalesLine_PT">VAR Record "Sales Line".</param>
    /// <param name="IsHandled_P">VAR Boolean.</param>
    procedure GetUnitPriceForReturnOrder(var SalesLine_PT: Record "Sales Line"; var IsHandled_P: Boolean)
    begin
        // beterna SKe 18.09.2019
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
        // beterna CLi 20.05.2022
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
        // beterna SKe 19.09.2019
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
        // Fashion beterna SFI 09.07.18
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

    [Obsolete('#27354 Pending removal - Replaced by procedure OnAfterInitDefaultDimensionSources_FN() in codeunit Sales Line Functions', '22.5')]
    procedure OnAfterCreateDimTableIDs_FN(var SalesLine: Record "Sales Line"; CallingFieldNo: Integer; var TableID: array[10] of Integer; var No: array[10] of Code[20])
    begin
        // beterna KWE 24.01.2020
        // Übernommen aus TAB37 - CreateDim().
        // Für DIM vom Lagerort
        TableID[4] := Database::Location;
        No[4] := SalesLine."Location Code";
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
        SalesHeader.get(SalesLine."Document Type", SalesLine."Document No.");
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

    [IntegrationEvent(false, false)]
    local procedure OnBeforeGetEANFromSalesLine(var SalesLine_PT: Record "Sales Line"; var IsHandled: Boolean)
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
}

