/// <summary>
/// [master-data-creation]
/// Modules: 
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
        OrderLine_LT: Record "Purchase Line";
    begin
        OrderLine_LT.Reset();
        OrderLine_LT.SetRange("Document Type", Rec."Document Type");
        OrderLine_LT.SetRange("Document No.", Rec."No.");
        OrderLine_LT.SetRange(Type, OrderLine_LT.Type::Item);
        if OrderLine_LT.Find('-') then
            repeat
                CreateItemFromOrderLine(OrderLine_LT);
            until OrderLine_LT.Next() = 0;
    end;

    var
        VendorColour_GT: Record "BET FN Vendor Colour";
        CurrencyExchangeRate_GT: Record "Currency Exchange Rate";
        DefaultDimensionItem_GT: Record "Default Dimension";
        FashSetup_GT: Record "BET FN Fashion Setup";
        Item_GT: Record Item;
        ItemCat_GT: Record "Item Category";
        PurchHeader_GT: Record "Purchase Header";
        SizeRunAssi_GT: Record "BET FN Size Runs Assigned";
        ActionAssi_GT: Record "BET FN Retail Action Assigned";
        xRecOrderline_GT: Record "Purchase Line";
        TempNewNo_G: Code[20];
        CalledFromEDI_G: Boolean;
        ItemAlreadyExistsErr: Label 'Item %1 already exists. Check number series.', Comment = '%1';

    [Scope('OnPrem')]
    procedure CreateItemFromOrderLine(var PurchaseLine_PT: Record "Purchase Line")
    var
        ColoursAssigned_LT: Record "BET FN Colours Assigned";
        Vendor_LT: Record Vendor;
        VendorColoursAssigned_LT: Record "BET FN Vendor Colours Assigned";
        PurchaseLineFunctions_LC: Codeunit "BET FN Purchase Line Functions";
        NoSeries_L: Code[10];
        IsHandled_L: Boolean;
    begin
        IsHandled_L := false;
        OnBeforeCreateItemFromOrderLine(PurchaseLine_PT, IsHandled_L);
        if IsHandled_L then
            exit;

        PurchaseLine_PT.TestField(Description);
        PurchaseLine_PT.TestField("Buy-from Vendor No.");
        PurchaseLine_PT.TestField("Item Category Code");

        if not CalledFromEDI_G then     // BEDAV CZ 11.03.16
            PurchaseLine_PT.TestField("Posting Group");

        PurchaseLine_PT.TestField("BET FN Season");
        PurchaseLine_PT.TestField("Unit Cost (LCY)");
        PurchaseLine_PT.TestField("BET FN Gross Sales Price LCY");
        PurchaseLine_PT.TestField("BET FN Label Price LCY");
        ItemCat_GT.Get(PurchaseLine_PT."Item Category Code");
        // beterna CLI 09.12.2018...
        // ItemCat_GT.CALCFIELDS("Manage Product Groups");
        // IF ItemCat_GT."Manage Product Groups" then begin
        //  PurchaseLine_PT.TestField("Product Group Code");  //BEDAV FG 30.06.15
        //  ProductGroup_GT.Get(PurchaseLine_PT."Item Category Code",PurchaseLine_PT."Product Group Code");
        // end;
        // ... beterna CLI 09.12.2018
        // BEDAV USC 16.10.15..
        Vendor_LT.Get(PurchaseLine_PT."Buy-from Vendor No.");
        if Vendor_LT."BET FN Use Vendor Colours" then begin
            PurchaseLine_PT.TestField("BET FN Vendor Colour Code");
            PurchaseLine_PT.TestField("BET FN Vendor Colour Desc");
        end;
        // ...BEDAV USC 16.10.15

        FashSetup_GT.Get();
        if FashSetup_GT."Division used" then
            PurchaseLine_PT.TestField("BET FN Division");
        if FashSetup_GT."Main Waregroups used" then
            PurchaseLine_PT.TestField("BET FN Main Waregroup");
        if FashSetup_GT."Brands used" then
            PurchaseLine_PT.TestField("BET FN Brand");

        if PurchaseLine_PT."No." = '' then begin
            PurchaseLine_PT.TestField("Vendor Item No.");
            TempNewNo_G := CreateNewItemNo(PurchaseLine_PT."Item Category Code", NoSeries_L);
        end else
            TempNewNo_G := PurchaseLine_PT."No.";

        OnBeforeCreateNewItemFromOrderLine(PurchaseLine_PT);

        if Item_GT.Get(TempNewNo_G) then
            Error(ItemAlreadyExistsErr, TempNewNo_G)
        else begin
            Item_GT.Init();
            Item_GT."No." := TempNewNo_G;
            Item_GT.Validate("Vendor No.", PurchaseLine_PT."Buy-from Vendor No.");         // BEDAV CZ 11.03.16    --> Validierung der Retail Konsignationsart
            Item_GT.Validate(Description, PurchaseLine_PT.Description);
            Item_GT.Validate("Item Category Code", PurchaseLine_PT."Item Category Code");
            // Item_GT."Product Group Code" := PurchaseLine_PT."Product Group Code";  // beterna CLI 09.12.2018
            Item_GT.Validate(Description, PurchaseLine_PT.Description);
            Item_GT."Description 2" := PurchaseLine_PT."Description 2";
            // !! Item_GT."Vendor No." := PurchaseLine_PT."Buy-from Vendor No.";                // BEDAV CZ 11.03.16
            Item_GT."Vendor Item No." := PurchaseLine_PT."Vendor Item No.";
            Item_GT."BET FN Label Type" := PurchaseLine_PT."BET FN Label Type";
            Item_GT."BET FN Identification Nos Type" := PurchaseLine_PT."BET FN Identification Nos Type";
            Item_GT."BET FN Season" := PurchaseLine_PT."BET FN Season";
            Item_GT."BET FN Brand" := PurchaseLine_PT."BET FN Brand";
            Item_GT."BET FN Division" := PurchaseLine_PT."BET FN Division";
            Item_GT."BET FN Main Waregroup" := PurchaseLine_PT."BET FN Main Waregroup";
            Item_GT."Item Category Code" := PurchaseLine_PT."Item Category Code";
            // BEDAV CZ 11.03.16 ...
            if not CalledFromEDI_G then
                Item_GT."Inventory Posting Group" := PurchaseLine_PT."Posting Group";
            // Statt: Item_GT."Inventory Posting Group" := PurchaseLine_PT."Posting Group";
            // ... BEDAV CZ 11.03.16
            Item_GT."BET FN Sales Zone" := PurchaseLine_PT."BET FN Sales Zone";
            Item_GT."BET FN Purchase Type" := PurchaseLine_PT."BET FN Purchase Type";
            if (PurchaseLine_PT."BET FN Identification Nos Type" = PurchaseLine_PT."BET FN Identification Nos Type"::Default) and (PurchaseLine_PT."No." = PurchaseLine_PT."Item Category Code") then begin
                Item_GT."Last Direct Cost" := 0;
                Item_GT."Unit Cost" := 0;
                Item_GT."Standard Cost" := 0;
                Item_GT."Unit Price" := 0;
                Item_GT."BET FN Label Price LCY" := 0;
            end else begin
                if PurchaseLine_PT."Currency Code" = '' then
                    Item_GT."Last Direct Cost" := PurchaseLine_PT."Direct Unit Cost"  // EK-Preis ohne Rabatt in Mandant-Währung
                else begin
                    PurchHeader_GT.Get(PurchaseLine_PT."Document Type", PurchaseLine_PT."Document No.");
                    Item_GT."Last Direct Cost" := Round(
                      CurrencyExchangeRate_GT.ExchangeAmtFCYToLCY(
                      PurchaseLine_PT."Expected Receipt Date", PurchaseLine_PT."Currency Code",
                      PurchaseLine_PT."Direct Unit Cost", PurchHeader_GT."Currency Factor"), 0.00001);
                end;
                Item_GT."Price Includes VAT" := true;
                Item_GT."Unit Cost" := PurchaseLine_PT."Unit Cost (LCY)";
                Item_GT."Standard Cost" := PurchaseLine_PT."Unit Cost (LCY)";
                Item_GT.Validate("Unit Price", PurchaseLine_PT."BET FN Gross Sales Price LCY");
                Item_GT.Validate("BET FN Label Price LCY", PurchaseLine_PT."BET FN Label Price LCY");
            end;

            Item_GT."No. Series" := NoSeries_L;

            OnBeforeInsertNewItemFromOrderLine(Item_GT);
            Item_GT.Insert();
            DefaultDimensionItem_GT.Reset();
            DefaultDimensionItem_GT.SetRange("Table ID", Database::Item);
            DefaultDimensionItem_GT.SetRange("No.", Item_GT."No.");

            Item_GT.Validate("Global Dimension 1 Code", PurchaseLine_PT."Shortcut Dimension 1 Code");
            Item_GT.Validate("Global Dimension 2 Code", PurchaseLine_PT."Shortcut Dimension 2 Code");
            Item_GT."BET FN FDim1" := PurchaseLine_PT."BET FN FDim1";
            Item_GT."BET FN FDim2" := PurchaseLine_PT."BET FN FDim2";
            Item_GT."BET FN FDim3" := PurchaseLine_PT."BET FN FDim3";
            Item_GT."BET FN FDim4" := PurchaseLine_PT."BET FN FDim4";
            Item_GT."BET FN FDim5" := PurchaseLine_PT."BET FN FDim5";
            Item_GT."BET FN FDim6" := PurchaseLine_PT."BET FN FDim6";
            Item_GT."BET FN FDim7" := PurchaseLine_PT."BET FN FDim7";
            Item_GT."BET FN FDim8" := PurchaseLine_PT."BET FN FDim8";
            Item_GT."BET FN FDim9" := PurchaseLine_PT."BET FN FDim9";
            Item_GT."BET FN FDim10" := PurchaseLine_PT."BET FN FDim10";
            Item_GT.Modify();
        end;

        if PurchaseLine_PT."BET FN Size Run" <> '' then begin
            if not SizeRunAssi_GT.Get(PurchaseLine_PT."BET FN Size Run", TempNewNo_G) then begin
                SizeRunAssi_GT.Init();
                SizeRunAssi_GT."Size Run" := PurchaseLine_PT."BET FN Size Run";
                SizeRunAssi_GT."Item No." := TempNewNo_G;
                OnBeforeInsertSizeRunAssigned(SizeRunAssi_GT, PurchaseLine_PT);
                SizeRunAssi_GT.Insert();
            end;
        end;

        // BEDAV USC 16.10.15 + 05.11.15...
        if PurchaseLine_PT."BET FN Colour" <> '' then begin
            // Farben zugeordnet
            if not ColoursAssigned_LT.Get(Item_GT."No.", PurchaseLine_PT."BET FN Colour") then begin
                ColoursAssigned_LT.Init();
                ColoursAssigned_LT.Validate("Item No.", Item_GT."No.");
                ColoursAssigned_LT.Validate("Colour Code", PurchaseLine_PT."BET FN Colour");
                // beterna DAN 15.11.17..
                if FashSetup_GT."Use Vendor Colour as Internal" then begin
                    ColoursAssigned_LT."Colour Description" := PurchaseLine_PT."BET FN Colour Description";
                    ColoursAssigned_LT."Statistic Colour Code" := PurchaseLine_PT."BET FN Statistic Colour Code";
                end;
                // ..beterna DAN 15.11.17
                OnBeforeInsertColoursAssigned(ColoursAssigned_LT, PurchaseLine_PT);
                ColoursAssigned_LT.Insert(true);
            end;
            // ggf. Kreditorenfarben + zugeordnete Kreditorenfarben
            if Vendor_LT."BET FN Use Vendor Colours" then begin
                if not VendorColoursAssigned_LT.Get(Item_GT."No.", PurchaseLine_PT."BET FN Colour", Item_GT."Vendor No.", PurchaseLine_PT."BET FN Vendor Colour Code") then begin
                    VendorColoursAssigned_LT.Init();
                    VendorColoursAssigned_LT."Item No." := Item_GT."No.";
                    VendorColoursAssigned_LT."Colour Code" := ColoursAssigned_LT."Colour Code";
                    VendorColoursAssigned_LT."Vendor No." := Item_GT."Vendor No.";
                    VendorColoursAssigned_LT."Vendor Colour Code" := PurchaseLine_PT."BET FN Vendor Colour Code";
                    VendorColoursAssigned_LT."Vendor Colour Description" := PurchaseLine_PT."BET FN Vendor Colour Desc";
                    VendorColoursAssigned_LT."Colour Description" := PurchaseLine_PT."BET FN Colour Description";
                    VendorColoursAssigned_LT."Statistic Colour Code" := PurchaseLine_PT."BET FN Statistic Colour Code";
                    OnBeforeInsertVendorColoursAssigned(VendorColoursAssigned_LT, PurchaseLine_PT);
                    VendorColoursAssigned_LT.Insert();
                end;
                if Vendor_LT."BET FN Unified Vend Colour Lt" then begin
                    if not VendorColour_GT.Get(Vendor_LT."No.", PurchaseLine_PT."BET FN Vendor Colour Code") then begin
                        VendorColour_GT.Init();
                        VendorColour_GT."Vendor No." := Vendor_LT."No.";
                        VendorColour_GT."Vendor Colour Code" := PurchaseLine_PT."BET FN Vendor Colour Code";
                        VendorColour_GT."Vendor Colour Description" := PurchaseLine_PT."BET FN Vendor Colour Desc";
                        VendorColour_GT."Colour Code" := PurchaseLine_PT."BET FN Colour";
                        VendorColour_GT."Statistic Colour Code" := PurchaseLine_PT."BET FN Statistic Colour Code";
                        OnBeforeInsertVendorColour(VendorColour_GT, PurchaseLine_PT);
                        VendorColour_GT.Insert();
                    end;
                end;
            end;
        end;
        // ...BEDAV USC 16.10.15 + 05.11.15

        if PurchaseLine_PT."BET FN Campaign No" <> '' then begin
            ActionAssi_GT.Init();
            ActionAssi_GT."Item No." := TempNewNo_G;
            ActionAssi_GT.Action := PurchaseLine_PT."BET FN Campaign No";
            OnBeforeInsertRetailActionAssigned(ActionAssi_GT, PurchaseLine_PT);
            ActionAssi_GT.Insert();
        end;

        if (PurchaseLine_PT."No." <> TempNewNo_G) and not CalledFromEDI_G then begin
            xRecOrderline_GT.TransferFields(PurchaseLine_PT);
            PurchaseLine_PT.Validate("No.", TempNewNo_G);
            PurchaseLine_PT."BET FN Campaign No" := xRecOrderline_GT."BET FN Campaign No";
            PurchaseLine_PT."BET FN Size Run" := xRecOrderline_GT."BET FN Size Run";
            PurchaseLine_PT."BET FN Size" := xRecOrderline_GT."BET FN Size";
            PurchaseLine_PT."BET FN Colour" := xRecOrderline_GT."BET FN Colour";
            PurchaseLine_PT."BET FN Statistic Colour Code" := xRecOrderline_GT."BET FN Statistic Colour Code";  // BEDAV USC 16.10.15
            PurchaseLine_PT."BET FN Colour Description" := xRecOrderline_GT."BET FN Colour Description";
            PurchaseLine_PT."BET FN Vendor Colour Code" := xRecOrderline_GT."BET FN Vendor Colour Code";   //beterna DAN 15.11.17
            PurchaseLine_PT."BET FN Vendor Colour Desc" := xRecOrderline_GT."BET FN Vendor Colour Desc";  //beterna DAN 15.11.17
                                                                                                          // PurchaseLine_PT.GetVariant_FN(PurchaseLine_PT);
            PurchaseLineFunctions_LC.GetVariant_FN(PurchaseLine_PT, 0);
            PurchaseLine_PT.Modify();
        end;

        if CalledFromEDI_G then
            PurchaseLine_PT."No." := TempNewNo_G;

        // BEDAV CZ 11.03.16 ...
        if not CalledFromEDI_G then
            CreatePrices(PurchaseLine_PT);
        // Statt: CreatePrices(PurchaseLine_PT); //BEDAV THK 26.03.14
        // ... BEDAV CZ 11.03.16

        OnAfterCreateItemFromOrderLine(PurchaseLine_PT, Item_GT);
    end;

    [Scope('OnPrem')]
    procedure CreateNewItemNo(ItemCat_P: Code[10]; var NoSeries_P: Code[10]) NewItemNo: Code[20]
    var
        InventorySetup_LT: Record "Inventory Setup";
        ItemCat2_LT: Record "Item Category";
        NoSeriesMgt_LC: Codeunit NoSeriesManagement;
    begin
        FashSetup_GT.Get();
        case FashSetup_GT."Item Numbering" of
            FashSetup_GT."Item Numbering"::Item:
                begin
                    InventorySetup_LT.Get();
                    InventorySetup_LT.TestField("Item Nos.");
                    NoSeriesMgt_LC.InitSeries(InventorySetup_LT."Item Nos.", '', 0D, NewItemNo, InventorySetup_LT."Item Nos.");

                    NoSeries_P := InventorySetup_LT."Item Nos.";

                    exit(NewItemNo);
                end;
            FashSetup_GT."Item Numbering"::"Item Category":
                begin
                    ItemCat2_LT.Get(ItemCat_P);
                    ItemCat2_LT.TestField("BET FN Def No Series");
                    NoSeriesMgt_LC.InitSeries(ItemCat2_LT."BET FN Def No Series", '', 0D, NewItemNo, ItemCat2_LT."BET FN Def No Series");

                    NoSeries_P := ItemCat2_LT."BET FN Def No Series";

                    exit(NewItemNo);
                end;
        end
    end;

    [Scope('OnPrem')]
    procedure SetCalledFromEDI(CalledFromEDI_P: Boolean)
    begin
        CalledFromEDI_G := CalledFromEDI_P;
    end;

    [Scope('OnPrem')]
    procedure CreatePrices(RecPurchLine_PT: Record "Purchase Line")
    var
        PurchPrice_LT: Record "Purchase Price";
        SalesPrice_LT: Record "Sales Price";
        FashionSetup_LT: Record "BET FN Fashion Setup";
        IsHandled_L: Boolean;
    begin
        IsHandled_L := false;
        OnBeforeCreatePrices(RecPurchLine_PT, IsHandled_L);
        if IsHandled_L then
            exit;

        // Purchase Price
        if not PurchPrice_LT.Get(RecPurchLine_PT."No.",
                                 RecPurchLine_PT."Buy-from Vendor No.",  // BEDAV THK 27.03.14
                                 RecPurchLine_PT."Order Date",          // BEDAV THK 27.03.14
                                 '',
                                 '',
                                 '',
                                 0)
        then begin
            PurchPrice_LT.Init();
            PurchPrice_LT.Validate("Item No.", RecPurchLine_PT."No.");
            PurchPrice_LT.Validate("Vendor No.", RecPurchLine_PT."Buy-from Vendor No.");  // BEDAV THK 27.03.14
            PurchPrice_LT.Validate("Starting Date", RecPurchLine_PT."Order Date");       // BEDAV THK 27.03.14
            PurchPrice_LT."Direct Unit Cost" := RecPurchLine_PT."Direct Unit Cost";
            PurchPrice_LT."Unit of Measure Code" := RecPurchLine_PT."Unit of Measure Code";
            PurchPrice_LT."Currency Code" := RecPurchLine_PT."Currency Code";

            OnBeforeInsertPurchPrice(PurchPrice_LT, RecPurchLine_PT);
            PurchPrice_LT.Insert();
        end;

        // Sales Price
        if RecPurchLine_PT."BET FN Colour" <> '' then begin
            FashionSetup_LT.Get();
            if not SalesPrice_LT.Get(RecPurchLine_PT."No.",  // Item No.
                                     SalesPrice_LT."Sales Type"::"Customer Price Group",  // Sales Type
                                     FashionSetup_LT."Retail Price Group",  // Sales Code
                                     0D,  // Starting Date
                                     '',  // Currency Code
                                     '',  // Variant Code
                                     '',  // Unit of Measure Code
                                     0)  // Minimum Quantity
            then begin
                SalesPrice_LT.Init();
                SalesPrice_LT.Validate("Item No.", RecPurchLine_PT."No.");
                SalesPrice_LT.Validate("Sales Type", SalesPrice_LT."Sales Type"::"Customer Price Group");
                SalesPrice_LT.Validate("Sales Code", FashionSetup_LT."Retail Price Group");
                SalesPrice_LT.Validate("Starting Date", 0D);

                SalesPrice_LT."Unit Price" := RecPurchLine_PT."BET FN Gross Sales Price LCY";
                SalesPrice_LT."BET FN Suggested Retail Price" := RecPurchLine_PT."BET FN Gross Sales Price LCY";
                SalesPrice_LT."Unit of Measure Code" := RecPurchLine_PT."Unit of Measure Code";
                OnBeforeInsertSalesPrice(SalesPrice_LT, RecPurchLine_PT);
                SalesPrice_LT.Insert();
            end;
        end;
    end;

    [IntegrationEvent(false, false)]
    local procedure OnBeforeCreateItemFromOrderLine(var PurchaseLine_PT: Record "Purchase Line"; var IsHandled_P: Boolean)
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnBeforeCreateNewItemFromOrderLine(var PurchaseLine_PT: Record "Purchase Line")
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnBeforeInsertNewItemFromOrderLine(var Item_PT: Record "Item")
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnBeforeInsertSizeRunAssigned(var SizeRunAssigned_PT: Record "BET FN Size Runs Assigned"; PurchaseLine_PT: Record "Purchase Line")
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnBeforeInsertColoursAssigned(var ColoursAssigned_PT: Record "BET FN Colours Assigned"; PurchaseLine_PT: Record "Purchase Line")
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnBeforeInsertVendorColoursAssigned(var VendorColoursAssigned_PT: Record "BET FN Vendor Colours Assigned"; PurchaseLine_PT: Record "Purchase Line")
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnBeforeInsertVendorColour(var VendorColour_PT: Record "BET FN Vendor Colour"; PurchaseLine_PT: Record "Purchase Line")
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnBeforeInsertRetailActionAssigned(var RetActAssigned_PT: Record "BET FN Retail Action Assigned"; PurchaseLine_PT: Record "Purchase Line")
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnBeforeCreatePrices(PurchaseLine_PT: Record "Purchase Line"; var IsHandled_P: Boolean)
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnBeforeInsertPurchPrice(var PurchPrice_PT: Record "Purchase Price"; PurchaseLine_PT: Record "Purchase Line")
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnBeforeInsertSalesPrice(var SalesPrice_PT: Record "Sales Price"; PurchaseLine_PT: Record "Purchase Line")
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnAfterCreateItemFromOrderLine(PurchaseLine_PT: Record "Purchase Line"; Item_PT: Record "Item")
    begin
    end;
}

