/// <summary>
/// [core-data-creation]
/// Modules: [price-calculation]
/// </summary>
codeunit 5079300 "BET FN Create Items From Order"
{
    // BEDAV LW Testfield auf Colour + House Colour ausgebaut
    //          keine Farbanlage -> erfolgt in Einkaufsmatrix
    // BEDAV THK 25.03.14 - Preisanlage bei Artikelanlage
    //                    - Preisanlage ohne GET auf PurchHeader -> EDI-tauglich
    // BEDAV USC 24.06.14 - Farbe aus Tabelle Sales Price entfernt => Anpassungen in Fkt. CreateItems
    //                                                           => Fkt. CreateItemColourPriceFromPurchLine entfernt
    //                    - Fkt. GetFashDimCaption in Tabelle Fashion Dimensions umgelagert
    // BEDAV FG 30.06.15 - Aktualisierung Artikelerrichtung Fkt. "CreateItemFromOrderLine"
    // BEDAV CLI 30.09.15 - Fkt. CreateItemFromOrderLine -> anlegen von Kreditorenfarben nach Prüfung auf Kennzeichen Vendor_LT."Use Vendor Colours"
    //                    - Fkt. CreateItemFromOrderLine -> anlegen zugeordneter Kreditorenfarben
    // BEDAV USC 16.10.15 + 05.11.15 - Anpassungen an neues Farbdatenmodell
    // 
    // BEDAV CZ 11.03.16 EDI
    //                     - Lagerbuchungsgruppe wird über Artikelkategorie gezogen
    //                     - Keine Preisanlage bei Aufruf aus EDI
    // beterna DAN 15.11.17 Kreditorfarben
    // beterna CLI 09.12.2018 Code im Zuge Upgrade BC 130 CU1 auskommentiert

    TableNo = "Purchase Header";

    trigger OnRun()
    var
        PurchaseLine: Record "Purchase Line";
    begin
        PurchaseLine.Reset();
        PurchaseLine.SetRange("Document Type", Rec."Document Type");
        PurchaseLine.SetRange("Document No.", Rec."No.");
        PurchaseLine.SetRange(Type, PurchaseLine.Type::Item);
        if PurchaseLine.FindSet(true) then
            repeat
                CreateItemFromOrderLine(PurchaseLine);
            until PurchaseLine.Next() = 0;
    end;

    var
        //DefaultDimension: Record "Default Dimension";
        BETFNFashionSetup: Record "BET FN Fashion Setup";
        BETFNRetailActionAssigned: Record "BET FN Retail Action Assigned";
        BETFNSizeRunsAssigned: Record "BET FN Size Runs Assigned";
        BETFNVendorColour: Record "BET FN Vendor Colour";
        CurrencyExchangeRate: Record "Currency Exchange Rate";
        CustomerPriceGroup: Record "Customer Price Group";
        GeneralLedgerSetup: Record "General Ledger Setup";
        Item: Record Item;
        ItemCategory: Record "Item Category";
        PurchaseHeader: Record "Purchase Header";
        xPurchaseLine: Record "Purchase Line";
        CalledFromEDI: Boolean;
        SkipPriceCreation: Boolean;
        NewNoItemNo: Code[20];
        PriceListBETFNSourceNo: Code[20];
        PriceListBETFNSourceType: Enum "BET FN Price List Source Type";
        PriceListBETFNSourceID: Guid;
        PriceListBETFNSourceLineNo: Integer;
        ItemAlreadyExistsErr: Label 'Item %1 already exists. Check number series.', Comment = '%1';

    /// <summary>
    /// Creates an item with the values of the purchase line.
    /// </summary>
    /// <param name="PurchaseLine"></param>
    procedure CreateItemFromOrderLine(var PurchaseLine: Record "Purchase Line")
    var
        BETFNColoursAssigned: Record "BET FN Colours Assigned";
        BETFNVendorColoursAssigned: Record "BET FN Vendor Colours Assigned";
        Vendor: Record Vendor;
        BETFNPurchaseLineFunctions: Codeunit "BET FN Purchase Line Functions";
        IsHandled: Boolean;
        NoSeries: Code[20];
    begin
        IsHandled := false;
        OnBeforeCreateItemFromOrderLine(PurchaseLine, IsHandled);
        if IsHandled then
            exit;

        PurchaseLine.TestField(Description);
        PurchaseLine.TestField("Buy-from Vendor No.");
        PurchaseLine.TestField("Item Category Code");

        if not CalledFromEDI then     // BEDAV CZ 11.03.16
            PurchaseLine.TestField("Posting Group");

        PurchaseLine.TestField("BET FN Season");
        PurchaseLine.TestField("Unit Cost (LCY)");
        PurchaseLine.TestField("BET FN Gross Sales Price LCY");
        PurchaseLine.TestField("BET FN Label Price LCY");
        ItemCategory.Get(PurchaseLine."Item Category Code");
        // beterna CLI 09.12.2018...
        // ItemCat_GT.CalcFields("Manage Product Groups");
        // if ItemCat_GT."Manage Product Groups" then begin
        //  PurchaseLine_PT.TestField("Product Group Code");  //BEDAV FG 30.06.15
        //  ProductGroup_GT.Get(PurchaseLine_PT."Item Category Code",PurchaseLine_PT."Product Group Code");
        // end;
        // ... beterna CLI 09.12.2018
        // BEDAV USC 16.10.15..
        Vendor.Get(PurchaseLine."Buy-from Vendor No.");
        if Vendor."BET FN Use Vendor Colours" then begin
            PurchaseLine.TestField("BET FN Vendor Colour Code");
            PurchaseLine.TestField("BET FN Vendor Colour Desc");
        end;
        // ...BEDAV USC 16.10.15

        BETFNFashionSetup.Get();
        if BETFNFashionSetup."Division used" then
            PurchaseLine.TestField("BET FN Division");
        if BETFNFashionSetup."Main Waregroups used" then
            PurchaseLine.TestField("BET FN Main Waregroup");
        if BETFNFashionSetup."Brands used" then
            PurchaseLine.TestField("BET FN Brand");

        if PurchaseLine."No." = '' then begin
            PurchaseLine.TestField("Vendor Item No.");
            NewNoItemNo := CreateNewItemNo(NoSeries);
        end else
            NewNoItemNo := PurchaseLine."No.";

        OnBeforeCreateNewItemFromOrderLine(PurchaseLine);

        if Item.Get(NewNoItemNo) then
            Error(ItemAlreadyExistsErr, NewNoItemNo)
        else begin
            Item.Init();
            Item."No." := NewNoItemNo;
            OnAfterInitNewItemFromOrderLine(Item, PurchaseLine);
            OnAfterInitNewItemFromOrderLine2(Item, PurchaseLine);
            Item.Validate("Vendor No.", PurchaseLine."Buy-from Vendor No.");         // BEDAV CZ 11.03.16    --> Validierung der Retail Konsignationsart
            Item.Validate(Description, PurchaseLine.Description);
            Item.Validate("Item Category Code", PurchaseLine."Item Category Code");
            // Item_GT."Product Group Code" := PurchaseLine_PT."Product Group Code";  // beterna CLI 09.12.2018
            Item.Validate(Description, PurchaseLine.Description);
            Item."Description 2" := PurchaseLine."Description 2";
            // !! Item_GT."Vendor No." := PurchaseLine_PT."Buy-from Vendor No.";                // BEDAV CZ 11.03.16
            Item."Vendor Item No." := PurchaseLine."Vendor Item No.";
            Item."BET FN Label Type" := PurchaseLine."BET FN Label Type";
            Item."BET FN Identification Nos Type" := PurchaseLine."BET FN Identification Nos Type";
            Item."BET FN Season" := PurchaseLine."BET FN Season";
            Item."BET FN Brand" := PurchaseLine."BET FN Brand";
            Item."BET FN Division" := PurchaseLine."BET FN Division";
            Item."BET FN Main Waregroup" := PurchaseLine."BET FN Main Waregroup";
            Item."Item Category Code" := PurchaseLine."Item Category Code";
            // BEDAV CZ 11.03.16 ...
            if not CalledFromEDI then
                Item."Inventory Posting Group" := PurchaseLine."Posting Group";
            // Statt: Item_GT."Inventory Posting Group" := PurchaseLine_PT."Posting Group";
            // ... BEDAV CZ 11.03.16
            Item."BET FN Sales Zone" := PurchaseLine."BET FN Sales Zone";
            Item."BET FN Purchase Type" := PurchaseLine."BET FN Purchase Type";
            if (PurchaseLine."BET FN Identification Nos Type" = PurchaseLine."BET FN Identification Nos Type"::Default) and (PurchaseLine."No." = PurchaseLine."Item Category Code") then begin
                Item."Last Direct Cost" := 0;
                Item."Unit Cost" := 0;
                Item."Standard Cost" := 0;
                Item."Unit Price" := 0;
                Item."BET FN Label Price LCY" := 0;
            end else begin
                if PurchaseLine."Currency Code" = '' then
                    Item."Last Direct Cost" := PurchaseLine."Direct Unit Cost"  // EK-Preis ohne Rabatt in Mandant-Währung
                else begin
                    PurchaseHeader.Get(PurchaseLine."Document Type", PurchaseLine."Document No.");
                    Item."Last Direct Cost" := Round(
                      CurrencyExchangeRate.ExchangeAmtFCYToLCY(
                      PurchaseLine."Expected Receipt Date", PurchaseLine."Currency Code",
                      PurchaseLine."Direct Unit Cost", PurchaseHeader."Currency Factor"), 0.00001);
                end;
                Item."Price Includes VAT" := true;
                Item."Unit Cost" := PurchaseLine."Unit Cost (LCY)";
                Item."Standard Cost" := PurchaseLine."Unit Cost (LCY)";
                Item.Validate("Unit Price", PurchaseLine."BET FN Gross Sales Price LCY");
                Item.Validate("BET FN Label Price LCY", PurchaseLine."BET FN Label Price LCY");
            end;

            Item."No. Series" := NoSeries;

            OnBeforeInsertNewItemFromOrderLine(Item);
            Item.Insert();
            //DefaultDimension.Reset();
            //DefaultDimension.SetRange("Table ID", Database::Item);
            //DefaultDimension.SetRange("No.", Item."No.");

            IsHandled := false;

            OnBeforeCopyGlobalDimensionsFromPurchaseLine(Item, PurchaseLine, IsHandled);

            if not IsHandled then begin
                Item.Validate("Global Dimension 1 Code", PurchaseLine."Shortcut Dimension 1 Code");
                Item.Validate("Global Dimension 2 Code", PurchaseLine."Shortcut Dimension 2 Code");
            end;

            Item."BET FN FDim1" := PurchaseLine."BET FN FDim1";
            Item."BET FN FDim2" := PurchaseLine."BET FN FDim2";
            Item."BET FN FDim3" := PurchaseLine."BET FN FDim3";
            Item."BET FN FDim4" := PurchaseLine."BET FN FDim4";
            Item."BET FN FDim5" := PurchaseLine."BET FN FDim5";
            Item."BET FN FDim6" := PurchaseLine."BET FN FDim6";
            Item."BET FN FDim7" := PurchaseLine."BET FN FDim7";
            Item."BET FN FDim8" := PurchaseLine."BET FN FDim8";
            Item."BET FN FDim9" := PurchaseLine."BET FN FDim9";
            Item."BET FN FDim10" := PurchaseLine."BET FN FDim10";

            OnBeforeModifyNewItem(Item, PurchaseLine);
            Item.Modify();
            OnAfterModifyNewItem(Item, PurchaseLine);
        end;

        IsHandled := false;
        OnBeforeSizeRunHandling(Item, PurchaseLine, IsHandled);

        if (not IsHandled) and (PurchaseLine."BET FN Size Run" <> '') then
            if not BETFNSizeRunsAssigned.Get(PurchaseLine."BET FN Size Run", NewNoItemNo) then begin
                BETFNSizeRunsAssigned.Init();
                BETFNSizeRunsAssigned."Size Run" := PurchaseLine."BET FN Size Run";
                BETFNSizeRunsAssigned."Item No." := NewNoItemNo;
                OnBeforeInsertSizeRunAssigned(BETFNSizeRunsAssigned, PurchaseLine);
                BETFNSizeRunsAssigned.Insert();
            end;

        IsHandled := false;
        OnBeforeColourHandling(Item, PurchaseLine, IsHandled);

        // BEDAV USC 16.10.15 + 05.11.15...
        if (not IsHandled) and (PurchaseLine."BET FN Colour" <> '') then begin
            // Farben zugeordnet
            if not BETFNColoursAssigned.Get(Item."No.", PurchaseLine."BET FN Colour") then begin
                BETFNColoursAssigned.Init();
                BETFNColoursAssigned.Validate("Item No.", Item."No.");
                BETFNColoursAssigned.Validate("Colour Code", PurchaseLine."BET FN Colour");
                // beterna DAN 15.11.17..
                if BETFNFashionSetup."Use Vendor Colour as Internal" then begin
                    BETFNColoursAssigned."Colour Description" := PurchaseLine."BET FN Colour Description";
                    BETFNColoursAssigned."Statistic Colour Code" := PurchaseLine."BET FN Statistic Colour Code";
                end;
                // ..beterna DAN 15.11.17
                OnBeforeInsertColoursAssigned(BETFNColoursAssigned, PurchaseLine);
                BETFNColoursAssigned.Insert(true);
            end;
            // ggf. Kreditorenfarben + zugeordnete Kreditorenfarben
            if Vendor."BET FN Use Vendor Colours" then begin
                if not BETFNVendorColoursAssigned.Get(Item."No.", PurchaseLine."BET FN Colour", Item."Vendor No.", PurchaseLine."BET FN Vendor Colour Code") then begin
                    BETFNVendorColoursAssigned.Init();
                    BETFNVendorColoursAssigned."Item No." := Item."No.";
                    BETFNVendorColoursAssigned."Colour Code" := BETFNColoursAssigned."Colour Code";
                    BETFNVendorColoursAssigned."Vendor No." := Item."Vendor No.";
                    BETFNVendorColoursAssigned."Vendor Colour Code" := PurchaseLine."BET FN Vendor Colour Code";
                    BETFNVendorColoursAssigned."Vendor Colour Description" := PurchaseLine."BET FN Vendor Colour Desc";
                    BETFNVendorColoursAssigned."Colour Description" := PurchaseLine."BET FN Colour Description";
                    BETFNVendorColoursAssigned."Statistic Colour Code" := PurchaseLine."BET FN Statistic Colour Code";
                    OnBeforeInsertVendorColoursAssigned(BETFNVendorColoursAssigned, PurchaseLine);
                    BETFNVendorColoursAssigned.Insert();
                end;

                if Vendor."BET FN Unified Vend Colour Lt" then
                    if not BETFNVendorColour.Get(Vendor."No.", PurchaseLine."BET FN Vendor Colour Code") then begin
                        BETFNVendorColour.Init();
                        BETFNVendorColour."Vendor No." := Vendor."No.";
                        BETFNVendorColour."Vendor Colour Code" := PurchaseLine."BET FN Vendor Colour Code";
                        BETFNVendorColour."Vendor Colour Description 2" := PurchaseLine."BET FN Vendor Colour Desc";
                        BETFNVendorColour."Colour Code" := PurchaseLine."BET FN Colour";
                        BETFNVendorColour."Statistic Colour Code" := PurchaseLine."BET FN Statistic Colour Code";
                        OnBeforeInsertVendorColour(BETFNVendorColour, PurchaseLine);
                        BETFNVendorColour.Insert();
                    end;
            end;
        end;
        // ...BEDAV USC 16.10.15 + 05.11.15

        if PurchaseLine."BET FN Campaign No" <> '' then begin
            BETFNRetailActionAssigned.Init();
            BETFNRetailActionAssigned."Item No." := NewNoItemNo;
            BETFNRetailActionAssigned.Action := PurchaseLine."BET FN Campaign No";
            OnBeforeInsertRetailActionAssigned(BETFNRetailActionAssigned, PurchaseLine);
            BETFNRetailActionAssigned.Insert();
        end;

        if (PurchaseLine."No." <> NewNoItemNo) and not PurchaseLine.IsTemporary() then begin
            xPurchaseLine.TransferFields(PurchaseLine);
            PurchaseLine.Validate("No.", NewNoItemNo); // triggers GetPurchHeader()
            PurchaseLine."BET FN Campaign No" := xPurchaseLine."BET FN Campaign No";
            PurchaseLine."BET FN Size Run" := xPurchaseLine."BET FN Size Run";
            PurchaseLine."BET FN Size" := xPurchaseLine."BET FN Size";
            PurchaseLine."BET FN Colour" := xPurchaseLine."BET FN Colour";
            PurchaseLine."BET FN Statistic Colour Code" := xPurchaseLine."BET FN Statistic Colour Code";  // BEDAV USC 16.10.15
            PurchaseLine."BET FN Colour Description" := xPurchaseLine."BET FN Colour Description";
            PurchaseLine."BET FN Vendor Colour Code" := xPurchaseLine."BET FN Vendor Colour Code";   //beterna DAN 15.11.17
            PurchaseLine."BET FN Vendor Colour Desc" := xPurchaseLine."BET FN Vendor Colour Desc";  //beterna DAN 15.11.17
                                                                                                    // PurchaseLine_PT.GetVariant_FN(PurchaseLine_PT);
            BETFNPurchaseLineFunctions.GetVariant_FN(PurchaseLine, 0);
            PurchaseLine.Modify();
        end;

        if CalledFromEDI or PurchaseLine.IsTemporary() then
            PurchaseLine."No." := NewNoItemNo;

        if not SkipPriceCreation then
            CreatePrices(PurchaseLine);

        OnAfterCreateItemFromOrderLine(PurchaseLine, Item);
    end;

    procedure CreateNewItemNo(var NoSeriesCode: Code[20]) NewItemNo: Code[20]
    var
        InventorySetup: Record "Inventory Setup";
        NoSeries: Codeunit "No. Series";
    begin
        InventorySetup.Get();
        InventorySetup.TestField("Item Nos.");
        if NoSeries.AreRelated(InventorySetup."Item Nos.", '') then
            NoSeriesCode := ''
        else
            NoSeriesCode := InventorySetup."Item Nos.";
        NewItemNo := NoSeries.GetNextNo(NoSeriesCode);
        exit(NewItemNo);
    end;

    procedure CreateNewItemNo(ItemCategoryCode: Code[10]; var NoSeriesCode: Code[10]) NewItemNo: Code[20]
    var
        InventorySetup: Record "Inventory Setup";
        NoSeries: Codeunit "No. Series";
    begin
        InventorySetup.Get();
        InventorySetup.TestField("Item Nos.");
        if NoSeries.AreRelated(InventorySetup."Item Nos.", '') then
            NoSeriesCode := ''
        else
            NoSeriesCode := CopyStr(InventorySetup."Item Nos.", 1, MaxStrLen(NoSeriesCode));
        NewItemNo := NoSeries.GetNextNo(NoSeriesCode);
        exit(NewItemNo);
    end;

    procedure SetCalledFromEDI(SetToValue: Boolean)
    begin
        CalledFromEDI := SetToValue;
        SetSkipPriceCreation(true);
    end;

    procedure SetSkipPriceCreation(SetToValue: Boolean)
    begin
        SkipPriceCreation := SetToValue;
    end;

    /// <summary>
    /// Defines the price list source type that is used for the created sales/purchase prices.
    /// </summary>
    /// <param name="NewValue"></param>
    procedure SetBETFNPriceListSourceType(NewValue: Enum "BET FN Price List Source Type")
    begin
        PriceListBETFNSourceType := NewValue;
    end;

    /// <summary>
    /// Defines the price list source no that is used for the created sales/purchase prices.
    /// </summary>
    /// <param name="NewValue"></param>
    procedure SetBETFNPriceListSourceNo(NewValue: Code[20])
    begin
        PriceListBETFNSourceNo := NewValue;
    end;

    /// <summary>
    /// Defines the price list source line no that is used for the created sales/purchase prices.
    /// </summary>
    /// <param name="NewValue"></param>
    procedure SetBETFNPriceListSourceLineNo(NewValue: Integer)
    begin
        PriceListBETFNSourceLineNo := NewValue;
    end;

    /// <summary>
    /// Defines the price list source id that is used for the created sales/purchase prices.
    /// </summary>
    /// <param name="NewValue"></param>
    procedure SetBETFNPriceListSourceID(NewValue: Guid)
    begin
        PriceListBETFNSourceID := NewValue;
    end;

    procedure CreatePrices(PurchaseLine: Record "Purchase Line")
    var
        PriceListHeader: Record "Price List Header";
        PriceListHeader2: Record "Price List Header";
        PriceListLine: Record "Price List Line";
        IsHandled: Boolean;
    begin
        OnBeforeCreatePrices(PurchaseLine, IsHandled);
        if IsHandled then
            exit;

        BETFNFashionSetup.TestField("Retail Price Group");
        CustomerPriceGroup.Get(BETFNFashionSetup."Retail Price Group");

        // Sales price
        PriceListLine.Reset();
        PriceListLine.SetRange("Price Type", PriceListLine."Price Type"::Sale);
        PriceListLine.SetRange("Source Type", PriceListLine."Source Type"::"Customer Price Group");
        PriceListLine.SetRange("Source No.", BETFNFashionSetup."Retail Price Group");
        PriceListLine.SetRange("Asset Type", PriceListLine."Asset Type"::Item);
        PriceListLine.SetRange("Asset No.", PurchaseLine."No.");
        PriceListLine.SetRange("Starting Date", 0D);
        PriceListLine.SetRange("Ending Date", 0D);
        PriceListLine.SetRange("Unit Price", PurchaseLine."BET FN Gross Sales Price LCY");
        PriceListLine.SetRange("Line Discount %", 0);
        PriceListLine.SetFilter("Currency Code", ''); // -> always LCY
        PriceListLine.SetRange("BET FN Suggested Retail Price", PurchaseLine."BET FN Gross Sales Price LCY");
        PriceListLine.SetRange("Unit of Measure Code", PurchaseLine."Unit of Measure Code");
        PriceListLine.SetRange(Status, PriceListLine.Status::Draft);
        OnAfterSetPriceListLineFilter(PriceListLine, PriceListHeader, PurchaseLine);
        if PriceListLine.IsEmpty() then begin
            CreateSalesPriceListHeader(PriceListHeader, PurchaseLine);
            CreateSalesPriceListLine(PriceListHeader, PurchaseLine, CustomerPriceGroup."Price Includes VAT");
        end;

        // Purchase price
        PriceListLine.Reset();
        PriceListLine.SetRange("Price Type", PriceListLine."Price Type"::Purchase);
        PriceListLine.SetRange("Source Type", PriceListLine."Source Type"::Vendor);
        PriceListLine.SetRange("Source No.", PurchaseLine."Buy-from Vendor No.");
        PriceListLine.SetRange("Asset Type", PriceListLine."Asset Type"::Item);
        PriceListLine.SetRange("Asset No.", PurchaseLine."No.");
        PriceListLine.SetRange("Starting Date", PurchaseLine."Order Date");
        PriceListLine.SetRange("Ending Date", 0D);
        PriceListLine.SetRange("Unit Cost", PurchaseLine."Direct Unit Cost");
        PriceListLine.SetRange("Line Discount %", 0);
        PriceListLine.SetRange("Currency Code", PurchaseLine."Currency Code");
        PriceListLine.SetRange("Unit of Measure Code", PurchaseLine."Unit of Measure Code");
        PriceListLine.SetRange("Minimum Quantity", 0);
        PriceListLine.SetRange(Status, PriceListLine.Status::Draft);
        OnAfterSetPriceListLineFilter2(PriceListLine, PriceListHeader, PurchaseLine);
        if PriceListLine.IsEmpty() then begin
            CreatePurchasePriceListHeader(PriceListHeader2, PurchaseLine);
            CreatePurchasePriceListLine(PriceListHeader2, PurchaseLine);
        end;
    end;

    local procedure CreateSalesPriceListLine(PriceListHeader: Record "Price List Header"; PurchaseLine: Record "Purchase Line"; PriceIncludesVAT: Boolean)
    var
        PriceListLine: Record "Price List Line";
        BETFNHelpersPriceCalc: Codeunit "BET FN Helpers - Price Calc";
        IsHandled: Boolean;
        NextLineNo: Integer;
        Description: Text[250];
    begin
        IsHandled := false;
        OnBeforeCreateSalesPriceListLine(PriceListLine, PriceListHeader, PurchaseLine, Description, IsHandled);
        if IsHandled then
            exit;

        // NextLineNo := 0;
        // PriceListLine.Reset();
        // PriceListLine.SetRange("Price Type", PriceListLine."Price Type"::Sale);
        // PriceListLine.SetRange("Source Type", PriceListLine."Source Type"::"Customer Price Group");
        // PriceListLine.SetRange("Source No.", BETFNFashionSetup."Retail Price Group");
        // PriceListLine.SetRange("Asset Type", PriceListLine."Asset Type"::Item);
        // PriceListLine.SetRange("Asset No.", PurchaseLine."No.");
        // PriceListLine.SetRange("Starting Date", 0D);
        // PriceListLine.SetRange("Ending Date", 0D);
        // PriceListLine.SetRange("Unit Price", PurchaseLine."BET FN Gross Sales Price LCY");
        // PriceListLine.SetRange("Line Discount %", 0);
        // PriceListLine.SetFilter("Currency Code", ''); // -> always LCY
        // PriceListLine.SetRange("BET FN Suggested Retail Price", PurchaseLine."BET FN Gross Sales Price LCY");
        // PriceListLine.SetRange("Unit of Measure Code", PurchaseLine."Unit of Measure Code");
        // PriceListLine.SetRange(Status, PriceListLine.Status::Draft);
        // OnAfterSetPriceListLineFilter(PriceListLine, PriceListHeader, PurchaseLine);
        // if PriceListLine.IsEmpty() then begin
        BETFNHelpersPriceCalc.CreatePriceListLine(PriceListLine,
                                    NextLineNo, // LineNo = 0
                                    PriceListHeader.Code, // PriceListCode
                                    PriceListLine."Price Type"::Sale, // PriceType
                                    PriceListLine."Source Type"::"Customer Price Group", // SourceType
                                    '', // ParentSourceNo
                                    BETFNFashionSetup."Retail Price Group", // SourceNo
                                    PriceListLine."Amount Type"::Price, // AmountType
                                    PriceListLine."Asset Type"::Item, // AssetType
                                    PurchaseLine."No.", // AssetNo
                                    '', // VariantCode
                                    0D, // StartingDate
                                    0D, // EndingDate
                                    PurchaseLine."BET FN Gross Sales Price LCY", // PriceValue
                                    0, // DiscountValue
                                    PriceListHeader.Status,
                                    '', // CurrencyCode -> always LCY
                                    PurchaseLine."Unit of Measure Code", // Unit of Measure Code
                                    PurchaseLine."BET FN Gross Sales Price LCY", // Suggested Retail Price
                                    PriceIncludesVAT, // Price Including VAT
                                    PriceListBETFNSourceType, // BET FN Source Type
                                    PriceListBETFNSourceNo, // BET FN Source No
                                    PriceListBETFNSourceLineNo, // BET FN Source Line No
                                    PriceListBETFNSourceID // BET FN Source ID
                                    );
        // end;
        OnAfterInsertSalesPrice(PriceListHeader, PriceListLine, PurchaseLine);
    end;

    local procedure CreateSalesPriceListHeader(var PriceListHeader: Record "Price List Header"; PurchaseLine: Record "Purchase Line")
    var
        BETFNHelpersPriceCalc: Codeunit "BET FN Helpers - Price Calc";
        PriceListManagement: Codeunit "Price List Management";
        DefaultPriceListCode: Code[20];
        PriceListMissingErr: Label 'Price List %1 does not exist. Please update the default code in %2.', Comment = '%1 price list no., %2 setup table name.';
        Description: Text[250];
    begin
        OnBeforeCreateSalesPriceListHeader(PriceListHeader, PurchaseLine, Description);

        case BETFNFashionSetup."Item Creation Sales Price" of
            BETFNFashionSetup."Item Creation Sales Price"::"Default Price List":
                begin
                    DefaultPriceListCode := PriceListManagement.GetDefaultPriceListCode(PriceListHeader."Price Type"::Sale, PriceListHeader."Source Group"::Customer, true);
                    if not PriceListHeader.Get(DefaultPriceListCode) then
                        Error(PriceListMissingErr)
                end;
            BETFNFashionSetup."Item Creation Sales Price"::"New Price List":
                BETFNHelpersPriceCalc.CreatePriceListHeader(PriceListHeader,
                                                            Description,
                                                            Enum::"Price Source Group"::Customer,
                                                            Enum::"Price Source Type"::"Customer Price Group",
                                                            BETFNFashionSetup."Retail Price Group",
                                                            Enum::"Price Type"::Sale,
                                                            '', // always LCY
                                                            0D,
                                                            0D,
                                                            Enum::"Price Status"::Draft,
                                                            Enum::"Price Amount Type"::Price,
                                                            false,
                                                            PriceListBETFNSourceType, // BET FN Source Type
                                                            PriceListBETFNSourceNo, // BET FN Source No
                                                            PriceListBETFNSourceLineNo, // BET FN Source Line No
                                                            PriceListBETFNSourceID, // BET FN Source ID
                                                            false);
            BETFNFashionSetup."Item Creation Sales Price"::"Existing Price List":
                if not BETFNHelpersPriceCalc.FindPriceListHeader(PriceListHeader,
                                        Enum::"Price Source Group"::Customer,
                                        Enum::"Price Source Type"::"Customer Price Group",
                                        BETFNFashionSetup."Retail Price Group",
                                        Enum::"Price Type"::Sale,
                                        '', // always LCY
                                        0D,
                                        0D,
                                        Enum::"Price Status"::Draft,
                                        Enum::"Price Amount Type"::Price
                                        )
                then
                    BETFNHelpersPriceCalc.CreatePriceListHeader(PriceListHeader,
                                                                Description,
                                                                Enum::"Price Source Group"::Customer,
                                                                Enum::"Price Source Type"::"Customer Price Group",
                                                                BETFNFashionSetup."Retail Price Group",
                                                                Enum::"Price Type"::Sale,
                                                                '', // always LCY
                                                                0D,
                                                                0D,
                                                                Enum::"Price Status"::Draft,
                                                                Enum::"Price Amount Type"::Price,
                                                                false,
                                                                PriceListBETFNSourceType, // BET FN Source Type
                                                                PriceListBETFNSourceNo, // BET FN Source No
                                                                PriceListBETFNSourceLineNo, // BET FN Source Line No
                                                                PriceListBETFNSourceID, // BET FN Source ID
                                                                false);
            else
                OnCreateSalesPriceListHeaderPriceListType(PriceListHeader, PurchaseLine, Description);
        end;

        OnAfterCreateSalesPriceListHeader(PriceListHeader, PurchaseLine);
    end;

    local procedure CreatePurchasePriceListHeader(var PriceListHeader: Record "Price List Header"; PurchaseLine: Record "Purchase Line")
    var
        BETFNHelpersPriceCalc: Codeunit "BET FN Helpers - Price Calc";
        PriceListManagement: Codeunit "Price List Management";
        DefaultPriceListCode: Code[20];
        PriceListMissingErr: Label 'Price List %1 does not exist. Please update the default code in %2.', Comment = '%1 price list no., %2 setup table name.';
        Description: Text[250];
    begin
        OnBeforeCreatePurchasePriceListHeader(PriceListHeader, PurchaseLine, Description);

        case BETFNFashionSetup."Item Creation Purchase Price" of
            BETFNFashionSetup."Item Creation Purchase Price"::"Default Price List":
                begin
                    DefaultPriceListCode := PriceListManagement.GetDefaultPriceListCode(Enum::"Price Type"::Purchase, Enum::"Price Source Group"::Vendor, true);
                    if not PriceListHeader.Get(DefaultPriceListCode) then
                        Error(PriceListMissingErr)
                end;
            BETFNFashionSetup."Item Creation Purchase Price"::"New Price List":
                BETFNHelpersPriceCalc.CreatePriceListHeader(PriceListHeader,
                                                                        Description,
                                                                        Enum::"Price Source Group"::Vendor,
                                                                        Enum::"Price Source Type"::Vendor,
                                                                        PurchaseLine."Buy-from Vendor No.",
                                                                        Enum::"Price Type"::Purchase,
                                                                        GeneralLedgerSetup.GetCurrencyCode(PurchaseLine."Currency Code"),
                                                                        PurchaseLine."Order Date",
                                                                        0D,
                                                                        Enum::"Price Status"::Draft,
                                                                        Enum::"Price Amount Type"::Price,
                                                                        false,
                                                                        PriceListBETFNSourceType, // BET FN Source Type
                                                                        PriceListBETFNSourceNo, // BET FN Source No
                                                                        PriceListBETFNSourceLineNo, // BET FN Source Line No
                                                                        PriceListBETFNSourceID, // BET FN Source ID
                                                                        false);
            BETFNFashionSetup."Item Creation Purchase Price"::"Existing Price List":
                if not BETFNHelpersPriceCalc.FindPriceListHeader(PriceListHeader,
                                         Enum::"Price Source Group"::Vendor,
                                        Enum::"Price Source Type"::Vendor,
                                        PurchaseLine."Buy-from Vendor No.",
                                        Enum::"Price Type"::Purchase,
                                        GeneralLedgerSetup.GetCurrencyCode(PurchaseLine."Currency Code"),
                                        PurchaseLine."Order Date",
                                        0D,
                                        Enum::"Price Status"::Draft,
                                        Enum::"Price Amount Type"::Price
                                        )
                then
                    BETFNHelpersPriceCalc.CreatePriceListHeader(PriceListHeader,
                                                                Description,
                                                                Enum::"Price Source Group"::Vendor,
                                                                Enum::"Price Source Type"::Vendor,
                                                                PurchaseLine."Buy-from Vendor No.",
                                                                Enum::"Price Type"::Purchase,
                                                                GeneralLedgerSetup.GetCurrencyCode(PurchaseLine."Currency Code"),
                                                                PurchaseLine."Order Date",
                                                                0D,
                                                                Enum::"Price Status"::Draft,
                                                                Enum::"Price Amount Type"::Price,
                                                                false,
                                                                PriceListBETFNSourceType, // BET FN Source Type
                                                                PriceListBETFNSourceNo, // BET FN Source No
                                                                PriceListBETFNSourceLineNo, // BET FN Source Line No
                                                                PriceListBETFNSourceID, // BET FN Source ID
                                                                false);
            else
                OnCreatePurchasePriceListHeaderPriceListType(PriceListHeader, PurchaseLine, Description);
        end;

        OnAfterCreatePurchasePriceListHeader(PriceListHeader, PurchaseLine);
        PriceListHeader.Modify();
    end;

    local procedure CreatePurchasePriceListLine(PriceListHeader: Record "Price List Header"; PurchaseLine: Record "Purchase Line")
    var
        PriceListLine: Record "Price List Line";
        BETFNHelpersPriceCalc: Codeunit "BET FN Helpers - Price Calc";
        IsHandled: Boolean;
        NextLineNo: Integer;
        Description: Text[250];
    begin
        IsHandled := false;
        OnBeforeCreatePurchasePriceListLine(PriceListLine, PriceListHeader, PurchaseLine, Description, IsHandled);
        if IsHandled then
            exit;

        NextLineNo := 0;
        BETFNHelpersPriceCalc.CreatePriceListLine(PriceListLine,
                                    NextLineNo, // LineNo = 0
                                    PriceListHeader.Code, // PriceListCode
                                    PriceListLine."Price Type"::Purchase, // PriceType
                                    PriceListLine."Source Type"::Vendor, // SourceType
                                    '', // ParentSourceNo
                                    PurchaseLine."Buy-from Vendor No.", // SourceNo
                                    PriceListLine."Amount Type"::Price, // AmountType
                                    PriceListLine."Asset Type"::Item, // AssetType
                                    PurchaseLine."No.", // AssetNo
                                    '', // VariantCode
                                    PurchaseLine."Order Date", // StartingDate
                                    0D, // EndingDate
                                    PurchaseLine."Direct Unit Cost", // PriceValue
                                    0, // DiscountValue
                                    PriceListHeader.Status,
                                    PurchaseLine."Currency Code", // CurrencyCode
                                    PurchaseLine."Unit of Measure Code", // Unit of Measure Code
                                    0, // Suggested Retail Price
                                    false, // Price Incl VAT
                                    PriceListBETFNSourceType, // BET FN Source Type
                                    PriceListBETFNSourceNo, // BET FN Source No
                                    PriceListBETFNSourceLineNo, // BET FN Source Line No
                                    PriceListBETFNSourceID // BET FN Source ID
                                    );

        OnAfterInsertPurchasePrice(PriceListHeader, PriceListLine, PurchaseLine);
    end;

    [IntegrationEvent(false, false)]
    local procedure OnBeforeCreateItemFromOrderLine(var PurchaseLine: Record "Purchase Line"; var IsHandled: Boolean)
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnBeforeCreateNewItemFromOrderLine(var PurchaseLine: Record "Purchase Line")
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnBeforeInsertNewItemFromOrderLine(var Item: Record Item)
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnBeforeInsertSizeRunAssigned(var BETFNSizeRunAssigned: Record "BET FN Size Runs Assigned"; PurchaseLine: Record "Purchase Line")
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnBeforeInsertColoursAssigned(var BETFNColoursAssigned: Record "BET FN Colours Assigned"; PurchaseLine: Record "Purchase Line")
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnBeforeInsertVendorColoursAssigned(var BETFNVendorColoursAssigned: Record "BET FN Vendor Colours Assigned"; PurchaseLine: Record "Purchase Line")
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnBeforeInsertVendorColour(var BETFNVendorColour: Record "BET FN Vendor Colour"; PurchaseLine: Record "Purchase Line")
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnBeforeInsertRetailActionAssigned(var BETFNRetailActionAssigned: Record "BET FN Retail Action Assigned"; PurchaseLine: Record "Purchase Line")
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnBeforeCreatePrices(PurchaseLine: Record "Purchase Line"; var IsHandled: Boolean)
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnAfterCreateItemFromOrderLine(PurchaseLine: Record "Purchase Line"; Item: Record Item)
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnBeforeCreateSalesPriceListHeader(var PriceListHeader: Record "Price List Header"; PurchaseLine: Record "Purchase Line"; var Description: Text[250]);
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnCreateSalesPriceListHeaderPriceListType(var PriceListHeader: Record "Price List Header"; PurchaseLine: Record "Purchase Line"; Description: Text[250]);
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnCreatePurchasePriceListHeaderPriceListType(var PriceListHeader: Record "Price List Header"; PurchaseLine: Record "Purchase Line"; Description: Text[250]);
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnAfterCreateSalesPriceListHeader(var PriceListHeader: Record "Price List Header"; PurchaseLine: Record "Purchase Line");
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnBeforeCreatePurchasePriceListHeader(var PriceListHeader: Record "Price List Header"; PurchaseLine: Record "Purchase Line"; var Description: Text[250]);
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnAfterCreatePurchasePriceListHeader(var PriceListHeader: Record "Price List Header"; PurchaseLine: Record "Purchase Line");
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnBeforeCreateSalesPriceListLine(var PriceListLine: Record "Price List Line"; PriceListHeader: Record "Price List Header"; PurchaseLine: Record "Purchase Line"; var Description: Text[250]; var IsHandled: Boolean);
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnAfterSetPriceListLineFilter(var PriceListLine: Record "Price List Line"; PriceListHeader: Record "Price List Header"; PurchaseLine: Record "Purchase Line");
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnBeforeCreatePurchasePriceListLine(var PriceListLine: Record "Price List Line"; PriceListHeader: Record "Price List Header"; PurchaseLine: Record "Purchase Line"; var Description: Text[250]; var IsHandled: Boolean);
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnAfterSetPriceListLineFilter2(var PriceListLine: Record "Price List Line"; PriceListHeader: Record "Price List Header"; PurchaseLine: Record "Purchase Line");
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnBeforeCopyGlobalDimensionsFromPurchaseLine(var Item: Record Item; PurchaseLine: Record "Purchase Line"; var IsHandled: Boolean)
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnBeforeModifyNewItem(var Item: Record Item; PurchaseLine: Record "Purchase Line")
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnAfterModifyNewItem(var Item: Record Item; var PurchaseLine: Record "Purchase Line")
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnBeforeSizeRunHandling(var Item: Record Item; var PurchaseLine: Record "Purchase Line"; var IsHandled: Boolean)
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnBeforeColourHandling(var Item: Record Item; var PurchaseLine: Record "Purchase Line"; var IsHandled: Boolean)
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnAfterInsertSalesPrice(var PriceListHeader: Record "Price List Header"; var PriceListLine: Record "Price List Line"; PurchaseLine: Record "Purchase Line")
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnAfterInsertPurchasePrice(var PriceListHeader: Record "Price List Header"; var PriceListLine: Record "Price List Line"; PurchaseLine: Record "Purchase Line")
    begin
    end;

    [Obsolete('#33053 Pending removal - var parameter', '24-4')]
    [IntegrationEvent(false, false)]
    local procedure OnAfterInitNewItemFromOrderLine(Item: Record Item; var PurchaseLine: Record "Purchase Line")
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnAfterInitNewItemFromOrderLine2(var Item: Record Item; PurchaseLine: Record "Purchase Line")
    begin
    end;
}

