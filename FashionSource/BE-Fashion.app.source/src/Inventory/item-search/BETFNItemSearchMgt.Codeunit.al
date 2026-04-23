/// <summary>
/// [item-search]
/// </summary>
codeunit 5079232 "BET FN Item Search Mgt."
{
    Access = Public;
    Permissions = tabledata "BET FN Colours Assigned" = r,
                      tabledata "BET FN Fashion Setup" = r,
                      tabledata "BET FN Item Search" = rid,
                      tabledata "BET FN Label Print Job Header" = r,
                      tabledata "BET FN Label Print Job Line" = r,
                      tabledata "BET FN Mob Storemanager Setup" = r,
                      tabledata "BET FN Season Colour" = r,
                      tabledata "BET FN Related Customers Buf" = rimd,
                      tabledata "BET FN Related Sales Order Buf" = rimd,
                      tabledata "Item" = r,
                      tabledata "Item Ledger Entry" = r,
                      tabledata "Item Variant" = r,
                      tabledata "Location" = r,
                      tabledata "Price List Line" = r,
                      tabledata "Purchase Line" = r,
                      tabledata "Purchase Line Archive" = r,
                      tabledata "Sales Header" = r,
                      tabledata "Sales Invoice Line" = r,
                      tabledata "Sales Line" = r,
                      tabledata "Sales Line Archive" = r,
                      tabledata "Transfer Header" = rmi,
                      tabledata "Transfer Line" = ri,
                      tabledata "Transfer Route" = r,
                      tabledata "User Setup" = r;

    var
        OnlyWithInventory_G: Boolean;
        ParaTallSmall_G: Code[10];
        Window_G: Dialog;
        Count_G: Integer;
        MaxNoOfEntries_G: Integer;
        Total_G: Integer;
        FilteringItemsLbl: Label 'Filtering Items';
        GettingItemsLbl: Label 'Getting Items';
        ItemLbl: Label 'Item';
        StepLbl: Label 'Step';
        SearchOption_G: Option "Nur ganzes Feld suchen","Am Beginn des Feldes","Teil des Feldinhaltes suchen";

    /// <summary>
    /// GetCustomers.
    /// </summary>
    /// <param name="SearchTable_PT">VAR Record "BET FN Item Search".</param>
    /// <param name="RelatedCustomers_PT">VAR Record "BET FN Related Customers Buf".</param>
    procedure GetCustomers(var SearchTable_PT: Record "BET FN Item Search"; var RelatedCustomers_PT: Record "BET FN Related Customers Buf")
    var
        SalesInvLine_LT: Record "Sales Invoice Line";
        SalesLine2_LT: Record "Sales Line";
        SalesLine_LT: Record "Sales Line";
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

    /// <summary>
    /// GetOrders.
    /// </summary>
    /// <param name="SearchTable_PT">VAR Record "BET FN Item Search".</param>
    /// <param name="RelatedOrders_PT">VAR Record "BET FN Related Sales Order Buf".</param>
    procedure GetOrders(var SearchTable_PT: Record "BET FN Item Search"; var RelatedOrders_PT: Record "BET FN Related Sales Order Buf")
    var
        SalesHeader_LT: Record "Sales Header";
        SalesLine2_LT: Record "Sales Line";
        SalesLine_LT: Record "Sales Line";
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

    /// <summary>
    /// ItemSearch.
    /// </summary>
    /// <param name="SearchTable_PT">VAR Record "BET FN Item Search".</param>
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

    /// <summary>
    /// SetOnlyWithInventory.
    /// </summary>
    /// <param name="SetOnlyWithInventory_P">Boolean.</param>
    procedure SetOnlyWithInventory(SetOnlyWithInventory_P: Boolean)
    begin
        OnlyWithInventory_G := SetOnlyWithInventory_P;
    end;

    /// <summary>
    /// SetSearchOptions.
    /// </summary>
    /// <param name="SearchOption_P">Option "Nur ganzes Feld suchen","Am Beginn des Feldes","Teil des Feldinhaltes suchen".</param>
    /// <param name="ParaTallSmall_P">Code[10].</param>
    /// <param name="MaxNoOfEntries_P">Integer.</param>
    procedure SetSearchOptions(SearchOption_P: Option "Nur ganzes Feld suchen","Am Beginn des Feldes","Teil des Feldinhaltes suchen"; ParaTallSmall_P: Code[10]; MaxNoOfEntries_P: Integer)
    begin
        SearchOption_G := SearchOption_P;
        ParaTallSmall_G := ParaTallSmall_P;
        MaxNoOfEntries_G := MaxNoOfEntries_P;
    end;

    local procedure DetailSearchItems(var SearchTable_PT: Record "BET FN Item Search"; var Item_PT: Record Item): Boolean
    var
        ColoursAssigned_LT: Record "BET FN Colours Assigned";
        SeasonColour_LT: Record "BET FN Season Colour";
        ItemLedgerEntry_LT: Record "Item Ledger Entry";
        ItemVariant_LT: Record "Item Variant";
        PurchLine_LT: Record "Purchase Line";
        PurchLineArchive_LT: Record "Purchase Line Archive";
        SalesInvLine_LT: Record "Sales Invoice Line";
        SalesLine_LT: Record "Sales Line";
        SalesLineArchive_LT: Record "Sales Line Archive";
        Copy_L: Boolean;
        UnitPrice_L: Decimal;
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
            ColoursAssigned_LT.SetFilter("Colour Code", SearchTable_PT.GetFilter("Colour Filter"));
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
                // V16 Price Calculation
                Copy_L := FilterSalesPriceV16(SearchTable_PT, Item_PT, UnitPrice_L, '', WorkDate());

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
            SearchTable_PT."Vendor Item No." := CopyStr(Item_PT."Vendor Item No.", 1, MaxStrLen(SearchTable_PT."Vendor Item No."));
            SearchTable_PT."Vendor No." := Item_PT."Vendor No.";
            SearchTable_PT.Brand := Item_PT."BET FN Brand";
            SearchTable_PT."Item Category Code" := Item_PT."Item Category Code";
            SearchTable_PT."Main Waregroup Code" := Item_PT."BET FN Main Waregroup";
            SearchTable_PT."Division Code" := Item_PT."BET FN Division";
            SearchTable_PT."Season Code" := Item_PT."BET FN Season";
            SearchTable_PT."Collection No." := Item_PT."BET FN Collection";
            OnBeforeInsertItemSearch(SearchTable_PT, Item_PT);
            SearchTable_PT.Insert();
        end;

        exit(Copy_L);
    end;

    /// <summary>
    /// Find sales price for given parameters.
    /// </summary>
    /// <param name="SearchTable">Specifies the search table</param>
    /// <param name="Item">Specifies the item</param>
    /// <param name="UnitPrice">Specifies the found unit price</param>
    /// <param name="CurrencyCode">Specifies the currency code (optional)</param>
    /// <param name="StartingDate">Specifies the starting date of the unit price</param>
    /// <returns>true, if a sales price has been found</returns>
    local procedure FilterSalesPriceV16(var SearchTable: Record "BET FN Item Search"; var Item: Record Item; var UnitPrice: Decimal; CurrencyCode: Code[10]; StartingDate: Date): Boolean
    var
        FashionSetup: Record "BET FN Fashion Setup";
        PriceListLine: Record "Price List Line";
    begin
        FashionSetup.Get();
        PriceListLine.Reset();
        PriceListLine.SetRange("Asset Type", PriceListLine."Asset Type"::Item);
        PriceListLine.SetRange("Asset No.", Item."No.");
        PriceListLine.SetFilter(PriceListLine."Ending Date", '%1|>=%2', 0D, StartingDate);
        PriceListLine.SetFilter(PriceListLine."Currency Code", '%1|%2', CurrencyCode, '');
        if Item."Base Unit of Measure" <> '' then
            PriceListLine.SetFilter(PriceListLine."Unit of Measure Code", '%1|%2', Item."Base Unit of Measure", '');
        PriceListLine.SetRange(PriceListLine."Starting Date", 0D, StartingDate);

        if FashionSetup."Retail Price Group" <> '' then begin
            PriceListLine.SetRange("Source Type", PriceListLine."Source Type"::"Customer Price Group");
            PriceListLine.SetRange("Source No.", FashionSetup."Retail Price Group");
        end;

        if SearchTable.GetFilter("Sales Price Filter") <> '' then
            PriceListLine.SetFilter(PriceListLine."Unit Price", SearchTable.GetFilter("Sales Price Filter"));

        if PriceListLine.FindFirst() and (PriceListLine."Unit Price" <> 0) then begin
            UnitPrice := PriceListLine."Unit Price";
            exit(true);
        end;

    end;

    local procedure GetFilterString(FilterString_P: Text[1024]): Text[1024]
    begin
        if FilterString_P <> '' then
            case SearchOption_G of
                0:
                    exit(CopyStr(ParaTallSmall_G + FilterString_P, 1, 1024));
                1:
                    exit(CopyStr(ParaTallSmall_G + FilterString_P + '*', 1, 1024));
                2:
                    exit(CopyStr(ParaTallSmall_G + '*' + FilterString_P + '*', 1, 1024));
            end;
    end;

    local procedure PreSearchItems(var SearchTable_PT: Record "BET FN Item Search")
    var
        Item_LT: Record Item;
        MaxCount_L: Integer;
    begin
        Item_LT.Reset();

        if SearchTable_PT.GetFilter("Item No. Filter") <> '' then
            Item_LT.SetFilter("No.", GetFilterString(CopyStr(SearchTable_PT.GetFilter("Item No. Filter"), 1, 1024)));

        if SearchTable_PT.GetFilter("Item No. 2 Filter") <> '' then
            Item_LT.SetFilter("No. 2", GetFilterString(CopyStr(SearchTable_PT.GetFilter("Item No. 2 Filter"), 1, 1024)));

        if SearchTable_PT.GetFilter("Vendor Item No. Filter") <> '' then
            Item_LT.SetFilter("Vendor Item No.", GetFilterString(CopyStr(SearchTable_PT.GetFilter("Vendor Item No. Filter"), 1, 1024)));

        if SearchTable_PT.GetFilter("Vendor No. Filter") <> '' then
            Item_LT.SetFilter("Vendor No.", GetFilterString(CopyStr(SearchTable_PT.GetFilter("Vendor No. Filter"), 1, 1024)));

        if SearchTable_PT.GetFilter("Season Code Filter") <> '' then
            Item_LT.SetFilter("BET FN Season", GetFilterString(CopyStr(SearchTable_PT.GetFilter("Season Code Filter"), 1, 1024)));

        if SearchTable_PT.GetFilter("Collection No. Filter") <> '' then
            Item_LT.SetFilter("BET FN Collection", GetFilterString(CopyStr(SearchTable_PT.GetFilter("Collection No. Filter"), 1, 1024)));

        if SearchTable_PT.GetFilter("Brand Filter") <> '' then
            Item_LT.SetFilter("BET FN Brand", GetFilterString(CopyStr(SearchTable_PT.GetFilter("Brand Filter"), 1, 1024)));

        if SearchTable_PT.GetFilter("Item Category Filter") <> '' then
            Item_LT.SetFilter("Item Category Code", GetFilterString(CopyStr(SearchTable_PT.GetFilter("Item Category Filter"), 1, 1024)));

        if SearchTable_PT.GetFilter("Main Waregroup Filter") <> '' then
            Item_LT.SetFilter("BET FN Main Waregroup", GetFilterString(CopyStr(SearchTable_PT.GetFilter("Main Waregroup Filter"), 1, 1024)));

        if SearchTable_PT.GetFilter("Division Filter") <> '' then
            Item_LT.SetFilter("BET FN Division", GetFilterString(CopyStr(SearchTable_PT.GetFilter("Division Filter"), 1, 1024)));

        if SearchTable_PT.GetFilter("Item Description Filter") <> '' then
            Item_LT.SetFilter(Description, GetFilterString(CopyStr(SearchTable_PT.GetFilter("Item Description Filter"), 1, 1024)));

        OnAfterItemFilter(SearchTable_PT, Item_LT, SearchOption_G);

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

    /// <summary>
    /// Create a label print job based on the found item from the mobile item search page
    /// [label-print-job] [store-manager]
    /// </summary>
    /// <param name="BETFNItemSearch"></param>
    /// <param name="LocationCode"></param>
    procedure CreateLabelPrintJob(var BETFNItemSearch: Record "BET FN Item Search" temporary; LocationCode: Code[10])
    var
        BETFNFashionSetup: Record "BET FN Fashion Setup";
        BETFNLabelPrintJobHeader: Record "BET FN Label Print Job Header";
        BETFNLabelPrintJobLine: Record "BET FN Label Print Job Line";
        BETFNMobStoremanagerSetup: Record "BET FN Mob Storemanager Setup";
        Item: Record Item;
        ItemVariant: Record "Item Variant";
        Location: Record Location;
        UserSetup: Record "User Setup";
        BETFNHelpersSetup: Codeunit "BET FN Helpers - Setup";
        BETFNLabelPrintJobMgt: Codeunit "BET FN Label Print Job Mgt";
        Labelype: Code[10];
        SalesCode: Code[20];
        NextLineNo: Integer;
    begin
        if LocationCode = '' then
            exit;

        Location.Get(LocationCode);
        SalesCode := Location."BET FN Location Price Group";

        if SalesCode = '' then begin
            BETFNHelpersSetup.GetFashionSetup(BETFNFashionSetup);
            SalesCode := BETFNFashionSetup."Retail Price Group";
        end;

        UserSetup.Get(UserId());
        UserSetup.TestField("BET FN Default Printer Name");

        BETFNMobStoremanagerSetup.Get();
        if BETFNMobStoremanagerSetup."Default Label Type" <> '' then
            Labelype := BETFNMobStoremanagerSetup."Default Label Type"
        else begin
            Item.Get(BETFNItemSearch."Item No.");
            if Item."BET FN Label Type" <> '' then
                Labelype := Item."BET FN Label Type";
        end;

        BETFNLabelPrintJobMgt.CreateLabelPrintJobHeader(BETFNLabelPrintJobHeader, Database::"BET FN Item Search", 0, BETFNItemSearch."Item No.", Labelype, UserSetup."BET FN Default Printer Name", Location.Code, '',
                          1, SalesCode, WorkDate());

        NextLineNo := 10000;

        BETFNItemSearch.Reset();
        BETFNItemSearch.MarkedOnly();
        BETFNItemSearch.FindSet();
        repeat
            ItemVariant.Reset();
            ItemVariant.SetCurrentKey("BET FN Sequence");
            ItemVariant.SetRange("Item No.", BETFNItemSearch."Item No.");
            if ItemVariant.FindSet(true) then
                repeat
                    BETFNLabelPrintJobMgt.CreateLabelPrintJobLine(BETFNLabelPrintJobHeader, BETFNLabelPrintJobLine, NextLineNo, Database::"BET FN Item Search", 0, BETFNItemSearch."Item No.", 0, 0,
                                            BETFNItemSearch."Item No.", ItemVariant.Code, '', 1, LocationCode, '', '', 0, 0,
                                            '');
                until ItemVariant.Next() = 0;
        until BETFNItemSearch.Next() = 0;
        CreateLPJNotification(BETFNLabelPrintJobHeader."No.");
        Page.Run(Page::"BET FN Label Print Job", BETFNLabelPrintJobHeader);
    end;

    /// <summary>
    /// CreateTransferOrder.
    /// </summary>
    /// <param name="BETFNItemSearch">Temporary VAR Record "BET FN Item Search".</param>
    /// <param name="TransferFromLocationCode">Code[10].</param>
    procedure CreateTransferOrder(var BETFNItemSearch: Record "BET FN Item Search" temporary; TransferFromLocationCode: Code[10])
    var
        BETFNFashionSetup: Record "BET FN Fashion Setup";
        TransferHeader: Record "Transfer Header";
        TransferLine: Record "Transfer Line";
        BETFNHelpersSetup: Codeunit "BET FN Helpers - Setup";
        BETFNMobileTransferOrder: Page "BET FN Mobile Transfer Order";
        NextLineNo: Integer;
    begin
        BETFNHelpersSetup.GetFashionSetup(BETFNFashionSetup);
        BETFNFashionSetup.TestField("Central Warehouse Retail");
        if BETFNItemSearch.FindSet(true) then begin
            NextLineNo := 10000;
            CreateTransferHeader(TransferHeader, TransferFromLocationCode, BETFNFashionSetup."Central Warehouse Retail");
            repeat
                CreateTransferLine(TransferHeader, TransferLine, NextLineNo, BETFNItemSearch."Item No.");
            until BETFNItemSearch.Next() = 0;
        end;

        BETFNMobileTransferOrder.SetRecord(TransferHeader);
        BETFNMobileTransferOrder.Run();
    end;

    local procedure CreateTransferHeader(var TransferHeader: Record "Transfer Header"; TransferFromCode: Code[10]; TransferToCode: Code[10])
    var
        TransferRoute: Record "Transfer Route";
        InTransitCode: Code[10];
        ShippingAgentCode: Code[10];
        ShippingAgentServiceCode: Code[10];
        MissingInTransLocErr: Label 'The transfer order could not be created because a ''%3'' could not be found. Please setup a transfer route between location %1 and %2.', Comment = '%1 %2 %3 ';
    begin
        TransferRoute.GetTransferRoute(TransferFromCode, TransferToCode, InTransitCode, ShippingAgentCode, ShippingAgentServiceCode);

        if InTransitCode = '' then
            Error(MissingInTransLocErr, TransferFromCode, TransferToCode, TransferHeader.FieldCaption("In-Transit Code"));

        TransferHeader.Init();
        TransferHeader."No." := '';
        TransferHeader.Insert(true);
        TransferHeader.Validate("Transfer-from Code", TransferFromCode);
        TransferHeader.Validate("Transfer-to Code", TransferToCode);
        TransferHeader."Shipment Date" := WorkDate();
        TransferHeader.Validate("Shipping Agent Code", ShippingAgentCode);
        TransferHeader.Validate("Shipping Agent Service Code", ShippingAgentServiceCode);
        TransferHeader.Validate("In-Transit Code", InTransitCode);
        TransferHeader.Modify();
    end;

    local procedure CreateTransferLine(var TransferHeader: Record "Transfer Header"; var TransferLine: Record "Transfer Line"; var NextLineNo: Integer; ItemNo: Code[20])
    begin
        Clear(TransferLine);
        TransferLine.Init();
        TransferLine."Document No." := TransferHeader."No.";
        TransferLine."Line No." := NextLineNo;
        NextLineNo := NextLineNo + 10000;
        TransferLine.Validate("Item No.", ItemNo);
        TransferLine.Validate(Quantity, 1);
        TransferLine.Insert(true);
    end;

    /// <summary>
    /// Create label print job header notification
    /// [label-print-job]
    /// </summary>
    /// <param name="DocumentNo"></param>
    local procedure CreateLPJNotification(DocumentNo: Code[20])
    var
        BETFNLabelPrintJobHeader: Record "BET FN Label Print Job Header";
        MyNotification: Notification;
        DocCreatedMsg: Label '%1 %2 has been created.', Comment = '%1 %2';
    begin
        MyNotification.Message := StrSubstNo(DocCreatedMsg, BETFNLabelPrintJobHeader.TableCaption(), DocumentNo);
        MyNotification.Send();
    end;

    [IntegrationEvent(false, false)]
    local procedure OnAfterItemFilter(var BETFNItemSearch: Record "BET FN Item Search"; var Item: Record Item; SearchOption: Integer)
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnBeforeInsertItemSearch(var BETFNItemSearch: Record "BET FN Item Search"; Item: Record Item)
    begin
    end;

}
