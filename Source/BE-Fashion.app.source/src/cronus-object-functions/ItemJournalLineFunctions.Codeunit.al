codeunit 5079407 "Item Journal Line Functions"
{
    // beterna USC 01.02.2018 - Objekt angelegt
    // beterna USC 01.02.2018 - Quellcode aus C22 ausgelagert
    // beterna CLI 12.10.2018 - #1215 MwSt.-Produktbuchungsgruppe in Artikelbuchblatt übernehmen
    // beterna CLI 03.04.2019 - Code-Isolierung: FN-Code aus COD5895 ausgelagert
    // beterna SKe 24.04.2019 - CopyItemJnlLineFromSalesHeader_FN().
    // beterna KWE 05.08.2019 - Fkt. "InitFields_FN", "GetVariant_FN", "GetEANValues_FN", "GetSalesBonus_FN",
    //                          "GetEAN_FN", "ReservationIsDisabled_FN", "ShowNewDimensions_FN", "CalcGrossSalesPrices_FN",
    //                          "CreateNewDim_FN" aus TAB83 ausgelagert
    //                        - "CopyFromPurchLineToItemJrnlLine_FN", "CopyItemJnlLineFromPurchHeader_FN": FN-Code aus TAB83 ausgelagert


    trigger OnRun()
    begin
    end;

    [Scope('OnPrem')]
    procedure CopyFromSalesLineToItemJrnlLine_FN(var ItemJournalLine_PT: Record "Item Journal Line"; SalesLine_PT: Record "Sales Line")
    var
        BEWarehouseSetup_LT: Record "BE.Warehouse Setup";
        Item_LT: Record Item;
    begin
        // beterna CLI 12.10.2018
        // FN-Felder füllen in CopyFromSalesLine().
        with ItemJournalLine_PT do begin
            "VAT Prod. Posting Group" := SalesLine_PT."VAT Prod. Posting Group";
            "Whse. Source Code" := SalesLine_PT."Sell-to Customer No.";

            // FN WHS
            BEWarehouseSetup_LT.Get();
            if BEWarehouseSetup_LT."Fashion Whse. Entry Posting" then begin
                "Whse. Source Type" := Database::"Sales Line";
                "Whse. Source Subtype" := SalesLine_PT."Document Type";
                "Whse. Source No." := SalesLine_PT."Document No.";
                "Whse. Source Line No." := SalesLine_PT."Line No.";
                "Whse. Source Subline No." := 0;
                case SalesLine_PT."Document Type" of
                    SalesLine_PT."Document Type"::Order:
                        "Whse. Source Document" := "Whse. Source Document"::"S. Order";
                    SalesLine_PT."Document Type"::Invoice:
                        "Whse. Source Document" := "Whse. Source Document"::"S. Invoice";
                    SalesLine_PT."Document Type"::"Credit Memo":
                        "Whse. Source Document" := "Whse. Source Document"::"S. Credit Memo";
                    SalesLine_PT."Document Type"::"Return Order":
                        "Whse. Source Document" := "Whse. Source Document"::"S. Return Order";
                end;
            end;

            // beterna KWE 05.08.2019
            // Übernommen aus TAB83
            Colour := SalesLine_PT.Colour;
            "Statistic Colour Code" := SalesLine_PT."Statistic Colour Code";  // BEDAV USC 16.10.15
            "Size Run" := SalesLine_PT."Size Run";
            Size := SalesLine_PT.Size;
            "Ident Numbers Type" := SalesLine_PT."Ident Numbers Type";
            "EAN-Code" := SalesLine_PT."EAN-Code";
            "Order Season" := SalesLine_PT."Order Season";
            Item_LT.Get(SalesLine_PT."No.");  // BEDAV BL 23.12.2016 statt: "No."
            Season := Item_LT.Season;
            Brand := SalesLine_PT.Brand;
            Division := Item_LT.Division;
            "Main Waregroup" := Item_LT."Main Waregroup";
            "Label Type" := Item_LT."Label Type";
            "Vendor No." := Item_LT."Vendor No.";
            "Vendor Item No." := Item_LT."Vendor Item No.";
            "Agent No." := SalesLine_PT."Agent No.";
            "Order Type (fix)" := SalesLine_PT."Order Type (fix)";
            "Order Type (variable)" := SalesLine_PT."Order Type (variable)";
            "VAT Bus. Posting Gr. (Price)" := SalesLine_PT."VAT Bus. Posting Group";
            "Retail Consigment Type" := SalesLine_PT."Retail Consigment Type";  // BEDAV CZ 12.02.16
            FDim1 := SalesLine_PT.FDim1;
            FDim2 := SalesLine_PT.FDim2;
            FDim3 := SalesLine_PT.FDim3;
            FDim4 := SalesLine_PT.FDim4;
            FDim5 := SalesLine_PT.FDim5;
            FDim6 := SalesLine_PT.FDim6;
            FDim7 := SalesLine_PT.FDim7;
            FDim8 := SalesLine_PT.FDim8;
            FDim9 := SalesLine_PT.FDim9;
            FDim10 := SalesLine_PT.FDim10;

            "Gross Sales Price (LCY)" := SalesLine_PT."Gross Sales Price (LCY)";
            "Valuation Price" := SalesLine_PT."Gross Sales Price (LCY)";
            "Label Price (LCY)" := SalesLine_PT."Label Price (LCY)";
            "Is Innercompany Posting" := SalesLine_PT."Is Innercompany Posting"; //Fashion BEDAV TJ 08.02.17
        end;
    end;

    [Scope('OnPrem')]
    procedure CopyFromPurchLineToItemJrnlLine_FN(var ItemJournalLine_PT: Record "Item Journal Line"; PurchLine_PT: Record "Purchase Line")
    var
        BEWarehouseSetup_LT: Record "BE.Warehouse Setup";
    begin
        // beterna CLI 12.10.2018
        // FN-Felder füllen in CopyFromPurchLine().
        with ItemJournalLine_PT do begin
            "VAT Prod. Posting Group" := PurchLine_PT."VAT Prod. Posting Group";

            // FN WHS
            BEWarehouseSetup_LT.Get();
            if BEWarehouseSetup_LT."Fashion Whse. Entry Posting" then begin
                "Whse. Source Type" := Database::"Purchase Line";
                "Whse. Source Subtype" := PurchLine_PT."Document Type";
                "Whse. Source No." := PurchLine_PT."Document No.";
                "Whse. Source Line No." := PurchLine_PT."Line No.";
                "Whse. Source Subline No." := 0;
                case PurchLine_PT."Document Type" of
                    PurchLine_PT."Document Type"::Order:
                        "Whse. Source Document" := "Whse. Source Document"::"P. Order";
                    PurchLine_PT."Document Type"::Invoice:
                        "Whse. Source Document" := "Whse. Source Document"::"P. Invoice";
                    PurchLine_PT."Document Type"::"Credit Memo":
                        "Whse. Source Document" := "Whse. Source Document"::"P. Credit Memo";
                    PurchLine_PT."Document Type"::"Return Order":
                        "Whse. Source Document" := "Whse. Source Document"::"P. Return Order";
                end;
                "Whse. Source Code" := PurchLine_PT."Buy-from Vendor No.";
            end;

            // beterna KWE 05.08.2019
            // Übernommen aus TAB83
            "Item Category Code" := PurchLine_PT."Item Category Code";
            //"Product Group Code" := PurchLine."Product Group Code";  // beterna CLI 09.12.2018
            "Season Type" := PurchLine_PT."Season Type";
            Colour := PurchLine_PT.Colour;
            "Statistic Colour Code" := PurchLine_PT."Statistic Colour Code";
            "Size Run" := PurchLine_PT."Size Run";
            Size := PurchLine_PT.Size;
            "Ident Numbers Type" := PurchLine_PT."Ident Numbers Type";
            "Gross Sales Price (LCY)" := PurchLine_PT."Gross Sales Price (LCY)";
            "Label Price (LCY)" := PurchLine_PT."Label Price (LCY)";
            "Valuation Price" := PurchLine_PT."Gross Sales Price (LCY)";
            "EAN-Code" := PurchLine_PT."EAN-Code";
            Season := PurchLine_PT.Season;
            "Order Season" := PurchLine_PT."Order Season";
            Brand := PurchLine_PT.Brand;
            Division := PurchLine_PT.Division;
            "Main Waregroup" := PurchLine_PT."Main Waregroup";
            "Campaign No." := PurchLine_PT."Campaign No.";
            "Label Type" := PurchLine_PT."Label Type";
            "Vendor Item No." := PurchLine_PT."Vendor Item No.";
            "Vendor No." := PurchLine_PT."Buy-from Vendor No.";
            "Source Document No." := PurchLine_PT."Document No.";
            "Order Type (fix)" := PurchLine_PT."Order Type (fix)";
            "Order Type (variable)" := PurchLine_PT."Order Type (variable)";
            "Purchase Type" := PurchLine_PT."Purchase Type";
            "Sales Zone" := PurchLine_PT."Sales Zone";
            FDim1 := PurchLine_PT.FDim1;
            FDim2 := PurchLine_PT.FDim2;
            FDim3 := PurchLine_PT.FDim3;
            FDim4 := PurchLine_PT.FDim4;
            FDim5 := PurchLine_PT.FDim5;
            FDim6 := PurchLine_PT.FDim6;
            FDim7 := PurchLine_PT.FDim7;
            FDim8 := PurchLine_PT.FDim8;
            FDim9 := PurchLine_PT.FDim9;
            FDim10 := PurchLine_PT.FDim10;
            "VAT Bus. Posting Gr. (Price)" := PurchLine_PT."VAT Bus. Posting Group";
            "Retail Consigment Type" := PurchLine_PT."Retail Consigment Type";  // BEDAV CZ 12.02.16
            "Is Innercompany Posting" := PurchLine_PT."Is Innercompany Posting"; //Fashion BEDAV TJ 08.02.17
        end;
    end;

    [Scope('OnPrem')]
    procedure CopyFromOrigValueEntryToItemJnlLine_FN(var ItemJnlLine_PT: Record "Item Journal Line"; ValueEntry_PT: Record "Value Entry")
    begin
        // beterna CLI 03.04.2019
        // FN-Felder füllen
        with ValueEntry_PT do begin
            ItemJnlLine_PT.Colour := Colour;
            ItemJnlLine_PT."Size Run" := "Size Run";
            ItemJnlLine_PT.Size := Size;
            ItemJnlLine_PT.Season := Season;
            ItemJnlLine_PT."Order Season" := "Order Season";
            ItemJnlLine_PT.Brand := Brand;
            ItemJnlLine_PT.Division := Division;
            ItemJnlLine_PT."Main Waregroup" := "Main Waregroup";
            ItemJnlLine_PT."Vendor No." := "Vendor No.";
            ItemJnlLine_PT."Vendor Item No." := "Vendor Item No.";
            ItemJnlLine_PT."Statistic Colour Code" := "Statistic Colour Code";
            ItemJnlLine_PT."Campaign No." := "Campaign No.";
            ItemJnlLine_PT."EAN-Code" := "EAN-Code";
            ItemJnlLine_PT."Gross Sales Price (LCY)" := "Gross Sales Price (LCY)";
            ItemJnlLine_PT."Label Price (LCY)" := "Label Price (LCY)";
            ItemJnlLine_PT."Ident Numbers Type" := "Ident Numbers Type";
            ItemJnlLine_PT."Order Type (fix)" := "Order Type (fix)";
            ItemJnlLine_PT."Order Type (variable)" := "Order Type (variable)";
            ItemJnlLine_PT."Purchase Type" := "Purchase Type";
            ItemJnlLine_PT."Sales Zone" := "Sales Zone";
            ItemJnlLine_PT."Item Category Code" := "Item Category Code";
            ItemJnlLine_PT."Salespers./Purch. Code" := "Salespers./Purch. Code";
            ItemJnlLine_PT.FDim1 := FDim1;
            ItemJnlLine_PT.FDim2 := FDim2;
            ItemJnlLine_PT.FDim3 := FDim3;
            ItemJnlLine_PT.FDim4 := FDim4;
            ItemJnlLine_PT.FDim5 := FDim5;
            ItemJnlLine_PT.FDim6 := FDim6;
            ItemJnlLine_PT.FDim7 := FDim7;
            ItemJnlLine_PT.FDim8 := FDim8;
            ItemJnlLine_PT.FDim9 := FDim9;
            ItemJnlLine_PT.FDim10 := FDim10;
            ItemJnlLine_PT."EAN-Code" := "EAN-Code";
            ItemJnlLine_PT."Shipment Posted" := "Shipment Posted";
        end;
    end;

    [Scope('OnPrem')]
    procedure CopyItemJnlLineFromSalesHeader_FN(var ItemJournalLine_PT: Record "Item Journal Line"; SalesHeader_PT: Record "Sales Header")
    begin
        // beterna SKe 24.04.2019
        // FN-Felder füllen in CopyFromSalesLine().
        with ItemJournalLine_PT do begin
            "Salespers./Purch. Code" := SalesHeader_PT."Salesperson Code";
            "Contact No." := SalesHeader_PT."Sell-to Contact No.";  // BEDAV THK 23.04.14
            "Is IC Sale" := SalesHeader_PT."Sell-to IC Partner Code" <> '';
        end;

        // beterna KWE 05.08.2019
        // Übernommen aus TAB83 CopyFromSalesHeader()
        //Fashion BEDAV TJ 13.02.17...
        with ItemJournalLine_PT do
            if SalesHeader_PT."Transfer Order No." <> '' then begin
                "Order Type" := "Order Type"::Transfer;
                "Order No." := SalesHeader_PT."Transfer Order No.";
            end;
        //...Fashion BEDAV TJ 13.02.17
    end;

    [Scope('OnPrem')]
    procedure CopyItemJnlLineFromPurchHeader_FN(var ItemJournalLine_PT: Record "Item Journal Line"; PurchHeader_PT: Record "Purchase Header")
    begin
        // beterna KWE 05.08.2019
        // Übernommen aus TAB83
        with ItemJournalLine_PT do begin
            "Source Purchaser Code" := PurchHeader_PT."Purchaser Code";

            // BEDAV TJ 13.02.17...
            if PurchHeader_PT."Transfer Order No." <> '' then begin
                "Order Type" := "Order Type"::Transfer;
                "Order No." := PurchHeader_PT."Transfer Order No.";
            end;
            // ... BEDAV TJ 13.02.17
        end;
    end;

    [Scope('OnPrem')]
    procedure InitFields_FN(ItemJournalLine_PT: Record "Item Journal Line")
    begin
        // beterna KWE 05.08.2019
        // Übernommen aus TAB83
        with ItemJournalLine_PT do begin
            Colour := '';
            "Size Run" := '';
            Size := '';
            "Gross Sales Price (LCY)" := 0;
            "Valuation Price" := 0;
            "Label Price (LCY)" := 0;
            "EAN-Code" := '';
            Season := '';
            Brand := '';
            "Label Type" := '';
            "Vendor No." := '';
            "Statistic Colour Code" := '';  // BEDAV USC 15.10.15
            "Vendor Item No." := '';
            "Realized Gross Sales Price (L." := 0;
            "Gross Staff Disc. Gr. (LCY)" := 0;
            "Sale Time" := 0T;
            "Cash Register No." := '';
            "Source Document No." := '';
            "Source Purchaser Code" := '';
            "From Import" := false;
            "Staff Discount %" := 0;
            "New Gross Sales Price (LCY)" := 0;
            "New Valuation Price" := 0;
        end;
    end;

    [Scope('OnPrem')]
    procedure GetVariant_FN(var JournalLine_PT: Record "Item Journal Line")
    var
        Variant_LT: Record "Item Variant";
        CreateNewVariants_LC: Codeunit "Create Variants and more";
        UnknownVariantErr: Label 'Unknown variant.';
    begin
        // beterna KWE 05.08.2019
        // Übernommen aus TAB83
        Variant_LT.Reset();
        if (JournalLine_PT."Ident Numbers Type" <> JournalLine_PT."Ident Numbers Type"::Default) then
            if (JournalLine_PT.Colour = '') or (JournalLine_PT."Size Run" = '') or (JournalLine_PT.Size = '') then begin
                if JournalLine_PT."Variant Code" <> '' then
                    JournalLine_PT."Variant Code" := '';
            end else
                if JournalLine_PT."Variant Code" <> '' then begin
                    Variant_LT.Get(Variant_LT."Item No.", JournalLine_PT."Variant Code");
                    JournalLine_PT.TestField(Colour, Variant_LT.Colour);
                    JournalLine_PT.TestField("Size Run", Variant_LT."Size Run");
                    JournalLine_PT.TestField(Size, Variant_LT.Size);
                end else begin
                    Variant_LT.SetRange("Item No.", JournalLine_PT."Item No.");
                    Variant_LT.SetRange(Colour, JournalLine_PT.Colour);
                    Variant_LT.SetRange("Size Run", JournalLine_PT."Size Run");
                    Variant_LT.SetRange(Size, JournalLine_PT.Size);
                    // BEDAV SF 03.02.17 ...
                    if (JournalLine_PT."Entry Type" = JournalLine_PT."Entry Type"::Purchase)
                    //STATT:
                    //IF (JournalLine_PT."Entry Type" = JournalLine_PT."Entry Type"::Purchase) OR
                    //   (JournalLine_PT."Entry Type" = JournalLine_PT."Entry Type"::"Positive Adjmt.")
                    // ... BEDAV SF 03.02.17
                    then
                        if Variant_LT.FindFirst() then begin
                            Variant_LT.TestField("Blocked for Purchase", false);
                            JournalLine_PT.Validate("Variant Code", Variant_LT.Code)
                        end else begin
                            JournalLine_PT."Variant Code" := CreateNewVariants_LC.CreateNewVariant(JournalLine_PT."Item No.",
                                                                                                   JournalLine_PT.Colour,
                                                                                                   JournalLine_PT."Size Run",
                                                                                                   JournalLine_PT.Size);
                            JournalLine_PT.Validate("Variant Code");
                        end
                    else
                        if Variant_LT.FindFirst() then
                            JournalLine_PT.Validate("Variant Code", Variant_LT.Code)
                        else
                            Error(UnknownVariantErr);
                end;
    end;

    [Scope('OnPrem')]
    procedure GetEANValues_FN(EANNo_P: Code[20]; var JournalLine_PT: Record "Item Journal Line")
    var
        EAN_LT: Record EAN;
    begin
        // beterna KWE 05.08.201
        // Übernommen aus TAB83
        if JournalLine_PT."Entry Type" in [JournalLine_PT."Entry Type"::Sale, JournalLine_PT."Entry Type"::"Negative Adjmt."] then
            EAN_LT.Get(EANNo_P);
        if EAN_LT.Get(EANNo_P) then
            with JournalLine_PT do begin
                "Item No." := EAN_LT."Item No.";
                Validate("Item No.");
                "EAN-Code" := EANNo_P;
                Validate("Variant Code", EAN_LT."Variant Code");
            end;
    end;

    [Scope('OnPrem')]
    procedure GetSalesBonus_FN(var ItemJournalLine_PT: Record "Item Journal Line")
    var
        SalesBonusItem_LT: Record "Sales Bonus Item";
    begin
        // beterna KWE 05.08.2019
        // Übernommen aus TAB83
        if ItemJournalLine_PT."Entry Type" <> ItemJournalLine_PT."Entry Type"::Sale then
            exit;

        // 1. Item
        SalesBonusItem_LT.Reset();
        SalesBonusItem_LT.SetRange(Type, SalesBonusItem_LT.Type::Item);
        SalesBonusItem_LT.SetRange(Code, ItemJournalLine_PT."Item No.");
        SalesBonusItem_LT.SetFilter("Item Variant", '%1|%2', ItemJournalLine_PT."Variant Code", '');
        SalesBonusItem_LT.SetFilter(Colour, '%1|%2', ItemJournalLine_PT.Colour, '');
        SalesBonusItem_LT.SetFilter("Size Run", '%1|%2', ItemJournalLine_PT."Size Run", '');
        SalesBonusItem_LT.SetFilter(Size, '%1|%2', ItemJournalLine_PT.Size, '');
        SalesBonusItem_LT.SetFilter("Location Code", '%1|%2', ItemJournalLine_PT."Location Code", '');
        SalesBonusItem_LT.SetFilter("Start Date", '<=%1', ItemJournalLine_PT."Posting Date");
        SalesBonusItem_LT.SetFilter("End Date", '>%1|%2', ItemJournalLine_PT."Posting Date", 0D);
        if SalesBonusItem_LT.FindLast() then
            ItemJournalLine_PT."Sales Bonus" := SalesBonusItem_LT."Bonus Code";

        // 2. Brand
        // 2.1. without Subtype
        if (ItemJournalLine_PT."Sales Bonus" = '') and (ItemJournalLine_PT.Brand <> '') then begin
            SalesBonusItem_LT.Reset();
            SalesBonusItem_LT.SetRange(Type, SalesBonusItem_LT.Type::Brand);
            SalesBonusItem_LT.SetRange(Code, ItemJournalLine_PT.Brand);
            SalesBonusItem_LT.SetRange(Subtype, SalesBonusItem_LT.Subtype::" ");
            SalesBonusItem_LT.SetFilter("Sub Code", '%1', '');
            SalesBonusItem_LT.SetFilter("Item Variant", '%1', '');
            SalesBonusItem_LT.SetFilter(Colour, '%1', '');
            SalesBonusItem_LT.SetFilter("Size Run", '%1', '');
            SalesBonusItem_LT.SetFilter(Size, '%1', '');
            SalesBonusItem_LT.SetFilter("Location Code", '%1|%2', ItemJournalLine_PT."Location Code", '');
            SalesBonusItem_LT.SetFilter("Start Date", '<=%1', ItemJournalLine_PT."Posting Date");
            SalesBonusItem_LT.SetFilter("End Date", '>%1|%2', ItemJournalLine_PT."Posting Date", 0D);
            if SalesBonusItem_LT.FindLast() then
                ItemJournalLine_PT."Sales Bonus" := SalesBonusItem_LT."Bonus Code";
        end;
        // 2.2. with Subtype::Division
        if (ItemJournalLine_PT."Sales Bonus" = '') and (ItemJournalLine_PT.Brand <> '') then begin
            SalesBonusItem_LT.Reset();
            SalesBonusItem_LT.SetRange(Type, SalesBonusItem_LT.Type::Brand);
            SalesBonusItem_LT.SetRange(Code, ItemJournalLine_PT.Brand);
            SalesBonusItem_LT.SetRange(Subtype, SalesBonusItem_LT.Subtype::Division);
            SalesBonusItem_LT.SetFilter("Sub Code", '%1', ItemJournalLine_PT.Division);
            SalesBonusItem_LT.SetFilter("Item Variant", '%1', '');
            SalesBonusItem_LT.SetFilter(Colour, '%1', '');
            SalesBonusItem_LT.SetFilter("Size Run", '%1', '');
            SalesBonusItem_LT.SetFilter(Size, '%1', '');
            SalesBonusItem_LT.SetFilter("Location Code", '%1|%2', ItemJournalLine_PT."Location Code", '');
            SalesBonusItem_LT.SetFilter("Start Date", '<=%1', ItemJournalLine_PT."Posting Date");
            SalesBonusItem_LT.SetFilter("End Date", '>%1|%2', ItemJournalLine_PT."Posting Date", 0D);
            if SalesBonusItem_LT.FindLast() then
                ItemJournalLine_PT."Sales Bonus" := SalesBonusItem_LT."Bonus Code";
        end;
        // 2.3. with Subtype::"Main Waregroup"
        if (ItemJournalLine_PT."Sales Bonus" = '') and (ItemJournalLine_PT.Brand <> '') then begin
            SalesBonusItem_LT.Reset();
            SalesBonusItem_LT.SetRange(Type, SalesBonusItem_LT.Type::Brand);
            SalesBonusItem_LT.SetRange(Code, ItemJournalLine_PT.Brand);
            SalesBonusItem_LT.SetRange(Subtype, SalesBonusItem_LT.Subtype::"Main Waregroup");
            SalesBonusItem_LT.SetFilter("Sub Code", '%1', ItemJournalLine_PT."Main Waregroup");
            SalesBonusItem_LT.SetFilter("Item Variant", '%1', '');
            SalesBonusItem_LT.SetFilter(Colour, '%1', '');
            SalesBonusItem_LT.SetFilter("Size Run", '%1', '');
            SalesBonusItem_LT.SetFilter(Size, '%1', '');
            SalesBonusItem_LT.SetFilter("Location Code", '%1|%2', ItemJournalLine_PT."Location Code", '');
            SalesBonusItem_LT.SetFilter("Start Date", '<=%1', ItemJournalLine_PT."Posting Date");
            SalesBonusItem_LT.SetFilter("End Date", '>%1|%2', ItemJournalLine_PT."Posting Date", 0D);
            if SalesBonusItem_LT.FindLast() then
                ItemJournalLine_PT."Sales Bonus" := SalesBonusItem_LT."Bonus Code";
        end;
        // 2.4. with Subtype::"Item Category"
        if (ItemJournalLine_PT."Sales Bonus" = '') and (ItemJournalLine_PT.Brand <> '') then begin
            SalesBonusItem_LT.Reset();
            SalesBonusItem_LT.SetRange(Type, SalesBonusItem_LT.Type::Brand);
            SalesBonusItem_LT.SetRange(Code, ItemJournalLine_PT.Brand);
            SalesBonusItem_LT.SetRange(Subtype, SalesBonusItem_LT.Subtype::"Item Category");
            SalesBonusItem_LT.SetFilter("Sub Code", '%1', ItemJournalLine_PT."Item Category Code");
            SalesBonusItem_LT.SetFilter("Item Variant", '%1', '');
            SalesBonusItem_LT.SetFilter(Colour, '%1', '');
            SalesBonusItem_LT.SetFilter("Size Run", '%1', '');
            SalesBonusItem_LT.SetFilter(Size, '%1', '');
            SalesBonusItem_LT.SetFilter("Location Code", '%1|%2', ItemJournalLine_PT."Location Code", '');
            SalesBonusItem_LT.SetFilter("Start Date", '<=%1', ItemJournalLine_PT."Posting Date");
            SalesBonusItem_LT.SetFilter("End Date", '>%1|%2', ItemJournalLine_PT."Posting Date", 0D);
            if SalesBonusItem_LT.FindLast() then
                ItemJournalLine_PT."Sales Bonus" := SalesBonusItem_LT."Bonus Code";
        end;

        // 3. Vendor
        // 3.1. without Subtype
        if (ItemJournalLine_PT."Sales Bonus" = '') and (ItemJournalLine_PT."Vendor No." <> '') then begin
            SalesBonusItem_LT.Reset();
            SalesBonusItem_LT.SetRange(Type, SalesBonusItem_LT.Type::Vendor);
            SalesBonusItem_LT.SetRange(Code, ItemJournalLine_PT."Vendor No.");
            SalesBonusItem_LT.SetRange(Subtype, SalesBonusItem_LT.Subtype::" ");
            SalesBonusItem_LT.SetFilter("Sub Code", '%1', '');
            SalesBonusItem_LT.SetFilter("Item Variant", '%1', '');
            SalesBonusItem_LT.SetFilter(Colour, '%1', '');
            SalesBonusItem_LT.SetFilter("Size Run", '%1', '');
            SalesBonusItem_LT.SetFilter(Size, '%1', '');
            SalesBonusItem_LT.SetFilter("Location Code", '%1|%2', ItemJournalLine_PT."Location Code", '');
            SalesBonusItem_LT.SetFilter("Start Date", '<=%1', ItemJournalLine_PT."Posting Date");
            SalesBonusItem_LT.SetFilter("End Date", '>%1|%2', ItemJournalLine_PT."Posting Date", 0D);
            if SalesBonusItem_LT.FindLast() then
                ItemJournalLine_PT."Sales Bonus" := SalesBonusItem_LT."Bonus Code";
        end;
        // 3.2. with Subtype::Division
        if (ItemJournalLine_PT."Sales Bonus" = '') and (ItemJournalLine_PT."Vendor No." <> '') then begin
            SalesBonusItem_LT.Reset();
            SalesBonusItem_LT.SetRange(Type, SalesBonusItem_LT.Type::Vendor);
            SalesBonusItem_LT.SetRange(Code, ItemJournalLine_PT."Vendor No.");
            SalesBonusItem_LT.SetRange(Subtype, SalesBonusItem_LT.Subtype::Division);
            SalesBonusItem_LT.SetFilter("Sub Code", '%1', ItemJournalLine_PT.Division);
            SalesBonusItem_LT.SetFilter("Item Variant", '%1', '');
            SalesBonusItem_LT.SetFilter(Colour, '%1', '');
            SalesBonusItem_LT.SetFilter("Size Run", '%1', '');
            SalesBonusItem_LT.SetFilter(Size, '%1', '');
            SalesBonusItem_LT.SetFilter("Location Code", '%1|%2', ItemJournalLine_PT."Location Code", '');
            SalesBonusItem_LT.SetFilter("Start Date", '<=%1', ItemJournalLine_PT."Posting Date");
            SalesBonusItem_LT.SetFilter("End Date", '>%1|%2', ItemJournalLine_PT."Posting Date", 0D);
            if SalesBonusItem_LT.FindLast() then
                ItemJournalLine_PT."Sales Bonus" := SalesBonusItem_LT."Bonus Code";
        end;
        // 3.3. with Subtype::"Main Waregroup"
        if (ItemJournalLine_PT."Sales Bonus" = '') and (ItemJournalLine_PT."Vendor No." <> '') then begin
            SalesBonusItem_LT.SetRange(Type, SalesBonusItem_LT.Type::Vendor);
            SalesBonusItem_LT.SetRange(Code, ItemJournalLine_PT."Vendor No.");
            SalesBonusItem_LT.SetRange(Subtype, SalesBonusItem_LT.Subtype::"Main Waregroup");
            SalesBonusItem_LT.SetFilter("Sub Code", '%1', ItemJournalLine_PT."Main Waregroup");
            SalesBonusItem_LT.SetFilter("Item Variant", '%1', '');
            SalesBonusItem_LT.SetFilter(Colour, '%1', '');
            SalesBonusItem_LT.SetFilter("Size Run", '%1', '');
            SalesBonusItem_LT.SetFilter(Size, '%1', '');
            SalesBonusItem_LT.SetFilter("Location Code", '%1|%2', ItemJournalLine_PT."Location Code", '');
            SalesBonusItem_LT.SetFilter("Start Date", '<=%1', ItemJournalLine_PT."Posting Date");
            SalesBonusItem_LT.SetFilter("End Date", '>%1|%2', ItemJournalLine_PT."Posting Date", 0D);
            if SalesBonusItem_LT.FindLast() then
                ItemJournalLine_PT."Sales Bonus" := SalesBonusItem_LT."Bonus Code";
        end;
        // 3.4. with Subtype::"Item Category"
        if (ItemJournalLine_PT."Sales Bonus" = '') and (ItemJournalLine_PT."Vendor No." <> '') then begin
            SalesBonusItem_LT.SetRange(Type, SalesBonusItem_LT.Type::Vendor);
            SalesBonusItem_LT.SetRange(Code, ItemJournalLine_PT."Vendor No.");
            SalesBonusItem_LT.SetRange(Subtype, SalesBonusItem_LT.Subtype::"Item Category");
            SalesBonusItem_LT.SetFilter("Sub Code", '%1', ItemJournalLine_PT."Item Category Code");
            SalesBonusItem_LT.SetFilter("Item Variant", '%1', '');
            SalesBonusItem_LT.SetFilter(Colour, '%1', '');
            SalesBonusItem_LT.SetFilter("Size Run", '%1', '');
            SalesBonusItem_LT.SetFilter(Size, '%1', '');
            SalesBonusItem_LT.SetFilter("Location Code", '%1|%2', ItemJournalLine_PT."Location Code", '');
            SalesBonusItem_LT.SetFilter("Start Date", '<=%1', ItemJournalLine_PT."Posting Date");
            SalesBonusItem_LT.SetFilter("End Date", '>%1|%2', ItemJournalLine_PT."Posting Date", 0D);
            if SalesBonusItem_LT.Find('+') then
                ItemJournalLine_PT."Sales Bonus" := SalesBonusItem_LT."Bonus Code";
        end;

        // 4. Sales Person
        // 4.1. without Subtype
        if (ItemJournalLine_PT."Sales Bonus" = '') and (ItemJournalLine_PT."Salespers./Purch. Code" <> '') then begin
            SalesBonusItem_LT.Reset();
            SalesBonusItem_LT.SetRange(Type, SalesBonusItem_LT.Type::"Sales Person");
            SalesBonusItem_LT.SetRange(Code, ItemJournalLine_PT."Salespers./Purch. Code");
            SalesBonusItem_LT.SetRange(Subtype, SalesBonusItem_LT.Subtype::" ");
            SalesBonusItem_LT.SetFilter("Sub Code", '%1', '');
            SalesBonusItem_LT.SetFilter("Item Variant", '%1', '');
            SalesBonusItem_LT.SetFilter(Colour, '%1', '');
            SalesBonusItem_LT.SetFilter("Size Run", '%1', '');
            SalesBonusItem_LT.SetFilter(Size, '%1', '');
            SalesBonusItem_LT.SetFilter("Location Code", '%1|%2', ItemJournalLine_PT."Location Code", '');
            SalesBonusItem_LT.SetFilter("Start Date", '<=%1', ItemJournalLine_PT."Posting Date");
            SalesBonusItem_LT.SetFilter("End Date", '>%1|%2', ItemJournalLine_PT."Posting Date", 0D);
            if SalesBonusItem_LT.FindLast() then
                ItemJournalLine_PT."Sales Bonus" := SalesBonusItem_LT."Bonus Code";
        end;
        // 4.2. with Subtype::Division
        if (ItemJournalLine_PT."Sales Bonus" = '') and (ItemJournalLine_PT."Salespers./Purch. Code" <> '') then begin
            SalesBonusItem_LT.Reset();
            SalesBonusItem_LT.SetRange(Type, SalesBonusItem_LT.Type::"Sales Person");
            SalesBonusItem_LT.SetRange(Code, ItemJournalLine_PT."Salespers./Purch. Code");
            SalesBonusItem_LT.SetRange(Subtype, SalesBonusItem_LT.Subtype::Division);
            SalesBonusItem_LT.SetFilter("Sub Code", '%1', ItemJournalLine_PT.Division);
            SalesBonusItem_LT.SetFilter("Item Variant", '%1', '');
            SalesBonusItem_LT.SetFilter(Colour, '%1', '');
            SalesBonusItem_LT.SetFilter("Size Run", '%1', '');
            SalesBonusItem_LT.SetFilter(Size, '%1', '');
            SalesBonusItem_LT.SetFilter("Location Code", '%1|%2', ItemJournalLine_PT."Location Code", '');
            SalesBonusItem_LT.SetFilter("Start Date", '<=%1', ItemJournalLine_PT."Posting Date");
            SalesBonusItem_LT.SetFilter("End Date", '>%1|%2', ItemJournalLine_PT."Posting Date", 0D);
            if SalesBonusItem_LT.FindLast() then
                ItemJournalLine_PT."Sales Bonus" := SalesBonusItem_LT."Bonus Code";
        end;
        // 4.3. with Subtype::"Main Waregroup"
        if (ItemJournalLine_PT."Sales Bonus" = '') and (ItemJournalLine_PT."Salespers./Purch. Code" <> '') then begin
            SalesBonusItem_LT.Reset();
            SalesBonusItem_LT.SetRange(Type, SalesBonusItem_LT.Type::"Sales Person");
            SalesBonusItem_LT.SetRange(Code, ItemJournalLine_PT."Salespers./Purch. Code");
            SalesBonusItem_LT.SetRange(Subtype, SalesBonusItem_LT.Subtype::"Main Waregroup");
            SalesBonusItem_LT.SetFilter("Sub Code", '%1', ItemJournalLine_PT."Main Waregroup");
            SalesBonusItem_LT.SetFilter("Item Variant", '%1', '');
            SalesBonusItem_LT.SetFilter(Colour, '%1', '');
            SalesBonusItem_LT.SetFilter("Size Run", '%1', '');
            SalesBonusItem_LT.SetFilter(Size, '%1', '');
            SalesBonusItem_LT.SetFilter("Location Code", '%1|%2', ItemJournalLine_PT."Location Code", '');
            SalesBonusItem_LT.SetFilter("Start Date", '<=%1', ItemJournalLine_PT."Posting Date");
            SalesBonusItem_LT.SetFilter("End Date", '>%1|%2', ItemJournalLine_PT."Posting Date", 0D);
            if SalesBonusItem_LT.FindLast() then
                ItemJournalLine_PT."Sales Bonus" := SalesBonusItem_LT."Bonus Code";
        end;
        // 4.4. with Subtype::"Item Category"
        if (ItemJournalLine_PT."Sales Bonus" = '') and (ItemJournalLine_PT."Salespers./Purch. Code" <> '') then begin
            SalesBonusItem_LT.Reset();
            SalesBonusItem_LT.SetRange(Type, SalesBonusItem_LT.Type::"Sales Person");
            SalesBonusItem_LT.SetRange(Code, ItemJournalLine_PT."Salespers./Purch. Code");
            SalesBonusItem_LT.SetRange(Subtype, SalesBonusItem_LT.Subtype::"Item Category");
            SalesBonusItem_LT.SetFilter("Sub Code", '%1', ItemJournalLine_PT."Item Category Code");
            SalesBonusItem_LT.SetFilter("Item Variant", '%1', '');
            SalesBonusItem_LT.SetFilter(Colour, '%1', '');
            SalesBonusItem_LT.SetFilter("Size Run", '%1', '');
            SalesBonusItem_LT.SetFilter(Size, '%1', '');
            SalesBonusItem_LT.SetFilter("Location Code", '%1|%2', ItemJournalLine_PT."Location Code", '');
            SalesBonusItem_LT.SetFilter("Start Date", '<=%1', ItemJournalLine_PT."Posting Date");
            SalesBonusItem_LT.SetFilter("End Date", '>%1|%2', ItemJournalLine_PT."Posting Date", 0D);
            if SalesBonusItem_LT.FindLast() then
                ItemJournalLine_PT."Sales Bonus" := SalesBonusItem_LT."Bonus Code";
        end;
    end;

    [Scope('OnPrem')]
    procedure GetEAN_FN(var ItemJournalLine_PT: Record "Item Journal Line"): Boolean
    var
        EAN_LT: Record EAN;
    begin
        // beterna KWE 05.08.2019
        // Übernommen aus TAB83
        with ItemJournalLine_PT do begin
            if ("Ident Numbers Type" <> "Ident Numbers Type"::Default) and ("Variant Code" = '') then
                exit;

            // BEDAV SF 22.02.16...
            if EAN_LT.GetEAN_FN(ItemJournalLine_PT."Item No.", ItemJournalLine_PT."Variant Code", EAN_LT) then
                "EAN-Code" := EAN_LT.Code
            // ...BEDAV SF 22.02.16
        end;
    end;

    [Scope('OnPrem')]
    procedure ShowNewDimensions_FN(var ItemJournalLine_PT: Record "Item Journal Line")
    var
        DimensionManagement_LC: Codeunit DimensionManagement;
    begin
        // beterna KWE 05.08.2019
        // Übernommen aus TAB83

        ItemJournalLine_PT."Dimension Set ID" :=
          DimensionManagement_LC.EditDimensionSet(
            ItemJournalLine_PT."Dimension Set ID", StrSubstNo('%1 %2 %3', ItemJournalLine_PT."Journal Template Name", ItemJournalLine_PT."Journal Batch Name", ItemJournalLine_PT."Line No."),
            ItemJournalLine_PT."New Shortcut Dimension 1 Code", ItemJournalLine_PT."New Shortcut Dimension 2 Code");
    end;

    [Scope('OnPrem')]
    procedure CalcGrossSalesPrices_FN(var ItemJournalLine_PT: Record "Item Journal Line")
    var
        SalesPriceCalcFunctions_LC: Codeunit "Sales Price Calc. Functions";
    begin
        // beterna KWE 05.08.2019
        // Übernommen aus TAB83

        with ItemJournalLine_PT do begin
            // beterna BL 30.07.2018 ...
            if "Item No." = '' then
                exit;
            // ... beterna BL 30.07.2018

            Validate("Gross Sales Price (LCY)", SalesPriceCalcFunctions_LC.GetGrossSalesPriceForLocation_FN(2, "Item No.", "Variant Code", "Location Code", "Posting Date"));

            if "Entry Type" = "Entry Type"::Transfer then
                Validate("New Gross Sales Price (LCY)", SalesPriceCalcFunctions_LC.GetGrossSalesPriceForLocation_FN(2, "Item No.", "Variant Code", "New Location Code", "Posting Date"));
        end;
    end;

    [Scope('OnPrem')]
    procedure CreateNewDim_FN(var ItemJournalLine_PT: Record "Item Journal Line"; Type1: Integer; No1: Code[20]; Type2: Integer; No2: Code[20]; Type3: Integer; No3: Code[20]; Type4: Integer; No4: Code[20])
    var
        DimensionManagement_LC: Codeunit DimensionManagement;
        TableID: array[10] of Integer;
        No: array[10] of Code[20];
    begin
        // beterna KWE 05.08.2019
        // Übernommen aus TAB83
        with ItemJournalLine_PT do begin
            "New Shortcut Dimension 1 Code" := '';
            "New Shortcut Dimension 2 Code" := '';
            "New Dimension Set ID" := 0;

            if "Entry Type" = "Entry Type"::Transfer then begin
                TableID[1] := Type1;
                No[1] := No1;
                TableID[2] := Type2;
                No[2] := No2;
                TableID[3] := Type3;
                No[3] := No3;

                // Für DIM vom Lagerort
                TableID[4] := Type4;
                No[4] := No4;

                "New Dimension Set ID" :=
                  DimensionManagement_LC.GetDefaultDimID(
                    TableID, No, "Source Code",
                    "New Shortcut Dimension 1 Code", "New Shortcut Dimension 2 Code", 0, 0);
            end;
        end;
    end;

    [Scope('OnPrem')]
    procedure ValidateVariantCode_FN(var ItemJnlLine_PT: Record "Item Journal Line"; VariantCode2_P: Code[10]; IsHandled_P: Boolean);
    begin
        // beterna CLI 30.10.19 aus Report 5899 Calculate Inventory Values Fkt. InsertItemJnlLine
        ItemJnlLine_PT.Validate("Variant Code", VariantCode2_P);
        IsHandled_P := true;
    end;

    [Scope('OnPrem')]
    procedure FillFNFieldsForItemNo(var ItemJournalLine: Record "Item Journal Line"; Item: Record Item);
    var
        SalesReceivablesSetup_LT: Record "Sales & Receivables Setup";
    begin
        // beterna SKe 28.01.2020
        // Fill FN fields
        with ItemJournalLine do begin
            "Item No. 2" := Item."No. 2";
            // BEDAV TK 06.07.2015...
            if Item."VAT Bus. Posting Gr. (Price)" <> '' then
                "VAT Bus. Posting Gr. (Price)" := Item."VAT Bus. Posting Gr. (Price)"
            else begin
                SalesReceivablesSetup_LT.Get();
                "VAT Bus. Posting Gr. (Price)" := SalesReceivablesSetup_LT."VAT Bus. Posting Gr. (Price)";
            end;
            // ...BEDAV TK 06.07.2015
            "VAT Prod. Posting Group" := Item."VAT Prod. Posting Group";
            Season := Item.Season;
            Brand := Item.Brand;
            Division := Item.Division;
            "Main Waregroup" := Item."Main Waregroup";
            Validate("Ident Numbers Type", Item."Ident Numbers Type");

            // für Standardartikel
            CalcGrossSalesPrices_FN(ItemJournalLine);

            "Valuation Price" := Item."Unit Price";
            "Label Price (LCY)" := Item."Label Price (LCY)";
            "Vendor No." := Item."Vendor No.";
            "Vendor Item No." := Item."Vendor Item No.";
            "Purchase Type" := Item."Purchase Type";
            FDim1 := Item.FDim1;
            FDim2 := Item.FDim2;
            FDim3 := Item.FDim3;
            FDim4 := Item.FDim4;
            FDim5 := Item.FDim5;
            FDim6 := Item.FDim6;
            FDim7 := Item.FDim7;
            FDim8 := Item.FDim8;
            FDim9 := Item.FDim9;
            FDim10 := Item.FDim10;
        end;
    end;

    [Scope('OnPrem')]
    procedure FillFNFieldsForVariantCode(var ItemJournalLine_PT: Record "Item Journal Line"; var xItemJournalLine_PT: Record "Item Journal Line");
    var
        ItemVariant_LT: Record "Item Variant";
        ColourAssi_LT: Record "Colours Assigned";
    begin
        // beterna SKe 28.01.2020
        // Fill FN fields
        with ItemJournalLine_PT do
            if "Variant Code" <> '' then begin
                ItemVariant_LT.Get("Item No.", "Variant Code");
                Colour := ItemVariant_LT.Colour;
                "Size Run" := ItemVariant_LT."Size Run";
                Size := ItemVariant_LT.Size;

                if ("Item No." <> '') and (Colour <> '') then begin
                    ColourAssi_LT.Get("Item No.", Colour);
                    "Statistic Colour Code" := ColourAssi_LT."Statistic Colour Code";  // BEDAV USC 15.10.15
                    "Colour Description" := ColourAssi_LT."Colour Description";
                end;

                if "Variant Code" <> xItemJournalLine_PT."Variant Code" then
                    "EAN-Code" := '';
                GetEAN_FN(ItemJournalLine_PT);
            end;
    end;

    [Scope('OnPrem')]
    procedure CreateFNDimForItemNo(var ItemJnlLine_PT: Record "Item Journal Line");
    begin
        // beterna SKe 28.01.2020
        with ItemJnlLine_PT do begin
            if "Item No." = '' then begin
                CreateNewDim_FN(
                  ItemJnlLine_PT,
                  Database::Item, "Item No.",
                  Database::"Salesperson/Purchaser", "Salespers./Purch. Code",
                  Database::"Work Center", "Work Center No.",
                  Database::Location, "New Location Code");
                exit;
            end;

            if ((not ("Order Type" in ["Order Type"::Production, "Order Type"::Assembly])) or ("Order No." = '')) and not "Phys. Inventory"
                then
                CreateNewDim_FN(
                  ItemJnlLine_PT,
                  Database::Item, "Item No.",
                  Database::"Salesperson/Purchaser", "Salespers./Purch. Code",
                  Database::"Work Center", "Work Center No.",
                  Database::Location, "New Location Code");
        end;
    end;

    [Scope('OnPrem')]
    procedure FillGenBusPostingGroup(var ItemJnlLine_PT: Record "Item Journal Line");
    var
        FashionSetup_LT: Record "Fashion Setup";
    begin
        // beterna SKe 28.01.2020
        // Get() Gen. Bus. Posting Group from Fashion Setup
        with ItemJnlLine_PT do
            if "Entry Type" in ["Entry Type"::Transfer] then begin
                FashionSetup_LT.Get();
                "Gen. Bus. Posting Group" := FashionSetup_LT."Gen. Bus. Posting Group Tr.";
            end;
    end;

    [Scope('OnPrem')]
    procedure CalcGrossSalesPricesForPostingDate(var ItemJnlLine_PT: Record "Item Journal Line"; var xItemJnlLine_PT: Record "Item Journal Line");
    begin
        // beterna SKe 28.01.2020
        with ItemJnlLine_PT do
            if xItemJnlLine_PT."Posting Date" <> "Posting Date" then
                CalcGrossSalesPrices_FN(ItemJnlLine_PT);
    end;

    [Scope('OnPrem')]
    procedure CalcGrossSalesPricesForLocationCode(var ItemJnlLine_PT: Record "Item Journal Line"; var xItemJnlLine_PT: Record "Item Journal Line");
    begin
        // beterna SKe 28.01.2020
        with ItemJnlLine_PT do
            if xItemJnlLine_PT."Location Code" <> "Location Code" then
                CalcGrossSalesPrices_FN(ItemJnlLine_PT);
    end;

    [Scope('OnPrem')]
    procedure CalcGrossSalesPricesForNewLocationCode(var ItemJnlLine_PT: Record "Item Journal Line"; var xItemJnlLine_PT: Record "Item Journal Line");
    begin
        // beterna SKe 28.01.2020
        with ItemJnlLine_PT do
            if xItemJnlLine_PT."New Location Code" <> "New Location Code" then
                CalcGrossSalesPrices_FN(ItemJnlLine_PT);
    end;

    [Scope('OnPrem')]
    procedure ClearDiscountAmountGross(var ItemJnlLine_PT: Record "Item Journal Line");
    begin
        // beterna SKe 28.01.2020
        with ItemJnlLine_PT do
            if ("Realized Gross Sales Price (L." <> 0) and ("Entry Type" = "Entry Type"::Sale) then
                Validate("Realized Gross Sales Price (L.")
            else
                "Discount Amount Gross (LCY)" := 0;
    end;

    [Scope('OnPrem')]
    procedure CreateDimensionsForLocation(var ItemJournalLine_PT: Record "Item Journal Line")
    begin
        // beterna SKe 28.01.2020
        with ItemJournalLine_PT do begin
            CreateDim(
              Database::Item, "Item No.",
              Database::"Salesperson/Purchaser", "Salespers./Purch. Code",
              Database::"Work Center", "Work Center No.");

            CreateNewDim_FN(
              ItemJournalLine_PT,
              Database::Item, "Item No.",
              Database::"Salesperson/Purchaser", "Salespers./Purch. Code",
              Database::"Work Center", "Work Center No.",
              Database::Location, "New Location Code");
        end;
    end;

    [Scope('OnPrem')]
    procedure CreateDimensionsForSalespersPurchCode(var ItemJournalLine_PT: Record "Item Journal Line")
    begin
        // beterna SKe 28.01.2020
        with ItemJournalLine_PT do
            CreateNewDim_FN(
              ItemJournalLine_PT,
              Database::"Salesperson/Purchaser", "Salespers./Purch. Code",
              Database::Item, "Item No.",
              Database::"Work Center", "Work Center No.",
              Database::Location, "New Location Code");
    end;

    [Scope('OnPrem')]
    procedure CreateDimensionsForNewLocation(var ItemJournalLine_PT: Record "Item Journal Line")
    begin
        // beterna SKe 28.01.2020
        // DIM vom Lagerort
        with ItemJournalLine_PT do begin
            ItemJournalLine_PT.CreateDim(
              Database::Item, "Item No.",
              Database::"Salesperson/Purchaser", "Salespers./Purch. Code",
              Database::"Work Center", "Work Center No.");

            CreateNewDim_FN(
              ItemJournalLine_PT,
              Database::Item, "Item No.",
              Database::"Salesperson/Purchaser", "Salespers./Purch. Code",
              Database::"Work Center", "Work Center No.",
              Database::Location, "New Location Code");
        end;
    end;

    [Scope('OnPrem')]
    procedure CheckIfVariantBlockedForPurchase(var ItemJournalLine_PT: Record "Item Journal Line")
    var
        ItemVariant_LT: Record "Item Variant";
    begin
        // beterna SKe 28.01.2020
        with ItemJournalLine_PT do
            if "Variant Code" <> '' then begin
                ItemVariant_LT.Get("Item No.", "Variant Code");
                if not "Phys. Inventory" then
                    // BEDAV SF 03.02.17 ...
                    if "Entry Type" in ["Entry Type"::Purchase] then
                        //STATT: IF "Entry Type" IN ["Entry Type"::Purchase, "Entry Type"::"Positive Adjmt."]  THEN BEGIN
                        // ... BEDAV SF 03.02.17
                        ItemVariant_LT.TestField("Blocked for Purchase", false);
            end;
    end;

    [Scope('OnPrem')]
    procedure GetZoneCodeForBin(var ItemJournalLine_PT: Record "Item Journal Line")
    var
        Bin_LT: Record Bin;
    begin
        // beterna SKe 28.01.2020
        with ItemJournalLine_PT do
            if Bin_LT.Get("Location Code", "Bin Code") then
                "Zone Code" := Bin_LT."Zone Code"
            else
                "Zone Code" := '';
    end;

    [Scope('OnPrem')]
    procedure GetNewZoneCodeForNewBin(var ItemJournalLine_PT: Record "Item Journal Line")
    var
        Bin_LT: Record Bin;
    begin
        // beterna SKe 28.01.2020
        with ItemJournalLine_PT do
            if Bin_LT.Get("New Location Code", "New Bin Code") then
                "New Zone Code" := Bin_LT."Zone Code"
            else
                "New Zone Code" := '';
    end;

    [Scope('OnPrem')]
    procedure CreateDimensionsForNo(var ItemJournalLine_PT: Record "Item Journal Line")
    begin
        // beterna SKe 28.01.2020
        with ItemJournalLine_PT do begin
            if "No." = '' then begin
                CreateNewDim_FN(
                ItemJournalLine_PT,
                Database::"Work Center", "Work Center No.",
                Database::Item, "Item No.",
                Database::"Salesperson/Purchaser", "Salespers./Purch. Code",
                Database::Location, "New Location Code");
                exit;
            end;
            if "Work Center No." <> '' then
                CreateNewDim_FN(
                 ItemJournalLine_PT,
                 Database::"Work Center", "Work Center No.",
                 Database::Item, "Item No.",
                 Database::"Salesperson/Purchaser", "Salespers./Purch. Code",
                 Database::Location, "New Location Code");
        end;
    end;

    [Scope('OnPrem')]
    procedure GetUnitAmount_FN(var ItemJournalLine: Record "Item Journal Line"; CalledByFieldNo: Integer; var IsHandled: Boolean)
    var
        GLSetup: Record "General Ledger Setup";
        Item: Record Item;
        KeyDataCalcMgt_LC: Codeunit "Key Data Calc. Mgt.";
        PurchPriceCalcMgt: Codeunit "Purch. Price Calc. Mgt.";
        SalesPriceCalcMgt: Codeunit "Sales Price Calc. Mgt.";
        UOMMgt: Codeunit "Unit of Measure Management";
        UnitCostValue: Decimal;
        UnitCost: Decimal;
    begin
        // beterna SKe 28.01.2020
        IsHandled := true;
        with ItemJournalLine do begin
            Item.get("Item No.");
            UnitCostValue := UnitCost;
            if (CalledByFieldNo = FieldNo(Quantity)) and
               (Item."No." <> '') and (Item."Costing Method" <> Item."Costing Method"::Standard)
            then
                UnitCostValue := "Unit Cost" / UOMMgt.GetQtyPerUnitOfMeasure(Item, "Unit of Measure Code");

            case "Entry Type" of
                "Entry Type"::Purchase:
                    begin
                        SalesPriceCalcMgt.FindItemJnlLinePrice(ItemJournalLine, CalledByFieldNo);
                        PurchPriceCalcMgt.FindItemJnlLinePrice(ItemJournalLine, CalledByFieldNo);
                    end;
                "Entry Type"::Sale:
                    SalesPriceCalcMgt.FindItemJnlLinePrice(ItemJournalLine, CalledByFieldNo);
                "Entry Type"::"Positive Adjmt.":
                    begin
                        KeyDataCalcMgt_LC.GetAverageUnitCostForItemJnlLine(ItemJournalLine, CalledByFieldNo, UnitCost);
                        UnitCostValue := UnitCost;

                        "Unit Amount" :=
                          Round(
                          ((UnitCostValue - "Overhead Rate") * "Qty. per Unit of Measure") / (1 + "Indirect Cost %" / 100),
                            GLSetup."Unit-Amount Rounding Precision");

                        SalesPriceCalcMgt.FindItemJnlLinePrice(ItemJournalLine, CalledByFieldNo);
                    end;
                "Entry Type"::"Negative Adjmt.":
                    begin
                        "Unit Amount" := UnitCostValue * "Qty. per Unit of Measure";
                        SalesPriceCalcMgt.FindItemJnlLinePrice(ItemJournalLine, CalledByFieldNo);
                    end;
                "Entry Type"::Transfer:
                    begin
                        "Unit Amount" := 0;
                        SalesPriceCalcMgt.FindItemJnlLinePrice(ItemJournalLine, CalledByFieldNo);
                    end;
            end;
        end;
    end;



}

