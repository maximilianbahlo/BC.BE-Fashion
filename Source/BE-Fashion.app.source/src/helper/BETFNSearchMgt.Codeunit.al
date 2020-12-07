/// <summary>
/// [helper]
/// Modules: 
/// </summary>
codeunit 5407520 "BET FN Search Mgt"
{
    // BEDAV USC 17.07.14
    // BEDAV USC 02.12.15 fehlender SETFILTER eingebaut
    // BEDAV TK 30.06.2015 Ticket 462
    // BEDAV USC 16.10.15 Anpassungen an neues Farbdatenmodell
    // BEDAV SF 04.04.16 Belegsuche integriert


    trigger OnRun()
    begin
    end;

    var
        Window_G: Dialog;
        ParaTallSmall_G: Code[10];
        Count_G: Integer;
        Total_G: Integer;
        MaxNoOfEntries_G: Integer;
        Indentation_G: Integer;
        SearchOption_G: Option "Nur ganzes Feld suchen","Am Beginn des Feldes","Teil des Feldinhaltes suchen";
        OnlyWithInventory_G: Boolean;
        InclArchiv_G: Boolean;
        CustomerLbl: Label 'Customer';
        StepLbl: Label 'Step';
        FilteringCustomersLbl: Label 'Filtering Customers';
        ItemLbl: Label 'Item';
        FilteringItemsLbl: Label 'Filtering Items';
        GettingItemsLbl: Label 'Getting Items';
        DocumentLbl: Label 'Document';
        FilteringOrdersLbl: Label 'Filtering Orders';
        GettingOrdersLbl: Label 'Getting Orders';
        FilteringWarehouseShipmentsLbl: Label 'Filtering Warehouse Shipments';
        GettingWarehouseShipmentsLbl: Label 'Getting Warehouse Shipments';
        FilteringPostedWarehouseShipmentsLbl: Label 'Filtering Posted Warehouse Shipments';
        GettingPostedWarehouseShipmentsLbl: Label 'Getting Posted Warehouse Shipments';
        FilteringInvoicesLbl: Label 'Filtering Invoices';
        GettingInvoicesLbl: Label 'Getting Invoices';
        FilteringPostedInvoicesLbl: Label 'Filtering Posted Invoices';
        GettingPostedInvoicesLbl: Label 'Getting Posted Invoices';
        FilteringSalesShipmentsLbl: Label 'Filtering Sales Shipments';
        GettingSalesShipmentsLbl: Label 'Getting Sales Shipments';
        FilteringCreditMemosLbl: Label 'Filtering Credit Memos';
        GettingCreditMemosLbl: Label 'Getting Credit Memos';
        FilteringPostedCreditMemosLbl: Label 'Filtering Posted Credit Memos';
        GettingPostedCreditMemosLbl: Label 'Getting Posted Credit Memos';
        FilteringArchivedOrdersLbl: Label 'Filtering Arch. Orders';
        GettingArchivedOrdersLbl: Label 'Getting Arch. Orders';
        FilteringPurchaseOrdersLbl: Label 'Filtering Purchase Orders';
        GettingPurchaseOrdersLbl: Label 'Getting Purchase Orders';
        FilteringWarehouseReceiptsLbl: Label 'Filtering Warehouse Receipts';
        GettingWarehouseReceiptsLbl: Label 'Getting Warehouse Receipts';
        FilteringPostedWarehouseReceiptsLbl: Label 'Filtering Posted Warehouse Receipts';
        GettingPostedWarehouseReceiptsLbl: Label 'Getting Posted Warehouse Receipts';
        FilteringPurchaseInvoicesLbl: Label 'Filtering Purchase Invoices';
        GettingPurchaseInvoicesLbl: Label 'Getting Purchase Invoices';
        FilteringPostedPurchaseInvoicesLbl: Label 'Filtering Posted Purchase Invoices';
        GettingPostedPurchaseInvoicesLbl: Label 'Getting Posted Purchase Invoices';
        FilteringPurchaseReceiptsLbl: Label 'Filtering Purchase Receipts';
        GettingPurchaseReceiptsLbl: Label 'Getting Purchase Receipts';
        FilteringPurchaseCreditMemosLbl: Label 'Filtering Purchase Credit Memos';
        GettingPurchaseCreditMemosLbl: Label 'Getting Purchase Credit Memos';
        FilteringPostedPurchaseCreditMemosLbl: Label 'Filtering Posted Purchase Credit Memos';
        GettingPostedPurchaseCreditMemosLbl: Label 'Getting Posted Purchase Credit Memos';
        FilteringArchivedPurchaseOrdersLbl: Label 'Filtering Arch. Purchase Orders';
        GettingArchivedPurchaseOrdersLbl: Label 'Getting Arch. Purchase Orders';
        FilteringAdvicesNotesLbl: Label 'Filtering Advice Notes';
        GettingAdviceNotesLbl: Label 'Getting Advice Notes';
        FilteringPostedAdviceNotesLbl: Label 'Filtering Posted Advice Notes';
        GettingPostedAdviceNotesLbl: Label 'Getting Posted Advice Notes';

    [Scope('OnPrem')]
    procedure SetSearchOptions(SearchOption_P: Option "Nur ganzes Feld suchen","Am Beginn des Feldes","Teil des Feldinhaltes suchen"; ParaTallSmall_P: Code[10]; MaxNoOfEntries_P: Integer)
    begin
        SearchOption_G := SearchOption_P;
        ParaTallSmall_G := ParaTallSmall_P;
        MaxNoOfEntries_G := MaxNoOfEntries_P;
    end;

    [Scope('OnPrem')]
    procedure SetOnlyWithInventory(SetOnlyWithInventory_P: Boolean)
    begin
        OnlyWithInventory_G := SetOnlyWithInventory_P;
    end;

    local procedure GetFilterString(FilterString_P: Text[1024]): Text[1024]
    begin
        if FilterString_P <> '' then
            case SearchOption_G of
                0:
                    exit(ParaTallSmall_G + FilterString_P);
                1:
                    exit(ParaTallSmall_G + FilterString_P + '*');
                2:
                    exit(ParaTallSmall_G + '*' + FilterString_P + '*');
            end;
    end;

    [Scope('OnPrem')]
    procedure ItemSearch(var SearchTable_PT: Record "BET FN Item Search")
    var
        SearchTable_LT: Record "BET FN Item Search";
    begin
        SearchTable_LT.Reset();
        SearchTable_LT.CopyFilters(SearchTable_PT);
        SearchTable_PT.Reset();
        SearchTable_PT.DeleteAll();
        SearchTable_PT.CopyFilters(SearchTable_LT);

        Window_G.Open('#1##########' + ' ' + '@2@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@\' +
                      '#3##########' + ' ' + '#4##############################');
        Window_G.Update(1, ItemLbl);
        Window_G.Update(3, StepLbl);

        PreSearchItems(SearchTable_PT);
    end;

    local procedure PreSearchItems(var SearchTable_PT: Record "BET FN Item Search")
    var
        Item_LT: Record Item;
        MaxCount_L: Integer;
    begin
        Item_LT.Reset();

        if SearchTable_PT.GetFilter("Item No. Filter") <> '' then
            Item_LT.SetFilter("No.", GetFilterString(SearchTable_PT.GetFilter("Item No. Filter")));

        if SearchTable_PT.GetFilter("Item No. 2 Filter") <> '' then
            Item_LT.SetFilter("No. 2", GetFilterString(SearchTable_PT.GetFilter("Item No. 2 Filter")));

        if SearchTable_PT.GetFilter("Vendor Item No. Filter") <> '' then
            Item_LT.SetFilter("Vendor Item No.", GetFilterString(SearchTable_PT.GetFilter("Vendor Item No. Filter")));

        if SearchTable_PT.GetFilter("Vendor No. Filter") <> '' then
            Item_LT.SetFilter("Vendor No.", GetFilterString(SearchTable_PT.GetFilter("Vendor No. Filter")));

        if SearchTable_PT.GetFilter("Brand Filter") <> '' then
            Item_LT.SetFilter("BET FN Brand", GetFilterString(SearchTable_PT.GetFilter("Brand Filter")));

        if SearchTable_PT.GetFilter("Item Category Filter") <> '' then
            Item_LT.SetFilter("Item Category Code", GetFilterString(SearchTable_PT.GetFilter("Item Category Filter")));

        if SearchTable_PT.GetFilter("Main Waregroup Filter") <> '' then
            Item_LT.SetFilter("BET FN Main Waregroup", GetFilterString(SearchTable_PT.GetFilter("Main Waregroup Filter")));

        if SearchTable_PT.GetFilter("Division Filter") <> '' then
            Item_LT.SetFilter("BET FN Division", GetFilterString(SearchTable_PT.GetFilter("Division Filter")));

        if SearchTable_PT.GetFilter("Item Description Filter") <> '' then
            Item_LT.SetFilter(Description, GetFilterString(SearchTable_PT.GetFilter("Item Description Filter")));

        Window_G.Update(4, FilteringItemsLbl);
        if Item_LT.FindSet() then begin
            Total_G := Item_LT.Count();
            Count_G := 0;

            repeat
                if not SearchTable_PT.Get(Item_LT."No.") then
                    if DetailSearchItems(SearchTable_PT, Item_LT) then
                        MaxCount_L += 1;

                Count_G += 1;
                Window_G.Update(2, Round(Count_G / Total_G * 10000, 1));
            until (Item_LT.Next() = 0) or
                  ((MaxCount_L = MaxNoOfEntries_G) and (MaxNoOfEntries_G <> 0));
        end;

        Window_G.Close();
    end;

    local procedure DetailSearchItems(var SearchTable_PT: Record "BET FN Item Search"; var Item_PT: Record Item): Boolean
    var
        ItemVariant_LT: Record "Item Variant";
        ColoursAssigned_LT: Record "BET FN Colours Assigned";
        SeasonColour_LT: Record "BET FN Season Colour";
        ItemLedgerEntry_LT: Record "Item Ledger Entry";
        SalesLine_LT: Record "Sales Line";
        SalesInvLine_LT: Record "Sales Invoice Line";
        SalesLineArchive_LT: Record "Sales Line Archive";
        PurchLine_LT: Record "Purchase Line";
        PurchLineArchive_LT: Record "Purchase Line Archive";
        UnitPrice_L: Decimal;
        Copy_L: Boolean;
    begin
        Copy_L := true;

        // Detaillierte Ausschlusskriterien
        // Größengang-/Größenfilter
        if ((SearchTable_PT.GetFilter("Size Run Filter") <> '') or
           (SearchTable_PT.GetFilter("Size Filter") <> '')) and
           Copy_L
        then begin
            ItemVariant_LT.Reset();
            ItemVariant_LT.SetRange("Item No.", Item_PT."No.");
            if SearchTable_PT.GetFilter("Size Run Filter") <> '' then
                ItemVariant_LT.SetFilter("BET FN Size Run", SearchTable_PT.GetFilter("Size Run Filter"));
            if SearchTable_PT.GetFilter("Size Filter") <> '' then
                ItemVariant_LT.SetFilter("BET FN Size", SearchTable_PT.GetFilter("Size Filter"));
            if ItemVariant_LT.IsEmpty() then
                Copy_L := false;
        end;

        //  Hausfarbe
        if (SearchTable_PT.GetFilter("Colour Filter") <> '') and
           Copy_L
        then begin
            ColoursAssigned_LT.Reset();
            ColoursAssigned_LT.SetRange("Item No.", Item_PT."No.");
            ColoursAssigned_LT.SetFilter("Colour Code", SearchTable_PT.GetFilter("Colour Filter"));  // BEDAV USC 16.10.15
            if ColoursAssigned_LT.IsEmpty() then
                Copy_L := false;
        end;

        // Farbsaisonfilter
        if Copy_L then
            if SearchTable_PT.GetFilter("Colour Season Filter") <> '' then begin
                SeasonColour_LT.Reset();
                SeasonColour_LT.SetRange("Item No.", Item_PT."No.");
                SeasonColour_LT.SetFilter("Colour Code", SearchTable_PT.GetFilter("Colour Filter"));
                SeasonColour_LT.SetFilter("Season Code", SearchTable_PT.GetFilter("Colour Season Filter"));
                Copy_L := not SeasonColour_LT.IsEmpty();
            end;

        // VK-Preis Filter
        Clear(UnitPrice_L);
        if Copy_L then
            if SearchTable_PT.GetFilter("Sales Price Filter") <> '' then
                Copy_L := FilterSalesPrice(SearchTable_PT, Item_PT, UnitPrice_L, '', '', WorkDate());

        // Lagerortfilter / Nur Artikel mit Bestand
        if Copy_L then
            if (SearchTable_PT.GetFilter("Location Filter") <> '')
               or OnlyWithInventory_G then begin //TK 30.06.2015 Ticket 462
                ItemLedgerEntry_LT.Reset();
                ItemLedgerEntry_LT.SetCurrentKey("Item No.", "Location Code", "Variant Code");
                ItemLedgerEntry_LT.SetRange("Item No.", Item_PT."No.");
                if (SearchTable_PT.GetFilter("Location Filter") <> '') then //TK 30.06.2015 Ticket 462
                    ItemLedgerEntry_LT.SetFilter("Location Code", SearchTable_PT.GetFilter("Location Filter"));
                if not ItemLedgerEntry_LT.IsEmpty() then begin
                    ItemLedgerEntry_LT.CalcSums(Quantity);
                    Copy_L := ItemLedgerEntry_LT.Quantity > 0;
                    //TK 30.06.2015 Ticket 462
                end else
                    Copy_L := false;
                //Ende
            end;

        // Debitorenfilter
        if Copy_L then
            if SearchTable_PT.GetFilter("Customer No. Filter") <> '' then begin
                SalesLine_LT.Reset();
                SalesLine_LT.SetCurrentKey("No.");
                SalesLine_LT.SetRange("Document Type", SalesLine_LT."Document Type"::Order);
                SalesLine_LT.SetRange(Type, SalesLine_LT.Type::Item);
                SalesLine_LT.SetRange("No.", Item_PT."No.");
                SalesLine_LT.SetFilter("Outstanding Quantity", '<>%1', 0);
                if SearchTable_PT.GetFilter("Colour Filter") <> '' then
                    SalesLine_LT.SetFilter("BET FN Colour", SearchTable_PT.GetFilter("Colour Filter"));
                if SearchTable_PT.GetFilter("Size Run Filter") <> '' then
                    SalesLine_LT.SetFilter("BET FN Size Run", SearchTable_PT.GetFilter("Size Run Filter"));
                if SearchTable_PT.GetFilter("Size Filter") <> '' then
                    SalesLine_LT.SetFilter("BET FN Size", SearchTable_PT.GetFilter("Size Filter"));
                if SearchTable_PT.GetFilter("Customer No. Filter") <> '' then
                    SalesLine_LT.SetFilter("Sell-to Customer No.", SearchTable_PT.GetFilter("Customer No. Filter"));
                if SearchTable_PT.GetFilter("Location Filter") <> '' then
                    SalesLine_LT.SetFilter("Location Code", SearchTable_PT.GetFilter("Location Filter"));
                Copy_L := not SalesLine_LT.IsEmpty();

                if not Copy_L then begin
                    // Historie
                    SalesInvLine_LT.Reset();
                    SalesInvLine_LT.SetCurrentKey("No.");
                    SalesInvLine_LT.SetRange(Type, SalesInvLine_LT.Type::Item);
                    SalesInvLine_LT.SetRange("No.", Item_PT."No.");
                    if SearchTable_PT.GetFilter("Colour Filter") <> '' then
                        SalesInvLine_LT.SetFilter("BET FN Colour", SearchTable_PT.GetFilter("Colour Filter"));
                    if SearchTable_PT.GetFilter("Size Run Filter") <> '' then
                        SalesInvLine_LT.SetFilter("BET FN Size Run", SearchTable_PT.GetFilter("Size Run Filter"));
                    if SearchTable_PT.GetFilter("Size Filter") <> '' then
                        SalesInvLine_LT.SetFilter("BET FN Size", SearchTable_PT.GetFilter("Size Filter"));
                    if SearchTable_PT.GetFilter("Customer No. Filter") <> '' then
                        SalesInvLine_LT.SetFilter("Sell-to Customer No.", SearchTable_PT.GetFilter("Customer No. Filter"));
                    if SearchTable_PT.GetFilter("Location Filter") <> '' then
                        SalesInvLine_LT.SetFilter("Location Code", SearchTable_PT.GetFilter("Location Filter"));
                    Copy_L := not SalesInvLine_LT.IsEmpty();
                end;
            end;

        // Bestellnr.Filter
        if (SearchTable_PT.GetFilter("Purchase Order No. Filter") <> '') and
           Copy_L
        then begin
            PurchLine_LT.Reset();
            PurchLine_LT.SetCurrentKey("Document No.", Type, "No.");
            PurchLine_LT.SetRange("Document Type", PurchLine_LT."Document Type"::Order);
            PurchLine_LT.SetFilter("Document No.", SearchTable_PT.GetFilter("Purchase Order No. Filter"));
            PurchLine_LT.SetRange(Type, PurchLine_LT.Type::Item);
            PurchLine_LT.SetRange("No.", Item_PT."No.");
            if PurchLine_LT.IsEmpty() then begin
                PurchLineArchive_LT.Reset();
                PurchLineArchive_LT.SetCurrentKey("Document No.", Type, "No.");
                PurchLineArchive_LT.SetRange("Document Type", PurchLine_LT."Document Type"::Order);
                PurchLineArchive_LT.SetFilter("Document No.", SearchTable_PT.GetFilter("Purchase Order No. Filter"));
                PurchLineArchive_LT.SetRange(Type, PurchLine_LT.Type::Item);
                PurchLineArchive_LT.SetRange("No.", Item_PT."No.");
                if PurchLineArchive_LT.IsEmpty() then
                    Copy_L := false;
            end;
        end;

        // Auftragsnr.Filter
        if (SearchTable_PT.GetFilter("Sales Order No. Filter") <> '') and
           Copy_L
        then begin
            SalesLine_LT.Reset();
            SalesLine_LT.SetCurrentKey("Document No.", Type, "No.");
            SalesLine_LT.SetRange("Document Type", SalesLine_LT."Document Type"::Order);
            SalesLine_LT.SetFilter("Document No.", SearchTable_PT.GetFilter("Sales Order No. Filter"));
            SalesLine_LT.SetRange(Type, SalesLine_LT.Type::Item);
            SalesLine_LT.SetRange("No.", Item_PT."No.");
            if SalesLine_LT.IsEmpty() then begin
                SalesLineArchive_LT.Reset();
                SalesLineArchive_LT.SetCurrentKey("Document No.", Type, "No.");
                SalesLineArchive_LT.SetRange("Document Type", SalesLine_LT."Document Type"::Order);
                SalesLineArchive_LT.SetFilter("Document No.", SearchTable_PT.GetFilter("Sales Order No. Filter"));
                SalesLineArchive_LT.SetRange(Type, SalesLine_LT.Type::Item);
                SalesLineArchive_LT.SetRange("No.", Item_PT."No.");
                if SalesLineArchive_LT.IsEmpty() then
                    Copy_L := false;
            end;
        end;

        Window_G.Update(4, GettingItemsLbl);

        if Copy_L then begin
            SearchTable_PT.Init();
            SearchTable_PT."Item No." := Item_PT."No.";
            SearchTable_PT."No. 2" := Item_PT."No. 2";
            SearchTable_PT."Vendor Item No." := Item_PT."Vendor Item No.";
            SearchTable_PT."Vendor No." := Item_PT."Vendor No.";
            SearchTable_PT.Brand := Item_PT."BET FN Brand";
            SearchTable_PT."Item Category Code" := Item_PT."Item Category Code";
            SearchTable_PT."Main Waregroup Code" := Item_PT."BET FN Main Waregroup";
            SearchTable_PT."Division Code" := Item_PT."BET FN Division";
            SearchTable_PT.Insert();
        end;

        exit(Copy_L);
    end;

    local procedure FilterSalesPrice(var SearchTable_PT: Record "BET FN Item Search"; var Item_PT: Record Item; var UnitPrice_P: Decimal; VariantCode_P: Code[10]; CurrencyCode_P: Code[10]; StartingDate_P: Date): Boolean
    var
        FashionSetup_LT: Record "BET FN Fashion Setup";
        SalesPrice_LT: Record "Sales Price";
    begin
        //PRÜFEN!!!

        FashionSetup_LT.Get();
        SalesPrice_LT.Reset();
        SalesPrice_LT.SetRange(SalesPrice_LT."Item No.", Item_PT."No.");
        SalesPrice_LT.SetFilter(SalesPrice_LT."Ending Date", '%1|>=%2', 0D, StartingDate_P);
        SalesPrice_LT.SetFilter(SalesPrice_LT."Currency Code", '%1|%2', CurrencyCode_P, '');
        if Item_PT."Base Unit of Measure" <> '' then
            SalesPrice_LT.SetFilter(SalesPrice_LT."Unit of Measure Code", '%1|%2', Item_PT."Base Unit of Measure", '');
        SalesPrice_LT.SetRange(SalesPrice_LT."Starting Date", 0D, StartingDate_P);

        if FashionSetup_LT."Retail Price Group" <> '' then begin
            SalesPrice_LT.SetRange(SalesPrice_LT."Sales Type", SalesPrice_LT."Sales Type"::"Customer Price Group");
            SalesPrice_LT.SetRange(SalesPrice_LT."Sales Code", FashionSetup_LT."Retail Price Group");
        end;

        if SearchTable_PT.GetFilter("Sales Price Filter") <> '' then
            SalesPrice_LT.SetFilter(SalesPrice_LT."Unit Price", SearchTable_PT.GetFilter("Sales Price Filter"));

        if SalesPrice_LT.FindFirst() and (SalesPrice_LT."Unit Price" <> 0) then begin
            UnitPrice_P := SalesPrice_LT."Unit Price";
            exit(true);
        end;

    end;

    [Scope('OnPrem')]
    procedure GetOrders(var SearchTable_PT: Record "BET FN Item Search"; var RelatedOrders_PT: Record "BET FN Related Sales Order Buf")
    var
        SalesHeader_LT: Record "Sales Header";
        SalesLine_LT: Record "Sales Line";
        SalesLine2_LT: Record "Sales Line";
        UserMgt_LC: Codeunit "User Setup Management";
    begin
        RelatedOrders_PT.Reset();
        RelatedOrders_PT.DeleteAll();

        SalesLine_LT.Reset();
        SalesLine_LT.SetCurrentKey("No.");
        SalesLine_LT.SetRange("Document Type", SalesLine_LT."Document Type"::Order);
        SalesLine_LT.SetRange(Type, SalesLine_LT.Type::Item);
        SalesLine_LT.SetRange("No.", SearchTable_PT."Item No.");
        SalesLine_LT.SetFilter("Outstanding Quantity", '<>%1', 0);
        if SearchTable_PT.GetFilter("Colour Filter") <> '' then
            SalesLine_LT.SetFilter("BET FN Colour", SearchTable_PT.GetFilter("Colour Filter"));
        if SearchTable_PT.GetFilter("Size Run Filter") <> '' then
            SalesLine_LT.SetFilter("BET FN Size Run", SearchTable_PT.GetFilter("Size Run Filter"));
        if SearchTable_PT.GetFilter("Size Filter") <> '' then
            SalesLine_LT.SetFilter("BET FN Size", SearchTable_PT.GetFilter("Size Filter"));
        if SearchTable_PT.GetFilter("Location Filter") <> '' then
            SalesLine_LT.SetFilter("Location Code", SearchTable_PT.GetFilter("Location Filter"));
        if SearchTable_PT.GetFilter("Customer No. Filter") <> '' then
            SalesLine_LT.SetFilter("Sell-to Customer No.", SearchTable_PT.GetFilter("Customer No. Filter"));
        if UserMgt_LC.GetSalesFilter() <> '' then
            SalesLine_LT.SetRange("Responsibility Center", UserMgt_LC.GetSalesFilter());
        if SalesLine_LT.FindSet() then
            repeat
                if not RelatedOrders_PT.Get(SalesLine_LT."No.", SalesLine_LT."Document No.") then begin
                    SalesHeader_LT.Get(SalesLine_LT."Document Type", SalesLine_LT."Document No.");

                    RelatedOrders_PT.Init();
                    RelatedOrders_PT."Item No." := SalesLine_LT."No.";
                    RelatedOrders_PT."Order No." := SalesLine_LT."Document No.";
                    RelatedOrders_PT."Sell-to Customer No." := SalesLine_LT."Sell-to Customer No.";
                    RelatedOrders_PT."Sell-to Name" := SalesHeader_LT."Sell-to Customer Name";
                    RelatedOrders_PT.Insert();

                    Clear(SalesLine2_LT);
                    SalesLine2_LT.Reset();
                    SalesLine2_LT.SetCurrentKey("Document Type", Type, "No.", "Shipment Date", "BET FN Size Run",
                                               "BET FN Colour", "Document No.", "Location Code", "BET FN Size", "Sell-to Customer No.");
                    SalesLine2_LT.CopyFilters(SalesLine_LT);
                    SalesLine2_LT.SetRange("Responsibility Center");
                    SalesLine2_LT.SetRange("Document No.", SalesLine_LT."Document No.");
                    if not SalesLine2_LT.IsEmpty() then begin
                        SalesLine2_LT.CalcSums("Outstanding Quantity", "Outstanding Amount");
                        RelatedOrders_PT."Outstanding Quantity" := SalesLine2_LT."Outstanding Quantity";
                        RelatedOrders_PT."Outstanding Amount" := SalesLine2_LT."Outstanding Amount";
                        RelatedOrders_PT.Modify();
                    end;
                end;
            until SalesLine_LT.Next() = 0;
    end;

    [Scope('OnPrem')]
    procedure GetCustomers(var SearchTable_PT: Record "BET FN Item Search"; var RelatedCustomers_PT: Record "BET FN Related Customers Buf")
    var
        SalesLine_LT: Record "Sales Line";
        SalesLine2_LT: Record "Sales Line";
        SalesInvLine_LT: Record "Sales Invoice Line";
        UserMgt_LC: Codeunit "User Setup Management";
    begin
        RelatedCustomers_PT.Reset();
        RelatedCustomers_PT.DeleteAll();

        SalesLine_LT.Reset();
        SalesLine_LT.SetCurrentKey("No.");
        SalesLine_LT.SetRange("Document Type", SalesLine_LT."Document Type"::Order);
        SalesLine_LT.SetRange(Type, SalesLine_LT.Type::Item);
        SalesLine_LT.SetRange("No.", SearchTable_PT."Item No.");
        SalesLine_LT.SetFilter("Outstanding Quantity", '<>%1', 0);
        if SearchTable_PT.GetFilter("Colour Filter") <> '' then
            SalesLine_LT.SetFilter("BET FN Colour", SearchTable_PT.GetFilter("Colour Filter"));
        if SearchTable_PT.GetFilter("Size Run Filter") <> '' then
            SalesLine_LT.SetFilter("BET FN Size Run", SearchTable_PT.GetFilter("Size Run Filter"));
        if SearchTable_PT.GetFilter("Size Filter") <> '' then
            SalesLine_LT.SetFilter("BET FN Size", SearchTable_PT.GetFilter("Size Filter"));
        if SearchTable_PT.GetFilter("Location Filter") <> '' then
            SalesLine_LT.SetFilter("Location Code", SearchTable_PT."Location Filter");
        if SearchTable_PT.GetFilter("Customer No. Filter") <> '' then
            SalesLine_LT.SetFilter("Sell-to Customer No.", SearchTable_PT.GetFilter("Customer No. Filter"));
        if UserMgt_LC.GetSalesFilter() <> '' then
            SalesLine_LT.SetRange("Responsibility Center", UserMgt_LC.GetSalesFilter());
        if SalesLine_LT.FindSet() then
            repeat
                if not RelatedCustomers_PT.Get(SalesLine_LT."No.", SalesLine_LT."Sell-to Customer No.") then begin
                    RelatedCustomers_PT.Init();
                    RelatedCustomers_PT."Item No." := SalesLine_LT."No.";
                    RelatedCustomers_PT."Customer No." := SalesLine_LT."Sell-to Customer No.";
                    RelatedCustomers_PT.Insert();

                    Clear(SalesLine2_LT);
                    SalesLine2_LT.Reset();
                    SalesLine2_LT.SetCurrentKey("Document Type", Type, "No.", "Shipment Date", "BET FN Size Run",
                                               "BET FN Colour", "Document No.", "Location Code", "BET FN Size", "Sell-to Customer No.");
                    SalesLine2_LT.CopyFilters(SalesLine_LT);
                    SalesLine2_LT.SetRange("Responsibility Center");
                    SalesLine2_LT.SetRange("Sell-to Customer No.", SalesLine_LT."Sell-to Customer No.");
                    if not SalesLine2_LT.IsEmpty() then begin
                        SalesLine2_LT.CalcSums("Outstanding Quantity", "Outstanding Amount");
                        RelatedCustomers_PT."Outstanding Quantity" := SalesLine2_LT."Outstanding Quantity";
                        RelatedCustomers_PT."Outstanding Amount" := SalesLine2_LT."Outstanding Amount";
                        RelatedCustomers_PT.Modify();
                    end;
                end;
            until SalesLine_LT.Next() = 0;

        // Historie
        SalesInvLine_LT.Reset();
        SalesInvLine_LT.SetCurrentKey("No.");
        SalesInvLine_LT.SetRange(Type, SalesLine_LT.Type::Item);
        SalesInvLine_LT.SetFilter("No.", SearchTable_PT."Item No.");
        if SalesInvLine_LT.FindSet() then
            repeat
                if not RelatedCustomers_PT.Get(SalesInvLine_LT."No.", SalesInvLine_LT."Sell-to Customer No.") then begin
                    RelatedCustomers_PT.Init();
                    RelatedCustomers_PT."Item No." := SalesInvLine_LT."No.";
                    RelatedCustomers_PT."Customer No." := SalesInvLine_LT."Sell-to Customer No.";
                    RelatedCustomers_PT.Insert();
                end;
            until SalesInvLine_LT.Next() = 0;
    end;

    [Scope('OnPrem')]
    procedure CustomerSearch(var SearchTable_PT: Record "BET FN Customer Search")
    var
        SearchTable_LT: Record "BET FN Customer Search";
    begin
        //ML THK 12.04.12
        SearchTable_LT.Reset();
        SearchTable_LT.CopyFilters(SearchTable_PT);
        SearchTable_PT.Reset();
        SearchTable_PT.DeleteAll();
        SearchTable_PT.CopyFilters(SearchTable_LT);

        Window_G.Open('#1##########' + ' ' + '@2@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@\' +
                      '#3##########' + ' ' + '#4##############################');
        Window_G.Update(1, CustomerLbl);
        Window_G.Update(3, StepLbl);

        PreSearchCustomers(SearchTable_PT);    // LW
    end;

    local procedure PreSearchCustomers(var SearchTable_PT: Record "BET FN Customer Search")
    var
        Customer_LT: Record Customer;
        MaxCount_L: Integer;
    begin
        Customer_LT.Reset();
        if SearchTable_PT.GetFilter("Customer No. Filter") <> '' then
            Customer_LT.SetFilter("No.", GetFilterString(SearchTable_PT.GetFilter("Customer No. Filter")));

        if SearchTable_PT.GetFilter("Name Filter") <> '' then
            Customer_LT.SetFilter(Name, GetFilterString(SearchTable_PT.GetFilter("Name Filter")));

        if SearchTable_PT.GetFilter("Address Filter") <> '' then
            Customer_LT.SetFilter(Address, GetFilterString(SearchTable_PT.GetFilter("Address Filter")));

        if SearchTable_PT.GetFilter("Post Code Filter") <> '' then
            Customer_LT.SetFilter("Post Code", GetFilterString(SearchTable_PT.GetFilter("Post Code Filter")));

        if SearchTable_PT.GetFilter("City Filter") <> '' then
            Customer_LT.SetFilter(City, GetFilterString(SearchTable_PT.GetFilter("City Filter")));

        if SearchTable_PT.GetFilter("Country/Region Filter") <> '' then
            Customer_LT.SetFilter("Country/Region Code", GetFilterString(SearchTable_PT.GetFilter("Country/Region Filter")));

        Window_G.Update(4, FilteringCustomersLbl);
        if Customer_LT.FindSet() then begin
            Total_G := Customer_LT.Count();
            Count_G := 0;

            repeat
                if not SearchTable_PT.Get(Customer_LT."No.") then
                    if DetailSearchCustomers(SearchTable_PT, Customer_LT) then
                        MaxCount_L += 1;

                Count_G += 1;
                Window_G.Update(2, Round(Count_G / Total_G * 10000, 1));
            until (Customer_LT.Next() = 0) or
                  ((MaxCount_L = MaxNoOfEntries_G) and (MaxNoOfEntries_G <> 0));
        end;

        Window_G.Close();
    end;

    local procedure DetailSearchCustomers(var SearchTable_PT: Record "BET FN Customer Search"; var Customer_PT: Record Customer): Boolean
    var
        SalesLine_LT: Record "Sales Line";
        Copy_L: Boolean;
    begin
        Copy_L := true;

        //Artikelfilter
        if SearchTable_PT.GetFilter(SearchTable_PT."Item No. Filter") <> '' then begin
            SalesLine_LT.Reset();
            SalesLine_LT.SetCurrentKey("No.",/*"Cust. Item No.",*/"Location Code", "Sell-to Customer No.");
            SalesLine_LT.SetRange(Type, SalesLine_LT.Type::Item);  // BEDAV USC 02.12.15
            SalesLine_LT.SetFilter("No.", SearchTable_PT.GetFilter(SearchTable_PT."Item No. Filter"));
            SalesLine_LT.SetRange("Sell-to Customer No.", Customer_PT."No.");
            if SalesLine_LT.IsEmpty() then
                Copy_L := false;
        end;

        if Copy_L then begin
            SearchTable_PT.Init();
            SearchTable_PT."Customer No." := Customer_PT."No.";
            SearchTable_PT.Name := Customer_PT.Name;
            SearchTable_PT."Name 2" := Customer_PT."Name 2";
            SearchTable_PT.Address := Customer_PT.Address;
            SearchTable_PT."Address 2" := Customer_PT."Address 2";
            SearchTable_PT."Post Code" := Customer_PT."Post Code";
            SearchTable_PT.City := Customer_PT.City;
            SearchTable_PT."Country/Region Code" := Customer_PT."Country/Region Code";
            SearchTable_PT.Insert();
        end;

        exit(Copy_L);

    end;

    [Scope('OnPrem')]
    procedure GetCustItems(var SearchTable_PT: Record "BET FN Customer Search"; var RelatedItems_PT: Record "BET FN Related Items Buffer")
    var
        SalesLine_LT: Record "Sales Line";
        SalesInvLine_LT: Record "Sales Invoice Line";
    begin
        RelatedItems_PT.Reset();
        RelatedItems_PT.DeleteAll();

        SalesLine_LT.Reset();
        SalesLine_LT.SetCurrentKey("Sell-to Customer No.");
        SalesLine_LT.SetRange("Document Type", SalesLine_LT."Document Type"::Order);
        SalesLine_LT.SetRange(Type, SalesLine_LT.Type::Item);
        SalesLine_LT.SetFilter("Sell-to Customer No.", SearchTable_PT."Customer No.");
        if SearchTable_PT.GetFilter("Season Filter") <> '' then
            SalesLine_LT.SetFilter("BET FN Order Season", SearchTable_PT.GetFilter("Season Filter"));
        if SearchTable_PT.GetFilter("Item No. Filter") <> '' then
            SalesLine_LT.SetFilter("No.", SearchTable_PT.GetFilter("Item No. Filter"));
        if SalesLine_LT.FindSet() then
            repeat
                if not RelatedItems_PT.Get(SalesLine_LT."Sell-to Customer No.", SalesLine_LT."No.") then begin
                    RelatedItems_PT.Init();
                    RelatedItems_PT."Customer No." := SalesLine_LT."Sell-to Customer No.";
                    RelatedItems_PT.Validate("Item No.", SalesLine_LT."No.");
                    RelatedItems_PT.Insert();
                end;
            until SalesLine_LT.Next() = 0;

        //Historie
        SalesInvLine_LT.Reset();
        SalesInvLine_LT.SetCurrentKey("Sell-to Customer No.");
        SalesInvLine_LT.SetRange(Type, SalesLine_LT.Type::Item);
        SalesInvLine_LT.SetFilter("Sell-to Customer No.", SearchTable_PT."Customer No.");
        if SearchTable_PT.GetFilter("Season Filter") <> '' then
            SalesInvLine_LT.SetFilter("BET FN Order Season", SearchTable_PT.GetFilter("Season Filter"));
        if SearchTable_PT.GetFilter("Item No. Filter") <> '' then
            SalesInvLine_LT.SetFilter("No.", SearchTable_PT.GetFilter("Item No. Filter"));
        if SalesInvLine_LT.FindSet() then
            repeat
                if not RelatedItems_PT.Get(SalesInvLine_LT."Sell-to Customer No.", SalesInvLine_LT."No.") then begin
                    RelatedItems_PT.Init();
                    RelatedItems_PT."Customer No." := SalesInvLine_LT."Sell-to Customer No.";
                    RelatedItems_PT.Validate("Item No.", SalesInvLine_LT."No.");
                    RelatedItems_PT.Insert();
                end;
            until SalesInvLine_LT.Next() = 0;
    end;

    [Scope('OnPrem')]
    procedure GetCustOrders(var SearchTable_PT: Record "BET FN Customer Search"; var RelatedOrders_PT: Record "BET FN Related Sales Order Buf")
    var
        SalesLine_LT: Record "Sales Line";
        SalesLine2_LT: Record "Sales Line";
        SalesHeader_LT: Record "Sales Header";
        UserMgt_LC: Codeunit "User Setup Management";
    begin
        RelatedOrders_PT.Reset();
        RelatedOrders_PT.DeleteAll();

        SalesLine_LT.Reset();
        SalesLine_LT.SetCurrentKey("Sell-to Customer No.");
        SalesLine_LT.SetRange("Document Type", SalesLine_LT."Document Type"::Order);
        SalesLine_LT.SetRange(Type, SalesLine_LT.Type::Item);
        SalesLine_LT.SetRange("Sell-to Customer No.", SearchTable_PT."Customer No.");
        SalesLine_LT.SetFilter("Outstanding Quantity", '<>%1', 0);
        if SearchTable_PT.GetFilter("Item No. Filter") <> '' then
            SalesLine_LT.SetFilter("No.", SearchTable_PT.GetFilter("Item No. Filter"));
        if UserMgt_LC.GetSalesFilter() <> '' then
            SalesLine_LT.SetRange("Responsibility Center", UserMgt_LC.GetSalesFilter());

        if SearchTable_PT.GetFilter("Season Filter") <> '' then
            SalesLine_LT.SetFilter("BET FN Order Season", SearchTable_PT.GetFilter("Season Filter"));
        if SalesLine_LT.FindSet() then begin
            repeat
                RelatedOrders_PT.Reset();
                RelatedOrders_PT.SetRange("Item No.", '');  // nicht pro Artikel anzeigen
                RelatedOrders_PT.SetRange("Order No.", SalesLine_LT."Document No.");  // Prüfung
                if not RelatedOrders_PT.FindFirst() then begin
                    SalesHeader_LT.Get(SalesLine_LT."Document Type", SalesLine_LT."Document No.");

                    RelatedOrders_PT.Init();
                    RelatedOrders_PT."Item No." := '';
                    RelatedOrders_PT."Order No." := SalesLine_LT."Document No.";
                    RelatedOrders_PT."Sell-to Customer No." := SalesLine_LT."Sell-to Customer No.";
                    RelatedOrders_PT."Sell-to Name" := SalesHeader_LT."Sell-to Customer Name";
                    RelatedOrders_PT."First Delivery Date" := SalesLine_LT."Shipment Date";
                    RelatedOrders_PT.Insert();

                    Clear(SalesLine2_LT);
                    SalesLine2_LT.Reset();
                    SalesLine2_LT.SetCurrentKey("Document Type", Type, "No.", "Shipment Date", "BET FN Size Run",
                                               "BET FN Colour", "Document No.", "Location Code", "BET FN Size", "Sell-to Customer No.");
                    SalesLine2_LT.CopyFilters(SalesLine_LT);
                    SalesLine2_LT.SetRange("Document No.", SalesLine_LT."Document No.");
                    SalesLine2_LT.SetRange("Outstanding Quantity");
                    if not SalesLine2_LT.IsEmpty() then begin
                        SalesLine2_LT.CalcSums("Outstanding Quantity", "Outstanding Amount", Quantity);
                        RelatedOrders_PT."Outstanding Quantity" := SalesLine2_LT."Outstanding Quantity";
                        RelatedOrders_PT."Outstanding Amount" := SalesLine2_LT."Outstanding Amount";
                        RelatedOrders_PT."Qty. shipped" := SalesLine2_LT.Quantity - SalesLine2_LT."Outstanding Quantity";
                        RelatedOrders_PT.Modify();
                    end;
                end else begin
                    if RelatedOrders_PT."First Delivery Date" > SalesLine_LT."Shipment Date" then
                        RelatedOrders_PT."First Delivery Date" := SalesLine_LT."Shipment Date";
                    // IF RelatedOrders_PT."Last Delivery Date" < SalesLine_LT."Shipment Date To" THEN
                    // RelatedOrders_PT."Last Delivery Date" := SalesLine_LT."Shipment Date To";
                    RelatedOrders_PT.Modify();
                end;
            until SalesLine_LT.Next() = 0;
            RelatedOrders_PT.Reset();

        end;
    end;

    [Scope('OnPrem')]
    procedure CreateNewSalesOrder(SearchTable_PT: Record "BET FN Customer Search")
    var
        Cust_LT: Record Customer;
        OrderType_LT: Record "BET FN Order Type";
        SalesHeader_LT: Record "Sales Header";
    begin
        Cust_LT.Get(SearchTable_PT."Customer No.");

        OrderType_LT.Reset();
        OrderType_LT.FilterGroup(2);
        OrderType_LT.SetRange(Type, OrderType_LT.Type::Sale);
        OrderType_LT.FilterGroup(0);
        if Page.RunModal(0, OrderType_LT) = Action::LookupOK then begin
            SalesHeader_LT.Init();
            SalesHeader_LT."Document Type" := SalesHeader_LT."Document Type"::Order;
            SalesHeader_LT."No." := '';
            SalesHeader_LT.Insert(true);
            SalesHeader_LT.Validate("BET FN Order Type Variable", OrderType_LT.Code);
            SalesHeader_LT.Validate("Sell-to Customer No.", SearchTable_PT."Customer No.");
            SalesHeader_LT.Modify();

            Commit();
            SalesHeader_LT.SetRecFilter();
            Page.RunModal(Page::"Sales Order", SalesHeader_LT);
        end;
    end;

    [Scope('OnPrem')]
    procedure DocumentSearch(var DocumentSearch_PT: Record "BET FN Document Search"; SearchArea_P: Option Sales,Purchases)
    var
        DocumentSearch_LT: Record "BET FN Document Search";
    begin
        DocumentSearch_LT.Reset();
        DocumentSearch_LT.CopyFilters(DocumentSearch_PT);
        DocumentSearch_LT."Starting Level" := DocumentSearch_PT."Starting Level";
        DocumentSearch_PT.Reset();
        DocumentSearch_PT.DeleteAll();
        DocumentSearch_PT.CopyFilters(DocumentSearch_LT);
        DocumentSearch_PT."Starting Level" := DocumentSearch_LT."Starting Level";

        Window_G.Open('#1##########' + ' ' + '@2@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@\' +
                      '#3##########' + ' ' + '#4##############################');
        Window_G.Update(1, DocumentLbl);
        Window_G.Update(3, StepLbl);

        case SearchArea_P of
            SearchArea_P::Sales:
                PreSearchSalesDocuments(DocumentSearch_PT);
            SearchArea_P::Purchases:
                PreSearchPurchDocuments(DocumentSearch_PT);
        end;
    end;

    local procedure PreSearchSalesDocuments(var DocumentSearch_PT: Record "BET FN Document Search")
    var
        SalesHeader_LT: Record "Sales Header";
        SalesHeaderArchive_LT: Record "Sales Header Archive";
        WhseShptHeader_LT: Record "Warehouse Shipment Header";
        PostedWhseShptHeader_LT: Record "Posted Whse. Shipment Header";
        SalesShptHeader_LT: Record "Sales Shipment Header";
        SalesInvoiceHeader_LT: Record "Sales Invoice Header";
        SalesCrMemoHeader_LT: Record "Sales Cr.Memo Header";
        ReturnReceiptHeader_LT: Record "Return Receipt Header";
        MaxCount_L: Integer;
        Found_L: Boolean;
    begin
        Indentation_G := 0;

        //Sales Orders...
        Found_L := false;
        if DocumentSearch_PT."Starting Level" in [DocumentSearch_PT."Starting Level"::" ", DocumentSearch_PT."Starting Level"::Order] then begin
            SalesHeader_LT.Reset();
            SalesHeader_LT.SetRange("Document Type", SalesHeader_LT."Document Type"::Order);
            if DocumentSearch_PT.GetFilter("Document No. Filter") <> '' then
                SalesHeader_LT.SetFilter("No.", GetFilterString(DocumentSearch_PT.GetFilter("Document No. Filter")));

            if DocumentSearch_PT.GetFilter("External Document No. Filter") <> '' then
                SalesHeader_LT.SetFilter("External Document No.", GetFilterString(DocumentSearch_PT.GetFilter("External Document No. Filter")));

            if DocumentSearch_PT.GetFilter("Document Date Filter") <> '' then
                SalesHeader_LT.SetFilter("Document Date", DocumentSearch_PT.GetFilter("Document Date Filter"));

            if DocumentSearch_PT.GetFilter("Customer No. Filter") <> '' then
                SalesHeader_LT.SetFilter("Sell-to Customer No.", GetFilterString(DocumentSearch_PT.GetFilter("Customer No. Filter")));

            if DocumentSearch_PT.GetFilter("Season Filter") <> '' then
                SalesHeader_LT.SetFilter("BET FN Order Season", GetFilterString(DocumentSearch_PT.GetFilter("Season Filter")));


            Window_G.Update(4, FilteringOrdersLbl);
            if SalesHeader_LT.FindSet() then begin
                Total_G := SalesHeader_LT.Count();
                Count_G := 0;
                repeat
                    if not DocumentSearch_PT.Get(SalesHeader_LT."No.", 0) then
                        if DetailSearchSalesOrders(DocumentSearch_PT, SalesHeader_LT) then begin
                            MaxCount_L += 1;
                            if not Found_L then
                                Found_L := true;
                        end;
                    Count_G += 1;
                    Window_G.Update(2, Round(Count_G / Total_G * 10000, 1));
                until (SalesHeader_LT.Next() = 0) or
                      ((MaxCount_L = MaxNoOfEntries_G) and (MaxNoOfEntries_G <> 0));
            end;

            if Found_L then begin
                Window_G.Close();
                exit;
            end;
            //...Sales Order

            if InclArchiv_G then begin
                //Archived Sales Orders...
                SalesHeaderArchive_LT.Reset();
                SalesHeaderArchive_LT.SetRange("Document Type", SalesHeader_LT."Document Type"::Order);
                SalesHeaderArchive_LT.SetRange("BET FN Last Archived Version", true);
                if DocumentSearch_PT.GetFilter("Document No. Filter") <> '' then
                    SalesHeaderArchive_LT.SetFilter("No.", GetFilterString(DocumentSearch_PT.GetFilter("Document No. Filter")));

                if DocumentSearch_PT.GetFilter("External Document No. Filter") <> '' then
                    SalesHeaderArchive_LT.SetFilter("External Document No.",
                                                    GetFilterString(DocumentSearch_PT.GetFilter("External Document No. Filter")));

                if DocumentSearch_PT.GetFilter("Document Date Filter") <> '' then
                    SalesHeaderArchive_LT.SetFilter("Document Date", DocumentSearch_PT.GetFilter("Document Date Filter"));

                if DocumentSearch_PT.GetFilter("Customer No. Filter") <> '' then
                    SalesHeaderArchive_LT.SetFilter("Sell-to Customer No.", GetFilterString(DocumentSearch_PT.GetFilter("Customer No. Filter")));

                if DocumentSearch_PT.GetFilter("Season Filter") <> '' then
                    SalesHeaderArchive_LT.SetFilter("BET FN Order Season", GetFilterString(DocumentSearch_PT.GetFilter("Season Filter")));


                Window_G.Update(4, FilteringArchivedOrdersLbl);
                if SalesHeaderArchive_LT.FindSet() then begin
                    Total_G := SalesHeaderArchive_LT.Count();
                    Count_G := 0;

                    repeat
                        if not DocumentSearch_PT.Get(SalesHeaderArchive_LT."No.", 0) then
                            if DetailSearchArchSalesOrders(DocumentSearch_PT, SalesHeaderArchive_LT) then begin
                                MaxCount_L += 1;
                                if not Found_L then
                                    Found_L := true;
                            end;
                        Count_G += 1;
                        Window_G.Update(2, Round(Count_G / Total_G * 10000, 1));
                    until (SalesHeaderArchive_LT.Next() = 0) or
                          ((MaxCount_L = MaxNoOfEntries_G) and (MaxNoOfEntries_G <> 0));
                end;

                if Found_L then begin
                    Window_G.Close();
                    exit;
                end;
            end;

            //...Arch. Sales Orders
        end;


        if DocumentSearch_PT."Starting Level" in [DocumentSearch_PT."Starting Level"::" ", DocumentSearch_PT."Starting Level"::Invoice] then begin
            //Sales Invoice...
            Found_L := false;
            SalesHeader_LT.Reset();
            SalesHeader_LT.SetRange("Document Type", SalesHeader_LT."Document Type"::Invoice);
            if DocumentSearch_PT.GetFilter("Document No. Filter") <> '' then
                SalesHeader_LT.SetFilter("No.", GetFilterString(DocumentSearch_PT.GetFilter("Document No. Filter")));


            if DocumentSearch_PT.GetFilter("External Document No. Filter") <> '' then
                SalesHeader_LT.SetFilter("External Document No.", GetFilterString(DocumentSearch_PT.GetFilter("External Document No. Filter")));

            if DocumentSearch_PT.GetFilter("Document Date Filter") <> '' then
                SalesHeader_LT.SetFilter("Document Date", DocumentSearch_PT.GetFilter("Document Date Filter"));

            if DocumentSearch_PT.GetFilter("Customer No. Filter") <> '' then
                SalesHeader_LT.SetFilter("Sell-to Customer No.", GetFilterString(DocumentSearch_PT.GetFilter("Customer No. Filter")));

            if DocumentSearch_PT.GetFilter("Season Filter") <> '' then
                SalesHeader_LT.SetFilter("BET FN Order Season", GetFilterString(DocumentSearch_PT.GetFilter("Season Filter")));


            Window_G.Update(4, FilteringInvoicesLbl);
            if SalesHeader_LT.FindSet() then begin
                Total_G := SalesHeader_LT.Count();
                Count_G := 0;

                repeat
                    if not DocumentSearch_PT.Get(SalesHeader_LT."No.", 0) then
                        if DetailSearchSalesInvoices(DocumentSearch_PT, SalesHeader_LT) then begin
                            MaxCount_L += 1;
                            if not Found_L then
                                Found_L := true;
                        end;
                    Count_G += 1;
                    Window_G.Update(2, Round(Count_G / Total_G * 10000, 1));
                until (SalesHeader_LT.Next() = 0) or
                      ((MaxCount_L = MaxNoOfEntries_G) and (MaxNoOfEntries_G <> 0));
            end;

            if Found_L then begin
                Window_G.Close();
                exit;
            end;
            //...Sales Invoice
        end;


        if DocumentSearch_PT."Starting Level" in [DocumentSearch_PT."Starting Level"::" ", DocumentSearch_PT."Starting Level"::"Posted Invoice"] then begin
            //Posted Sales Invoices...
            Found_L := false;
            SalesInvoiceHeader_LT.Reset();
            if DocumentSearch_PT.GetFilter("Document No. Filter") <> '' then
                SalesInvoiceHeader_LT.SetFilter("No.", GetFilterString(DocumentSearch_PT.GetFilter("Document No. Filter")));

            if DocumentSearch_PT.GetFilter("External Document No. Filter") <> '' then
                SalesInvoiceHeader_LT.SetFilter("External Document No.", GetFilterString(DocumentSearch_PT.GetFilter("External Document No. Filter")));

            if DocumentSearch_PT.GetFilter("Document Date Filter") <> '' then
                SalesInvoiceHeader_LT.SetFilter("Document Date", DocumentSearch_PT.GetFilter("Document Date Filter"));

            if DocumentSearch_PT.GetFilter("Customer No. Filter") <> '' then
                SalesInvoiceHeader_LT.SetFilter("Sell-to Customer No.", GetFilterString(DocumentSearch_PT.GetFilter("Customer No. Filter")));

            if DocumentSearch_PT.GetFilter("Season Filter") <> '' then
                SalesInvoiceHeader_LT.SetFilter("BET FN Order Season", GetFilterString(DocumentSearch_PT.GetFilter("Season Filter")));

            Window_G.Update(4, FilteringPostedInvoicesLbl);
            if SalesInvoiceHeader_LT.FindSet() then begin
                Total_G := SalesInvoiceHeader_LT.Count();
                Count_G := 0;

                repeat
                    if not DocumentSearch_PT.Get(SalesInvoiceHeader_LT."No.", 0) then
                        if DetailSearchPostedSInvoices(DocumentSearch_PT, SalesInvoiceHeader_LT) then begin
                            MaxCount_L += 1;
                            if not Found_L then
                                Found_L := true;
                        end;
                    Count_G += 1;
                    Window_G.Update(2, Round(Count_G / Total_G * 10000, 1));
                until (SalesInvoiceHeader_LT.Next() = 0) or
                      ((MaxCount_L = MaxNoOfEntries_G) and (MaxNoOfEntries_G <> 0));
            end;

            if Found_L then begin
                Window_G.Close();
                exit;
            end;
            //...Posted Sales Invoices
        end;

        if DocumentSearch_PT."Starting Level" in [DocumentSearch_PT."Starting Level"::" ", DocumentSearch_PT."Starting Level"::"Posted W. Shipment"] then begin
            Found_L := false;
            SalesShptHeader_LT.Reset();
            if DocumentSearch_PT.GetFilter("Document No. Filter") <> '' then
                SalesShptHeader_LT.SetFilter("No.", GetFilterString(DocumentSearch_PT.GetFilter("Document No. Filter")));

            if DocumentSearch_PT.GetFilter("External Document No. Filter") <> '' then
                SalesShptHeader_LT.SetFilter("External Document No.", GetFilterString(DocumentSearch_PT.GetFilter("External Document No. Filter")));

            if DocumentSearch_PT.GetFilter("Document Date Filter") <> '' then
                SalesShptHeader_LT.SetFilter("Shipment Date", DocumentSearch_PT.GetFilter("Document Date Filter"));

            if DocumentSearch_PT.GetFilter("Customer No. Filter") <> '' then
                SalesShptHeader_LT.SetFilter("Sell-to Customer No.", GetFilterString(DocumentSearch_PT.GetFilter("Customer No. Filter")));

            if DocumentSearch_PT.GetFilter("Season Filter") <> '' then
                SalesShptHeader_LT.SetFilter("BET FN Order Season", GetFilterString(DocumentSearch_PT.GetFilter("Season Filter")));

            Window_G.Update(4, FilteringSalesShipmentsLbl);
            if SalesShptHeader_LT.FindSet() then begin
                Total_G := SalesShptHeader_LT.Count();
                Count_G := 0;

                repeat
                    if not DocumentSearch_PT.Get(SalesShptHeader_LT."No.", 0) then
                        if DetailSearchSalesShpts(DocumentSearch_PT, SalesShptHeader_LT) then begin
                            MaxCount_L += 1;
                            if not Found_L then
                                Found_L := true;
                        end;
                    Count_G += 1;
                    Window_G.Update(2, Round(Count_G / Total_G * 10000, 1));
                until (SalesShptHeader_LT.Next() = 0) or
                      ((MaxCount_L = MaxNoOfEntries_G) and (MaxNoOfEntries_G <> 0));
            end;

            if Found_L then begin
                Window_G.Close();
                exit;
            end;

            //...Sales Shipments
        end;

        if DocumentSearch_PT."Starting Level" in [DocumentSearch_PT."Starting Level"::" ", DocumentSearch_PT."Starting Level"::"Whse. Shipment"] then begin
            //Warehouse Shipments...
            Found_L := false;
            WhseShptHeader_LT.Reset();
            if DocumentSearch_PT.GetFilter("Document No. Filter") <> '' then
                WhseShptHeader_LT.SetFilter("No.", GetFilterString(DocumentSearch_PT.GetFilter("Document No. Filter")));

            if DocumentSearch_PT.GetFilter("External Document No. Filter") <> '' then
                WhseShptHeader_LT.SetFilter("External Document No.", GetFilterString(DocumentSearch_PT.GetFilter("External Document No. Filter")));

            if DocumentSearch_PT.GetFilter("Document Date Filter") <> '' then
                WhseShptHeader_LT.SetFilter("Shipment Date", DocumentSearch_PT.GetFilter("Document Date Filter"));

            if DocumentSearch_PT.GetFilter("Customer No. Filter") <> '' then begin
                WhseShptHeader_LT.SetRange("BET FN Destination Type", WhseShptHeader_LT."BET FN Destination Type"::Customer);
                WhseShptHeader_LT.SetFilter("BET FN Destination No", GetFilterString(DocumentSearch_PT.GetFilter("Customer No. Filter")));
            end;

            Window_G.Update(4, FilteringWarehouseShipmentsLbl);
            if WhseShptHeader_LT.FindSet() then begin
                Total_G := WhseShptHeader_LT.Count();
                Count_G := 0;

                repeat
                    if not DocumentSearch_PT.Get(WhseShptHeader_LT."No.", 0) then
                        if DetailSearchWShpts(DocumentSearch_PT, WhseShptHeader_LT) then begin
                            MaxCount_L += 1;
                            if not Found_L then
                                Found_L := true;
                        end;
                    Count_G += 1;
                    Window_G.Update(2, Round(Count_G / Total_G * 10000, 1));
                until (WhseShptHeader_LT.Next() = 0) or
                      ((MaxCount_L = MaxNoOfEntries_G) and (MaxNoOfEntries_G <> 0));
            end;

            if Found_L then begin
                Window_G.Close();
                exit;
            end;
            //...Warehouse Shipments
        end;

        if DocumentSearch_PT."Starting Level" in [DocumentSearch_PT."Starting Level"::" ", DocumentSearch_PT."Starting Level"::"Posted W. Shipment"] then begin
            //Posted Warehouse Shipments...
            Found_L := false;
            PostedWhseShptHeader_LT.Reset();
            if DocumentSearch_PT.GetFilter("Document No. Filter") <> '' then
                PostedWhseShptHeader_LT.SetFilter("No.", GetFilterString(DocumentSearch_PT.GetFilter("Document No. Filter")));

            if DocumentSearch_PT.GetFilter("External Document No. Filter") <> '' then
                PostedWhseShptHeader_LT.SetFilter("External Document No.", GetFilterString(DocumentSearch_PT.GetFilter("External Document No. Filter")));

            if DocumentSearch_PT.GetFilter("Document Date Filter") <> '' then
                PostedWhseShptHeader_LT.SetFilter("Shipment Date", DocumentSearch_PT.GetFilter("Document Date Filter"));

            if DocumentSearch_PT.GetFilter("Customer No. Filter") <> '' then begin
                PostedWhseShptHeader_LT.SetRange("BET FN Destination Type", PostedWhseShptHeader_LT."BET FN Destination Type"::Customer);
                PostedWhseShptHeader_LT.SetFilter("BET FN Destination No", GetFilterString(DocumentSearch_PT.GetFilter("Customer No. Filter")));
            end;

            Window_G.Update(4, FilteringPostedWarehouseShipmentsLbl);
            if PostedWhseShptHeader_LT.FindSet() then begin
                Total_G := PostedWhseShptHeader_LT.Count();
                Count_G := 0;

                repeat
                    if not DocumentSearch_PT.Get(PostedWhseShptHeader_LT."No.", 0) then
                        if DetailSearchPostedWShpts(DocumentSearch_PT, PostedWhseShptHeader_LT) then begin
                            MaxCount_L += 1;
                            if not Found_L then
                                Found_L := true;
                        end;
                    Count_G += 1;
                    Window_G.Update(2, Round(Count_G / Total_G * 10000, 1));
                until (PostedWhseShptHeader_LT.Next() = 0) or
                      ((MaxCount_L = MaxNoOfEntries_G) and (MaxNoOfEntries_G <> 0));
            end;

            if Found_L then begin
                Window_G.Close();
                exit;
            end;
            //...Posted Warehouse Shipments
        end;

        if DocumentSearch_PT."Starting Level" in [DocumentSearch_PT."Starting Level"::" ", DocumentSearch_PT."Starting Level"::"Cr. Memo"] then begin
            //Sales Credit Memos...
            Found_L := false;
            SalesHeader_LT.Reset();
            SalesHeader_LT.SetRange("Document Type", SalesHeader_LT."Document Type"::"Credit Memo");
            if DocumentSearch_PT.GetFilter("Document No. Filter") <> '' then
                SalesHeader_LT.SetFilter("No.", GetFilterString(DocumentSearch_PT.GetFilter("Document No. Filter")));

            if DocumentSearch_PT.GetFilter("Document Date Filter") <> '' then
                SalesHeader_LT.SetFilter("Document Date", DocumentSearch_PT.GetFilter("Document Date Filter"));

            if DocumentSearch_PT.GetFilter("Customer No. Filter") <> '' then
                SalesHeader_LT.SetFilter("Sell-to Customer No.", GetFilterString(DocumentSearch_PT.GetFilter("Customer No. Filter")));

            if DocumentSearch_PT.GetFilter("Season Filter") <> '' then
                SalesHeader_LT.SetFilter("BET FN Order Season", GetFilterString(DocumentSearch_PT.GetFilter("Season Filter")));

            Window_G.Update(4, FilteringCreditMemosLbl);
            if SalesHeader_LT.FindSet() then begin
                Total_G := SalesHeader_LT.Count();
                Count_G := 0;

                repeat
                    if not DocumentSearch_PT.Get(SalesHeader_LT."No.", 0) then
                        if DetailSearchSalesCrMemos(DocumentSearch_PT, SalesHeader_LT) then begin
                            MaxCount_L += 1;
                            if not Found_L then
                                Found_L := true;
                        end;
                    Count_G += 1;
                    Window_G.Update(2, Round(Count_G / Total_G * 10000, 1));
                until (SalesHeader_LT.Next() = 0) or
                      ((MaxCount_L = MaxNoOfEntries_G) and (MaxNoOfEntries_G <> 0));
            end;

            if Found_L then begin
                Window_G.Close();
                exit;
            end;
            //...Sales Credit Memos
        end;

        if DocumentSearch_PT."Starting Level" in [DocumentSearch_PT."Starting Level"::" ", DocumentSearch_PT."Starting Level"::"Posted Cr. Memo"] then begin
            //Posted Sales Credit Memos...
            Found_L := false;
            SalesCrMemoHeader_LT.Reset();
            if DocumentSearch_PT.GetFilter("Document No. Filter") <> '' then
                SalesCrMemoHeader_LT.SetFilter("No.", GetFilterString(DocumentSearch_PT.GetFilter("Document No. Filter")));

            if DocumentSearch_PT.GetFilter("Document Date Filter") <> '' then
                SalesCrMemoHeader_LT.SetFilter("Document Date", DocumentSearch_PT.GetFilter("Document Date Filter"));

            if DocumentSearch_PT.GetFilter("Customer No. Filter") <> '' then
                SalesCrMemoHeader_LT.SetFilter("Sell-to Customer No.", GetFilterString(DocumentSearch_PT.GetFilter("Customer No. Filter")));

            if DocumentSearch_PT.GetFilter("Season Filter") <> '' then
                SalesCrMemoHeader_LT.SetFilter("BET FN Order Season", GetFilterString(DocumentSearch_PT.GetFilter("Season Filter")));

            Window_G.Update(4, FilteringPostedCreditMemosLbl);
            if SalesCrMemoHeader_LT.FindSet() then begin
                Total_G := SalesCrMemoHeader_LT.Count();
                Count_G := 0;

                repeat
                    if not DocumentSearch_PT.Get(SalesCrMemoHeader_LT."No.", 0) then
                        if DetailSearchPostedSalesCrMemos(DocumentSearch_PT, SalesCrMemoHeader_LT) then begin
                            MaxCount_L += 1;
                            if not Found_L then
                                Found_L := true;
                        end;
                    Count_G += 1;
                    Window_G.Update(2, Round(Count_G / Total_G * 10000, 1));
                until (SalesCrMemoHeader_LT.Next() = 0) or
                      ((MaxCount_L = MaxNoOfEntries_G) and (MaxNoOfEntries_G <> 0));
            end;

            if Found_L then begin
                Window_G.Close();
                exit;
            end;

            //...Posted Sales Credit Memos
        end;

        if DocumentSearch_PT."Starting Level" in [DocumentSearch_PT."Starting Level"::" ", DocumentSearch_PT."Starting Level"::"Return Order"] then begin
            //Sales Return Order...
            Found_L := false;
            SalesHeader_LT.Reset();
            SalesHeader_LT.SetRange("Document Type", SalesHeader_LT."Document Type"::"Return Order");
            if DocumentSearch_PT.GetFilter("Document No. Filter") <> '' then
                SalesHeader_LT.SetFilter("No.", GetFilterString(DocumentSearch_PT.GetFilter("Document No. Filter")));

            if DocumentSearch_PT.GetFilter("Document Date Filter") <> '' then
                SalesHeader_LT.SetFilter("Document Date", DocumentSearch_PT.GetFilter("Document Date Filter"));

            if DocumentSearch_PT.GetFilter("Customer No. Filter") <> '' then
                SalesHeader_LT.SetFilter("Sell-to Customer No.", GetFilterString(DocumentSearch_PT.GetFilter("Customer No. Filter")));

            if DocumentSearch_PT.GetFilter("Season Filter") <> '' then
                SalesHeader_LT.SetFilter("BET FN Order Season", GetFilterString(DocumentSearch_PT.GetFilter("Season Filter")));

            Window_G.Update(4, FilteringCreditMemosLbl);
            if SalesHeader_LT.FindSet() then begin
                Total_G := SalesHeader_LT.Count();
                Count_G := 0;

                repeat
                    if not DocumentSearch_PT.Get(SalesHeader_LT."No.", 0) then
                        if DetailSearchSalesReturnOrder(DocumentSearch_PT, SalesHeader_LT) then begin
                            MaxCount_L += 1;
                            if not Found_L then
                                Found_L := true;
                        end;
                    Count_G += 1;
                    Window_G.Update(2, Round(Count_G / Total_G * 10000, 1));
                until (SalesHeader_LT.Next() = 0) or
                      ((MaxCount_L = MaxNoOfEntries_G) and (MaxNoOfEntries_G <> 0));
            end;

            if Found_L then begin
                Window_G.Close();
                exit;
            end;
            //...Sales Return Order
        end;

        if DocumentSearch_PT."Starting Level" in [DocumentSearch_PT."Starting Level"::" ", DocumentSearch_PT."Starting Level"::"Posted Return Order"] then begin
            //Posted Sales Return Order...
            Found_L := false;
            ReturnReceiptHeader_LT.Reset();
            if DocumentSearch_PT.GetFilter("Document No. Filter") <> '' then
                ReturnReceiptHeader_LT.SetFilter("No.", GetFilterString(DocumentSearch_PT.GetFilter("Document No. Filter")));

            if DocumentSearch_PT.GetFilter("Document Date Filter") <> '' then
                ReturnReceiptHeader_LT.SetFilter("Document Date", DocumentSearch_PT.GetFilter("Document Date Filter"));

            if DocumentSearch_PT.GetFilter("Customer No. Filter") <> '' then
                ReturnReceiptHeader_LT.SetFilter("Sell-to Customer No.", GetFilterString(DocumentSearch_PT.GetFilter("Customer No. Filter")));

            if DocumentSearch_PT.GetFilter("Season Filter") <> '' then
                ReturnReceiptHeader_LT.SetFilter("BET FN Order Season", GetFilterString(DocumentSearch_PT.GetFilter("Season Filter")));

            Window_G.Update(4, FilteringPostedCreditMemosLbl);
            if ReturnReceiptHeader_LT.FindSet() then begin
                Total_G := ReturnReceiptHeader_LT.Count();
                Count_G := 0;

                repeat
                    if not DocumentSearch_PT.Get(ReturnReceiptHeader_LT."No.", 0) then
                        if DetailSearchPostedSalesReturnOrder(DocumentSearch_PT, ReturnReceiptHeader_LT) then begin
                            MaxCount_L += 1;
                            if not Found_L then
                                Found_L := true;
                        end;
                    Count_G += 1;
                    Window_G.Update(2, Round(Count_G / Total_G * 10000, 1));
                until (ReturnReceiptHeader_LT.Next() = 0) or
                      ((MaxCount_L = MaxNoOfEntries_G) and (MaxNoOfEntries_G <> 0));
            end;

            if Found_L then begin
                Window_G.Close();
                exit;
            end;

            //...Posted Sales Return ORder
        end;


        Window_G.Close();
    end;

    local procedure DetailSearchSalesOrders(var DocumentSearch_PT: Record "BET FN Document Search"; SalesHeader_PT: Record "Sales Header"): Boolean
    var
        SalesLine_LT: Record "Sales Line";
        Copy_L: Boolean;
        OrderLbl: Label 'Order %1', Comment = '%1';
    begin
        Copy_L := true;

        //Detaillierte Ausschlusskriterien:
        if Copy_L then begin
            SalesLine_LT.Reset();
            SalesLine_LT.SetRange("Document Type", SalesHeader_PT."Document Type");
            SalesLine_LT.SetFilter("Document No.", SalesHeader_PT."No.");
            if DocumentSearch_PT.GetFilter("Location Filter") <> '' then
                SalesLine_LT.SetFilter("Location Code", GetFilterString(DocumentSearch_PT.GetFilter("Location Filter")));

            if DocumentSearch_PT.GetFilter("Item No. Filter") <> '' then begin
                SalesLine_LT.SetRange(Type, SalesLine_LT.Type::Item);
                SalesLine_LT.SetFilter("No.", GetFilterString(DocumentSearch_PT.GetFilter("Item No. Filter")));
            end;

            Copy_L := not SalesLine_LT.IsEmpty();
        end;

        Window_G.Update(4, GettingOrdersLbl);

        if Copy_L then begin

            InsertDocumentSearch(SalesHeader_PT."No.",
                                 DocumentSearch_PT."Document Type"::"Sales Order",
                                 0,
                                 Indentation_G,
                                 Database::"Sales Header",
                                 SalesHeader_PT."Document Type".AsInteger(),
                                 SalesHeader_PT."No.",
                                 CopyStr(StrSubstNo(OrderLbl, SalesHeader_PT."No."), 1, 80),
                                 SalesHeader_PT."No.",
                                 DocumentSearch_PT."Destination Type"::Customer,
                                 SalesHeader_PT."Sell-to Customer No.",
                                 SalesHeader_PT."Sell-to Customer Name",
                                 true,
                                 0,
                                 0D,
                                 DocumentSearch_PT
                                 );

            GetAssignedSalesDocuments(SalesHeader_PT,
                                      DocumentSearch_PT."Entry No.",
                                      DocumentSearch_PT,
                                      DocumentSearch_PT."Document No.",
                                      Indentation_G);
        end;

        exit(Copy_L);
    end;

    local procedure DetailSearchArchSalesOrders(var DocumentSearch_PT: Record "BET FN Document Search"; SalesHeaderArchive_PT: Record "Sales Header Archive"): Boolean
    var
        TempSalesHeader_LTT: Record "Sales Header" temporary;
        SalesLine_LT: Record "Sales Line Archive";
        Copy_L: Boolean;
        ArchivedOrderLbl: Label 'Arch. order %1', Comment = '%1';
    begin
        Copy_L := true;

        //Detaillierte Ausschlusskriterien:
        if Copy_L then begin
            SalesLine_LT.Reset();
            SalesLine_LT.SetRange("Document Type", SalesHeaderArchive_PT."Document Type");
            SalesLine_LT.SetFilter("Document No.", SalesHeaderArchive_PT."No.");
            SalesLine_LT.SetRange("BET FN Last Archived Version", true);
            if DocumentSearch_PT.GetFilter("Location Filter") <> '' then
                SalesLine_LT.SetFilter("Location Code", GetFilterString(DocumentSearch_PT.GetFilter("Location Filter")));
            if DocumentSearch_PT.GetFilter("Item No. Filter") <> '' then begin
                SalesLine_LT.SetRange(Type, SalesLine_LT.Type::Item);
                SalesLine_LT.SetFilter("No.", GetFilterString(DocumentSearch_PT.GetFilter("Item No. Filter")));
            end;
            Copy_L := not SalesLine_LT.IsEmpty();
        end;

        Window_G.Update(4, GettingArchivedOrdersLbl);

        if Copy_L then begin

            InsertDocumentSearch(SalesHeaderArchive_PT."No.",
                                 DocumentSearch_PT."Document Type"::"Sales Order",
                                 0,
                                 Indentation_G,
                                 Database::"Sales Header",
                                 SalesHeaderArchive_PT."Document Type".AsInteger(),
                                 SalesHeaderArchive_PT."No.",
                                 CopyStr(StrSubstNo(ArchivedOrderLbl, SalesHeaderArchive_PT."No."), 1, 80),
                                 SalesHeaderArchive_PT."No.",
                                 DocumentSearch_PT."Destination Type"::Customer,
                                 SalesHeaderArchive_PT."Sell-to Customer No.",
                                 SalesHeaderArchive_PT."Sell-to Customer Name",
                                 true,
                                 0,
                                 0D,
                                 DocumentSearch_PT
                                 );

            TempSalesHeader_LTT.Init();
            TempSalesHeader_LTT.TransferFields(SalesHeaderArchive_PT);
            GetAssignedSalesDocuments(TempSalesHeader_LTT,
                                      DocumentSearch_PT."Entry No.",
                                      DocumentSearch_PT,
                                      DocumentSearch_PT."Document No.",
                                      Indentation_G);
        end;

        exit(Copy_L);
    end;

    local procedure DetailSearchSalesInvoices(var DocumentSearch_PT: Record "BET FN Document Search"; SalesHeader_PT: Record "Sales Header"): Boolean
    var
        SalesLine_LT: Record "Sales Line";
        TempSalesHeader_LTT: Record "Sales Header" temporary;
        RootDocNo_L: Code[20];
        Copy_L: Boolean;
        InvoiceLbl: Label 'Invoice %1', Comment = '%1';
    begin
        Copy_L := true;

        //Detaillierte Ausschlusskriterien:
        if Copy_L then begin
            SalesLine_LT.Reset();
            SalesLine_LT.SetRange("Document Type", SalesHeader_PT."Document Type");
            SalesLine_LT.SetFilter("Document No.", SalesHeader_PT."No.");
            if DocumentSearch_PT.GetFilter("Location Filter") <> '' then
                SalesLine_LT.SetFilter("Location Code", GetFilterString(DocumentSearch_PT.GetFilter("Location Filter")));

            if DocumentSearch_PT.GetFilter("Item No. Filter") <> '' then begin
                SalesLine_LT.SetRange(Type, SalesLine_LT.Type::Item);
                SalesLine_LT.SetFilter("No.", GetFilterString(DocumentSearch_PT.GetFilter("Item No. Filter")));
            end;
            Copy_L := not SalesLine_LT.IsEmpty();
        end;

        Window_G.Update(4, GettingInvoicesLbl);

        if Copy_L then begin

            InsertDocumentSearch(SalesHeader_PT."No.",
                                 DocumentSearch_PT."Document Type"::Invoice,
                                 0,
                                 Indentation_G,
                                 Database::"Sales Header",
                                 SalesHeader_PT."Document Type".AsInteger(),
                                 SalesHeader_PT."No.",
                                 CopyStr(StrSubstNo(InvoiceLbl, SalesHeader_PT."No."), 1, 80),
                                 SalesHeader_PT."No.",
                                 DocumentSearch_PT."Destination Type"::Customer,
                                 SalesHeader_PT."Sell-to Customer No.",
                                 SalesHeader_PT."Sell-to Customer Name",
                                 true,
                                 0,
                                 0D,
                                 DocumentSearch_PT
                                 );

            RootDocNo_L := DocumentSearch_PT."Document No.";

            if GetSalesHeader(DocumentSearch_PT, TempSalesHeader_LTT, RootDocNo_L) then
                if TempSalesHeader_LTT.Find('-') then
                    repeat
                        InsertSalesHeader(DocumentSearch_PT, TempSalesHeader_LTT, RootDocNo_L, false);
                        GetAssignedSalesDocuments(TempSalesHeader_LTT,
                                                  DocumentSearch_PT."Entry No.",
                                                  DocumentSearch_PT,
                                                  RootDocNo_L,
                                                  DocumentSearch_PT.Indentation)
                    until TempSalesHeader_LTT.Next() = 0
                else
                    if GetSalesHeaderArchive(DocumentSearch_PT, TempSalesHeader_LTT, RootDocNo_L) then
                        if TempSalesHeader_LTT.Find('-') then
                            repeat
                                InsertSalesHeader(DocumentSearch_PT, TempSalesHeader_LTT, RootDocNo_L, true);
                                GetAssignedSalesDocuments(TempSalesHeader_LTT,
                                                          DocumentSearch_PT."Entry No.",
                                                          DocumentSearch_PT,
                                                          RootDocNo_L,
                                                          DocumentSearch_PT.Indentation);
                            until TempSalesHeader_LTT.Next() = 0;
        end;

        exit(Copy_L);
    end;

    local procedure DetailSearchPostedSInvoices(var DocumentSearch_PT: Record "BET FN Document Search"; SalesInvoiceHeader_PT: Record "Sales Invoice Header"): Boolean
    var
        SalesInvoiceLine_LT: Record "Sales Invoice Line";
        TempSalesHeader_LTT: Record "Sales Header" temporary;
        RootDocNo_L: Code[20];
        Copy_L: Boolean;
        PostedInvoiceLbl: Label 'Posted invoice %1', Comment = '%1';
    begin
        Copy_L := true;
        //Detaillierte Ausschlusskriterien:
        if Copy_L then begin
            SalesInvoiceLine_LT.Reset();
            SalesInvoiceLine_LT.SetFilter("Document No.", SalesInvoiceHeader_PT."No.");
            if DocumentSearch_PT.GetFilter("Location Filter") <> '' then
                SalesInvoiceLine_LT.SetFilter("Location Code", GetFilterString(DocumentSearch_PT.GetFilter("Location Filter")));

            if DocumentSearch_PT.GetFilter("Item No. Filter") <> '' then begin
                SalesInvoiceLine_LT.SetRange(Type, SalesInvoiceLine_LT.Type::Item);
                SalesInvoiceLine_LT.SetFilter("No.", GetFilterString(DocumentSearch_PT.GetFilter("Item No. Filter")));
            end;
            Copy_L := not SalesInvoiceLine_LT.IsEmpty();
        end;

        Window_G.Update(4, GettingPostedInvoicesLbl);

        if Copy_L then begin

            InsertDocumentSearch(SalesInvoiceHeader_PT."No.",
                                 DocumentSearch_PT."Document Type"::"Posted Invoice",
                                 0,
                                 Indentation_G,
                                 Database::"Sales Invoice Header",
                                 0,
                                 SalesInvoiceHeader_PT."No.",
                                 CopyStr(StrSubstNo(PostedInvoiceLbl, SalesInvoiceHeader_PT."No."), 1, 80),
                                 SalesInvoiceHeader_PT."Order No.",
                                 DocumentSearch_PT."Destination Type"::Customer,
                                 SalesInvoiceHeader_PT."Sell-to Customer No.",
                                 SalesInvoiceHeader_PT."Sell-to Customer Name",
                                 true,
                                 0,
                                 SalesInvoiceHeader_PT."Posting Date",
                                 DocumentSearch_PT
                                 );

            RootDocNo_L := DocumentSearch_PT."Document No.";

            if GetSalesHeader(DocumentSearch_PT, TempSalesHeader_LTT, RootDocNo_L) then begin
                if TempSalesHeader_LTT.Find('-') then
                    repeat
                        InsertSalesHeader(DocumentSearch_PT, TempSalesHeader_LTT, RootDocNo_L, false);
                        GetAssignedSalesDocuments(TempSalesHeader_LTT,
                                                  DocumentSearch_PT."Entry No.",
                                                  DocumentSearch_PT,
                                                  RootDocNo_L,
                                                  DocumentSearch_PT.Indentation)
                    until TempSalesHeader_LTT.Next() = 0;
            end else
                if GetSalesHeaderArchive(DocumentSearch_PT, TempSalesHeader_LTT, RootDocNo_L) then
                    if TempSalesHeader_LTT.Find('-') then
                        repeat
                            InsertSalesHeader(DocumentSearch_PT, TempSalesHeader_LTT, RootDocNo_L, true);
                            GetAssignedSalesDocuments(TempSalesHeader_LTT,
                                                      DocumentSearch_PT."Entry No.",
                                                      DocumentSearch_PT,
                                                      RootDocNo_L,
                                                      DocumentSearch_PT.Indentation);
                        until TempSalesHeader_LTT.Next() = 0;
        end;

        exit(Copy_L);
    end;

    local procedure DetailSearchSalesShpts(var DocumentSearch_PT: Record "BET FN Document Search"; SalesShipmentHeader_PT: Record "Sales Shipment Header"): Boolean
    var
        SalesShipmentLine_LT: Record "Sales Shipment Line";
        TempSalesHeader_LTT: Record "Sales Header" temporary;
        RootDocNo_L: Code[20];
        Copy_L: Boolean;
        ShipmentLbl: Label 'Shipment %1', Comment = '%1';
    begin
        Copy_L := true;

        //Detaillierte Ausschlusskriterien:
        if Copy_L then begin
            SalesShipmentLine_LT.Reset();
            SalesShipmentLine_LT.SetFilter("Document No.", SalesShipmentHeader_PT."No.");
            if DocumentSearch_PT.GetFilter("Location Filter") <> '' then
                SalesShipmentLine_LT.SetFilter("Location Code", GetFilterString(DocumentSearch_PT.GetFilter("Location Filter")));

            if DocumentSearch_PT.GetFilter("Item No. Filter") <> '' then begin
                SalesShipmentLine_LT.SetRange(Type, SalesShipmentLine_LT.Type::Item);
                SalesShipmentLine_LT.SetFilter("No.", GetFilterString(DocumentSearch_PT.GetFilter("Item No. Filter")));
            end;
            Copy_L := not SalesShipmentLine_LT.IsEmpty();
        end;

        Window_G.Update(4, GettingSalesShipmentsLbl);

        if Copy_L then begin

            InsertDocumentSearch(SalesShipmentHeader_PT."No.",
                                 DocumentSearch_PT."Document Type"::"Sales Shipment",
                                 0,
                                 Indentation_G,
                                 Database::"Sales Shipment Header",
                                 0,
                                 SalesShipmentHeader_PT."No.",
                                 CopyStr(StrSubstNo(ShipmentLbl, SalesShipmentHeader_PT."No."), 1, 80),
                                 SalesShipmentHeader_PT."Order No.",
                                 DocumentSearch_PT."Destination Type"::Customer,
                                 SalesShipmentHeader_PT."Sell-to Customer No.",
                                 SalesShipmentHeader_PT."Sell-to Customer Name",
                                 true,
                                 0,
                                 SalesShipmentHeader_PT."Posting Date",
                                 DocumentSearch_PT
                                 );

            RootDocNo_L := DocumentSearch_PT."Document No.";

            if GetSalesHeader(DocumentSearch_PT, TempSalesHeader_LTT, RootDocNo_L) then
                if TempSalesHeader_LTT.Find('-') then
                    repeat
                        InsertSalesHeader(DocumentSearch_PT, TempSalesHeader_LTT, RootDocNo_L, false);
                        GetAssignedSalesDocuments(TempSalesHeader_LTT,
                                                  DocumentSearch_PT."Entry No.",
                                                  DocumentSearch_PT,
                                                  RootDocNo_L,
                                                  DocumentSearch_PT.Indentation)
                    until TempSalesHeader_LTT.Next() = 0
                else
                    if GetSalesHeaderArchive(DocumentSearch_PT, TempSalesHeader_LTT, RootDocNo_L) then
                        if TempSalesHeader_LTT.Find('-') then
                            repeat
                                InsertSalesHeader(DocumentSearch_PT, TempSalesHeader_LTT, RootDocNo_L, true);
                                GetAssignedSalesDocuments(TempSalesHeader_LTT,
                                                          DocumentSearch_PT."Entry No.",
                                                          DocumentSearch_PT,
                                                          RootDocNo_L,
                                                          DocumentSearch_PT.Indentation);
                            until TempSalesHeader_LTT.Next() = 0;
        end;

        exit(Copy_L);
    end;

    local procedure DetailSearchWShpts(var DocumentSearch_PT: Record "BET FN Document Search"; WhseShptHeader_PT: Record "Warehouse Shipment Header"): Boolean
    var
        WhseShptLine_LT: Record "Warehouse Shipment Line";
        TempSalesHeader_LTT: Record "Sales Header" temporary;
        Customer_LT: Record Customer;
        RootDocNo_L: Code[20];
        Copy_L: Boolean;
        Name_L: Text;
        WhseShipmentLbl: Label 'Warenausgang %1', Comment = '%1';
    begin
        Copy_L := true;

        //Detaillierte Ausschlusskriterien:
        if Copy_L then begin
            WhseShptLine_LT.Reset();
            WhseShptLine_LT.SetFilter("No.", WhseShptHeader_PT."No.");
            if DocumentSearch_PT.GetFilter("Location Filter") <> '' then
                WhseShptLine_LT.SetFilter("Location Code", GetFilterString(DocumentSearch_PT.GetFilter("Location Filter")));

            if DocumentSearch_PT.GetFilter("Item No. Filter") <> '' then
                WhseShptLine_LT.SetFilter("Item No.", GetFilterString(DocumentSearch_PT.GetFilter("Item No. Filter")));

            Copy_L := not WhseShptLine_LT.IsEmpty();
        end;

        Window_G.Update(4, GettingWarehouseShipmentsLbl);

        if Copy_L then begin

            Clear(Name_L);
            if Customer_LT.Get(WhseShptHeader_PT."BET FN Destination No") then
                Name_L := Customer_LT.Name;

            InsertDocumentSearch(WhseShptHeader_PT."No.",
                                 DocumentSearch_PT."Document Type"::"Whse. Shipment",
                                 0,
                                 Indentation_G,
                                 Database::"Warehouse Shipment Header",
                                 0,
                                 WhseShptHeader_PT."No.",
                                 CopyStr(StrSubstNo(WhseShipmentLbl, WhseShptHeader_PT."No."), 1, 80),
                                 '',
                                 DocumentSearch_PT."Destination Type"::Customer,
                                 WhseShptHeader_PT."BET FN Destination No",
                                 Name_L,
                                 true,
                                 0,
                                 0D,
                                 DocumentSearch_PT
                                 );

            RootDocNo_L := DocumentSearch_PT."Document No.";

            if GetSalesHeader(DocumentSearch_PT, TempSalesHeader_LTT, RootDocNo_L) then
                if TempSalesHeader_LTT.Find('-') then
                    repeat
                        InsertSalesHeader(DocumentSearch_PT, TempSalesHeader_LTT, RootDocNo_L, false);
                        GetAssignedSalesDocuments(TempSalesHeader_LTT,
                                                  DocumentSearch_PT."Entry No.",
                                                  DocumentSearch_PT,
                                                  RootDocNo_L,
                                                  DocumentSearch_PT.Indentation)
                    until TempSalesHeader_LTT.Next() = 0
                else
                    if GetSalesHeaderArchive(DocumentSearch_PT, TempSalesHeader_LTT, RootDocNo_L) then
                        if TempSalesHeader_LTT.Find('-') then
                            repeat
                                InsertSalesHeader(DocumentSearch_PT, TempSalesHeader_LTT, RootDocNo_L, true);
                                GetAssignedSalesDocuments(TempSalesHeader_LTT,
                                                          DocumentSearch_PT."Entry No.",
                                                          DocumentSearch_PT,
                                                          RootDocNo_L,
                                                          DocumentSearch_PT.Indentation);
                            until TempSalesHeader_LTT.Next() = 0;
        end;

        exit(Copy_L);
    end;

    local procedure DetailSearchPostedWShpts(var DocumentSearch_PT: Record "BET FN Document Search"; PostedWhseShipmentHeader_PT: Record "Posted Whse. Shipment Header"): Boolean
    var
        WhseShptLine_LT: Record "Posted Whse. Shipment Line";
        TempSalesHeader_LTT: Record "Sales Header" temporary;
        Customer_LT: Record Customer;
        RootDocNo_L: Code[20];
        Copy_L: Boolean;
        Name_L: Text;
        PostedWhseShipmentLbl: Label 'Geb. Warenausgang %1', Comment = '%1';
    begin
        Copy_L := true;

        //Detaillierte Ausschlusskriterien:
        if Copy_L then begin
            WhseShptLine_LT.Reset();
            WhseShptLine_LT.SetFilter("No.", PostedWhseShipmentHeader_PT."No.");
            if DocumentSearch_PT.GetFilter("Location Filter") <> '' then
                WhseShptLine_LT.SetFilter("Location Code", GetFilterString(DocumentSearch_PT.GetFilter("Location Filter")));

            if DocumentSearch_PT.GetFilter("Item No. Filter") <> '' then
                WhseShptLine_LT.SetFilter("Item No.", GetFilterString(DocumentSearch_PT.GetFilter("Item No. Filter")));

            Copy_L := not WhseShptLine_LT.IsEmpty();
        end;

        Window_G.Update(4, GettingPostedWarehouseShipmentsLbl);

        if Copy_L then begin

            Clear(Name_L);
            if Customer_LT.Get(PostedWhseShipmentHeader_PT."BET FN Destination No") then
                Name_L := Customer_LT.Name;

            InsertDocumentSearch(PostedWhseShipmentHeader_PT."No.",
                                 DocumentSearch_PT."Document Type"::"Posted Whse. Shipment",
                                 0,
                                 Indentation_G,
                                 Database::"Posted Whse. Shipment Header",
                                 0,
                                 PostedWhseShipmentHeader_PT."No.",
                                 CopyStr(StrSubstNo(PostedWhseShipmentLbl, PostedWhseShipmentHeader_PT."No."), 1, 80),
                                 '',
                                 DocumentSearch_PT."Destination Type"::Customer,
                                 PostedWhseShipmentHeader_PT."BET FN Destination No",
                                 Name_L,
                                 true,
                                 0,
                                 PostedWhseShipmentHeader_PT."Posting Date",
                                 DocumentSearch_PT
                                 );

            RootDocNo_L := DocumentSearch_PT."Document No.";

            if GetSalesHeader(DocumentSearch_PT, TempSalesHeader_LTT, RootDocNo_L) then
                if TempSalesHeader_LTT.Find('-') then
                    repeat
                        InsertSalesHeader(DocumentSearch_PT, TempSalesHeader_LTT, RootDocNo_L, false);
                        GetAssignedSalesDocuments(TempSalesHeader_LTT,
                                                  DocumentSearch_PT."Entry No.",
                                                  DocumentSearch_PT,
                                                  RootDocNo_L,
                                                  DocumentSearch_PT.Indentation)
                    until TempSalesHeader_LTT.Next() = 0
                else
                    if GetSalesHeaderArchive(DocumentSearch_PT, TempSalesHeader_LTT, RootDocNo_L) then
                        if TempSalesHeader_LTT.Find('-') then
                            repeat
                                InsertSalesHeader(DocumentSearch_PT, TempSalesHeader_LTT, RootDocNo_L, true);
                                GetAssignedSalesDocuments(TempSalesHeader_LTT,
                                                          DocumentSearch_PT."Entry No.",
                                                          DocumentSearch_PT,
                                                          RootDocNo_L,
                                                          DocumentSearch_PT.Indentation);
                            until TempSalesHeader_LTT.Next() = 0;
        end;

        exit(Copy_L);
    end;

    local procedure DetailSearchSalesCrMemos(var DocumentSearch_PT: Record "BET FN Document Search"; SalesHeader_PT: Record "Sales Header"): Boolean
    var
        SalesLine_LT: Record "Sales Line";
        TempSalesHeader_LTT: Record "Sales Header" temporary;
        Copy_L: Boolean;
        RootDocNo_L: Code[20];
        CreditMemoLbl: Label 'Gutschrift %1', Comment = '%1';
    begin
        Copy_L := true;

        //Detaillierte Ausschlusskriterien:
        if Copy_L then begin
            SalesLine_LT.Reset();
            SalesLine_LT.SetRange("Document Type", SalesHeader_PT."Document Type");
            SalesLine_LT.SetFilter("Document No.", SalesHeader_PT."No.");
            if DocumentSearch_PT.GetFilter("Location Filter") <> '' then
                SalesLine_LT.SetFilter("Location Code", GetFilterString(DocumentSearch_PT.GetFilter("Location Filter")));

            if DocumentSearch_PT.GetFilter("Item No. Filter") <> '' then begin
                SalesLine_LT.SetRange(Type, SalesLine_LT.Type::Item);
                SalesLine_LT.SetFilter("No.", GetFilterString(DocumentSearch_PT.GetFilter("Item No. Filter")));
            end;
            Copy_L := not SalesLine_LT.IsEmpty();
        end;

        Window_G.Update(4, GettingOrdersLbl);

        if Copy_L then begin
            InsertDocumentSearch(SalesHeader_PT."No.",
                                 DocumentSearch_PT."Document Type"::"Cr. Memo",
                                 0,
                                 Indentation_G,
                                 Database::"Sales Header",
                                 SalesHeader_PT."Document Type".AsInteger(),
                                 SalesHeader_PT."No.",
                                 CopyStr(StrSubstNo(CreditMemoLbl, SalesHeader_PT."No."), 1, 80),
                                 '',
                                 DocumentSearch_PT."Destination Type"::Customer,
                                 SalesHeader_PT."Sell-to Customer No.",
                                 SalesHeader_PT."Sell-to Customer Name",
                                 true,
                                 0,
                                 0D,
                                 DocumentSearch_PT
                                 );

            RootDocNo_L := DocumentSearch_PT."Document No.";

            if GetSalesHeader(DocumentSearch_PT, TempSalesHeader_LTT, RootDocNo_L) then
                if TempSalesHeader_LTT.Find('-') then
                    repeat
                        InsertSalesHeader(DocumentSearch_PT, TempSalesHeader_LTT, RootDocNo_L, false);
                        GetAssignedSalesDocuments(TempSalesHeader_LTT,
                                                  DocumentSearch_PT."Entry No.",
                                                  DocumentSearch_PT,
                                                  RootDocNo_L,
                                                  DocumentSearch_PT.Indentation)
                    until TempSalesHeader_LTT.Next() = 0
                else
                    if GetSalesHeaderArchive(DocumentSearch_PT, TempSalesHeader_LTT, RootDocNo_L) then
                        if TempSalesHeader_LTT.Find('-') then
                            repeat
                                InsertSalesHeader(DocumentSearch_PT, TempSalesHeader_LTT, RootDocNo_L, true);
                                GetAssignedSalesDocuments(TempSalesHeader_LTT,
                                                          DocumentSearch_PT."Entry No.",
                                                          DocumentSearch_PT,
                                                          RootDocNo_L,
                                                          DocumentSearch_PT.Indentation);
                            until TempSalesHeader_LTT.Next() = 0;
        end;


        exit(Copy_L);
    end;

    local procedure DetailSearchPostedSalesCrMemos(var DocumentSearch_PT: Record "BET FN Document Search"; SalesCrMemoHeader_PT: Record "Sales Cr.Memo Header"): Boolean
    var
        SalesCrMemoLine_LT: Record "Sales Cr.Memo Line";
        TempSalesHeader_LTT: Record "Sales Header" temporary;
        Copy_L: Boolean;
        RootDocNo_L: Code[20];
        PostedSalesCreditMemoLbl: Label 'Geb. Gutschrift %1', Comment = '%1';
    begin
        Copy_L := true;

        //Detaillierte Ausschlusskriterien:
        if Copy_L then begin
            SalesCrMemoLine_LT.Reset();
            SalesCrMemoLine_LT.SetFilter("Document No.", SalesCrMemoHeader_PT."No.");
            if DocumentSearch_PT.GetFilter("Location Filter") <> '' then
                SalesCrMemoLine_LT.SetFilter("Location Code", GetFilterString(DocumentSearch_PT.GetFilter("Location Filter")));

            if DocumentSearch_PT.GetFilter("Item No. Filter") <> '' then begin
                SalesCrMemoLine_LT.SetRange(Type, SalesCrMemoLine_LT.Type::Item);
                SalesCrMemoLine_LT.SetFilter("No.", GetFilterString(DocumentSearch_PT.GetFilter("Item No. Filter")));
            end;
            Copy_L := not SalesCrMemoLine_LT.IsEmpty();
        end;

        Window_G.Update(4, GettingPostedCreditMemosLbl);

        if Copy_L then begin

            InsertDocumentSearch(SalesCrMemoHeader_PT."No.",
                                 DocumentSearch_PT."Document Type"::"Posted Cr. Memo",
                                 0,
                                 Indentation_G,
                                 Database::"Sales Cr.Memo Header",
                                 0,
                                 SalesCrMemoHeader_PT."No.",
                                 CopyStr(StrSubstNo(PostedSalesCreditMemoLbl, SalesCrMemoHeader_PT."No."), 1, 80),
                                 '',
                                 DocumentSearch_PT."Destination Type"::Customer,
                                 SalesCrMemoHeader_PT."Sell-to Customer No.",
                                 SalesCrMemoHeader_PT."Sell-to Customer Name",
                                 true,
                                 0,
                                 SalesCrMemoHeader_PT."Posting Date",
                                 DocumentSearch_PT
                                 );

            RootDocNo_L := DocumentSearch_PT."Document No.";

            if GetSalesHeader(DocumentSearch_PT, TempSalesHeader_LTT, RootDocNo_L) then
                if TempSalesHeader_LTT.Find('-') then
                    repeat
                        InsertSalesHeader(DocumentSearch_PT, TempSalesHeader_LTT, RootDocNo_L, false);
                        GetAssignedSalesDocuments(TempSalesHeader_LTT,
                                                  DocumentSearch_PT."Entry No.",
                                                  DocumentSearch_PT,
                                                  RootDocNo_L,
                                                  DocumentSearch_PT.Indentation)
                    until TempSalesHeader_LTT.Next() = 0
                else
                    if GetSalesHeaderArchive(DocumentSearch_PT, TempSalesHeader_LTT, RootDocNo_L) then
                        if TempSalesHeader_LTT.Find('-') then
                            repeat
                                InsertSalesHeader(DocumentSearch_PT, TempSalesHeader_LTT, RootDocNo_L, true);
                                GetAssignedSalesDocuments(TempSalesHeader_LTT,
                                                          DocumentSearch_PT."Entry No.",
                                                          DocumentSearch_PT,
                                                          RootDocNo_L,
                                                          DocumentSearch_PT.Indentation);
                            until TempSalesHeader_LTT.Next() = 0;
        end;

        exit(Copy_L);
    end;

    local procedure DetailSearchSalesReturnOrder(var DocumentSearch_PT: Record "BET FN Document Search"; SalesHeader_PT: Record "Sales Header"): Boolean
    var
        SalesLine_LT: Record "Sales Line";
        TempSalesHeader_LTT: Record "Sales Header" temporary;
        Copy_L: Boolean;
        RootDocNo_L: Code[20];
        SalesReturnOrderLbl: Label 'Reklamation %1', Comment = '%1';
    begin
        Copy_L := true;

        //Detaillierte Ausschlusskriterien:
        if Copy_L then begin
            SalesLine_LT.Reset();
            SalesLine_LT.SetRange("Document Type", SalesHeader_PT."Document Type");
            SalesLine_LT.SetFilter("Document No.", SalesHeader_PT."No.");
            if DocumentSearch_PT.GetFilter("Location Filter") <> '' then
                SalesLine_LT.SetFilter("Location Code", GetFilterString(DocumentSearch_PT.GetFilter("Location Filter")));

            if DocumentSearch_PT.GetFilter("Item No. Filter") <> '' then begin
                SalesLine_LT.SetRange(Type, SalesLine_LT.Type::Item);
                SalesLine_LT.SetFilter("No.", GetFilterString(DocumentSearch_PT.GetFilter("Item No. Filter")));
            end;
            Copy_L := not SalesLine_LT.IsEmpty();
        end;

        Window_G.Update(4, GettingCreditMemosLbl);

        if Copy_L then begin
            InsertDocumentSearch(SalesHeader_PT."No.",
                                 DocumentSearch_PT."Document Type"::"Sales Return Order",
                                 0,
                                 Indentation_G,
                                 Database::"Sales Header",
                                 SalesHeader_PT."Document Type".AsInteger(),
                                 SalesHeader_PT."No.",
                                 CopyStr(StrSubstNo(SalesReturnOrderLbl, SalesHeader_PT."No."), 1, 80),
                                 '',
                                 DocumentSearch_PT."Destination Type"::Customer,
                                 SalesHeader_PT."Sell-to Customer No.",
                                 SalesHeader_PT."Sell-to Customer Name",
                                 true,
                                 0,
                                 0D,
                                 DocumentSearch_PT
                                 );

            RootDocNo_L := DocumentSearch_PT."Document No.";

            if GetSalesHeader(DocumentSearch_PT, TempSalesHeader_LTT, RootDocNo_L) then
                if TempSalesHeader_LTT.Find('-') then
                    repeat
                        InsertSalesHeader(DocumentSearch_PT, TempSalesHeader_LTT, RootDocNo_L, false);
                        GetAssignedSalesDocuments(TempSalesHeader_LTT,
                                                  DocumentSearch_PT."Entry No.",
                                                  DocumentSearch_PT,
                                                  RootDocNo_L,
                                                  DocumentSearch_PT.Indentation)
                    until TempSalesHeader_LTT.Next() = 0
                else
                    if GetSalesHeaderArchive(DocumentSearch_PT, TempSalesHeader_LTT, RootDocNo_L) then
                        if TempSalesHeader_LTT.Find('-') then
                            repeat
                                InsertSalesHeader(DocumentSearch_PT, TempSalesHeader_LTT, RootDocNo_L, true);
                                GetAssignedSalesDocuments(TempSalesHeader_LTT,
                                                          DocumentSearch_PT."Entry No.",
                                                          DocumentSearch_PT,
                                                          RootDocNo_L,
                                                          DocumentSearch_PT.Indentation);
                            until TempSalesHeader_LTT.Next() = 0;
        end;


        exit(Copy_L);
    end;

    local procedure DetailSearchPostedSalesReturnOrder(var DocumentSearch_PT: Record "BET FN Document Search"; ReturnReceiptHeader_PT: Record "Return Receipt Header"): Boolean
    var
        ReturnReceiptLine_LT: Record "Return Receipt Line";
        TempSalesHeader_LTT: Record "Sales Header" temporary;
        Copy_L: Boolean;
        RootDocNo_L: Code[20];
        PostedReturnOrderLbl: Label 'Geb. Reklamation %1', Comment = '%1';
    begin
        Copy_L := true;

        //Detaillierte Ausschlusskriterien:
        if Copy_L then begin
            ReturnReceiptLine_LT.Reset();
            ReturnReceiptLine_LT.SetFilter("Document No.", ReturnReceiptHeader_PT."No.");
            if DocumentSearch_PT.GetFilter("Location Filter") <> '' then
                ReturnReceiptLine_LT.SetFilter("Location Code", GetFilterString(DocumentSearch_PT.GetFilter("Location Filter")));

            if DocumentSearch_PT.GetFilter("Item No. Filter") <> '' then begin
                ReturnReceiptLine_LT.SetRange(Type, ReturnReceiptLine_LT.Type::Item);
                ReturnReceiptLine_LT.SetFilter("No.", GetFilterString(DocumentSearch_PT.GetFilter("Item No. Filter")));
            end;
            Copy_L := not ReturnReceiptLine_LT.IsEmpty();
        end;

        Window_G.Update(4, GettingPostedCreditMemosLbl);

        if Copy_L then begin

            InsertDocumentSearch(ReturnReceiptHeader_PT."No.",
                                 DocumentSearch_PT."Document Type"::"Posted Sales Return Order",
                                 0,
                                 Indentation_G,
                                 Database::"Return Receipt Header",
                                 0,
                                 ReturnReceiptHeader_PT."No.",
                                 CopyStr(StrSubstNo(PostedReturnOrderLbl, ReturnReceiptHeader_PT."No."), 1, 80),
                                 '',
                                 DocumentSearch_PT."Destination Type"::Customer,
                                 ReturnReceiptHeader_PT."Sell-to Customer No.",
                                 ReturnReceiptHeader_PT."Sell-to Customer Name",
                                 true,
                                 0,
                                 ReturnReceiptHeader_PT."Posting Date",
                                 DocumentSearch_PT
                                 );

            RootDocNo_L := DocumentSearch_PT."Document No.";

            if GetSalesHeader(DocumentSearch_PT, TempSalesHeader_LTT, RootDocNo_L) then
                if TempSalesHeader_LTT.Find('-') then
                    repeat
                        InsertSalesHeader(DocumentSearch_PT, TempSalesHeader_LTT, RootDocNo_L, false);
                        GetAssignedSalesDocuments(TempSalesHeader_LTT,
                                                  DocumentSearch_PT."Entry No.",
                                                  DocumentSearch_PT,
                                                  RootDocNo_L,
                                                  DocumentSearch_PT.Indentation)
                    until TempSalesHeader_LTT.Next() = 0
                else
                    if GetSalesHeaderArchive(DocumentSearch_PT, TempSalesHeader_LTT, RootDocNo_L) then
                        if TempSalesHeader_LTT.Find('-') then
                            repeat
                                InsertSalesHeader(DocumentSearch_PT, TempSalesHeader_LTT, RootDocNo_L, true);
                                GetAssignedSalesDocuments(TempSalesHeader_LTT,
                                                          DocumentSearch_PT."Entry No.",
                                                          DocumentSearch_PT,
                                                          RootDocNo_L,
                                                          DocumentSearch_PT.Indentation);
                            until TempSalesHeader_LTT.Next() = 0;
        end;

        exit(Copy_L);
    end;

    [Scope('OnPrem')]
    procedure GetAssignedSalesDocuments(var SalesHeader_PT: Record "Sales Header" temporary; LastEntry_P: Integer; var DocumentSearch_PT: Record "BET FN Document Search"; RootDocNo_P: Code[20]; Indentation_P: Integer)
    var
        TempWhseShptHeader_LTT: Record "Warehouse Shipment Header" temporary;
        WhseShptHeader_LT: Record "Warehouse Shipment Header";
        WhseShptLine_LT: Record "Warehouse Shipment Line";
        PostedWhseShptLine_LT: Record "Posted Whse. Shipment Line";
        TempSalesInvoiceHeader_LTT: Record "Sales Invoice Header" temporary;
        SalesInvoiceHeader_LT: Record "Sales Invoice Header";
        SalesInvoiceLine_LT: Record "Sales Invoice Line";
        TempSalesShptHeader_LTT: Record "Sales Shipment Header" temporary;
        SalesShptHeader_LT: Record "Sales Shipment Header";
        TempSalesHeader_LTT: Record "Sales Header" temporary;
        SalesLine_LT: Record "Sales Line";
        PackageHeaderArchive_LT: Record "BET FN Package Header Archive";
        SalesCrMemoLine_LT: Record "Sales Cr.Memo Line";
        TempSalesCrMemoHeader_LTT: Record "Sales Cr.Memo Header" temporary;
        TempReturnReceiptHeader_LTT: Record "Return Receipt Header" temporary;
        ReturnReceiptLine_LT: Record "Return Receipt Line";
        PurchaseLine_LT: Record "Purchase Line";
        TempPurchaseHeader_LTT: Record "Purchase Header" temporary;
        WarehouseReceiptLine_LT: Record "Warehouse Receipt Line";
        TempWarehouseReceiptHeader_LTT: Record "Warehouse Receipt Header" temporary;
        WarehouseReceiptHeader_LT: Record "Warehouse Receipt Header";
        PostedWhseReceiptLine_LT: Record "Posted Whse. Receipt Line";
        TempPostedWhseReceiptHeader_LTT: Record "Posted Whse. Receipt Header" temporary;
        PostedWhseReceiptHeader_LT: Record "Posted Whse. Receipt Header";
        NextEntryNo_L: Integer;
        LastAttachedToEntryNo_L: Integer;
        xLastAttachedToEntryNo_L: Integer;
        Found_L: Boolean;
        OriginalSearched_L: Boolean;
        BelongsToRoot_L: Boolean;
        SalesShipmentLbl: Label 'Warenausgang %1', Comment = '%1';
        PostedSalesShipmentLbl: Label 'Geb. Warenausgang %1 (%2)', Comment = '%1 %2';
        InvoiceLbl: Label 'Rechnung %1', Comment = '%1';
        PostedInvoiceLbl: Label 'Geb. Rechnung %1', Comment = '%1';
        ShipmentLbl: Label 'Lieferung %1', Comment = '%1';
        PostedCreditMemoLbl: Label 'Geb. Gutschrift %1', Comment = '%1';
        CreditMemoLbl: Label 'Credit memo %1', Comment = '%1';
        PackageArchiveLbl: Label 'Package Archive %1', Comment = '%1';
        PostedReturnOrderLbl: Label 'Geb. Reklamation %1', Comment = '%1';
        PurchaseSpecialLbl: Label 'Purchase (Special) %1', Comment = '%1';
        WarehouseReceiptLineLbl: Label 'Warehouse Receipt %1', Comment = '%1';
        PostedWhseReceiptHeaderLbl: Label 'Posted Warehouse Receipt %1', Comment = '%1';
    begin
        NextEntryNo_L := LastEntry_P;

        //zugehörige Bestellungen (Special)
        TempPurchaseHeader_LTT.Reset();
        TempPurchaseHeader_LTT.DeleteAll();

        PurchaseLine_LT.Reset();
        PurchaseLine_LT.SetCurrentKey("Document Type", "Document No.", "Line No.");
        PurchaseLine_LT.SetRange("Document Type", PurchaseLine_LT."Document Type"::Order);
        PurchaseLine_LT.SetRange("Special Order", true);
        PurchaseLine_LT.SetRange("Special Order Sales No.", SalesHeader_PT."No.");
        if PurchaseLine_LT.FindSet() then
            repeat
                if not TempPurchaseHeader_LTT.Get(PurchaseLine_LT."Document Type", PurchaseLine_LT."Document No.") then begin
                    TempPurchaseHeader_LTT.Init();
                    TempPurchaseHeader_LTT."Document Type" := PurchaseLine_LT."Document Type";
                    TempPurchaseHeader_LTT."No." := PurchaseLine_LT."Document No.";
                    TempPurchaseHeader_LTT.Insert();

                    NextEntryNo_L += 1;
                    OriginalSearched_L := (RootDocNo_P = DocumentSearch_PT."Source No.") or
                                          (RootDocNo_P = SalesHeader_PT."No.");

                    InsertDocumentSearch(RootDocNo_P,
                                         DocumentSearch_PT."Document Type"::"Purch. Order",
                                         NextEntryNo_L,
                                         Indentation_P + 1,
                                         Database::"Purchase Header",
                                         PurchaseLine_LT."Document Type".AsInteger(),
                                         PurchaseLine_LT."Document No.",
                                         CopyStr(StrSubstNo(PurchaseSpecialLbl, PurchaseLine_LT."Document No."), 1, 80),
                                         SalesHeader_PT."No.",
                                         DocumentSearch_PT."Destination Type"::Customer,
                                         SalesHeader_PT."Sell-to Customer No.",
                                         SalesHeader_PT."Sell-to Customer Name",
                                         OriginalSearched_L,
                                         LastEntry_P,
                                         0D,
                                         DocumentSearch_PT
                                         );

                    Found_L := true;

                end;
            until PurchaseLine_LT.Next() = 0;

        //zugehörige Bestellungen (Direkt)
        //TempPurchaseHeader_LTT.Reset();
        //TempPurchaseHeader_LTT.DeleteAll();

        PurchaseLine_LT.Reset();
        PurchaseLine_LT.SetCurrentKey("Document Type", "Document No.", "Line No.");
        PurchaseLine_LT.SetRange("Document Type", PurchaseLine_LT."Document Type"::Order);
        PurchaseLine_LT.SetRange("Drop Shipment", true);
        PurchaseLine_LT.SetRange("Sales Order No.", SalesHeader_PT."No.");
        if PurchaseLine_LT.FindSet() then
            repeat
                if not TempPurchaseHeader_LTT.Get(PurchaseLine_LT."Document Type", PurchaseLine_LT."Document No.") then begin
                    TempPurchaseHeader_LTT.Init();
                    TempPurchaseHeader_LTT."Document Type" := PurchaseLine_LT."Document Type";
                    TempPurchaseHeader_LTT."No." := PurchaseLine_LT."Document No.";
                    TempPurchaseHeader_LTT.Insert();

                    NextEntryNo_L += 1;
                    OriginalSearched_L := (RootDocNo_P = DocumentSearch_PT."Source No.") or
                                          (RootDocNo_P = SalesHeader_PT."No.");

                    InsertDocumentSearch(RootDocNo_P,
                                         DocumentSearch_PT."Document Type"::"Purch. Order",
                                         NextEntryNo_L,
                                         Indentation_P + 1,
                                         Database::"Purchase Header",
                                         PurchaseLine_LT."Document Type".AsInteger(),
                                         PurchaseLine_LT."Document No.",
                                         CopyStr(StrSubstNo(PurchaseSpecialLbl, PurchaseLine_LT."Document No."), 1, 80),
                                         SalesHeader_PT."No.",
                                         DocumentSearch_PT."Destination Type"::Customer,
                                         SalesHeader_PT."Sell-to Customer No.",
                                         SalesHeader_PT."Sell-to Customer Name",
                                         OriginalSearched_L,
                                         LastEntry_P,
                                         0D,
                                         DocumentSearch_PT
                                         );

                    Found_L := true;

                end;
            until PurchaseLine_LT.Next() = 0;

        //Lieferscheine pro Auftrag
        TempWhseShptHeader_LTT.Reset();
        TempWhseShptHeader_LTT.DeleteAll();

        WhseShptLine_LT.Reset();
        WhseShptLine_LT.SetCurrentKey("Source Type", "Source Subtype", "Source No.");
        WhseShptLine_LT.SetRange("Source Type", Database::"Sales Line");
        WhseShptLine_LT.SetRange("Source Subtype", SalesHeader_PT."Document Type");
        WhseShptLine_LT.SetRange("Source No.", SalesHeader_PT."No.");
        if WhseShptLine_LT.Find('-') then
            repeat
                if not TempWhseShptHeader_LTT.Get(WhseShptLine_LT."No.") then begin
                    WhseShptHeader_LT.Get(WhseShptLine_LT."No.");
                    TempWhseShptHeader_LTT.Init();
                    TempWhseShptHeader_LTT."No." := WhseShptLine_LT."No.";
                    TempWhseShptHeader_LTT.Insert();

                    NextEntryNo_L += 1;

                    OriginalSearched_L := (RootDocNo_P = DocumentSearch_PT."Source No.") or
                                          (RootDocNo_P = WhseShptLine_LT."Source No.");

                    InsertDocumentSearch(RootDocNo_P,
                                         DocumentSearch_PT."Document Type"::"Whse. Shipment",
                                         NextEntryNo_L,
                                         Indentation_P + 1,
                                         Database::"Warehouse Shipment Header",
                                         0,
                                         WhseShptHeader_LT."No.",
                                         CopyStr(StrSubstNo(SalesShipmentLbl, WhseShptHeader_LT."No."), 1, 80),
                                         WhseShptLine_LT."Source No.",
                                         DocumentSearch_PT."Destination Type"::Customer,
                                         SalesHeader_PT."Sell-to Customer No.",
                                         SalesHeader_PT."Sell-to Customer Name",
                                         OriginalSearched_L,
                                         0,
                                         0D,
                                         DocumentSearch_PT
                                         );

                    Found_L := true;
                end;
            until WhseShptLine_LT.Next() = 0;

        //Gebuchte WA
        PostedWhseShptLine_LT.Reset();
        PostedWhseShptLine_LT.SetCurrentKey("Source Type", "Source Subtype", "Source No.");
        PostedWhseShptLine_LT.SetRange("Source Type", Database::"Sales Line");
        PostedWhseShptLine_LT.SetRange("Source Subtype", SalesHeader_PT."Document Type");
        PostedWhseShptLine_LT.SetRange("Source No.", SalesHeader_PT."No.");
        if PostedWhseShptLine_LT.Find('-') then
            repeat
                BelongsToRoot_L := false;

                TempSalesInvoiceHeader_LTT.Reset();
                TempSalesInvoiceHeader_LTT.DeleteAll();
                TempSalesShptHeader_LTT.Reset();
                TempSalesShptHeader_LTT.DeleteAll();
                TempSalesHeader_LTT.Reset();
                TempSalesHeader_LTT.DeleteAll();
                TempSalesCrMemoHeader_LTT.Reset();
                TempSalesCrMemoHeader_LTT.DeleteAll();
                TempReturnReceiptHeader_LTT.Reset();
                TempReturnReceiptHeader_LTT.DeleteAll();

                if not TempWhseShptHeader_LTT.Get(PostedWhseShptLine_LT."No.") then begin
                    TempWhseShptHeader_LTT.Init();
                    TempWhseShptHeader_LTT."No." := PostedWhseShptLine_LT."No.";
                    TempWhseShptHeader_LTT.Insert();

                    NextEntryNo_L += 1;


                    OriginalSearched_L := (RootDocNo_P = DocumentSearch_PT."Source No.") or
                                          (RootDocNo_P = PostedWhseShptLine_LT."Whse. Shipment No.") or
                                          (RootDocNo_P = PostedWhseShptLine_LT."Source No.");

                    InsertDocumentSearch(RootDocNo_P,
                                         DocumentSearch_PT."Document Type"::"Posted Whse. Shipment",
                                         NextEntryNo_L,
                                         Indentation_P + 1,
                                         Database::"Posted Whse. Shipment Header",
                                         0,
                                         PostedWhseShptLine_LT."No.",
                                         CopyStr(StrSubstNo(PostedSalesShipmentLbl, PostedWhseShptLine_LT."Whse. Shipment No.", PostedWhseShptLine_LT."No."), 1, 80),
                                         PostedWhseShptLine_LT."Source No.",
                                         DocumentSearch_PT."Destination Type"::Customer,
                                         SalesHeader_PT."Sell-to Customer No.",
                                         SalesHeader_PT."Sell-to Customer Name",
                                         OriginalSearched_L,
                                         LastEntry_P,
                                         PostedWhseShptLine_LT."Posting Date",
                                         DocumentSearch_PT
                                         );


                    LastAttachedToEntryNo_L := DocumentSearch_PT."Entry No.";
                    Found_L := true;

                    //Pakete
                    PackageHeaderArchive_LT.Reset();
                    PackageHeaderArchive_LT.SetCurrentKey("Posted Ship. No.");
                    PackageHeaderArchive_LT.SetRange("Posted Ship. No.", PostedWhseShptLine_LT."No.");
                    if PackageHeaderArchive_LT.FindSet() then
                        repeat
                            NextEntryNo_L += 1;

                            InsertDocumentSearch(RootDocNo_P,
                                                 DocumentSearch_PT."Document Type"::"Package Archive",
                                                 NextEntryNo_L,
                                                 Indentation_P + 2,
                                                 Database::"BET FN Package Header Archive",
                                                 0,
                                                 PackageHeaderArchive_LT."No.",
                                                 CopyStr(StrSubstNo(PackageArchiveLbl, PackageHeaderArchive_LT."No."), 1, 80),
                                                 PostedWhseShptLine_LT."Source No.",
                                                 DocumentSearch_PT."Destination Type"::Customer,
                                                 SalesHeader_PT."Sell-to Customer No.",
                                                 SalesHeader_PT."Sell-to Customer Name",
                                                 BelongsToRoot_L,
                                                 LastAttachedToEntryNo_L,
                                                 PostedWhseShptLine_LT."Posting Date",
                                                 DocumentSearch_PT
                                                 );
                            Found_L := true;

                        until PackageHeaderArchive_LT.Next() = 0;

                    //Lieferung
                    if SalesShptHeader_LT.Get(PostedWhseShptLine_LT."Posted Source No.") then
                        if not TempSalesShptHeader_LTT.Get(SalesShptHeader_LT."No.") then begin
                            TempSalesShptHeader_LTT.Init();
                            TempSalesShptHeader_LTT."No." := SalesShptHeader_LT."No.";
                            TempSalesShptHeader_LTT.Insert();

                            NextEntryNo_L += 1;
                            InsertDocumentSearch(RootDocNo_P,
                                                 DocumentSearch_PT."Document Type"::"Sales Shipment",
                                                 NextEntryNo_L,
                                                 Indentation_P + 2,
                                                 Database::"Sales Shipment Header",
                                                 0,
                                                 SalesShptHeader_LT."No.",
                                                 CopyStr(StrSubstNo(ShipmentLbl, SalesShptHeader_LT."No."), 1, 80),
                                                 SalesShptHeader_LT."Order No.",
                                                 DocumentSearch_PT."Destination Type"::Customer,
                                                 SalesHeader_PT."Sell-to Customer No.",
                                                 SalesHeader_PT."Sell-to Customer Name",
                                                 BelongsToRoot_L,
                                                 LastAttachedToEntryNo_L,
                                                 PostedWhseShptLine_LT."Posting Date",
                                                 DocumentSearch_PT
                                                 );
                            Found_L := true;

                            //ungebuchte Rechnungen
                            SalesLine_LT.Reset();
                            SalesLine_LT.SetCurrentKey("Document Type", "Shipment No.", "Shipment Line No.");
                            SalesLine_LT.SetRange("Document Type", SalesLine_LT."Document Type"::Invoice);
                            SalesLine_LT.SetRange("Shipment No.", SalesShptHeader_LT."No.");
                            if SalesLine_LT.FindSet() then
                                repeat

                                    if not TempSalesInvoiceHeader_LTT.Get(SalesLine_LT."Document No.") then begin
                                        TempSalesInvoiceHeader_LTT.Init();
                                        TempSalesInvoiceHeader_LTT."No." := SalesLine_LT."Document No.";
                                        TempSalesInvoiceHeader_LTT.Insert();

                                        NextEntryNo_L += 1;
                                        OriginalSearched_L := BelongsToRoot_L or
                                                              (RootDocNo_P = DocumentSearch_PT."Source No.");

                                        InsertDocumentSearch(RootDocNo_P,
                                                             DocumentSearch_PT."Document Type"::Invoice,
                                                             NextEntryNo_L,
                                                             Indentation_P + 2,
                                                             Database::"Sales Header",
                                                             SalesLine_LT."Document Type".AsInteger(),
                                                             SalesLine_LT."Document No.",
                                                             CopyStr(StrSubstNo(InvoiceLbl, SalesLine_LT."Document No."), 1, 80),
                                                             SalesShptHeader_LT."Order No.",
                                                             DocumentSearch_PT."Destination Type"::Customer,
                                                             SalesHeader_PT."Sell-to Customer No.",
                                                             SalesHeader_PT."Sell-to Customer Name",
                                                             OriginalSearched_L,
                                                             LastAttachedToEntryNo_L,
                                                             SalesLine_LT."Posting Date",
                                                             DocumentSearch_PT
                                                             );

                                        Found_L := true;
                                    end;
                                until SalesLine_LT.Next() = 0;
                        end;

                    //Rechnungen je Lieferung
                    SalesInvoiceLine_LT.Reset();
                    SalesInvoiceLine_LT.SetCurrentKey("Shipment No.", "Shipment Line No.");
                    SalesInvoiceLine_LT.SetRange("Shipment No.", SalesShptHeader_LT."No.");
                    if SalesInvoiceLine_LT.FindSet() then
                        repeat
                            if not TempSalesInvoiceHeader_LTT.Get(SalesInvoiceLine_LT."Document No.") then begin
                                TempSalesInvoiceHeader_LTT.Init();
                                TempSalesInvoiceHeader_LTT."No." := SalesInvoiceLine_LT."Document No.";
                                TempSalesInvoiceHeader_LTT.Insert();

                                NextEntryNo_L += 1;
                                OriginalSearched_L := BelongsToRoot_L or
                                                      (RootDocNo_P = DocumentSearch_PT."Source No.");

                                InsertDocumentSearch(RootDocNo_P,
                                                     DocumentSearch_PT."Document Type"::"Posted Invoice",
                                                     NextEntryNo_L,
                                                     Indentation_P + 2,
                                                     Database::"Sales Invoice Header",
                                                     0,
                                                     SalesInvoiceLine_LT."Document No.",
                                                     CopyStr(StrSubstNo(PostedInvoiceLbl, SalesInvoiceLine_LT."Document No."), 1, 80),
                                                     SalesInvoiceLine_LT."Order No.",
                                                     DocumentSearch_PT."Destination Type"::Customer,
                                                     SalesHeader_PT."Sell-to Customer No.",
                                                     SalesHeader_PT."Sell-to Customer Name",
                                                     OriginalSearched_L,
                                                     LastAttachedToEntryNo_L,
                                                     SalesInvoiceLine_LT."Posting Date",
                                                     DocumentSearch_PT
                                                     );

                                Found_L := true;

                                xLastAttachedToEntryNo_L := LastAttachedToEntryNo_L;
                                LastAttachedToEntryNo_L := DocumentSearch_PT."Entry No.";
                            end;
                        until SalesInvoiceLine_LT.Next() = 0;
                end;
            until PostedWhseShptLine_LT.Next() = 0;

        //Reklamationen
        SalesLine_LT.Reset();
        SalesLine_LT.SetRange("Document Type", SalesLine_LT."Document Type"::"Return Order");
        SalesLine_LT.SetFilter(Type, '<>%1', SalesLine_LT.Type::" ");
        SalesLine_LT.SetRange("BET FN Returned Sales Order No", SalesHeader_PT."No.");
        if SalesLine_LT.FindSet() then
            repeat
                if not TempSalesHeader_LTT.Get(SalesLine_LT."Document Type", SalesLine_LT."Document No.") then begin
                    TempSalesHeader_LTT.Init();
                    TempSalesHeader_LTT."Document Type" := SalesLine_LT."Document Type";
                    TempSalesHeader_LTT."No." := SalesLine_LT."Document No.";
                    TempSalesHeader_LTT.Insert();

                    NextEntryNo_L += 1;
                    OriginalSearched_L := BelongsToRoot_L or
                                          (RootDocNo_P = DocumentSearch_PT."Source No.");

                    InsertDocumentSearch(RootDocNo_P,
                                         DocumentSearch_PT."Document Type"::"Sales Return Order",
                                         NextEntryNo_L,
                                         Indentation_P + 1,
                                         Database::"Sales Header",
                                         SalesLine_LT."Document Type".AsInteger(),
                                         SalesLine_LT."Document No.",
                                         CopyStr(StrSubstNo(CreditMemoLbl, SalesLine_LT."Document No."), 1, 80),
                                         SalesLine_LT."BET FN Returned Sales Order No",
                                         DocumentSearch_PT."Destination Type"::Customer,
                                         SalesHeader_PT."Sell-to Customer No.",
                                         SalesHeader_PT."Sell-to Customer Name",
                                         OriginalSearched_L,
                                         LastAttachedToEntryNo_L,
                                         SalesLine_LT."Posting Date",
                                         DocumentSearch_PT
                                         );

                    Found_L := true;

                    // Wareneingänge & // Geb. Wareneingänge
                    WarehouseReceiptLine_LT.Reset();
                    WarehouseReceiptLine_LT.SetCurrentKey("No.", "Source Document", "Source No.");
                    WarehouseReceiptLine_LT.SetRange("Source Document", WarehouseReceiptLine_LT."Source Document"::"Sales Return Order");
                    WarehouseReceiptLine_LT.SetRange("Source No.", SalesLine_LT."Document No.");
                    if WarehouseReceiptLine_LT.FindSet() then
                        repeat
                            // Wareneingänge
                            if not TempWarehouseReceiptHeader_LTT.Get(WarehouseReceiptLine_LT."No.") and WarehouseReceiptHeader_LT.Get(WarehouseReceiptLine_LT."No.") then begin
                                TempWarehouseReceiptHeader_LTT.Init();
                                TempWarehouseReceiptHeader_LTT."No." := WarehouseReceiptLine_LT."No.";
                                TempWarehouseReceiptHeader_LTT.Insert();

                                NextEntryNo_L += 1;
                                OriginalSearched_L := BelongsToRoot_L or
                                                      (RootDocNo_P = DocumentSearch_PT."Source No.");


                                InsertDocumentSearch(RootDocNo_P,
                                                     DocumentSearch_PT."Document Type"::"Whse. Receipt",
                                                     NextEntryNo_L,
                                                     Indentation_P + 2,
                                                     Database::"Warehouse Receipt Header",
                                                     0,
                                                     WarehouseReceiptLine_LT."No.",
                                                     CopyStr(StrSubstNo(WarehouseReceiptLineLbl, WarehouseReceiptLine_LT."No."), 1, 80),
                                                     WarehouseReceiptLine_LT."BET FN Order No",
                                                     DocumentSearch_PT."Destination Type"::Customer,
                                                     WarehouseReceiptHeader_LT."BET FN Destination No",
                                                     WarehouseReceiptHeader_LT."BET FN Destination Name",
                                                     OriginalSearched_L,
                                                     LastAttachedToEntryNo_L,
                                                     WarehouseReceiptHeader_LT."Posting Date",
                                                     DocumentSearch_PT
                                                    );

                                Found_L := true;
                            end;
                        until WarehouseReceiptLine_LT.Next() = 0;

                    // Geb. Wareneingänge
                    PostedWhseReceiptLine_LT.Reset();
                    PostedWhseReceiptLine_LT.SetCurrentKey("Source Type", "Source Subtype", "Source No.", "Source Line No.", "Posted Source Document", "Posted Source No.");
                    PostedWhseReceiptLine_LT.SetRange("Source Document", PostedWhseReceiptLine_LT."Source Document"::"Sales Return Order");
                    PostedWhseReceiptLine_LT.SetRange("Source No.", SalesLine_LT."Document No.");
                    if PostedWhseReceiptLine_LT.FindSet() then
                        repeat
                            if not TempPostedWhseReceiptHeader_LTT.Get(PostedWhseReceiptLine_LT."No.") and PostedWhseReceiptHeader_LT.Get(PostedWhseReceiptLine_LT."No.") then begin
                                TempPostedWhseReceiptHeader_LTT.Init();
                                TempPostedWhseReceiptHeader_LTT."No." := PostedWhseReceiptLine_LT."No.";
                                TempPostedWhseReceiptHeader_LTT.Insert();

                                NextEntryNo_L += 1;
                                OriginalSearched_L := BelongsToRoot_L or
                                                      (RootDocNo_P = DocumentSearch_PT."Source No.");

                                InsertDocumentSearch(RootDocNo_P,
                                                     DocumentSearch_PT."Document Type"::"Posted Whse. Receipt",
                                                     NextEntryNo_L,
                                                     Indentation_P + 2,
                                                     Database::"Posted Whse. Receipt Header",
                                                     0,
                                                     PostedWhseReceiptHeader_LT."No.",
                                                     CopyStr(StrSubstNo(PostedWhseReceiptHeaderLbl, PostedWhseReceiptHeader_LT."No."), 1, 80),
                                                     SalesLine_LT."BET FN Returned Sales Order No",
                                                     DocumentSearch_PT."Destination Type"::Customer,
                                                     PostedWhseReceiptHeader_LT."BET FN Destination No",
                                                     PostedWhseReceiptHeader_LT."BET FN Destination Name",
                                                     OriginalSearched_L,
                                                     LastAttachedToEntryNo_L,
                                                     PostedWhseReceiptHeader_LT."Posting Date",
                                                     DocumentSearch_PT
                                                    );

                                Found_L := true;
                            end;
                        until PostedWhseReceiptLine_LT.Next() = 0;
                end;
            until SalesLine_LT.Next() = 0;

        //geb. Reklamationen
        ReturnReceiptLine_LT.Reset();
        ReturnReceiptLine_LT.SetFilter(Type, '<>%1', SalesCrMemoLine_LT.Type::" ");
        ReturnReceiptLine_LT.SetRange("BET FN Returned Sales Order No", SalesHeader_PT."No.");
        if ReturnReceiptLine_LT.FindSet() then
            repeat
                if not TempReturnReceiptHeader_LTT.Get(ReturnReceiptLine_LT."Document No.") then begin
                    TempReturnReceiptHeader_LTT.Init();
                    TempReturnReceiptHeader_LTT."No." := ReturnReceiptLine_LT."Document No.";
                    TempReturnReceiptHeader_LTT.Insert();

                    NextEntryNo_L += 1;
                    OriginalSearched_L := BelongsToRoot_L or
                                          (RootDocNo_P = DocumentSearch_PT."Source No.");

                    InsertDocumentSearch(RootDocNo_P,
                                         DocumentSearch_PT."Document Type"::"Posted Sales Return Order",
                                         NextEntryNo_L,
                                         Indentation_P + 1,
                                         Database::"Return Receipt Header",
                                         0,
                                         ReturnReceiptLine_LT."Document No.",
                                         CopyStr(StrSubstNo(PostedReturnOrderLbl, ReturnReceiptLine_LT."Document No."), 1, 80),
                                         ReturnReceiptLine_LT."BET FN Returned Sales Order No",
                                         DocumentSearch_PT."Destination Type"::Customer,
                                         SalesHeader_PT."Sell-to Customer No.",
                                         SalesHeader_PT."Sell-to Customer Name",
                                         OriginalSearched_L,
                                         LastAttachedToEntryNo_L,
                                         ReturnReceiptLine_LT."Posting Date",
                                         DocumentSearch_PT
                                         );

                    Found_L := true;

                end;

            until ReturnReceiptLine_LT.Next() = 0;

        //Gutschriften
        SalesLine_LT.Reset();
        SalesLine_LT.SetRange("Document Type", SalesLine_LT."Document Type"::"Credit Memo");
        SalesLine_LT.SetFilter(Type, '<>%1', SalesLine_LT.Type::" ");
        SalesLine_LT.SetRange("BET FN Returned Sales Order No", SalesHeader_PT."No.");
        if SalesLine_LT.FindSet() then
            repeat
                if not TempSalesHeader_LTT.Get(SalesLine_LT."Document Type", SalesLine_LT."Document No.") then begin
                    TempSalesHeader_LTT.Init();
                    TempSalesHeader_LTT."Document Type" := SalesLine_LT."Document Type";
                    TempSalesHeader_LTT."No." := SalesLine_LT."Document No.";
                    TempSalesHeader_LTT.Insert();

                    NextEntryNo_L += 1;
                    OriginalSearched_L := BelongsToRoot_L or
                                          (RootDocNo_P = DocumentSearch_PT."Source No.");

                    InsertDocumentSearch(RootDocNo_P,
                                         DocumentSearch_PT."Document Type"::"Cr. Memo",
                                         NextEntryNo_L,
                                         Indentation_P + 1,
                                         Database::"Sales Header",
                                         SalesLine_LT."Document Type".AsInteger(),
                                         SalesLine_LT."Document No.",
                                         CopyStr(StrSubstNo(CreditMemoLbl, SalesLine_LT."Document No."), 1, 80),
                                         SalesLine_LT."BET FN Returned Sales Order No",
                                         DocumentSearch_PT."Destination Type"::Customer,
                                         SalesHeader_PT."Sell-to Customer No.",
                                         SalesHeader_PT."Sell-to Customer Name",
                                         OriginalSearched_L,
                                         LastAttachedToEntryNo_L,
                                         SalesLine_LT."Posting Date",
                                         DocumentSearch_PT
                                         );

                    Found_L := true;
                end;
            until SalesLine_LT.Next() = 0;

        //gebuchten Gutschriften
        SalesCrMemoLine_LT.Reset();
        SalesCrMemoLine_LT.SetFilter(Type, '<>%1', SalesCrMemoLine_LT.Type::" ");
        SalesCrMemoLine_LT.SetRange("BET FN Returned Sales Order No", SalesHeader_PT."No.");
        if SalesCrMemoLine_LT.FindSet() then
            repeat
                if not TempSalesCrMemoHeader_LTT.Get(SalesCrMemoLine_LT."Document No.") then begin
                    TempSalesCrMemoHeader_LTT.Init();
                    TempSalesCrMemoHeader_LTT."No." := SalesCrMemoLine_LT."Document No.";
                    TempSalesCrMemoHeader_LTT.Insert();

                    NextEntryNo_L += 1;
                    OriginalSearched_L := BelongsToRoot_L or
                                          (RootDocNo_P = DocumentSearch_PT."Source No.");

                    InsertDocumentSearch(RootDocNo_P,
                                         DocumentSearch_PT."Document Type"::"Posted Cr. Memo",
                                         NextEntryNo_L,
                                         Indentation_P + 1,
                                         Database::"Sales Cr.Memo Header",
                                         0,
                                         SalesCrMemoLine_LT."Document No.",
                                         CopyStr(StrSubstNo(PostedCreditMemoLbl, SalesCrMemoLine_LT."Document No."), 1, 80),
                                         SalesCrMemoLine_LT."BET FN Returned Sales Order No",
                                         DocumentSearch_PT."Destination Type"::Customer,
                                         SalesHeader_PT."Sell-to Customer No.",
                                         SalesHeader_PT."Sell-to Customer Name",
                                         OriginalSearched_L,
                                         LastAttachedToEntryNo_L,
                                         SalesCrMemoLine_LT."Posting Date",
                                         DocumentSearch_PT
                                         );

                    Found_L := true;

                end;

            until SalesCrMemoLine_LT.Next() = 0;

        //if not POSTED BY WAREHOUSE SHIPMENT
        if not Found_L then begin
            //Shipment
            SalesShptHeader_LT.Reset();
            SalesShptHeader_LT.SetRange("Order No.", SalesHeader_PT."No.");
            if SalesShptHeader_LT.Find('-') then
                repeat
                    NextEntryNo_L += 1;
                    OriginalSearched_L := (RootDocNo_P = DocumentSearch_PT."Source No.") or
                                          (RootDocNo_P = SalesShptHeader_LT."Order No.");

                    InsertDocumentSearch(RootDocNo_P,
                                         DocumentSearch_PT."Document Type"::"Sales Shipment",
                                         NextEntryNo_L,
                                         Indentation_P + 1,
                                         Database::"Sales Shipment Header",
                                         0,
                                         SalesShptHeader_LT."No.",
                                         CopyStr(StrSubstNo(ShipmentLbl, SalesShptHeader_LT."No."), 1, 80),
                                         SalesShptHeader_LT."Order No.",
                                         DocumentSearch_PT."Destination Type"::Customer,
                                         SalesHeader_PT."Sell-to Customer No.",
                                         SalesHeader_PT."Sell-to Customer Name",
                                         OriginalSearched_L,
                                         LastEntry_P,
                                         SalesShptHeader_LT."Posting Date",
                                         DocumentSearch_PT
                                         );
                until SalesShptHeader_LT.Next() = 0;

            //Invoice
            SalesInvoiceHeader_LT.Reset();
            SalesInvoiceHeader_LT.SetRange("Order No.", SalesHeader_PT."No.");
            if SalesInvoiceHeader_LT.Find('-') then
                repeat
                    NextEntryNo_L += 1;

                    OriginalSearched_L := (RootDocNo_P = DocumentSearch_PT."Source No.") or
                                          (RootDocNo_P = SalesInvoiceHeader_LT."Order No.");

                    InsertDocumentSearch(RootDocNo_P,
                                         DocumentSearch_PT."Document Type"::"Posted Invoice",
                                         NextEntryNo_L,
                                         Indentation_P + 1,
                                         Database::"Sales Invoice Header",
                                         0,
                                         SalesInvoiceHeader_LT."No.",
                                         CopyStr(StrSubstNo(PostedInvoiceLbl, SalesInvoiceLine_LT."Document No."), 1, 80),
                                         SalesInvoiceHeader_LT."Order No.",
                                         DocumentSearch_PT."Destination Type"::Customer,
                                         SalesHeader_PT."Sell-to Customer No.",
                                         SalesHeader_PT."Sell-to Customer Name",
                                         OriginalSearched_L,
                                         LastEntry_P,
                                         SalesInvoiceLine_LT."Posting Date",
                                         DocumentSearch_PT
                                         );
                until SalesInvoiceHeader_LT.Next() = 0;
        end;
    end;

    local procedure InsertDocumentSearch(DocumentNo_P: Code[20]; DocumentType_P: Option; EntryNo_P: Integer; Indentation_P: Integer; SourceType_P: Integer; SourceSubtype_P: Option; SourceNo_P: Code[20]; Description_P: Text; OrderNo_P: Code[20]; DestinationType_P: Option; DestinationNo_P: Code[20]; DestinationName_P: Text; OriginallySearched_P: Boolean; AttachedToEntryNo_P: Integer; PostingDate_P: Date; var DocumentSearch_PT: Record "BET FN Document Search")
    begin
        DocumentSearch_PT.Init();
        DocumentSearch_PT."Document No." := DocumentNo_P;
        DocumentSearch_PT."Document Type" := DocumentType_P;
        DocumentSearch_PT."Entry No." := EntryNo_P;
        DocumentSearch_PT.Indentation := Indentation_P;
        DocumentSearch_PT."Source Type" := SourceType_P;
        DocumentSearch_PT."Source Subtype" := SourceSubtype_P;
        DocumentSearch_PT."Source No." := SourceNo_P;
        DocumentSearch_PT.Description := Description_P;
        DocumentSearch_PT."Order No." := OrderNo_P;
        DocumentSearch_PT."Destination Type" := DestinationType_P;
        DocumentSearch_PT."Destination No." := DestinationNo_P;
        DocumentSearch_PT."Destination Name" := DestinationName_P;
        DocumentSearch_PT."Originally Searched" := OriginallySearched_P;
        DocumentSearch_PT."Attached To Entry No." := AttachedToEntryNo_P;
        DocumentSearch_PT."Posting Date" := PostingDate_P;
        DocumentSearch_PT.Insert();
    end;

    [Scope('OnPrem')]
    procedure GetSalesHeader(var DocumentSearch_PT: Record "BET FN Document Search"; var SalesHeaderTemp_PT: Record "Sales Header" temporary; RootDocNo_P: Code[20]): Boolean
    var
        SalesHeader_LT: Record "Sales Header";
        SalesHeader2_LT: Record "Sales Header";
        SalesLine_LT: Record "Sales Line";
        SalesShptHeader_LT: Record "Sales Shipment Header";
        SalesInvoiceLine_LT: Record "Sales Invoice Line";
        WhseShptLine_LT: Record "Warehouse Shipment Line";
        PostedWhseShptLine_LT: Record "Posted Whse. Shipment Line";
        SalesCrMemoLine_LT: Record "Sales Cr.Memo Line";
        ReturnReceiptLine_LT: Record "Return Receipt Line";
    begin
        SalesHeaderTemp_PT.Reset();
        SalesHeaderTemp_PT.DeleteAll();

        case DocumentSearch_PT."Document Type" of
            DocumentSearch_PT."Document Type"::"Sales Order":
                exit(true);
            DocumentSearch_PT."Document Type"::Invoice:
                if SalesHeader2_LT.Get(DocumentSearch_PT."Source Subtype", DocumentSearch_PT."Source No.") then begin
                    SalesLine_LT.Reset();
                    SalesLine_LT.SetRange("Document Type", DocumentSearch_PT."Source Subtype");
                    SalesLine_LT.SetRange("Document No.", DocumentSearch_PT."Source No.");
                    SalesLine_LT.SetFilter("Shipment No.", '<>%1', '');
                    if SalesLine_LT.Find('-') then
                        repeat
                            if SalesShptHeader_LT.Get(SalesLine_LT."Shipment No.") then
                                if SalesHeader_LT.Get(SalesHeader_LT."Document Type"::Order, SalesShptHeader_LT."Order No.") and
                                    not SalesHeaderTemp_PT.Get(SalesHeader_LT."Document Type", SalesHeader_LT."No.")
                                then begin
                                    SalesHeaderTemp_PT.Init();
                                    SalesHeaderTemp_PT.TransferFields(SalesHeader_LT);
                                    SalesHeaderTemp_PT.Insert();
                                end;
                        until SalesLine_LT.Next() = 0
                    else
                        exit(false);
                end else
                    exit(false);
            DocumentSearch_PT."Document Type"::"Posted Invoice":
                begin
                    SalesInvoiceLine_LT.Reset();
                    SalesInvoiceLine_LT.SetRange("Document No.", DocumentSearch_PT."Source No.");
                    SalesInvoiceLine_LT.SetFilter(Type, '<>%1', SalesInvoiceLine_LT.Type::" ");
                    if SalesInvoiceLine_LT.Find('-') then
                        repeat
                            if SalesHeader_LT.Get(SalesHeader_LT."Document Type"::Order, SalesInvoiceLine_LT."Order No.") and
                               not SalesHeaderTemp_PT.Get(SalesHeader_LT."Document Type", SalesHeader_LT."No.")
                            then begin
                                SalesHeaderTemp_PT.Init();
                                SalesHeaderTemp_PT.TransferFields(SalesHeader_LT);
                                SalesHeaderTemp_PT.Insert();
                            end;
                        until SalesInvoiceLine_LT.Next() = 0
                    else
                        exit(false);
                end;
            DocumentSearch_PT."Document Type"::"Sales Shipment":
                if SalesHeader_LT.Get(SalesHeader_LT."Document Type"::Order, DocumentSearch_PT."Order No.") and
                    not SalesHeaderTemp_PT.Get(SalesHeader_LT."Document Type", SalesHeader_LT."No.")
                then begin
                    SalesHeaderTemp_PT.Init();
                    SalesHeaderTemp_PT.TransferFields(SalesHeader_LT);
                    SalesHeaderTemp_PT.Insert();
                end;
            DocumentSearch_PT."Document Type"::"Whse. Shipment":
                begin
                    WhseShptLine_LT.Reset();
                    WhseShptLine_LT.SetRange("No.", DocumentSearch_PT."Source No.");
                    WhseShptLine_LT.SetRange("Source Type", Database::"Sales Line");
                    WhseShptLine_LT.SetRange("Source Subtype", WhseShptLine_LT."Source Subtype"::"1");
                    if WhseShptLine_LT.Find('-') then
                        repeat
                            if SalesHeader_LT.Get(SalesHeader_LT."Document Type"::Order, WhseShptLine_LT."Source No.") and
                               not SalesHeaderTemp_PT.Get(SalesHeader_LT."Document Type", SalesHeader_LT."No.")
                            then begin
                                SalesHeaderTemp_PT.Init();
                                SalesHeaderTemp_PT.TransferFields(SalesHeader_LT);
                                SalesHeaderTemp_PT.Insert();
                            end;
                        until WhseShptLine_LT.Next() = 0
                    else
                        exit(false);
                end;
            DocumentSearch_PT."Document Type"::"Posted Whse. Shipment":
                begin
                    PostedWhseShptLine_LT.Reset();
                    PostedWhseShptLine_LT.SetRange("No.", DocumentSearch_PT."Source No.");
                    PostedWhseShptLine_LT.SetRange("Source Type", Database::"Sales Line");
                    PostedWhseShptLine_LT.SetRange("Source Subtype", PostedWhseShptLine_LT."Source Subtype"::"1");
                    if PostedWhseShptLine_LT.Find('-') then
                        repeat
                            if SalesHeader_LT.Get(SalesHeader_LT."Document Type"::Order, PostedWhseShptLine_LT."Source No.") and
                               not SalesHeaderTemp_PT.Get(SalesHeader_LT."Document Type", SalesHeader_LT."No.")
                            then begin
                                SalesHeaderTemp_PT.Init();
                                SalesHeaderTemp_PT.TransferFields(SalesHeader_LT);
                                SalesHeaderTemp_PT.Insert();
                            end;
                        until PostedWhseShptLine_LT.Next() = 0
                    else
                        exit(false);
                end;

            DocumentSearch_PT."Document Type"::"Cr. Memo", DocumentSearch_PT."Document Type"::"Sales Return Order":
                if SalesHeader2_LT.Get(DocumentSearch_PT."Source Subtype", DocumentSearch_PT."Source No.") then begin
                    SalesLine_LT.Reset();
                    SalesLine_LT.SetRange("Document Type", DocumentSearch_PT."Source Subtype");
                    SalesLine_LT.SetRange("Document No.", DocumentSearch_PT."Source No.");
                    SalesLine_LT.SetFilter(Type, '<>%1', SalesLine_LT.Type::" ");
                    SalesLine_LT.SetFilter("BET FN Returned Sales Order No", '<>%1', '');
                    if SalesLine_LT.Find('-') then
                        repeat
                            if SalesHeader_LT.Get(SalesHeader_LT."Document Type"::Order, SalesLine_LT."BET FN Returned Sales Order No") and
                               not SalesHeaderTemp_PT.Get(SalesHeader_LT."Document Type", SalesHeader_LT."No.")
                            then begin
                                SalesHeaderTemp_PT.Init();
                                SalesHeaderTemp_PT.TransferFields(SalesHeader_LT);
                                SalesHeaderTemp_PT.Insert();
                            end;
                        until SalesLine_LT.Next() = 0
                    else
                        exit(false);
                end else
                    exit(false);

            DocumentSearch_PT."Document Type"::"Posted Cr. Memo":
                begin

                    SalesCrMemoLine_LT.Reset();
                    SalesCrMemoLine_LT.SetRange("Document No.", DocumentSearch_PT."Source No.");
                    SalesCrMemoLine_LT.SetFilter(Type, '<>%1', SalesCrMemoLine_LT.Type::" ");
                    SalesCrMemoLine_LT.SetFilter("BET FN Returned Sales Order No", '<>%1', '');
                    if SalesCrMemoLine_LT.Find('-') then
                        repeat
                            if SalesHeader_LT.Get(SalesHeader_LT."Document Type"::Order, SalesCrMemoLine_LT."BET FN Returned Sales Order No") and
                               not SalesHeaderTemp_PT.Get(SalesHeader_LT."Document Type", SalesHeader_LT."No.")
                            then begin
                                SalesHeaderTemp_PT.Init();
                                SalesHeaderTemp_PT.TransferFields(SalesHeader_LT);
                                SalesHeaderTemp_PT.Insert();
                            end;
                        until SalesCrMemoLine_LT.Next() = 0
                    else
                        exit(false);
                end;

            DocumentSearch_PT."Document Type"::"Posted Sales Return Order":
                begin

                    ReturnReceiptLine_LT.Reset();
                    ReturnReceiptLine_LT.SetRange("Document No.", DocumentSearch_PT."Source No.");
                    ReturnReceiptLine_LT.SetFilter(Type, '<>%1', ReturnReceiptLine_LT.Type::" ");
                    ReturnReceiptLine_LT.SetFilter("BET FN Returned Sales Order No", '<>%1', '');
                    if ReturnReceiptLine_LT.Find('-') then
                        repeat
                            if SalesHeader_LT.Get(SalesHeader_LT."Document Type"::Order, ReturnReceiptLine_LT."BET FN Returned Sales Order No") and
                               not SalesHeaderTemp_PT.Get(SalesHeader_LT."Document Type", SalesHeader_LT."No.")
                            then begin
                                SalesHeaderTemp_PT.Init();
                                SalesHeaderTemp_PT.TransferFields(SalesHeader_LT);
                                SalesHeaderTemp_PT.Insert();
                            end;
                        until ReturnReceiptLine_LT.Next() = 0
                    else
                        exit(false);
                end;

        end;

        exit(not SalesHeaderTemp_PT.IsEmpty());
    end;

    [Scope('OnPrem')]
    procedure GetSalesHeaderArchive(var DocumentSearch_PT: Record "BET FN Document Search"; var SalesHeaderTemp_PT: Record "Sales Header" temporary; RootDocNo_P: Code[20]): Boolean
    var
        SalesHeaderArchive_LT: Record "Sales Header Archive";
        SalesLine_LT: Record "Sales Line";
        SalesShptHeader_LT: Record "Sales Shipment Header";
        SalesInvoiceLine_LT: Record "Sales Invoice Line";
        WhseShptLine_LT: Record "Warehouse Shipment Line";
        PostedWhseShptLine_LT: Record "Posted Whse. Shipment Line";
        SalesCrMemoLine_LT: Record "Sales Cr.Memo Line";
        ReturnReceiptLine_LT: Record "Return Receipt Line";
    begin
        SalesHeaderTemp_PT.Reset();
        SalesHeaderTemp_PT.DeleteAll();

        case DocumentSearch_PT."Document Type" of
            DocumentSearch_PT."Document Type"::"Sales Order":
                exit(true);
            DocumentSearch_PT."Document Type"::Invoice:
                begin
                    SalesLine_LT.Reset();
                    SalesLine_LT.SetRange("Document Type", DocumentSearch_PT."Source Subtype");
                    SalesLine_LT.SetRange("Document No.", DocumentSearch_PT."Source No.");
                    SalesLine_LT.SetFilter("Shipment No.", '<>%1', '');
                    if SalesLine_LT.Find('-') then
                        repeat
                            if SalesShptHeader_LT.Get(SalesLine_LT."Shipment No.") then begin
                                SalesHeaderArchive_LT.Reset();
                                SalesHeaderArchive_LT.SetRange("Document Type", SalesHeaderArchive_LT."Document Type"::Order);
                                SalesHeaderArchive_LT.SetRange("No.", SalesShptHeader_LT."Order No.");
                                SalesHeaderArchive_LT.SetRange("BET FN Last Archived Version", true);
                                if SalesHeaderArchive_LT.FindFirst() and
                                   not SalesHeaderTemp_PT.Get(SalesHeaderArchive_LT."Document Type", SalesHeaderArchive_LT."No.")
                                then begin
                                    SalesHeaderTemp_PT.Init();
                                    SalesHeaderTemp_PT.TransferFields(SalesHeaderArchive_LT);
                                    SalesHeaderTemp_PT."BET FN Deleted Manually" := true; //KZ Archiv
                                    SalesHeaderTemp_PT.Insert();
                                end;
                            end;
                        until SalesLine_LT.Next() = 0
                    else
                        exit(false);
                end;
            DocumentSearch_PT."Document Type"::"Posted Invoice":
                begin
                    SalesInvoiceLine_LT.Reset();
                    SalesInvoiceLine_LT.SetRange("Document No.", DocumentSearch_PT."Source No.");
                    SalesInvoiceLine_LT.SetFilter(Type, '<>%1', SalesInvoiceLine_LT.Type::" ");
                    if SalesInvoiceLine_LT.Find('-') then
                        repeat
                            SalesHeaderArchive_LT.Reset();
                            SalesHeaderArchive_LT.SetRange("Document Type", SalesHeaderArchive_LT."Document Type"::Order);
                            SalesHeaderArchive_LT.SetRange("No.", SalesInvoiceLine_LT."Order No.");
                            SalesHeaderArchive_LT.SetRange("BET FN Last Archived Version", true);
                            if SalesHeaderArchive_LT.FindFirst() and
                               not SalesHeaderTemp_PT.Get(SalesHeaderArchive_LT."Document Type", SalesHeaderArchive_LT."No.")
                            then begin
                                SalesHeaderTemp_PT.Init();
                                SalesHeaderTemp_PT.TransferFields(SalesHeaderArchive_LT);
                                SalesHeaderTemp_PT."BET FN Deleted Manually" := true; //KZ Archiv
                                SalesHeaderTemp_PT.Insert();
                            end;
                        until SalesInvoiceLine_LT.Next() = 0
                    else
                        exit(false);
                end;
            DocumentSearch_PT."Document Type"::"Sales Shipment":
                begin
                    SalesHeaderArchive_LT.Reset();
                    SalesHeaderArchive_LT.SetRange("Document Type", SalesHeaderArchive_LT."Document Type"::Order);
                    SalesHeaderArchive_LT.SetRange("No.", DocumentSearch_PT."Order No.");
                    SalesHeaderArchive_LT.SetRange("BET FN Last Archived Version", true);
                    if SalesHeaderArchive_LT.FindFirst() and
                       not SalesHeaderTemp_PT.Get(SalesHeaderArchive_LT."Document Type", SalesHeaderArchive_LT."No.")
                    then begin
                        SalesHeaderTemp_PT.Init();
                        SalesHeaderTemp_PT.TransferFields(SalesHeaderArchive_LT);
                        SalesHeaderTemp_PT."BET FN Deleted Manually" := true; //KZ Archiv
                        SalesHeaderTemp_PT.Insert();
                    end;
                end;
            DocumentSearch_PT."Document Type"::"Whse. Shipment":
                begin
                    WhseShptLine_LT.Reset();
                    WhseShptLine_LT.SetRange("No.", DocumentSearch_PT."Source No.");
                    WhseShptLine_LT.SetRange("Source Type", Database::"Sales Line");
                    WhseShptLine_LT.SetRange("Source Subtype", WhseShptLine_LT."Source Subtype"::"1");
                    if WhseShptLine_LT.Find('-') then
                        repeat
                            SalesHeaderArchive_LT.Reset();
                            SalesHeaderArchive_LT.SetRange("Document Type", SalesHeaderArchive_LT."Document Type"::Order);
                            SalesHeaderArchive_LT.SetRange("No.", WhseShptLine_LT."Source No.");
                            SalesHeaderArchive_LT.SetRange("BET FN Last Archived Version", true);
                            if SalesHeaderArchive_LT.FindFirst() and
                               not SalesHeaderTemp_PT.Get(SalesHeaderArchive_LT."Document Type", SalesHeaderArchive_LT."No.")
                            then begin
                                SalesHeaderTemp_PT.Init();
                                SalesHeaderTemp_PT.TransferFields(SalesHeaderArchive_LT);
                                SalesHeaderTemp_PT."BET FN Deleted Manually" := true; //KZ Archiv
                                SalesHeaderTemp_PT.Insert();
                            end;
                        until WhseShptLine_LT.Next() = 0
                    else
                        exit(false);
                end;
            DocumentSearch_PT."Document Type"::"Posted Whse. Shipment":
                begin
                    PostedWhseShptLine_LT.Reset();
                    PostedWhseShptLine_LT.SetRange("No.", DocumentSearch_PT."Source No.");
                    PostedWhseShptLine_LT.SetRange("Source Type", Database::"Sales Line");
                    PostedWhseShptLine_LT.SetRange("Source Subtype", PostedWhseShptLine_LT."Source Subtype"::"1");
                    if PostedWhseShptLine_LT.Find('-') then
                        repeat
                            SalesHeaderArchive_LT.Reset();
                            SalesHeaderArchive_LT.SetRange("Document Type", SalesHeaderArchive_LT."Document Type"::Order);
                            SalesHeaderArchive_LT.SetRange("No.", PostedWhseShptLine_LT."Source No.");
                            SalesHeaderArchive_LT.SetRange("BET FN Last Archived Version", true);
                            if SalesHeaderArchive_LT.FindFirst() and
                               not SalesHeaderTemp_PT.Get(SalesHeaderArchive_LT."Document Type", SalesHeaderArchive_LT."No.")
                            then begin
                                SalesHeaderTemp_PT.Init();
                                SalesHeaderTemp_PT.TransferFields(SalesHeaderArchive_LT);
                                SalesHeaderTemp_PT."BET FN Deleted Manually" := true; //KZ Archiv
                                SalesHeaderTemp_PT.Insert();
                            end;
                        until PostedWhseShptLine_LT.Next() = 0
                    else
                        exit(false);
                end;

            DocumentSearch_PT."Document Type"::"Cr. Memo", DocumentSearch_PT."Document Type"::"Sales Return Order":
                begin

                    SalesLine_LT.Reset();
                    SalesLine_LT.SetRange("Document Type", DocumentSearch_PT."Source Subtype");
                    SalesLine_LT.SetRange("Document No.", DocumentSearch_PT."Source No.");
                    SalesLine_LT.SetFilter(Type, '<>%1', SalesLine_LT.Type::" ");
                    SalesLine_LT.SetFilter("BET FN Returned Sales Order No", '<>%1', '');
                    if SalesLine_LT.Find('-') then
                        repeat
                            SalesHeaderArchive_LT.Reset();
                            SalesHeaderArchive_LT.SetRange("Document Type", SalesHeaderArchive_LT."Document Type"::Order);
                            SalesHeaderArchive_LT.SetRange("No.", SalesLine_LT."BET FN Returned Sales Order No");
                            SalesHeaderArchive_LT.SetRange("BET FN Last Archived Version", true);
                            if SalesHeaderArchive_LT.FindFirst() and
                               not SalesHeaderTemp_PT.Get(SalesHeaderArchive_LT."Document Type", SalesHeaderArchive_LT."No.")
                            then begin
                                SalesHeaderTemp_PT.Init();
                                SalesHeaderTemp_PT.TransferFields(SalesHeaderArchive_LT);
                                SalesHeaderTemp_PT."BET FN Deleted Manually" := true; //KZ Archiv
                                SalesHeaderTemp_PT.Insert();
                            end;
                        until SalesLine_LT.Next() = 0
                    else
                        exit(false);
                end;

            DocumentSearch_PT."Document Type"::"Posted Cr. Memo":
                begin

                    SalesCrMemoLine_LT.Reset();
                    SalesCrMemoLine_LT.SetRange("Document No.", DocumentSearch_PT."Source No.");
                    SalesCrMemoLine_LT.SetFilter(Type, '<>%1', SalesCrMemoLine_LT.Type::" ");
                    SalesCrMemoLine_LT.SetFilter("BET FN Returned Sales Order No", '<>%1', '');
                    if SalesCrMemoLine_LT.Find('-') then
                        repeat
                            SalesHeaderArchive_LT.Reset();
                            SalesHeaderArchive_LT.SetRange("Document Type", SalesHeaderArchive_LT."Document Type"::Order);
                            SalesHeaderArchive_LT.SetRange("No.", SalesCrMemoLine_LT."BET FN Returned Sales Order No");
                            SalesHeaderArchive_LT.SetRange("BET FN Last Archived Version", true);
                            if SalesHeaderArchive_LT.FindFirst() and
                               not SalesHeaderTemp_PT.Get(SalesHeaderArchive_LT."Document Type", SalesHeaderArchive_LT."No.")
                            then begin
                                SalesHeaderTemp_PT.Init();
                                SalesHeaderTemp_PT.TransferFields(SalesHeaderArchive_LT);
                                SalesHeaderTemp_PT."BET FN Deleted Manually" := true; //KZ Archiv
                                SalesHeaderTemp_PT.Insert();
                            end;

                        until SalesCrMemoLine_LT.Next() = 0
                    else
                        exit(false);
                end;

            DocumentSearch_PT."Document Type"::"Posted Sales Return Order":
                begin

                    ReturnReceiptLine_LT.Reset();
                    ReturnReceiptLine_LT.SetRange("Document No.", DocumentSearch_PT."Source No.");
                    ReturnReceiptLine_LT.SetFilter(Type, '<>%1', ReturnReceiptLine_LT.Type::" ");
                    ReturnReceiptLine_LT.SetFilter("BET FN Returned Sales Order No", '<>%1', '');
                    if ReturnReceiptLine_LT.Find('-') then
                        repeat
                            SalesHeaderArchive_LT.Reset();
                            SalesHeaderArchive_LT.SetRange("Document Type", SalesHeaderArchive_LT."Document Type"::Order);
                            SalesHeaderArchive_LT.SetRange("No.", ReturnReceiptLine_LT."BET FN Returned Sales Order No");
                            SalesHeaderArchive_LT.SetRange("BET FN Last Archived Version", true);
                            if SalesHeaderArchive_LT.FindFirst() and
                               not SalesHeaderTemp_PT.Get(SalesHeaderArchive_LT."Document Type", SalesHeaderArchive_LT."No.")
                            then begin
                                SalesHeaderTemp_PT.Init();
                                SalesHeaderTemp_PT.TransferFields(SalesHeaderArchive_LT);
                                SalesHeaderTemp_PT."BET FN Deleted Manually" := true; //KZ Archiv
                                SalesHeaderTemp_PT.Insert();
                            end;
                        until ReturnReceiptLine_LT.Next() = 0
                    else
                        exit(false);
                end;

        end;

        exit(not SalesHeaderTemp_PT.IsEmpty());
    end;

    [Scope('OnPrem')]
    procedure InsertSalesHeader(var DocumentSearch_PT: Record "BET FN Document Search"; var SalesHeaderTemp_PT: Record "Sales Header" temporary; RootDocNo_P: Code[20]; IsArchive_P: Boolean)
    var
        OrderLbl: Label 'Auftrag %1', Comment = '%1';
        ArchivedOrderLbl: Label 'Arch. Auftrag %1', Comment = '%1';
    begin
        if not IsArchive_P then
            InsertDocumentSearch(RootDocNo_P,
                                 DocumentSearch_PT."Document Type"::"Sales Order",
                                 DocumentSearch_PT."Entry No." + 1,
                                 Indentation_G + 1,
                                 Database::"Sales Header", //!!!
                                 SalesHeaderTemp_PT."Document Type".AsInteger(),
                                 SalesHeaderTemp_PT."No.",
                                 CopyStr(StrSubstNo(OrderLbl, SalesHeaderTemp_PT."No."), 1, 80), //!!!
                                 SalesHeaderTemp_PT."No.",
                                 DocumentSearch_PT."Destination Type"::Customer,
                                 SalesHeaderTemp_PT."Sell-to Customer No.",
                                 SalesHeaderTemp_PT."Sell-to Customer Name",
                                 false,
                                 0,
                                 0D,
                                 DocumentSearch_PT
                                 )
        else
            InsertDocumentSearch(RootDocNo_P,
                                 DocumentSearch_PT."Document Type"::"Sales Order",
                                 DocumentSearch_PT."Entry No." + 1,
                                 Indentation_G + 1,
                                 Database::"Sales Header Archive",
                                 SalesHeaderTemp_PT."Document Type".AsInteger(),
                                 SalesHeaderTemp_PT."No.",
                                 CopyStr(StrSubstNo(ArchivedOrderLbl, SalesHeaderTemp_PT."No."), 1, 80), //!!!
                                 SalesHeaderTemp_PT."No.",
                                 DocumentSearch_PT."Destination Type"::Customer,
                                 SalesHeaderTemp_PT."Sell-to Customer No.",
                                 SalesHeaderTemp_PT."Sell-to Customer Name",
                                 false,
                                 0,
                                 0D,
                                 DocumentSearch_PT
                                 );
    end;

    [Scope('OnPrem')]
    procedure SetInclArchiv(InclArchiv_P: Boolean)
    begin
        InclArchiv_G := InclArchiv_P;
    end;

    local procedure PreSearchPurchDocuments(var DocumentSearch_PT: Record "BET FN Document Search")
    var
        PurchHeader_LT: Record "Purchase Header";
        PurchaseHeaderArchive_LT: Record "Purchase Header Archive";
        PurchInvHeader_LT: Record "Purch. Inv. Header";
        PurchRcptHeader_LT: Record "Purch. Rcpt. Header";
        WhseRcptHeader_LT: Record "Warehouse Receipt Header";
        PostedWhseRcptHeader_LT: Record "Posted Whse. Receipt Header";
        AdviceHeader_LT: Record "BET FN Advice Header";
        PostedAdviceHeader_LT: Record "BET FN Posted Advice Header";
        PurchCrMemoHeader_LT: Record "Purch. Cr. Memo Hdr.";
        ReturnShipmentHeader_LT: Record "Return Shipment Header";
        Found_L: Boolean;
        MaxCount_L: Integer;
    begin

        //Purch. Orders...
        Found_L := false;
        PurchHeader_LT.Reset();
        PurchHeader_LT.SetRange("Document Type", PurchHeader_LT."Document Type"::Order);
        if DocumentSearch_PT.GetFilter("Document No. Filter") <> '' then
            PurchHeader_LT.SetFilter("No.", GetFilterString(DocumentSearch_PT.GetFilter("Document No. Filter")));

        if DocumentSearch_PT.GetFilter("Document Date Filter") <> '' then
            PurchHeader_LT.SetFilter("Document Date", DocumentSearch_PT.GetFilter("Document Date Filter"));

        if DocumentSearch_PT.GetFilter("Vendor No. Filter") <> '' then
            PurchHeader_LT.SetFilter("Buy-from Vendor No.", GetFilterString(DocumentSearch_PT.GetFilter("Vendor No. Filter")));

        if DocumentSearch_PT.GetFilter("Season Filter") <> '' then
            PurchHeader_LT.SetFilter("BET FN Order Season", GetFilterString(DocumentSearch_PT.GetFilter("Season Filter")));

        if DocumentSearch_PT.GetFilter("Vendor Shipment No. Filter") <> '' then // ML THK 17.04.12
            PurchHeader_LT.SetFilter("Vendor Shipment No.", GetFilterString(DocumentSearch_PT.GetFilter("Vendor Shipment No. Filter")));

        if DocumentSearch_PT.GetFilter("Vendor Invoice No. Filter") <> '' then // ML THK 17.04.12
            PurchHeader_LT.SetFilter("Vendor Invoice No.", GetFilterString(DocumentSearch_PT.GetFilter("Vendor Invoice No. Filter")));

        Window_G.Update(4, FilteringPurchaseOrdersLbl);
        if PurchHeader_LT.FindSet() then begin
            Total_G := PurchHeader_LT.Count();
            Count_G := 0;

            repeat
                if not DocumentSearch_PT.Get(PurchHeader_LT."No.", 0) then
                    if DetailSearchPurchOrders(DocumentSearch_PT, PurchHeader_LT) then begin
                        MaxCount_L += 1;
                        if not Found_L then
                            Found_L := true;
                    end;
                Count_G += 1;
                Window_G.Update(2, Round(Count_G / Total_G * 10000, 1));
            until (PurchHeader_LT.Next() = 0) or
                  ((MaxCount_L = MaxNoOfEntries_G) and (MaxNoOfEntries_G <> 0));
        end;
        //...Purch. Order

        if InclArchiv_G then begin
            //Archived Purch. Orders...
            PurchaseHeaderArchive_LT.Reset();
            PurchaseHeaderArchive_LT.SetRange("Document Type", PurchaseHeaderArchive_LT."Document Type"::Order);
            PurchaseHeaderArchive_LT.SetRange("BET FN Last Archived Version", true);
            if DocumentSearch_PT.GetFilter("Document No. Filter") <> '' then
                PurchaseHeaderArchive_LT.SetFilter("No.", GetFilterString(DocumentSearch_PT.GetFilter("Document No. Filter")));

            if DocumentSearch_PT.GetFilter("Document Date Filter") <> '' then
                PurchaseHeaderArchive_LT.SetFilter("Document Date", DocumentSearch_PT.GetFilter("Document Date Filter"));

            if DocumentSearch_PT.GetFilter("Vendor No. Filter") <> '' then
                PurchaseHeaderArchive_LT.SetFilter("Buy-from Vendor No.", GetFilterString(DocumentSearch_PT.GetFilter("Vendor No. Filter")));

            if DocumentSearch_PT.GetFilter("Season Filter") <> '' then
                PurchaseHeaderArchive_LT.SetFilter("BET FN Order Season", GetFilterString(DocumentSearch_PT.GetFilter("Season Filter")));

            if DocumentSearch_PT.GetFilter("Vendor Shipment No. Filter") <> '' then
                PurchHeader_LT.SetFilter("Vendor Shipment No.", GetFilterString(DocumentSearch_PT.GetFilter("Vendor Shipment No. Filter")));

            if DocumentSearch_PT.GetFilter("Vendor Invoice No. Filter") <> '' then
                PurchHeader_LT.SetFilter("Vendor Invoice No.", GetFilterString(DocumentSearch_PT.GetFilter("Vendor Invoice No. Filter")));

            Window_G.Update(4, FilteringArchivedPurchaseOrdersLbl);
            if PurchaseHeaderArchive_LT.FindSet() then begin
                Total_G := PurchaseHeaderArchive_LT.Count();
                Count_G := 0;

                repeat
                    if not DocumentSearch_PT.Get(PurchaseHeaderArchive_LT."No.", 0) then
                        if DetailSearchArchPurchOrders(DocumentSearch_PT, PurchaseHeaderArchive_LT) then begin
                            MaxCount_L += 1;
                            if not Found_L then
                                Found_L := true;
                        end;
                    Count_G += 1;
                    Window_G.Update(2, Round(Count_G / Total_G * 10000, 1));
                until (PurchaseHeaderArchive_LT.Next() = 0) or
                      ((MaxCount_L = MaxNoOfEntries_G) and (MaxNoOfEntries_G <> 0));
            end;
            //...Arch. Purch. Orders
        end;

        if Found_L then begin
            Window_G.Close();
            exit;
        end;

        //Purch. Invoice...
        Found_L := false;
        PurchHeader_LT.Reset();
        PurchHeader_LT.SetRange("Document Type", PurchHeader_LT."Document Type"::Invoice);
        if DocumentSearch_PT.GetFilter("Document No. Filter") <> '' then
            PurchHeader_LT.SetFilter("No.", GetFilterString(DocumentSearch_PT.GetFilter("Document No. Filter")));

        if DocumentSearch_PT.GetFilter("Document Date Filter") <> '' then
            PurchHeader_LT.SetFilter("Document Date", DocumentSearch_PT.GetFilter("Document Date Filter"));

        if DocumentSearch_PT.GetFilter("Vendor No. Filter") <> '' then
            PurchHeader_LT.SetFilter("Buy-from Vendor No.", GetFilterString(DocumentSearch_PT.GetFilter("Vendor No. Filter")));

        if DocumentSearch_PT.GetFilter("Season Filter") <> '' then
            PurchHeader_LT.SetFilter("BET FN Order Season", GetFilterString(DocumentSearch_PT.GetFilter("Season Filter")));

        if DocumentSearch_PT.GetFilter("Vendor Invoice No. Filter") <> '' then
            PurchHeader_LT.SetFilter("Vendor Invoice No.", GetFilterString(DocumentSearch_PT.GetFilter("Vendor Invoice No. Filter")));

        Window_G.Update(4, FilteringPurchaseInvoicesLbl);
        if PurchHeader_LT.FindSet() then begin
            Total_G := PurchHeader_LT.Count();
            Count_G := 0;

            repeat
                if not DocumentSearch_PT.Get(PurchHeader_LT."No.", 0) then
                    if DetailSearchPurchInvoices(DocumentSearch_PT, PurchHeader_LT) then begin
                        MaxCount_L += 1;
                        if not Found_L then
                            Found_L := true;
                    end;
                Count_G += 1;
                Window_G.Update(2, Round(Count_G / Total_G * 10000, 1));
            until (PurchHeader_LT.Next() = 0) or
                  ((MaxCount_L = MaxNoOfEntries_G) and (MaxNoOfEntries_G <> 0));
        end;

        if Found_L then begin
            Window_G.Close();
            exit;
        end;
        //...Purch. Invoice

        //Posted Purch. Invoices...
        Found_L := false;
        PurchInvHeader_LT.Reset();
        if DocumentSearch_PT.GetFilter("Document No. Filter") <> '' then
            PurchInvHeader_LT.SetFilter("No.", GetFilterString(DocumentSearch_PT.GetFilter("Document No. Filter")));

        if DocumentSearch_PT.GetFilter("Document Date Filter") <> '' then
            PurchInvHeader_LT.SetFilter("Document Date", DocumentSearch_PT.GetFilter("Document Date Filter"));

        if DocumentSearch_PT.GetFilter("Vendor No. Filter") <> '' then
            PurchInvHeader_LT.SetFilter("Buy-from Vendor No.", GetFilterString(DocumentSearch_PT.GetFilter("Vendor No. Filter")));

        if DocumentSearch_PT.GetFilter("Season Filter") <> '' then
            PurchInvHeader_LT.SetFilter("BET FN Order Season", GetFilterString(DocumentSearch_PT.GetFilter("Season Filter")));

        if DocumentSearch_PT.GetFilter("Vendor Invoice No. Filter") <> '' then
            PurchInvHeader_LT.SetFilter("Vendor Invoice No.", GetFilterString(DocumentSearch_PT.GetFilter("Vendor Invoice No. Filter")));

        Window_G.Update(4, FilteringPostedPurchaseInvoicesLbl);
        if PurchInvHeader_LT.FindSet() then begin
            Total_G := PurchInvHeader_LT.Count();
            Count_G := 0;

            repeat
                if not DocumentSearch_PT.Get(PurchInvHeader_LT."No.", 0) then
                    if DetailSearchPostedPInvoices(DocumentSearch_PT, PurchInvHeader_LT) then begin
                        MaxCount_L += 1;
                        if not Found_L then
                            Found_L := true;
                    end;
                Count_G += 1;
                Window_G.Update(2, Round(Count_G / Total_G * 10000, 1));
            until (PurchInvHeader_LT.Next() = 0) or
                  ((MaxCount_L = MaxNoOfEntries_G) and (MaxNoOfEntries_G <> 0));
        end;

        if Found_L then begin
            Window_G.Close();
            exit;
        end;
        //...Posted Purch. Invoices

        //Purch. Receipts...
        Found_L := false;
        PurchRcptHeader_LT.Reset();
        if DocumentSearch_PT.GetFilter("Document No. Filter") <> '' then
            PurchRcptHeader_LT.SetFilter("No.", GetFilterString(DocumentSearch_PT.GetFilter("Document No. Filter")));

        if DocumentSearch_PT.GetFilter("Document Date Filter") <> '' then
            PurchRcptHeader_LT.SetFilter("Expected Receipt Date", DocumentSearch_PT.GetFilter("Document Date Filter"));

        if DocumentSearch_PT.GetFilter("Vendor No. Filter") <> '' then
            PurchRcptHeader_LT.SetFilter("Buy-from Vendor No.", GetFilterString(DocumentSearch_PT.GetFilter("Vendor No. Filter")));

        if DocumentSearch_PT.GetFilter("Season Filter") <> '' then
            PurchRcptHeader_LT.SetFilter("BET FN Order Season", GetFilterString(DocumentSearch_PT.GetFilter("Season Filter")));

        if DocumentSearch_PT.GetFilter("Vendor Shipment No. Filter") <> '' then
            PurchRcptHeader_LT.SetFilter("Vendor Shipment No.", GetFilterString(DocumentSearch_PT.GetFilter("Vendor Shipment No. Filter")));

        if DocumentSearch_PT.GetFilter("Vendor Invoice No. Filter") <> '' then
            PurchRcptHeader_LT.SetFilter("BET FN Vendor Invoice No", GetFilterString(DocumentSearch_PT.GetFilter("Vendor Invoice No. Filter")));

        Window_G.Update(4, FilteringPurchaseReceiptsLbl);
        if PurchRcptHeader_LT.FindSet() then begin
            Total_G := PurchRcptHeader_LT.Count();
            Count_G := 0;

            repeat
                if not DocumentSearch_PT.Get(PurchRcptHeader_LT."No.", 0) then
                    if DetailSearchPurchRcpts(DocumentSearch_PT, PurchRcptHeader_LT) then begin
                        MaxCount_L += 1;
                        if not Found_L then
                            Found_L := true;
                    end;
                Count_G += 1;
                Window_G.Update(2, Round(Count_G / Total_G * 10000, 1));
            until (PurchRcptHeader_LT.Next() = 0) or
                  ((MaxCount_L = MaxNoOfEntries_G) and (MaxNoOfEntries_G <> 0));
        end;

        if Found_L then begin
            Window_G.Close();
            exit;
        end;
        //...Purch. Receipts

        //Warehouse Receipts...
        Found_L := false;
        WhseRcptHeader_LT.Reset();
        if DocumentSearch_PT.GetFilter("Document No. Filter") <> '' then
            WhseRcptHeader_LT.SetFilter("No.", GetFilterString(DocumentSearch_PT.GetFilter("Document No. Filter")));

        if DocumentSearch_PT.GetFilter("Document Date Filter") <> '' then
            WhseRcptHeader_LT.SetFilter("BET FN Expected Receipt Date", DocumentSearch_PT.GetFilter("Document Date Filter"));

        if DocumentSearch_PT.GetFilter("Vendor No. Filter") <> '' then
            WhseRcptHeader_LT.SetFilter("BET FN Vendor No", GetFilterString(DocumentSearch_PT.GetFilter("Vendor No. Filter")));

        if DocumentSearch_PT.GetFilter("Vendor Shipment No. Filter") <> '' then
            WhseRcptHeader_LT.SetFilter("Vendor Shipment No.", GetFilterString(DocumentSearch_PT.GetFilter("Vendor Shipment No. Filter")));

        if DocumentSearch_PT.GetFilter("Vendor Invoice No. Filter") <> '' then
            WhseRcptHeader_LT.SetFilter("BET FN Vendor Invoice No", GetFilterString(DocumentSearch_PT.GetFilter("Vendor Invoice No. Filter")));

        Window_G.Update(4, FilteringWarehouseReceiptsLbl);
        if WhseRcptHeader_LT.FindSet() then begin
            Total_G := WhseRcptHeader_LT.Count();
            Count_G := 0;

            repeat
                if not DocumentSearch_PT.Get(WhseRcptHeader_LT."No.", 0) then
                    if DetailSearchWhseRcpts(DocumentSearch_PT, WhseRcptHeader_LT) then begin
                        MaxCount_L += 1;
                        if not Found_L then
                            Found_L := true;
                    end;
                Count_G += 1;
                Window_G.Update(2, Round(Count_G / Total_G * 10000, 1));
            until (WhseRcptHeader_LT.Next() = 0) or
                  ((MaxCount_L = MaxNoOfEntries_G) and (MaxNoOfEntries_G <> 0));
        end;

        if Found_L then begin
            Window_G.Close();
            exit;
        end;
        //...Warehouse Receipts

        //Posted Warehouse Receipts...
        Found_L := false;
        PostedWhseRcptHeader_LT.Reset();
        if DocumentSearch_PT.GetFilter("Document No. Filter") <> '' then begin
            PostedWhseRcptHeader_LT.SetFilter("Whse. Receipt No.", GetFilterString(DocumentSearch_PT.GetFilter("Document No. Filter")));
            if PostedWhseRcptHeader_LT.IsEmpty() then begin
                PostedWhseRcptHeader_LT.SetRange("Whse. Receipt No.");
                PostedWhseRcptHeader_LT.SetFilter("No.", GetFilterString(DocumentSearch_PT.GetFilter("Document No. Filter")));
            end;
        end;
        if DocumentSearch_PT.GetFilter("Document Date Filter") <> '' then
            PostedWhseRcptHeader_LT.SetFilter("BET FN Expected Receipt Date", DocumentSearch_PT.GetFilter("Document Date Filter"));

        if DocumentSearch_PT.GetFilter("Vendor No. Filter") <> '' then
            PostedWhseRcptHeader_LT.SetFilter("BET FN Vendor No", GetFilterString(DocumentSearch_PT.GetFilter("Vendor No. Filter")));

        if DocumentSearch_PT.GetFilter("Vendor Shipment No. Filter") <> '' then
            PostedWhseRcptHeader_LT.SetFilter("Vendor Shipment No.", GetFilterString(DocumentSearch_PT.GetFilter("Vendor Shipment No. Filter")));

        if DocumentSearch_PT.GetFilter("Vendor Invoice No. Filter") <> '' then
            PostedWhseRcptHeader_LT.SetFilter("BET FN Vendor Invoice No", GetFilterString(DocumentSearch_PT.GetFilter("Vendor Invoice No. Filter")));

        Window_G.Update(4, FilteringPostedWarehouseReceiptsLbl);
        if PostedWhseRcptHeader_LT.FindSet() then begin
            Total_G := PostedWhseRcptHeader_LT.Count();
            Count_G := 0;

            repeat
                if not DocumentSearch_PT.Get(PostedWhseRcptHeader_LT."No.", 0) then
                    if DetailSearchPostedWhseRcpts(DocumentSearch_PT, PostedWhseRcptHeader_LT) then begin
                        MaxCount_L += 1;
                        if not Found_L then
                            Found_L := true;
                    end;
                Count_G += 1;
                Window_G.Update(2, Round(Count_G / Total_G * 10000, 1));
            until (PostedWhseRcptHeader_LT.Next() = 0) or
                  ((MaxCount_L = MaxNoOfEntries_G) and (MaxNoOfEntries_G <> 0));
        end;

        if Found_L then begin
            Window_G.Close();
            exit;
        end;
        //...Posted Warehouse Receipts

        //Advice...
        Found_L := false;
        AdviceHeader_LT.Reset();
        if DocumentSearch_PT.GetFilter("Document No. Filter") <> '' then
            AdviceHeader_LT.SetFilter("No.", GetFilterString(DocumentSearch_PT.GetFilter("Document No. Filter")));

        if DocumentSearch_PT.GetFilter("Document Date Filter") <> '' then
            AdviceHeader_LT.SetFilter("Expected Receipt Date", DocumentSearch_PT.GetFilter("Document Date Filter"));

        if DocumentSearch_PT.GetFilter("Vendor No. Filter") <> '' then
            AdviceHeader_LT.SetFilter("Buy-from Vendor No.", GetFilterString(DocumentSearch_PT.GetFilter("Vendor No. Filter")));

        if DocumentSearch_PT.GetFilter("Location Filter") <> '' then
            AdviceHeader_LT.SetFilter("Target Location Code", DocumentSearch_PT.GetFilter("Location Filter"));
        if DocumentSearch_PT.GetFilter("Vendor Shipment No. Filter") <> '' then
            AdviceHeader_LT.SetFilter("Vendor Shipment No.", GetFilterString(DocumentSearch_PT.GetFilter("Vendor Shipment No. Filter")));

        if DocumentSearch_PT.GetFilter("Vendor Invoice No. Filter") <> '' then
            AdviceHeader_LT.SetFilter("Vendor Invoice No.", GetFilterString(DocumentSearch_PT.GetFilter("Vendor Invoice No. Filter")));

        Window_G.Update(4, FilteringAdvicesNotesLbl);
        if AdviceHeader_LT.FindSet() then begin
            Total_G := AdviceHeader_LT.Count();
            Count_G := 0;

            repeat
                if not DocumentSearch_PT.Get(AdviceHeader_LT."No.", 0) then
                    if DetailSearchAdvice(DocumentSearch_PT, AdviceHeader_LT) then begin
                        MaxCount_L += 1;
                        if not Found_L then
                            Found_L := true;
                    end;
                Count_G += 1;
                Window_G.Update(2, Round(Count_G / Total_G * 10000, 1));
            until (AdviceHeader_LT.Next() = 0) or
                  ((MaxCount_L = MaxNoOfEntries_G) and (MaxNoOfEntries_G <> 0));
        end;

        if Found_L then begin
            Window_G.Close();
            exit;
        end;
        //...Advice

        //Posted Advice...
        Found_L := false;
        PostedAdviceHeader_LT.Reset();
        if DocumentSearch_PT.GetFilter("Document No. Filter") <> '' then
            PostedAdviceHeader_LT.SetFilter("No.", GetFilterString(DocumentSearch_PT.GetFilter("Document No. Filter")));

        if DocumentSearch_PT.GetFilter("Document Date Filter") <> '' then
            PostedAdviceHeader_LT.SetFilter("Expected Receipt Date", DocumentSearch_PT.GetFilter("Document Date Filter"));

        if DocumentSearch_PT.GetFilter("Vendor No. Filter") <> '' then
            PostedAdviceHeader_LT.SetFilter("Buy-from Vendor No.", GetFilterString(DocumentSearch_PT.GetFilter("Vendor No. Filter")));

        if DocumentSearch_PT.GetFilter("Vendor Shipment No. Filter") <> '' then
            PostedAdviceHeader_LT.SetFilter("Vendor Shipment No.", GetFilterString(DocumentSearch_PT.GetFilter("Vendor Shipment No. Filter")));

        if DocumentSearch_PT.GetFilter("Vendor Invoice No. Filter") <> '' then
            PostedAdviceHeader_LT.SetFilter("Vendor Invoice No.", GetFilterString(DocumentSearch_PT.GetFilter("Vendor Invoice No. Filter")));

        /* ML THK 13.04.12
        IF SearchTable_PT.GETFILTER("Season Filter") <> '' then begin
          PostedAdviceHeader_LT.SetFilter("Order Season",GetFilterString(SearchTable_PT.GETFILTER("Season Filter")));
        end;
        */

        if DocumentSearch_PT.GetFilter("Location Filter") <> '' then
            PostedAdviceHeader_LT.SetFilter("Target Location Code", DocumentSearch_PT.GetFilter("Location Filter"));

        Window_G.Update(4, FilteringPostedAdviceNotesLbl);
        if PostedAdviceHeader_LT.FindSet() then begin
            Total_G := PostedAdviceHeader_LT.Count();
            Count_G := 0;

            repeat
                if not DocumentSearch_PT.Get(PostedAdviceHeader_LT."No.", 0) then
                    if DetailSearchPostedAdvice(DocumentSearch_PT, PostedAdviceHeader_LT) then begin
                        MaxCount_L += 1;
                        if not Found_L then
                            Found_L := true;
                    end;
                Count_G += 1;
                Window_G.Update(2, Round(Count_G / Total_G * 10000, 1));
            until (PostedAdviceHeader_LT.Next() = 0) or
                  ((MaxCount_L = MaxNoOfEntries_G) and (MaxNoOfEntries_G <> 0));
        end;

        if Found_L then begin
            Window_G.Close();
            exit;
        end;
        //...Posted Advice

        //Purch. Return Orders...
        Found_L := false;
        PurchHeader_LT.Reset();
        PurchHeader_LT.SetRange("Document Type", PurchHeader_LT."Document Type"::"Return Order");
        if DocumentSearch_PT.GetFilter("Document No. Filter") <> '' then
            PurchHeader_LT.SetFilter("No.", GetFilterString(DocumentSearch_PT.GetFilter("Document No. Filter")));

        if DocumentSearch_PT.GetFilter("Document Date Filter") <> '' then
            PurchHeader_LT.SetFilter("Document Date", DocumentSearch_PT.GetFilter("Document Date Filter"));

        if DocumentSearch_PT.GetFilter("Vendor No. Filter") <> '' then
            PurchHeader_LT.SetFilter("Buy-from Vendor No.", GetFilterString(DocumentSearch_PT.GetFilter("Vendor No. Filter")));

        if DocumentSearch_PT.GetFilter("Season Filter") <> '' then
            PurchHeader_LT.SetFilter("BET FN Order Season", GetFilterString(DocumentSearch_PT.GetFilter("Season Filter")));

        Window_G.Update(4, FilteringPurchaseCreditMemosLbl);
        if PurchHeader_LT.FindSet() then begin
            Total_G := PurchHeader_LT.Count();
            Count_G := 0;

            repeat
                if not DocumentSearch_PT.Get(PurchHeader_LT."No.", 0) then
                    if DetailSearchPurchReturnOrders(DocumentSearch_PT, PurchHeader_LT) then begin
                        MaxCount_L += 1;
                        if not Found_L then
                            Found_L := true;
                    end;
                Count_G += 1;
                Window_G.Update(2, Round(Count_G / Total_G * 10000, 1));
            until (PurchHeader_LT.Next() = 0) or
                  ((MaxCount_L = MaxNoOfEntries_G) and (MaxNoOfEntries_G <> 0));
        end;

        if Found_L then begin
            Window_G.Close();
            exit;
        end;
        //...Purch. Return Order

        //Posted Purch. Return Order...
        Found_L := false;
        ReturnShipmentHeader_LT.Reset();
        if DocumentSearch_PT.GetFilter("Document No. Filter") <> '' then
            ReturnShipmentHeader_LT.SetFilter("No.", GetFilterString(DocumentSearch_PT.GetFilter("Document No. Filter")));

        if DocumentSearch_PT.GetFilter("Document Date Filter") <> '' then
            ReturnShipmentHeader_LT.SetFilter("Document Date", DocumentSearch_PT.GetFilter("Document Date Filter"));

        if DocumentSearch_PT.GetFilter("Vendor No. Filter") <> '' then
            ReturnShipmentHeader_LT.SetFilter("Buy-from Vendor No.", GetFilterString(DocumentSearch_PT.GetFilter("Vendor No. Filter")));

        if DocumentSearch_PT.GetFilter("Season Filter") <> '' then
            ReturnShipmentHeader_LT.SetFilter("BET FN Order Season", GetFilterString(DocumentSearch_PT.GetFilter("Season Filter")));

        Window_G.Update(4, FilteringPostedPurchaseCreditMemosLbl);
        if ReturnShipmentHeader_LT.FindSet() then begin
            Total_G := ReturnShipmentHeader_LT.Count();
            Count_G := 0;

            repeat
                if not DocumentSearch_PT.Get(ReturnShipmentHeader_LT."No.", 0) then
                    if DetailSearchPostedPurchReturnOrders(DocumentSearch_PT, ReturnShipmentHeader_LT) then begin
                        MaxCount_L += 1;
                        if not Found_L then
                            Found_L := true;
                    end;
                Count_G += 1;
                Window_G.Update(2, Round(Count_G / Total_G * 10000, 1));
            until (ReturnShipmentHeader_LT.Next() = 0) or
                  ((MaxCount_L = MaxNoOfEntries_G) and (MaxNoOfEntries_G <> 0));
        end;

        if Found_L then begin
            Window_G.Close();
            exit;
        end;
        //...Posted Purch. Return Order

        //Purch. Credit Memos...
        Found_L := false;
        PurchHeader_LT.Reset();
        PurchHeader_LT.SetRange("Document Type", PurchHeader_LT."Document Type"::"Credit Memo");
        if DocumentSearch_PT.GetFilter("Document No. Filter") <> '' then
            PurchHeader_LT.SetFilter("No.", GetFilterString(DocumentSearch_PT.GetFilter("Document No. Filter")));

        if DocumentSearch_PT.GetFilter("Document Date Filter") <> '' then
            PurchHeader_LT.SetFilter("Document Date", DocumentSearch_PT.GetFilter("Document Date Filter"));

        if DocumentSearch_PT.GetFilter("Vendor No. Filter") <> '' then
            PurchHeader_LT.SetFilter("Buy-from Vendor No.", GetFilterString(DocumentSearch_PT.GetFilter("Vendor No. Filter")));

        if DocumentSearch_PT.GetFilter("Season Filter") <> '' then
            PurchHeader_LT.SetFilter("BET FN Order Season", GetFilterString(DocumentSearch_PT.GetFilter("Season Filter")));

        Window_G.Update(4, FilteringPurchaseCreditMemosLbl);
        if PurchHeader_LT.FindSet() then begin
            Total_G := PurchHeader_LT.Count();
            Count_G := 0;

            repeat
                if not DocumentSearch_PT.Get(PurchHeader_LT."No.", 0) then
                    if DetailSearchPurchCrMemos(DocumentSearch_PT, PurchHeader_LT) then begin
                        MaxCount_L += 1;
                        if not Found_L then
                            Found_L := true;
                    end;
                Count_G += 1;
                Window_G.Update(2, Round(Count_G / Total_G * 10000, 1));
            until (PurchHeader_LT.Next() = 0) or
                  ((MaxCount_L = MaxNoOfEntries_G) and (MaxNoOfEntries_G <> 0));
        end;

        if Found_L then begin
            Window_G.Close();
            exit;
        end;
        //...Purch. Credit Memos

        //Posted Purch. Credit Memos...
        Found_L := false;
        PurchCrMemoHeader_LT.Reset();
        if DocumentSearch_PT.GetFilter("Document No. Filter") <> '' then
            PurchCrMemoHeader_LT.SetFilter("No.", GetFilterString(DocumentSearch_PT.GetFilter("Document No. Filter")));

        if DocumentSearch_PT.GetFilter("Document Date Filter") <> '' then
            PurchCrMemoHeader_LT.SetFilter("Document Date", DocumentSearch_PT.GetFilter("Document Date Filter"));

        if DocumentSearch_PT.GetFilter("Vendor No. Filter") <> '' then
            PurchCrMemoHeader_LT.SetFilter("Buy-from Vendor No.", GetFilterString(DocumentSearch_PT.GetFilter("Vendor No. Filter")));

        if DocumentSearch_PT.GetFilter("Season Filter") <> '' then
            PurchCrMemoHeader_LT.SetFilter("BET FN Order Season", GetFilterString(DocumentSearch_PT.GetFilter("Season Filter")));

        Window_G.Update(4, FilteringPostedPurchaseCreditMemosLbl);
        if PurchCrMemoHeader_LT.FindSet() then begin
            Total_G := PurchCrMemoHeader_LT.Count();
            Count_G := 0;

            repeat
                if not DocumentSearch_PT.Get(PurchCrMemoHeader_LT."No.", 0) then
                    if DetailSearchPostedPurchCrMemos(DocumentSearch_PT, PurchCrMemoHeader_LT) then begin
                        MaxCount_L += 1;
                        if not Found_L then
                            Found_L := true;
                    end;
                Count_G += 1;
                Window_G.Update(2, Round(Count_G / Total_G * 10000, 1));
            until (PurchCrMemoHeader_LT.Next() = 0) or
                  ((MaxCount_L = MaxNoOfEntries_G) and (MaxNoOfEntries_G <> 0));
        end;

        if Found_L then begin
            Window_G.Close();
            exit;
        end;
        //...Posted Purch. Credit Memos
        Window_G.Close();

    end;

    local procedure DetailSearchPurchOrders(var DocumentSearch_PT: Record "BET FN Document Search"; PurchHeader_PT: Record "Purchase Header"): Boolean
    var
        PurchLine_LT: Record "Purchase Line";
        Copy_L: Boolean;
        PurchaseOrderLbl: Label 'Purchase Order %1', Comment = '%1';
    begin
        Copy_L := true;

        //Detaillierte Ausschlusskriterien:
        if Copy_L then begin
            PurchLine_LT.Reset();
            PurchLine_LT.SetRange("Document Type", PurchHeader_PT."Document Type");
            PurchLine_LT.SetFilter("Document No.", PurchHeader_PT."No.");
            if DocumentSearch_PT.GetFilter("Location Filter") <> '' then
                PurchLine_LT.SetFilter("Location Code", GetFilterString(DocumentSearch_PT.GetFilter("Location Filter")));

            if DocumentSearch_PT.GetFilter("Item No. Filter") <> '' then
                PurchLine_LT.SetRange(Type, PurchLine_LT.Type::Item);
            PurchLine_LT.SetFilter("No.", GetFilterString(DocumentSearch_PT.GetFilter("Item No. Filter")));

            Copy_L := not PurchLine_LT.IsEmpty();
        end;

        Window_G.Update(4, GettingPurchaseOrdersLbl);

        if Copy_L then begin

            InsertDocumentSearch(PurchHeader_PT."No.",
                                 DocumentSearch_PT."Document Type"::"Purch. Order",
                                 0,
                                 Indentation_G,
                                 Database::"Purchase Header",
                                 PurchHeader_PT."Document Type".AsInteger(),
                                 PurchHeader_PT."No.",
                                 CopyStr(StrSubstNo(PurchaseOrderLbl, PurchHeader_PT."No."), 1, 80),
                                 PurchHeader_PT."No.",
                                 DocumentSearch_PT."Destination Type"::Vendor,
                                 PurchHeader_PT."Buy-from Vendor No.",
                                 PurchHeader_PT."Buy-from Vendor Name",
                                 true,
                                 0,
                                 0D,
                                 DocumentSearch_PT
                                 );

            GetAssignedPurchDocuments(PurchHeader_PT,
                                      DocumentSearch_PT."Entry No.",
                                      DocumentSearch_PT,
                                      DocumentSearch_PT."Document No.",
                                      Indentation_G);
        end;

        exit(Copy_L);
    end;

    local procedure DetailSearchArchPurchOrders(var DocumentSearch_PT: Record "BET FN Document Search"; PurchaseHeaderArchive_PT: Record "Purchase Header Archive"): Boolean
    var
        TempPurchHeader_LTT: Record "Purchase Header" temporary;
        PurchLine_LT: Record "Purchase Line Archive";
        Copy_L: Boolean;
        ArchivedPurchaseOrderLbl: Label 'Arch. purchase Order %1', Comment = '%1';
    begin
        Copy_L := true;

        //Detaillierte Ausschlusskriterien:
        if Copy_L then begin
            PurchLine_LT.Reset();
            PurchLine_LT.SetRange("Document Type", PurchaseHeaderArchive_PT."Document Type");
            PurchLine_LT.SetFilter("Document No.", PurchaseHeaderArchive_PT."No.");
            PurchLine_LT.SetRange("BET FN Last Archived Version", true);
            if DocumentSearch_PT.GetFilter("Location Filter") <> '' then
                PurchLine_LT.SetFilter("Location Code", GetFilterString(DocumentSearch_PT.GetFilter("Location Filter")));

            if DocumentSearch_PT.GetFilter("Item No. Filter") <> '' then begin
                PurchLine_LT.SetRange(Type, PurchLine_LT.Type::Item);
                PurchLine_LT.SetFilter("No.", GetFilterString(DocumentSearch_PT.GetFilter("Item No. Filter")));
            end;

            Copy_L := not PurchLine_LT.IsEmpty();
        end;

        Window_G.Update(4, GettingArchivedPurchaseOrdersLbl);

        if Copy_L then begin

            InsertDocumentSearch(PurchaseHeaderArchive_PT."No.",
                                 DocumentSearch_PT."Document Type"::"Arch. Purch. Order",
                                 0,
                                 Indentation_G,
                                 Database::"Purchase Header",
                                 PurchaseHeaderArchive_PT."Document Type".AsInteger(),
                                 PurchaseHeaderArchive_PT."No.",
                                 CopyStr(StrSubstNo(ArchivedPurchaseOrderLbl, PurchaseHeaderArchive_PT."No."), 1, 80),
                                 PurchaseHeaderArchive_PT."No.",
                                 DocumentSearch_PT."Destination Type"::Vendor,
                                 PurchaseHeaderArchive_PT."Buy-from Vendor No.",
                                 PurchaseHeaderArchive_PT."Buy-from Vendor Name",
                                 true,
                                 0,
                                 0D,
                                 DocumentSearch_PT
                                 );


            TempPurchHeader_LTT.Init();
            TempPurchHeader_LTT.TransferFields(PurchaseHeaderArchive_PT);
            GetAssignedPurchDocuments(TempPurchHeader_LTT,
                                      DocumentSearch_PT."Entry No.",
                                      DocumentSearch_PT,
                                      DocumentSearch_PT."Document No.",
                                      Indentation_G);
        end;

        exit(Copy_L);
    end;

    local procedure DetailSearchPurchInvoices(var DocumentSearch_PT: Record "BET FN Document Search"; PurchHeader_PT: Record "Purchase Header"): Boolean
    var
        PurchLine_LT: Record "Purchase Line";
        TempPurchHeader_LTT: Record "Purchase Header" temporary;
        RootDocNo_L: Code[20];
        Copy_L: Boolean;
        PurchaseInvoiceLbl: Label 'Purchase Invoice %1', Comment = '%1';
    begin
        Copy_L := true;

        //Detaillierte Ausschlusskriterien:
        if Copy_L then begin
            PurchLine_LT.Reset();
            PurchLine_LT.SetRange("Document Type", PurchHeader_PT."Document Type");
            PurchLine_LT.SetFilter("Document No.", PurchHeader_PT."No.");
            if DocumentSearch_PT.GetFilter("Location Filter") <> '' then
                PurchLine_LT.SetFilter("Location Code", GetFilterString(DocumentSearch_PT.GetFilter("Location Filter")));
            if DocumentSearch_PT.GetFilter("Item No. Filter") <> '' then begin
                PurchLine_LT.SetRange(Type, PurchLine_LT.Type::Item);
                PurchLine_LT.SetFilter("No.", GetFilterString(DocumentSearch_PT.GetFilter("Item No. Filter")));
            end;

            Copy_L := not PurchLine_LT.IsEmpty();
        end;

        Window_G.Update(4, GettingPurchaseInvoicesLbl);

        if Copy_L then begin

            InsertDocumentSearch(PurchHeader_PT."No.",
                                 DocumentSearch_PT."Document Type"::"Purch. Invoice",
                                 0,
                                 Indentation_G,
                                 Database::"Purchase Header",
                                 PurchHeader_PT."Document Type".AsInteger(),
                                 PurchHeader_PT."No.",
                                 CopyStr(StrSubstNo(PurchaseInvoiceLbl, PurchHeader_PT."No."), 1, 80),
                                 PurchHeader_PT."No.",
                                 DocumentSearch_PT."Destination Type"::Vendor,
                                 PurchHeader_PT."Buy-from Vendor No.",
                                 PurchHeader_PT."Buy-from Vendor Name",
                                 true,
                                 0,
                                 0D,
                                 DocumentSearch_PT
                                 );
            RootDocNo_L := DocumentSearch_PT."Document No.";

            if GetPurchHeader(DocumentSearch_PT, TempPurchHeader_LTT, RootDocNo_L) then
                if TempPurchHeader_LTT.Find('-') then
                    repeat
                        InsertPurchHeader(DocumentSearch_PT, TempPurchHeader_LTT, RootDocNo_L, false);
                        GetAssignedPurchDocuments(TempPurchHeader_LTT,
                                                  DocumentSearch_PT."Entry No.",
                                                  DocumentSearch_PT,
                                                  RootDocNo_L,
                                                  DocumentSearch_PT.Indentation)
                    until TempPurchHeader_LTT.Next() = 0
                else
                    if GetPurchHeaderArchive(DocumentSearch_PT, TempPurchHeader_LTT, RootDocNo_L) then
                        if TempPurchHeader_LTT.Find('-') then
                            repeat
                                InsertPurchHeader(DocumentSearch_PT, TempPurchHeader_LTT, RootDocNo_L, true);
                                GetAssignedPurchDocuments(TempPurchHeader_LTT,
                                                          DocumentSearch_PT."Entry No.",
                                                          DocumentSearch_PT,
                                                          RootDocNo_L,
                                                          DocumentSearch_PT.Indentation);
                            until TempPurchHeader_LTT.Next() = 0
        end;

        exit(Copy_L);
    end;

    local procedure DetailSearchPostedPInvoices(var DocumentSearch_PT: Record "BET FN Document Search"; PurchInvHeader_PT: Record "Purch. Inv. Header"): Boolean
    var
        PurchLine_LT: Record "Purch. Inv. Line";
        TempPurchHeader_LTT: Record "Purchase Header" temporary;
        RootDocNo_L: Code[20];
        Copy_L: Boolean;
        PostedPurchaseInvoiceLbl: Label 'Posted Purchase Invoice %1', Comment = '%1';
    begin
        Copy_L := true;

        //Detaillierte Ausschlusskriterien:
        if Copy_L then begin
            PurchLine_LT.Reset();
            PurchLine_LT.SetFilter("Document No.", PurchInvHeader_PT."No.");
            if DocumentSearch_PT.GetFilter("Location Filter") <> '' then
                PurchLine_LT.SetFilter("Location Code", GetFilterString(DocumentSearch_PT.GetFilter("Location Filter")));

            if DocumentSearch_PT.GetFilter("Item No. Filter") <> '' then begin
                PurchLine_LT.SetRange(Type, PurchLine_LT.Type::Item);
                PurchLine_LT.SetFilter("No.", GetFilterString(DocumentSearch_PT.GetFilter("Item No. Filter")));
            end;
            Copy_L := not PurchLine_LT.IsEmpty();
        end;

        Window_G.Update(4, GettingPostedPurchaseInvoicesLbl);

        if Copy_L then begin

            InsertDocumentSearch(PurchInvHeader_PT."No.",
                                 DocumentSearch_PT."Document Type"::"Posted Purch. Invoice",
                                 0,
                                 Indentation_G,
                                 Database::"Purch. Inv. Header",
                                 0,
                                 PurchInvHeader_PT."No.",
                                 CopyStr(StrSubstNo(PostedPurchaseInvoiceLbl, PurchInvHeader_PT."No."), 1, 80),
                                 PurchInvHeader_PT."No.",
                                 DocumentSearch_PT."Destination Type"::Vendor,
                                 PurchInvHeader_PT."Buy-from Vendor No.",
                                 PurchInvHeader_PT."Buy-from Vendor Name",
                                 true,
                                 0,
                                 0D,
                                 DocumentSearch_PT
                                 );
            RootDocNo_L := DocumentSearch_PT."Document No.";

            if GetPurchHeader(DocumentSearch_PT, TempPurchHeader_LTT, RootDocNo_L) then
                if TempPurchHeader_LTT.Find('-') then
                    repeat
                        InsertPurchHeader(DocumentSearch_PT, TempPurchHeader_LTT, RootDocNo_L, false);
                        GetAssignedPurchDocuments(TempPurchHeader_LTT,
                                                  DocumentSearch_PT."Entry No.",
                                                  DocumentSearch_PT,
                                                  RootDocNo_L,
                                                  DocumentSearch_PT.Indentation)
                    until TempPurchHeader_LTT.Next() = 0
                else
                    if GetPurchHeaderArchive(DocumentSearch_PT, TempPurchHeader_LTT, RootDocNo_L) then
                        if TempPurchHeader_LTT.Find('-') then
                            repeat
                                InsertPurchHeader(DocumentSearch_PT, TempPurchHeader_LTT, RootDocNo_L, true);
                                GetAssignedPurchDocuments(TempPurchHeader_LTT,
                                                          DocumentSearch_PT."Entry No.",
                                                          DocumentSearch_PT,
                                                          RootDocNo_L,
                                                          DocumentSearch_PT.Indentation);
                            until TempPurchHeader_LTT.Next() = 0
        end;

        exit(Copy_L);
    end;

    local procedure DetailSearchPurchRcpts(var DocumentSearch_PT: Record "BET FN Document Search"; PurchRcptHeader_PT: Record "Purch. Rcpt. Header"): Boolean
    var
        PurchRcptLine_LT: Record "Purch. Rcpt. Line";
        TempPurchHeader_LTT: Record "Purchase Header" temporary;
        RootDocNo_L: Code[20];
        Copy_L: Boolean;
        PurchaseReceiptLbl: Label 'Purchase Receipt %1', Comment = '%1';
    begin
        Copy_L := true;

        //Detaillierte Ausschlusskriterien:
        if Copy_L then begin
            PurchRcptLine_LT.Reset();
            PurchRcptLine_LT.SetFilter("Document No.", PurchRcptHeader_PT."No.");
            if DocumentSearch_PT.GetFilter("Location Filter") <> '' then
                PurchRcptLine_LT.SetFilter("Location Code", GetFilterString(DocumentSearch_PT.GetFilter("Location Filter")));
            if DocumentSearch_PT.GetFilter("Item No. Filter") <> '' then begin
                PurchRcptLine_LT.SetRange(Type, PurchRcptLine_LT.Type::Item);
                PurchRcptLine_LT.SetFilter("No.", GetFilterString(DocumentSearch_PT.GetFilter("Item No. Filter")));
            end;

            Copy_L := not PurchRcptLine_LT.IsEmpty();
        end;

        Window_G.Update(4, GettingPurchaseReceiptsLbl);

        if Copy_L then begin

            InsertDocumentSearch(PurchRcptHeader_PT."No.",
                               DocumentSearch_PT."Document Type"::"Purch. Receipt",
                               0,
                               Indentation_G,
                               Database::"Purch. Rcpt. Header",
                               0,
                               PurchRcptHeader_PT."No.",
                               CopyStr(StrSubstNo(PurchaseReceiptLbl, PurchRcptHeader_PT."No."), 1, 80),
                               PurchRcptHeader_PT."Order No.",
                               DocumentSearch_PT."Destination Type"::Vendor,
                               PurchRcptHeader_PT."Buy-from Vendor No.",
                               PurchRcptHeader_PT."Buy-from Vendor Name",
                               true,
                               0,
                               0D,
                               DocumentSearch_PT
                               );

            RootDocNo_L := DocumentSearch_PT."Document No.";

            if GetPurchHeader(DocumentSearch_PT, TempPurchHeader_LTT, RootDocNo_L) then
                if TempPurchHeader_LTT.Find('-') then
                    repeat
                        InsertPurchHeader(DocumentSearch_PT, TempPurchHeader_LTT, RootDocNo_L, false);
                        GetAssignedPurchDocuments(TempPurchHeader_LTT,
                                                  DocumentSearch_PT."Entry No.",
                                                  DocumentSearch_PT,
                                                  RootDocNo_L,
                                                  DocumentSearch_PT.Indentation)
                    until TempPurchHeader_LTT.Next() = 0
                else
                    if GetPurchHeaderArchive(DocumentSearch_PT, TempPurchHeader_LTT, RootDocNo_L) then
                        if TempPurchHeader_LTT.Find('-') then
                            repeat
                                InsertPurchHeader(DocumentSearch_PT, TempPurchHeader_LTT, RootDocNo_L, true);
                                GetAssignedPurchDocuments(TempPurchHeader_LTT,
                                                          DocumentSearch_PT."Entry No.",
                                                          DocumentSearch_PT,
                                                          RootDocNo_L,
                                                          DocumentSearch_PT.Indentation);
                            until TempPurchHeader_LTT.Next() = 0;
        end;

        exit(Copy_L);
    end;

    local procedure DetailSearchWhseRcpts(var DocumentSearch_PT: Record "BET FN Document Search"; WhseRcptHeader_PT: Record "Warehouse Receipt Header"): Boolean
    var
        WhseRcptLine_LT: Record "Warehouse Receipt Line";
        TempPurchHeader_LTT: Record "Purchase Header" temporary;
        Vendor_LT: Record Vendor;
        RootDocNo_L: Code[20];
        Copy_L: Boolean;
        WhseReceiptLbl: Label 'Wareneingang %1', Comment = '%1';
    begin
        Copy_L := true;

        //Detaillierte Ausschlusskriterien:
        if Copy_L then begin
            WhseRcptLine_LT.Reset();
            WhseRcptLine_LT.SetFilter("No.", WhseRcptHeader_PT."No.");
            if DocumentSearch_PT.GetFilter("Location Filter") <> '' then
                WhseRcptLine_LT.SetFilter("Location Code", GetFilterString(DocumentSearch_PT.GetFilter("Location Filter")));

            if DocumentSearch_PT.GetFilter("Item No. Filter") <> '' then
                WhseRcptLine_LT.SetFilter("Item No.", GetFilterString(DocumentSearch_PT.GetFilter("Item No. Filter")));

            Copy_L := not WhseRcptLine_LT.IsEmpty();
        end;

        Window_G.Update(4, GettingWarehouseReceiptsLbl);

        if Copy_L then begin
            if Vendor_LT.Get(WhseRcptHeader_PT."BET FN Vendor No") then;

            InsertDocumentSearch(WhseRcptHeader_PT."No.",
                                 DocumentSearch_PT."Document Type"::"Whse. Receipt",
                                 0,
                                 Indentation_G,
                                 Database::"Warehouse Receipt Header",
                                 0,
                                 WhseRcptHeader_PT."No.",
                                 CopyStr(StrSubstNo(WhseReceiptLbl, WhseRcptHeader_PT."No."), 1, 80),
                                 '',
                                 DocumentSearch_PT."Destination Type"::Vendor,
                                 WhseRcptHeader_PT."BET FN Vendor No",
                                 Vendor_LT.Name,
                                 true,
                                 0,
                                 0D,
                                 DocumentSearch_PT
                                 );

            RootDocNo_L := DocumentSearch_PT."Document No.";

            if GetPurchHeader(DocumentSearch_PT, TempPurchHeader_LTT, RootDocNo_L) then
                if TempPurchHeader_LTT.Find('-') then
                    repeat
                        InsertPurchHeader(DocumentSearch_PT, TempPurchHeader_LTT, RootDocNo_L, false);
                        GetAssignedPurchDocuments(TempPurchHeader_LTT,
                                                  DocumentSearch_PT."Entry No.",
                                                  DocumentSearch_PT,
                                                  RootDocNo_L,
                                                  DocumentSearch_PT.Indentation)
                    until TempPurchHeader_LTT.Next() = 0
                else
                    if GetPurchHeaderArchive(DocumentSearch_PT, TempPurchHeader_LTT, RootDocNo_L) then
                        if TempPurchHeader_LTT.Find('-') then
                            repeat
                                InsertPurchHeader(DocumentSearch_PT, TempPurchHeader_LTT, RootDocNo_L, true);
                                GetAssignedPurchDocuments(TempPurchHeader_LTT,
                                                          DocumentSearch_PT."Entry No.",
                                                          DocumentSearch_PT,
                                                          RootDocNo_L,
                                                          DocumentSearch_PT.Indentation);
                            until TempPurchHeader_LTT.Next() = 0
        end;

        exit(Copy_L);
    end;

    local procedure DetailSearchPostedWhseRcpts(var DocumentSearch_PT: Record "BET FN Document Search"; PostedWhseReceiptHeader_PT: Record "Posted Whse. Receipt Header"): Boolean
    var
        PostedWhseReceiptLine_LT: Record "Posted Whse. Receipt Line";
        TempPurchHeader_LTT: Record "Purchase Header" temporary;
        Vendor_LT: Record Vendor;
        RootDocNo_L: Code[20];
        Copy_L: Boolean;
        PostedWhseReceiptLbl: Label 'Geb. Wareneingang %1 (%2)', Comment = '%1 %2';
    begin
        Copy_L := true;

        //Detaillierte Ausschlusskriterien:
        if Copy_L then begin
            PostedWhseReceiptLine_LT.Reset();
            PostedWhseReceiptLine_LT.SetFilter("No.", PostedWhseReceiptHeader_PT."No.");
            if DocumentSearch_PT.GetFilter("Location Filter") <> '' then
                PostedWhseReceiptLine_LT.SetFilter("Location Code", GetFilterString(DocumentSearch_PT.GetFilter("Location Filter")));

            if DocumentSearch_PT.GetFilter("Item No. Filter") <> '' then
                PostedWhseReceiptLine_LT.SetFilter("Item No.", GetFilterString(DocumentSearch_PT.GetFilter("Item No. Filter")));

            Copy_L := not PostedWhseReceiptLine_LT.IsEmpty();
        end;

        Window_G.Update(4, GettingPostedWarehouseReceiptsLbl);

        if Copy_L then begin
            if Vendor_LT.Get(PostedWhseReceiptHeader_PT."BET FN Vendor No") then;
            InsertDocumentSearch(PostedWhseReceiptHeader_PT."No.",
                                 DocumentSearch_PT."Document Type"::"Posted Whse. Receipt",
                                 0,
                                 Indentation_G,
                                 Database::"Posted Whse. Receipt Header",
                                 0,
                                 PostedWhseReceiptHeader_PT."No.",
                                 CopyStr(StrSubstNo(PostedWhseReceiptLbl, PostedWhseReceiptHeader_PT."No.", PostedWhseReceiptHeader_PT."Whse. Receipt No."), 1, 80),
                                 '',
                                 DocumentSearch_PT."Destination Type"::Vendor,
                                 PostedWhseReceiptHeader_PT."BET FN Vendor No",
                                 Vendor_LT.Name,
                                 true,
                                 0,
                                 0D,
                                 DocumentSearch_PT
                                 );

            RootDocNo_L := DocumentSearch_PT."Document No.";

            if GetPurchHeader(DocumentSearch_PT, TempPurchHeader_LTT, RootDocNo_L) then
                if TempPurchHeader_LTT.Find('-') then
                    repeat
                        InsertPurchHeader(DocumentSearch_PT, TempPurchHeader_LTT, RootDocNo_L, false);
                        GetAssignedPurchDocuments(TempPurchHeader_LTT,
                                                  DocumentSearch_PT."Entry No.",
                                                  DocumentSearch_PT,
                                                  RootDocNo_L,
                                                  DocumentSearch_PT.Indentation)
                    until TempPurchHeader_LTT.Next() = 0
                else
                    if GetPurchHeaderArchive(DocumentSearch_PT, TempPurchHeader_LTT, RootDocNo_L) then
                        if TempPurchHeader_LTT.Find('-') then
                            repeat
                                InsertPurchHeader(DocumentSearch_PT, TempPurchHeader_LTT, RootDocNo_L, true);
                                GetAssignedPurchDocuments(TempPurchHeader_LTT,
                                                          DocumentSearch_PT."Entry No.",
                                                          DocumentSearch_PT,
                                                          RootDocNo_L,
                                                          DocumentSearch_PT.Indentation);
                            until TempPurchHeader_LTT.Next() = 0;
        end;

        exit(Copy_L);
    end;

    local procedure DetailSearchAdvice(var DocumentSearch_PT: Record "BET FN Document Search"; AdviceHeader_PT: Record "BET FN Advice Header"): Boolean
    var
        AdviceLine_LT: Record "BET FN Advice Line";
        TempPurchHeader_LTT: Record "Purchase Header" temporary;
        RootDocNo_L: Code[20];
        Copy_L: Boolean;
        AdviceLbl: Label 'Advice %1', Comment = '%1';
    begin
        Copy_L := true;

        //Detaillierte Ausschlusskriterien:
        if Copy_L then begin
            AdviceLine_LT.Reset();
            AdviceLine_LT.SetFilter("Document No.", AdviceHeader_PT."No.");

            if DocumentSearch_PT.GetFilter("Location Filter") <> '' then
                AdviceLine_LT.SetFilter("Target Location Code", GetFilterString(DocumentSearch_PT.GetFilter("Location Filter")));

            if DocumentSearch_PT.GetFilter("Item No. Filter") <> '' then
                AdviceLine_LT.SetFilter("Item No.", GetFilterString(DocumentSearch_PT.GetFilter("Item No. Filter")));

            Copy_L := not AdviceLine_LT.IsEmpty();
        end;

        Window_G.Update(4, GettingAdviceNotesLbl);

        if Copy_L then begin

            InsertDocumentSearch(AdviceHeader_PT."No.",
                                DocumentSearch_PT."Document Type"::Advice,
                                0,
                                Indentation_G,
                                Database::"BET FN Advice Header",
                                0,
                                AdviceHeader_PT."No.",
                                CopyStr(StrSubstNo(AdviceLbl, AdviceHeader_PT."No."), 1, 80),
                                '',
                                DocumentSearch_PT."Destination Type"::Vendor,
                                AdviceHeader_PT."Buy-from Vendor No.",
                                AdviceHeader_PT."Buy-from Vendor Name",
                                true,
                                0,
                                0D,
                                DocumentSearch_PT
                                );

            RootDocNo_L := DocumentSearch_PT."Document No.";

            if GetPurchHeader(DocumentSearch_PT, TempPurchHeader_LTT, RootDocNo_L) then
                if TempPurchHeader_LTT.Find('-') then
                    repeat
                        InsertPurchHeader(DocumentSearch_PT, TempPurchHeader_LTT, RootDocNo_L, false);
                        GetAssignedPurchDocuments(TempPurchHeader_LTT,
                                                  DocumentSearch_PT."Entry No.",
                                                  DocumentSearch_PT,
                                                  RootDocNo_L,
                                                  DocumentSearch_PT.Indentation)
                    until TempPurchHeader_LTT.Next() = 0
                else
                    if GetPurchHeaderArchive(DocumentSearch_PT, TempPurchHeader_LTT, RootDocNo_L) then
                        if TempPurchHeader_LTT.Find('-') then
                            repeat
                                InsertPurchHeader(DocumentSearch_PT, TempPurchHeader_LTT, RootDocNo_L, true);
                                GetAssignedPurchDocuments(TempPurchHeader_LTT,
                                                          DocumentSearch_PT."Entry No.",
                                                          DocumentSearch_PT,
                                                          RootDocNo_L,
                                                          DocumentSearch_PT.Indentation);
                            until TempPurchHeader_LTT.Next() = 0;
        end;

        exit(Copy_L);
    end;

    local procedure DetailSearchPostedAdvice(var DocumentSearch_PT: Record "BET FN Document Search"; PostedAdviceHeader_PT: Record "BET FN Posted Advice Header"): Boolean
    var
        PostedAdviceLine_LT: Record "BET FN Posted Advice Line";
        TempPurchHeader_LTT: Record "Purchase Header" temporary;
        RootDocNo_L: Code[20];
        Copy_L: Boolean;
        PostedAdviceLbl: Label 'Posted Advice %1', Comment = '%1';
    begin
        Copy_L := true;

        //Detaillierte Ausschlusskriterien:
        if Copy_L then begin
            PostedAdviceLine_LT.Reset();
            PostedAdviceLine_LT.SetFilter("Document No.", PostedAdviceHeader_PT."No.");
            if DocumentSearch_PT.GetFilter("Location Filter") <> '' then
                PostedAdviceLine_LT.SetFilter("Target Location Code", GetFilterString(DocumentSearch_PT.GetFilter("Location Filter")));

            if DocumentSearch_PT.GetFilter("Item No. Filter") <> '' then
                PostedAdviceLine_LT.SetFilter("Item No.", GetFilterString(DocumentSearch_PT.GetFilter("Item No. Filter")));

            Copy_L := not PostedAdviceLine_LT.IsEmpty();
        end;

        Window_G.Update(4, GettingPostedAdviceNotesLbl);

        if Copy_L then begin
            InsertDocumentSearch(PostedAdviceHeader_PT."No.",
                                DocumentSearch_PT."Document Type"::"Posted Advice",
                                0,
                                Indentation_G,
                                Database::"BET FN Posted Advice Header",
                                0,
                                PostedAdviceHeader_PT."No.",
                                CopyStr(StrSubstNo(PostedAdviceLbl, PostedAdviceHeader_PT."No."), 1, 80),
                                '',
                                DocumentSearch_PT."Destination Type"::Vendor,
                                PostedAdviceHeader_PT."Buy-from Vendor No.",
                                PostedAdviceHeader_PT."Buy-from Vendor Name",
                                true,
                                0,
                                PostedAdviceHeader_PT."Posting Date",
                                DocumentSearch_PT
                                );

            RootDocNo_L := DocumentSearch_PT."Document No.";

            if GetPurchHeader(DocumentSearch_PT, TempPurchHeader_LTT, RootDocNo_L) then
                if TempPurchHeader_LTT.Find('-') then
                    repeat
                        InsertPurchHeader(DocumentSearch_PT, TempPurchHeader_LTT, RootDocNo_L, false);
                        GetAssignedPurchDocuments(TempPurchHeader_LTT,
                                                  DocumentSearch_PT."Entry No.",
                                                  DocumentSearch_PT,
                                                  RootDocNo_L,
                                                  DocumentSearch_PT.Indentation)
                    until TempPurchHeader_LTT.Next() = 0
                else
                    if GetPurchHeaderArchive(DocumentSearch_PT, TempPurchHeader_LTT, RootDocNo_L) then
                        if TempPurchHeader_LTT.Find('-') then
                            repeat
                                InsertPurchHeader(DocumentSearch_PT, TempPurchHeader_LTT, RootDocNo_L, true);
                                GetAssignedPurchDocuments(TempPurchHeader_LTT,
                                                          DocumentSearch_PT."Entry No.",
                                                          DocumentSearch_PT,
                                                          RootDocNo_L,
                                                          DocumentSearch_PT.Indentation);
                            until TempPurchHeader_LTT.Next() = 0;
        end;

        exit(Copy_L);
    end;

    local procedure DetailSearchPurchCrMemos(var DocumentSearch_PT: Record "BET FN Document Search"; PurchHeader_PT: Record "Purchase Header"): Boolean
    var
        PurchLine_LT: Record "Purchase Line";
        Copy_L: Boolean;
        PurchaseCreditMemoLbl: Label 'EK-Gutschrift %1', Comment = '%1';
    begin
        Copy_L := true;

        //Detaillierte Ausschlusskriterien:
        if Copy_L then begin
            PurchLine_LT.Reset();
            PurchLine_LT.SetRange("Document Type", PurchHeader_PT."Document Type");
            PurchLine_LT.SetFilter("Document No.", PurchHeader_PT."No.");
            if DocumentSearch_PT.GetFilter("Location Filter") <> '' then
                PurchLine_LT.SetFilter("Location Code", GetFilterString(DocumentSearch_PT.GetFilter("Location Filter")));

            if DocumentSearch_PT.GetFilter("Item No. Filter") <> '' then begin
                PurchLine_LT.SetRange(Type, PurchLine_LT.Type::Item);
                PurchLine_LT.SetFilter("No.", GetFilterString(DocumentSearch_PT.GetFilter("Item No. Filter")));
            end;

            Copy_L := not PurchLine_LT.IsEmpty();
        end;

        Window_G.Update(4, GettingPurchaseCreditMemosLbl);

        if Copy_L then
            InsertDocumentSearch(PurchHeader_PT."No.",
                                DocumentSearch_PT."Document Type"::"Purch. Cr. Memo",
                                0,
                                Indentation_G,
                                Database::"Purchase Header",
                                0,
                                PurchHeader_PT."No.",
                                CopyStr(StrSubstNo(PurchaseCreditMemoLbl, PurchHeader_PT."No."), 1, 80),
                                '',
                                DocumentSearch_PT."Destination Type"::Vendor,
                                PurchHeader_PT."Buy-from Vendor No.",
                                PurchHeader_PT."Buy-from Vendor Name",
                                true,
                                0,
                                0D,
                                DocumentSearch_PT
                                );

        exit(Copy_L);
    end;

    local procedure DetailSearchPostedPurchCrMemos(var DocumentSearch_PT: Record "BET FN Document Search"; PurchCrMemoHdr_PT: Record "Purch. Cr. Memo Hdr."): Boolean
    var
        PurchCrMemoLine_LT: Record "Purch. Cr. Memo Line";
        Copy_L: Boolean;
        PostedPurchaseCreditMemoLbl: Label 'Geb. EK-Gutschrift %1', Comment = '%1';
    begin
        Copy_L := true;

        //Detaillierte Ausschlusskriterien:
        if Copy_L then begin
            PurchCrMemoLine_LT.Reset();
            PurchCrMemoLine_LT.SetFilter("Document No.", PurchCrMemoHdr_PT."No.");
            if DocumentSearch_PT.GetFilter("Location Filter") <> '' then
                PurchCrMemoLine_LT.SetFilter("Location Code", GetFilterString(DocumentSearch_PT.GetFilter("Location Filter")));

            if DocumentSearch_PT.GetFilter("Item No. Filter") <> '' then begin
                PurchCrMemoLine_LT.SetRange(Type, PurchCrMemoLine_LT.Type::Item);
                PurchCrMemoLine_LT.SetFilter("No.", GetFilterString(DocumentSearch_PT.GetFilter("Item No. Filter")));
            end;

            Copy_L := not PurchCrMemoLine_LT.IsEmpty();
        end;

        Window_G.Update(4, GettingPostedPurchaseCreditMemosLbl);

        if Copy_L then
            InsertDocumentSearch(PurchCrMemoHdr_PT."No.",
                                DocumentSearch_PT."Document Type"::"Posted Purch. Cr. Memo",
                                0,
                                Indentation_G,
                                Database::"Purch. Cr. Memo Hdr.",
                                0,
                                PurchCrMemoHdr_PT."No.",
                                CopyStr(StrSubstNo(PostedPurchaseCreditMemoLbl, PurchCrMemoHdr_PT."No."), 1, 80),
                                '',
                                DocumentSearch_PT."Destination Type"::Vendor,
                                PurchCrMemoHdr_PT."Buy-from Vendor No.",
                                PurchCrMemoHdr_PT."Buy-from Vendor Name",
                                true,
                                0,
                                0D,
                                DocumentSearch_PT
                                );

        exit(Copy_L);
    end;

    local procedure DetailSearchPurchReturnOrders(var DocumentSearch_PT: Record "BET FN Document Search"; PurchHeader_PT: Record "Purchase Header"): Boolean
    var
        PurchLine_LT: Record "Purchase Line";
        Copy_L: Boolean;
        PurchaseReturnOrderLbl: Label 'Purchase Return Order %1', Comment = '%1';
    begin
        Copy_L := true;

        //Detaillierte Ausschlusskriterien:
        if Copy_L then begin
            PurchLine_LT.Reset();
            PurchLine_LT.SetRange("Document Type", PurchHeader_PT."Document Type");
            PurchLine_LT.SetFilter("Document No.", PurchHeader_PT."No.");
            if DocumentSearch_PT.GetFilter("Location Filter") <> '' then
                PurchLine_LT.SetFilter("Location Code", GetFilterString(DocumentSearch_PT.GetFilter("Location Filter")));

            if DocumentSearch_PT.GetFilter("Item No. Filter") <> '' then begin
                PurchLine_LT.SetRange(Type, PurchLine_LT.Type::Item);
                PurchLine_LT.SetFilter("No.", GetFilterString(DocumentSearch_PT.GetFilter("Item No. Filter")));
            end;

            Copy_L := not PurchLine_LT.IsEmpty();
        end;

        Window_G.Update(4, GettingPurchaseCreditMemosLbl);

        if Copy_L then
            InsertDocumentSearch(PurchHeader_PT."No.",
                                DocumentSearch_PT."Document Type"::"Purchase Return Order",
                                0,
                                Indentation_G,
                                Database::"Purchase Header",
                                PurchHeader_PT."Document Type".AsInteger(),
                                PurchHeader_PT."No.",
                                CopyStr(StrSubstNo(PurchaseReturnOrderLbl, PurchHeader_PT."No."), 1, 80),
                                '',
                                DocumentSearch_PT."Destination Type"::Vendor,
                                PurchHeader_PT."Buy-from Vendor No.",
                                PurchHeader_PT."Buy-from Vendor Name",
                                true,
                                0,
                                0D,
                                DocumentSearch_PT
                                );

        exit(Copy_L);
    end;

    local procedure DetailSearchPostedPurchReturnOrders(var DocumentSearch_PT: Record "BET FN Document Search"; ReturnShipmentHeader_PT: Record "Return Shipment Header"): Boolean
    var
        ReturnShipmentLine_LT: Record "Return Shipment Line";
        Copy_L: Boolean;
        PostedPurchaseReturnOrderLbl: Label 'Posted Purchase Return Order %1', Comment = '%1';
    begin
        Copy_L := true;

        //Detaillierte Ausschlusskriterien:
        if Copy_L then begin
            ReturnShipmentLine_LT.Reset();
            ReturnShipmentLine_LT.SetFilter("Document No.", ReturnShipmentHeader_PT."No.");
            if DocumentSearch_PT.GetFilter("Location Filter") <> '' then
                ReturnShipmentLine_LT.SetFilter("Location Code", GetFilterString(DocumentSearch_PT.GetFilter("Location Filter")));

            if DocumentSearch_PT.GetFilter("Item No. Filter") <> '' then begin
                ReturnShipmentLine_LT.SetRange(Type, ReturnShipmentLine_LT.Type::Item);
                ReturnShipmentLine_LT.SetFilter("No.", GetFilterString(DocumentSearch_PT.GetFilter("Item No. Filter")));
            end;

            Copy_L := not ReturnShipmentLine_LT.IsEmpty();
        end;

        Window_G.Update(4, GettingPostedPurchaseCreditMemosLbl);

        if Copy_L then
            InsertDocumentSearch(ReturnShipmentHeader_PT."No.",
                                DocumentSearch_PT."Document Type"::"Posted Purchase Return Order",
                                0,
                                Indentation_G,
                                Database::"Return Shipment Header",
                                0,
                                ReturnShipmentHeader_PT."No.",
                                CopyStr(StrSubstNo(PostedPurchaseReturnOrderLbl, ReturnShipmentHeader_PT."No."), 1, 80),
                                '',
                                DocumentSearch_PT."Destination Type"::Vendor,
                                ReturnShipmentHeader_PT."Buy-from Vendor No.",
                                ReturnShipmentHeader_PT."Buy-from Vendor Name",
                                true,
                                0,
                                ReturnShipmentHeader_PT."Posting Date",
                                DocumentSearch_PT
                                );

        exit(Copy_L);
    end;

    [Scope('OnPrem')]
    procedure GetPurchHeader(var DocumentSearch_PT: Record "BET FN Document Search"; var PurchHeaderTemp_PT: Record "Purchase Header" temporary; RootDocNo_P: Code[20]): Boolean
    var
        PurchHeader_LT: Record "Purchase Header";
        PurchLine_LT: Record "Purchase Line";
        PurchRcptHeader_LT: Record "Purch. Rcpt. Header";
        PurchInvoiceLine_LT: Record "Purch. Inv. Line";
        WhseRcptLine_LT: Record "Warehouse Receipt Line";
        PostedWhseRcptLine_LT: Record "Posted Whse. Receipt Line";
        AdviceLine_LT: Record "BET FN Advice Line";
        PostedAdviceLine_LT: Record "BET FN Posted Advice Line";
    begin
        PurchHeaderTemp_PT.Reset();
        PurchHeaderTemp_PT.DeleteAll();

        case DocumentSearch_PT."Document Type" of
            DocumentSearch_PT."Document Type"::"Purch. Order":
                exit(true);
            DocumentSearch_PT."Document Type"::"Purch. Invoice":
                begin
                    PurchLine_LT.Reset();
                    PurchLine_LT.SetRange("Document Type", DocumentSearch_PT."Source Subtype");
                    PurchLine_LT.SetRange("Document No.", DocumentSearch_PT."Source No.");
                    PurchLine_LT.SetFilter("Receipt No.", '<>%1', '');
                    if PurchLine_LT.Find('-') then
                        repeat
                            if PurchRcptHeader_LT.Get(PurchLine_LT."Receipt No.") then
                                if PurchHeader_LT.Get(PurchHeader_LT."Document Type"::Order, PurchRcptHeader_LT."Order No.") and
                                   not PurchHeaderTemp_PT.Get(PurchHeader_LT."Document Type", PurchHeader_LT."No.")
                                then begin
                                    PurchHeaderTemp_PT.Init();
                                    PurchHeaderTemp_PT.TransferFields(PurchHeader_LT);
                                    PurchHeaderTemp_PT.Insert();
                                end;
                        until PurchLine_LT.Next() = 0
                    else
                        exit(false);
                end;
            DocumentSearch_PT."Document Type"::"Posted Purch. Invoice":
                begin
                    PurchInvoiceLine_LT.Reset();
                    PurchInvoiceLine_LT.SetRange("Document No.", DocumentSearch_PT."Source No.");
                    PurchInvoiceLine_LT.SetFilter(Type, '<>%1', PurchInvoiceLine_LT.Type::" ");
                    if PurchInvoiceLine_LT.Find('-') then
                        repeat
                            if PurchHeader_LT.Get(PurchHeader_LT."Document Type"::Order, PurchInvoiceLine_LT."Order No.") and
                               not PurchHeaderTemp_PT.Get(PurchHeader_LT."Document Type", PurchHeader_LT."No.")
                            then begin
                                PurchHeaderTemp_PT.Init();
                                PurchHeaderTemp_PT.TransferFields(PurchHeader_LT);
                                PurchHeaderTemp_PT.Insert();
                            end;
                        until PurchInvoiceLine_LT.Next() = 0
                    else
                        exit(false);
                end;
            DocumentSearch_PT."Document Type"::"Purch. Receipt":
                if PurchHeader_LT.Get(PurchHeader_LT."Document Type"::Order, DocumentSearch_PT."Order No.") and
                    not PurchHeaderTemp_PT.Get(PurchHeader_LT."Document Type", PurchHeader_LT."No.")
                then begin
                    PurchHeaderTemp_PT.Init();
                    PurchHeaderTemp_PT.TransferFields(PurchHeader_LT);
                    PurchHeaderTemp_PT.Insert();
                end;

            DocumentSearch_PT."Document Type"::"Whse. Receipt":
                begin
                    WhseRcptLine_LT.Reset();
                    WhseRcptLine_LT.SetRange("No.", DocumentSearch_PT."Source No.");
                    WhseRcptLine_LT.SetRange("Source Type", Database::"Purchase Line");
                    WhseRcptLine_LT.SetRange("Source Subtype", WhseRcptLine_LT."Source Subtype"::"1");
                    if WhseRcptLine_LT.Find('-') then
                        repeat
                            if PurchHeader_LT.Get(PurchHeader_LT."Document Type"::Order, WhseRcptLine_LT."Source No.") and
                               not PurchHeaderTemp_PT.Get(PurchHeader_LT."Document Type", PurchHeader_LT."No.")
                            then begin
                                PurchHeaderTemp_PT.Init();
                                PurchHeaderTemp_PT.TransferFields(PurchHeader_LT);
                                PurchHeaderTemp_PT.Insert();
                            end;
                        until WhseRcptLine_LT.Next() = 0
                    else begin
                        WhseRcptLine_LT.SetRange("Source Type", Database::"BET FN Advice Line");
                        WhseRcptLine_LT.SetRange("Source Subtype");
                        if WhseRcptLine_LT.Find('-') then
                            repeat
                                if PurchHeader_LT.Get(PurchHeader_LT."Document Type"::Order, WhseRcptLine_LT."BET FN Order No") and
                                   not PurchHeaderTemp_PT.Get(PurchHeader_LT."Document Type", PurchHeader_LT."No.")
                                then begin
                                    PurchHeaderTemp_PT.Init();
                                    PurchHeaderTemp_PT.TransferFields(PurchHeader_LT);
                                    PurchHeaderTemp_PT.Insert();
                                end;
                            until WhseRcptLine_LT.Next() = 0
                        else
                            exit(false);
                    end;
                end;

            DocumentSearch_PT."Document Type"::"Posted Whse. Receipt":
                begin
                    PostedWhseRcptLine_LT.Reset();
                    PostedWhseRcptLine_LT.SetRange("No.", DocumentSearch_PT."Source No.");
                    PostedWhseRcptLine_LT.SetRange("Source Type", Database::"Purchase Line");
                    PostedWhseRcptLine_LT.SetRange("Source Subtype", PostedWhseRcptLine_LT."Source Subtype"::"1");
                    if PostedWhseRcptLine_LT.Find('-') then
                        repeat
                            if PurchHeader_LT.Get(PurchHeader_LT."Document Type"::Order, PostedWhseRcptLine_LT."Source No.") and
                               not PurchHeaderTemp_PT.Get(PurchHeader_LT."Document Type", PurchHeader_LT."No.")
                            then begin
                                PurchHeaderTemp_PT.Init();
                                PurchHeaderTemp_PT.TransferFields(PurchHeader_LT);
                                PurchHeaderTemp_PT.Insert();
                            end;
                        until PostedWhseRcptLine_LT.Next() = 0
                    else
                        exit(false);
                end;
            DocumentSearch_PT."Document Type"::Advice:
                begin
                    AdviceLine_LT.Reset();
                    AdviceLine_LT.SetRange("Document No.", DocumentSearch_PT."Source No.");
                    if AdviceLine_LT.Find('-') then
                        repeat
                            if PurchHeader_LT.Get(PurchHeader_LT."Document Type"::Order, AdviceLine_LT."Source No.") and
                               not PurchHeaderTemp_PT.Get(PurchHeader_LT."Document Type", PurchHeader_LT."No.")
                            then begin
                                PurchHeaderTemp_PT.Init();
                                PurchHeaderTemp_PT.TransferFields(PurchHeader_LT);
                                PurchHeaderTemp_PT.Insert();
                            end;
                        until AdviceLine_LT.Next() = 0
                    else
                        exit(false);
                end;
            DocumentSearch_PT."Document Type"::"Posted Advice":
                begin
                    PostedAdviceLine_LT.Reset();
                    PostedAdviceLine_LT.SetRange("Document No.", DocumentSearch_PT."Source No.");
                    if PostedAdviceLine_LT.Find('-') then
                        repeat
                            if PurchHeader_LT.Get(PurchHeader_LT."Document Type"::Order, PostedAdviceLine_LT."Source No.") and
                               not PurchHeaderTemp_PT.Get(PurchHeader_LT."Document Type", PurchHeader_LT."No.")
                            then begin
                                PurchHeaderTemp_PT.Init();
                                PurchHeaderTemp_PT.TransferFields(PurchHeader_LT);
                                PurchHeaderTemp_PT.Insert();
                            end;
                        until PostedAdviceLine_LT.Next() = 0
                    else
                        exit(false);
                end;
        end;

        exit(not PurchHeaderTemp_PT.IsEmpty());
    end;

    [Scope('OnPrem')]
    procedure GetPurchHeaderArchive(var DocumentSearch_PT: Record "BET FN Document Search"; var PurchHeaderTemp_PT: Record "Purchase Header" temporary; RootDocNo_P: Code[20]): Boolean
    var
        PurchHeaderArchive_LT: Record "Purchase Header Archive";
        PurchLine_LT: Record "Purchase Line";
        PurchRcptHeader_LT: Record "Purch. Rcpt. Header";
        PurchInvoiceLine_LT: Record "Purch. Inv. Line";
        WhseRcptLine_LT: Record "Warehouse Receipt Line";
        PostedWhseRcptLine_LT: Record "Posted Whse. Receipt Line";
    begin
        PurchHeaderTemp_PT.Reset();
        PurchHeaderTemp_PT.DeleteAll();

        case DocumentSearch_PT."Document Type" of
            DocumentSearch_PT."Document Type"::"Purch. Order":
                exit(true);
            DocumentSearch_PT."Document Type"::"Purch. Invoice":
                begin
                    PurchLine_LT.Reset();
                    PurchLine_LT.SetRange("Document Type", DocumentSearch_PT."Source Subtype");
                    PurchLine_LT.SetRange("Document No.", DocumentSearch_PT."Source No.");
                    PurchLine_LT.SetFilter("Receipt No.", '<>%1', '');
                    if PurchLine_LT.Find('-') then
                        repeat
                            if PurchRcptHeader_LT.Get(PurchLine_LT."Receipt No.") then begin
                                PurchHeaderArchive_LT.Reset();
                                PurchHeaderArchive_LT.SetRange("Document Type", PurchHeaderArchive_LT."Document Type"::Order);
                                PurchHeaderArchive_LT.SetRange("No.", PurchRcptHeader_LT."Order No.");
                                PurchHeaderArchive_LT.SetRange("BET FN Last Archived Version", true);
                                if PurchHeaderArchive_LT.FindFirst() and
                                   not PurchHeaderTemp_PT.Get(PurchHeaderArchive_LT."Document Type", PurchHeaderArchive_LT."No.")
                                then begin
                                    PurchHeaderTemp_PT.Init();
                                    PurchHeaderTemp_PT.TransferFields(PurchHeaderArchive_LT);
                                    PurchHeaderTemp_PT.Insert();
                                end;
                            end;
                        until PurchLine_LT.Next() = 0
                    else
                        exit(false);
                end;
            DocumentSearch_PT."Document Type"::"Posted Purch. Invoice":
                begin
                    PurchInvoiceLine_LT.Reset();
                    PurchInvoiceLine_LT.SetRange("Document No.", DocumentSearch_PT."Source No.");
                    PurchInvoiceLine_LT.SetFilter(Type, '<>%1', PurchInvoiceLine_LT.Type::" ");
                    if PurchInvoiceLine_LT.Find('-') then
                        repeat
                            PurchHeaderArchive_LT.Reset();
                            PurchHeaderArchive_LT.SetRange("Document Type", PurchHeaderArchive_LT."Document Type"::Order);
                            PurchHeaderArchive_LT.SetRange("No.", PurchInvoiceLine_LT."Order No.");
                            PurchHeaderArchive_LT.SetRange("BET FN Last Archived Version", true);
                            if PurchHeaderArchive_LT.FindFirst() and
                               not PurchHeaderTemp_PT.Get(PurchHeaderArchive_LT."Document Type", PurchHeaderArchive_LT."No.")
                            then begin
                                PurchHeaderTemp_PT.Init();
                                PurchHeaderTemp_PT.TransferFields(PurchHeaderArchive_LT);
                                PurchHeaderTemp_PT.Insert();
                            end;
                        until PurchInvoiceLine_LT.Next() = 0
                    else
                        exit(false);
                end;
            DocumentSearch_PT."Document Type"::"Purch. Receipt":
                begin
                    PurchHeaderArchive_LT.Reset();
                    PurchHeaderArchive_LT.SetRange("Document Type", PurchHeaderArchive_LT."Document Type"::Order);
                    PurchHeaderArchive_LT.SetRange("No.", DocumentSearch_PT."Order No.");
                    PurchHeaderArchive_LT.SetRange("BET FN Last Archived Version", true);
                    if PurchHeaderArchive_LT.FindFirst() and
                       not PurchHeaderTemp_PT.Get(PurchHeaderArchive_LT."Document Type", PurchHeaderArchive_LT."No.")
                    then begin
                        PurchHeaderTemp_PT.Init();
                        PurchHeaderTemp_PT.TransferFields(PurchHeaderArchive_LT);
                        PurchHeaderTemp_PT.Insert();
                    end;
                end;

            DocumentSearch_PT."Document Type"::"Whse. Receipt":
                begin
                    WhseRcptLine_LT.Reset();
                    WhseRcptLine_LT.SetRange("No.", DocumentSearch_PT."Source No.");
                    WhseRcptLine_LT.SetRange("Source Type", Database::"Purchase Line");
                    WhseRcptLine_LT.SetRange("Source Subtype", WhseRcptLine_LT."Source Subtype"::"1");
                    if WhseRcptLine_LT.Find('-') then
                        repeat
                            PurchHeaderArchive_LT.Reset();
                            PurchHeaderArchive_LT.SetRange("Document Type", PurchHeaderArchive_LT."Document Type"::Order);
                            PurchHeaderArchive_LT.SetRange("No.", WhseRcptLine_LT."Source No.");
                            PurchHeaderArchive_LT.SetRange("BET FN Last Archived Version", true);
                            if PurchHeaderArchive_LT.FindFirst() and
                               not PurchHeaderTemp_PT.Get(PurchHeaderArchive_LT."Document Type", PurchHeaderArchive_LT."No.")
                            then begin
                                PurchHeaderTemp_PT.Init();
                                PurchHeaderTemp_PT.TransferFields(PurchHeaderArchive_LT);
                                PurchHeaderTemp_PT.Insert();
                            end;
                        until WhseRcptLine_LT.Next() = 0
                    else begin
                        WhseRcptLine_LT.SetRange("Source Type", Database::"BET FN Advice Line");
                        WhseRcptLine_LT.SetRange("Source Subtype");
                        if WhseRcptLine_LT.Find('-') then
                            repeat
                                PurchHeaderArchive_LT.Reset();
                                PurchHeaderArchive_LT.SetRange("Document Type", PurchHeaderArchive_LT."Document Type"::Order);
                                PurchHeaderArchive_LT.SetRange("No.", WhseRcptLine_LT."BET FN Order No");
                                PurchHeaderArchive_LT.SetRange("BET FN Last Archived Version", true);
                                if PurchHeaderArchive_LT.FindFirst() and
                                   not PurchHeaderTemp_PT.Get(PurchHeaderArchive_LT."Document Type", PurchHeaderArchive_LT."No.")
                                then begin
                                    PurchHeaderTemp_PT.Init();
                                    PurchHeaderTemp_PT.TransferFields(PurchHeaderArchive_LT);
                                    PurchHeaderTemp_PT.Insert();
                                end;
                            until WhseRcptLine_LT.Next() = 0
                        else
                            exit(false);
                    end;
                end;

            DocumentSearch_PT."Document Type"::"Posted Whse. Receipt":
                begin
                    PostedWhseRcptLine_LT.Reset();
                    PostedWhseRcptLine_LT.SetRange("No.", DocumentSearch_PT."Source No.");
                    PostedWhseRcptLine_LT.SetRange("Source Type", Database::"Purchase Line");
                    PostedWhseRcptLine_LT.SetRange("Source Subtype", PostedWhseRcptLine_LT."Source Subtype"::"1");
                    if PostedWhseRcptLine_LT.Find('-') then
                        repeat
                            PurchHeaderArchive_LT.Reset();
                            PurchHeaderArchive_LT.SetRange("Document Type", PurchHeaderArchive_LT."Document Type"::Order);
                            PurchHeaderArchive_LT.SetRange("No.", PostedWhseRcptLine_LT."Source No.");
                            PurchHeaderArchive_LT.SetRange("BET FN Last Archived Version", true);
                            if PurchHeaderArchive_LT.FindFirst() and
                               not PurchHeaderTemp_PT.Get(PurchHeaderArchive_LT."Document Type", PurchHeaderArchive_LT."No.")
                            then begin
                                PurchHeaderTemp_PT.Init();
                                PurchHeaderTemp_PT.TransferFields(PurchHeaderArchive_LT);
                                PurchHeaderTemp_PT.Insert();
                            end;
                        until PostedWhseRcptLine_LT.Next() = 0
                    else
                        exit(false);
                end;
        end;

        exit(not PurchHeaderTemp_PT.IsEmpty());
    end;

    [Scope('OnPrem')]
    procedure InsertPurchHeader(var DocumentSearch_PT: Record "BET FN Document Search"; var PurchHeaderTemp_PT: Record "Purchase Header" temporary; RootDocNo_P: Code[20]; IsArchive_P: Boolean)
    var
        PurchaseOrderLbl: Label 'Purchase Order %1', Comment = '%1';
        ArchivedPurchaseOrderLbl: Label 'Arch. Purchase Order %1', Comment = '%1';
    begin
        DocumentSearch_PT.Init();
        DocumentSearch_PT."Document No." := RootDocNo_P;
        DocumentSearch_PT."Document Type" := DocumentSearch_PT."Document Type"::"Purch. Order";
        DocumentSearch_PT."Entry No." := DocumentSearch_PT."Entry No." + 1;
        DocumentSearch_PT.Indentation := Indentation_G + 1;
        DocumentSearch_PT."Source Type" := Database::"Purchase Header";
        DocumentSearch_PT."Source Subtype" := PurchHeaderTemp_PT."Document Type".AsInteger();
        DocumentSearch_PT."Source No." := PurchHeaderTemp_PT."No.";
        if not IsArchive_P then
            DocumentSearch_PT.Description := CopyStr(StrSubstNo(PurchaseOrderLbl, PurchHeaderTemp_PT."No."), 1, 80)
        else
            DocumentSearch_PT.Description := CopyStr(StrSubstNo(ArchivedPurchaseOrderLbl, PurchHeaderTemp_PT."No."), 1, 80);
        DocumentSearch_PT."Order No." := PurchHeaderTemp_PT."No.";
        DocumentSearch_PT."Destination Type" := DocumentSearch_PT."Destination Type"::Vendor;
        DocumentSearch_PT."Destination No." := PurchHeaderTemp_PT."Buy-from Vendor No.";
        DocumentSearch_PT."Destination Name" := PurchHeaderTemp_PT."Buy-from Vendor Name";
        DocumentSearch_PT."Attached To Entry No." := 0;
        DocumentSearch_PT.Insert();
    end;

    [Scope('OnPrem')]
    procedure GetAssignedPurchDocuments(var PurchHeader_PT: Record "Purchase Header" temporary; LastEntry_P: Integer; var DocumentSearch_PT: Record "BET FN Document Search"; RootDocNo_P: Code[20]; Indentation_P: Integer)
    var
        TempWhseRcptHeader_LTT: Record "Warehouse Receipt Header" temporary;
        WhseRcptHeader_LT: Record "Warehouse Receipt Header";
        WhseRcptLine_LT: Record "Warehouse Receipt Line";
        PostedWhseRcptLine_LT: Record "Posted Whse. Receipt Line";
        PostedWhseRcptLine2_LT: Record "Posted Whse. Receipt Line";
        TempPurchInvoiceHeader_LTT: Record "Purch. Inv. Header" temporary;
        TempPurchRcptHeader_LTT: Record "Purch. Rcpt. Header" temporary;
        TempAdviceHeader_LTT: Record "BET FN Advice Header" temporary;
        AdviceLine_LT: Record "BET FN Advice Line";
        PostedAdviceLine_LT: Record "BET FN Posted Advice Line";
        PostedAdviceHeader_LT: Record "BET FN Posted Advice Header";
        PurchRcptHeader_LT: Record "Purch. Rcpt. Header";
        PurchInvoiceLine_LT: Record "Purch. Inv. Line";
        PurchaseLine_LT: Record "Purchase Line";
        TempSalesHeader_LTT: Record "Sales Header" temporary;
        SalesLine_LT: Record "Sales Line";
        NextEntryNo_L: Integer;
        LastAttachedToEntryNo_L: Integer;
        Found_L: Boolean;
        BelongsToRoot_L: Boolean;
        OriginalSearched_L: Boolean;
        j: Integer;
        i: Integer;
        WhseReceiptLbl: Label 'Wareneingang %1', Comment = '%1';
        PostedWhseReceiptLbl: Label 'Geb. Wareneingang %1 (%2)', Comment = '%1 %2';
        PurchaseInvoiceLbl: Label 'EK-Rechnung %1', Comment = '%1';
        PostedPurchaseInvoiceLbl: Label 'Geb. EK-Rechnung %1', Comment = '%1';
        PurchaseShipmentLbl: Label 'EK-Lieferung %1', Comment = '%1';
        AdviceLbl: Label 'Advice %1', Comment = '%1';
        PostedAdviceLbl: Label 'Geb. Avis %1', Comment = '%1';
        SalesOrderLbl: Label 'Sales Order (Special) %1', Comment = '%1';
    begin
        NextEntryNo_L := LastEntry_P;

        //zugehörige Aufträge (Special)
        TempSalesHeader_LTT.Reset();
        TempSalesHeader_LTT.DeleteAll();

        SalesLine_LT.Reset();
        SalesLine_LT.SetCurrentKey("Document Type", "Document No.", "Line No.");
        SalesLine_LT.SetRange("Document Type", SalesLine_LT."Document Type"::Order);
        SalesLine_LT.SetRange("Special Order", true);
        SalesLine_LT.SetRange("Special Order Purchase No.", PurchHeader_PT."No.");
        if SalesLine_LT.FindSet() then
            repeat
                if not TempSalesHeader_LTT.Get(SalesLine_LT."Document Type", SalesLine_LT."Document No.") then begin
                    TempSalesHeader_LTT.Init();
                    TempSalesHeader_LTT."Document Type" := SalesLine_LT."Document Type";
                    TempSalesHeader_LTT."No." := SalesLine_LT."Document No.";
                    TempSalesHeader_LTT.Insert();

                    NextEntryNo_L += 1;
                    OriginalSearched_L := (RootDocNo_P = DocumentSearch_PT."Source No.") or
                                          (RootDocNo_P = PurchHeader_PT."No.");
                    InsertDocumentSearch(RootDocNo_P,
                                         DocumentSearch_PT."Document Type"::"Sales Order",
                                         NextEntryNo_L,
                                         Indentation_P + 1,
                                         Database::"Sales Header",
                                         SalesLine_LT."Document Type".AsInteger(),
                                         SalesLine_LT."Document No.",
                                         CopyStr(StrSubstNo(SalesOrderLbl, SalesLine_LT."Document No."), 1, 80),
                                         PurchHeader_PT."No.",
                                         DocumentSearch_PT."Destination Type"::Customer,
                                         PurchHeader_PT."Buy-from Vendor No.",
                                         PurchHeader_PT."Buy-from Vendor Name",
                                         OriginalSearched_L,
                                         LastEntry_P,
                                         0D,
                                         DocumentSearch_PT
                                         );

                    Found_L := true;

                end;
            until PurchaseLine_LT.Next() = 0;

        //zugehörige Aufträge (Direkt)
        SalesLine_LT.Reset();
        SalesLine_LT.SetCurrentKey("Document Type", "Document No.", "Line No.");
        SalesLine_LT.SetRange("Document Type", SalesLine_LT."Document Type"::Order);
        SalesLine_LT.SetRange("Drop Shipment", true);
        SalesLine_LT.SetRange("Purchase Order No.", PurchHeader_PT."No.");
        if SalesLine_LT.FindSet() then
            repeat
                if not TempSalesHeader_LTT.Get(SalesLine_LT."Document Type", SalesLine_LT."Document No.") then begin
                    TempSalesHeader_LTT.Init();
                    TempSalesHeader_LTT."Document Type" := SalesLine_LT."Document Type";
                    TempSalesHeader_LTT."No." := SalesLine_LT."Document No.";
                    TempSalesHeader_LTT.Insert();

                    NextEntryNo_L += 1;
                    OriginalSearched_L := (RootDocNo_P = DocumentSearch_PT."Source No.") or
                                          (RootDocNo_P = PurchHeader_PT."No.");
                    InsertDocumentSearch(RootDocNo_P,
                                         DocumentSearch_PT."Document Type"::"Sales Order",
                                         NextEntryNo_L,
                                         Indentation_P + 1,
                                         Database::"Sales Header",
                                         SalesLine_LT."Document Type".AsInteger(),
                                         SalesLine_LT."Document No.",
                                         CopyStr(StrSubstNo(SalesOrderLbl, SalesLine_LT."Document No."), 1, 80),
                                         PurchHeader_PT."No.",
                                         DocumentSearch_PT."Destination Type"::Customer,
                                         PurchHeader_PT."Buy-from Vendor No.",
                                         PurchHeader_PT."Buy-from Vendor Name",
                                         OriginalSearched_L,
                                         LastEntry_P,
                                         0D,
                                         DocumentSearch_PT
                                         );

                    Found_L := true;

                end;
            until PurchaseLine_LT.Next() = 0;

        //WE pro Bestellung
        TempWhseRcptHeader_LTT.Reset();
        TempWhseRcptHeader_LTT.DeleteAll();

        WhseRcptLine_LT.Reset();
        WhseRcptLine_LT.SetCurrentKey("Source Type", "Source Subtype", "Source No.");
        WhseRcptLine_LT.SetRange("Source Type", Database::"Purchase Line");
        WhseRcptLine_LT.SetRange("Source Subtype", PurchHeader_PT."Document Type");
        WhseRcptLine_LT.SetRange("Source No.", PurchHeader_PT."No.");
        if WhseRcptLine_LT.Find('-') then
            repeat
                if not TempWhseRcptHeader_LTT.Get(WhseRcptLine_LT."No.") then begin
                    WhseRcptHeader_LT.Get(WhseRcptLine_LT."No.");
                    TempWhseRcptHeader_LTT.Init();
                    TempWhseRcptHeader_LTT."No." := WhseRcptLine_LT."No.";
                    TempWhseRcptHeader_LTT.Insert();

                    NextEntryNo_L += 1;
                    OriginalSearched_L := (RootDocNo_P = DocumentSearch_PT."Source No.") or
                                          (RootDocNo_P = WhseRcptLine_LT."Source No.");
                    InsertDocumentSearch(RootDocNo_P,
                                         DocumentSearch_PT."Document Type"::"Whse. Receipt",
                                         NextEntryNo_L,
                                         Indentation_P + 1,
                                         Database::"Warehouse Receipt Header",
                                         0,
                                         WhseRcptHeader_LT."No.",
                                         CopyStr(StrSubstNo(WhseReceiptLbl, WhseRcptHeader_LT."No."), 1, 80),
                                         WhseRcptLine_LT."Source No.",
                                         DocumentSearch_PT."Destination Type"::Vendor,
                                         PurchHeader_PT."Buy-from Vendor No.",
                                         PurchHeader_PT."Buy-from Vendor Name",
                                         OriginalSearched_L,
                                         LastEntry_P,
                                         0D,
                                         DocumentSearch_PT
                                         );
                    Found_L := true;
                end;
            until WhseRcptLine_LT.Next() = 0;

        //Gebuchte WE
        PostedWhseRcptLine_LT.Reset();
        PostedWhseRcptLine_LT.SetCurrentKey("Source Type", "Source Subtype", "Source No.");
        PostedWhseRcptLine_LT.SetRange("Source Type", Database::"Purchase Line");
        PostedWhseRcptLine_LT.SetRange("Source Subtype", PurchHeader_PT."Document Type");
        PostedWhseRcptLine_LT.SetRange("Source No.", PurchHeader_PT."No.");
        if PostedWhseRcptLine_LT.Find('-') then
            repeat
                BelongsToRoot_L := false;

                TempPurchInvoiceHeader_LTT.Reset();
                TempPurchInvoiceHeader_LTT.DeleteAll();
                TempPurchRcptHeader_LTT.Reset();
                TempPurchRcptHeader_LTT.DeleteAll();
                TempAdviceHeader_LTT.Reset();
                TempAdviceHeader_LTT.DeleteAll();

                if not TempWhseRcptHeader_LTT.Get(PostedWhseRcptLine_LT."No.") then begin
                    TempWhseRcptHeader_LTT.Init();
                    TempWhseRcptHeader_LTT."No." := PostedWhseRcptLine_LT."No.";
                    TempWhseRcptHeader_LTT.Insert();

                    NextEntryNo_L += 1;

                    BelongsToRoot_L := (RootDocNo_P = DocumentSearch_PT."Source No.") or
                                       (RootDocNo_P = PostedWhseRcptLine_LT."Whse. Receipt No.") or
                                       (RootDocNo_P = PostedWhseRcptLine_LT."Source No.");

                    InsertDocumentSearch(RootDocNo_P,
                                         DocumentSearch_PT."Document Type"::"Posted Whse. Receipt",
                                         NextEntryNo_L,
                                         Indentation_P + 1,
                                         Database::"Posted Whse. Receipt Header",
                                         0,
                                         PostedWhseRcptLine_LT."No.",
                                         CopyStr(StrSubstNo(PostedWhseReceiptLbl, PostedWhseRcptLine_LT."No.", PostedWhseRcptLine_LT."Whse. Receipt No."), 1, 80),
                                         PostedWhseRcptLine_LT."Source No.",
                                         DocumentSearch_PT."Destination Type"::Vendor,
                                         PurchHeader_PT."Buy-from Vendor No.",
                                         PurchHeader_PT."Buy-from Vendor Name",
                                         BelongsToRoot_L,
                                         LastEntry_P,
                                         PostedWhseRcptLine_LT."Posting Date",
                                         DocumentSearch_PT
                                         );

                    LastAttachedToEntryNo_L := DocumentSearch_PT."Entry No.";

                    //Avis
                    AdviceLine_LT.Reset();
                    AdviceLine_LT.SetCurrentKey("Source No.");
                    AdviceLine_LT.SetRange("Posted Whse. Receipt No.", PostedWhseRcptLine_LT."No.");
                    AdviceLine_LT.SetRange("Source No.", PurchHeader_PT."No.");
                    if AdviceLine_LT.FindSet() then
                        repeat
                            if not TempAdviceHeader_LTT.Get(AdviceLine_LT."Document No.") then begin
                                TempAdviceHeader_LTT.Init();
                                TempAdviceHeader_LTT."No." := AdviceLine_LT."Document No.";
                                TempAdviceHeader_LTT.Insert();

                                NextEntryNo_L += 1;

                                InsertDocumentSearch(RootDocNo_P,
                                                     DocumentSearch_PT."Document Type"::Advice,
                                                     NextEntryNo_L,
                                                     Indentation_P + 2,
                                                     Database::"BET FN Advice Header",
                                                     0,
                                                     AdviceLine_LT."Document No.",
                                                     CopyStr(StrSubstNo(AdviceLbl, AdviceLine_LT."Document No."), 1, 80),
                                                     AdviceLine_LT."Source No.",
                                                     DocumentSearch_PT."Destination Type"::Vendor,
                                                     PurchHeader_PT."Buy-from Vendor No.",
                                                     PurchHeader_PT."Buy-from Vendor Name",
                                                     BelongsToRoot_L,
                                                     LastAttachedToEntryNo_L,
                                                     AdviceLine_LT."Posting Date",
                                                     DocumentSearch_PT
                                                     );

                                j := DocumentSearch_PT."Entry No.";

                                // WE zu Avis
                                WhseRcptLine_LT.Reset();
                                WhseRcptLine_LT.SetCurrentKey("Source Type", "Source Subtype", "Source No.");
                                WhseRcptLine_LT.SetRange("Source Type", Database::"BET FN Advice Line");
                                WhseRcptLine_LT.SetRange("Source Subtype", 0);
                                WhseRcptLine_LT.SetRange("Source No.", TempAdviceHeader_LTT."No.");

                                if WhseRcptLine_LT.Find('-') then
                                    repeat
                                        if not TempWhseRcptHeader_LTT.Get(WhseRcptLine_LT."No.") then begin
                                            WhseRcptHeader_LT.Get(WhseRcptLine_LT."No.");
                                            TempWhseRcptHeader_LTT.Init();
                                            TempWhseRcptHeader_LTT."No." := WhseRcptLine_LT."No.";
                                            TempWhseRcptHeader_LTT.Insert();

                                            NextEntryNo_L += 1;

                                            OriginalSearched_L := (RootDocNo_P = DocumentSearch_PT."Source No.") or
                                                                  (RootDocNo_P = WhseRcptLine_LT."Source No.");

                                            InsertDocumentSearch(RootDocNo_P,
                                                                 DocumentSearch_PT."Document Type"::"Whse. Receipt",
                                                                 NextEntryNo_L,
                                                                 Indentation_P + 3,
                                                                 Database::"Warehouse Receipt Header",
                                                                 0,
                                                                 WhseRcptHeader_LT."No.",
                                                                 CopyStr(StrSubstNo(WhseReceiptLbl, WhseRcptHeader_LT."No."), 1, 80),
                                                                 WhseRcptLine_LT."Source No.",
                                                                 DocumentSearch_PT."Destination Type"::Vendor,
                                                                 PurchHeader_PT."Buy-from Vendor No.",
                                                                 PurchHeader_PT."Buy-from Vendor Name",
                                                                 OriginalSearched_L,
                                                                 j,
                                                                 0D,
                                                                 DocumentSearch_PT
                                                                 );
                                            Found_L := true;
                                        end;
                                    until WhseRcptLine_LT.Next() = 0;

                                //Geb. WE zu offenem Avis
                                PostedWhseRcptLine2_LT.Reset();
                                PostedWhseRcptLine2_LT.SetCurrentKey("Source Type", "Source Subtype", "Source No.");
                                PostedWhseRcptLine2_LT.SetRange("Source Type", Database::"BET FN Advice Line");
                                PostedWhseRcptLine2_LT.SetRange("Source Subtype", 0);
                                PostedWhseRcptLine2_LT.SetRange("Source No.", TempAdviceHeader_LTT."No.");

                                if PostedWhseRcptLine2_LT.Find('-') then
                                    repeat
                                        if not TempWhseRcptHeader_LTT.Get(PostedWhseRcptLine2_LT."No.") then begin
                                            TempWhseRcptHeader_LTT.Init();
                                            TempWhseRcptHeader_LTT."No." := PostedWhseRcptLine2_LT."No.";
                                            TempWhseRcptHeader_LTT.Insert();

                                            NextEntryNo_L += 1;

                                            BelongsToRoot_L := (RootDocNo_P = DocumentSearch_PT."Source No.") or
                                                               (RootDocNo_P = PostedWhseRcptLine2_LT."Whse. Receipt No.") or
                                                               (RootDocNo_P = PostedWhseRcptLine2_LT."Source No.");

                                            InsertDocumentSearch(RootDocNo_P,
                                                                 DocumentSearch_PT."Document Type"::"Posted Whse. Receipt",
                                                                 NextEntryNo_L,
                                                                 Indentation_P + 3,
                                                                 Database::"Posted Whse. Receipt Header",
                                                                 0,
                                                                 PostedWhseRcptLine2_LT."No.",
                                                                 CopyStr(StrSubstNo(PostedWhseReceiptLbl, PostedWhseRcptLine2_LT."No.", PostedWhseRcptLine2_LT."Whse. Receipt No."), 1, 80),
                                                                 PostedWhseRcptLine2_LT."Source No.",
                                                                 DocumentSearch_PT."Destination Type"::Vendor,
                                                                 PurchHeader_PT."Buy-from Vendor No.",
                                                                 PurchHeader_PT."Buy-from Vendor Name",
                                                                 BelongsToRoot_L,
                                                                 j,
                                                                 PostedWhseRcptLine2_LT."Posting Date",
                                                                 DocumentSearch_PT
                                                                 );
                                        end;
                                    until PostedWhseRcptLine2_LT.Next() = 0;
                                Found_L := true;
                            end;
                        until AdviceLine_LT.Next() = 0
                    else begin
                        //Geb. Avis
                        PostedAdviceLine_LT.Reset();
                        PostedAdviceLine_LT.SetCurrentKey("Source No.");
                        PostedAdviceLine_LT.SetRange("Source No.", PurchHeader_PT."No.");
                        PostedAdviceLine_LT.SetRange("Posted Whse. Receipt No.", PostedWhseRcptLine_LT."No.");
                        PostedAdviceLine_LT.SetRange(Finished, false);
                        if PostedAdviceLine_LT.FindSet() then
                            repeat
                                if not TempAdviceHeader_LTT.Get(PostedAdviceLine_LT."Document No.") then begin
                                    TempAdviceHeader_LTT.Init();
                                    TempAdviceHeader_LTT."No." := PostedAdviceLine_LT."Document No.";
                                    TempAdviceHeader_LTT.Insert();

                                    NextEntryNo_L += 1;

                                    InsertDocumentSearch(RootDocNo_P,
                                                        DocumentSearch_PT."Document Type"::"Posted Advice",
                                                        NextEntryNo_L,
                                                        Indentation_P + 2,
                                                        Database::"BET FN Posted Advice Header",
                                                        0,
                                                        PostedAdviceLine_LT."Document No.",
                                                        CopyStr(StrSubstNo(PostedAdviceLbl, PostedAdviceLine_LT."Document No."), 1, 80),
                                                        PostedAdviceLine_LT."Source No.",
                                                        DocumentSearch_PT."Destination Type"::Vendor,
                                                        PurchHeader_PT."Buy-from Vendor No.",
                                                        PurchHeader_PT."Buy-from Vendor Name",
                                                        BelongsToRoot_L,
                                                        LastAttachedToEntryNo_L,
                                                        PostedAdviceLine_LT."Posting Date",
                                                        DocumentSearch_PT
                                                        );
                                    i := DocumentSearch_PT."Entry No.";

                                    //Geb. WE zu Avis
                                    PostedAdviceHeader_LT.Get(PostedAdviceLine_LT."Document No.");
                                    PostedWhseRcptLine2_LT.Reset();
                                    PostedWhseRcptLine2_LT.SetCurrentKey("Source Type", "Source Subtype", "Source No.");
                                    PostedWhseRcptLine2_LT.SetRange("Source Type", Database::"BET FN Advice Line");
                                    PostedWhseRcptLine2_LT.SetRange("Source No.", PostedAdviceHeader_LT."Source Advice No.");
                                    PostedWhseRcptLine2_LT.SetRange("Posted Source No.", PostedAdviceHeader_LT."No.");
                                    if PostedWhseRcptLine2_LT.Find('-') then
                                        repeat
                                            if not TempWhseRcptHeader_LTT.Get(PostedWhseRcptLine2_LT."No.") then begin
                                                TempWhseRcptHeader_LTT.Init();
                                                TempWhseRcptHeader_LTT."No." := PostedWhseRcptLine2_LT."No.";
                                                TempWhseRcptHeader_LTT.Insert();

                                                NextEntryNo_L += 1;

                                                InsertDocumentSearch(RootDocNo_P,
                                                                      DocumentSearch_PT."Document Type"::"Posted Whse. Receipt",
                                                                      NextEntryNo_L,
                                                                      Indentation_P + 3,
                                                                      Database::"Posted Whse. Receipt Header",
                                                                      0,
                                                                      PostedWhseRcptLine2_LT."No.",
                                                                      CopyStr(StrSubstNo(PostedWhseReceiptLbl, PostedWhseRcptLine2_LT."No.", PostedWhseRcptLine2_LT."Whse. Receipt No."), 1, 80),
                                                                      PostedWhseRcptLine2_LT."Source No.",
                                                                      DocumentSearch_PT."Destination Type"::Vendor,
                                                                      PurchHeader_PT."Buy-from Vendor No.",
                                                                      PurchHeader_PT."Buy-from Vendor Name",
                                                                      BelongsToRoot_L,
                                                                      i,
                                                                      PostedWhseRcptLine2_LT."Posting Date",
                                                                      DocumentSearch_PT
                                                                      );
                                            end;
                                        until PostedWhseRcptLine2_LT.Next() = 0;

                                    Found_L := true;
                                end;
                            until PostedAdviceLine_LT.Next() = 0;
                    end;


                    //Lieferung
                    if PurchRcptHeader_LT.Get(PostedWhseRcptLine_LT."Posted Source No.") then
                        if not TempPurchRcptHeader_LTT.Get(PurchRcptHeader_LT."No.") then begin
                            TempPurchRcptHeader_LTT.Init();
                            TempPurchRcptHeader_LTT."No." := PurchRcptHeader_LT."No.";
                            TempPurchRcptHeader_LTT.Insert();

                            NextEntryNo_L += 1;

                            InsertDocumentSearch(RootDocNo_P,
                                                DocumentSearch_PT."Document Type"::"Purch. Receipt",
                                                NextEntryNo_L,
                                                Indentation_P + 2,
                                                Database::"Purch. Rcpt. Header",
                                                0,
                                                PurchRcptHeader_LT."No.",
                                                CopyStr(StrSubstNo(PurchaseShipmentLbl, PurchRcptHeader_LT."No."), 1, 80),
                                                PurchRcptHeader_LT."Order No.",
                                                DocumentSearch_PT."Destination Type"::Vendor,
                                                PurchHeader_PT."Buy-from Vendor No.",
                                                PurchHeader_PT."Buy-from Vendor Name",
                                                BelongsToRoot_L,
                                                LastAttachedToEntryNo_L,
                                                PurchRcptHeader_LT."Posting Date",
                                                DocumentSearch_PT
                                                );
                            Found_L := true;
                        end;

                    //ungeb. Rechnung je WE
                    PurchaseLine_LT.Reset();
                    PurchaseLine_LT.SetCurrentKey("Receipt No.", "Receipt Line No.", "Document Type");
                    PurchaseLine_LT.SetRange("Receipt No.", PostedWhseRcptLine_LT."Posted Source No.");
                    PurchaseLine_LT.SetRange("Document Type", PurchaseLine_LT."Document Type"::Invoice);

                    if PurchaseLine_LT.FindSet() then
                        repeat
                            if not TempPurchInvoiceHeader_LTT.Get(PurchaseLine_LT."Document No.") then begin
                                TempPurchInvoiceHeader_LTT.Init();
                                TempPurchInvoiceHeader_LTT."No." := PurchaseLine_LT."Document No.";
                                TempPurchInvoiceHeader_LTT.Insert();

                                NextEntryNo_L += 1;

                                InsertDocumentSearch(RootDocNo_P,
                                                    DocumentSearch_PT."Document Type"::"Purch. Invoice",
                                                    NextEntryNo_L,
                                                    Indentation_P + 2,
                                                    Database::"Purchase Header",
                                                    PurchaseLine_LT."Document Type".AsInteger(),
                                                    PurchaseLine_LT."Document No.",
                                                    CopyStr(StrSubstNo(PurchaseInvoiceLbl, PurchaseLine_LT."Document No."), 1, 80),
                                                    PurchaseLine_LT."Order No.",
                                                    DocumentSearch_PT."Destination Type"::Vendor,
                                                    PurchHeader_PT."Buy-from Vendor No.",
                                                    PurchHeader_PT."Buy-from Vendor Name",
                                                    BelongsToRoot_L,
                                                    LastAttachedToEntryNo_L,
                                                    0D,
                                                    DocumentSearch_PT
                                                    );


                                Found_L := true;
                            end;
                        until PurchaseLine_LT.Next() = 0;

                    //Rechnungen je WE
                    PurchInvoiceLine_LT.Reset();
                    PurchInvoiceLine_LT.SetCurrentKey("Order No.");
                    PurchInvoiceLine_LT.SetRange("Order No.", PurchHeader_PT."No.");
                    PurchInvoiceLine_LT.SetRange("BET FN Receipt No FN", PostedWhseRcptLine_LT."Posted Source No.");
                    if PurchInvoiceLine_LT.FindSet() then
                        repeat
                            if not TempPurchInvoiceHeader_LTT.Get(PurchInvoiceLine_LT."Document No.") then begin
                                TempPurchInvoiceHeader_LTT.Init();
                                TempPurchInvoiceHeader_LTT."No." := PurchInvoiceLine_LT."Document No.";
                                TempPurchInvoiceHeader_LTT.Insert();

                                NextEntryNo_L += 1;

                                InsertDocumentSearch(RootDocNo_P,
                                                    DocumentSearch_PT."Document Type"::"Posted Purch. Invoice",
                                                    NextEntryNo_L,
                                                    Indentation_P + 2,
                                                    Database::"Purch. Inv. Header",
                                                    0,
                                                    PurchInvoiceLine_LT."Document No.",
                                                    CopyStr(StrSubstNo(PostedPurchaseInvoiceLbl, PurchInvoiceLine_LT."Document No."), 1, 80),
                                                    PurchInvoiceLine_LT."Order No.",
                                                    DocumentSearch_PT."Destination Type"::Vendor,
                                                    PurchHeader_PT."Buy-from Vendor No.",
                                                    PurchHeader_PT."Buy-from Vendor Name",
                                                    BelongsToRoot_L,
                                                    LastAttachedToEntryNo_L,
                                                    PurchInvoiceLine_LT."Posting Date",
                                                    DocumentSearch_PT
                                                    );


                                Found_L := true;
                            end;
                        until PurchInvoiceLine_LT.Next() = 0;
                end;
            until PostedWhseRcptLine_LT.Next() = 0;

        //if not POSTED BY WAREHOUSE RECEIPT
        /*
        if not Found_L then begin
          //Receipt
          PurchRcptHeader_LT.Reset();
          PurchRcptHeader_LT.SetRange("Order No.",PurchHeader_PT."No.");
          IF PurchRcptHeader_LT.Find('-') then begin
            REPEAT
              NextEntryNo_L += 1;
              DocumentSearch_PT.Init();
              DocumentSearch_PT."Document No." := RootDocNo_P;
              DocumentSearch_PT."Document Type" := DocumentSearch_PT."Document Type"::"Purch. Receipt";
              DocumentSearch_PT."Entry No." := NextEntryNo_L;
              DocumentSearch_PT.Indentation := Indentation_P + 1;
              DocumentSearch_PT."Source Type" := Database::"Purch. Rcpt. Header";
              DocumentSearch_PT."Source Subtype" := 0;
              DocumentSearch_PT."Source No." := PurchRcptHeader_LT."No.";
              DocumentSearch_PT.Description := COPYSTR(StrSubstNo(Text005_L,PurchRcptHeader_LT."No."),1,80);
              DocumentSearch_PT."Order No." := PurchRcptHeader_LT."Order No.";
              DocumentSearch_PT."Destination Type" := DocumentSearch_PT."Destination Type"::Vendor;
              DocumentSearch_PT."Destination No." := PurchHeader_PT."Buy-from Vendor No.";
              DocumentSearch_PT."Destination Name" := PurchHeader_PT."Buy-from Vendor Name";
              DocumentSearch_PT."Attached To Entry No." := LastEntry_P;
              DocumentSearch_PT."Posting Date" := PurchRcptHeader_LT."Posting Date";
              DocumentSearch_PT."Originally Searched" := (RootDocNo_P = DocumentSearch_PT."Source No.") OR
                                                      (RootDocNo_P = PurchRcptHeader_LT."Order No.");
              DocumentSearch_PT.Insert();
            until PurchRcptHeader_LT.Next() = 0;
          end;
        
          //Invoice
          PurchInvoiceHeader_LT.Reset();
          PurchInvoiceHeader_LT.SetRange("Order No.",PurchHeader_PT."No.");
          IF PurchInvoiceHeader_LT.Find('-') then begin
            REPEAT
              NextEntryNo_L += 1;
              DocumentSearch_PT.Init();
              DocumentSearch_PT."Document No." := RootDocNo_P;
              DocumentSearch_PT."Document Type" := DocumentSearch_PT."Document Type"::"Posted Purch. Invoice";
              DocumentSearch_PT."Entry No." := NextEntryNo_L;
              DocumentSearch_PT.Indentation := Indentation_P + 1;
              DocumentSearch_PT."Source Type" := Database::"Purch. Inv. Header";
              DocumentSearch_PT."Source Subtype" := 0;
              DocumentSearch_PT."Source No." := PurchInvoiceHeader_LT."No.";
              DocumentSearch_PT.Description := COPYSTR(StrSubstNo(Text004_L,PurchInvoiceLine_LT."Document No."),1,80);
              DocumentSearch_PT."Order No." := PurchInvoiceHeader_LT."Order No.";
              DocumentSearch_PT."Destination Type" := DocumentSearch_PT."Destination Type"::Vendor;
              DocumentSearch_PT."Destination No." := PurchHeader_PT."Buy-from Vendor No.";
              DocumentSearch_PT."Destination Name" := PurchHeader_PT."Buy-from Vendor Name";
              DocumentSearch_PT."Attached To Entry No." := LastEntry_P;
              DocumentSearch_PT."Posting Date" := PurchInvoiceHeader_LT."Posting Date";
              DocumentSearch_PT."Originally Searched" := (RootDocNo_P = DocumentSearch_PT."Source No.") OR
                                                      (RootDocNo_P = PurchInvoiceHeader_LT."Order No.");
              DocumentSearch_PT.Insert();
            until PurchInvoiceHeader_LT.Next() = 0;
          end;
        end;
        */

    end;
}

