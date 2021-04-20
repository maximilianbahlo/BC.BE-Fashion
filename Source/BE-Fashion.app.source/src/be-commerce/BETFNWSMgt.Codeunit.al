/// <summary>
/// [be-commerce]
/// Modules: 
/// </summary>
codeunit 5407541 "BET FN WS Mgt"
{
    // [be-commerce]
    // BEDAV SF 17.04.15 BC
    // BEDAV BC CW 11.05.15 WebhsopChannel durchweg auf Code20
    // BEDAV USC 16.10.15 Anpassungen an neues Farbdatenmodell
    // BEDAV SF 15.02.16 Fkt. InsertHistoricalSalesInvoiceLine -> Filter auf OrderNo --> Bei Sammelrechnung hätte er ein Ping für den 1. Auftrag gesendet
    // BEDAV bf SF 15.02.16 Preise direkt von Belegen -->Retoure/Gutschrift
    // BEDAV SF 16.02.16 new fkt. SetErrorCheckedOnWebshopJournal
    // BEDAV SF 16.02.16 new fkt. CreateNotificationPerChannel
    // beterna USC 17.07.2018 statt "Page Name to Show Rec in NAV"
    // beterna KWE 25.03.2019 - .NET XmlDocument gekapselt

    Permissions = TableData "Cust. Ledger Entry" = rm;

    trigger OnRun()
    begin
    end;

    [Scope('OnPrem')]
    procedure GetDefaulltWebshopChannel(): Code[20]
    var
        WebshopSetup_LC: Record "BET FN WS Setup";
    begin
        if WebshopSetup_LC.Get() then
            exit(WebshopSetup_LC."Default Webshop Channel");
    end;

    [Scope('OnPrem')]
    procedure CallUpdateItemFromItem(NewItem_PT: Record Item; OldItem_PT: Record Item; WebshopChannel_P: Code[20])
    begin
        if not NewItem_PT."BET FN WS Item" then
            exit;

        // xRec = Rec, wenn modify(true) aus code und nicht aus page ausgeführt wird
        OldItem_PT.get(OldItem_PT."No.");

        // Ergänzung der Felder, bei denen der UpdateItem Request ausgelöst werden soll
        if (NewItem_PT."No. 2" <> OldItem_PT."No. 2")
           or (NewItem_PT.Description <> OldItem_PT.Description)
           or (NewItem_PT."BET FN Brand" <> OldItem_PT."BET FN Brand")
           or (NewItem_PT."Vendor No." <> OldItem_PT."Vendor No.")
           or (NewItem_PT."BET FN WS Item" <> OldItem_PT."BET FN WS Item")  // Achtung bei Deaktivierung
        then
            SetUpdateItem(NewItem_PT."No.", WebshopChannel_P);
    end;

    [Scope('OnPrem')]
    procedure CallUpdateItemFromColour(NewColoursAssigned_PT: Record "BET FN Colours Assigned"; OldColoursAssigned_PT: Record "BET FN Colours Assigned"; WebshopChannel_P: Code[20])
    begin
        // Ergänzung der Felder, bei denen der UpdateItem Request ausgelöst werden soll
        if (NewColoursAssigned_PT."Colour Description" <> OldColoursAssigned_PT."Colour Description")
           or (NewColoursAssigned_PT."Statistic Colour Code" <> OldColoursAssigned_PT."Statistic Colour Code")  // BEDAV USC 16.10.15
        then
            SetUpdateItem(NewColoursAssigned_PT."Item No.", WebshopChannel_P);
    end;

    procedure WebshopCallUpdateItemVariant(var Rec: Record "Item Variant"; var xRec: Record "Item Variant")
    begin
        // beterna OST 12.01.18
        // Call update from Item Variant EH
        if Rec.IsTemporary() then
            exit;

        CallUpdateItemFromVariant(Rec, xRec, '');
    end;

    [Scope('OnPrem')]
    procedure CallUpdateItemFromVariant(NewItemVariant_PT: Record "Item Variant"; OldItemVariant_PT: Record "Item Variant"; WebshopChannel_P: Code[20])
    begin
        // Ergänzung der Felder, bei denen der UpdateItem Request ausgelöst werden soll
        if (NewItemVariant_PT."BET FN Sequence Size" <> OldItemVariant_PT."BET FN Sequence Size")
           or (NewItemVariant_PT.Description <> OldItemVariant_PT.Description)
        then
            SetUpdateItem(NewItemVariant_PT."Item No.", WebshopChannel_P);
    end;

    [Scope('OnPrem')]
    procedure CallUpdateLocationFromLocation(NewLocation_PT: Record Location; OldLocation_PT: Record Location; WebshopChannel_P: Code[20])
    begin
        // xRec = Rec, wenn modify(true) aus code und nicht aus page ausgeführt wird
        OldLocation_PT.get(OldLocation_PT.Code);

        // Ergänzung der Felder, bei denen der UpdateLocation Request ausgelöst werden soll
        if (NewLocation_PT.Name <> OldLocation_PT.Name)
           or (NewLocation_PT."Name 2" <> OldLocation_PT."Name 2")
           or (NewLocation_PT.Address <> OldLocation_PT.Address)
           or (NewLocation_PT."Address 2" <> OldLocation_PT."Address 2")
           or (NewLocation_PT."Post Code" <> OldLocation_PT."Post Code")
           or (NewLocation_PT.City <> OldLocation_PT.City)
           or (NewLocation_PT.County <> OldLocation_PT.County)
           or (NewLocation_PT."Country/Region Code" <> OldLocation_PT."Country/Region Code")
           or (NewLocation_PT."Phone No." <> OldLocation_PT."Phone No.")
           or (NewLocation_PT."Phone No. 2" <> OldLocation_PT."Phone No. 2")
           or (NewLocation_PT."Telex No." <> OldLocation_PT."Telex No.")
           or (NewLocation_PT."Fax No." <> OldLocation_PT."Fax No.")
           or (NewLocation_PT."E-Mail" <> OldLocation_PT."E-Mail")
           or (NewLocation_PT."Home Page" <> OldLocation_PT."Home Page")
           or (NewLocation_PT."BET FN Main Warehouse" <> OldLocation_PT."BET FN Main Warehouse")
           or (NewLocation_PT."BET FN Shop" <> OldLocation_PT."BET FN Shop")
           or (NewLocation_PT."BET FN Active" <> OldLocation_PT."BET FN Active")
        then
            SetUpdateLocation(NewLocation_PT.Code, WebshopChannel_P);
    end;

    [Scope('OnPrem')]
    procedure CallUpdateItemFromFashionDocument(NewFashionDocument_PT: Record "BET FN Fashion Document"; OldFashionDocument_PT: Record "BET FN Fashion Document"; WebshopChannel_P: Code[20])
    var
        Item_LT: Record Item;
    begin
        //BEDAV SF 17.04.15
        // Ergänzung der Felder, bei denen der UpdateItem Request ausgelöst werden soll
        case NewFashionDocument_PT."Source Table" of
            Database::Item:
                begin
                    Item_LT.Get(NewFashionDocument_PT."Source Field 1");
                    SetUpdateItem(Item_LT."No.", WebshopChannel_P);
                end;

            Database::"BET FN Colours Assigned":
                begin
                    Item_LT.Get(NewFashionDocument_PT."Source Field 1");
                    SetUpdateItem(Item_LT."No.", WebshopChannel_P);
                end;

        end;
    end;

    procedure CallUpdateBrandFromBrand(xBrand: Record "BET FN Brand"; Brand: Record "BET FN Brand"; WebshopChannel_P: Code[20])
    var
        BETFNWSChangeMgt_LC: Codeunit "BET FN WS Change Mgt";
    begin
        if (xBrand.Description <> Brand.Description) or
        (xBrand."Own Brand" <> Brand."Own Brand") then
            SetUpdateBrand(Brand, WebshopChannel_P)
    end;

    procedure CallUpdateContactFromContact(xContact: Record "Contact"; Contact: Record "Contact"; WebshopChannel_P: Code[20])
    var
        BETFNWSChangeMgt_LC: Codeunit "BET FN WS Change Mgt";
    begin
        if not (Contact.Type = Contact.Type::"BET FN BE-Commerce") then
            exit;

        // xRec = Rec, wenn modify(true) aus code und nicht aus page ausgeführt wird
        xContact.Get(xContact."No.");

        if (xContact.Name <> Contact.Name) or
         (xContact."Name 2" <> Contact."Name 2") or
         (xContact.Address <> Contact.Address) or
         (xContact."Address 2" <> Contact."Address 2") or
         (xContact.City <> Contact.City) or
         (xContact."Post Code" <> Contact."Post Code") or
         (xContact."VAT Registration No." <> Contact."VAT Registration No.") or
         (xContact."Phone No." <> Contact."Phone No.") then
            SetUpdateContact(Contact, WebshopChannel_P)
    end;

    [Scope('OnPrem')]
    procedure SetUpdateItem(ItemNo_P: Code[20]; WebshopChannel_P: Code[20])
    var
        Item_LT: Record Item;
        WebshopChannel_LT: Record "BET FN WS Channel";
        WebshopItemSelection_LT: Record "BET FN WS Item Selection";
        WebshopItemSelectionItem_LT: Record "BET FN WS Item Selection";
        WebshopChangeMgt_LC: Codeunit "BET FN WS Change Mgt";
    begin
        if not Item_LT.Get(ItemNo_P) then
            exit;
        if not Item_LT."BET FN WS Item" then
            exit;

        // Queue für einzelne Kanäle nur informieren, wenn kein Kanal mit kommt, werden alle Kanäle informiert!
        WebshopChannel_LT.Reset();
        if WebshopChannel_P <> '' then
            WebshopChannel_LT.SetFilter(Code, WebshopChannel_P);
        WebshopChannel_LT.FindSet();
        repeat
            // Nur wenn dem Channel auch eine Variante freigegeben wurde mitteilen, sonst kennt der Shop den Artikel nicht!
            WebshopItemSelection_LT.Reset();
            WebshopItemSelection_LT.SetCurrentKey("Item No.", "Variant Code", "Webshop Channel Code");
            WebshopItemSelection_LT.SetRange("Item No.", Item_LT."No.");
            WebshopItemSelection_LT.SetRange("Webshop Channel Code", WebshopChannel_LT.Code);
            WebshopItemSelection_LT.SetRange("Source Type", Database::"Item Variant");
            WebshopItemSelection_LT.SetFilter("First Released Date", '<>%1', 0D);
            if not WebshopItemSelection_LT.IsEmpty() then
                WebshopChangeMgt_LC.CreateQueue_UpdateItem(Item_LT, WebshopChannel_LT.Code);

            WebshopItemSelectionItem_LT.LockTable();
            if WebshopItemSelectionItem_LT.Get(WebshopChannel_LT.Code, Database::Item, Item_LT."No.", '', '') then begin
                WebshopItemSelectionItem_LT."Sent to Webshop" := false;
                WebshopItemSelectionItem_LT."Changed for Webshop at" := CurrentDateTime();
                WebshopItemSelectionItem_LT.Modify();
            end;

        until WebshopChannel_LT.Next() = 0;
    end;

    procedure SetUpdateStock(ItemLedgerEntry_PT: Record "Item Ledger Entry"; ItemJournalLine: Record "Item Journal Line")
    var
        WebshopChannel_LT: Record "BET FN WS Channel";
        WebshopItemSelectionItem_LT: Record "BET FN WS Item Selection";
        WebshopChangeMgt_LC: Codeunit "BET FN WS Change Mgt";
    begin
        if not ItemJournalLine."BET FN WS Item" then
            exit;

        WebshopChannel_LT.Reset();
        WebshopChannel_LT.FindSet();
        repeat
            if ISWebshopChannelLocationRelevant(ItemLedgerEntry_PT."Location Code", WebshopChannel_LT) then begin
                if not WebshopitemSelectionExists(ItemLedgerEntry_PT."Item No.", ItemLedgerEntry_PT."Variant Code", WebshopChannel_LT.Code, Database::"Item Variant", 0D) then begin
                    WebshopChangeMgt_LC.CreateQueue_UpdateStock(ItemLedgerEntry_PT, WebshopChannel_LT.Code);

                    UpdateWebshopItemSelection(Database::Item, WebshopChannel_LT.Code, ItemLedgerEntry_PT."Item No.");
                end;
            end;
        until WebshopChannel_LT.Next() = 0;
    end;

    /// <summary>
    /// Update webshop item stock when item is moved from or to a zone that is within the availability group.
    /// </summary>
    procedure SetUpdateStockFromInternalWhseMovement(WarehouseJournalLine: Record "Warehouse Journal Line")
    var
        BETFNWSChannel: Record "BET FN WS Channel";
        WebshopItemSelection_LT: Record "BET FN WS Item Selection";
        BETFNZoneAssigned: Record "BET FN Zone Assigned";
        BETFNZoneAssigned2: Record "BET FN Zone Assigned";
        BETFNZoneGroup: Record "BET FN Zone Group";
        Location: Record Location;
        WebshopChangeMgt_LC: Codeunit "BET FN WS Change Mgt";
    begin
        // Wenn whse jnl line aus ILE-Buchung (WA, WE, Umlagerung, ...) entsteht, wird dort schon ein webshop change queue entry erstellt.
        if WarehouseJournalLine."Source Type" <> 0 then
            exit;

        if (WarehouseJournalLine."From Zone Code" = '') or (WarehouseJournalLine."To Zone Code" = '') then
            exit;

        if not WarehouseJournalLine."BET FN WS Item" then
            exit;

        // Prüfen ob Verfügbarkeit zonenabhängig ist
        Location.Get(WarehouseJournalLine."Location Code");
        if Location."BET FN Available Invt Zn Gr" = '' then
            exit;

        BETFNWSChannel.Reset();
        BETFNWSChannel.FindSet();
        repeat
            if ISWebshopChannelLocationRelevant(WarehouseJournalLine."Location Code", BETFNWSChannel) then begin
                // Wenn Herkunfts- o. Zielzone nicht der Zonengruppe Verfügbarkeit ist, ändert sich durch Buchung die Verfügbarkeit
                BETFNZoneAssigned.Reset();
                BETFNZoneAssigned.SetRange("Location Code", WarehouseJournalLine."Location Code");
                BETFNZoneAssigned.SetRange("Zone Group", Location."BET FN Available Invt Zn Gr");
                BETFNZoneAssigned.SetRange("Zone Code", WarehouseJournalLine."From Zone Code");

                BETFNZoneAssigned2.Reset();
                BETFNZoneAssigned2.SetRange("Location Code", WarehouseJournalLine."Location Code");
                BETFNZoneAssigned2.SetRange("Zone Group", Location."BET FN Available Invt Zn Gr");
                BETFNZoneAssigned2.SetRange("Zone Code", WarehouseJournalLine."To Zone Code");
                if BETFNZoneAssigned.IsEmpty() or BETFNZoneAssigned2.IsEmpty() then begin
                    // Nur wenn dem Channel auch eine Variante freigegeben wurde mitteilen, sonst kennt der Shop den Artikel nicht!
                    if not WebshopitemSelectionExists(WarehouseJournalLine."Item No.", WarehouseJournalLine."Variant Code", BETFNWSChannel.Code, Database::"Item Variant", 0D) then begin
                        WebshopChangeMgt_LC.CreateQueue_UpdateStockFromInternalWhseMovement(WarehouseJournalLine, BETFNWSChannel.Code);

                        UpdateWebshopItemSelection(Database::Item, BETFNWSChannel.Code, WarehouseJournalLine."Item No.");
                    end;
                end;
            end;
        until BETFNWSChannel.Next() = 0;
    end;

    /// <summary>
    /// Returns if a webshop item selection exists for the specified parameters.
    /// </summary>
    /// <param name="ItemNo"></param>
    /// <param name="VariantCode"></param>
    /// <param name="WebshopChannelCode"></param>
    /// <param name="SourceType"></param>
    /// <param name="FirstReleasedDate"></param>
    /// <returns></returns>
    procedure WebshopitemSelectionExists(ItemNo: Code[20]; VariantCode: Code[10]; WebshopChannelCode: Code[20]; SourceType: Integer; FirstReleasedDate: Date): Boolean
    var
        WebshopItemSelection_LT: Record "BET FN WS Item Selection";
    begin
        WebshopItemSelection_LT.Reset();
        WebshopItemSelection_LT.SetCurrentKey("Item No.", "Variant Code", "Webshop Channel Code");
        WebshopItemSelection_LT.SetRange("Item No.", ItemNo);
        WebshopItemSelection_LT.SetRange("Variant Code", VariantCode);
        WebshopItemSelection_LT.SetRange("Webshop Channel Code", WebshopChannelCode);
        WebshopItemSelection_LT.SetRange("Source Type", SourceType);
        WebshopItemSelection_LT.SetFilter("First Released Date", '<>%1', FirstReleasedDate);
        exit(WebshopItemSelection_LT.IsEmpty());
    end;

    /// <summary>
    /// Update the inventory info on item websop selection.
    /// </summary>
    /// <param name="SourceType"></param>
    /// <param name="WebshopChannelCode"></param>
    /// <param name="ItemNo"></param>
    local procedure UpdateWebshopItemSelection(SourceType: Integer; WebshopChannelCode: Code[20]; ItemNo: Code[20])
    var
        WebshopItemSelectionItem_LT: Record "BET FN WS Item Selection";
        ModifyItemSelection: Boolean;
        RoundedTimeStamp: DateTime;
    begin
        RoundedTimeStamp := RoundDateTime(CurrentDateTime(), 60000 * 5); // round to 5 minutes for performance reasons
        WebshopItemSelectionItem_LT.LockTable();
        if WebshopItemSelectionItem_LT.Get(WebshopChannelCode, SourceType, ItemNo, '', '') then begin
            if WebshopItemSelectionItem_LT."Inventory Sent to Webshop" = true then begin
                WebshopItemSelectionItem_LT."Inventory Sent to Webshop" := false;
                ModifyItemSelection := true;
            end;

            if WebshopItemSelectionItem_LT."Last Stock Change at" <> RoundedTimeStamp then begin
                WebshopItemSelectionItem_LT."Last Stock Change at" := RoundedTimeStamp;
                ModifyItemSelection := true;
            end;

            if ModifyItemSelection then
                WebshopItemSelectionItem_LT.Modify();
        end;
    end;

    [Scope('OnPrem')]
    procedure SetUpdatePrice(ItemNo_P: Code[20]; WebshopChannel_P: Code[20])
    var
        Item_LT: Record Item;
        WebshopItemSelection_LT: Record "BET FN WS Item Selection";
        WebshopChannel_LT: Record "BET FN WS Channel";
        WebshopItemSelectionItem_LT: Record "BET FN WS Item Selection";
        WebshopChangeMgt_LC: Codeunit "BET FN WS Change Mgt";
    begin
        Item_LT.Get(ItemNo_P);
        if not Item_LT."BET FN WS Item" then
            exit;

        WebshopChannel_LT.Reset();
        if WebshopChannel_P <> '' then
            WebshopChannel_LT.SetRange(Code, WebshopChannel_P);
        WebshopChannel_LT.FindSet();
        repeat
            // Nur wenn dem Channel auch eine Variante freigegeben wurde mitteilen, sonst kennt der Shop den Artikel nicht!
            WebshopItemSelection_LT.Reset();
            WebshopItemSelection_LT.SetCurrentKey("Item No.", "Variant Code", "Webshop Channel Code");
            WebshopItemSelection_LT.SetRange("Item No.", Item_LT."No.");
            WebshopItemSelection_LT.SetRange("Webshop Channel Code", WebshopChannel_LT.Code);
            WebshopItemSelection_LT.SetRange("Source Type", Database::"Item Variant");
            WebshopItemSelection_LT.SetFilter("First Released Date", '<>%1', 0D);
            if not WebshopItemSelection_LT.IsEmpty() then
                WebshopChangeMgt_LC.CreateQueue_UpdateSalesPrice(WebshopChannel_P, Item_LT);

            WebshopItemSelectionItem_LT.LockTable();
            if WebshopItemSelectionItem_LT.Get(WebshopChannel_LT.Code, Database::Item, Item_LT."No.", '', '') then begin
                WebshopItemSelectionItem_LT."Sales Prices Sent to Webshop" := false;
                WebshopItemSelectionItem_LT."Last Sales Price Change at" := CurrentDateTime();
                WebshopItemSelectionItem_LT.Modify();
            end;

        until WebshopChannel_LT.Next() = 0;
    end;

    [Scope('OnPrem')]
    procedure SetUpdateWebshopCategory(WebshopChannelCode_P: Code[10]; WebshopCategoryCode_P: Code[20])
    var
        WebshopCategory_LT: Record "BET FN WS Category";
        WebshopChangeMgt_LC: Codeunit "BET FN WS Change Mgt";
    begin
        if not WebshopCategory_LT.Get(WebshopChannelCode_P, WebshopCategoryCode_P) then begin
            WebshopCategory_LT.Init();
            WebshopCategory_LT."Webshop Channel Code" := WebshopChannelCode_P;
            WebshopCategory_LT.Code := WebshopCategoryCode_P;
        end;

        WebshopChangeMgt_LC.CreateQueue_UpdateWebshopCategory(WebshopCategory_LT);
    end;

    [Scope('OnPrem')]
    procedure SetUpdateDynamicAttribute(DynamicAttributeCode_P: Code[10])
    var
        DynamicAttribute_LT: Record "BET FN Dynamic Attribute";
        WebshopChannel_LT: Record "BET FN WS Channel";
        WebshopChangeMgt_LC: Codeunit "BET FN WS Change Mgt";
    begin
        if not DynamicAttribute_LT.Get(DynamicAttributeCode_P) then begin
            DynamicAttribute_LT.Init();
            DynamicAttribute_LT.Code := DynamicAttributeCode_P;
        end;

        //immer alle Shops informieren!
        WebshopChannel_LT.Reset();
        //WebshopChannel_LT.SetFilter(Code,WebshopChannel_P);
        WebshopChannel_LT.FindSet();
        repeat
            WebshopChangeMgt_LC.CreateQueue_UpdateDynamicAttribute(WebshopChannel_LT.Code, DynamicAttribute_LT);
        until WebshopChannel_LT.Next() = 0;
    end;

    [Scope('OnPrem')]
    procedure SetUpdateFreeTextAttribute(FreeTextAttributeCode_P: Code[20])
    var
        FreeTextAttribute_LT: Record "BET FN Free Text Attribute";
        WebshopChannel_LT: Record "BET FN WS Channel";
        WebshopChangeMgt_LC: Codeunit "BET FN WS Change Mgt";
    begin
        if not FreeTextAttribute_LT.Get(FreeTextAttributeCode_P) then begin
            FreeTextAttribute_LT.Init();
            FreeTextAttribute_LT.Code := FreeTextAttributeCode_P;
        end;

        //immer alle Shops informieren!
        WebshopChannel_LT.Reset();
        //WebshopChannel_LT.SetFilter(Code,WebshopChannel_P);
        WebshopChannel_LT.FindSet();
        repeat
            WebshopChangeMgt_LC.CreateQueue_UpdateFreeTextAttribute(WebshopChannel_LT.Code, FreeTextAttribute_LT);
        until WebshopChannel_LT.Next() = 0;
    end;

    [Scope('OnPrem')]
    procedure SetUpdateLocation(LocationCode_P: Code[10]; WebshopChannel_P: Code[20])
    var
        Location_LT: Record Location;
        WebshopChannel_LT: Record "BET FN WS Channel";
        Locationassigned_LT: Record "BET FN Location Assigned";
        WebshopChangeMgt_LC: Codeunit "BET FN WS Change Mgt";
    begin
        if not Location_LT.Get(LocationCode_P) then begin
            Location_LT.Init();
            Location_LT.Code := LocationCode_P;
        end;

        // alle relevanten Shops informieren!
        WebshopChannel_LT.Reset();
        if WebshopChannel_P <> '' then
            WebshopChannel_LT.SetRange(Code, WebshopChannel_P);
        if not WebshopChannel_LT.FindSet() then
            exit;

        repeat
            // Auftragslagerort
            if WebshopChannel_LT."Sales Location Code Webshop" = Location_LT.Code then
                WebshopChangeMgt_LC.CreateQueue_UpdateLocation(WebshopChannel_LT.Code, Location_LT);

            // Webshopverfügbarkeiten
            Clear(Locationassigned_LT);
            if Locationassigned_LT.Get(WebshopChannel_LT."Location Group Webshop", Location_LT.Code) then
                WebshopChangeMgt_LC.CreateQueue_UpdateLocation(WebshopChannel_LT.Code, Location_LT);

            // Webshopfilialen
            Clear(Locationassigned_LT);
            if Locationassigned_LT.Get(WebshopChannel_LT."Loc. Group Branch Inventory", Location_LT.Code) then
                WebshopChangeMgt_LC.CreateQueue_UpdateLocation(WebshopChannel_LT.Code, Location_LT);
        until WebshopChannel_LT.Next() = 0;
    end;

    local procedure SetUpdateBrand(Brand: Record "BET FN Brand"; WebshopChannel_P: Code[20])
    var
        WebshopChannel_LT: Record "BET FN WS Channel";
        WebshopChangeMgt_LC: Codeunit "BET FN WS Change Mgt";
    begin
        WebshopChannel_LT.Reset();
        if WebshopChannel_P <> '' then
            WebshopChannel_LT.SetRange(Code, WebshopChannel_P);
        if not WebshopChannel_LT.FindSet() then
            exit;

        repeat
            WebshopChangeMgt_LC.CreateQueue_UpdateBrand(WebshopChannel_LT.Code, Brand);
        until WebshopChannel_LT.Next() = 0;
    end;

    local procedure SetUpdateContact(Contact: Record Contact; WebshopChannel_P: Code[20])
    var
        WebshopChannel_LT: Record "BET FN WS Channel";
        WebshopChangeMgt_LC: Codeunit "BET FN WS Change Mgt";
    begin
        WebshopChannel_LT.Reset();
        if WebshopChannel_P <> '' then
            WebshopChannel_LT.SetRange(Code, WebshopChannel_P);
        if not WebshopChannel_LT.FindSet() then
            exit;

        repeat
            WebshopChangeMgt_LC.CreateQueue_UpdateContact(WebshopChannel_LT.Code, Contact);
        until WebshopChannel_LT.Next() = 0;
    end;

    [Scope('OnPrem')]
    procedure GetWebshopAvailabilityByItemVariant(ItemVariant_PT: Record "Item Variant"; LocationFilter_P: Text[1024]; WebshopChannel_P: Code[20]; AvailabilityFromContainer_P: Boolean): Decimal
    var
        WebshopSetup_LT: Record "BET FN WS Setup";
        LocationGroup_LT: Record "BET FN Location Group";
        WebshopChannel_LT: Record "BET FN WS Channel";
        WebshopAvailability_LT: Record "BET FN WS Availability";
        Location_LT: Record Location;
        AvailabilityCalcMgt_LC: Codeunit "BET FN Availability Calc Mgt";
        Availability_L: Decimal;
    begin
        // Verfügbarkeit einer Variante für den Webshop
        Clear(Availability_L);
        if LocationFilter_P = '' then begin
            if (WebshopChannel_LT.Get(WebshopChannel_P)) and
               (WebshopChannel_LT."Location Group Webshop" <> '')
            then begin
                LocationGroup_LT.Get(WebshopChannel_LT."Location Group Webshop");
                LocationFilter_P := LocationGroup_LT.GetLocationFilter(LocationGroup_LT.Code, CompanyName());
            end else begin
                WebshopSetup_LT.Get();
                LocationGroup_LT.Get(WebshopSetup_LT."Location Group Webshop");
                LocationFilter_P := LocationGroup_LT.GetLocationFilter(LocationGroup_LT.Code, CompanyName());
            end;
        end;

        if not AvailabilityFromContainer_P then begin

            // Verschiedene Ergebnisse!!!!!!!!
            Clear(Availability_L);
            Clear(Location_LT);
            Location_LT.SetFilter(Code, LocationFilter_P);
            if Location_LT.FindSet() then begin
                repeat
                    Availability_L := Availability_L + AvailabilityCalcMgt_LC.GetVariantAvailability(ItemVariant_PT, WorkDate(), Location_LT.Code);
                until Location_LT.Next() = 0;
            end;

            exit(Availability_L);

        end else begin
            Clear(WebshopAvailability_LT);
            WebshopAvailability_LT.SetRange("Webshop Channel Code", WebshopChannel_P);
            WebshopAvailability_LT.SetRange("Item No.", ItemVariant_PT."Item No.");
            WebshopAvailability_LT.SetRange("Item Variant", ItemVariant_PT.Code);
            WebshopAvailability_LT.SetRange("Location Group", LocationGroup_LT.Code);
            WebshopAvailability_LT.CalcSums(Quantity);
            Availability_L := WebshopAvailability_LT.Quantity;
            exit(Availability_L);
        end;
    end;

    [Scope('OnPrem')]
    procedure GetWebshopAvailabilityByItemVariantContainer(WebshopChannel_P: Code[20]; ItemVariant_PT: Record "Item Variant"): Decimal
    // var
    //     WebshopAvailability_LT: Record "Webshop Availability";
    begin
        // Verfügbakrkeit aus vorberechnetem Container
        // TODO CW
        /*
        IF WebshopAvailability_LT.Get(WebshopChannel_P,ItemVariant_PT."Item No.",ItemVariant_PT.Code) THEN
          exit(WebshopAvailability_LT."Location Group")
        ELSE
          exit(0);
        */

    end;

    [Scope('OnPrem')]
    procedure GetWebshopBranchAvailabilityByItemVariant(ItemVariant_PT: Record "Item Variant"; LocationGroupCode_P: Code[10]; LocationCode_P: Code[10]; WebshopChannel_P: Code[20]; AvailabilityFromContainer_P: Boolean; var Availability_P: Decimal; var TimeStamp_P: DateTime)
    var
        WebshopAvailability_LT: Record "BET FN WS Availability";
        AvailabilityCalcMgt_LC: Codeunit "BET FN Availability Calc Mgt";
    begin
        // Verfügabrkeit einer Filiale in einer Filialgruppe für einen Webshopchannel (aus Container oder Live)
        Clear(Availability_P);
        Clear(TimeStamp_P);
        if AvailabilityFromContainer_P then begin
            if WebshopAvailability_LT.Get(WebshopChannel_P, ItemVariant_PT."Item No.", ItemVariant_PT.Code, LocationGroupCode_P, LocationCode_P) then begin
                Availability_P := WebshopAvailability_LT.Quantity;
                TimeStamp_P := CreateDateTime(WebshopAvailability_LT."Calculate Date", WebshopAvailability_LT."Calculate Time");
            end;

        end else begin
            Availability_P := AvailabilityCalcMgt_LC.GetVariantAvailability(ItemVariant_PT, WorkDate(), LocationCode_P);
            TimeStamp_P := CurrentDateTime();
        end;
    end;

    [Scope('OnPrem')]
    procedure UpdateItemFieldsOnWebshopAssigned(Item_PT: Record Item; ChangedFieldName_P: Text[100])
    var
        WebshopItemSelection_LT: Record "BET FN WS Item Selection";
        SetStatusForAllWebshopChannelsQst: Label 'Do you want to set the status %1 for all Webshop Channels? \ Continue.', Comment = '%1';
        CancelledByUserErr: Label 'Canceled by User.';
    begin
        case ChangedFieldName_P of
            Item_PT.FieldCaption("BET FN WS Item"):
                begin
                    if not Item_PT."BET FN WS Item" then begin
                        WebshopItemSelection_LT.Reset();
                        WebshopItemSelection_LT.SetCurrentKey("Item No.", "Variant Code", "Webshop Channel Code");
                        WebshopItemSelection_LT.SetRange("Item No.", Item_PT."No.");
                        if not WebshopItemSelection_LT.IsEmpty() then begin
                            if not Confirm(SetStatusForAllWebshopChannelsQst, true, ChangedFieldName_P) then
                                Error(CancelledByUserErr);

                            WebshopItemSelection_LT.ModifyAll("Manually Reset Released", true);
                            WebshopItemSelection_LT.ModifyAll("Manually Reset Released by", UserId());
                            WebshopItemSelection_LT.ModifyAll("Manually Reset Released at", WorkDate());
                            WebshopItemSelection_LT.ModifyAll("Webshop Item", Item_PT."BET FN WS Item");
                        end;
                    end;
                end;
        end;
    end;

    [Scope('OnPrem')]
    procedure SetUpdateStockFromDocument(WebshopAvailability_PT: Record "BET FN WS Availability")
    var
        Item_LT: Record Item;
        WebshopItemSelection_LT: Record "BET FN WS Item Selection";
        WebshopItemSelectionItem_LT: Record "BET FN WS Item Selection";
        WebshopChangeMgt_LC: Codeunit "BET FN WS Change Mgt";
    begin
        Item_LT.Get(WebshopAvailability_PT."Item No.");
        if not Item_LT."BET FN WS Item" then
            exit;

        // Nur wenn dem Channel auch eine Variante freigegeben wurde mitteilen, sonst kennt der Shop den Artikel nicht!
        WebshopItemSelection_LT.Reset();
        WebshopItemSelection_LT.SetCurrentKey("Item No.", "Variant Code", "Webshop Channel Code");
        WebshopItemSelection_LT.SetRange("Item No.", Item_LT."No.");
        WebshopItemSelection_LT.SetRange("Variant Code", WebshopAvailability_PT."Item Variant");
        WebshopItemSelection_LT.SetRange("Webshop Channel Code", WebshopAvailability_PT."Webshop Channel Code");
        WebshopItemSelection_LT.SetRange("Source Type", Database::"Item Variant");
        WebshopItemSelection_LT.SetFilter("First Released Date", '<>%1', 0D);
        if not WebshopItemSelection_LT.IsEmpty() then
            WebshopChangeMgt_LC.CreateQueue_UpdateStockFromDocument(WebshopAvailability_PT);

        if WebshopItemSelectionItem_LT.Get(WebshopAvailability_PT."Webshop Channel Code", Database::Item, Item_LT."No.", '', '') then begin
            WebshopItemSelectionItem_LT."Inventory Sent to Webshop" := false;
            WebshopItemSelectionItem_LT."Last Stock Change at" := CurrentDateTime();
            WebshopItemSelectionItem_LT.Modify();
        end;
    end;

    [Scope('OnPrem')]
    procedure GetLocationFilterByWebshopChannel(WebshopChannel_P: Code[20]; InclMainWarehouse_P: Boolean; InclBranch_P: Boolean): Text[1024]
    var
        WebshopChannel_LT: Record "BET FN WS Channel";
        LocationGroup_LT: Record "BET FN Location Group";
        LocationFilter_L: Text[1024];
        LocationFilter2_L: Text[250];
        TextTxt: Label '%1|%2', Comment = '%1 %2';
    begin
        // Filter für alle für einen Webshopchannel relevanten Lagerorte
        if not WebshopChannel_LT.Get(WebshopChannel_P) then
            exit;
        if not InclMainWarehouse_P and not InclBranch_P then
            exit;

        if InclMainWarehouse_P then begin
            if (WebshopChannel_LT."Location Group Webshop" <> '') and LocationGroup_LT.Get(WebshopChannel_LT."Location Group Webshop") then begin
                LocationFilter_L := LocationGroup_LT.GetLocationFilter(LocationGroup_LT.Code, CompanyName());
            end;
        end;

        if InclBranch_P then begin
            if (WebshopChannel_LT."Loc. Group Branch Inventory" <> '') and LocationGroup_LT.Get(WebshopChannel_LT."Loc. Group Branch Inventory") then begin

                LocationFilter2_L := LocationGroup_LT.GetLocationFilter(LocationGroup_LT.Code, CompanyName());

                if LocationFilter_L = '' then
                    LocationFilter_L := LocationFilter2_L
                else
                    LocationFilter_L := StrSubstNo(TextTxt, LocationFilter_L, LocationFilter2_L);

            end;
        end;

        exit(LocationFilter_L);
    end;

    [Scope('OnPrem')]
    procedure StartCopyFromItem(Item_PT: Record Item)
    var
        WebshopPropertiesSelections_LP: Page "BET FN WS Properties Selctns";
        CopyProperties_L: array[15] of Boolean;
        SuccessfullyCopiedMsg: Label 'Successfully copied.';
    begin
        // Aufruf von Artikelkarte
        Clear(WebshopPropertiesSelections_LP);
        WebshopPropertiesSelections_LP.SetItem(Item_PT."No.");
        WebshopPropertiesSelections_LP.LookupMode(true);
        if WebshopPropertiesSelections_LP.RunModal() = Action::LookupOK then begin
            WebshopPropertiesSelections_LP.GetSelections(CopyProperties_L);
            CopyPropertiesToItems(Item_PT, CopyProperties_L);
            Message(SuccessfullyCopiedMsg);
        end;
    end;

    [Scope('OnPrem')]
    procedure CopyPropertiesToItems(SourceItem_PT: Record Item; CopyProperties_P: array[15] of Boolean)
    var
        Item_LT: Record Item;
        WebshopCategoryAssigned_LT: Record "BET FN WS Category Assigned";
        DynamicAttributeAssigned_LT: Record "BET FN Dynamic Attribute Assgd";
        FreeTextAttributeAssigned_LT: Record "BET FN Free Text Attr Assgd";
        CrossSellingItem_LT: Record "BET FN Cross Selling Item";
        TableTranslation_LT: Record "BET FN Table Translation";
        WebshopItemList_LP: Page "BET FN WS Items";
        CopyPropertiesQst: Label 'Do you want to copy the properties for the select items (%1) ?\Continue.', Comment = '%1';
        CancelledByUserErr: Label 'Canceled by User.';
    begin
        // Aufruf auf einzelne Assigned Sub vom Artikel
        Item_LT.Reset();
        Item_LT.SetRange("BET FN WS Item", true);
        Item_LT.SetFilter("No.", '<>%1', SourceItem_PT."No.");

        Clear(WebshopItemList_LP);
        WebshopItemList_LP.SetTableView(Item_LT);
        WebshopItemList_LP.LookupMode(true);

        if WebshopItemList_LP.RunModal() = Action::LookupOK then begin
            WebshopItemList_LP.SetSelectionFilter(Item_LT);
            if not Confirm(CopyPropertiesQst, true, Item_LT.Count()) then
                Error(CancelledByUserErr);

            // Webshop Categories Ass. Sub
            if CopyProperties_P[1] then begin

                WebshopCategoryAssigned_LT.Reset();
                WebshopCategoryAssigned_LT.SetRange("Item No.", SourceItem_PT."No.");
                CopyWebshopCategoriesAssignedToItems(Item_LT, WebshopCategoryAssigned_LT);
            end;

            // Dynamic Attribute Assigned
            if CopyProperties_P[2] then begin
                DynamicAttributeAssigned_LT.Reset();
                DynamicAttributeAssigned_LT.SetRange("Item No.", SourceItem_PT."No.");

                CopyDynamicAttributeAssignedToItems(Item_LT, DynamicAttributeAssigned_LT);
            end;

            // Free Text Attribute Assigned
            if CopyProperties_P[3] then begin
                FreeTextAttributeAssigned_LT.Reset();
                FreeTextAttributeAssigned_LT.SetRange("Item No.", SourceItem_PT."No.");

                CopyFreeTextAttributeAssignedToItems(Item_LT, FreeTextAttributeAssigned_LT);
            end;

            // Cross Selling Item
            if CopyProperties_P[4] then begin
                CrossSellingItem_LT.Reset();
                CrossSellingItem_LT.SetRange("Item No.", SourceItem_PT."No.");

                CopyCrossSellingItemToItems(Item_LT, CrossSellingItem_LT);
            end;

            // Meta Titel
            if CopyProperties_P[5] then begin
                TableTranslation_LT.Reset();
                TableTranslation_LT.SetRange("Table ID", Database::Item);
                TableTranslation_LT.SetRange("Code 2", SourceItem_PT."No.");

                CopyMetaTitleToItems(Item_LT, TableTranslation_LT);
            end;

            // Kurzbeschreibung
            if CopyProperties_P[6] then begin
                TableTranslation_LT.Reset();
                TableTranslation_LT.SetRange("Table ID", Database::Item);
                TableTranslation_LT.SetRange("Code 2", SourceItem_PT."No.");

                CopyShortDescriptionToItems(Item_LT, TableTranslation_LT);
            end;

            // Langbeschreibung
            if CopyProperties_P[7] then begin
                TableTranslation_LT.Reset();
                TableTranslation_LT.SetRange("Table ID", Database::Item);
                TableTranslation_LT.SetRange("Code 2", SourceItem_PT."No.");

                CopyLongDescriptionToItems(Item_LT, TableTranslation_LT);
            end;
        end;
    end;

    [Scope('OnPrem')]
    procedure CopyWebshopCategoriesAssignedToItems(var DestinationFilterItem_PT: Record Item; var FilterWebshopCategoryAssigned_PT: Record "BET FN WS Category Assigned")
    var
        WebshopCategoryAssigned_LT: Record "BET FN WS Category Assigned";
    begin
        //Kopieren der Eigneschaften auf n Artikel
        DestinationFilterItem_PT.FindSet();
        repeat
            //Welche Kategorien sollen kopiert werden!
            FilterWebshopCategoryAssigned_PT.FindSet();
            repeat
                if not WebshopCategoryAssigned_LT.Get(DestinationFilterItem_PT."No.", FilterWebshopCategoryAssigned_PT."Webshop Channel Code", FilterWebshopCategoryAssigned_PT."Webshop Category Code") then begin
                    WebshopCategoryAssigned_LT.Init();
                    WebshopCategoryAssigned_LT.Validate("Item No.", DestinationFilterItem_PT."No.");
                    WebshopCategoryAssigned_LT.Validate("Webshop Channel Code", FilterWebshopCategoryAssigned_PT."Webshop Channel Code");
                    WebshopCategoryAssigned_LT.Validate("Webshop Category Code", FilterWebshopCategoryAssigned_PT."Webshop Category Code");
                    WebshopCategoryAssigned_LT.Insert(true);
                end;
            until FilterWebshopCategoryAssigned_PT.Next() = 0;

        until DestinationFilterItem_PT.Next() = 0;
    end;

    [Scope('OnPrem')]
    procedure CopyFreeTextAttributeAssignedToItems(var DestinationFilterItem_PT: Record Item; var FilterFreeTextAttributeAssigned_PT: Record "BET FN Free Text Attr Assgd")
    var
        FreeTextAttributeAssigned_LT: Record "BET FN Free Text Attr Assgd";
        WebshopTextMgt_LC: Codeunit "BET FN WS Text Mgt";
    begin
        DestinationFilterItem_PT.FindSet();
        repeat
            // Welche Freetexte sollen kopiert werden?
            FilterFreeTextAttributeAssigned_PT.FindSet();
            repeat
                if not FreeTextAttributeAssigned_LT.Get(DestinationFilterItem_PT."No.", FilterFreeTextAttributeAssigned_PT."Webshop Channel Code", FilterFreeTextAttributeAssigned_PT."Free Text Attribute Code") then begin
                    FreeTextAttributeAssigned_LT.Init();
                    FreeTextAttributeAssigned_LT.Validate("Item No.", DestinationFilterItem_PT."No.");
                    FreeTextAttributeAssigned_LT.Validate("Webshop Channel Code", FilterFreeTextAttributeAssigned_PT."Webshop Channel Code");
                    FreeTextAttributeAssigned_LT.Validate("Free Text Attribute Code", FilterFreeTextAttributeAssigned_PT."Free Text Attribute Code");
                    FreeTextAttributeAssigned_LT.Insert(true);
                    // Table Translation kopieren

                    Clear(WebshopTextMgt_LC);
                    WebshopTextMgt_LC.CopyWebshopDescriptions(Database::"BET FN Free Text Attr Assgd",                                 //Source ...
                                                              FilterFreeTextAttributeAssigned_PT."Item No.",
                                                              FilterFreeTextAttributeAssigned_PT."Webshop Channel Code",
                                                              FilterFreeTextAttributeAssigned_PT."Free Text Attribute Code",
                                                              '',
                                                              Database::"BET FN Free Text Attr Assgd",                                 //...Source
                                                              DestinationFilterItem_PT."No.",                                           //Destination...
                                                              FilterFreeTextAttributeAssigned_PT."Webshop Channel Code",
                                                              FilterFreeTextAttributeAssigned_PT."Free Text Attribute Code");           //...Destination


                end;
            until FilterFreeTextAttributeAssigned_PT.Next() = 0;
        until DestinationFilterItem_PT.Next() = 0;
    end;

    [Scope('OnPrem')]
    procedure CopyDynamicAttributeAssignedToItems(var DestinationFilterItem_PT: Record Item; var FilterDynamicAttributeAssigned_PT: Record "BET FN Dynamic Attribute Assgd")
    var
        DynamicAttributeAssigned_LT: Record "BET FN Dynamic Attribute Assgd";
    begin
        DestinationFilterItem_PT.FindSet();
        FilterDynamicAttributeAssigned_PT.SetRange("Variant Code", ''); //Da vom Artikelauskomment, nur Artikelzuordnungen kopieren
        repeat
            // Welche Dyn.Attribute sollen kopiert werden?
            FilterDynamicAttributeAssigned_PT.FindSet();
            repeat
                if not DynamicAttributeAssigned_LT.Get(DestinationFilterItem_PT."No.", '',
                                                       FilterDynamicAttributeAssigned_PT."Webshop Channel Code",
                                                       FilterDynamicAttributeAssigned_PT."Dynamic Attribute Code",
                                                       FilterDynamicAttributeAssigned_PT."Dynamic Attribute Value Code")
                then begin
                    DynamicAttributeAssigned_LT.Init();
                    DynamicAttributeAssigned_LT.Validate("Item No.", DestinationFilterItem_PT."No.");
                    DynamicAttributeAssigned_LT.Validate("Variant Code", '');
                    DynamicAttributeAssigned_LT.Validate("Webshop Channel Code", FilterDynamicAttributeAssigned_PT."Webshop Channel Code");
                    DynamicAttributeAssigned_LT.Validate("Dynamic Attribute Code", FilterDynamicAttributeAssigned_PT."Dynamic Attribute Code");
                    DynamicAttributeAssigned_LT.Validate("Dynamic Attribute Value Code", FilterDynamicAttributeAssigned_PT."Dynamic Attribute Value Code");
                    DynamicAttributeAssigned_LT.Insert(true);

                end;
            until FilterDynamicAttributeAssigned_PT.Next() = 0;
        until DestinationFilterItem_PT.Next() = 0;
    end;

    [Scope('OnPrem')]
    procedure CopyCrossSellingItemToItems(var DestinationFilterItem_PT: Record Item; var FilterCrossSellingItem_PT: Record "BET FN Cross Selling Item")
    var
        CrossSellingItem_LT: Record "BET FN Cross Selling Item";
        NextLineNo_L: Integer;
    begin
        DestinationFilterItem_PT.FindSet();
        FilterCrossSellingItem_PT.SetRange(Type, FilterCrossSellingItem_PT.Type::Item); //Nur vom Typ item kann kopiert werden, da vom Artikel aus kommend
        repeat
            // Welche Cross Selling sollen kopiert werden?
            FilterCrossSellingItem_PT.FindSet();
            repeat

                if DestinationFilterItem_PT."No." <> FilterCrossSellingItem_PT."Cross Item No." then begin
                    CrossSellingItem_LT.Reset();
                    CrossSellingItem_LT.SetRange("Item No.", DestinationFilterItem_PT."No.");
                    CrossSellingItem_LT.SetRange("Webshop Channel Code", FilterCrossSellingItem_PT."Webshop Channel Code");
                    CrossSellingItem_LT.SetRange(Type, FilterCrossSellingItem_PT.Type);
                    CrossSellingItem_LT.SetRange("Cross Item No.", FilterCrossSellingItem_PT."Cross Item No.");
                    if CrossSellingItem_LT.IsEmpty() then begin
                        CrossSellingItem_LT.Reset();
                        CrossSellingItem_LT.SetRange("Item No.", DestinationFilterItem_PT."No.");
                        if CrossSellingItem_LT.FindLast() then
                            NextLineNo_L := CrossSellingItem_LT."Line No." + 10000
                        else
                            NextLineNo_L := 10000;

                        CrossSellingItem_LT.Init();
                        CrossSellingItem_LT.Validate("Item No.", DestinationFilterItem_PT."No.");
                        CrossSellingItem_LT."Line No." := NextLineNo_L;
                        CrossSellingItem_LT.Validate("Webshop Channel Code", FilterCrossSellingItem_PT."Webshop Channel Code");
                        CrossSellingItem_LT.Validate(Type, FilterCrossSellingItem_PT.Type);
                        CrossSellingItem_LT.Validate("Cross Item No.", FilterCrossSellingItem_PT."Cross Item No.");
                        CrossSellingItem_LT.Insert(true);
                    end;
                end;
            until FilterCrossSellingItem_PT.Next() = 0;
        until DestinationFilterItem_PT.Next() = 0;
    end;

    [Scope('OnPrem')]
    procedure CopyMetaTitleToItems(var DestinationFilterItem_PT: Record Item; var FilterTableTranslation_PT: Record "BET FN Table Translation")
    var
        TableTranslation_LT: Record "BET FN Table Translation";
        WebshopTextMgt_LC: Codeunit "BET FN WS Text Mgt";
    begin
        DestinationFilterItem_PT.FindSet();
        FilterTableTranslation_PT.SetRange("Line Type", FilterTableTranslation_PT."Line Type"::"Meta Title");
        FilterTableTranslation_PT.SetRange("Code 3", ''); //Kommend vom Artikel, keine Farbbeschreibung kopieren!
        repeat
            // Welche Cross Selling! sollen kopiert werden
            FilterTableTranslation_PT.FindSet();
            repeat
                TableTranslation_LT.Reset();
                Clear(WebshopTextMgt_LC);
                if not WebshopTextMgt_LC.GetText(DestinationFilterItem_PT,
                                                 '',
                                                 FilterTableTranslation_PT."Language Code",
                                                 FilterTableTranslation_PT."Line Type",
                                                 FilterTableTranslation_PT.Code,  // Channel
                                                 TableTranslation_LT)
                then begin
                    TableTranslation_LT.Init();
                    TableTranslation_LT.TransferFields(FilterTableTranslation_PT);
                    TableTranslation_LT."Code 2" := DestinationFilterItem_PT."No.";
                    TableTranslation_LT.Insert();
                    TableTranslation_LT.SetUpdate();
                end;

            until FilterTableTranslation_PT.Next() = 0;
        until DestinationFilterItem_PT.Next() = 0;
    end;

    [Scope('OnPrem')]
    procedure CopyShortDescriptionToItems(var DestinationFilterItem_PT: Record Item; var FilterTableTranslation_PT: Record "BET FN Table Translation")
    var
        TableTranslation_LT: Record "BET FN Table Translation";
        WebshopTextMgt_LC: Codeunit "BET FN WS Text Mgt";
    begin
        DestinationFilterItem_PT.FindSet();
        FilterTableTranslation_PT.SetRange("Line Type", FilterTableTranslation_PT."Line Type"::"Short Description");
        FilterTableTranslation_PT.SetRange("Code 3", '');  // Kommend vom Artikel, keine Farbbeschreibung kopieren
        repeat
            // Welche Cross Selling, sollen kopiert werden
            FilterTableTranslation_PT.FindSet();
            repeat
                TableTranslation_LT.Reset();
                Clear(WebshopTextMgt_LC);
                if not WebshopTextMgt_LC.GetText(DestinationFilterItem_PT,
                                                 '',
                                                 FilterTableTranslation_PT."Language Code",
                                                 FilterTableTranslation_PT."Line Type",
                                                 FilterTableTranslation_PT.Code, //Channel
                                                 TableTranslation_LT)
                then begin
                    FilterTableTranslation_PT.CalcFields("Formatted Text");
                    TableTranslation_LT.Init();
                    TableTranslation_LT.TransferFields(FilterTableTranslation_PT);
                    TableTranslation_LT."Code 2" := DestinationFilterItem_PT."No.";
                    TableTranslation_LT.Insert();
                    TableTranslation_LT.SetUpdate();
                end;

            until FilterTableTranslation_PT.Next() = 0;
        until DestinationFilterItem_PT.Next() = 0;
    end;

    [Scope('OnPrem')]
    procedure CopyLongDescriptionToItems(var DestinationFilterItem_PT: Record Item; var FilterTableTranslation_PT: Record "BET FN Table Translation")
    var
        TableTranslation_LT: Record "BET FN Table Translation";
        WebshopTextMgt_LC: Codeunit "BET FN WS Text Mgt";
    begin
        DestinationFilterItem_PT.FindSet();
        FilterTableTranslation_PT.SetRange("Line Type", FilterTableTranslation_PT."Line Type"::"Long Description");
        FilterTableTranslation_PT.SetRange("Code 3", ''); // Kommend vom Artikel, keine Farbbeschreibung kopieren
        repeat
            // Welche Cross Selling sollen kopiert werden?
            FilterTableTranslation_PT.FindSet();
            repeat
                TableTranslation_LT.Reset();
                Clear(WebshopTextMgt_LC);
                if not WebshopTextMgt_LC.GetText(DestinationFilterItem_PT,
                                                 '',
                                                 FilterTableTranslation_PT."Language Code",
                                                 FilterTableTranslation_PT."Line Type",
                                                 FilterTableTranslation_PT.Code,  //Channel
                                                 TableTranslation_LT)
                then begin
                    FilterTableTranslation_PT.CalcFields("Formatted Text");
                    TableTranslation_LT.Init();
                    TableTranslation_LT.TransferFields(FilterTableTranslation_PT);
                    TableTranslation_LT."Code 2" := DestinationFilterItem_PT."No.";
                    TableTranslation_LT.Insert();
                    TableTranslation_LT.SetUpdate();
                end;

            until FilterTableTranslation_PT.Next() = 0;
        until DestinationFilterItem_PT.Next() = 0;
    end;

    [Scope('OnPrem')]
    procedure SetEnabledProperties(SourceItem_PT: Record Item; var EnabledProperties_P: array[15] of Boolean)
    var
        TableTranslation_LT: Record "BET FN Table Translation";
        WebshopCategoryAssigned_LT: Record "BET FN WS Category Assigned";
        DynamicAttributeAssigned_LT: Record "BET FN Dynamic Attribute Assgd";
        FreeTextAttributeAssigned_LT: Record "BET FN Free Text Attr Assgd";
        CrossSellingItem_LT: Record "BET FN Cross Selling Item";
    begin
        // Webshop Categories Ass. Sub
        if not EnabledProperties_P[1] then begin
            WebshopCategoryAssigned_LT.Reset();
            WebshopCategoryAssigned_LT.SetRange("Item No.", SourceItem_PT."No.");
            EnabledProperties_P[1] := not WebshopCategoryAssigned_LT.IsEmpty();

        end;
        // Dynamic Attribute Assigned
        if not EnabledProperties_P[2] then begin
            DynamicAttributeAssigned_LT.Reset();
            DynamicAttributeAssigned_LT.SetRange("Item No.", SourceItem_PT."No.");
            EnabledProperties_P[2] := not DynamicAttributeAssigned_LT.IsEmpty();
        end;


        // Free Text Attribute Assigned
        if not EnabledProperties_P[3] then begin
            FreeTextAttributeAssigned_LT.Reset();
            FreeTextAttributeAssigned_LT.SetRange("Item No.", SourceItem_PT."No.");
            EnabledProperties_P[3] := not FreeTextAttributeAssigned_LT.IsEmpty();
        end;

        // Cross Selling Item
        if not EnabledProperties_P[4] then begin
            CrossSellingItem_LT.Reset();
            CrossSellingItem_LT.SetRange("Item No.", SourceItem_PT."No.");
            EnabledProperties_P[4] := not CrossSellingItem_LT.IsEmpty();
        end;


        // Meta Titel
        if not EnabledProperties_P[5] then begin
            TableTranslation_LT.Reset();
            TableTranslation_LT.SetRange("Table ID", Database::Item);
            TableTranslation_LT.SetRange("Code 2", SourceItem_PT."No.");
            TableTranslation_LT.SetRange("Line Type", TableTranslation_LT."Line Type"::"Meta Title");
            EnabledProperties_P[5] := not TableTranslation_LT.IsEmpty();
        end;

        // Kurzbeschreibung
        if not EnabledProperties_P[6] then begin
            TableTranslation_LT.Reset();
            TableTranslation_LT.SetRange("Table ID", Database::Item);
            TableTranslation_LT.SetRange("Code 2", SourceItem_PT."No.");
            TableTranslation_LT.SetRange("Line Type", TableTranslation_LT."Line Type"::"Short Description");
            EnabledProperties_P[6] := not TableTranslation_LT.IsEmpty();
        end;

        // Langbeschreibung
        if not EnabledProperties_P[7] then begin
            TableTranslation_LT.Reset();
            TableTranslation_LT.SetRange("Table ID", Database::Item);
            TableTranslation_LT.SetRange("Code 2", SourceItem_PT."No.");
            TableTranslation_LT.SetRange("Line Type", TableTranslation_LT."Line Type"::"Long Description");
            EnabledProperties_P[7] := not TableTranslation_LT.IsEmpty();
        end;
    end;

    [Scope('OnPrem')]
    procedure ShowDocuments(WebshopDocumentHeaderArch_PT: Record "BET FN WS Document Header Arch")
    var
        SalesHeader_LT: Record "Sales Header";
        TransferHeader_LT: Record "Transfer Header";
        TransferShipmentHeader_LT: Record "Transfer Shipment Header";
    begin
        case WebshopDocumentHeaderArch_PT."Document Type" of
            WebshopDocumentHeaderArch_PT."Document Type"::Order:
                begin
                    if SalesHeader_LT.Get(WebshopDocumentHeaderArch_PT."Document Type", WebshopDocumentHeaderArch_PT."Document No.") then
                        Page.Run(Page::"Sales Order", SalesHeader_LT);
                end;
            WebshopDocumentHeaderArch_PT."Document Type"::"Return Order":
                begin
                    if SalesHeader_LT.Get(WebshopDocumentHeaderArch_PT."Document Type", WebshopDocumentHeaderArch_PT."Document No.") then
                        Page.Run(Page::"Sales Return Order", SalesHeader_LT);
                end;
            WebshopDocumentHeaderArch_PT."Document Type"::Reservation:
                begin
                    Clear(TransferHeader_LT);
                    TransferHeader_LT.SetRange("External Document No.", WebshopDocumentHeaderArch_PT.orderId);
                    TransferHeader_LT.SetRange("BET FN Source Type", Database::"BET FN WS Document Header Arch");
                    TransferHeader_LT.SetRange("BET FN Source Subtype", WebshopDocumentHeaderArch_PT."Document Type"::Reservation);
                    TransferHeader_LT.SetRange("BET FN Source No", WebshopDocumentHeaderArch_PT."No.");
                    if not TransferHeader_LT.IsEmpty() then begin
                        Page.Run(Page::"Transfer Orders", TransferHeader_LT)
                    end else begin
                        Clear(TransferShipmentHeader_LT);
                        TransferShipmentHeader_LT.SetRange("External Document No.", WebshopDocumentHeaderArch_PT.orderId);
                        TransferShipmentHeader_LT.SetRange("BET FN Source Type", Database::"BET FN WS Document Header Arch");
                        TransferShipmentHeader_LT.SetRange("BET FN Source Subtype", WebshopDocumentHeaderArch_PT."Document Type");
                        TransferShipmentHeader_LT.SetRange("BET FN Source No", WebshopDocumentHeaderArch_PT."No.");
                        if not TransferShipmentHeader_LT.IsEmpty() then
                            Page.Run(Page::"Posted Transfer Shipment", TransferShipmentHeader_LT);
                    end;
                end;
        end;
    end;

    [Scope('OnPrem')]
    procedure CopyWebshopCategorieToNewWebshopChannel(var WebshopCategory_PT: Record "BET FN WS Category")
    var
        WebshopCategory_LT: Record "BET FN WS Category";
        WebshopChannel_LT: Record "BET FN WS Channel";
        WebshopTextMgt_LC: Codeunit "BET FN WS Text Mgt";
        New_L: Integer;
        CountRecord_L: Integer;
        ChooseNewWebshopChannelMsg: Label 'Choose new Webshop Channel.';
        CopyMarkedLinesQst: Label 'Would you like to copy this marked lines (%1) to a new Webshop Channel %2?\Continue?', Comment = '%1 %2';
        CancelledByUserErr: Label 'Cancelled by User.';
        WebshopCategoriesInsertedMsg: Label 'The Webshop categories were inserted to Webshop Channel %1.\\Insert: %2\Exists: %3', Comment = '%1 %2 %3';
    begin
        //BEDAV SF 27.04.15...
        WebshopCategory_PT.FindSet();

        Message(ChooseNewWebshopChannelMsg);
        WebshopChannel_LT.Reset();
        WebshopChannel_LT.SetFilter(Code, '<>%1', WebshopCategory_PT."Webshop Channel Code");

        if Page.RunModal(0, WebshopChannel_LT) <> Action::LookupOK then
            Error(CancelledByUserErr);

        CountRecord_L := WebshopCategory_PT.Count();
        if not Confirm(CopyMarkedLinesQst, true, CountRecord_L, WebshopChannel_LT.Code) then
            Error(CancelledByUserErr);

        repeat
            if not WebshopCategory_LT.Get(WebshopChannel_LT.Code, WebshopCategory_PT.Code) then begin
                WebshopCategory_LT.Init();
                WebshopCategory_LT.Validate("Webshop Channel Code", WebshopChannel_LT.Code);
                WebshopCategory_LT.Validate(Code, WebshopCategory_PT.Code);
                WebshopCategory_LT.Validate("Parent Category Code", WebshopCategory_PT."Parent Category Code");
                WebshopCategory_LT.Insert(true);
                New_L += 1;

                Clear(WebshopTextMgt_LC);
                WebshopTextMgt_LC.CopyWebshopDescriptions(Database::"BET FN WS Category",                                 //Source ...
                                                          WebshopCategory_PT."Webshop Channel Code",
                                                          WebshopCategory_PT.Code,
                                                          '',
                                                          '',
                                                          Database::"BET FN WS Category",                                 //...Source
                                                          WebshopCategory_LT."Webshop Channel Code",                                           //Destination...
                                                          WebshopCategory_LT.Code,
                                                          '');           //...Destination

            end;
        until WebshopCategory_PT.Next() = 0;

        Message(WebshopCategoriesInsertedMsg, WebshopChannel_LT.Code, New_L, CountRecord_L - New_L);
        //...BEDAV SF 27.04.15
    end;

    [Scope('OnPrem')]
    procedure CopyFreeTextAttributeAssignedToChannel(var WebshopChannel_PT: Record "BET FN WS Channel"; var FilterFreeTextAttributeAssigned_PT: Record "BET FN Free Text Attr Assgd")
    var
        FreeTextAttributeAssigned_LT: Record "BET FN Free Text Attr Assgd";
        WebshopTextMgt_LC: Codeunit "BET FN WS Text Mgt";
    begin
        WebshopChannel_PT.FindSet();
        repeat
            // Welche Freetexte sollen kopiert werden?
            FilterFreeTextAttributeAssigned_PT.FindSet();
            repeat
                if not FreeTextAttributeAssigned_LT.Get(FilterFreeTextAttributeAssigned_PT."Item No.", WebshopChannel_PT.Code, FilterFreeTextAttributeAssigned_PT."Free Text Attribute Code") then begin
                    FreeTextAttributeAssigned_LT.Init();
                    FreeTextAttributeAssigned_LT.Validate("Item No.", FilterFreeTextAttributeAssigned_PT."Item No.");
                    FreeTextAttributeAssigned_LT.Validate("Webshop Channel Code", WebshopChannel_PT.Code);
                    FreeTextAttributeAssigned_LT.Validate("Free Text Attribute Code", FilterFreeTextAttributeAssigned_PT."Free Text Attribute Code");
                    FreeTextAttributeAssigned_LT.Insert(true);
                    // Table Translation kopieren

                    Clear(WebshopTextMgt_LC);
                    WebshopTextMgt_LC.CopyWebshopDescriptions(Database::"BET FN Free Text Attr Assgd",                                 //Source ...
                                                              FilterFreeTextAttributeAssigned_PT."Item No.",
                                                              FilterFreeTextAttributeAssigned_PT."Webshop Channel Code",
                                                              FilterFreeTextAttributeAssigned_PT."Free Text Attribute Code",
                                                              '',
                                                              Database::"BET FN Free Text Attr Assgd",                                 //...Source
                                                              FilterFreeTextAttributeAssigned_PT."Item No.",                                           //Destination...
                                                              WebshopChannel_PT.Code,
                                                              FilterFreeTextAttributeAssigned_PT."Free Text Attribute Code");           //...Destination

                end;
            until FilterFreeTextAttributeAssigned_PT.Next() = 0;
        until WebshopChannel_PT.Next() = 0;
    end;

    [Scope('OnPrem')]
    procedure CopyDynamicAttributeAssignedToChannel(var WebshopChannel_PT: Record "BET FN WS Channel"; var FilterDynamicAttributeAssigned_PT: Record "BET FN Dynamic Attribute Assgd")
    var
        DynamicAttributeAssigned_LT: Record "BET FN Dynamic Attribute Assgd";
    begin
        WebshopChannel_PT.FindSet();
        FilterDynamicAttributeAssigned_PT.SetRange("Variant Code", '');  // Da vom Artikelauskomment, nur Artikelzuordnungen kopieren
        repeat
            // Welche Dyn.Attribute sollen kopiert werden?
            FilterDynamicAttributeAssigned_PT.FindSet();
            repeat
                if not DynamicAttributeAssigned_LT.Get(FilterDynamicAttributeAssigned_PT."Item No.", '',
                                                       WebshopChannel_PT.Code,
                                                       FilterDynamicAttributeAssigned_PT."Dynamic Attribute Code",
                                                       FilterDynamicAttributeAssigned_PT."Dynamic Attribute Value Code")
                then begin
                    DynamicAttributeAssigned_LT.Init();
                    DynamicAttributeAssigned_LT.Validate("Item No.", FilterDynamicAttributeAssigned_PT."Item No.");
                    DynamicAttributeAssigned_LT.Validate("Variant Code", '');
                    DynamicAttributeAssigned_LT.Validate("Webshop Channel Code", WebshopChannel_PT.Code);
                    DynamicAttributeAssigned_LT.Validate("Dynamic Attribute Code", FilterDynamicAttributeAssigned_PT."Dynamic Attribute Code");
                    DynamicAttributeAssigned_LT.Validate("Dynamic Attribute Value Code", FilterDynamicAttributeAssigned_PT."Dynamic Attribute Value Code");
                    DynamicAttributeAssigned_LT.Insert(true);

                end;
            until FilterDynamicAttributeAssigned_PT.Next() = 0;
        until WebshopChannel_PT.Next() = 0;
    end;

    [Scope('OnPrem')]
    procedure CopyCrossSellingItemToChannel(var WebshopChannel_PT: Record "BET FN WS Channel"; var FilterCrossSellingItem_PT: Record "BET FN Cross Selling Item")
    var
        CrossSellingItem_LT: Record "BET FN Cross Selling Item";
        NextLineNo_L: Integer;
    begin
        WebshopChannel_PT.FindSet();
        repeat
            // Welche Cross Selling sollen kopiert werden?
            FilterCrossSellingItem_PT.FindSet();
            repeat
                CrossSellingItem_LT.Reset();
                CrossSellingItem_LT.SetRange("Item No.", FilterCrossSellingItem_PT."Item No.");
                CrossSellingItem_LT.SetRange("Webshop Channel Code", WebshopChannel_PT.Code);
                CrossSellingItem_LT.SetRange(Type, FilterCrossSellingItem_PT.Type);
                CrossSellingItem_LT.SetRange("Cross Item No.", FilterCrossSellingItem_PT."Cross Item No.");
                CrossSellingItem_LT.SetRange("Cross Colour Code", FilterCrossSellingItem_PT."Cross Colour Code");
                CrossSellingItem_LT.SetRange("Cross Size Run", FilterCrossSellingItem_PT."Cross Size Run");
                CrossSellingItem_LT.SetRange("Cross Size", FilterCrossSellingItem_PT."Cross Size");
                if CrossSellingItem_LT.IsEmpty() then begin
                    CrossSellingItem_LT.Reset();
                    CrossSellingItem_LT.SetRange("Item No.", FilterCrossSellingItem_PT."Item No.");
                    if CrossSellingItem_LT.FindLast() then
                        NextLineNo_L := CrossSellingItem_LT."Line No." + 10000
                    else
                        NextLineNo_L := 10000;

                    CrossSellingItem_LT.Init();
                    CrossSellingItem_LT.TransferFields(FilterCrossSellingItem_PT);
                    // CrossSellingItem_LT.Validate("Item No.",FilterCrossSellingItem_PT."Item No.");
                    CrossSellingItem_LT."Line No." := NextLineNo_L;
                    CrossSellingItem_LT.Validate("Webshop Channel Code", WebshopChannel_PT.Code);
                    // CrossSellingItem_LT.Validate(Type, FilterCrossSellingItem_PT.Type);
                    // CrossSellingItem_LT.Validate("Cross Item No.",FilterCrossSellingItem_PT."Cross Item No.");
                    CrossSellingItem_LT.Insert(true);
                end;
            until FilterCrossSellingItem_PT.Next() = 0;
        until WebshopChannel_PT.Next() = 0;
    end;

    [Scope('OnPrem')]
    procedure StartCopyFromChannel(WebshopChannel_PT: Record "BET FN WS Channel")
    var
        ToWebshopChannel_LT: Record "BET FN WS Channel";
        WebshopPropertiesAssigned_LT: Record "BET FN WS Properties Assigned";
        WebshopChannel_LP: Page "BET FN WS Channels";
        ChannelPropertiesSelections_LP: Page "BET FN Channel Props Selctns";
        CopyProperties_L: array[15] of Boolean;
        CopyPropertiesQst: Label 'Do you want to copy the properties from channel %2 to the selected channels (%1) ?\', Comment = '%1 %2';
        CancelledByUserErr: Label 'Cancelled by User.';
        SuccessfullyCopiedMsg: Label 'Successfully copied.';
    begin
        Clear(ChannelPropertiesSelections_LP);
        ChannelPropertiesSelections_LP.SetWebshopChannel(WebshopChannel_PT.Code);
        ChannelPropertiesSelections_LP.LookupMode(true);
        if ChannelPropertiesSelections_LP.RunModal() = Action::LookupOK then begin
            ChannelPropertiesSelections_LP.GetSelections(CopyProperties_L);

            ToWebshopChannel_LT.Reset();
            ToWebshopChannel_LT.SetFilter(Code, '<>%1', WebshopChannel_PT.Code);
            Clear(WebshopChannel_LP);
            WebshopChannel_LP.SetTableView(ToWebshopChannel_LT);
            WebshopChannel_LP.LookupMode(true);
            if WebshopChannel_LP.RunModal() = Action::LookupOK then begin
                WebshopChannel_LP.SetSelectionFilter(ToWebshopChannel_LT);
                if not Confirm(CopyPropertiesQst, true, ToWebshopChannel_LT.Count(), WebshopChannel_PT.Code) then
                    Error(CancelledByUserErr);

                // Über alle markierten Channels
                ToWebshopChannel_LT.FindSet();
                repeat
                    // Sprache
                    if CopyProperties_L[1] then begin
                        WebshopPropertiesAssigned_LT.Reset();
                        WebshopPropertiesAssigned_LT.SetRange("Source Type", Database::"BET FN WS Channel");
                        WebshopPropertiesAssigned_LT.SetRange("Source Code 1", WebshopChannel_PT.Code);
                        WebshopPropertiesAssigned_LT.SetRange("Destination Type", Database::Language);
                        if not WebshopPropertiesAssigned_LT.IsEmpty() then
                            CopyPropertiesFromChannelToChannel(WebshopPropertiesAssigned_LT, ToWebshopChannel_LT.Code, '', '');
                    end;

                    // Customer Price Group
                    if CopyProperties_L[2] then begin
                        WebshopPropertiesAssigned_LT.Reset();
                        WebshopPropertiesAssigned_LT.SetRange("Source Type", Database::"BET FN WS Channel");
                        WebshopPropertiesAssigned_LT.SetRange("Source Code 1", WebshopChannel_PT.Code);
                        WebshopPropertiesAssigned_LT.SetRange("Destination Type", Database::"Customer Price Group");
                        if not WebshopPropertiesAssigned_LT.IsEmpty() then
                            CopyPropertiesFromChannelToChannel(WebshopPropertiesAssigned_LT, ToWebshopChannel_LT.Code, '', '');

                    end;

                    // Attachment Types
                    if CopyProperties_L[3] then begin
                        WebshopPropertiesAssigned_LT.Reset();
                        WebshopPropertiesAssigned_LT.SetRange("Source Type", Database::"BET FN WS Channel");
                        WebshopPropertiesAssigned_LT.SetRange("Source Code 1", WebshopChannel_PT.Code);
                        WebshopPropertiesAssigned_LT.SetRange("Destination Type", Database::"BET FN Attachment Type");
                        if not WebshopPropertiesAssigned_LT.IsEmpty() then
                            CopyPropertiesFromChannelToChannel(WebshopPropertiesAssigned_LT, ToWebshopChannel_LT.Code, '', '');

                    end;

                    // Country Post Infor
                    if CopyProperties_L[4] then begin
                        WebshopPropertiesAssigned_LT.Reset();
                        WebshopPropertiesAssigned_LT.SetRange("Source Type", Database::"BET FN WS Channel");
                        WebshopPropertiesAssigned_LT.SetRange("Source Code 1", WebshopChannel_PT.Code);
                        WebshopPropertiesAssigned_LT.SetRange("Destination Type", Database::"Country/Region");
                        if not WebshopPropertiesAssigned_LT.IsEmpty() then
                            CopyPropertiesFromChannelToChannel(WebshopPropertiesAssigned_LT, ToWebshopChannel_LT.Code, '', '');

                    end;

                    // Geschäftsbuchungsgruppe
                    if CopyProperties_L[5] then begin
                        WebshopPropertiesAssigned_LT.Reset();
                        WebshopPropertiesAssigned_LT.SetRange("Source Type", Database::"BET FN WS Channel");
                        WebshopPropertiesAssigned_LT.SetRange("Source Code 1", WebshopChannel_PT.Code);
                        WebshopPropertiesAssigned_LT.SetRange("Destination Type", Database::"Gen. Business Posting Group");
                        if not WebshopPropertiesAssigned_LT.IsEmpty() then
                            CopyPropertiesFromChannelToChannel(WebshopPropertiesAssigned_LT, ToWebshopChannel_LT.Code, '', '');

                    end;

                until ToWebshopChannel_LT.Next() = 0;
                Message(SuccessfullyCopiedMsg);
            end;
        end;
    end;

    [Scope('OnPrem')]
    procedure CopyPropertiesFromChannelToChannel(var FromWebshopPropertiesAssigned_PT: Record "BET FN WS Properties Assigned"; SourceCode1_P: Code[20]; SourceCode2_P: Code[20]; SourceCode3_P: Code[20])
    var
        ToWebshopPropertiesAssigned_LT: Record "BET FN WS Properties Assigned";
    begin
        FromWebshopPropertiesAssigned_PT.FindSet();
        repeat
            if not ToWebshopPropertiesAssigned_LT.Get(FromWebshopPropertiesAssigned_PT."Source Type",
                                                      SourceCode1_P,
                                                      SourceCode2_P,
                                                      SourceCode3_P,
                                                      FromWebshopPropertiesAssigned_PT."Destination Type",
                                                      FromWebshopPropertiesAssigned_PT."Destination Code 1",
                                                      FromWebshopPropertiesAssigned_PT."Destination Code 2",
                                                      FromWebshopPropertiesAssigned_PT."Destination Code 3")
            then begin
                ToWebshopPropertiesAssigned_LT.Init();
                ToWebshopPropertiesAssigned_LT.TransferFields(FromWebshopPropertiesAssigned_PT);
                ToWebshopPropertiesAssigned_LT."Source Code 1" := SourceCode1_P;
                ToWebshopPropertiesAssigned_LT."Source Code 2" := SourceCode2_P;
                ToWebshopPropertiesAssigned_LT."Source Code 3" := SourceCode3_P;
                ToWebshopPropertiesAssigned_LT.Insert();
            end;
        until FromWebshopPropertiesAssigned_PT.Next() = 0;
    end;

    [Scope('OnPrem')]
    procedure SetEnabledChannelProperties(WebshopChannel_PT: Record "BET FN WS Channel"; var EnabledProperties_P: array[15] of Boolean)
    var
        WebshopPropertiesAssigned_LT: Record "BET FN WS Properties Assigned";
    begin
        // Sprache
        if not EnabledProperties_P[1] then begin
            WebshopPropertiesAssigned_LT.Reset();
            WebshopPropertiesAssigned_LT.SetRange("Source Type", Database::"BET FN WS Channel");
            WebshopPropertiesAssigned_LT.SetRange("Source Code 1", WebshopChannel_PT.Code);
            WebshopPropertiesAssigned_LT.SetRange("Destination Type", Database::Language);
            EnabledProperties_P[1] := not WebshopPropertiesAssigned_LT.IsEmpty();
        end;

        // Customer Price Group
        if not EnabledProperties_P[2] then begin
            WebshopPropertiesAssigned_LT.Reset();
            WebshopPropertiesAssigned_LT.SetRange("Source Type", Database::"BET FN WS Channel");
            WebshopPropertiesAssigned_LT.SetRange("Source Code 1", WebshopChannel_PT.Code);
            WebshopPropertiesAssigned_LT.SetRange("Destination Type", Database::"Customer Price Group");
            EnabledProperties_P[2] := not WebshopPropertiesAssigned_LT.IsEmpty();
        end;

        // Attachment Types
        if not EnabledProperties_P[3] then begin
            WebshopPropertiesAssigned_LT.Reset();
            WebshopPropertiesAssigned_LT.SetRange("Source Type", Database::"BET FN WS Channel");
            WebshopPropertiesAssigned_LT.SetRange("Source Code 1", WebshopChannel_PT.Code);
            WebshopPropertiesAssigned_LT.SetRange("Destination Type", Database::"BET FN Attachment Type");
            EnabledProperties_P[3] := not WebshopPropertiesAssigned_LT.IsEmpty();
        end;

        // Country Post Infor
        if not EnabledProperties_P[4] then begin
            WebshopPropertiesAssigned_LT.Reset();
            WebshopPropertiesAssigned_LT.SetRange("Source Type", Database::"BET FN WS Channel");
            WebshopPropertiesAssigned_LT.SetRange("Source Code 1", WebshopChannel_PT.Code);
            WebshopPropertiesAssigned_LT.SetRange("Destination Type", Database::"Country/Region");
            EnabledProperties_P[4] := not WebshopPropertiesAssigned_LT.IsEmpty();
        end;

        // Geschäftsbuchungsgruppe
        if not EnabledProperties_P[5] then begin
            WebshopPropertiesAssigned_LT.Reset();
            WebshopPropertiesAssigned_LT.SetRange("Source Type", Database::"BET FN WS Channel");
            WebshopPropertiesAssigned_LT.SetRange("Source Code 1", WebshopChannel_PT.Code);
            WebshopPropertiesAssigned_LT.SetRange("Destination Type", Database::"Gen. Business Posting Group");
            EnabledProperties_P[5] := not WebshopPropertiesAssigned_LT.IsEmpty();
        end;
    end;

    [Scope('OnPrem')]
    procedure CreateItemEventJournalEntry(var ItemEventJournal_PT: Record "BET FN Item Event Journal"; ItemNo_P: Code[20]; SourceType_P: Integer; SourceCode_P: Code[10]; ErrorText_P: Text[100]; ErrorSourceType_P: Integer; WebshopChannelCode_P: Code[20]; LanguageCode_P: Code[10])
    var
        Item_LT: Record Item;
    begin
        ItemEventJournal_PT.Init();
        ItemEventJournal_PT."Event No." := 0;
        ItemEventJournal_PT.Insert(true);
        ItemEventJournal_PT."Event Date" := WorkDate();
        ItemEventJournal_PT."Event Time" := Time();
        ItemEventJournal_PT."Item No." := ItemNo_P;
        ItemEventJournal_PT."Source Type" := SourceType_P;
        ItemEventJournal_PT."Source Code" := SourceCode_P;
        ItemEventJournal_PT.Error := true;
        ItemEventJournal_PT."Error Text" := ErrorText_P;
        ItemEventJournal_PT."Error Source Type" := ErrorSourceType_P;
        ItemEventJournal_PT."End Time" := Time();
        ItemEventJournal_PT.Show := true;
        ItemEventJournal_PT."Webshop Channel Code" := WebshopChannelCode_P;
        ItemEventJournal_PT."Language Code" := LanguageCode_P;
        Item_LT.Get(ItemNo_P);
        ItemEventJournal_PT."Item No. 2" := Item_LT."No. 2";
        ItemEventJournal_PT.Modify();
    end;

    [Scope('OnPrem')]
    procedure CreateWebshopEventJournalEntry(var WebshopEventJournal_PT: Record "BET FN WS Event Journal"; Import_P: Boolean; SourceType_P: Integer; SourceNo_P: Integer; WebshopChannel_P: Code[20])
    begin
        WebshopEventJournal_PT.Init();
        WebshopEventJournal_PT."Event No." := 0;
        WebshopEventJournal_PT.Insert(true);
        WebshopEventJournal_PT."Event Date" := WorkDate();
        WebshopEventJournal_PT."Event Time" := Time();
        if Import_P then
            WebshopEventJournal_PT."Event Type" := WebshopEventJournal_PT."Event Type"::Import
        else
            WebshopEventJournal_PT."Event Type" := WebshopEventJournal_PT."Event Type"::Export;

        WebshopEventJournal_PT."Start Time" := Time();
        WebshopEventJournal_PT."Source Type" := SourceType_P;
        WebshopEventJournal_PT."Source No." := SourceNo_P;
        WebshopEventJournal_PT.Show := true;
        WebshopEventJournal_PT."Webshop Channel Code" := WebshopChannel_P;
        WebshopEventJournal_PT."Has Error" := true;   // wird dann im Finish zurückgesetzt. Sonst steht bei Abbruch immer False drin
        WebshopEventJournal_PT.Modify();
        Commit();
    end;

    [Scope('OnPrem')]
    procedure FinishWebshopEventJournalEntry(var WebshopEventJournal_PT: Record "BET FN WS Event Journal"; Error_P: Boolean; ErrorText_P: Text[50])
    begin
        WebshopEventJournal_PT."Has Error" := Error_P;
        WebshopEventJournal_PT."Error Text" := ErrorText_P;
        WebshopEventJournal_PT."End Time" := Time();
        WebshopEventJournal_PT.Modify();
    end;

    [Scope('OnPrem')]
    procedure InsertHistoricalSalesHeaderCancel(SalesLine_PT: Record "Sales Line")
    var
        WebshopOrderHistoryHeader_LT: Record "BET FN WS Order History Header";
        SalesHeader_LT: Record "Sales Header";
    begin
        if not SalesHeader_LT.Get(SalesLine_PT."Document Type", SalesLine_PT."Document No.") then
            exit;

        if not CheckAllowedInsertHistoricalData(SalesHeader_LT) then
            exit;

        WebshopOrderHistoryHeader_LT.Init();
        WebshopOrderHistoryHeader_LT."Webshop Channel Code" := SalesHeader_LT."BET FN WS Channel Code";
        WebshopOrderHistoryHeader_LT."Webshop Order No." := SalesHeader_LT."External Document No.";
        WebshopOrderHistoryHeader_LT."Sales Order No." := SalesLine_PT."Document No.";
        WebshopOrderHistoryHeader_LT."Created at" := CurrentDateTime();
        WebshopOrderHistoryHeader_LT.Type := WebshopOrderHistoryHeader_LT.Type::Cancel;
        WebshopOrderHistoryHeader_LT."Posted Document No." := '';
        WebshopOrderHistoryHeader_LT."Tracking No." := '';
        WebshopOrderHistoryHeader_LT."Package No." := '';
        WebshopOrderHistoryHeader_LT.Insert(true);

        InsertHistoricalSalesLineCancel(WebshopOrderHistoryHeader_LT, SalesLine_PT);
    end;

    [Scope('OnPrem')]
    procedure InsertHistoricalSalesLineCancel(WebshopOrderHistoryHeader_PT: Record "BET FN WS Order History Header"; SalesLine_PT: Record "Sales Line")
    var
        WebshopOrderHistoryLine_LT: Record "BET FN WS Order History Line";
        SalesHeader_LT: Record "Sales Header";
        WebshopChangeMgt_LC: Codeunit "BET FN WS Change Mgt";
        LineAmount_L: Decimal;
    begin
        WebshopOrderHistoryLine_LT.Init();
        WebshopOrderHistoryLine_LT."Entry No." := WebshopOrderHistoryHeader_PT."Entry No.";
        WebshopOrderHistoryLine_LT."Line No." := 10000;

        WebshopOrderHistoryLine_LT."Webshop Channel Code" := WebshopOrderHistoryHeader_PT."Webshop Channel Code";
        WebshopOrderHistoryLine_LT."Webshop Order No." := WebshopOrderHistoryHeader_PT."Webshop Order No.";
        WebshopOrderHistoryLine_LT."Sales Order No." := SalesLine_PT."Document No.";
        WebshopOrderHistoryLine_LT."Sales Order Line No." := SalesLine_PT."Line No.";
        WebshopOrderHistoryLine_LT.Type := WebshopOrderHistoryHeader_PT.Type;
        WebshopOrderHistoryLine_LT."Posted Document No." := '';
        WebshopOrderHistoryLine_LT."Posted Document Line No." := 0;
        WebshopOrderHistoryLine_LT."Tracking No." := '';
        WebshopOrderHistoryLine_LT."Package No." := '';
        WebshopOrderHistoryLine_LT."Item No." := SalesLine_PT."No.";
        WebshopOrderHistoryLine_LT."Item Variant" := SalesLine_PT."Variant Code";
        WebshopOrderHistoryLine_LT."Size Run" := SalesLine_PT."BET FN Size Run";
        WebshopOrderHistoryLine_LT.Size := SalesLine_PT."BET FN Size";
        WebshopOrderHistoryLine_LT.Colour := SalesLine_PT."BET FN Colour";
        WebshopOrderHistoryLine_LT."Item No. 2" := SalesLine_PT."BET FN No 2";
        SalesHeader_LT.Get(SalesLine_PT."Document Type", SalesLine_PT."Document No.");

        if SalesLine_PT."BET FN Canceled" then begin
            WebshopOrderHistoryLine_LT."Cancel Reason" := SalesLine_PT."BET FN Cancel Reason Code";
            WebshopOrderHistoryLine_LT.Quantity := SalesLine_PT."BET FN Canceled Quantity";
            // Queue füllen
            Clear(WebshopChangeMgt_LC);
            WebshopChangeMgt_LC.CreateQueue_UpdateSalesLineCancel(SalesLine_PT, SalesHeader_LT."BET FN WS Channel Code");
        end else begin
            WebshopOrderHistoryLine_LT.Quantity := -SalesLine_PT."Outstanding Quantity";
            LineAmount_L := SalesLine_PT."Line Amount" / SalesLine_PT.Quantity * WebshopOrderHistoryLine_LT.Quantity;
            WebshopOrderHistoryLine_LT."Line Amount" := LineAmount_L;

            // Queue füllen
            Clear(WebshopChangeMgt_LC);
            WebshopChangeMgt_LC.CreateQueue_UpdateSalesLineResetCancel(SalesLine_PT, SalesHeader_LT."BET FN WS Channel Code");

        end;
        WebshopOrderHistoryLine_LT.Insert(true);
    end;

    [Scope('OnPrem')]
    procedure InsertHistoricalWhseShipmentHeader(PostedWhseShipmentHeader_PT: Record "Posted Whse. Shipment Header")
    var
        WebshopOrderHistoryHeader_LT: Record "BET FN WS Order History Header";
        SalesHeader_LT: Record "Sales Header";
        TempSalesHeader_LTT: Record "Sales Header" temporary;
        PostedWhseShipmentLine_LT: Record "Posted Whse. Shipment Line";
        PackageLine_LT: Record "BET FN Package Line";
        TempPackageHeader_LTT: Record "BET FN Package Header" temporary;
        PackageHeader_LT: Record "BET FN Package Header";
    begin
        // Aufträge sammeln!
        TempSalesHeader_LTT.Reset();
        TempSalesHeader_LTT.DeleteAll();

        PostedWhseShipmentLine_LT.Reset();
        PostedWhseShipmentLine_LT.SetRange("No.", PostedWhseShipmentHeader_PT."No.");
        PostedWhseShipmentLine_LT.SetRange("Source Type", Database::"Sales Line");
        if PostedWhseShipmentLine_LT.FindSet() then
            repeat
                if not TempSalesHeader_LTT.Get(PostedWhseShipmentLine_LT."Source Document", PostedWhseShipmentLine_LT."Source No.") then begin
                    TempSalesHeader_LTT.Init();
                    TempSalesHeader_LTT."Document Type" := PostedWhseShipmentLine_LT."Source Document";
                    TempSalesHeader_LTT."No." := PostedWhseShipmentLine_LT."Source No.";

                    if SalesHeader_LT.Get(TempSalesHeader_LTT."Document Type", TempSalesHeader_LTT."No.") then begin
                        if CheckAllowedInsertHistoricalData(SalesHeader_LT) then
                            TempSalesHeader_LTT."BET FN Block Order" := true;  // Auftrag für Historical Data i.O.

                        TempSalesHeader_LTT."External Document No." := SalesHeader_LT."External Document No.";
                        TempSalesHeader_LTT."BET FN WS Channel Code" := SalesHeader_LT."BET FN WS Channel Code";
                    end;

                    TempSalesHeader_LTT.Insert();
                end;

            until PostedWhseShipmentLine_LT.Next() = 0;

        // Pro Auftrag eine Historical Header eintragen und nur dessen Zeilen!  Zusatz: Pro Auftragspaket!
        TempSalesHeader_LTT.Reset();
        TempSalesHeader_LTT.SetRange("BET FN Block Order", true);
        if TempSalesHeader_LTT.FindSet() then begin
            TempPackageHeader_LTT.Reset();
            TempPackageHeader_LTT.DeleteAll();
            repeat
                // Pakat pro Auftrag finden
                PackageLine_LT.Reset();
                PackageLine_LT.SetCurrentKey("Shipment No.", "Shipment Line No.");
                PackageLine_LT.SetRange("Shipment No.", PostedWhseShipmentHeader_PT."Whse. Shipment No.");
                PackageLine_LT.SetRange("Source Type", Database::"Sales Line");
                PackageLine_LT.SetRange("Source No.", TempSalesHeader_LTT."No.");
                if PackageLine_LT.FindSet() then begin
                    repeat
                        if not TempPackageHeader_LTT.Get(PackageLine_LT."Document No.") then begin
                            TempPackageHeader_LTT.Init();
                            TempPackageHeader_LTT."No." := PackageLine_LT."Document No.";
                            TempPackageHeader_LTT.Insert();

                            PackageHeader_LT.Get(TempPackageHeader_LTT."No.");

                            Clear(WebshopOrderHistoryHeader_LT);
                            WebshopOrderHistoryHeader_LT.Init();
                            WebshopOrderHistoryHeader_LT."Webshop Channel Code" := TempSalesHeader_LTT."BET FN WS Channel Code";
                            WebshopOrderHistoryHeader_LT."Webshop Order No." := TempSalesHeader_LTT."External Document No.";
                            WebshopOrderHistoryHeader_LT."Sales Order No." := TempSalesHeader_LTT."No.";
                            WebshopOrderHistoryHeader_LT."Created at" := CurrentDateTime();
                            WebshopOrderHistoryHeader_LT.Type := WebshopOrderHistoryHeader_LT.Type::Ship;
                            WebshopOrderHistoryHeader_LT."Posted Document No." := PostedWhseShipmentHeader_PT."No.";
                            WebshopOrderHistoryHeader_LT."Tracking No." := PackageHeader_LT."Tracking ID";
                            WebshopOrderHistoryHeader_LT."Package No." := PackageHeader_LT."No.";
                            WebshopOrderHistoryHeader_LT.Insert(true);
                            InsertHistoricalWhseShipmentLine(WebshopOrderHistoryHeader_LT, PackageHeader_LT, TempSalesHeader_LTT."No.");
                        end;
                    until PackageLine_LT.Next() = 0;
                end else begin
                    // Wenn kein Paket, dann pro Auftrag Historie erzeugen!
                    Clear(WebshopOrderHistoryHeader_LT);
                    Clear(WebshopOrderHistoryHeader_LT);
                    WebshopOrderHistoryHeader_LT.Init();
                    WebshopOrderHistoryHeader_LT."Webshop Channel Code" := TempSalesHeader_LTT."BET FN WS Channel Code";
                    WebshopOrderHistoryHeader_LT."Webshop Order No." := TempSalesHeader_LTT."External Document No.";
                    WebshopOrderHistoryHeader_LT."Sales Order No." := TempSalesHeader_LTT."No.";
                    WebshopOrderHistoryHeader_LT."Created at" := CurrentDateTime();
                    WebshopOrderHistoryHeader_LT.Type := WebshopOrderHistoryHeader_LT.Type::Ship;
                    WebshopOrderHistoryHeader_LT."Posted Document No." := PostedWhseShipmentHeader_PT."No.";
                    WebshopOrderHistoryHeader_LT."Tracking No." := '';
                    WebshopOrderHistoryHeader_LT."Package No." := '';
                    WebshopOrderHistoryHeader_LT.Insert(true);
                    InsertHistoricalWhseShipmentLine(WebshopOrderHistoryHeader_LT, PackageHeader_LT, TempSalesHeader_LTT."No.");
                end;
            until TempSalesHeader_LTT.Next() = 0;
        end;
    end;

    [Scope('OnPrem')]
    procedure InsertHistoricalWhseShipmentLine(WebshopOrderHistoryHeader_PT: Record "BET FN WS Order History Header"; PackageHeader_PT: Record "BET FN Package Header"; SalesOrderNo_P: Code[20])
    var
        WebshopOrderHistoryLine_LT: Record "BET FN WS Order History Line";
        PackageLine_LT: Record "BET FN Package Line";
        SalesLine_LT: Record "Sales Line";
        PostedWhseShipmentLine_LT: Record "Posted Whse. Shipment Line";
        PostedWhseShipmentHeader_LT: Record "Posted Whse. Shipment Header";
        SalesHeader_LT: Record "Sales Header";
        WebshopChangeMgt_LC: Codeunit "BET FN WS Change Mgt";
        NextLineNo_L: Integer;
        LineAmount_L: Decimal;
    begin
        PackageLine_LT.Reset();
        PackageLine_LT.SetRange("Document No.", PackageHeader_PT."No.");
        PackageLine_LT.SetRange("Source No.", SalesOrderNo_P);
        if PackageLine_LT.FindSet() then begin
            NextLineNo_L := 10000;
            repeat
                WebshopOrderHistoryLine_LT.Init();
                WebshopOrderHistoryLine_LT."Entry No." := WebshopOrderHistoryHeader_PT."Entry No.";
                WebshopOrderHistoryLine_LT."Line No." := NextLineNo_L;
                NextLineNo_L += 10000;


                WebshopOrderHistoryLine_LT."Webshop Channel Code" := WebshopOrderHistoryHeader_PT."Webshop Channel Code";
                WebshopOrderHistoryLine_LT."Webshop Order No." := WebshopOrderHistoryHeader_PT."Webshop Order No.";
                WebshopOrderHistoryLine_LT."Sales Order No." := PackageLine_LT."Source No.";
                WebshopOrderHistoryLine_LT."Sales Order Line No." := PackageLine_LT."Source Line No.";
                WebshopOrderHistoryLine_LT.Type := WebshopOrderHistoryHeader_PT.Type;
                WebshopOrderHistoryLine_LT."Posted Document No." := WebshopOrderHistoryHeader_PT."Posted Document No.";
                WebshopOrderHistoryLine_LT."Posted Document Line No." := PackageLine_LT."Shipment Line No.";
                WebshopOrderHistoryLine_LT."Tracking No." := PackageHeader_PT."Tracking ID";
                WebshopOrderHistoryLine_LT."Package No." := PackageHeader_PT."No.";
                WebshopOrderHistoryLine_LT."Item No." := PackageLine_LT."Item No.";
                WebshopOrderHistoryLine_LT."Item Variant" := PackageLine_LT."Variant Code";
                WebshopOrderHistoryLine_LT.Quantity := PackageLine_LT.Quantity;
                WebshopOrderHistoryLine_LT."Item No. 2" := PackageLine_LT."Item No. 2";

                SalesLine_LT.Get(SalesLine_LT."Document Type"::Order, PackageLine_LT."Source No.", PackageLine_LT."Source Line No.");
                LineAmount_L := SalesLine_LT."Line Amount" / SalesLine_LT.Quantity * PackageLine_LT.Quantity;

                WebshopOrderHistoryLine_LT."Line Amount" := LineAmount_L;

                WebshopOrderHistoryLine_LT."Size Run" := PackageLine_LT."Size Run";
                WebshopOrderHistoryLine_LT.Size := PackageLine_LT.Size;
                WebshopOrderHistoryLine_LT.Colour := PackageLine_LT.Colour;

                WebshopOrderHistoryLine_LT.Insert(true);

                // Queue füllen
                SalesHeader_LT.Get(SalesLine_LT."Document Type", SalesLine_LT."Document No.");

                PostedWhseShipmentLine_LT.Reset();
                PostedWhseShipmentLine_LT.SetRange("Whse. Shipment No.", PackageLine_LT."Shipment No.");
                PostedWhseShipmentLine_LT.SetRange("Whse Shipment Line No.", PackageLine_LT."Shipment Line No.");
                PostedWhseShipmentLine_LT.SetRange("Source Type", PackageLine_LT."Source Type");
                PostedWhseShipmentLine_LT.SetRange("Source No.", PackageLine_LT."Source No.");
                PostedWhseShipmentLine_LT.FindFirst();

                Clear(WebshopChangeMgt_LC);
                WebshopChangeMgt_LC.CreateQueue_UpdateShip(PostedWhseShipmentLine_LT, SalesHeader_LT."BET FN WS Channel Code");
            until PackageLine_LT.Next() = 0;
        end else begin
            // Wenn kein Paket erzeugt wurde
            PostedWhseShipmentHeader_LT.Get(WebshopOrderHistoryHeader_PT."Posted Document No.");
            PostedWhseShipmentLine_LT.Reset();
            PostedWhseShipmentLine_LT.SetRange("No.", PostedWhseShipmentHeader_LT."No.");
            PostedWhseShipmentLine_LT.SetRange("Source Type", Database::"Sales Line");
            PostedWhseShipmentLine_LT.SetRange("Source No.", SalesOrderNo_P);
            PostedWhseShipmentLine_LT.FindSet();
            NextLineNo_L := 10000;
            repeat
                WebshopOrderHistoryLine_LT.Init();
                WebshopOrderHistoryLine_LT."Entry No." := WebshopOrderHistoryHeader_PT."Entry No.";
                WebshopOrderHistoryLine_LT."Line No." := NextLineNo_L;
                NextLineNo_L += 10000;

                WebshopOrderHistoryLine_LT."Webshop Channel Code" := WebshopOrderHistoryHeader_PT."Webshop Channel Code";
                WebshopOrderHistoryLine_LT."Webshop Order No." := WebshopOrderHistoryHeader_PT."Webshop Order No.";
                WebshopOrderHistoryLine_LT."Sales Order No." := PostedWhseShipmentLine_LT."Source No.";
                WebshopOrderHistoryLine_LT."Sales Order Line No." := PostedWhseShipmentLine_LT."Source Line No.";
                WebshopOrderHistoryLine_LT.Type := WebshopOrderHistoryHeader_PT.Type;
                WebshopOrderHistoryLine_LT."Posted Document No." := PostedWhseShipmentLine_LT."No.";
                WebshopOrderHistoryLine_LT."Posted Document Line No." := PostedWhseShipmentLine_LT."Line No.";
                // WebshopOrderHistoryLine_LT."Tracking No." := PackageHeader_PT."Tracking ID";
                // WebshopOrderHistoryLine_LT."Package No." := PackageHeader_PT."No." ;
                WebshopOrderHistoryLine_LT."Item No." := PostedWhseShipmentLine_LT."Item No.";
                WebshopOrderHistoryLine_LT."Item No. 2" := PostedWhseShipmentLine_LT."BET FN Item No 2";
                WebshopOrderHistoryLine_LT."Item Variant" := PostedWhseShipmentLine_LT."Variant Code";
                WebshopOrderHistoryLine_LT.Quantity := PostedWhseShipmentLine_LT.Quantity;

                SalesLine_LT.Get(SalesLine_LT."Document Type"::Order, PostedWhseShipmentLine_LT."Source No.", PostedWhseShipmentLine_LT."Source Line No.");
                LineAmount_L := SalesLine_LT."Line Amount" / SalesLine_LT.Quantity * PostedWhseShipmentLine_LT.Quantity;

                WebshopOrderHistoryLine_LT."Line Amount" := LineAmount_L;

                WebshopOrderHistoryLine_LT."Size Run" := PostedWhseShipmentLine_LT."BET FN Size Run";
                WebshopOrderHistoryLine_LT.Size := PostedWhseShipmentLine_LT."BET FN Size";
                WebshopOrderHistoryLine_LT.Colour := PostedWhseShipmentLine_LT."BET FN Colour";

                WebshopOrderHistoryLine_LT.Insert(true);

                // Queue füllen
                SalesHeader_LT.Get(SalesLine_LT."Document Type", SalesLine_LT."Document No.");

                Clear(WebshopChangeMgt_LC);
                WebshopChangeMgt_LC.CreateQueue_UpdateShip(PostedWhseShipmentLine_LT, SalesHeader_LT."BET FN WS Channel Code");

            until PostedWhseShipmentLine_LT.Next() = 0;
        end;
    end;

    [Scope('OnPrem')]
    procedure InsertHistoricalSalesInvoiceHeader(SalesInvoiceHeader_PT: Record "Sales Invoice Header")
    var
        WebshopOrderHistoryHeader_LT: Record "BET FN WS Order History Header";
        SalesHeader_LT: Record "Sales Header";
        SalesInvoiceLine_LT: Record "Sales Invoice Line";
        TempSalesHeader_LTT: Record "Sales Header" temporary;
    begin
        //BEDAV bf SF 11.09.15
        // pro Rechnungskopf, können mehrere Aufträge vorhanden sein. Aufträge sammeln und pro Auftrag ein Historiy Header anlegen mit der selben gebuchten Nummer!
        TempSalesHeader_LTT.Reset();
        TempSalesHeader_LTT.DeleteAll();

        SalesInvoiceLine_LT.Reset();
        SalesInvoiceLine_LT.SetRange("Document No.", SalesInvoiceHeader_PT."No.");
        SalesInvoiceLine_LT.SetFilter(Type, '<>%1', SalesInvoiceLine_LT.Type::" ");
        SalesInvoiceLine_LT.SetFilter("Order No.", '<>%1', '');
        SalesInvoiceLine_LT.SetFilter("Order Line No.", '>%1', 0);
        if SalesInvoiceLine_LT.FindSet() then begin
            repeat

                if not TempSalesHeader_LTT.Get(TempSalesHeader_LTT."Document Type"::Order, SalesInvoiceLine_LT."Order No.") then begin
                    TempSalesHeader_LTT.Init();
                    TempSalesHeader_LTT."Document Type" := TempSalesHeader_LTT."Document Type"::Order;
                    TempSalesHeader_LTT."No." := SalesInvoiceLine_LT."Order No.";

                    if SalesHeader_LT.Get(TempSalesHeader_LTT."Document Type", TempSalesHeader_LTT."No.") then begin
                        if CheckAllowedInsertHistoricalData(SalesHeader_LT) then
                            TempSalesHeader_LTT."BET FN Block Order" := true;  // Auftrag für Historical Data i.O.

                        TempSalesHeader_LTT."External Document No." := SalesHeader_LT."External Document No.";
                        TempSalesHeader_LTT."BET FN WS Channel Code" := SalesHeader_LT."BET FN WS Channel Code";
                    end;

                    TempSalesHeader_LTT.Insert();
                end;

            until SalesInvoiceLine_LT.Next() = 0;
        end;

        // Pro Auftrag eine Historical Header eintragen und nur dessen Zeilen!
        TempSalesHeader_LTT.Reset();
        TempSalesHeader_LTT.SetRange("BET FN Block Order", true);
        if TempSalesHeader_LTT.FindSet() then
            repeat
                Clear(WebshopOrderHistoryHeader_LT);
                WebshopOrderHistoryHeader_LT.Init();
                WebshopOrderHistoryHeader_LT."Webshop Channel Code" := TempSalesHeader_LTT."BET FN WS Channel Code";
                WebshopOrderHistoryHeader_LT."Webshop Order No." := TempSalesHeader_LTT."External Document No.";
                WebshopOrderHistoryHeader_LT."Sales Order No." := TempSalesHeader_LTT."No.";
                WebshopOrderHistoryHeader_LT."Created at" := CurrentDateTime();
                WebshopOrderHistoryHeader_LT.Type := WebshopOrderHistoryHeader_LT.Type::Invoice;
                WebshopOrderHistoryHeader_LT."Posted Document No." := SalesInvoiceHeader_PT."No.";
                WebshopOrderHistoryHeader_LT."Tracking No." := '';
                WebshopOrderHistoryHeader_LT."Package No." := '';
                WebshopOrderHistoryHeader_LT.Insert(true);
                InsertHistoricalSalesInvoiceLine(WebshopOrderHistoryHeader_LT, SalesInvoiceHeader_PT, TempSalesHeader_LTT."No.");

            until TempSalesHeader_LTT.Next() = 0;
    end;

    [Scope('OnPrem')]
    procedure InsertHistoricalSalesInvoiceLine(WebshopOrderHistoryHeader_PT: Record "BET FN WS Order History Header"; SalesInvoiceHeader_PT: Record "Sales Invoice Header"; SalesOrderNo_P: Code[20])
    var
        SalesInvoiceLine_LT: Record "Sales Invoice Line";
        WebshopOrderHistoryLine_LT: Record "BET FN WS Order History Line";
        SalesLine_LT: Record "Sales Line";
        SalesHeader_LT: Record "Sales Header";
        WebshopChangeMgt_LC: Codeunit "BET FN WS Change Mgt";
        NextLineNo_L: Integer;
        LineAmount_L: Decimal;
    begin
        //BEDAV bf SF 11.09.15
        SalesInvoiceLine_LT.Reset();
        SalesInvoiceLine_LT.SetRange("Document No.", SalesInvoiceHeader_PT."No.");
        SalesInvoiceLine_LT.SetFilter(Type, '<>%1', SalesInvoiceLine_LT.Type::" ");
        SalesInvoiceLine_LT.SetRange("Order No.", SalesOrderNo_P); //BEDAV SF 15.02.16 statt SalesInvoiceLine_LT.SetFilter("Order No.",'<>%1','');
        SalesInvoiceLine_LT.SetFilter("Order Line No.", '>%1', 0);

        if SalesInvoiceLine_LT.FindSet() then begin
            NextLineNo_L := 10000;
            repeat
                WebshopOrderHistoryLine_LT.Init();
                WebshopOrderHistoryLine_LT."Entry No." := WebshopOrderHistoryHeader_PT."Entry No.";
                WebshopOrderHistoryLine_LT."Line No." := NextLineNo_L;
                NextLineNo_L += 10000;

                WebshopOrderHistoryLine_LT."Webshop Channel Code" := WebshopOrderHistoryHeader_PT."Webshop Channel Code";
                WebshopOrderHistoryLine_LT."Webshop Order No." := WebshopOrderHistoryHeader_PT."Webshop Order No.";
                WebshopOrderHistoryLine_LT."Sales Order No." := SalesInvoiceLine_LT."Order No.";
                WebshopOrderHistoryLine_LT."Sales Order Line No." := SalesInvoiceLine_LT."Order Line No.";
                WebshopOrderHistoryLine_LT.Type := WebshopOrderHistoryHeader_PT.Type;
                WebshopOrderHistoryLine_LT."Posted Document No." := SalesInvoiceLine_LT."Document No.";
                WebshopOrderHistoryLine_LT."Posted Document Line No." := SalesInvoiceLine_LT."Line No.";
                WebshopOrderHistoryLine_LT."Tracking No." := '';
                WebshopOrderHistoryLine_LT."Package No." := '';
                WebshopOrderHistoryLine_LT."Item No." := SalesInvoiceLine_LT."No.";
                WebshopOrderHistoryLine_LT."Item No. 2" := SalesInvoiceLine_LT."BET FN No 2";
                WebshopOrderHistoryLine_LT."Item Variant" := SalesInvoiceLine_LT."Variant Code";
                WebshopOrderHistoryLine_LT.Quantity := SalesInvoiceLine_LT.Quantity;

                SalesLine_LT.Get(SalesLine_LT."Document Type"::Order, SalesInvoiceLine_LT."Order No.", SalesInvoiceLine_LT."Order Line No.");
                LineAmount_L := SalesLine_LT."Line Amount" / SalesLine_LT.Quantity * WebshopOrderHistoryLine_LT.Quantity;

                WebshopOrderHistoryLine_LT."Line Amount" := LineAmount_L;

                WebshopOrderHistoryLine_LT."Size Run" := SalesInvoiceLine_LT."BET FN Size Run";
                WebshopOrderHistoryLine_LT.Size := SalesInvoiceLine_LT."BET FN Size";
                WebshopOrderHistoryLine_LT.Colour := SalesInvoiceLine_LT."BET FN Colour";

                WebshopOrderHistoryLine_LT.Insert(true);

                // Queue füllen
                SalesHeader_LT.Get(SalesLine_LT."Document Type", SalesLine_LT."Document No.");

                Clear(WebshopChangeMgt_LC);
                WebshopChangeMgt_LC.CreateQueue_UpdateInvoice(SalesInvoiceLine_LT, SalesHeader_LT."BET FN WS Channel Code");

            until SalesInvoiceLine_LT.Next() = 0;
        end;
    end;

    [Scope('OnPrem')]
    procedure InsertHistoricalReturnReceiptHeader(ReturnReceiptHeader_PT: Record "Return Receipt Header")
    var
        WebshopOrderHistoryHeader_LT: Record "BET FN WS Order History Header";
        SalesHeader_LT: Record "Sales Header";
        ReturnReceiptLine_LT: Record "Return Receipt Line";
        TempSalesHeader_LTT: Record "Sales Header" temporary;
    begin
        // pro Rücksendungskopf, können mehrere Aufträge vorhanden sein. Aufträge sammeln und pro Auftrag ein Historiy Header anlegen mit der selben gebuchten Nummer!
        TempSalesHeader_LTT.Reset();
        TempSalesHeader_LTT.DeleteAll();

        ReturnReceiptLine_LT.Reset();
        ReturnReceiptLine_LT.SetRange("Document No.", ReturnReceiptHeader_PT."No.");
        ReturnReceiptLine_LT.SetFilter("BET FN Returned Sales Order No", '<>%1', '');
        ReturnReceiptLine_LT.SetFilter("BET FN Retd Sales Ord Ln No", '>%1', 0);
        if ReturnReceiptLine_LT.FindSet() then
            repeat

                if not TempSalesHeader_LTT.Get(TempSalesHeader_LTT."Document Type"::Order, ReturnReceiptLine_LT."BET FN Returned Sales Order No") then begin
                    TempSalesHeader_LTT.Init();
                    TempSalesHeader_LTT."Document Type" := TempSalesHeader_LTT."Document Type"::Order;
                    TempSalesHeader_LTT."No." := ReturnReceiptLine_LT."BET FN Returned Sales Order No";

                    if SalesHeader_LT.Get(TempSalesHeader_LTT."Document Type", TempSalesHeader_LTT."No.") then begin
                        if CheckAllowedInsertHistoricalData(SalesHeader_LT) then
                            TempSalesHeader_LTT."BET FN Block Order" := true;  // Auftrag für Historical Data i.O.

                        TempSalesHeader_LTT."External Document No." := SalesHeader_LT."External Document No.";
                        TempSalesHeader_LTT."BET FN WS Channel Code" := SalesHeader_LT."BET FN WS Channel Code";
                    end;

                    TempSalesHeader_LTT.Insert();
                end;

            until ReturnReceiptLine_LT.Next() = 0;

        // Pro Auftrag eine Historical Header eintragen und nur dessen Zeilen!
        TempSalesHeader_LTT.Reset();
        TempSalesHeader_LTT.SetRange("BET FN Block Order", true);
        if TempSalesHeader_LTT.FindSet() then
            repeat
                Clear(WebshopOrderHistoryHeader_LT);
                WebshopOrderHistoryHeader_LT.Init();
                WebshopOrderHistoryHeader_LT."Webshop Channel Code" := TempSalesHeader_LTT."BET FN WS Channel Code";
                WebshopOrderHistoryHeader_LT."Webshop Order No." := TempSalesHeader_LTT."External Document No.";
                WebshopOrderHistoryHeader_LT."Sales Order No." := TempSalesHeader_LTT."No.";
                WebshopOrderHistoryHeader_LT."Created at" := CurrentDateTime();
                WebshopOrderHistoryHeader_LT.Type := WebshopOrderHistoryHeader_LT.Type::Return;
                WebshopOrderHistoryHeader_LT."Posted Document No." := ReturnReceiptHeader_PT."No.";
                WebshopOrderHistoryHeader_LT."Tracking No." := '';
                WebshopOrderHistoryHeader_LT."Package No." := '';
                WebshopOrderHistoryHeader_LT.Insert(true);
                InsertHistoricalReturnReceiptLine(WebshopOrderHistoryHeader_LT, ReturnReceiptHeader_PT, TempSalesHeader_LTT."No.");

            until TempSalesHeader_LTT.Next() = 0;
    end;

    [Scope('OnPrem')]
    procedure InsertHistoricalReturnReceiptLine(WebshopOrderHistoryHeader_PT: Record "BET FN WS Order History Header"; ReturnReceiptHeader_PT: Record "Return Receipt Header"; SalesOrderNo_P: Code[20])
    var
        ReturnReceiptLine_LT: Record "Return Receipt Line";
        WebshopOrderHistoryLine_LT: Record "BET FN WS Order History Line";
        SalesLine_LT: Record "Sales Line";
        SalesHeader_LT: Record "Sales Header";
        WebshopChangeMgt_LC: Codeunit "BET FN WS Change Mgt";
        NextLineNo_L: Integer;
    begin
        ReturnReceiptLine_LT.Reset();
        ReturnReceiptLine_LT.SetRange("Document No.", ReturnReceiptHeader_PT."No.");
        ReturnReceiptLine_LT.SetFilter("No.", '<>%1', '');  // Rückliefertexte raus
        ReturnReceiptLine_LT.SetRange("BET FN Returned Sales Order No", SalesOrderNo_P);  // Nur Zeilen zum Auftrag!
        if ReturnReceiptLine_LT.FindSet() then begin
            NextLineNo_L := 10000;
            repeat
                WebshopOrderHistoryLine_LT.Init();
                WebshopOrderHistoryLine_LT."Entry No." := WebshopOrderHistoryHeader_PT."Entry No.";
                WebshopOrderHistoryLine_LT."Line No." := NextLineNo_L;
                NextLineNo_L += 10000;

                WebshopOrderHistoryLine_LT."Webshop Channel Code" := WebshopOrderHistoryHeader_PT."Webshop Channel Code";
                WebshopOrderHistoryLine_LT."Webshop Order No." := WebshopOrderHistoryHeader_PT."Webshop Order No.";
                WebshopOrderHistoryLine_LT."Sales Order No." := ReturnReceiptLine_LT."BET FN Returned Sales Order No";
                WebshopOrderHistoryLine_LT."Sales Order Line No." := ReturnReceiptLine_LT."BET FN Retd Sales Ord Ln No";
                WebshopOrderHistoryLine_LT.Type := WebshopOrderHistoryHeader_PT.Type;
                WebshopOrderHistoryLine_LT."Posted Document No." := ReturnReceiptLine_LT."Document No.";
                WebshopOrderHistoryLine_LT."Posted Document Line No." := ReturnReceiptLine_LT."Line No.";
                WebshopOrderHistoryLine_LT."Tracking No." := '';
                WebshopOrderHistoryLine_LT."Package No." := '';
                WebshopOrderHistoryLine_LT."Item No." := ReturnReceiptLine_LT."No.";
                WebshopOrderHistoryLine_LT."Item No. 2" := ReturnReceiptLine_LT."BET FN No 2";
                WebshopOrderHistoryLine_LT."Item Variant" := ReturnReceiptLine_LT."Variant Code";
                WebshopOrderHistoryLine_LT.Quantity := ReturnReceiptLine_LT.Quantity;

                SalesLine_LT.Get(SalesLine_LT."Document Type"::Order, ReturnReceiptLine_LT."BET FN Returned Sales Order No", ReturnReceiptLine_LT."BET FN Retd Sales Ord Ln No");

                WebshopOrderHistoryLine_LT."Line Amount" := ReturnReceiptLine_LT.Quantity * ReturnReceiptLine_LT."Unit Price";  //BEDAV SF 15.02.16 Beträge Preise von Reklamation
                                                                                                                                //STATT:
                                                                                                                                //LineAmount_L := SalesLine_LT."Line Amount" / SalesLine_LT.Quantity * WebshopOrderHistoryLine_LT.Quantity;
                                                                                                                                //WebshopOrderHistoryLine_LT."Line Amount"  := LineAmount_L;

                WebshopOrderHistoryLine_LT."Size Run" := ReturnReceiptLine_LT."BET FN Size Run";
                WebshopOrderHistoryLine_LT.Size := ReturnReceiptLine_LT."BET FN Size";
                WebshopOrderHistoryLine_LT.Colour := ReturnReceiptLine_LT."BET FN Colour";

                WebshopOrderHistoryLine_LT.Insert(true);

                // Queue füllen
                SalesHeader_LT.Get(SalesLine_LT."Document Type", SalesLine_LT."Document No.");

                Clear(WebshopChangeMgt_LC);
                WebshopChangeMgt_LC.CreateQueue_UpdateReturn(ReturnReceiptLine_LT, SalesHeader_LT."BET FN WS Channel Code");


            until ReturnReceiptLine_LT.Next() = 0;
        end;
    end;

    [Scope('OnPrem')]
    procedure InsertHistoricalCreditMemoHeader(SalesCrMemoHeader_PT: Record "Sales Cr.Memo Header")
    var
        WebshopOrderHistoryHeader_LT: Record "BET FN WS Order History Header";
        SalesHeader_LT: Record "Sales Header";
        TempSalesHeader_LTT: Record "Sales Header" temporary;
        SalesCrMemoLine_LT: Record "Sales Cr.Memo Line";
    begin
        // pro Gutschriftskopf, können mehrere Aufträge vorhanden sein. Aufträge sammeln und pro Auftrag ein Historiy Header anlegen mit der selben gebuchten Nummer!
        TempSalesHeader_LTT.Reset();
        TempSalesHeader_LTT.DeleteAll();

        SalesCrMemoLine_LT.Reset();
        SalesCrMemoLine_LT.SetRange("Document No.", SalesCrMemoHeader_PT."No.");
        SalesCrMemoLine_LT.SetFilter("BET FN Returned Sales Order No", '<>%1', '');
        SalesCrMemoLine_LT.SetFilter("BET FN Retd Sales Ord Ln No", '>%1', 0);
        if SalesCrMemoLine_LT.FindSet() then
            repeat

                if not TempSalesHeader_LTT.Get(TempSalesHeader_LTT."Document Type"::Order, SalesCrMemoLine_LT."BET FN Returned Sales Order No") then begin
                    TempSalesHeader_LTT.Init();
                    TempSalesHeader_LTT."Document Type" := TempSalesHeader_LTT."Document Type"::Order;
                    TempSalesHeader_LTT."No." := SalesCrMemoLine_LT."BET FN Returned Sales Order No";

                    if SalesHeader_LT.Get(TempSalesHeader_LTT."Document Type", TempSalesHeader_LTT."No.") then begin
                        if CheckAllowedInsertHistoricalData(SalesHeader_LT) then
                            TempSalesHeader_LTT."BET FN Block Order" := true; //Auftrag für Historical Data i.O.

                        TempSalesHeader_LTT."External Document No." := SalesHeader_LT."External Document No.";
                        TempSalesHeader_LTT."BET FN WS Channel Code" := SalesHeader_LT."BET FN WS Channel Code";
                    end;

                    TempSalesHeader_LTT.Insert();
                end;

            until SalesCrMemoLine_LT.Next() = 0;

        // Pro Auftrag eine Historical Header eintragen und nur dessen Zeilen!
        TempSalesHeader_LTT.Reset();
        TempSalesHeader_LTT.SetRange("BET FN Block Order", true);
        if TempSalesHeader_LTT.FindSet() then
            repeat
                Clear(WebshopOrderHistoryHeader_LT);
                WebshopOrderHistoryHeader_LT.Init();
                WebshopOrderHistoryHeader_LT."Webshop Channel Code" := TempSalesHeader_LTT."BET FN WS Channel Code";
                WebshopOrderHistoryHeader_LT."Webshop Order No." := TempSalesHeader_LTT."External Document No.";
                WebshopOrderHistoryHeader_LT."Sales Order No." := TempSalesHeader_LTT."No.";

                WebshopOrderHistoryHeader_LT."Created at" := CurrentDateTime();
                WebshopOrderHistoryHeader_LT.Type := WebshopOrderHistoryHeader_LT.Type::Credit;
                WebshopOrderHistoryHeader_LT."Posted Document No." := SalesCrMemoHeader_PT."No.";
                WebshopOrderHistoryHeader_LT."Tracking No." := '';
                WebshopOrderHistoryHeader_LT."Package No." := '';
                WebshopOrderHistoryHeader_LT.Insert(true);

                InsertHistoricalCreditMemoLine(WebshopOrderHistoryHeader_LT, SalesCrMemoHeader_PT, TempSalesHeader_LTT."No.");
            until TempSalesHeader_LTT.Next() = 0;
    end;

    [Scope('OnPrem')]
    procedure InsertHistoricalCreditMemoLine(WebshopOrderHistoryHeader_PT: Record "BET FN WS Order History Header"; SalesCrMemoHeader_PT: Record "Sales Cr.Memo Header"; SalesOrderNo_P: Code[20])
    var
        SalesCrMemoLine_LT: Record "Sales Cr.Memo Line";
        WebshopOrderHistoryLine_LT: Record "BET FN WS Order History Line";
        SalesLine_LT: Record "Sales Line";
        SalesHeader_LT: Record "Sales Header";
        WebshopChangeMgt_LC: Codeunit "BET FN WS Change Mgt";
        NextLineNo_L: Integer;
    begin
        SalesCrMemoLine_LT.Reset();
        SalesCrMemoLine_LT.SetRange("Document No.", SalesCrMemoHeader_PT."No.");
        SalesCrMemoLine_LT.SetFilter("No.", '<>%1', ''); //Gutschriftstexte
        SalesCrMemoLine_LT.SetRange("BET FN Returned Sales Order No", SalesOrderNo_P); // Nur Zeilen zum Auftrag!
        if SalesCrMemoLine_LT.FindSet() then begin
            NextLineNo_L := 10000;
            repeat
                WebshopOrderHistoryLine_LT.Init();
                WebshopOrderHistoryLine_LT."Entry No." := WebshopOrderHistoryHeader_PT."Entry No.";
                WebshopOrderHistoryLine_LT."Line No." := NextLineNo_L;
                NextLineNo_L += 10000;

                WebshopOrderHistoryLine_LT."Webshop Channel Code" := WebshopOrderHistoryHeader_PT."Webshop Channel Code";
                WebshopOrderHistoryLine_LT."Webshop Order No." := WebshopOrderHistoryHeader_PT."Webshop Order No.";

                WebshopOrderHistoryLine_LT."Sales Order No." := SalesCrMemoLine_LT."BET FN Returned Sales Order No";
                WebshopOrderHistoryLine_LT."Sales Order Line No." := SalesCrMemoLine_LT."BET FN Retd Sales Ord Ln No";
                WebshopOrderHistoryLine_LT.Type := WebshopOrderHistoryHeader_PT.Type;
                WebshopOrderHistoryLine_LT."Posted Document No." := SalesCrMemoLine_LT."Document No.";
                WebshopOrderHistoryLine_LT."Posted Document Line No." := SalesCrMemoLine_LT."Line No.";
                WebshopOrderHistoryLine_LT."Tracking No." := '';
                WebshopOrderHistoryLine_LT."Package No." := '';
                WebshopOrderHistoryLine_LT."Item No." := SalesCrMemoLine_LT."No.";
                WebshopOrderHistoryLine_LT."Item No. 2" := SalesCrMemoLine_LT."BET FN No 2";
                WebshopOrderHistoryLine_LT."Item Variant" := SalesCrMemoLine_LT."Variant Code";
                WebshopOrderHistoryLine_LT.Quantity := SalesCrMemoLine_LT.Quantity;

                WebshopOrderHistoryLine_LT."Return Receipt No." := SalesCrMemoLine_LT."Return Receipt No.";
                WebshopOrderHistoryLine_LT."Return Receipt Line No." := SalesCrMemoLine_LT."Return Receipt Line No.";

                SalesLine_LT.Get(SalesLine_LT."Document Type"::Order, SalesCrMemoLine_LT."BET FN Returned Sales Order No", SalesCrMemoLine_LT."BET FN Retd Sales Ord Ln No");

                WebshopOrderHistoryLine_LT."Line Amount" := SalesCrMemoLine_LT."Line Amount"; //BEDAV SF 15.02.16
                                                                                              //STATT:
                                                                                              //LineAmount_L := SalesLine_LT."Line Amount" / SalesLine_LT.Quantity * WebshopOrderHistoryLine_LT.Quantity;
                                                                                              //WebshopOrderHistoryLine_LT."Line Amount"  := LineAmount_L;

                WebshopOrderHistoryLine_LT."Size Run" := SalesCrMemoLine_LT."BET FN Size Run";
                WebshopOrderHistoryLine_LT.Size := SalesCrMemoLine_LT."BET FN Size";
                WebshopOrderHistoryLine_LT.Colour := SalesCrMemoLine_LT."BET FN Colour";

                WebshopOrderHistoryLine_LT.Insert(true);

                // Queue füllen
                SalesHeader_LT.Get(SalesLine_LT."Document Type", SalesLine_LT."Document No.");

                Clear(WebshopChangeMgt_LC);
                WebshopChangeMgt_LC.CreateQueue_UpdateCrMemo(SalesCrMemoLine_LT, SalesHeader_LT."BET FN WS Channel Code");

            until SalesCrMemoLine_LT.Next() = 0;
        end;
    end;

    [Scope('OnPrem')]
    procedure CheckAllowedInsertHistoricalData(SalesHeader_PT: Record "Sales Header"): Boolean
    var
        WebshopSetup_LT: Record "BET FN WS Setup";
        WebshopChannel_LT: Record "BET FN WS Channel";
    begin
        if SalesHeader_PT."Document Type" <> SalesHeader_PT."Document Type"::Order then
            exit(false);

        if not WebshopChannel_LT.Get(SalesHeader_PT."BET FN WS Channel Code") then
            exit(false);

        if WebshopChannel_LT."Order Type Webshop" = '' then begin
            WebshopSetup_LT.Get();
            if (WebshopSetup_LT."Order Type Webshop" <> SalesHeader_PT."BET FN Order Type Variable") then
                exit(false);
        end else begin
            if (WebshopChannel_LT."Order Type Webshop" <> SalesHeader_PT."BET FN Order Type Variable") then
                exit(false);
        end;

        exit(true);
    end;

    [Scope('OnPrem')]
    procedure CopyShortDescriptionToChannel(var DestinationWebshopChannel_PT: Record "BET FN WS Channel"; var CopyTableTranslation_PT: Record "BET FN Table Translation")
    var
        TableTranslation_LT: Record "BET FN Table Translation";
        DestinationItem_LT: Record Item;
        WebshopTextMgt_LC: Codeunit "BET FN WS Text Mgt";
    begin
        CopyTableTranslation_PT.SetRange("Line Type", CopyTableTranslation_PT."Line Type"::"Short Description");
        CopyTableTranslation_PT.SetRange("Code 3", '');  // Kommend vom Artikel, keine Farbbeschreibung kopieren
        CopyTableTranslation_PT.FindSet();
        repeat
            DestinationItem_LT.Get(CopyTableTranslation_PT."Code 2");
            TableTranslation_LT.Reset();
            Clear(WebshopTextMgt_LC);

            DestinationWebshopChannel_PT.FindSet();
            repeat
                if not WebshopTextMgt_LC.GetText(DestinationItem_LT,
                                                 '',
                                                 CopyTableTranslation_PT."Language Code",
                                                 CopyTableTranslation_PT."Line Type",
                                                 DestinationWebshopChannel_PT.Code, //Channel!
                                                 TableTranslation_LT)
                then begin
                    CopyTableTranslation_PT.CalcFields("Formatted Text");
                    TableTranslation_LT.Init();
                    TableTranslation_LT.TransferFields(CopyTableTranslation_PT);
                    TableTranslation_LT.Code := DestinationWebshopChannel_PT.Code;
                    TableTranslation_LT.Insert();
                    TableTranslation_LT.SetUpdate();
                end;
            until DestinationWebshopChannel_PT.Next() = 0;
        until CopyTableTranslation_PT.Next() = 0;
    end;

    [Scope('OnPrem')]
    procedure CopyLongDescriptionToChannel(var DestinationWebshopChannel_PT: Record "BET FN WS Channel"; var CopyTableTranslation_PT: Record "BET FN Table Translation")
    var
        TableTranslation_LT: Record "BET FN Table Translation";
        DestinationItem_LT: Record Item;
        WebshopTextMgt_LC: Codeunit "BET FN WS Text Mgt";
    begin
        CopyTableTranslation_PT.SetRange("Line Type", CopyTableTranslation_PT."Line Type"::"Long Description");
        CopyTableTranslation_PT.SetRange("Code 3", '');  // Kommend vom Artikel, keine Farbbeschreibung kopieren
        CopyTableTranslation_PT.FindSet();
        repeat
            DestinationItem_LT.Get(CopyTableTranslation_PT."Code 2");
            TableTranslation_LT.Reset();
            Clear(WebshopTextMgt_LC);

            DestinationWebshopChannel_PT.FindSet();
            repeat
                if not WebshopTextMgt_LC.GetText(DestinationItem_LT,
                                                 '',
                                                 CopyTableTranslation_PT."Language Code",
                                                 CopyTableTranslation_PT."Line Type",
                                                 DestinationWebshopChannel_PT.Code, //Channel!
                                                 TableTranslation_LT)
                then begin
                    CopyTableTranslation_PT.CalcFields("Formatted Text");
                    TableTranslation_LT.Init();
                    TableTranslation_LT.TransferFields(CopyTableTranslation_PT);
                    TableTranslation_LT.Code := DestinationWebshopChannel_PT.Code;
                    TableTranslation_LT.Insert();
                    TableTranslation_LT.SetUpdate();
                end;
            until DestinationWebshopChannel_PT.Next() = 0;
        until CopyTableTranslation_PT.Next() = 0;
    end;

    [Scope('OnPrem')]
    procedure CopyMetaTitleToChannel(var DestinationWebshopChannel_PT: Record "BET FN WS Channel"; var CopyTableTranslation_PT: Record "BET FN Table Translation")
    var
        TableTranslation_LT: Record "BET FN Table Translation";
        DestinationItem_LT: Record Item;
        WebshopTextMgt_LC: Codeunit "BET FN WS Text Mgt";
    begin
        CopyTableTranslation_PT.SetRange("Line Type", CopyTableTranslation_PT."Line Type"::"Meta Title");
        CopyTableTranslation_PT.SetRange("Code 3", '');  // Kommend vom Artikel, keine Farbbeschreibung kopieren
        CopyTableTranslation_PT.FindSet();
        repeat
            TableTranslation_LT.Reset();
            Clear(WebshopTextMgt_LC);
            DestinationItem_LT.Get(CopyTableTranslation_PT."Code 2");
            DestinationWebshopChannel_PT.FindSet();
            repeat
                if not WebshopTextMgt_LC.GetText(DestinationItem_LT,
                                                 '',
                                                 CopyTableTranslation_PT."Language Code",
                                                 CopyTableTranslation_PT."Line Type",
                                                 DestinationWebshopChannel_PT.Code,  // Channel
                                                 TableTranslation_LT)
                then begin
                    TableTranslation_LT.Init();
                    TableTranslation_LT.TransferFields(CopyTableTranslation_PT);
                    TableTranslation_LT.Code := DestinationWebshopChannel_PT.Code;
                    TableTranslation_LT.Insert();
                    TableTranslation_LT.SetUpdate();
                end;
            until DestinationWebshopChannel_PT.Next() = 0;
        until CopyTableTranslation_PT.Next() = 0;
    end;

    [Scope('OnPrem')]
    procedure CopyWebshopPropertiesFromBatchItemsToChannel(var Item_PT: Record Item)
    var
        SourceWebshopChannel_LT: Record "BET FN WS Channel";
        DestinationWebshopChannel_LT: Record "BET FN WS Channel";
        WebshopChannel_LP: Page "BET FN WS Channels";
        WebshopPropertiesSelections_LP: Page "BET FN WS Properties Selctns";
        CopyProperties_L: array[15] of Boolean;
        CopyPropertiesQst: Label 'Do you want to copy for marked Items (%1) from Source Webshop Channel %1 the properties for the select webshop channels (%3) ?\Continue.', Comment = '%1 %2 %3';
        CancelledByUserErr: Label 'Cancelled by User.';
        SuccessfullyCopiedMsg: Label 'Successfully copied.';
        ChooseOneSourceWebshopChannelMsg: Label 'Choose exactly one Source Webshop Channel.';
        ChooseDestinationWebshopChannelMsg: Label 'Choose your Destination Webshop Channel.';
    begin
        // Über markierte Artikel gewünscht Eigenschaften Beschreibung,Kategorien,Attribute oder Cross Selling zu kopieren auf anderen Channel

        // Source Webshopkanal
        Message(ChooseOneSourceWebshopChannelMsg);
        Clear(WebshopChannel_LP);
        SourceWebshopChannel_LT.Reset();
        WebshopChannel_LP.SetTableView(SourceWebshopChannel_LT);
        WebshopChannel_LP.LookupMode(true);
        if WebshopChannel_LP.RunModal() <> Action::LookupOK then
            Error(CancelledByUserErr);

        SourceWebshopChannel_LT.Reset();
        WebshopChannel_LP.SetSelection(SourceWebshopChannel_LT);
        if SourceWebshopChannel_LT.Count() <> 1 then
            Error(ChooseOneSourceWebshopChannelMsg);
        SourceWebshopChannel_LT.FindFirst();

        // Destination Webshopkanal
        Message(ChooseDestinationWebshopChannelMsg);
        Clear(WebshopChannel_LP);
        DestinationWebshopChannel_LT.Reset();
        DestinationWebshopChannel_LT.SetFilter(Code, '<>%1', SourceWebshopChannel_LT.Code);
        WebshopChannel_LP.SetTableView(DestinationWebshopChannel_LT);
        WebshopChannel_LP.LookupMode(true);
        if WebshopChannel_LP.RunModal() <> Action::LookupOK then
            Error(CancelledByUserErr);

        DestinationWebshopChannel_LT.Reset();
        WebshopChannel_LP.SetSelection(DestinationWebshopChannel_LT);

        if not Confirm(CopyPropertiesQst, true, Item_PT.Count(), SourceWebshopChannel_LT.Code, DestinationWebshopChannel_LT.Count()) then
            Error(CancelledByUserErr);


        Clear(WebshopPropertiesSelections_LP);
        WebshopPropertiesSelections_LP.SetAllProperties();
        WebshopPropertiesSelections_LP.LookupMode(true);
        if WebshopPropertiesSelections_LP.RunModal() = Action::LookupOK then begin
            WebshopPropertiesSelections_LP.GetSelections(CopyProperties_L);
            // Items
            Item_PT.FindSet();
            repeat
                CopyItemBatchPropertiesToChannel(Item_PT, SourceWebshopChannel_LT, DestinationWebshopChannel_LT, CopyProperties_L);
            until Item_PT.Next() = 0;
            Message(SuccessfullyCopiedMsg);
        end;
    end;

    [Scope('OnPrem')]
    procedure CopyItemBatchPropertiesToChannel(SourceItem_PT: Record Item; SourceWebshopChannel_PT: Record "BET FN WS Channel"; var DestinationWebshopChannel_PT: Record "BET FN WS Channel"; CopyProperties_P: array[15] of Boolean)
    var
        DynamicAttributeAssigned_LT: Record "BET FN Dynamic Attribute Assgd";
        FreeTextAttributeAssigned_LT: Record "BET FN Free Text Attr Assgd";
        CrossSellingItem_LT: Record "BET FN Cross Selling Item";
        TableTranslation_LT: Record "BET FN Table Translation";
        CategoryCannotBeCopiedErr: Label 'A category cannot be copied to a webshop channel.';
    begin
        // Aufruf auf einzelne Assigned Sub vom Artikel

        // Webshop Categories Ass. Sub
        if CopyProperties_P[1] then
            Error(CategoryCannotBeCopiedErr);

        // Dynamic Attribute Assigned
        if CopyProperties_P[2] then begin
            DynamicAttributeAssigned_LT.Reset();
            DynamicAttributeAssigned_LT.SetRange("Item No.", SourceItem_PT."No.");
            DynamicAttributeAssigned_LT.SetRange("Webshop Channel Code", SourceWebshopChannel_PT.Code);
            if not DynamicAttributeAssigned_LT.IsEmpty() then
                CopyDynamicAttributeAssignedToChannel(DestinationWebshopChannel_PT, DynamicAttributeAssigned_LT);

        end;


        // Free Text Attribute Assigned
        if CopyProperties_P[3] then begin
            FreeTextAttributeAssigned_LT.Reset();
            FreeTextAttributeAssigned_LT.SetRange("Item No.", SourceItem_PT."No.");
            FreeTextAttributeAssigned_LT.SetRange("Webshop Channel Code", SourceWebshopChannel_PT.Code);
            if not FreeTextAttributeAssigned_LT.IsEmpty() then
                CopyFreeTextAttributeAssignedToChannel(DestinationWebshopChannel_PT, FreeTextAttributeAssigned_LT);
        end;

        // Cross Selling Item
        if CopyProperties_P[4] then begin
            CrossSellingItem_LT.Reset();
            CrossSellingItem_LT.SetRange("Item No.", SourceItem_PT."No.");
            CrossSellingItem_LT.SetRange("Webshop Channel Code", SourceWebshopChannel_PT.Code);
            if not CrossSellingItem_LT.IsEmpty() then
                CopyCrossSellingItemToChannel(DestinationWebshopChannel_PT, CrossSellingItem_LT);
        end;

        // Meta Titel
        if CopyProperties_P[5] then begin
            TableTranslation_LT.Reset();
            TableTranslation_LT.SetRange("Table ID", Database::Item);
            TableTranslation_LT.SetRange(Code, SourceWebshopChannel_PT.Code);
            TableTranslation_LT.SetRange("Code 2", SourceItem_PT."No.");
            // TableTranslation_LT.SetRange("Language Code",SourceLanguage_P);
            TableTranslation_LT.SetRange("Line Type", TableTranslation_LT."Line Type"::"Meta Title");
            if not TableTranslation_LT.IsEmpty() then
                CopyMetaTitleToChannel(DestinationWebshopChannel_PT, TableTranslation_LT);
        end;

        // Kurzbeschreibung
        if CopyProperties_P[6] then begin
            TableTranslation_LT.Reset();
            TableTranslation_LT.SetRange("Table ID", Database::Item);
            TableTranslation_LT.SetRange(Code, SourceWebshopChannel_PT.Code);
            TableTranslation_LT.SetRange("Code 2", SourceItem_PT."No.");
            // TableTranslation_LT.SetRange("Language Code",SourceLanguage_P);
            TableTranslation_LT.SetRange("Line Type", TableTranslation_LT."Line Type"::"Short Description");
            if not TableTranslation_LT.IsEmpty() then
                CopyShortDescriptionToChannel(DestinationWebshopChannel_PT, TableTranslation_LT);  // SourceLanguage_P = auch Destination
        end;

        // Langbeschreibung
        if CopyProperties_P[7] then begin
            TableTranslation_LT.Reset();
            TableTranslation_LT.SetRange("Table ID", Database::Item);
            TableTranslation_LT.SetRange(Code, SourceWebshopChannel_PT.Code);
            TableTranslation_LT.SetRange("Code 2", SourceItem_PT."No.");
            // TableTranslation_LT.SetRange("Language Code",SourceLanguage_P);
            TableTranslation_LT.SetRange("Line Type", TableTranslation_LT."Line Type"::"Long Description");
            if not TableTranslation_LT.IsEmpty() then
                CopyLongDescriptionToChannel(DestinationWebshopChannel_PT, TableTranslation_LT);

        end;
    end;

    procedure IsWebshopChannelLocationRelevant(LocationCode_P: Code[10]; WebshopChannel: Record "BET FN WS Channel"): Boolean
    var
        Location_LT: Record Location;
        Locationassigned_LT: Record "BET FN Location Assigned";
    begin
        //BEDAV SF 17.04.15
        if not Location_LT.Get(LocationCode_P) then begin
            Location_LT.Init();
            Location_LT.Code := LocationCode_P;
        end;

        // alle relevanten Shops informieren!
        WebshopChannel.Reset();
        if not WebshopChannel.FindSet() then
            exit(false);

        repeat
            // Auftragslagerort
            if WebshopChannel."Sales Location Code Webshop" = Location_LT.Code then
                exit(true);

            // Webshopverfügbarkeiten
            Clear(Locationassigned_LT);
            if Locationassigned_LT.Get(WebshopChannel."Location Group Webshop", Location_LT.Code) then
                exit(true);

            // Webshopfilialen
            Clear(Locationassigned_LT);
            if Locationassigned_LT.Get(WebshopChannel."Loc. Group Branch Inventory", Location_LT.Code) then
                exit(true);
        until WebshopChannel.Next() = 0;

        exit(false);
    end;

    procedure CheckWebshopChannelExport(WebshopChannel_P: Code[20]): Boolean
    var
        WebshopChannel_LT: Record "BET FN WS Channel";
    begin
        if WebshopChannel_P = '' then
            exit(false);

        if not WebshopChannel_LT.Get(WebshopChannel_P) then
            exit(false);


        if WebshopChannel_LT."Export deactivate" then
            exit(false);


        exit(true);
    end;

    [Scope('OnPrem')]
    procedure SetErrorCheckedOnWebshopJournal(var WebshopEventJournal_PT: Record "BET FN WS Event Journal"; AskConfirm_P: Boolean)
    var
        SetRecordsAsCheckedQst: Label 'Do you want to Set the Records as Checked?\Continue?';
    begin
        //BEDAV SF 16.02.16
        WebshopEventJournal_PT.SetRange("Has Error", true);
        if AskConfirm_P then
            if not Confirm(SetRecordsAsCheckedQst, true, WebshopEventJournal_PT.Count()) then
                exit;

        if not WebshopEventJournal_PT.IsEmpty() then
            WebshopEventJournal_PT.ModifyAll("Error Checked", true);
    end;

    [Scope('OnPrem')]
    procedure CreateNotificationPerChannel(var WebshopChannel_PT: Record "BET FN WS Channel"; AskConfirm_P: Boolean)
    var
        NotificationUseSetup_LT: Record "BET FN Notification Use Setup";
        NotificationTemplateHeader_LT: Record "BET FN Notification Tmplt Hdr";
        // MasterDataSetup_LT: Record "Master Data Setup";
        Code20_L: Code[20];
        Code10_L: Code[10];
        Created_L: Boolean;
        TextTxt: Label '%1-%2-%3', Comment = '%1 %2 %3';
        OrderImportLbl: Label 'Order Import %1 %2', Comment = '%1 %2';
        CreateErrorNotificationQst: Label 'Do you want to create for the Channel %1-%2 an Error Notification?\Continue?', Comment = '%1 %2';
        NotificationCreatedMsg: Label 'Notification was created.\Please add the E-Mail Address.';
        Text2Txt: Label '%1-%2', Comment = '%1 %2';
    begin
        //BEDAV SF 16.02.16
        if WebshopChannel_PT."Error Notification Order/Cont." <> '' then
            exit;

        if AskConfirm_P then
            if not Confirm(CreateErrorNotificationQst, true, WebshopChannel_PT.Code, WebshopChannel_PT.Description) then
                exit;

        Clear(Created_L);

        Code20_L := CopyStr(StrSubstNo(TextTxt, 'W', WebshopChannel_PT.Code, WebshopChannel_PT.Description), 1, MaxStrLen(Code20_L));
        Code10_L := CopyStr(StrSubstNo(Text2Txt, 'W', WebshopChannel_PT.Code), 1, MaxStrLen(Code10_L));


        /*
        MasterDataSetup_LT.GET;
        IF (MasterDataSetup_LT."Installed On Company" <> COMPANYNAME) AND (MasterDataSetup_LT."Installed On Company" <> '') THEN
          NotificationUseSetup_LT.CHANGECOMPANY(MasterDataSetup_LT."Installed On Company");
        */

        if not NotificationUseSetup_LT.Get(Code20_L) then begin
            //Clear(NotificationUseSetup_LT);
            NotificationUseSetup_LT.Init();
            NotificationUseSetup_LT.Validate(Code, Code20_L);
            NotificationUseSetup_LT.Insert(true);

            NotificationUseSetup_LT."Page No. to Show Rec in NAV" := 672;  // beterna USC 17.07.2018 statt "Page Name to Show Rec in NAV"
            NotificationUseSetup_LT."Type of Use" := NotificationUseSetup_LT."Type of Use"::Webshop;
            NotificationUseSetup_LT."Typ of Sending" := NotificationUseSetup_LT."Typ of Sending"::"E-Mail";
            NotificationUseSetup_LT.Modify();

        end;

        WebshopChannel_PT."Error Notification Order/Cont." := NotificationUseSetup_LT.Code;
        WebshopChannel_PT.Modify();

        if NotificationUseSetup_LT."Notification Template Code" = '' then begin
            /*
            IF (MasterDataSetup_LT."Installed On Company" <> COMPANYNAME) AND (MasterDataSetup_LT."Installed On Company" <> '')  THEN
              NotificationTemplateHeader_LT.CHANGECOMPANY(MasterDataSetup_LT."Installed On Company");
            */
            if not NotificationTemplateHeader_LT.Get(Code10_L) then begin
                //Clear(NotificationTemplateHeader_LT);
                NotificationTemplateHeader_LT.Init();
                NotificationTemplateHeader_LT.Validate(Code, Code10_L);
                NotificationTemplateHeader_LT.Insert(true);

                NotificationTemplateHeader_LT.Description := StrSubstNo(OrderImportLbl, WebshopChannel_PT.Code, WebshopChannel_PT.Description);
                NotificationTemplateHeader_LT.Modify();

                NotificationUseSetup_LT.Validate("Notification Template Code", NotificationTemplateHeader_LT.Code);
                NotificationUseSetup_LT.Modify();

                Created_L := true;
            end;
        end;

        if AskConfirm_P and Created_L then
            Message(NotificationCreatedMsg);

    end;

    procedure CreateHistoricalDocuments(SalesHeader_PT: Record "Sales Header"; SalesInvHdrNo_P: Code[20]; RetRcpHdrNo_P: Code[20]; SalesCrMemoHdrNo_P: Code[20])
    var
        SalesInvoiceHeader_LT: Record "Sales Invoice Header";
        SalesCrMemoHeader_LT: Record "Sales Cr.Memo Header";
        ReturnReceiptHeader_LT: Record "Return Receipt Header";
        WebshopMgt_LC: Codeunit "BET FN WS Mgt";
    begin
        // beterna SKe 07.05.2019
        // Webshopbelege (Historie) nach Sales Post erstellen.
        // BEDAV BC SF 11.09.15...
        Clear(WebshopMgt_LC);
        if SalesInvHdrNo_P <> '' then begin
            SalesInvoiceHeader_LT.Get(SalesInvHdrNo_P);
            WebshopMgt_LC.InsertHistoricalSalesInvoiceHeader(SalesInvoiceHeader_LT);
        end;
        // ...BEDAV BC SF 11.09.15

        // BEDAV BC SF 17.04.15...
        Clear(WebshopMgt_LC);
        if RetRcpHdrNo_P <> '' then begin
            ReturnReceiptHeader_LT.Get(RetRcpHdrNo_P);
            WebshopMgt_LC.InsertHistoricalReturnReceiptHeader(ReturnReceiptHeader_LT);
        end;

        Clear(WebshopMgt_LC);
        if SalesCrMemoHdrNo_P <> '' then begin
            SalesCrMemoHeader_LT.Get(SalesCrMemoHdrNo_P);
            WebshopMgt_LC.InsertHistoricalCreditMemoHeader(SalesCrMemoHeader_LT);
        end;
        // ...BEDAV BC SF 17.04.15
    end;

    /// <summary>
    /// Sets the webshop item flag on the item jnl line.
    /// </summary>
    /// <param name="ItemJournalLine"></param>
    /// <param name="Item"></param>
    procedure SetWebshopItemFlagOnItemJnlLine(var ItemJournalLine: Record "Item Journal Line"; Item: Record Item);
    begin
        ItemJournalLine."BET FN WS Item" := Item."BET FN WS Item"
    end;

    /// <summary>
    /// Sets the webshop item flag on the whse jnl line.
    /// </summary>
    /// <param name="WarehouseJournalLine"></param>
    /// <param name="xWarehouseJournalLine"></param>
    /// <param name="CurrFieldNo"></param>
    procedure SetWebshopItemFlagOnWhseJnlLine(var WarehouseJournalLine: Record "Warehouse Journal Line"; var xWarehouseJournalLine: Record "Warehouse Journal Line"; CurrFieldNo: Integer; Item: Record Item);
    begin
        if WarehouseJournalLine."Item No." <> '' then begin
            WarehouseJournalLine."BET FN WS item" := Item."BET FN WS item";
        end else begin
            WarehouseJournalLine."BET FN WS item" := false;
        end;
    end;
}

