/// <summary>
/// [cronus-object-functions]
/// Modules: 
/// </summary>
codeunit 5079401 "Sales Line Functions"
{
    // beterna USC 01.02.2018 - Objekt angelegt
    // beterna USC 01.02.2018 - Quellcode aus T37 in Fkt. AfterAssignHeaderValues_FN
    // beterna USC 01.02.2018 - Quellcode aus T111 in Fkt. BeforeInsertInvLineFromShptLine_FN
    // beterna USC 01.02.2018 - Quellcode aus C80 in Fkt. BeforeInsertInvLineFromSalesLine_FN
    //   BEDAV USC 22.07.15 keine Lieferungsnr. und Lieferungszeilennr. eintragen, wenn nichts fakturiert wird (ID 484)
    //   BEDAV USC 29.12.16 Liefernr. in Rechnung (#801)
    // beterna USC 01.02.2018 - Quellcode aus C80 in Fkt. BeforeInsertCrMemoLineFromSalesLine_FN
    //   BEDAV USC 29.12.16 Retourenbelegnr. in VK-Gutschrift (#797)
    // beterna USC 02.02.2018 - Quellcode aus C442 in Fkt. BeforeInsertSalesInvLineFromPrepayment_FN
    //   BEDAV SF 15.03.16 Vorauszahlung
    // Fashion beterna SFI 09.07.18 Saisonfarben prüfen, new fkt.CheckSeasonInSalesLine
    // beterna KWE 22.07.2019 - Fkt. "GetItem" angelegt
    // beterna KWE 24.07.2019 - Fkt. "CalcSumQtiesCanceled_FN" angelegt
    // beterna KWE 05.08.2019 - Fkt. "ExplodeLot_FN", "RemoveLotCode_FN", "UpdateLotQuantity_FN" aus TAB37 ausgelagert
    // beterna KWE 06.08.2019 - Fkt. "GetItemVariant_FN", "GetEAN_FN", "QtyChangeCheckWhse_FN", "FindLastInvoicePrice_FN",
    //                          "GetSingleFashionAttributes_FN", "ReservationIsDisabled_FN", "GetUnitCost_FN",
    //                          "MatrixOpenPrefacing_FN", "CheckAvailabilityInSalesOrderLine_FN", "ProvManualChange_FN",
    //                          "ChangeWhseShipmentDateOnSalesLines_FN", "ChangeReturnReason_FN", "GetWeights_FN" aus TAB37 ausgelagert

    Permissions = TableData "Sales Shipment Line" = rm,
                  TableData "Return Receipt Line" = rm;

    trigger OnRun()
    begin
    end;

    [Scope('OnPrem')]
    procedure AssignHeaderValues_FN(var SalesLine_PT: Record "Sales Line"; SalesHeader_PT: Record "Sales Header")
    begin
        // beterna USC 01.02.2018
        // Copy FN fields from header to line
        SalesLine_PT."Order Date" := SalesHeader_PT."Order Date";
        SalesLine_PT."Order Season" := SalesHeader_PT."Order Season";
        SalesLine_PT."Agent No." := SalesHeader_PT."Agent No.";
        SalesLine_PT."Order Type (fix)" := SalesHeader_PT."Order Type (fix)";
        SalesLine_PT."Option Order" := SalesHeader_PT."Option Order";
        SalesLine_PT."Option Order End Date" := SalesHeader_PT."Option Order End Date";
        SalesLine_PT."Customer Type" := SalesHeader_PT."Customer Type";
        SalesLine_PT."Business Type" := SalesHeader_PT."Business Type";
        SalesLine_PT."Order Type (variable)" := SalesHeader_PT."Order Type (variable)";
        SalesLine_PT.Status := SalesHeader_PT.Status;
        SalesLine_PT.Priority := SalesHeader_PT.Priority;
        SalesLine_PT."Ship-to Code" := SalesHeader_PT."Ship-to Code";
        SalesLine_PT."Ship-to Country/Region Code" := SalesHeader_PT."Ship-to Country/Region Code";
        SalesLine_PT."Block Order" := SalesHeader_PT."Block Order";
        SalesLine_PT."Due Date" := SalesHeader_PT."Due Date";  // beterna USC 28.11.17 #1049
    end;

    [Scope('OnPrem')]
    procedure CalcSumQtiesCanceled_FN(SalesHeader_PT: Record "Sales Header"; var Quantity_P: Decimal; var Amount_P: Decimal)
    var
        SalesLine_LT: Record "Sales Line";
    begin
        // beterna KWE 24.07.2019
        SalesLine_LT.SetCurrentKey("Document No.", "Line No.", "Document Type");
        SalesLine_LT.Reset();
        SalesLine_LT.SetRange("Document Type", SalesHeader_PT."Document Type");
        SalesLine_LT.SetRange("Document No.", SalesHeader_PT."No.");
        SalesLine_LT.SetRange(Canceled, true);
        if SalesLine_LT.Find('-') then
            repeat
                Quantity_P := Quantity_P + SalesLine_LT."Canceled Quantity";
                Amount_P := Amount_P + (SalesLine_LT."Unit Price" * SalesLine_LT."Canceled Quantity");
            until SalesLine_LT.Next() = 0;
    end;

    [Scope('OnPrem')]
    procedure ExplodeLot_FN(var SalesLine_PT: Record "Sales Line")
    var
        LotHead_LT: Record "Lot Header";
        NewSalesLine_LT: Record "Sales Line";
        SalesLine_LT: Record "Sales Line";
        LotDetailLine_LT: Record "Lot Detail Line";
        TempSalesLine_LTT: Record "Sales Line" temporary;
        FirstLineUpdate_L: Boolean;
        LineNo_L: Integer;
    begin
        // beterna KWE 05.08.2019
        // orig TAB37 Sales Line THK 14.04.16.
        if (SalesLine_PT."Lot Code" <> '') and (SalesLine_PT.Size = '') then begin
            LotHead_LT.Get(SalesLine_PT."No.", SalesLine_PT."Lot Code");
            LotDetailLine_LT.Reset();
            LotDetailLine_LT.SetCurrentKey("Item No.", Colour, "Size Run", "Size Sequence", Size);
            LotDetailLine_LT.SetRange("Item No.", SalesLine_PT."No.");
            LotDetailLine_LT.SetRange("Lot Code", SalesLine_PT."Lot Code");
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
                            SalesLine_LT."Lot Code" := LotHead_LT."Lot Code";
                            SalesLine_LT."Lot Quantity" := 1;
                            SalesLine_LT.Validate("Lot Quantity (Base)", LotDetailLine_LT.Quantity);
                            SalesLine_LT.Validate(Quantity, LotDetailLine_LT.Quantity);
                            SalesLine_LT.Modify();
                            SalesLine_PT := SalesLine_LT;
                            FirstLineUpdate_L := false;
                        end else begin
                            LineNo_L += 10;
                            NewSalesLine_LT := TempSalesLine_LTT;
                            NewSalesLine_LT."Line No." := LineNo_L;
                            NewSalesLine_LT.Validate("Variant Code", LotDetailLine_LT."Variant Code");
                            NewSalesLine_LT."Lot Code" := LotHead_LT."Lot Code";
                            NewSalesLine_LT."Lot Quantity" := 1;
                            NewSalesLine_LT.Validate("Lot Quantity (Base)", LotDetailLine_LT.Quantity);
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

    [Scope('OnPrem')]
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
        SalesLine_LT.SetRange("Lot Code", SalesLine_PT."Lot Code");
        if SalesLine_LT.FindSet(true, false) then
            repeat
                SalesLine_LT."Lot Code" := '';
                SalesLine_LT."Lot Quantity" := 0;
                SalesLine_LT."Lot Quantity (Base)" := 0;
                SalesLine_LT.Modify();
            until SalesLine_LT.Next() = 0;
    end;

    [Scope('OnPrem')]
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
        SalesLine_LT.SetRange("Lot Code", SalesLine_PT."Lot Code");
        SalesLine_LT.SetFilter("Line No.", '<>%1', SalesLine_PT."Line No.");
        if SalesLine_LT.FindSet(true, false) then
            repeat
                SalesLine_LT.Validate("Lot Quantity", SalesLine_PT."Lot Quantity");
                SalesLine_LT.Modify();
            until SalesLine_LT.Next() = 0;
    end;

    [Scope('OnPrem')]
    procedure GetItemVariant_FN(var ItemVariant_PT: Record "Item Variant"; ItemNo_P: Code[20]; SizeRunCode_P: Code[10]; SizeCode_P: Code[10]; ColourCode_P: Code[35]; ThrowError_P: Boolean): Boolean
    var
        MultipleVariantsErr: Label 'There are multiple variants for %1 %2, %3 %4, %5 %6, %7 %8.', Comment = '%1, %2, %3, %4, %5, %6, %7, %8';
    begin
        // beterna KWE 06.08.2019
        // Übernommen aus TAB37
        ItemVariant_PT.Reset();
        ItemVariant_PT.SetCurrentKey("Item No.", "Size Run", Size, Colour);
        ItemVariant_PT.SetRange("Item No.", ItemNo_P);
        ItemVariant_PT.SetRange("Size Run", SizeRunCode_P);
        ItemVariant_PT.SetRange(Size, SizeCode_P);
        ItemVariant_PT.SetRange(Colour, ColourCode_P);
        if ThrowError_P then begin
            ItemVariant_PT.FindFirst();
            if ItemVariant_PT.Next() <> 0 then
                Error(MultipleVariantsErr, ItemVariant_PT.FieldCaption("Item No."), ItemVariant_PT."Item No.",
                  ItemVariant_PT.FieldCaption("Size Run"), ItemVariant_PT."Size Run",
                  ItemVariant_PT.FieldCaption(Size), ItemVariant_PT.Size,
                  ItemVariant_PT.FieldCaption(Colour), ItemVariant_PT.Colour);
        end else
            if ItemVariant_PT.FindFirst() and (ItemVariant_PT.Next() = 0) then
                exit(true)
            else
                exit(false);
    end;

    [Scope('OnPrem')]
    procedure GetEAN_FN(var SalesLine_PT: Record "Sales Line"): Boolean
    var
        EAN_LT: Record EAN;
    begin
        // beterna KWE 06.08.2019
        // Übernommen aus TAB37
        if ((SalesLine_PT."Ident Numbers Type" <> SalesLine_PT."Ident Numbers Type"::Default) and (SalesLine_PT."Variant Code" = '')) or (SalesLine_PT.Type <> SalesLine_PT.Type::Item) then
            exit;
        // BEDAV SF 22.02.16...
        if EAN_LT.GetEAN_FN(SalesLine_PT."No.", SalesLine_PT."Variant Code", EAN_LT) then
            SalesLine_PT."EAN-Code" := EAN_LT.Code

    end;

    [Scope('OnPrem')]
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

        // if WhseShpmtLine_LT.FindSet(true, false) then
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

    [Scope('OnPrem')]
    procedure FindLastInvoicePrice_FN(var SalesLine_PT: Record "Sales Line"): Boolean
    var
        SalesInvoiceLine_LT: Record "Sales Invoice Line";
        SalesHeader_LT: Record "Sales Header";
        SalesInvoiceHeader_LT: Record "Sales Invoice Header";
    begin
        // beterna KWE 06.08.2019
        // Übernommen aus TAB37
        SalesInvoiceLine_LT.Reset();
        SalesInvoiceLine_LT.SetCurrentKey("No.", "Variant Code", "Bill-to Customer No.", Type);
        SalesInvoiceLine_LT.SetRange("Sell-to Customer No.", SalesLine_PT."Sell-to Customer No.");
        SalesInvoiceLine_LT.SetRange(Type, SalesInvoiceLine_LT.Type::Item);
        SalesInvoiceLine_LT.SetRange("No.", SalesLine_PT."No.");
        SalesInvoiceLine_LT.SetRange("Variant Code", SalesLine_PT."Variant Code");
        SalesInvoiceLine_LT.SetRange("Currency Code", SalesLine_PT."Currency Code");
        SalesInvoiceLine_LT.SetFilter(Quantity, '>%1', 0);  // BEDAV LT 30.10.14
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

                SalesLine_PT."Price from Sls. Inv. No." := SalesInvoiceLine_LT."Document No.";
                SalesLine_PT."Price from Sls. Inv. Line No." := SalesInvoiceLine_LT."Line No.";

                if SalesInvoiceLine_LT."Inv. Discount Amount" <> 0 then
                    SalesLine_PT."Allow Invoice Disc." := false;
                exit(true);
                // BEDAV TK 07.08.2015 Ticket 29
            end else
                exit(false);
            // Ende Ticket 29
        end;
    end;

    [Scope('OnPrem')]
    procedure CallGetSingleFashionAttributesForItemNo(var SalesLine_PT: Record "Sales Line"; CurrFieldNo_P: Integer)
    begin
        // beterna SKe 18.09.2019
        // Call GetSingleFashionAttributes_FN()
        if CurrFieldNo_P = SalesLine_PT.FieldNo("No.") then
            GetSingleFashionAttributes_FN(SalesLine_PT);
    end;

    [Scope('OnPrem')]
    procedure GetSingleFashionAttributes_FN(var SalesLine_PT: Record "Sales Line")
    var
        ColoursAssigned_LT: Record "Colours Assigned";
        SizesAssigned_LT: Record "Sizes Assigned";
        SizeRunsAssigned_LT: Record "Size Runs Assigned";
        ItemVariant_LT: Record "Item Variant";
    begin
        // beterna KWE 06.08.2019
        // Get() item variant, size run, size or colour if only one of them exists for the item
        if (SalesLine_PT.Type <> SalesLine_PT.Type::Item) or (SalesLine_PT."No." = '') then
            exit;

        ItemVariant_LT.Reset();
        ItemVariant_LT.SetRange("Item No.", SalesLine_PT."No.");
        if ItemVariant_LT.FindFirst() and (ItemVariant_LT.Next() = 0) then
            SalesLine_PT.Validate("Variant Code", ItemVariant_LT.Code)
        else begin
            ColoursAssigned_LT.Reset();
            ColoursAssigned_LT.SetRange("Item No.", SalesLine_PT."No.");
            if ColoursAssigned_LT.FindFirst() and (ColoursAssigned_LT.Next() = 0) then
                SalesLine_PT.Validate(Colour, ColoursAssigned_LT."Colour Code");

            SizeRunsAssigned_LT.Reset();
            SizeRunsAssigned_LT.SetRange("Item No.", SalesLine_PT."No.");
            if SizeRunsAssigned_LT.Find('-') and (SizeRunsAssigned_LT.Next() = 0) then begin
                SalesLine_PT.Validate("Size Run", SizeRunsAssigned_LT."Size Run");

                SizesAssigned_LT.Reset();
                SizesAssigned_LT.SetRange("Size Run", SizeRunsAssigned_LT."Size Run");
                if SizesAssigned_LT.FindFirst() and (SizesAssigned_LT.Next() = 0) then
                    SalesLine_PT.Validate(Size, SizesAssigned_LT.Size);
            end;
        end;
    end;

    [Scope('OnPrem')]
    procedure GetUnitCost_FN(var SalesLine_PT: Record "Sales Line"; CurrFieldNo_P: Integer; var IsHandled_P: Boolean)
    var
        KeyDataCalcMgt_LC: Codeunit "Key Data Calc. Mgt.";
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

    [Scope('OnPrem')]
    procedure MatrixOpenPrefacing_FN(SalesLine_PT: Record "Sales Line")
    var
        MatrixLine_LT: Record "Sales Line Matrix";
        SalesLineMatrix_LP: Page "Sales Line Matrix";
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

    [Scope('OnPrem')]
    procedure CalcUnitPriceOnChangedShipmentDate(var SalesLine_PT: Record "Sales Line"; var xSalesLine_PT: Record "Sales Line"; CurrFieldNo_P: Integer)
    var
        FashionSetup_LT: Record "Fashion Setup";
    begin
        // beterna SKe 06.08.2019
        // Execute price finding in sales order using shipment date
        if SalesLine_PT."Shipment Date" = xSalesLine_PT."Shipment Date" then
            exit;

        if FashionSetup_LT.Get() then
            if FashionSetup_LT."Sales Price per Shipment Date" then
                SalesLine_PT.UpdateUnitPrice(SalesLine_PT.FieldNo("Shipment Date"));
    end;

    [Scope('OnPrem')]
    procedure CheckAvailabilityInSalesOrderLine_FN(SalesLine_PT: Record "Sales Line"; CurrFieldNo_P: Integer)
    var
        OrderType_LT: Record "Order Type";
        ItemVariant_LT: Record "Item Variant";
        AvailabilityCalcMgt_LC: Codeunit "Availability Calc. Mgt.";
        AvailQty_L: Decimal;
        AvailableQuantityErr: Label 'Die availaible quantity for item %1 variant %2 is %3.', Comment = '%1, %2, %3';
    begin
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

        if SalesLine_PT."Order Type (variable)" = '' then
            exit;

        // beterna CLI 30.04.2020...#1358
        if SalesLine_PT."Shipment Date" = 0D then
            exit;

        if SalesLine_PT."Outstanding Quantity" = 0 then
            exit;
        // ...beterna CLI 30.04.2020

        OrderType_LT.Get(OrderType_LT.Type::Sale, SalesLine_PT."Order Type (variable)");
        if not OrderType_LT."Check Availability" then
            exit;

        ItemVariant_LT.Get(SalesLine_PT."No.", SalesLine_PT."Variant Code");
        Clear(AvailabilityCalcMgt_LC);
        AvailQty_L := AvailabilityCalcMgt_LC.GetVariantAvailability(ItemVariant_LT, SalesLine_PT."Shipment Date", SalesLine_PT."Location Code");

        if SalesLine_PT."Outstanding Quantity" > AvailQty_L then
            Error(AvailableQuantityErr, SalesLine_PT."No.", SalesLine_PT."Variant Code", AvailQty_L);
    end;

    [Scope('OnPrem')]
    procedure ProvManualChange_FN(SalesLine_PT: Record "Sales Line"; NewCommis_P: Decimal) Changed_L: Boolean
    var
        DocCommissionLine_LT: Record "Document Commission Line";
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

    [Scope('OnPrem')]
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

    [Scope('OnPrem')]
    procedure ChangeReturnReason_FN(var SalesLine_PT: Record "Sales Line")
    var
        ReturnReason_LT: Record "Return Reason";
        ReturnReasons_LP: Page "Return Reasons";
        ChangeReturnReasonQst: Label 'Would you like to Change the return reason on the sales lines %1?\Continue.', Comment = '%1';
        CancelledByUserErr: Label 'Canceled by User.';
        ChooseReturnReasonMsg: Label 'Choose Return Reason';
    begin
        // beterna KWE 06.08.2019
        // Orig: TAB37 Sales Line SF 04.05.15
        if not Confirm(ChangeReturnReasonQst, true, SalesLine_PT.Count()) then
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

    [Scope('OnPrem')]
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
                SalesLine_PT."Gross Weight" := ItemVariant_LT."Gross Weight" * SalesLine_PT."Qty. per Unit of Measure";
                SalesLine_PT."Net Weight" := ItemVariant_LT."Net Weight" * SalesLine_PT."Qty. per Unit of Measure";
            end else begin
                SalesLine_PT."Gross Weight" := Item_PT."Gross Weight" * SalesLine_PT."Qty. per Unit of Measure";
                SalesLine_PT."Net Weight" := Item_PT."Net Weight" * SalesLine_PT."Qty. per Unit of Measure";
            end;

    end;

    [Scope('OnPrem')]
    procedure SetModificationFieldsOnSalesLine_FN(var SalesLine_PT: Record "Sales Line")
    begin
        // beterna SKe 06.09.2019
        // Set last modification fields
        SalesLine_PT."Last Modification User ID" := UserId();
        SalesLine_PT."Last Modification Date" := WorkDate();
        SalesLine_PT."Last Modification Time" := Time();

    end;

    [Scope('OnPrem')]
    procedure ResetQuantityInInvoice(SalesLine_PT: Record "Sales Line")
    var
        SalesShipmentLine_LT: Record "Sales Shipment Line";
    begin
        // beterna SKe 09.09.2019
        // Reset "Quantity in Invoice"
        if (SalesLine_PT."Document Type" = SalesLine_PT."Document Type"::Invoice) and (SalesLine_PT."Shipment No." <> '') and (SalesLine_PT."Shipment Line No." <> 0) then begin
            SalesShipmentLine_LT.LockTable();
            if SalesShipmentLine_LT.Get(SalesLine_PT."Shipment No.", SalesLine_PT."Shipment Line No.") then begin
                SalesShipmentLine_LT.Validate("Quantity in Invoice", SalesShipmentLine_LT."Quantity in Invoice" - SalesLine_PT.Quantity);

                if SalesShipmentLine_LT."Quantity in Invoice" < 0 then
                    SalesShipmentLine_LT.Validate("Quantity in Invoice", 0);

                SalesShipmentLine_LT.Modify();
            end;
        end;
    end;

    [Scope('OnPrem')]
    procedure UpdateQuantityInInvoice(SalesLine_PT: Record "Sales Line"; xSalesLine_PT: Record "Sales Line")
    var
        SalesShipmentLine_LT: Record "Sales Shipment Line";
        YouCannotChargeMoreThanErr: Label 'You cannot charge more than %1 units.', Comment = '%1';
        YouCannotChargeLessThanErr: Label 'You cannot charge less than %1 units.', Comment = '%1';
        MustBePositiveErr: Label 'must be positive';
        MustBeNegativeErr: Label 'must be negative';
    begin
        // beterna SKe 09.09.2019
        // Update "Quantity in Invoice"
        if (SalesLine_PT."Document Type" = SalesLine_PT."Document Type"::Invoice) and (SalesLine_PT."Shipment No." <> '') and (SalesLine_PT."Shipment Line No." <> 0) and
              SalesShipmentLine_LT.Get(SalesLine_PT."Shipment No.", SalesLine_PT."Shipment Line No.") then begin
            if SalesShipmentLine_LT.Quantity < 0 then begin
                if SalesLine_PT.Quantity > 0 then
                    SalesLine_PT.FieldError(SalesLine_PT.Quantity, MustBeNegativeErr);
                if (SalesShipmentLine_LT.Quantity + Abs(SalesShipmentLine_LT."Quantity in Invoice" - xSalesLine_PT.Quantity + SalesLine_PT.Quantity)) > 0 then
                    Error(YouCannotChargeLessThanErr,
                      SalesShipmentLine_LT.Quantity + Abs(SalesShipmentLine_LT."Quantity in Invoice" - xSalesLine_PT.Quantity));
            end else begin
                if SalesLine_PT.Quantity < 0 then
                    SalesLine_PT.FieldError(SalesLine_PT.Quantity, MustBePositiveErr);
                if (SalesShipmentLine_LT.Quantity - (SalesShipmentLine_LT."Quantity in Invoice" - xSalesLine_PT.Quantity + SalesLine_PT.Quantity)) < 0 then
                    Error(YouCannotChargeMoreThanErr,
                      SalesShipmentLine_LT.Quantity - (SalesShipmentLine_LT."Quantity in Invoice" - xSalesLine_PT.Quantity));
            end;
            SalesShipmentLine_LT.Validate("Quantity in Invoice", SalesShipmentLine_LT."Quantity in Invoice" - xSalesLine_PT.Quantity + SalesLine_PT.Quantity);
            SalesShipmentLine_LT.Modify();
        end;
    end;

    [Scope('OnPrem')]
    procedure ResetQuantityInCrMemo(SalesLine_PT: Record "Sales Line")
    var
        ReturnReceiptLine_LT: Record "Return Receipt Line";
    begin
        // beterna SKe 10.09.2019
        // Reset "Quantity in Cr. Memo"
        if (SalesLine_PT."Document Type" = SalesLine_PT."Document Type"::"Credit Memo") and (SalesLine_PT."Return Receipt No." <> '') and (SalesLine_PT."Return Receipt Line No." <> 0) then begin
            ReturnReceiptLine_LT.LockTable();
            if ReturnReceiptLine_LT.Get(SalesLine_PT."Return Receipt No.", SalesLine_PT."Return Receipt Line No.") then begin
                ReturnReceiptLine_LT.Validate("Quantity in Cr. Memo", ReturnReceiptLine_LT."Quantity in Cr. Memo" - SalesLine_PT.Quantity);
                if ReturnReceiptLine_LT."Quantity in Cr. Memo" < 0 then
                    ReturnReceiptLine_LT.Validate("Quantity in Cr. Memo", 0);
                ReturnReceiptLine_LT.Modify();
            end;
        end;
    end;

    [Scope('OnPrem')]
    procedure UpdateQuantityInCrMemo(SalesLine_PT: Record "Sales Line"; xSalesLine_PT: Record "Sales Line")
    var
        ReturnReceiptLine_LT: Record "Return Receipt Line";
        YouCannotChargeMoreThanErr: Label 'You cannot charge more than %1 units.', Comment = '%1';
        YouCannotChargeLessThanErr: Label 'You cannot charge less than %1 units.', Comment = '%1';
        MustBePositiveErr: Label 'must be positive';
        MustBeNegativeErr: Label 'must be negative';
    begin
        // beterna SKe 10.09.2019
        // Update "Quantity in Cr. Memo"
        if (SalesLine_PT."Document Type" = SalesLine_PT."Document Type"::"Credit Memo") and (SalesLine_PT."Return Receipt No." <> '') and (SalesLine_PT."Return Receipt Line No." <> 0) and
               ReturnReceiptLine_LT.Get(SalesLine_PT."Return Receipt No.", SalesLine_PT."Return Receipt Line No.")
            then begin
            if ReturnReceiptLine_LT.Quantity < 0 then begin
                if SalesLine_PT.Quantity > 0 then
                    SalesLine_PT.FieldError(SalesLine_PT.Quantity, MustBeNegativeErr);
                if (ReturnReceiptLine_LT.Quantity + Abs(ReturnReceiptLine_LT."Quantity in Cr. Memo" - xSalesLine_PT.Quantity + SalesLine_PT.Quantity)) > 0 then
                    Error(YouCannotChargeLessThanErr,
                      ReturnReceiptLine_LT.Quantity + Abs(ReturnReceiptLine_LT."Quantity in Cr. Memo" - xSalesLine_PT.Quantity));
            end else begin
                if SalesLine_PT.Quantity < 0 then
                    SalesLine_PT.FieldError(SalesLine_PT.Quantity, MustBePositiveErr);
                if (ReturnReceiptLine_LT.Quantity - (ReturnReceiptLine_LT."Quantity in Cr. Memo" - xSalesLine_PT.Quantity + SalesLine_PT.Quantity)) < 0 then
                    Error(YouCannotChargeMoreThanErr,
                      ReturnReceiptLine_LT.Quantity - (ReturnReceiptLine_LT."Quantity in Cr. Memo" - xSalesLine_PT.Quantity));
            end;
            ReturnReceiptLine_LT.Validate("Quantity in Cr. Memo", ReturnReceiptLine_LT."Quantity in Cr. Memo" - xSalesLine_PT.Quantity + SalesLine_PT.Quantity);
            ReturnReceiptLine_LT.Modify();
        end;
    end;

    [Scope('OnPrem')]
    procedure CalcShipmentDate(SalesHeader_PT: Record "Sales Header"; var SalesLine_PT: Record "Sales Line"; var IsHandled_P: Boolean)
    var
        FashionSetup_LT: Record "Fashion Setup";
    begin
        // beterna SKe 10.09.2019
        // Skip shipment date calculation using calendar
        FashionSetup_LT.Get();
        if not FashionSetup_LT."Use Calendar for Sale" then begin
            SalesLine_PT."Shipment Date" := SalesHeader_PT."Shipment Date";
            IsHandled_P := true;
        end;

    end;

    [Scope('OnPrem')]
    procedure CalcGrossSalesPriceForLocationCode(var SalesLine_PT: Record "Sales Line"; xSalesLine_PT: Record "Sales Line")
    var
        SalesPriceCalcFunctions_LC: Codeunit "Sales Price Calc. Functions";
    begin
        // beterna SKe 10.09.2019
        // Get() Gross Sales Price for Location
        if xSalesLine_PT."Location Code" <> SalesLine_PT."Location Code" then
            SalesLine_PT.Validate(SalesLine_PT."Gross Sales Price (LCY)", SalesPriceCalcFunctions_LC.GetGrossSalesPriceForLocation_FN(SalesLine_PT.Type, SalesLine_PT."No.", SalesLine_PT."Variant Code", SalesLine_PT."Location Code", SalesLine_PT."Shipment Date"));
    end;

    [Scope('OnPrem')]
    procedure CalcGrossSalesPriceForShipmentDate(var SalesLine_PT: Record "Sales Line"; xSalesLine_PT: Record "Sales Line")
    var
        SalesPriceCalcFunctions_LC: Codeunit "Sales Price Calc. Functions";
    begin
        // beterna SKe 10.09.2019
        // Get() Gross Sales Price for Shipment Date
        if xSalesLine_PT."Shipment Date" <> SalesLine_PT."Shipment Date" then
            SalesLine_PT.Validate(SalesLine_PT."Gross Sales Price (LCY)", SalesPriceCalcFunctions_LC.GetGrossSalesPriceForLocation_FN(SalesLine_PT.Type, SalesLine_PT."No.", SalesLine_PT."Variant Code", SalesLine_PT."Location Code", SalesLine_PT."Shipment Date"));
    end;

    [Scope('OnPrem')]
    procedure CalcGrossSalesPriceForVariantCode(var SalesLine_PT: Record "Sales Line"; xSalesLine_PT: Record "Sales Line")
    var
        SalesPriceCalcFunctions_LC: Codeunit "Sales Price Calc. Functions";
    begin
        // beterna SKe 10.09.2019
        // Get() Gross Sales Price for Variant Code
        SalesLine_PT.Validate(SalesLine_PT."Gross Sales Price (LCY)", SalesPriceCalcFunctions_LC.GetGrossSalesPriceForLocation_FN(SalesLine_PT.Type, SalesLine_PT."No.", SalesLine_PT."Variant Code", SalesLine_PT."Location Code", SalesLine_PT."Shipment Date"));
    end;

    [Scope('OnPrem')]
    procedure CalcGrossSalesPriceForItemNo(var SalesLine_PT: Record "Sales Line"; xSalesLine_PT: Record "Sales Line")
    var
        SalesPriceCalcFunctions_LC: Codeunit "Sales Price Calc. Functions";
    begin
        // beterna SKe 10.09.2019
        // Get() Gross Sales Price for standard items without variants
        SalesLine_PT.Validate(SalesLine_PT."Gross Sales Price (LCY)", SalesPriceCalcFunctions_LC.GetGrossSalesPriceForLocation_FN(SalesLine_PT.Type, SalesLine_PT."No.", SalesLine_PT."Variant Code", SalesLine_PT."Location Code", SalesLine_PT."Shipment Date"))
    end;

    [Scope('OnPrem')]
    procedure CreateDIMOfLocation(SalesLine_PT: Record "Sales Line")
    var
        DimMgt_LC: Codeunit DimensionManagement;
    begin
        // beterna SKe 11.09.2019
        // DIM of Location
        SalesLine_PT.CreateDim(
              DimMgt_LC.TypeToTableID3(SalesLine_PT.Type), SalesLine_PT."No.",
              Database::Job, SalesLine_PT."Job No.",
              Database::"Responsibility Center", SalesLine_PT."Responsibility Center");

    end;

    [Scope('OnPrem')]
    procedure ResetAmountLCY(var SalesLine_PT: Record "Sales Line")
    begin
        // beterna SKe 11.09.2019
        // Set "Amount (LCY)" to zero if amount/quantity is zero (#745).
        if SalesLine_PT.Amount = 0 then
            SalesLine_PT."Amount (LCY)" := 0;
    end;

    [Scope('OnPrem')]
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
            SalesLine_PT."Amount (LCY)" := Round(CurrExchRate_LT.ExchangeAmtFCYToLCY(Date_L, SalesLine_PT."Currency Code", SalesLine_PT.Amount,
              SalesHeader_LT."Currency Factor"), Currency_LT."Amount Rounding Precision");
            SalesLine_PT."Inv. Discount Amount (LCY)" := Round(CurrExchRate_LT.ExchangeAmtFCYToLCY(Date_L, SalesLine_PT."Currency Code", SalesLine_PT."Inv. Discount Amount",
              SalesHeader_LT."Currency Factor"), Currency_LT."Amount Rounding Precision");
        end else begin
            SalesLine_PT."Amount (LCY)" := Round(SalesLine_PT.Amount, Currency_LT."Amount Rounding Precision");
            SalesLine_PT."Inv. Discount Amount (LCY)" := Round(SalesLine_PT."Inv. Discount Amount", Currency_LT."Amount Rounding Precision");
        end;

    end;

    [Scope('OnPrem')]
    procedure UpdCanceledAmountLCY_FN(var SalesLine_PT: Record "Sales Line"): Decimal
    var
        Currency_LT: Record Currency;
        SalesHeader_LT: Record "Sales Header";
        CurrExchRate_LT: Record "Currency Exchange Rate";
        DiscountAmount_L: Decimal;
        LineAmount_L: Decimal;
        Date_L: Date;
    begin
        // beterna SKe 11.09.2019
        // Update "Canceled Amount (LCY)"
        // aus Sales Line
        if not SalesLine_PT.Canceled then
            exit;
        // instead of: SalesHeader.GetDate()
        SalesHeader_LT.Get(SalesLine_PT."Document Type", SalesLine_PT."Document No.");
        if SalesHeader_LT."Posting Date" <> 0D then
            Date_L := SalesHeader_LT."Posting Date"
        else
            Date_L := WorkDate();

        DiscountAmount_L := Round(Round(SalesLine_PT."Canceled Quantity" * SalesLine_PT."Unit Price", Currency_LT."Amount Rounding Precision")
        *
          SalesLine_PT."Line Discount %" / 100, Currency_LT."Amount Rounding Precision");

        LineAmount_L := Round(SalesLine_PT."Canceled Quantity" * SalesLine_PT."Unit Price", Currency_LT."Amount Rounding Precision") -
          DiscountAmount_L;

        Currency_LT.InitRoundingPrecision();

        if SalesHeader_LT."Currency Code" <> '' then
            SalesLine_PT."Canceled Amount (LCY)" := Round(CurrExchRate_LT.ExchangeAmtFCYToLCY(Date_L, SalesLine_PT."Currency Code", LineAmount_L,
              SalesHeader_LT."Currency Factor"), Currency_LT."Amount Rounding Precision")
        else
            SalesLine_PT."Canceled Amount (LCY)" := Round(LineAmount_L, Currency_LT."Amount Rounding Precision");

    end;

    [Scope('OnPrem')]
    procedure CalcCanceledAmountLCY_FN(SalesLineSave_PT: Record "Sales Line"): Decimal
    var
        Currency_LT: Record Currency;
        SalesHeader_LT: Record "Sales Header";
        CurrExchRate_LT: Record "Currency Exchange Rate";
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
                  SalesLineSave_PT.Quantity) * SalesLineSave_PT."Canceled Quantity", SalesHeader_LT."Currency Factor"),
                  Currency_LT."Amount Rounding Precision"))
            else
                exit(Round((SalesLineSave_PT."Line Amount" / SalesLineSave_PT.Quantity) * SalesLineSave_PT."Canceled Quantity",
                  Currency_LT."Amount Rounding Precision"));
        end else
            exit(0);

    end;

    [Scope('OnPrem')]
    procedure CalcRealizedGrossSalesPrice_FN(var SalesLine_PT: Record "Sales Line")
    var
        Currency_LT: Record Currency;
        SalesHeader_LT: Record "Sales Header";
        CurrExchRate_LT: Record "Currency Exchange Rate";
        RealizedSalesLineAmount_L: Decimal;
        Date_L: Date;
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
            SalesLine_PT."Discount Amount Gross (LCY)" := SalesLine_PT."Line Discount Amount" + SalesLine_PT."Inv. Discount Amount";
        end else begin
            RealizedSalesLineAmount_L := SalesLine_PT."Line Amount" * (1 + SalesLine_PT."VAT %" / 100);
            SalesLine_PT."Discount Amount Gross (LCY)" := Round((SalesLine_PT."Line Discount Amount" + SalesLine_PT."Inv. Discount Amount") * (1 + SalesLine_PT."VAT %" / 100));
        end;

        if SalesLine_PT.Quantity <> 0 then
            SalesLine_PT."Realized Gross Sales Price (L." := Round(RealizedSalesLineAmount_L / SalesLine_PT.Quantity)
        else
            SalesLine_PT."Realized Gross Sales Price (L." := 0;

        // BEDAV LT 20.04.15 Wenn Währung <> '' dann in MW umrechnen
        if SalesHeader_LT."Currency Code" <> '' then begin
            Currency_LT.Get(SalesHeader_LT."Currency Code");
            Currency_LT.InvoiceRoundingDirection();
            SalesLine_PT."Discount Amount Gross (LCY)" :=
              Round(
                CurrExchRate_LT.ExchangeAmtFCYToLCY(
                  Date_L, SalesHeader_LT."Currency Code",
                  SalesLine_PT."Discount Amount Gross (LCY)", SalesHeader_LT."Currency Factor"),
                  Currency_LT."Amount Rounding Precision");

            SalesLine_PT."Realized Gross Sales Price (L." :=
              Round(
                CurrExchRate_LT.ExchangeAmtFCYToLCY(
                  Date_L, SalesHeader_LT."Currency Code",
                  SalesLine_PT."Realized Gross Sales Price (L.", SalesHeader_LT."Currency Factor"),
                  Currency_LT."Amount Rounding Precision");

        end;
    end;

    [Scope('OnPrem')]
    procedure SetBlockOrderQuantity(var SalesLine_PT: Record "Sales Line")
    var
        SalesHeader_LT: Record "Sales Header";
    begin
        // beterna SKe 17.09.2019
        // Set block order quantity
        SalesHeader_LT.Get(SalesLine_PT."Document Type", SalesLine_PT."Document No.");
        if SalesHeader_LT."Block Order" then
            SalesLine_PT."Block Order Quantity" := SalesLine_PT.Quantity;

    end;

    [Scope('OnPrem')]
    procedure VerifyFashionAttributes_FN(var SalesLine_PT: Record "Sales Line"; CalledByFieldNo_P: Integer)
    var
        ItemVariant_LT: Record "Item Variant";
        ColoursAssigned_LT: Record "Colours Assigned";
        Item_LT: Record Item;
    begin
        // Get() Size Run, Size, Colour, Item Variant for given attributes
        if not (SalesLine_PT.Type = SalesLine_PT.Type::Item) then
            exit;

        if SalesLine_PT."No." = '' then
            exit;

        if SalesLine_PT."Ident Numbers Type" = SalesLine_PT."Ident Numbers Type"::Default then
            exit;

        case true of
            CalledByFieldNo_P in [SalesLine_PT.FieldNo("Variant Code"), SalesLine_PT.FieldNo("EAN-Code")]:
                if SalesLine_PT."Variant Code" <> '' then begin
                    ItemVariant_LT.Get(SalesLine_PT."No.", SalesLine_PT."Variant Code");
                    SalesLine_PT."Size Run" := ItemVariant_LT."Size Run";
                    SalesLine_PT.Size := ItemVariant_LT.Size;
                    SalesLine_PT.Colour := ItemVariant_LT.Colour;
                    SalesLine_PT.Validate("Size Run");
                    SalesLine_PT.Validate(Size);
                    SalesLine_PT.Validate(Colour);
                end else begin
                    SalesLine_PT.Validate("Size Run", '');
                    SalesLine_PT.Validate(Size, '');
                    SalesLine_PT.Validate(Colour, '');
                end;
            (CalledByFieldNo_P = SalesLine_PT.FieldNo("Size Run")) or
            (CalledByFieldNo_P = SalesLine_PT.FieldNo(Size)) or
            (CalledByFieldNo_P = SalesLine_PT.FieldNo(Colour)):
                begin
                    if (SalesLine_PT."Size Run" <> '') and (SalesLine_PT.Size <> '') and (SalesLine_PT.Colour <> '') then begin
                        GetItemVariant_FN(ItemVariant_LT, SalesLine_PT."No.", SalesLine_PT."Size Run", SalesLine_PT.Size,
                          SalesLine_PT.Colour, true);
                        if ItemVariant_LT.Code <> SalesLine_PT."Variant Code" then
                            SalesLine_PT.Validate("Variant Code", ItemVariant_LT.Code);
                    end else
                        if SalesLine_PT."Variant Code" <> '' then
                            SalesLine_PT.Validate("Variant Code", '');

                    SalesLine_PT.UpdateUnitPrice(CalledByFieldNo_P);

                    if CalledByFieldNo_P = SalesLine_PT.FieldNo(Colour) then
                        if SalesLine_PT.Colour <> '' then begin
                            ColoursAssigned_LT.Get(SalesLine_PT."No.", SalesLine_PT.Colour);
                            SalesLine_PT."Colour Description" := ColoursAssigned_LT."Colour Description";
                        end else
                            SalesLine_PT."Colour Description" := '';
                end;
        end;
        // beterna SFI 09.07.18 Check if item is assigned to order season
        CheckSeasonInSalesLine(SalesLine_PT, true);
        // beterna MTH 27.07.18 Set weight fields for item/item variant #1158
        Item_LT.Get(SalesLine_PT."No.");
        GetWeights_FN(SalesLine_PT, Item_LT);

    end;

    [Scope('OnPrem')]
    procedure SetEANCode(var SalesLine_PT: Record "Sales Line"; xSalesLine_PT: Record "Sales Line")
    begin
        // beterna SKe 17.09.2019
        // Set EAN code for item variant
        if SalesLine_PT."Variant Code" <> xSalesLine_PT."Variant Code" then
            SalesLine_PT."EAN-Code" := '';

        GetEAN_FN(SalesLine_PT);

    end;

    [Scope('OnPrem')]
    procedure InitOutstandingAmount_FN(var SalesLine_PT: Record "Sales Line"; Currency_PT: Record Currency)
    begin
        // beterna SKe 18.09.2019
        // Calc FN outstanding amount fields
        if SalesLine_PT.Quantity = 0 then begin
            SalesLine_PT."Net Outstanding Amount" := 0;
            SalesLine_PT."Net Outstanding Amount (LCY)" := 0;
        end else
            SalesLine_PT.Validate(
              SalesLine_PT."Net Outstanding Amount",
              Round(
                SalesLine_PT.Amount * SalesLine_PT."Outstanding Quantity" / SalesLine_PT.Quantity,
                Currency_PT."Amount Rounding Precision"));
    end;

    [Scope('OnPrem')]
    procedure CopyFromItem_FN(var SalesLine_PT: Record "Sales Line"; Item_PT: Record Item)
    begin
        // beterna SKe 18.09.2019
        // Copy attributes from item
        SalesLine_PT.Season := Item_PT.Season;
        SalesLine_PT.Validate(SalesLine_PT."Ident Numbers Type", Item_PT."Ident Numbers Type");
        SalesLine_PT."No. 2" := Item_PT."No. 2";
        SalesLine_PT."Label Price (LCY)" := Item_PT."Label Price (LCY)";
        SalesLine_PT.Brand := Item_PT.Brand;
        SalesLine_PT.Division := Item_PT.Division;
        SalesLine_PT."Main Waregroup" := Item_PT."Main Waregroup";
        SalesLine_PT.FDim1 := Item_PT.FDim1;
        SalesLine_PT.FDim2 := Item_PT.FDim2;
        SalesLine_PT.FDim3 := Item_PT.FDim3;
        SalesLine_PT.FDim4 := Item_PT.FDim4;
        SalesLine_PT.FDim5 := Item_PT.FDim5;
        SalesLine_PT.FDim6 := Item_PT.FDim6;
        SalesLine_PT.FDim7 := Item_PT.FDim7;
        SalesLine_PT.FDim8 := Item_PT.FDim8;
        SalesLine_PT.FDim9 := Item_PT.FDim9;
        SalesLine_PT.FDim10 := Item_PT.FDim10;

    end;

    [Scope('OnPrem')]
    procedure CallSetIsInnerCompanyPosting(var SalesLine_PT: Record "Sales Line")
    var
        SalesHeader_LT: Record "Sales Header";
        InnercompanyPostingMgt_LC: Codeunit "Innercompany Posting Mgt.";
    begin
        // beterna SKe 18.09.2019
        // Set inner company fields
        SalesHeader_LT.Get(SalesLine_PT."Document Type", SalesLine_PT."Document No.");
        InnercompanyPostingMgt_LC.SetIsInnerCompanyPostingOnSalesLine(SalesHeader_LT, SalesLine_PT, 1);

    end;

    [Scope('OnPrem')]
    procedure GetUnitPriceForReturnOrder(var SalesLine_PT: Record "Sales Line"; var IsHandled_P: Boolean)
    begin
        // beterna SKe 18.09.2019
        // Get() unit price for sales return order from last posted invoice
        IsHandled_P := false;
        if (SalesLine_PT."Document Type" = SalesLine_PT."Document Type"::"Return Order") and (SalesLine_PT."Variant Code" <> '') then
            if FindLastInvoicePrice_FN(SalesLine_PT) then
                IsHandled_P := true;

    end;

    [Scope('OnPrem')]
    procedure SetWholeDiscountOnSalesLine(var SalesLine_PT: Record "Sales Line"; SalesHeader_PT: Record "Sales Header"; var IsHandled_P: Boolean)
    begin
        // beterna SKe 19.09.2019
        // Set "whole discount" and skip discount finding
        IsHandled_P := false;
        if (SalesHeader_PT."Whole Discount %" <> 0) and (SalesLine_PT."Price from Sls. Inv. No." = '') then begin
            SalesLine_PT."Line Discount %" := SalesHeader_PT."Whole Discount %";
            IsHandled_P := true;
        end;

    end;

    [Scope('OnPrem')]
    procedure SkipUpdateDates(var IsHandled_P: Boolean)
    var
        FashionSetup_LT: Record "Fashion Setup";
        FashionSetupMgt_LC: Codeunit "Fashion Setup Mgt.";
    begin
        // beterna SKe 19.09.2019
        // Skip date updates in sales order
        IsHandled_P := false;
        FashionSetupMgt_LC.GetFashionSetup(FashionSetup_LT);
        if not FashionSetup_LT."Use Calendar for Sale" then
            IsHandled_P := true;
    end;

    [Scope('OnPrem')]
    procedure CheckSeasonInSalesLine(SalesLine_PT: Record "Sales Line"; ThrowError_P: Boolean): Boolean
    var
        ColoursAssigned_LT: Record "Colours Assigned";
        SeasonColour_LT: Record "Season Colour";
        SalesHeaderFunctions_LC: Codeunit "Sales Header Functions";
        ColourFromItemNotAssignedToOrderSeasonErr: Label 'The colour "%1" from item "%2" is not assigned to order season "%3".', Comment = '%1 %2 %3';
    begin
        // Fashion beterna SFI 09.07.18
        // Check if item is assigned to order season
        if not SalesHeaderFunctions_LC.CheckSeasonColour(1, SalesLine_PT."Order Type (variable)") then
            exit(true);

        if SalesLine_PT."Document Type" <> SalesLine_PT."Document Type"::Order then
            exit(true);

        if SalesLine_PT.Type <> SalesLine_PT.Type::Item then
            exit(true);

        if SalesLine_PT."No." = '' then
            exit(true);

        if SalesLine_PT.Colour = '' then
            exit(true);

        if SalesLine_PT."Order Season" = '' then
            exit(true);

        ColoursAssigned_LT.Get(SalesLine_PT."No.", SalesLine_PT.Colour);
        if ColoursAssigned_LT.NOS then
            exit(true);

        if not SeasonColour_LT.Get(SalesLine_PT."No.", SalesLine_PT.Colour, SalesLine_PT."Order Season") then begin
            if ThrowError_P then
                Error(ColourFromItemNotAssignedToOrderSeasonErr, SalesLine_PT.Colour, SalesLine_PT."No.", SalesLine_PT."Order Season");
            exit(false);
        end;

        exit(true);
    end;

    [Scope('OnPrem')]
    procedure OnAfterCreateDimTableIDs_FN(var SalesLine: Record "Sales Line"; CallingFieldNo: Integer; var TableID: array[10] of Integer; var No: array[10] of Code[20])
    begin
        // beterna KWE 24.01.2020
        // Übernommen aus TAB37 - CreateDim().
        // Für DIM vom Lagerort
        TableID[4] := Database::Location;
        No[4] := SalesLine."Location Code";
    end;
}

