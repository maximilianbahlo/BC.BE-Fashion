codeunit 5079403 "Purchase Line Functions"
{
    // beterna USC 01.02.2018 - Objekt angelegt
    // beterna USC 01.02.2018 - Quellcode aus T39 in BeforeUpdateDirectUnitCost_FN
    // beterna USC 02.02.2018 - Quellcode aus C90 in BeforeInsertReturnShptLineFromReturnShptHeader_FN
    // beterna MTH 15.05.18 #1134
    // beterna KWE 25.07.2019 - Fkt. "ShowUnpostedInvoiceLines" aus PAG137 übernommen
    // beterna CLI 06.08.2019 - Code-Isolierung: FN-Funktionen aus TAB39 "Purchase Line" ausgelagert
    // beterna CLI 07.08.2019 - Code-Isolierung: FN-Funktionen aus TAB39 "Purchase Line" ausgelagert


    trigger OnRun()
    begin
    end;

    [Scope('OnPrem')]
    procedure BeforeUpdateDirectUnitCost_FN(var PurchaseLine_PT: Record "Purchase Line")
    begin
        if not CheckItemExists_FN(PurchaseLine_PT) then begin // beterna CLI 06.08.2019
            PurchaseLine_PT.UpdateUnitCost();
            PurchaseLine_PT.UpdateAmounts();
            exit;
        end;
    end;

    [Scope('OnPrem')]
    procedure AfterUpdateDirectUnitCost_FN(var PurchLine_PT: Record "Purchase Line"; xPurchLine_PT: Record "Purchase Line"; CalledByFieldNo_P: Integer; CurrFieldNo_P: Integer)
    begin
        //beterna MTH 15.05.18 #1134
        if (CalledByFieldNo_P = PurchLine_PT.FieldNo("Return Reason Code")) and (not PurchLine_PT.IsTemporary()) then begin
            // Do not replace unit cost wenn unit cost is defined by return reason code
            PurchLine_PT.Validate("Direct Unit Cost", xPurchLine_PT."Direct Unit Cost");
            PurchLine_PT.Validate("Line Discount %", xPurchLine_PT."Line Discount %");
        end;
    end;

    [Scope('OnPrem')]
    procedure ShowUnpostedInvoiceLines(PurchRcptLine_PT: Record "Purch. Rcpt. Line")
    var
        PurchLine_LT: Record "Purchase Line";
    begin
        // beterna KWE 25.07.2019
        // Übernommen aus PAG137
        PurchLine_LT.Reset();
        PurchLine_LT.SetCurrentKey("Document Type", "Receipt No.", "Receipt Line No.");
        PurchLine_LT.SetRange("Document Type", PurchLine_LT."Document Type"::Invoice);
        PurchLine_LT.SetRange("Receipt No.", PurchRcptLine_PT."Document No.");
        PurchLine_LT.SetRange("Receipt Line No.", PurchRcptLine_PT."Line No.");
        Page.RunModal(0, PurchRcptLine_PT);
    end;

    [Scope('OnPrem')]
    procedure InitRecord_FN(var PurchaseLine_PT: Record "Purchase Line"; PurchHeader_PT: Record "Purchase Header")
    var
        BrandsAssi_LT: Record "Brands Assigned";
        Season_LT: Record Season;
    begin
        // beterna CLI 06.08.2019 aus TAB39 Purchase Line
        GetPurchHeader(PurchaseLine_PT, PurchHeader_PT);
        PurchaseLine_PT."Buy-from Vendor No." := PurchHeader_PT."Buy-from Vendor No.";
        PurchaseLine_PT."Currency Code" := PurchHeader_PT."Currency Code";
        PurchaseLine_PT."Expected Receipt Date" := PurchHeader_PT."Expected Receipt Date";
        PurchaseLine_PT."Due Date" := PurchHeader_PT."Due Date";
        PurchaseLine_PT."Shortcut Dimension 1 Code" := PurchHeader_PT."Shortcut Dimension 1 Code";
        PurchaseLine_PT."Shortcut Dimension 2 Code" := PurchHeader_PT."Shortcut Dimension 2 Code";
        PurchaseLine_PT."Dimension Set ID" := PurchHeader_PT."Dimension Set ID";
        PurchaseLine_PT."Location Code" := PurchHeader_PT."Location Code";
        PurchaseLine_PT."Transaction Type" := PurchHeader_PT."Transaction Type";
        PurchaseLine_PT."Transport Method" := PurchHeader_PT."Transport Method";
        PurchaseLine_PT."Pay-to Vendor No." := PurchHeader_PT."Pay-to Vendor No.";
        PurchaseLine_PT."Gen. Bus. Posting Group" := PurchHeader_PT."Gen. Bus. Posting Group";
        PurchaseLine_PT."VAT Bus. Posting Group" := PurchHeader_PT."VAT Bus. Posting Group";
        PurchaseLine_PT."Entry Point" := PurchHeader_PT."Entry Point";
        PurchaseLine_PT."Area" := PurchHeader_PT.Area;
        PurchaseLine_PT."Transaction Specification" := PurchHeader_PT."Transaction Specification";
        PurchaseLine_PT."Tax Area Code" := PurchHeader_PT."Tax Area Code";
        PurchaseLine_PT."Tax Liable" := PurchHeader_PT."Tax Liable";
        PurchaseLine_PT."Responsibility Center" := PurchHeader_PT."Responsibility Center";
        PurchaseLine_PT."Requested Receipt Date" := PurchHeader_PT."Requested Receipt Date";
        PurchaseLine_PT."Promised Receipt Date" := PurchHeader_PT."Promised Receipt Date";
        PurchaseLine_PT."Inbound Whse. Handling Time" := PurchHeader_PT."Inbound Whse. Handling Time";
        PurchaseLine_PT."Order Date" := PurchHeader_PT."Order Date";
        PurchaseLine_PT."Order Type (fix)" := PurchHeader_PT."Order Type (fix)";
        PurchaseLine_PT.Season := PurchHeader_PT."Order Season";
        PurchaseLine_PT."Order Season" := PurchHeader_PT."Order Season";
        PurchaseLine_PT."Purchase Type" := PurchHeader_PT."Purchase Type";
        if PurchaseLine_PT.Type = PurchaseLine_PT.Type::Item then begin
            BrandsAssi_LT.Reset();
            BrandsAssi_LT.SetRange("Vendor No.", PurchaseLine_PT."Buy-from Vendor No.");
            if BrandsAssi_LT.Find('-') and (BrandsAssi_LT.Next() = 0) then
                PurchaseLine_PT.Brand := BrandsAssi_LT."Brand Code";
            if Season_LT.Get(PurchHeader_PT."Order Season") then
                PurchaseLine_PT."Season Type" := Season_LT."Season Type";
        end;

    end;

    [Scope('OnPrem')]
    procedure CheckItemExists_FN(PurchaseLine_PT: Record "Purchase Line"): Boolean
    var
        Item_LT: Record Item;
    begin
        // beterna CLI 06.08.2019 aus TAB39 Purchase Line
        if (PurchaseLine_PT.Type <> PurchaseLine_PT.Type::Item) or ((PurchaseLine_PT.Type = PurchaseLine_PT.Type::Item) and (PurchaseLine_PT."No." <> '') and Item_LT.Get(PurchaseLine_PT."No.")) then
            exit(true)
        else
            exit(false);
    end;

    [Scope('OnPrem')]
    procedure CalcGrossSalesPriceForDirectUnitCost(var PurchaseLine_PT: Record "Purchase Line"; CurrFieldNo: Integer)
    begin
        // beterna SKe 16.01.2020
        // Calc Gross Sales Price
        if (PurchaseLine_PT.Type = PurchaseLine_PT.Type::Item) and (CurrFieldNo = PurchaseLine_PT.FieldNo(PurchaseLine_PT."Direct Unit Cost")) then
            CalcGrossSalesPrice_FN(PurchaseLine_PT);
    end;

    [Scope('OnPrem')]
    procedure CalcGrossSalesPrice_FN(var PurchaseLine_PT: Record "Purchase Line")
    var
        SalesPriceCalcFunctions_LC: Codeunit "Sales Price Calc. Functions";
    begin
        // beterna CLI 06.08.2019 aus TAB39 Purchase Line
        // beterna MTH 26.07.18 Analaog T37
        Clear(SalesPriceCalcFunctions_LC);
        PurchaseLine_PT.Validate("Gross Sales Price (LCY)", SalesPriceCalcFunctions_LC.GetGrossSalesPriceForLocation_FN(PurchaseLine_PT.Type,
                                                                                                                       PurchaseLine_PT."No.",
                                                                                                                       PurchaseLine_PT."Variant Code",
                                                                                                                       PurchaseLine_PT."Location Code",
                                                                                                                       PurchaseLine_PT."Expected Receipt Date"));
    end;

    [Scope('OnPrem')]
    procedure CalculateProfitForNo(var PurchaseLine_PT: Record "Purchase Line")
    begin
        // beterna SKe 16.01.2020
        // Calc Gross Sales Profit for No.
        if PurchaseLine_PT.Type <> PurchaseLine_PT.type::" " then
            CalculateProfit_FN(PurchaseLine_PT);
    end;

    [Scope('OnPrem')]
    procedure CalculateProfit_FN(var PurchaseLine_PT: Record "Purchase Line")
    begin
        // beterna CLI 06.08.2019 aus TAB39 Purchase Line
        // Calc Gross Sales Profit
        if PurchaseLine_PT."Gross Sales Price (LCY)" = 0 then
            PurchaseLine_PT."Gross Sales Profit %" := 0
        else
            PurchaseLine_PT."Gross Sales Profit %" := Round((PurchaseLine_PT."Gross Sales Price (LCY)" - PurchaseLine_PT."Unit Cost (LCY)") / PurchaseLine_PT."Gross Sales Price (LCY)" * 100, 0.1);
    end;

    [Scope('OnPrem')]
    procedure VendorOversizeSurcharge_FN(var PurchaseLine_PT: Record "Purchase Line"; PurchaseHeader_PT: Record "Purchase Header")
    var
        VendorOversize_LT: Record "Vendor Oversizes";
    begin
        // beterna CLI 06.08.2019 aus TAB39 Purchase Line
        if (PurchaseLine_PT."Size Run" <> '') and (PurchaseLine_PT.Size <> '') then begin
            GetPurchHeader(PurchaseLine_PT, PurchaseHeader_PT);
            VendorOversize_LT.SetRange("Vendor No.", PurchaseLine_PT."Buy-from Vendor No.");
            VendorOversize_LT.SetRange("Size Run", PurchaseLine_PT."Size Run");
            VendorOversize_LT.SetRange(Size, PurchaseLine_PT.Size);
            VendorOversize_LT.SetFilter("Oversize Charge %", '>0');
            if VendorOversize_LT.FindFirst() then
                PurchaseLine_PT."Direct Unit Cost" := PurchaseLine_PT."Direct Unit Cost" * (1 + VendorOversize_LT."Oversize Charge %" / 100);
        end;
    end;

    [Scope('OnPrem')]
    procedure CheckChangeConsiInvLine_FN(PurchaseLine_PT: Record "Purchase Line"; CurrFieldNo_P: Integer)
    var
        ConsiInvEntries_LT: Record "Consignment Invoice Entry";
        ConsignmentEntriesExistErr: Label 'Changing is not allowed, because consignment entries exists.';
    begin
        // beterna CLI 06.08.2019 aus TAB39 Purchase Line
        if not ((PurchaseLine_PT."Document Type" = PurchaseLine_PT."Document Type"::Invoice) and (PurchaseLine_PT."Purchase Type" = PurchaseLine_PT."Purchase Type"::"Consigned Goods") and
            (CurrFieldNo_P = PurchaseLine_PT.FieldNo(PurchaseLine_PT.Quantity))) then
            exit;

        ConsiInvEntries_LT.Reset();
        ConsiInvEntries_LT.SetRange("Document Type", PurchaseLine_PT."Document Type");
        ConsiInvEntries_LT.SetRange("Document No.", PurchaseLine_PT."Document No.");
        ConsiInvEntries_LT.SetRange("Document Line No.", PurchaseLine_PT."Line No.");
        if not ConsiInvEntries_LT.IsEmpty() then
            Error(ConsignmentEntriesExistErr);

    end;

    [Scope('OnPrem')]
    procedure ExplodeLot_FN(var PurchLine_PT: Record "Purchase Line")
    var
        LotHead_LT: Record "Lot Header";
        NewPurchLine_LT: Record "Purchase Line";
        TempPurchLine_LT: Record "Purchase Line" temporary;
        PurchaseLineCopy_LT: Record "Purchase Line";
        LotDetailLine_LT: Record "Lot Detail Line";
        FirstLineUpdate_L: Boolean;
        LineNo_L: Integer;
    begin
        // beterna CLI 06.08.2019 aus TAB39 Purchase Line
        // BEDAV THK 14.04.16
        if (PurchLine_PT."Lot Code" <> '') and (PurchLine_PT.Size = '') then begin
            LotHead_LT.Get(PurchLine_PT."No.", PurchLine_PT."Lot Code");
            LotDetailLine_LT.Reset();
            LotDetailLine_LT.SetRange("Item No.", PurchLine_PT."No.");
            LotDetailLine_LT.SetRange("Lot Code", PurchLine_PT."Lot Code");
            if LotDetailLine_LT.FindSet() then begin
                FirstLineUpdate_L := true;
                LineNo_L := PurchLine_PT."Line No.";
                TempPurchLine_LT := PurchLine_PT;
                PurchaseLineCopy_LT := PurchLine_PT;
                repeat
                    if LotDetailLine_LT.Quantity <> 0 then
                        if FirstLineUpdate_L then begin
                            PurchaseLineCopy_LT.Validate("Variant Code", LotDetailLine_LT."Variant Code");
                            PurchaseLineCopy_LT."Lot Code" := LotHead_LT."Lot Code";
                            PurchaseLineCopy_LT."Lot Quantity" := 1;
                            PurchaseLineCopy_LT.Validate("Lot Quantity (Base)", LotDetailLine_LT.Quantity);
                            PurchaseLineCopy_LT.Validate(Quantity, LotDetailLine_LT.Quantity);
                            PurchLine_PT := PurchaseLineCopy_LT;
                            FirstLineUpdate_L := false
                        end else begin
                            LineNo_L += 10;
                            NewPurchLine_LT := TempPurchLine_LT;
                            NewPurchLine_LT."Line No." := LineNo_L;
                            NewPurchLine_LT.Validate("Variant Code", LotDetailLine_LT."Variant Code");
                            NewPurchLine_LT."Lot Code" := LotHead_LT."Lot Code";
                            NewPurchLine_LT."Lot Quantity" := 1;
                            NewPurchLine_LT.Validate("Lot Quantity (Base)", LotDetailLine_LT.Quantity);
                            NewPurchLine_LT.Validate(Quantity, LotDetailLine_LT.Quantity);
                            while not NewPurchLine_LT.Insert() do begin
                                LineNo_L += 10;
                                NewPurchLine_LT."Line No." := LineNo_L;
                            end;
                        end;
                until LotDetailLine_LT.Next() = 0;
            end;
        end;
    end;

    [Scope('OnPrem')]
    procedure RemoveLotCode_FN(var PurchLine_PT: Record "Purchase Line")
    var
        PurchLine_LT: Record "Purchase Line";
        PurchLine2_LT: Record "Purchase Line";
    begin
        // beterna CLI 06.08.2019 aus TAB39 Purchase Line
        PurchLine_LT.Reset();
        PurchLine_LT.SetRange("Document Type", PurchLine_PT."Document Type");
        PurchLine_LT.SetRange("Document No.", PurchLine_PT."Document No.");
        PurchLine_LT.SetRange(Type, PurchLine_LT.Type::Item);
        PurchLine_LT.SetRange("No.", PurchLine_PT."No.");
        PurchLine_LT.SetRange("Lot Code", PurchLine_PT."Lot Code");
        PurchLine_LT.SetFilter("Line No.", '<>%1', PurchLine_PT."Line No.");
        if PurchLine_LT.Find('-') then
            repeat
                PurchLine2_LT.Get(PurchLine_LT."Document Type", PurchLine_LT."Document No.", PurchLine_LT."Line No.");
                PurchLine2_LT."Lot Code" := '';
                PurchLine2_LT."Lot Quantity" := 0;
                PurchLine2_LT."Lot Quantity (Base)" := 0;
                PurchLine2_LT.Modify();
            until PurchLine_LT.Next() = 0;
    end;

    [Scope('OnPrem')]
    procedure UpdateLotQuantity_FN(var PurchLine_PT: Record "Purchase Line")
    var
        PurchLine_LT: Record "Purchase Line";
    begin
        // beterna CLI 06.08.2019 aus TAB39 Purchase Line
        PurchLine_LT.Reset();
        PurchLine_LT.SetRange("Document Type", PurchLine_PT."Document Type");
        PurchLine_LT.SetRange("Document No.", PurchLine_PT."Document No.");
        PurchLine_LT.SetRange(Type, PurchLine_LT.Type::Item);
        PurchLine_LT.SetRange("No.", PurchLine_PT."No.");
        PurchLine_LT.SetRange("Lot Code", PurchLine_PT."Lot Code");
        //PurchLine_LT.SETFILTER("Line No.",'<>%1',PurchLine_PT."Line No.");  // beterna FD 19.07.18 #1176
        PurchLine_LT.SetRange("Location Code", PurchLine_PT."Location Code");
        //PurchLine_LT.SETRANGE(Colour,PurchLine_PT.Colour);  // beterna FD 19.07.18 #1176
        if PurchLine_LT.Find('-') then
            repeat
                // beterna FD 19.07.18 #1176...
                PurchLine_LT."Lot Quantity" := PurchLine_PT."Lot Quantity";
                PurchLine_LT.Validate(Quantity, PurchLine_LT."Lot Quantity (Base)" * PurchLine_LT."Lot Quantity");
                //PurchLine_LT.VALIDATE("Lot Quantity",PurchLine_PT."Lot Quantity");
                // ...beterna FD 19.07.18
                PurchLine_LT.Modify();
            until PurchLine_LT.Next() = 0;
        PurchLine_PT.Get(PurchLine_PT."Document Type", PurchLine_PT."Document No.", PurchLine_PT."Line No.");  // beterna FD 19.07.18 #1176

    end;


    [Scope('OnPrem')]
    procedure DeleteReservEntryLine_FN(PurchLine_PT: Record "Purchase Line")
    var
        ReservLine_LT: Record "Reservation Entry";
        FashionSetup_LT: Record "Fashion Setup";
    begin
        // beterna CLI 06.08.2019 aus TAB39 Purchase Line
        if FashionSetup_LT.CheckIfReservationIsDisabled() then
            exit;

        ReservLine_LT.Reset();
        ReservLine_LT.SetCurrentKey("Source Type", "Source Subtype", "Source ID", "Source Batch Name", "Source Prod. Order Line",
                                    "Source Ref. No.", "Reservation Status", "Expected Receipt Date");
        ReservLine_LT.SetRange("Source Type", Database::"Purchase Line");
        ReservLine_LT.SetRange("Source Subtype", PurchLine_PT."Document Type");
        ReservLine_LT.SetRange("Source ID", PurchLine_PT."Document No.");
        ReservLine_LT.SetRange("Source Batch Name", '');
        ReservLine_LT.SetRange("Source Prod. Order Line", 0);
        ReservLine_LT.SetRange("Source Ref. No.", PurchLine_PT."Line No.");
        if not ReservLine_LT.IsEmpty() then
            ReservLine_LT.DeleteAll();
    end;

    [Scope('OnPrem')]
    procedure CheckItemVariantExists_FN(var ItemVariant_PT: Record "Item Variant"; ItemNo_P: Code[20]; SizeRunCode_P: Code[10]; SizeCode_P: Code[10]; ColourCode_P: Code[35]; ThrowError_P: Boolean): Boolean
    var
        MultipleVariantsExistErr: Label 'There are multiple variants for %1 %2, %3 %4, %5 %6, %7 %8.', Comment = '%1 %2 %3 %4 %5 %6 %7 %8';
        ItemVariantNotExistErr: Label 'Item Variant %1 %2 %3 %4 not existing.', Comment = '%1 %2 %3 %4';
    begin
        // beterna CLI 07.08.2019 aus TAB39 Purchase Line
        // Fashion BEDAV FD 29.04.16 Colour_P Code10 -> Code35
        ItemVariant_PT.Reset();
        ItemVariant_PT.SetCurrentKey("Item No.", "Size Run", Size, Colour);
        ItemVariant_PT.SetRange("Item No.", ItemNo_P);
        ItemVariant_PT.SetRange("Size Run", SizeRunCode_P);
        ItemVariant_PT.SetRange(Size, SizeCode_P);
        ItemVariant_PT.SetRange(Colour, ColourCode_P);
        if ThrowError_P then begin
            if not ItemVariant_PT.FindFirst() then
                Error(ItemVariantNotExistErr, ItemNo_P, SizeRunCode_P, SizeCode_P, ColourCode_P);
            if ItemVariant_PT.Next() <> 0 then
                Error(MultipleVariantsExistErr, ItemVariant_PT.FieldCaption("Item No."), ItemVariant_PT."Item No.",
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
    procedure GetEAN_FN(var PurchaseLine_PT: Record "Purchase Line"): Boolean
    var
        EAN_LT: Record EAN;
    begin
        // beterna CLI 07.08.2019 aus TAB39 Purchase Line
        if ((PurchaseLine_PT."Ident Numbers Type" <> PurchaseLine_PT."Ident Numbers Type"::Default) and (PurchaseLine_PT."Variant Code" = '')) or (PurchaseLine_PT.Type <> PurchaseLine_PT.Type::Item) then
            exit;
        // BEDAV SF 22.02.16...
        if EAN_LT.GetEAN_FN(PurchaseLine_PT."No.", PurchaseLine_PT."Variant Code", EAN_LT) then
            PurchaseLine_PT."EAN-Code" := EAN_LT.Code

    end;

    [Scope('OnPrem')]
    procedure GetSingleFashionAttributes_FN(var PurchLine_PT: Record "Purchase Line")
    var
        ColoursAssigned_LT: Record "Colours Assigned";
        SizeRunsAssigned_LT: Record "Size Runs Assigned";
        ItemVariant_LT: Record "Item Variant";
        SizesAssi_LT: Record "Sizes Assigned";
    begin
        // beterna CLI 07.08.2019 aus TAB39 Purchase Line
        if (PurchLine_PT.Type <> PurchLine_PT.Type::Item) or (PurchLine_PT."No." = '') then
            exit;

        ItemVariant_LT.Reset();
        ItemVariant_LT.SetRange("Item No.", PurchLine_PT."No.");
        if ItemVariant_LT.Find('-') and (ItemVariant_LT.Next() = 0) then
            PurchLine_PT.Validate("Variant Code", ItemVariant_LT.Code)
        else begin
            ColoursAssigned_LT.Reset();
            ColoursAssigned_LT.SetRange("Item No.", PurchLine_PT."No.");
            if ColoursAssigned_LT.Find('-') and (ColoursAssigned_LT.Next() = 0) then begin
                PurchLine_PT.Validate(Colour, ColoursAssigned_LT."Colour Code");
                PurchLine_PT."Colour Description" := ColoursAssigned_LT."Colour Description";
                PurchLine_PT."Statistic Colour Code" := ColoursAssigned_LT."Statistic Colour Code";  // BEDAV USC 15.10.15
            end;

            SizeRunsAssigned_LT.Reset();
            SizeRunsAssigned_LT.SetRange("Item No.", PurchLine_PT."No.");
            if SizeRunsAssigned_LT.Find('-') and (SizeRunsAssigned_LT.Next() = 0) then begin
                PurchLine_PT.Validate("Size Run", SizeRunsAssigned_LT."Size Run");
                SizesAssi_LT.Reset();
                SizesAssi_LT.SetRange(SizesAssi_LT."Size Run", SizeRunsAssigned_LT."Size Run");
                if SizesAssi_LT.Find('-') and (SizesAssi_LT.Next() = 0) then
                    PurchLine_PT.Validate(Size, SizesAssi_LT.Size);
            end;
        end;
    end;

    [Scope('OnPrem')]
    procedure ColourMgmt_FN(var PurchLine_PT: Record "Purchase Line")
    var
        FashionSetup_LT: Record "Fashion Setup";
        ColourAss_LT: Record "Colours Assigned";
        Colours_LT: Record Colour;
        VendorColour_LT: Record "Vendor Colour";
        StatisticColour_LT: Record "Statistic Colour";
        Vendor_LT: Record Vendor;
        VendorColoursAssigned_LT: Record "Vendor Colours Assigned";
        PurchaseLineFunctions_LC: Codeunit "Purchase Line Functions";
        VendorColourDoesNotExistErr: Label 'Vendor Colour %1 does not exist. Please create Vendor Colour first.', Comment = '%1';
        PurchaseExistingItemVariantsErr: Label 'You are only allowed to purchase existing item variants. Please add new colours on item card.';
    begin
        // beterna CLI 07.08.2019 aus TAB39 Purchase Line
        // BEDAV USC 26.10.15 überarbeitet
        if not (PurchLine_PT.Type = PurchLine_PT.Type::Item) then
            exit;

        FashionSetup_LT.Get();

        if PurchLine_PT.Colour = '' then begin
            PurchLine_PT."Statistic Colour Code" := '';
            PurchLine_PT."Colour Description" := '';
        end else begin
            // Colour <> ''
            if PurchaseLineFunctions_LC.CheckItemExists_FN(PurchLine_PT) and ColourAss_LT.Get(PurchLine_PT."No.", PurchLine_PT.Colour) then begin
                PurchLine_PT."Statistic Colour Code" := ColourAss_LT."Statistic Colour Code";
                PurchLine_PT."Colour Description" := ColourAss_LT."Colour Description";
                // beterna DAN 15.11.17 Kreditorfarbe..
                if Vendor_LT.Get(PurchLine_PT."Buy-from Vendor No.") and Vendor_LT."Use Vendor Colours" then begin
                    VendorColoursAssigned_LT.Reset();
                    VendorColoursAssigned_LT.SetRange("Item No.", PurchLine_PT."No.");
                    VendorColoursAssigned_LT.SetRange("Colour Code", PurchLine_PT.Colour);
                    VendorColoursAssigned_LT.SetRange("Vendor No.", Vendor_LT."No.");
                    if VendorColoursAssigned_LT.FindFirst() then begin
                        PurchLine_PT."Vendor Colour Code" := VendorColoursAssigned_LT."Vendor Colour Code";
                        PurchLine_PT."Vendor Colour Description" := VendorColoursAssigned_LT."Vendor Colour Description";
                    end;
                end;
                // ..beterna DAN 15.11.17
            end else
                // beterna DAN 15.11.17 Kreditorfarbe..
                if Vendor_LT.Get(PurchLine_PT."Buy-from Vendor No.") and Vendor_LT."Use Vendor Colours" and FashionSetup_LT."Use Vendor Colour as Internal" then begin
                    if VendorColour_LT.Get(PurchLine_PT."Buy-from Vendor No.", PurchLine_PT.Colour) then begin
                        PurchLine_PT."Vendor Colour Code" := VendorColour_LT."Vendor Colour Code";
                        PurchLine_PT."Vendor Colour Description" := VendorColour_LT."Vendor Colour Description";
                        PurchLine_PT."Statistic Colour Code" := VendorColour_LT."Edit Statistic Colour Code";
                        case FashionSetup_LT."Source for Colour Description" of
                            FashionSetup_LT."Source for Colour Description"::"Internal Colour":
                                if Colours_LT.Get(PurchLine_PT.Colour) then
                                    PurchLine_PT."Colour Description" := Colours_LT.Description;
                            FashionSetup_LT."Source for Colour Description"::"Vendor Colour":
                                PurchLine_PT."Colour Description" := VendorColour_LT."Vendor Colour Description";
                            FashionSetup_LT."Source for Colour Description"::"Statistic Colour":
                                if StatisticColour_LT.Get(PurchLine_PT."Statistic Colour Code") then
                                    PurchLine_PT."Colour Description" := StatisticColour_LT.Description;
                        end;
                    end else
                        Error(VendorColourDoesNotExistErr, PurchLine_PT.Colour);
                end else begin
                    // ..beterna DAN 15.11.17
                    Colours_LT.Get(PurchLine_PT.Colour);
                    PurchLine_PT."Statistic Colour Code" := Colours_LT."Statistic Colour Code";
                    PurchLine_PT."Colour Description" := Colours_LT.Description;
                end;
                // beterna DAN 15.11.17 Kreditorfarbe
                // neue zugeordnete Farbe eintragen
            if PurchLine_PT."Document Type" = PurchLine_PT."Document Type"::Order then begin
                if PurchaseLineFunctions_LC.CheckItemExists_FN(PurchLine_PT) and (not ColourAss_LT.Get(PurchLine_PT."No.", PurchLine_PT.Colour)) then begin
                    // beterna DAN 15.11.17..
                    if Vendor_LT.Get(PurchLine_PT."Buy-from Vendor No.") and Vendor_LT."Purchase only allowed Variants" then
                        Error(PurchaseExistingItemVariantsErr);
                    // ..beterna DAN 15.11.17
                    ColourAss_LT.Init();
                    ColourAss_LT."Item No." := PurchLine_PT."No.";
                    // beterna DAN 15.11.17..
                    if Colours_LT.Get(PurchLine_PT.Colour) then
                        ColourAss_LT.Validate("Colour Code", PurchLine_PT.Colour)
                    else
                        // ..beterna DAN 15.11.17
                        ColourAss_LT."Colour Code" := PurchLine_PT.Colour;
                    ColourAss_LT."Colour Description" := PurchLine_PT."Colour Description";
                    ColourAss_LT."Statistic Colour Code" := PurchLine_PT."Statistic Colour Code";
                    ColourAss_LT.Insert();
                end;
                // beterna DAN 15.11.17 Kreditorfarbe..
                if Vendor_LT.Get(PurchLine_PT."Buy-from Vendor No.") and Vendor_LT."Use Vendor Colours" and (PurchLine_PT."Vendor Colour Code" <> '') and PurchaseLineFunctions_LC.CheckItemExists_FN(PurchLine_PT) then begin
                    if (not VendorColoursAssigned_LT.Get(PurchLine_PT."No.", PurchLine_PT.Colour, PurchLine_PT."Buy-from Vendor No.", PurchLine_PT."Vendor Colour Code")) then begin
                        VendorColoursAssigned_LT.Init();
                        VendorColoursAssigned_LT."Item No." := PurchLine_PT."No.";
                        VendorColoursAssigned_LT."Colour Code" := PurchLine_PT.Colour;
                        VendorColoursAssigned_LT."Vendor No." := PurchLine_PT."Buy-from Vendor No.";
                        VendorColoursAssigned_LT."Vendor Colour Code" := PurchLine_PT."Vendor Colour Code";
                        VendorColoursAssigned_LT."Vendor Colour Description" := PurchLine_PT."Vendor Colour Description";
                        VendorColoursAssigned_LT."Colour Description" := PurchLine_PT."Colour Description";
                        VendorColoursAssigned_LT."Statistic Colour Code" := PurchLine_PT."Statistic Colour Code";
                        VendorColoursAssigned_LT.Insert();
                    end;
                    if Vendor_LT."Unified Vendor Colour List" then
                        if not VendorColour_LT.Get(PurchLine_PT."Buy-from Vendor No.", PurchLine_PT."Vendor Colour Code") then begin
                            VendorColour_LT.Init();
                            VendorColour_LT."Vendor No." := PurchLine_PT."Buy-from Vendor No.";
                            VendorColour_LT."Vendor Colour Code" := PurchLine_PT."Vendor Colour Code";
                            VendorColour_LT."Vendor Colour Description" := PurchLine_PT."Vendor Colour Description";
                            VendorColour_LT."Colour Code" := PurchLine_PT.Colour;
                            VendorColour_LT."Statistic Colour Code" := PurchLine_PT."Statistic Colour Code";
                            VendorColour_LT.Insert();
                        end;
                end;
                // ..beterna DAN 15.11.17
            end;
        end;
    end;

    [Scope('OnPrem')]
    procedure VendorColourMgmt_FN(var PurchLine_PT: Record "Purchase Line"; var CurrFieldNo_P: Integer)
    var
        FashionSetup_LT: Record "Fashion Setup";
        Vendor_LT: Record Vendor;
        VendorColour_LT: Record "Vendor Colour";
        VendorColoursAssigned_LT: Record "Vendor Colours Assigned";
        ColourAss_LT: Record "Colours Assigned";
        Colours_LT: Record Colour;
        StatisticColour_LT: Record "Statistic Colour";
        PurchaseLineFunctions_LC: Codeunit "Purchase Line Functions";
        xCurrFieldNo_L: Integer;
        VendorColourDoesNotExistErr: Label 'Vendor Colour %1 does not exist. Please create Vendor Colour first.', Comment = '%1';
    begin
        // beterna CLI 07.08.2019 aus TAB39 Purchase Line
        // BEDAV USC 26.10.15
        if not (PurchLine_PT.Type = PurchLine_PT.Type::Item) then
            exit;

        if PurchLine_PT."Vendor Colour Code" = '' then begin
            PurchLine_PT."Vendor Colour Description" := '';
            xCurrFieldNo_L := CurrFieldNo_P;
            CurrFieldNo_P := PurchLine_PT.FieldNo(PurchLine_PT.Colour);
            PurchLine_PT.Validate(PurchLine_PT.Colour, '');
            CurrFieldNo_P := xCurrFieldNo_L;
        end else begin
            // "Vendor Colour Code" <> ''
            if PurchaseLineFunctions_LC.CheckItemExists_FN(PurchLine_PT) and VendorColoursAssigned_LT.Get(PurchLine_PT."No.", PurchLine_PT.Colour, PurchLine_PT."Buy-from Vendor No.", PurchLine_PT."Vendor Colour Code") then begin
                PurchLine_PT."Vendor Colour Description" := VendorColoursAssigned_LT."Vendor Colour Description";
                // beterna DAN 15.11.17 Kreditorfarbe..
                FashionSetup_LT.Get();
                if FashionSetup_LT."Use Vendor Colour as Internal" then
                    if PurchLine_PT.Colour = '' then
                        PurchLine_PT.Validate(PurchLine_PT.Colour, VendorColoursAssigned_LT."Colour Code");
                // ..beterna DAN 15.11.17
            end else begin
                Vendor_LT.Get(PurchLine_PT."Buy-from Vendor No.");
                if Vendor_LT."Unified Vendor Colour List" then
                    if VendorColour_LT.Get(PurchLine_PT."Buy-from Vendor No.", PurchLine_PT."Vendor Colour Code") then begin
                        PurchLine_PT."Vendor Colour Description" := VendorColour_LT."Vendor Colour Description";
                        // beterna DAN 15.11.17 Kreditorfarbe..
                        FashionSetup_LT.Get();
                        if FashionSetup_LT."Use Vendor Colour as Internal" then begin
                            VendorColour_LT.TestField("Colour Code");
                            //beterna MTH 15.02.17
                            PurchLine_PT.Colour := VendorColour_LT."Colour Code";
                            PurchLine_PT."Statistic Colour Code" := VendorColour_LT."Edit Statistic Colour Code";
                            case FashionSetup_LT."Source for Colour Description" of
                                FashionSetup_LT."Source for Colour Description"::"Internal Colour":
                                    if Colours_LT.Get(PurchLine_PT.Colour) then
                                        PurchLine_PT."Colour Description" := Colours_LT.Description;
                                FashionSetup_LT."Source for Colour Description"::"Vendor Colour":
                                    PurchLine_PT."Colour Description" := PurchLine_PT."Vendor Colour Description";
                                FashionSetup_LT."Source for Colour Description"::"Statistic Colour":
                                    if StatisticColour_LT.Get(PurchLine_PT."Statistic Colour Code") then
                                        PurchLine_PT."Colour Description" := StatisticColour_LT.Description;
                            end;
                        end else
                            // ..beterna DAN 15.11.17
                            if PurchLine_PT.Colour = '' then begin
                                PurchLine_PT.Colour := VendorColour_LT."Colour Code";
                                PurchLine_PT."Statistic Colour Code" := VendorColour_LT."Statistic Colour Code";
                            end;
                            // beterna DAN 15.11.17
                    end else begin
                        // beterna DAN 15.11.17 Kreditorfarbe..
                        FashionSetup_LT.Get();
                        if FashionSetup_LT."Use Vendor Colour as Internal" then
                            if not VendorColour_LT.Get(PurchLine_PT."Buy-from Vendor No.", PurchLine_PT."Vendor Colour Code") then
                                Error(VendorColourDoesNotExistErr, PurchLine_PT."Vendor Colour Code");
                        // ..beterna DAN 15.11.17
                    end;
            end;
            // neue Vendor Colours Assigned und ggf. Vendor Colour eintragen
            if (PurchLine_PT."Document Type" = PurchLine_PT."Document Type"::Order) and PurchaseLineFunctions_LC.CheckItemExists_FN(PurchLine_PT) then begin
                // beterna DAN 15.11.17 Kreditorfarbe..
                FashionSetup_LT.Get();
                if FashionSetup_LT."Use Vendor Colour as Internal" then
                    if not VendorColour_LT.Get(PurchLine_PT."Buy-from Vendor No.", PurchLine_PT."Vendor Colour Code") then
                        Error(VendorColourDoesNotExistErr, PurchLine_PT."Vendor Colour Code");
                // ..beterna DAN 15.11.17
                //Prüfe Anlage zug. Farbe
                if (PurchLine_PT.Colour <> '') and not ColourAss_LT.Get(PurchLine_PT."No.", PurchLine_PT.Colour) then begin
                    xCurrFieldNo_L := CurrFieldNo_P;
                    CurrFieldNo_P := PurchLine_PT.FieldNo(PurchLine_PT.Colour);
                    PurchLine_PT.Validate(PurchLine_PT.Colour, PurchLine_PT.Colour);
                    CurrFieldNo_P := xCurrFieldNo_L;
                end;

                if (not VendorColoursAssigned_LT.Get(PurchLine_PT."No.", PurchLine_PT.Colour, PurchLine_PT."Buy-from Vendor No.", PurchLine_PT."Vendor Colour Code")) and (PurchLine_PT.Colour <> '') then begin
                    VendorColoursAssigned_LT.Init();
                    VendorColoursAssigned_LT."Item No." := PurchLine_PT."No.";
                    VendorColoursAssigned_LT."Colour Code" := PurchLine_PT.Colour;
                    VendorColoursAssigned_LT."Vendor No." := PurchLine_PT."Buy-from Vendor No.";
                    VendorColoursAssigned_LT."Vendor Colour Code" := PurchLine_PT."Vendor Colour Code";
                    VendorColoursAssigned_LT."Vendor Colour Description" := PurchLine_PT."Vendor Colour Description";
                    VendorColoursAssigned_LT."Colour Description" := PurchLine_PT."Colour Description";
                    VendorColoursAssigned_LT."Statistic Colour Code" := PurchLine_PT."Statistic Colour Code";
                    VendorColoursAssigned_LT.Insert();
                end;
                if Vendor_LT."Unified Vendor Colour List" then
                    if not VendorColour_LT.Get(PurchLine_PT."Buy-from Vendor No.", PurchLine_PT."Vendor Colour Code") then begin
                        VendorColour_LT.Init();
                        VendorColour_LT."Vendor No." := PurchLine_PT."Buy-from Vendor No.";
                        VendorColour_LT."Vendor Colour Code" := PurchLine_PT."Vendor Colour Code";
                        VendorColour_LT."Vendor Colour Description" := PurchLine_PT."Vendor Colour Description";
                        VendorColour_LT."Colour Code" := PurchLine_PT.Colour;
                        VendorColour_LT."Statistic Colour Code" := PurchLine_PT."Statistic Colour Code";
                        VendorColour_LT.Insert();
                    end;
            end;
        end;
    end;

    [Scope('OnPrem')]
    procedure MatrixOpenPrefacing_FN(PurchaseLine_PT: Record "Purchase Line")
    var
        MatrixLine_LT: Record "Purchase Line Matrix";
        PurchaseLineMatrix_LP: Page "Purchase Line Matrix";
    begin
        // beterna CLI 07.08.2019 aus TAB39 Purchase Line
        PurchaseLine_PT.TestField(Type, PurchaseLine_PT.Type::Item);
        PurchaseLine_PT.TestField("No.");
        MatrixLine_LT.CreateLines(PurchaseLine_PT, true);
        Commit();
        PurchaseLineMatrix_LP.DefPrefacing(PurchaseLine_PT, true);
        PurchaseLineMatrix_LP.RunModal();
        Clear(PurchaseLineMatrix_LP);
    end;

    [Scope('OnPrem')]
    procedure SetNOSInHeader_FN(PurchLine_PT: Record "Purchase Line")
    var
        PurchHeader_LT: Record "Purchase Header";
        ColourAssi_LT: Record "Colours Assigned";
    begin
        // beterna CLI 07.08.2019 aus TAB39 Purchase Line
        // Fashion EKM..
        if (PurchLine_PT."Document Type" <> PurchLine_PT."Document Type"::Order) or
           (PurchLine_PT.Type <> PurchLine_PT.Type::Item) or
           (PurchLine_PT."No." = '') or
           (PurchLine_PT.Colour = '')
        then
            exit;

        PurchHeader_LT.Get(PurchLine_PT."Document Type", PurchLine_PT."Document No.");
        if ColourAssi_LT.Get(PurchLine_PT."No.", PurchLine_PT.Colour) then begin
            if ColourAssi_LT.NOS and not PurchHeader_LT."NOS Order" then begin
                PurchHeader_LT.Validate("NOS Order", true);
                PurchHeader_LT.Modify();
            end;
            if not ColourAssi_LT.NOS and PurchHeader_LT."NOS Order" then begin
                PurchHeader_LT.Validate("NOS Order", false);
                PurchHeader_LT.Modify();
            end;
        end;
    end;

    [Scope('OnPrem')]
    procedure GetWeights_FN(var PurchaseLine_PT: Record "Purchase Line")
    var
        ItemVariant_LT: Record "Item Variant";
    begin
        // beterna CLI 07.08.2019 aus TAB39 Purchase Line
        // beterna MTH 27.07.18
        if PurchaseLine_PT.Type <> PurchaseLine_PT.Type::Item then
            exit;

        if (PurchaseLine_PT."No." <> '') and (PurchaseLine_PT."Variant Code" <> '') then begin
            ItemVariant_LT.Get(PurchaseLine_PT."No.", PurchaseLine_PT."Variant Code");
            PurchaseLine_PT."Gross Weight" := ItemVariant_LT."Gross Weight" * PurchaseLine_PT."Qty. per Unit of Measure";
            PurchaseLine_PT."Net Weight" := ItemVariant_LT."Net Weight" * PurchaseLine_PT."Qty. per Unit of Measure";
        end else begin
            PurchaseLine_PT."Gross Weight" := 0;
            PurchaseLine_PT."Net Weight" := 0;
        end;

    end;

    [Scope('OnPrem')]
    procedure GetVendorColourFields_FN(var PurchaseLine_PT: Record "Purchase Line")
    var
        VendorColoursAssigned_LT: Record "Vendor Colours Assigned";
        Vendor_LT: Record Vendor;
    begin
        // beterna CLI 07.08.2019 aus TAB39 Purchase Line
        //beterna MTH 15.02.17...
        if (PurchaseLine_PT.Colour = '') or (PurchaseLine_PT."No." = '') then
            exit;
        //...beterna MTH 15.02.17
        // beterna DAN 15.11.17 Kreditorfarbe..
        if Vendor_LT.Get(PurchaseLine_PT."Buy-from Vendor No.") and Vendor_LT."Use Vendor Colours" then begin
            VendorColoursAssigned_LT.Reset();
            VendorColoursAssigned_LT.SetRange("Item No.", PurchaseLine_PT."No.");
            VendorColoursAssigned_LT.SetRange("Colour Code", PurchaseLine_PT.Colour);
            VendorColoursAssigned_LT.SetRange("Vendor No.", PurchaseLine_PT."Buy-from Vendor No.");
            if VendorColoursAssigned_LT.FindFirst() then begin
                PurchaseLine_PT."Vendor Colour Code" := VendorColoursAssigned_LT."Vendor Colour Code";
                PurchaseLine_PT."Vendor Colour Description" := VendorColoursAssigned_LT."Vendor Colour Description";
            end;
        end;

    end;

    [Scope('OnPrem')]
    procedure VerifyFashionAttributes_FN(var PurchaseLine_PT: Record "Purchase Line"; PurchHeader_PT: Record "Purchase Header"; CalledByFieldNo_P: Integer)
    var
        ItemVariant_LT: Record "Item Variant";
        Vendor_LT: Record Vendor;
        CreateVariantsAndMore_LC: Codeunit "Create Variants and more";
    begin
        // beterna CLI 09.08.2019 aus TAB39 Purchase Line
        Vendor_LT.Get(PurchaseLine_PT."Buy-from Vendor No.");  // BEDAV USC 08.11.15

        if PurchaseLine_PT.Type <> PurchaseLine_PT.Type::Item then
            exit;
        if PurchaseLine_PT."No." = '' then
            exit;

        if PurchaseLine_PT."Ident Numbers Type" = PurchaseLine_PT."Ident Numbers Type"::Default then
            exit;

        case true of
            CalledByFieldNo_P in [PurchaseLine_PT.FieldNo("Variant Code"), PurchaseLine_PT.FieldNo("EAN-Code")]:
                if PurchaseLine_PT."Variant Code" <> '' then begin
                    ItemVariant_LT.Get(PurchaseLine_PT."No.", PurchaseLine_PT."Variant Code");
                    ItemVariant_LT.TestField("Blocked for Purchase", false);
                    PurchaseLine_PT."Size Run" := ItemVariant_LT."Size Run";
                    PurchaseLine_PT.Size := ItemVariant_LT.Size;
                    PurchaseLine_PT.Colour := ItemVariant_LT.Colour;
                    PurchaseLine_PT."Statistic Colour Code" := ItemVariant_LT."Statistic Colour Code";  // BEDAV USC 15.10.15
                    ItemVariant_LT.CalcFields("Colour Description");  // BEDAV THK 14.12.15
                    PurchaseLine_PT."Colour Description" := ItemVariant_LT."Colour Description";  // BEDAV THK 14.12.15
                end else begin
                    PurchaseLine_PT.Validate("Size Run", '');
                    PurchaseLine_PT.Validate(Size, '');
                    PurchaseLine_PT.Validate(Colour, '');
                end;
            (CalledByFieldNo_P = PurchaseLine_PT.FieldNo("Size Run")) or
            (CalledByFieldNo_P = PurchaseLine_PT.FieldNo(Size)) or
            (CalledByFieldNo_P = PurchaseLine_PT.FieldNo(Colour)):
                if (PurchaseLine_PT."Size Run" <> '') and
                    (PurchaseLine_PT.Size <> '') and
                    (PurchaseLine_PT.Colour <> '')
                then begin
                    // beterna CLI 08.08.19...
                    // IF NOT MatrixStopedCreateVariants_G THEN BEGIN
                    if not PurchHeader_PT."Stop Create Variants" then begin
                        // ...beterna CLI 08.08.19

                        // BEDAV MTH 30.06.15 ...
                        // wenn bsbw. unbekannte Größe eingtragen, dann Fehler, wenn unbekannte Varianten nicht erlaubt
                        if not CheckItemVariantExists_FN(ItemVariant_LT,
                                                            PurchaseLine_PT."No.",
                                                            PurchaseLine_PT."Size Run",
                                                            PurchaseLine_PT.Size,
                                                            PurchaseLine_PT.Colour,
                                                            Vendor_LT."Purchase only allowed Variants")  // BEDAV USC 08.11.15, BEDAV CLI 08.09.15 Ticket 260
                                                                                                         //NOT FashionSetup_LT."Purchase only allowed variants")
                                                                                                         // statt:
                                                                                                         // IF NOT CheckItemVariantExists_FN(ItemVariant_LT,PurchaseLine_PT."No.",PurchaseLine_PT."Size Run",PurchaseLine_PT.Size,
                                                                                                         //    PurchaseLine_PT.Colour,FALSE)
                                                                                                         // ... BEDAV MTH 30.06.15
                        then
                            ItemVariant_LT.Code := CreateVariantsAndMore_LC.CreateNewVariant(PurchaseLine_PT."No.", PurchaseLine_PT.Colour, PurchaseLine_PT."Size Run", PurchaseLine_PT.Size);
                    end else
                        CheckItemVariantExists_FN(ItemVariant_LT, PurchaseLine_PT."No.", PurchaseLine_PT."Size Run", PurchaseLine_PT.Size, PurchaseLine_PT.Colour, true);

                    if ItemVariant_LT.Code <> PurchaseLine_PT."Variant Code" then
                        ItemVariant_LT.TestField("Blocked for Purchase", false);

                    PurchaseLine_PT.Validate("Variant Code", ItemVariant_LT.Code);
                end else
                    if PurchaseLine_PT."Variant Code" <> '' then
                        PurchaseLine_PT.Validate("Variant Code", '');
        end;
        GetVendorColourFields_FN(PurchaseLine_PT); // beterna DAN 15.11.17 Kreditorfarbe

        GetWeights_FN(PurchaseLine_PT);    // beterna MTH 27.07.18 #1158
    end;

    [Scope('OnPrem')]
    procedure CheckLotCode(PurchaseLine_PT: Record "Purchase Line"; CurrFieldNo_P: Integer)
    begin
        // beterna SKe 01.10.2019
        // Check if purchase line is assigned to lot
        if CurrFieldNo_P = PurchaseLine_PT.FieldNo(PurchaseLine_PT.Quantity) then
            PurchaseLine_PT.TestField(PurchaseLine_PT."Lot Code", '');
    end;

    [Scope('OnPrem')]
    procedure ResetAmountLCY(PurchaseLine_PT: Record "Purchase Line")
    begin
        // beterna SKe 01.10.2019
        // Set "Amount (LCY)" to zero if amount/quantity is zero
        if PurchaseLine_PT.Amount = 0 then
            PurchaseLine_PT."Amount (LCY)" := 0;
    end;

    [Scope('OnPrem')]
    procedure ResetQuantityInInvoice(PurchaseLine_PT: Record "Purchase Line")
    var
        PurchaseReceiptLine_LT: Record "Purch. Rcpt. Line";
    begin
        // beterna SKe 01.10.2019
        // Reset "Quantity in Invoice" on purchase receipt line
        if (PurchaseLine_PT."Document Type" = PurchaseLine_PT."Document Type"::Invoice) and (PurchaseLine_PT."Receipt No." <> '') and (PurchaseLine_PT."Receipt Line No." <> 0) then begin
            PurchaseReceiptLine_LT.LockTable();
            if PurchaseReceiptLine_LT.Get(PurchaseLine_PT."Receipt No.", PurchaseLine_PT."Receipt Line No.") then begin
                PurchaseReceiptLine_LT.Validate("Quantity in Invoice", PurchaseReceiptLine_LT."Quantity in Invoice" - PurchaseLine_PT.Quantity);
                // beterna CLI 19.02.19...
                // statt:
                // IF PurchaseReceiptLine_LT."Quantity in Invoice" < 0 THEN BEGIN
                //   PurchaseReceiptLine_LT.VALIDATE("Quantity in Invoice",0);
                // END;
                IF ((PurchaseReceiptLine_LT.Quantity > 0) AND (PurchaseReceiptLine_LT."Quantity in Invoice" < 0)) OR
                    ((PurchaseReceiptLine_LT.Quantity < 0) AND (PurchaseReceiptLine_LT."Quantity in Invoice" > 0)) THEN
                    PurchaseReceiptLine_LT.VALIDATE("Quantity in Invoice", 0);
                // ..beterna CLI 19.02.19
                PurchaseReceiptLine_LT.Modify();
            end;
        end;
    end;

    [Scope('OnPrem')]
    procedure UpdateQuantityInInvoice(PurchaseLine_PT: Record "Purchase Line"; xPurchaseLine_PT: Record "Purchase Line")
    var
        PurchaseReceiptLine_LT: Record "Purch. Rcpt. Line";
        MustBePositiveErr: Label 'must be positive.';
        MustBeNegativeErr: Label 'must be negative.';
        CannotChargeMoreErr: Label 'You can''t charge more than %1 units.', Comment = '%1';
        CannotChargeLessErr: Label 'You can''t charge less than %1 units.', Comment = '%1';
    begin
        // beterna SKe 01.10.2019
        // Update "Quantity in Invoice" on purchase receipt line
        if (PurchaseLine_PT."Document Type" = PurchaseLine_PT."Document Type"::Invoice) and (PurchaseLine_PT."Receipt No." <> '') and (PurchaseLine_PT."Receipt Line No." <> 0) and
             PurchaseReceiptLine_LT.Get(PurchaseLine_PT."Receipt No.", PurchaseLine_PT."Receipt Line No.")
            then begin
            if PurchaseReceiptLine_LT.Quantity < 0 then begin
                if PurchaseLine_PT.Quantity > 0 then
                    PurchaseLine_PT.FieldError(PurchaseLine_PT.Quantity, MustBeNegativeErr);
                if (PurchaseReceiptLine_LT.Quantity + Abs(PurchaseReceiptLine_LT."Quantity in Invoice" - xPurchaseLine_PT.Quantity + PurchaseLine_PT.Quantity)) > 0 then
                    Error(CannotChargeLessErr,
                      PurchaseReceiptLine_LT.Quantity + Abs(PurchaseReceiptLine_LT."Quantity in Invoice" - xPurchaseLine_PT.Quantity));
            end else begin
                if PurchaseLine_PT.Quantity < 0 then
                    PurchaseLine_PT.FieldError(PurchaseLine_PT.Quantity, MustBePositiveErr);
                if (PurchaseReceiptLine_LT.Quantity - (PurchaseReceiptLine_LT."Quantity in Invoice" - xPurchaseLine_PT.Quantity + PurchaseLine_PT.Quantity)) < 0 then
                    Error(CannotChargeMoreErr,
                      PurchaseReceiptLine_LT.Quantity - (PurchaseReceiptLine_LT."Quantity in Invoice" - xPurchaseLine_PT.Quantity));
            end;
            PurchaseReceiptLine_LT.Validate("Quantity in Invoice", PurchaseReceiptLine_LT."Quantity in Invoice" - xPurchaseLine_PT.Quantity + PurchaseLine_PT.Quantity);
            PurchaseReceiptLine_LT.Modify();
        end;
    end;

    [Scope('OnPrem')]
    procedure ResetQuantityInCrMemo(PurchaseLine_PT: Record "Purchase Line")
    var
        ReturnShipmentLine_LT: Record "Return Shipment Line";
    begin
        // beterna SKe 01.10.2019
        // Reset "Quantity in Cr. Memo" on return shipment line
        if (PurchaseLine_PT."Document Type" = PurchaseLine_PT."Document Type"::"Credit Memo") and (PurchaseLine_PT."Return Shipment No." <> '') and (PurchaseLine_PT."Return Shipment Line No." <> 0) then begin
            ReturnShipmentLine_LT.LockTable();
            if ReturnShipmentLine_LT.Get(PurchaseLine_PT."Return Shipment No.", PurchaseLine_PT."Return Shipment Line No.") then begin
                ReturnShipmentLine_LT.Validate("Quantity in Cr. Memo", ReturnShipmentLine_LT."Quantity in Cr. Memo" - PurchaseLine_PT.Quantity);
                if ReturnShipmentLine_LT."Quantity in Cr. Memo" < 0 then
                    ReturnShipmentLine_LT.Validate("Quantity in Cr. Memo", 0);
                ReturnShipmentLine_LT.Modify();
            end;
        end;
    end;

    [Scope('OnPrem')]
    procedure UpdateQuantityInCrMemo(PurchaseLine_PT: Record "Purchase Line"; xPurchaseLine_PT: Record "Purchase Line")
    var
        ReturnShipmentLine_LT: Record "Return Shipment Line";
        MustBePositiveErr: Label 'must be positive.';
        MustBeNegativeErr: Label 'must be negative.';
        YouCannotChargeMoreThanErr: Label 'You can''t charge more than %1 units.', Comment = '%1';
        YouCannotChargeLessThanErr: Label 'You can''t charge less than %1 units.', Comment = '%1';
    begin
        // beterna SKe 01.10.2019
        // Update "Quantity in Cr. Memo" on return shipment line
        if (PurchaseLine_PT."Document Type" = PurchaseLine_PT."Document Type"::"Credit Memo") and (PurchaseLine_PT."Return Shipment No." <> '') and (PurchaseLine_PT."Return Shipment Line No." <> 0) and
             ReturnShipmentLine_LT.Get(PurchaseLine_PT."Return Shipment No.", PurchaseLine_PT."Return Shipment Line No.")
            then begin
            if ReturnShipmentLine_LT.Quantity < 0 then begin
                if PurchaseLine_PT.Quantity > 0 then
                    PurchaseLine_PT.FieldError(PurchaseLine_PT.Quantity, MustBeNegativeErr);
                if (ReturnShipmentLine_LT.Quantity + Abs(ReturnShipmentLine_LT."Quantity in Cr. Memo" - xPurchaseLine_PT.Quantity + PurchaseLine_PT.Quantity)) > 0 then
                    Error(YouCannotChargeLessThanErr,
                      ReturnShipmentLine_LT.Quantity + Abs(ReturnShipmentLine_LT."Quantity in Cr. Memo" - xPurchaseLine_PT.Quantity));
            end else begin
                if PurchaseLine_PT.Quantity < 0 then
                    PurchaseLine_PT.FieldError(PurchaseLine_PT.Quantity, MustBePositiveErr);
                if (ReturnShipmentLine_LT.Quantity - (ReturnShipmentLine_LT."Quantity in Cr. Memo" - xPurchaseLine_PT.Quantity + PurchaseLine_PT.Quantity)) < 0 then
                    Error(YouCannotChargeMoreThanErr,
                      ReturnShipmentLine_LT.Quantity - (ReturnShipmentLine_LT."Quantity in Cr. Memo" - xPurchaseLine_PT.Quantity));
            end;
            ReturnShipmentLine_LT.Validate("Quantity in Cr. Memo", ReturnShipmentLine_LT."Quantity in Cr. Memo" - xPurchaseLine_PT.Quantity + PurchaseLine_PT.Quantity);
            ReturnShipmentLine_LT.Modify();
        end;
    end;

    [Scope('OnPrem')]
    procedure SetQtyToOneForGLAccAndRessource(var PurchaseLine_PT: Record "Purchase Line"; CurrFieldNo_P: Integer)
    begin
        // beterna SKe 01.10.2019
        // Set quantity to 1 for gl accounts and ressources
        if ((PurchaseLine_PT.Type = PurchaseLine_PT.Type::"G/L Account")
              or (PurchaseLine_PT.Type = PurchaseLine_PT.Type::"Charge (Item)"))
              and (CurrFieldNo_P <> 0)
            then
            PurchaseLine_PT.Validate(PurchaseLine_PT.Quantity, 1);
    end;

    [Scope('OnPrem')]
    procedure InitHeaderDefaults_FN(var PurchLine_PT: Record "Purchase Line"; PurchHeader_PT: Record "Purchase Header")
    begin
        // beterna SKe 16.01.2020
        // Copy fields from header to line and perform fn checks
        PurchLine_PT."Purchaser Code" := PurchHeader_PT."Purchaser Code";
        PurchLine_PT."Due Date" := PurchHeader_PT."Due Date";
        PurchLine_PT.Season := PurchHeader_PT."Order Season";
        PurchLine_PT."Order Season" := PurchHeader_PT."Order Season";
        PurchLine_PT."Order Type (fix)" := PurchHeader_PT."Order Type (fix)";
        PurchLine_PT."Campaign No." := PurchHeader_PT."Campaign No.";
        PurchLine_PT."Order Type (variable)" := PurchHeader_PT."Order Type (variable)";
        PurchLine_PT."Agent No." := PurchHeader_PT."Agent No.";
        PurchLine_PT.Status := PurchHeader_PT.Status;
        PurchLine_PT."Component Providing Date" := PurchHeader_PT."Component Providing Date";   // beterna MTH 25.07.18
    end;

    procedure CheckItemNo(var PurchLine_PT: Record "Purchase Line"; var xPurchLine_PT: Record "Purchase Line"; CurrentFieldNo_P: Integer)
    var
        Item_LT: Record Item;
        PurchHeader_LT: Record "Purchase Header";
        FashionSetup_LT: Record "Fashion Setup";
        ItemNoIsConnectedWithVendorMsg: Label 'Attention. Item No. %1 is connected with Vendor %2 Vendor Item %3.', Comment = '%1';
    begin
        // beterna SKe 16.01.2020
        // Perform FN checks
        if (PurchLine_PT.Type = PurchLine_PT.Type::Item) and CheckItemExists_FN(PurchLine_PT) then begin
            PurchHeader_LT.get(PurchLine_PT."Document Type", PurchLine_PT."Document No.");
            Item_LT.get(PurchLine_PT."No.");
            if Item_LT."Vendor No." <> '' then
                if CurrentFieldNo_P = PurchLine_PT.FieldNo(PurchLine_PT."No.") then
                    if Item_LT."Vendor No." <> PurchHeader_LT."Buy-from Vendor No." then
                        Message(ItemNoIsConnectedWithVendorMsg, PurchLine_PT."No.", Item_LT."Vendor No.", Item_LT."Vendor Item No.");
        end;
        if PurchHeader_LT."Document Type" = PurchHeader_LT."Document Type"::Order then begin
            FashionSetup_LT.Get();
            if FashionSetup_LT."Check PO Exp. Rec. Date" then
                PurchHeader_LT.TestField("Expected Receipt Date");
            if FashionSetup_LT."Check PO Order Date" then
                PurchHeader_LT.TestField("Order Date");
        end;

    end;

    procedure SetIsInnerCompanyTransfer(var PurchaseLine_PT: Record "Purchase Line")
    var
        Location_LT: Record Location;
    begin
        // beterna SKe 17.01.2020
        // Set "Is Innercompany Posting"
        if Location_LT.Get(PurchaseLine_PT."Location Code") then
            PurchaseLine_PT."Is Innercompany Posting" := Location_LT."Transfer with Invoice/Cr. Memo";
    end;

    procedure CalcGrossSalesPriceForExpectedReceiptDate(var PurchaseLine_PT: Record "Purchase Line"; xPurchaseLine_PT: Record "Purchase Line")
    var
        SalesPriceCalcFunctions_LC: Codeunit "Sales Price Calc. Functions";
    begin
        // beterna SKe 17.01.2020
        // Get() Gross Sales Price for Expected Receipt Date
        if xPurchaseLine_PT."Expected Receipt Date" <> PurchaseLine_PT."Expected Receipt Date" then
            PurchaseLine_PT.Validate(PurchaseLine_PT."Gross Sales Price (LCY)", SalesPriceCalcFunctions_LC.GetGrossSalesPriceForLocation_FN(PurchaseLine_PT.Type, PurchaseLine_PT."No.", PurchaseLine_PT."Variant Code", PurchaseLine_PT."Location Code", PurchaseLine_PT."Expected Receipt Date"));
    end;

    procedure CalcGrossSalesPrice(var PurchaseLine_PT: Record "Purchase Line"; xPurchaseLine_PT: Record "Purchase Line")
    var
        SalesPriceCalcFunctions_LC: Codeunit "Sales Price Calc. Functions";
    begin
        // beterna SKe 17.01.2020
        // Get() Gross Sales Price
        PurchaseLine_PT.Validate(PurchaseLine_PT."Gross Sales Price (LCY)", SalesPriceCalcFunctions_LC.GetGrossSalesPriceForLocation_FN(PurchaseLine_PT.Type, PurchaseLine_PT."No.", PurchaseLine_PT."Variant Code", PurchaseLine_PT."Location Code", PurchaseLine_PT."Expected Receipt Date"));
    end;

    procedure CalcGrossSalesPriceForLocationCode(var PurchaseLine_PT: Record "Purchase Line"; xPurchaseLine_PT: Record "Purchase Line")
    var
        SalesPriceCalcFunctions_LC: Codeunit "Sales Price Calc. Functions";
    begin
        // beterna SKe 17.01.2020
        // Get() Gross Sales Price for Location
        //
        if xPurchaseLine_PT."Location Code" <> PurchaseLine_PT."Location Code" then
            PurchaseLine_PT.Validate(PurchaseLine_PT."Gross Sales Price (LCY)", SalesPriceCalcFunctions_LC.GetGrossSalesPriceForLocation_FN(PurchaseLine_PT.Type, PurchaseLine_PT."No.", PurchaseLine_PT."Variant Code", PurchaseLine_PT."Location Code", PurchaseLine_PT."Expected Receipt Date"));
    end;

    procedure CopyFromItem_FN(var PurchLine: Record "Purchase Line"; Item: Record Item)
    begin
        // beterna SKe 17.01.2020
        // Copy FN Fields
        PurchLine."Season Type" := Item."Season Type";
        PurchLine."Vendor Item No." := Item."Vendor Item No.";
        PurchLine."Label Type" := Item."Label Type";
        PurchLine.Season := Item.Season;
        PurchLine.Brand := Item.Brand;
        PurchLine.Division := Item.Division;
        PurchLine."Main Waregroup" := Item."Main Waregroup";
        PurchLine."Sales Zone" := Item."Sales Zone";
        PurchLine.Validate(PurchLine."Ident Numbers Type", Item."Ident Numbers Type");
        PurchLine."No. 2" := Item."No. 2";
        // if CurrFieldNo = FieldNo("No.") then
        GetSingleFashionAttributes_FN(PurchLine);

        if Item."Label Price (LCY)" <> 0 then
            PurchLine."Label Price (LCY)" := Item."Label Price (LCY)"
        else
            PurchLine."Label Price (LCY)" := Item."Unit Price";

        PurchLine.FDim1 := Item.FDim1;
        PurchLine.FDim2 := Item.FDim2;
        PurchLine.FDim3 := Item.FDim3;
        PurchLine.FDim4 := Item.FDim4;
        PurchLine.FDim5 := Item.FDim5;
        PurchLine.FDim6 := Item.FDim6;
        PurchLine.FDim7 := Item.FDim7;
        PurchLine.FDim8 := Item.FDim8;
        PurchLine.FDim9 := Item.FDim9;
        PurchLine.FDim10 := Item.FDim10;
        if (PurchLine."Document Type" = PurchLine."Document Type"::Order) or (PurchLine."Document Type" = PurchLine."Document Type"::"Return Order") then begin
            Item.TestField("Purchase Type", PurchLine."Purchase Type");
            // statt PurchHeader."Purchase Type"
            PurchLine."Purchase Type" := Item."Purchase Type";
        end;

    end;

    procedure ValidateVariant_FN(var PurchaseLine_PT: Record "Purchase Line"; xPurchaseLine_PT: Record "Purchase Line")
    var
        PurchHeader_LT: Record "Purchase Header"; // empty record
    begin
        // beterna SKe 20.01.2020
        // Set FN fields after variant validation
        VerifyFashionAttributes_FN(PurchaseLine_PT, PurchHeader_LT, PurchaseLine_PT.FieldNo("Variant Code"));
        if PurchaseLine_PT."Variant Code" = '' then begin
            PurchaseLine_PT."Statistic Colour Code" := '';
            // BEDAV USC 15.10.15
            PurchaseLine_PT."Colour Description" := '';
        end;

        if PurchaseLine_PT."Variant Code" <> xPurchaseLine_PT."Variant Code" then
            PurchaseLine_PT."EAN-Code" := '';
        GetEAN_FN(PurchaseLine_PT);

    end;

    procedure ValidateItemCategoryCode_FN(var PurchaseLine_PT: Record "Purchase Line"; xPurchaseLine_PT: Record "Purchase Line"; CurrFieldNo_P: Integer)
    var
        ItemCat_LT: Record "Item Category";
        Item_LT: Record Item;
        FashSetup_LT: Record "Fashion Setup";
        FashItemCatVendor_LT: Record "Item Category Vendor";
        SizesAssi_LT: Record "Sizes Assigned";
        PurchHeader_LT: Record "Purchase Header";
    begin
        if ItemCat_LT.Get(PurchaseLine_PT."Item Category Code") then begin
            if PurchaseLine_PT.Description = '' then
                PurchaseLine_PT.Description := CopyStr(ItemCat_LT.Description, 1, 30);
            if (PurchaseLine_PT.Type = PurchaseLine_PT.Type::Item) then begin
                if not Item_LT.Get(PurchaseLine_PT."No.") then begin
                    PurchaseLine_PT.GetPurchHeader();
                    PurchHeader_LT.TestField("Buy-from Vendor No.");
                    if PurchaseLine_PT.Type = PurchaseLine_PT.Type::" " then
                        PurchaseLine_PT.Type := PurchaseLine_PT.Type::Item;
                    PurchaseLine_PT."Buy-from Vendor No." := PurchHeader_LT."Buy-from Vendor No.";
                    PurchaseLine_PT."Currency Code" := PurchHeader_LT."Currency Code";
                    if PurchaseLine_PT."Expected Receipt Date" = 0D then
                        PurchaseLine_PT."Expected Receipt Date" := PurchHeader_LT."Expected Receipt Date";
                    PurchaseLine_PT."Shortcut Dimension 1 Code" := PurchHeader_LT."Shortcut Dimension 1 Code";
                    PurchaseLine_PT."Shortcut Dimension 2 Code" := PurchHeader_LT."Shortcut Dimension 2 Code";
                    PurchaseLine_PT."Dimension Set ID" := PurchHeader_LT."Dimension Set ID";
                    if PurchaseLine_PT."Location Code" = '' then
                        PurchaseLine_PT."Location Code" := PurchHeader_LT."Location Code";
                    PurchaseLine_PT."Transaction Type" := PurchHeader_LT."Transaction Type";
                    PurchaseLine_PT."Transport Method" := PurchHeader_LT."Transport Method";
                    PurchaseLine_PT."Pay-to Vendor No." := PurchHeader_LT."Pay-to Vendor No.";
                    PurchaseLine_PT."Gen. Bus. Posting Group" := PurchHeader_LT."Gen. Bus. Posting Group";
                    PurchaseLine_PT."VAT Bus. Posting Group" := PurchHeader_LT."VAT Bus. Posting Group";
                    PurchaseLine_PT."Entry Point" := PurchHeader_LT."Entry Point";
                    PurchaseLine_PT."Area" := PurchHeader_LT.Area;
                    PurchaseLine_PT."Transaction Specification" := PurchHeader_LT."Transaction Specification";
                    PurchaseLine_PT."Tax Area Code" := PurchHeader_LT."Tax Area Code";
                    PurchaseLine_PT."Tax Liable" := PurchHeader_LT."Tax Liable";
                    PurchaseLine_PT."Label Type" := ItemCat_LT."Def. Label Type";

                    if PurchaseLine_PT."Item Category Code" <> '' then begin
                        PurchaseLine_PT."Ident Numbers Type" := ItemCat_LT."Def. Ident No. Type";
                        PurchaseLine_PT.Division := ItemCat_LT.Division;
                        PurchaseLine_PT."Main Waregroup" := ItemCat_LT."Main Waregroup";
                        PurchaseLine_PT."Posting Group" := ItemCat_LT."Def. Inventory Posting Group";
                        PurchaseLine_PT."Gen. Prod. Posting Group" := ItemCat_LT."Def. Gen. Prod. Posting Group";
                        PurchaseLine_PT."VAT Prod. Posting Group" := ItemCat_LT."Def. VAT Prod. Posting Group";
                        if ItemCat_LT."Def. Size Run" <> '' then begin
                            PurchaseLine_PT.Validate(PurchaseLine_PT."Size Run", ItemCat_LT."Def. Size Run");
                            SizesAssi_LT.Reset();
                            SizesAssi_LT.SetRange(SizesAssi_LT."Size Run", ItemCat_LT."Def. Size Run");
                            if SizesAssi_LT.Find('-') and (SizesAssi_LT.Next() = 0) then
                                PurchaseLine_PT.Validate(PurchaseLine_PT.Size, SizesAssi_LT.Size);
                        end;
                    end;
                    PurchaseLine_PT.Validate(PurchaseLine_PT."VAT Prod. Posting Group");

                end else
                    if CurrFieldNo_P = PurchaseLine_PT.FieldNo(PurchaseLine_PT."Item Category Code") then
                        PurchaseLine_PT.TestField(PurchaseLine_PT."Item Category Code", Item_LT."Item Category Code");

                if not ItemCat_LT."Manage Colours" then begin
                    FashSetup_LT.Get();
                    FashSetup_LT.TestField(FashSetup_LT."Default Colour");
                    PurchaseLine_PT.Validate(PurchaseLine_PT.Colour, FashSetup_LT."Default Colour");
                end;
            end;

            if CurrFieldNo_P = PurchaseLine_PT.FieldNo(PurchaseLine_PT."Item Category Code") then
                if (PurchaseLine_PT."Item Category Code" <> '') and (PurchaseLine_PT."Buy-from Vendor No." <> '') then
                    if not FashItemCatVendor_LT.Get(PurchaseLine_PT."Item Category Code", PurchaseLine_PT."Buy-from Vendor No.") then begin
                        FashItemCatVendor_LT.Init();
                        FashItemCatVendor_LT."Item Category Code" := PurchaseLine_PT."Item Category Code";
                        FashItemCatVendor_LT."Vendor No." := PurchaseLine_PT."Buy-from Vendor No.";
                        FashItemCatVendor_LT.Insert();
                    end;
        end;
    end;

    procedure SetGLQty(var PurchaseLine_PT: Record "Purchase Line")
    begin
        // beterna SKe 20.01.2020 
        // Set qty = 1     
        PurchaseLine_PT.Validate(Quantity, 1);
    end;

    [Scope('OnPrem')]
    procedure CalcAmountLCY(var PurchaseLine_PT: Record "Purchase Line")
    var
        Currency_LT: Record Currency;
        CurrExchRate_LT: Record "Currency Exchange Rate";
        PurchHeader_LT: Record "Purchase Header";
    begin
        // beterna SKe 21.01.2020
        // Calc "Amount (LCY)"
        PurchHeader_LT.get(PurchaseLine_PT."Document Type", PurchaseLine_PT."Document No.");
        Currency_LT.InitRoundingPrecision();
        if PurchHeader_LT."Currency Code" <> '' then
            PurchaseLine_PT."Amount (LCY)" := Round(CurrExchRate_LT.ExchangeAmtFCYToLCY(PurchaseLine_PT.GetDate(), PurchaseLine_PT."Currency Code", PurchaseLine_PT.Amount,
              PurchHeader_LT."Currency Factor"), Currency_LT."Amount Rounding Precision")
        else
            PurchaseLine_PT."Amount (LCY)" := Round(PurchaseLine_PT.Amount, Currency_LT."Amount Rounding Precision");

    end;

    [Scope('OnPrem')]
    procedure GetVariant_FN(var OrderLine_PT: Record "Purchase Line"; CurrFieldNo_P: Integer)
    var
        Variant_LT: Record "Item Variant";
        FashionCreateNewVariants_LC: Codeunit "Create Variants and more";
        PurchaseLineFunctions_LC: Codeunit "Purchase Line Functions";
    begin
        if (OrderLine_PT."Ident Numbers Type" <> OrderLine_PT."Ident Numbers Type"::Default) then
            if (OrderLine_PT.Type = OrderLine_PT.Type::Item) and (OrderLine_PT."No." <> '') then begin
                if (OrderLine_PT.Colour = '') or (OrderLine_PT."Size Run" = '') or (OrderLine_PT.Size = '') then begin
                    if OrderLine_PT."Variant Code" <> '' then
                        OrderLine_PT."Variant Code" := '';
                end else
                    if OrderLine_PT."Variant Code" <> '' then begin
                        Variant_LT.Get(OrderLine_PT."No.", OrderLine_PT."Variant Code");
                        OrderLine_PT.TestField(Colour, Variant_LT.Colour);
                        OrderLine_PT.TestField("Size Run", Variant_LT."Size Run");
                        OrderLine_PT.TestField(Size, Variant_LT.Size);
                    end else begin
                        Variant_LT.SetRange("Item No.", OrderLine_PT."No.");
                        Variant_LT.SetRange(Colour, OrderLine_PT.Colour);
                        Variant_LT.SetRange("Size Run", OrderLine_PT."Size Run");
                        Variant_LT.SetRange(Size, OrderLine_PT.Size);
                        if Variant_LT.FindFirst() then
                            OrderLine_PT."Variant Code" := Variant_LT.Code
                        else
                            // beterna CLI 08.08.19...
                            // IF NOT MatrixStopedCreateVariants_G THEN
                            //if not PurchHeader."Stop Create Variants" then
                            // ...beterna CLI 08.08.19
                            OrderLine_PT."Variant Code" := FashionCreateNewVariants_LC.CreateNewVariant(OrderLine_PT."No.", OrderLine_PT.Colour, OrderLine_PT."Size Run", OrderLine_PT.Size);
                    end;

                case CurrFieldNo_P of
                    OrderLine_PT.FieldNo(OrderLine_PT.Size):
                        begin
                            OrderLine_PT.UpdateDirectUnitCost(OrderLine_PT.FieldNo(OrderLine_PT.Size));
                            PurchaseLineFunctions_LC.CalcGrossSalesPrice_FN(OrderLine_PT);
                        end;
                    OrderLine_PT.FieldNo(OrderLine_PT."EAN-Code"):
                        begin
                            OrderLine_PT.UpdateDirectUnitCost(OrderLine_PT.FieldNo(OrderLine_PT."EAN-Code"));
                            PurchaseLineFunctions_LC.CalcGrossSalesPrice_FN(OrderLine_PT);
                        end;
                end;
            end;
    end;

    [Scope('OnPrem')]
    procedure CalcCanceledAmountLCY_FN(PurchaseLineSave_PT: Record "Purchase Line"): Decimal
    var
        Currency_LT: Record Currency;
        PurchHeader_LT: Record "Purchase Header";
        CurrExchRate_LT: Record "Currency Exchange Rate";
    begin
        if PurchaseLineSave_PT.Quantity <> 0 then begin
            Currency_LT.InitRoundingPrecision();
            GetPurchHeader(PurchaseLineSave_PT, PurchHeader_LT);
            if PurchHeader_LT."Currency Code" <> '' then
                exit(Round(CurrExchRate_LT.ExchangeAmtFCYToLCY(PurchaseLineSave_PT.GetDate(), PurchaseLineSave_PT."Currency Code", (PurchaseLineSave_PT."Line Amount" /
                  PurchaseLineSave_PT.Quantity) * PurchaseLineSave_PT."Canceled Quantity", PurchHeader_LT."Currency Factor"),
                  Currency_LT."Amount Rounding Precision"))
            else
                exit(Round((PurchaseLineSave_PT."Line Amount" / PurchaseLineSave_PT.Quantity) * PurchaseLineSave_PT."Canceled Quantity",
                  Currency_LT."Amount Rounding Precision"));
        end else
            exit(0);
    end;

    [Scope('OnPrem')]
    procedure UpdCanceledAmountLCY_FN(var PurchaseLine_PT: Record "Purchase Line"): Decimal
    var
        Currency_LT: Record Currency;
        CurrExchRate_LT: Record "Currency Exchange Rate";
        PurchHeader_LT: Record "Purchase Header";
        DiscountAmount_L: Decimal;
        LineAmount_L: Decimal;
    begin
        if not PurchaseLine_PT.Canceled then
            exit;

        DiscountAmount_L := Round(Round(PurchaseLine_PT."Canceled Quantity" *
                            PurchaseLine_PT."Direct Unit Cost", Currency_LT."Amount Rounding Precision") *
                            PurchaseLine_PT."Line Discount %" / 100, Currency_LT."Amount Rounding Precision");

        LineAmount_L := Round(PurchaseLine_PT."Canceled Quantity" * PurchaseLine_PT."Direct Unit Cost",
                        Currency_LT."Amount Rounding Precision") - DiscountAmount_L;

        Currency_LT.InitRoundingPrecision();
        GetPurchHeader(PurchaseLine_PT, PurchHeader_LT);
        if PurchHeader_LT."Currency Code" <> '' then
            PurchaseLine_PT."Canceled Amount (LCY)" := Round(CurrExchRate_LT.ExchangeAmtFCYToLCY(PurchaseLine_PT.GetDate(), PurchaseLine_PT."Currency Code", LineAmount_L,
              PurchHeader_LT."Currency Factor"), Currency_LT."Amount Rounding Precision")
        else
            PurchaseLine_PT."Canceled Amount (LCY)" := Round(LineAmount_L, Currency_LT."Amount Rounding Precision");
    end;

    procedure InitOutstandingAmount_FN(var PurchLine_PT: Record "Purchase Line"; PurchHeader_PT: Record "Purchase Header"; Currency_PT: Record Currency)
    var
        AmountExclVAT_L: Decimal;
    begin
        // beterna SKe 27.01.2020
        // Calc fn amount fields
        if PurchLine_PT.Quantity = 0 then begin
            PurchLine_PT."Net Outstanding Amount" := 0;
            PurchLine_PT."Net Outstanding Amount (LCY)" := 0;
            PurchLine_PT."Outstanding Gross Sales Amount" := 0;
            PurchLine_PT."Outst. Gross Sales Amt. (LCY)" := 0;
        end else begin
            if PurchHeader_PT.Status = PurchHeader_PT.Status::Released then
                AmountExclVAT_L := PurchLine_PT.Amount
            else
                AmountExclVAT_L := (PurchLine_PT."Line Amount" - PurchLine_PT."Inv. Discount Amount");
            PurchLine_PT.Validate(
              PurchLine_PT."Net Outstanding Amount",
              Round(
                AmountExclVAT_L * PurchLine_PT."Outstanding Quantity" / PurchLine_PT.Quantity,
                Currency_PT."Amount Rounding Precision"));

            PurchLine_PT.Validate(
              PurchLine_PT."Outst. Gross Sales Amt. (LCY)",
              Round(
                PurchLine_PT."Gross Sales Price (LCY)" * PurchLine_PT."Outstanding Quantity",
                Currency_PT."Amount Rounding Precision"));
        end;
    end;

    procedure UpdateDirectUnitCost_FN(PurchaseHeader: Record "Purchase Header"; var PurchaseLine: Record "Purchase Line"; CalledByFieldNo: Integer; CallingFieldNo: Integer; var IsHandled: Boolean)
    var
        PurchaseLineFunctions_LC: Codeunit "Purchase Line Functions";
        PurchPriceCalcMgt: Codeunit "Purch. Price Calc. Mgt.";
        PurchaseLineFlags_LC: Codeunit "Purchase Line Flags";
    begin
        // replaces t39 purchase line UpdateDirectUnitCost()
        IsHandled := true;

        if (CallingFieldNo <> 0) and (PurchaseLine."Prod. Order No." <> '') then
            PurchaseLine.UpdateAmounts();

        if ((CalledByFieldNo <> CallingFieldNo) and (CallingFieldNo <> 0)) or
           (PurchaseLine."Prod. Order No." <> '')
        then
            exit;

        if PurchaseLine.Type = PurchaseLine.Type::Item then
            // IF NOT FashNoPriceActualizing_G THEN BEGIN
            if not PurchaseLineFlags_LC.GetFashNoPriceActualizing() then begin
                PurchPriceCalcMgt.FindPurchLinePrice(PurchaseHeader, PurchaseLine, CalledByFieldNo);
                if not (PurchaseLine."Copied From Posted Doc." and PurchaseLine.IsCreditDocType()) then
                    PurchPriceCalcMgt.FindPurchLineLineDisc(PurchaseHeader, PurchaseLine);

                if PurchaseHeader."Total Discount %" <> 0 then
                    PurchaseLine."Line Discount %" := PurchaseHeader."Total Discount %";
                PurchaseLineFunctions_LC.VendorOversizeSurcharge_FN(PurchaseLine, PurchaseHeader);

                PurchaseLine.Validate(PurchaseLine."Direct Unit Cost");
            end;

    end;

    [Scope('OnPrem')]
    procedure CalcQtyToOvership(var PurchaseLine: Record "Purchase Line"; CallingFieldNo: Integer)
    var
        PurchaseLineFlags_LC: Codeunit "Purchase Line Flags";
        OverShipQty_L: Decimal;
        NowToShip_L: Decimal;
    begin
        if PurchaseLineFlags_LC.GetWhseAllowOvership() then
            if Abs(PurchaseLine."Qty. to Receive") > Abs(PurchaseLine."Outstanding Quantity") then begin
                OverShipQty_L := Abs(PurchaseLine."Qty. to Receive") - Abs(PurchaseLine."Outstanding Quantity");
                if PurchaseLine."Qty. to Receive" < 0 then
                    OverShipQty_L := -OverShipQty_L;
                NowToShip_L := PurchaseLine."Qty. to Receive";
                PurchaseLine.Validate(PurchaseLine.Quantity, PurchaseLine.Quantity + OverShipQty_L);
                PurchaseLine."Qty. to Receive" := NowToShip_L;
                PurchaseLine."Qty. to overship" := PurchaseLine."Qty. to overship" + OverShipQty_L;
                PurchaseLine.UpdateAmounts();
            end;
    end;

    [Scope('OnPrem')]
    procedure SkipQtyVerification(NewRecRef: RecordRef; OldRecRef: RecordRef; FieldNumber: Integer; var IsHandled: Boolean)
    var
        PurchaseLineFlags_LC: Codeunit "Purchase Line Flags";
    begin
        // Skip qty check in purchase line
        if PurchaseLineFlags_LC.GetFashionWHAllowChangeQty() then
            IsHandled := true;
    end;

    local procedure GetPurchHeader(var PurchaseLine_PT: Record "Purchase Line"; var PurchHeader_PT: Record "Purchase Header")
    var
        Currency_LT: Record Currency;
    begin
        // beterna CLI 06.08.2019 aus TAB39 Purchase Line kopiert und Parameter/Variablen ergänzt
        PurchaseLine_PT.TestField(PurchaseLine_PT."Document No.");
        if (PurchaseLine_PT."Document Type" <> PurchHeader_PT."Document Type") or (PurchaseLine_PT."Document No." <> PurchHeader_PT."No.") then begin
            PurchHeader_PT.Get(PurchaseLine_PT."Document Type", PurchaseLine_PT."Document No.");
            if PurchHeader_PT."Currency Code" = '' then
                Currency_LT.InitRoundingPrecision()
            else begin
                PurchHeader_PT.TestField("Currency Factor");
                Currency_LT.Get(PurchHeader_PT."Currency Code");
                Currency_LT.TestField("Amount Rounding Precision");
            end;
        end;
    end;
}

