/// <summary>
/// [phys-invt]
/// Modules: 
/// </summary>
codeunit 5079231 "BET FN Calc Phys Invt Devs"
{
    // HM CZ 28.08.13 aus ML übernommen
    // BEDAV OL BSF 18.11.2014 - Berechnung der Differenzen (teilweise) auf Query umgebaut
    // BEDAV USC 03.11.15 Anpassung an neues Farbdatenmodell
    // beterna CLI 24.05.19 Upgrade BC140RTM: - Variablen auf neue Objekt-IDs gesetzt


    trigger OnRun()
    begin
    end;

    local procedure CalcFromTempInventoryDeviancePage(var TempPhysInventoryDeviances_PTT: Record "BET FN Temporary Phys Invt Dev" temporary; LocationFilter_P: Text; DateFilter_P: Text; SourceType_P: Option " ","Phys. Invt. Order","Post. Phys. Invt. Order"; StartingLevel_P: Integer; DocumentFilter_P: Text; var FilterTempPhysInventoryDeviances_PTT: Record "BET FN Temporary Phys Invt Dev" temporary; Hierarchy_P: Boolean)
    var
        PhysInventoryOrderHeader_LT: Record "Phys. Invt. Order Header";
        PostPhysInvtOrderHeader_LT: Record "Pstd. Phys. Invt. Order Hdr";
        EntryNo_L: Integer;
    begin
        TempPhysInventoryDeviances_PTT.Reset();
        TempPhysInventoryDeviances_PTT.DeleteAll();
        Clear(EntryNo_L);


        if (SourceType_P = SourceType_P::" ") or (SourceType_P = SourceType_P::"Phys. Invt. Order") then begin
            PhysInventoryOrderHeader_LT.Reset();
            if DateFilter_P <> '' then
                PhysInventoryOrderHeader_LT.SetFilter("Posting Date", DateFilter_P);
            if LocationFilter_P <> '' then
                PhysInventoryOrderHeader_LT.SetFilter("Location Code", LocationFilter_P);
            if DocumentFilter_P <> '' then
                PhysInventoryOrderHeader_LT.SetFilter("No.", DocumentFilter_P);
            if PhysInventoryOrderHeader_LT.FindSet() then begin
                repeat
                    TempPhysInventoryDeviances_PTT.CopyFilters(FilterTempPhysInventoryDeviances_PTT);
                    CalcAllPhysInventoryOrderDeviance(PhysInventoryOrderHeader_LT, TempPhysInventoryDeviances_PTT, StartingLevel_P, Hierarchy_P, EntryNo_L);
                until PhysInventoryOrderHeader_LT.Next() = 0;
            end;
        end;

        if (SourceType_P = SourceType_P::" ") or (SourceType_P = SourceType_P::"Post. Phys. Invt. Order") then begin
            PostPhysInvtOrderHeader_LT.Reset();
            if DateFilter_P <> '' then
                PostPhysInvtOrderHeader_LT.SetFilter("Posting Date", DateFilter_P);
            if LocationFilter_P <> '' then
                PostPhysInvtOrderHeader_LT.SetFilter("Location Code", LocationFilter_P);
            if DocumentFilter_P <> '' then
                PostPhysInvtOrderHeader_LT.SetRange("No.", DocumentFilter_P);
            if PostPhysInvtOrderHeader_LT.FindSet() then begin
                repeat
                    TempPhysInventoryDeviances_PTT.CopyFilters(FilterTempPhysInventoryDeviances_PTT);
                    CalcAllPostPhysInventoryOrderDeviance(PostPhysInvtOrderHeader_LT, TempPhysInventoryDeviances_PTT, StartingLevel_P, Hierarchy_P, EntryNo_L);
                until PostPhysInvtOrderHeader_LT.Next() = 0;
            end;
        end;

        TempPhysInventoryDeviances_PTT.Reset();
    end;

    local procedure CalcAllPhysInventoryOrderDeviance(PhysInventoryOrderHeader_PT: Record "Phys. Invt. Order Header"; var TempPhysInventoryDeviances_PTT: Record "BET FN Temporary Phys Invt Dev" temporary; StartingLevel_P: Option " ",Division,"Main Waregroup","Item Category",Item,"Item Colour"; Hierarchy_P: Boolean; var EntryNo_P: Integer)
    var
        PhysInventoryOrderLine_LT: Record "Phys. Invt. Order Line";
        DialogMgt_LC: Codeunit "BET FN Dialog Mgt";
        xDivision_L: Code[10];
        xMainWaregroup_L: Code[10];
        xItemCategory_L: Code[10];
        xItemNo_L: Code[20];
        xItemColour_L: Code[35];
        LastVendorHeaderNo_L: Integer;
        LastBrandHeaderNo_L: Integer;
        LastShopHeaderNo_L: Integer;
        LastHeaderLineNo_L: Integer;
        LastLocationHeader_L: Integer;
        LastAssortmentHeader_L: Integer;
        LastMainDivisionHeader_L: Integer;
        LastDivisionHeader_L: Integer;
        LastMainWaregroupHeader_L: Integer;
        LastItemCatHeader_L: Integer;
        LastItemNoHeader_L: Integer;
        LastItemColourHeader_L: Integer;
        CalculateTxt: Label 'Calculate:';
    begin
        // BEDAV USC 03.11.15 xItemColour_L Code 10=>Code35

        Clear(LastLocationHeader_L);
        Clear(LastAssortmentHeader_L);
        Clear(LastMainDivisionHeader_L);
        Clear(LastDivisionHeader_L);
        Clear(LastMainWaregroupHeader_L);
        Clear(LastItemCatHeader_L);
        Clear(LastItemNoHeader_L);
        Clear(LastItemColourHeader_L);
        Clear(LastVendorHeaderNo_L);
        Clear(LastBrandHeaderNo_L);
        Clear(LastShopHeaderNo_L);


        Clear(xDivision_L);
        Clear(xMainWaregroup_L);
        Clear(xItemCategory_L);
        Clear(xItemNo_L);
        xDivision_L := '_/_';
        xMainWaregroup_L := '_/_';
        xItemCategory_L := '_/_';
        xItemNo_L := '_/_';

        Clear(DialogMgt_LC);

        PhysInventoryOrderLine_LT.SetCurrentKey("Item Category Code", "Item No.", "BET FN Colour");
        PhysInventoryOrderLine_LT.SetRange("Document No.", PhysInventoryOrderHeader_PT."No.");

        if TempPhysInventoryDeviances_PTT.GetFilter("Item Category Filter") <> '' then
            PhysInventoryOrderLine_LT.SetFilter("Item Category Code", TempPhysInventoryDeviances_PTT.GetFilter("Item Category Filter"));
        if TempPhysInventoryDeviances_PTT.GetFilter("Item No. Filter") <> '' then
            PhysInventoryOrderLine_LT.SetFilter("Item No.", TempPhysInventoryDeviances_PTT.GetFilter("Item No. Filter"));
        if PhysInventoryOrderLine_LT.FindSet() then begin
            DialogMgt_LC.OpenDialog(PhysInventoryOrderLine_LT.Count(), CalculateTxt);
            CreateLine(PhysInventoryOrderLine_LT, TempPhysInventoryDeviances_PTT, EntryNo_P, LastHeaderLineNo_L, 0);
            LastLocationHeader_L := EntryNo_P;
            repeat

                //Abteilung
                if (xDivision_L <> PhysInventoryOrderLine_LT."BET FN Division") and
                   (StartingLevel_P <= StartingLevel_P::Division)
                then begin
                    CreateLine(PhysInventoryOrderLine_LT, TempPhysInventoryDeviances_PTT, EntryNo_P, LastLocationHeader_L, 1);
                    LastDivisionHeader_L := EntryNo_P;
                end else
                    if (StartingLevel_P > StartingLevel_P::Division) then
                        LastDivisionHeader_L := LastLocationHeader_L;

                //Hauptwarengruppe
                if (xMainWaregroup_L <> PhysInventoryOrderLine_LT."BET FN Main Waregroup") and
                   (StartingLevel_P <= StartingLevel_P::"Main Waregroup")
                then begin
                    CreateLine(PhysInventoryOrderLine_LT, TempPhysInventoryDeviances_PTT, EntryNo_P, LastDivisionHeader_L, 2);
                    LastMainWaregroupHeader_L := EntryNo_P;
                end else
                    if (StartingLevel_P > StartingLevel_P::"Main Waregroup") then
                        LastMainWaregroupHeader_L := LastDivisionHeader_L;

                //Artikelkategorie
                if (xItemCategory_L <> PhysInventoryOrderLine_LT."Item Category Code") and
                   (StartingLevel_P <= StartingLevel_P::"Item Category")
                then begin
                    CreateLine(PhysInventoryOrderLine_LT, TempPhysInventoryDeviances_PTT, EntryNo_P, LastMainWaregroupHeader_L, 3);
                    LastItemCatHeader_L := EntryNo_P;
                end else
                    if (StartingLevel_P > StartingLevel_P::"Item Category") then
                        LastItemCatHeader_L := LastMainWaregroupHeader_L;

                //Artikel
                if (xItemNo_L <> PhysInventoryOrderLine_LT."Item No.") then begin
                    CreateLine(PhysInventoryOrderLine_LT, TempPhysInventoryDeviances_PTT, EntryNo_P, LastItemCatHeader_L, 4);
                    LastItemNoHeader_L := EntryNo_P;
                end;

                //Artikelfarbe
                if (xItemNo_L <> PhysInventoryOrderLine_LT."Item No.") or (xItemColour_L <> PhysInventoryOrderLine_LT."BET FN Colour") then begin
                    CreateLine(PhysInventoryOrderLine_LT, TempPhysInventoryDeviances_PTT, EntryNo_P, LastItemNoHeader_L, 5);
                    LastItemColourHeader_L := EntryNo_P;
                end;

                //Artikelvariante
                CreateLine(PhysInventoryOrderLine_LT, TempPhysInventoryDeviances_PTT, EntryNo_P, LastItemColourHeader_L, 6);

                xItemCategory_L := PhysInventoryOrderLine_LT."Item Category Code";
                xItemNo_L := PhysInventoryOrderLine_LT."Item No.";
                xItemColour_L := PhysInventoryOrderLine_LT."BET FN Colour";
                xMainWaregroup_L := PhysInventoryOrderLine_LT."BET FN Main Waregroup";
                xDivision_L := PhysInventoryOrderLine_LT."BET FN Division";
                DialogMgt_LC.UpdateDialog(0);
            until PhysInventoryOrderLine_LT.Next() = 0;
            DialogMgt_LC.CloseDialog();
        end;
    end;

    local procedure CreateLine(PhysInventoryOrderLine_PT: Record "Phys. Invt. Order Line"; var TempPhysInventoryDeviances_PTT: Record "BET FN Temporary Phys Invt Dev" temporary; var EntryNo_P: Integer; ApplyToEntryNo_P: Integer; StartingLevel_P: Option " ",Division,"Main Waregroup","Item Category",Item,"Item Colour")
    var
        ColoursAssigned_LT: Record "BET FN Colours Assigned";
        Item_LT: Record Item;
        ItemCategory_LT: Record "Item Category";
        MainWaregroup_LT: Record "BET FN Main Waregroup";
        Division_LT: Record "BET FN Division";
        Location_LT: Record Location;
    begin
        TempPhysInventoryDeviances_PTT.InitNextRecord(TempPhysInventoryDeviances_PTT, EntryNo_P, ApplyToEntryNo_P);
        TempPhysInventoryDeviances_PTT."Location Code" := PhysInventoryOrderLine_PT."Location Code";
        TempPhysInventoryDeviances_PTT."Source Type" := TempPhysInventoryDeviances_PTT."Source Type"::"Phys. Invt. Order";
        TempPhysInventoryDeviances_PTT."Source Doc. No" := PhysInventoryOrderLine_PT."Document No.";

        TempPhysInventoryDeviances_PTT."Item Category Code" := PhysInventoryOrderLine_PT."Item Category Code";
        TempPhysInventoryDeviances_PTT."Item No." := PhysInventoryOrderLine_PT."Item No.";
        TempPhysInventoryDeviances_PTT.Colour := PhysInventoryOrderLine_PT."BET FN Colour";
        TempPhysInventoryDeviances_PTT."Variant Code" := PhysInventoryOrderLine_PT."Variant Code";
        TempPhysInventoryDeviances_PTT."Size Run Code" := PhysInventoryOrderLine_PT."BET FN Size Run";
        TempPhysInventoryDeviances_PTT."Size Run" := PhysInventoryOrderLine_PT."BET FN Size";

        case StartingLevel_P of
            StartingLevel_P::" ":
                begin
                    TempPhysInventoryDeviances_PTT.Level := TempPhysInventoryDeviances_PTT.Level::Document;
                    Location_LT.Get(PhysInventoryOrderLine_PT."Location Code");
                    TempPhysInventoryDeviances_PTT.Description := PhysInventoryOrderLine_PT."Location Code" +
                                                                  ' ' +
                                                                  Location_LT.Name;
                end;
            StartingLevel_P::Division:
                begin
                    TempPhysInventoryDeviances_PTT.Level := TempPhysInventoryDeviances_PTT.Level::Division;
                    if Division_LT.Get(PhysInventoryOrderLine_PT."BET FN Division") then;
                    TempPhysInventoryDeviances_PTT.Description := PhysInventoryOrderLine_PT."BET FN Division" +
                                                                    ' ' +
                                                                    Division_LT.Description;
                end;
            StartingLevel_P::"Main Waregroup":
                begin
                    TempPhysInventoryDeviances_PTT.Level := TempPhysInventoryDeviances_PTT.Level::"Main Waregroup";
                    if MainWaregroup_LT.Get(PhysInventoryOrderLine_PT."BET FN Main Waregroup") then;
                    TempPhysInventoryDeviances_PTT.Description := PhysInventoryOrderLine_PT."BET FN Main Waregroup" +
                                                                    ' ' +
                                                                    MainWaregroup_LT.Description;
                end;
            StartingLevel_P::"Item Category":
                begin
                    TempPhysInventoryDeviances_PTT.Level := TempPhysInventoryDeviances_PTT.Level::"Item Category";
                    ItemCategory_LT.Get(PhysInventoryOrderLine_PT."Item Category Code");
                    TempPhysInventoryDeviances_PTT.Description := PhysInventoryOrderLine_PT."Item Category Code" +
                                                                    ' ' +
                                                                    ItemCategory_LT.Description;
                    TempPhysInventoryDeviances_PTT.SetRange("Item Category Filter", PhysInventoryOrderLine_PT."Item Category Code");
                end;
            StartingLevel_P::Item:
                begin
                    TempPhysInventoryDeviances_PTT.Level := TempPhysInventoryDeviances_PTT.Level::Item;
                    Item_LT.Get(PhysInventoryOrderLine_PT."Item No.");
                    TempPhysInventoryDeviances_PTT.Description := PhysInventoryOrderLine_PT."Item No." +
                                                                  ' ' +
                                                                  PhysInventoryOrderLine_PT.Description;
                    TempPhysInventoryDeviances_PTT.SetRange("Item No. Filter", PhysInventoryOrderLine_PT."Item No.");
                end;
            StartingLevel_P::"Item Colour":
                begin
                    TempPhysInventoryDeviances_PTT.Level := TempPhysInventoryDeviances_PTT.Level::"Item Colour";
                    Item_LT.Get(PhysInventoryOrderLine_PT."Item No.");
                    ColoursAssigned_LT.Get(PhysInventoryOrderLine_PT."Item No.", PhysInventoryOrderLine_PT."BET FN Colour");
                    TempPhysInventoryDeviances_PTT.Description := PhysInventoryOrderLine_PT."Item No." +
                                                                  ' ' +
                                                                  PhysInventoryOrderLine_PT.Description +
                                                                  ' ' +
                                                                  ColoursAssigned_LT."Colour Description";
                    TempPhysInventoryDeviances_PTT.SetRange("Colour Filter", PhysInventoryOrderLine_PT."BET FN Colour");
                end;
            else begin
                    TempPhysInventoryDeviances_PTT.Level := TempPhysInventoryDeviances_PTT.Level::"Item Variant";
                    Item_LT.Get(PhysInventoryOrderLine_PT."Item No.");
                    ColoursAssigned_LT.Get(PhysInventoryOrderLine_PT."Item No.", PhysInventoryOrderLine_PT."BET FN Colour");
                    TempPhysInventoryDeviances_PTT.Description := PhysInventoryOrderLine_PT."Item No." +
                                                                  ' ' +
                                                                  PhysInventoryOrderLine_PT.Description +
                                                                  ' ' +
                                                                  ColoursAssigned_LT."Colour Description" +
                                                                  ' ' +
                                                                  PhysInventoryOrderLine_PT."BET FN Size Run" +
                                                                  ' ' +
                                                                  PhysInventoryOrderLine_PT."BET FN Size";
                    CalcDeviance(TempPhysInventoryDeviances_PTT);
                    CalcDevianceAmounts(TempPhysInventoryDeviances_PTT);
                end
        end;

        TempPhysInventoryDeviances_PTT.Modify();
    end;

    local procedure CalcAllPostPhysInventoryOrderDeviance(PostPhysInvtOrderHeader_PT: Record "Pstd. Phys. Invt. Order Hdr"; var TempPhysInventoryDeviances_PTT: Record "BET FN Temporary Phys Invt Dev" temporary; StartingLevel_P: Option " ",Division,"Main Waregroup","Item Category",Item,"Item Colour"; Hierarchy_P: Boolean; var EntryNo_P: Integer)
    var
        PhysInventoryLedgerEntry_LT: Record "Phys. Inventory Ledger Entry";
        DialogMgt_LC: Codeunit "BET FN Dialog Mgt";
        xVendor_L: Code[20];
        xBrand_L: Code[10];
        xShop_L: Code[10];
        xAssortment_L: Code[10];
        xMainDivision_L: Code[10];
        xDivision_L: Code[10];
        xMainWaregroup_L: Code[10];
        xItemCategory_L: Code[10];
        xItemNo_L: Code[20];
        xItemColour_L: Code[35];
        LastVendorHeaderNo_L: Integer;
        LastBrandHeaderNo_L: Integer;
        LastShopHeaderNo_L: Integer;
        LastLocationHeader_L: Integer;
        LastAssortmentHeader_L: Integer;
        LastMainDivisionHeader_L: Integer;
        LastDivisionHeader_L: Integer;
        LastMainWaregroupHeader_L: Integer;
        LastItemCatHeader_L: Integer;
        LastItemNoHeader_L: Integer;
        LastItemColourHeader_L: Integer;
        CalculateLbl: Label 'Calculate:';
    begin
        // BEDAV USC 03.11.15 xItemColour_L Code 10=>Code35
        Clear(LastLocationHeader_L);
        Clear(LastAssortmentHeader_L);
        Clear(LastMainDivisionHeader_L);
        Clear(LastDivisionHeader_L);
        Clear(LastMainWaregroupHeader_L);
        Clear(LastItemCatHeader_L);
        Clear(LastItemNoHeader_L);
        Clear(LastItemColourHeader_L);
        Clear(LastVendorHeaderNo_L);
        Clear(LastBrandHeaderNo_L);
        Clear(LastShopHeaderNo_L);
        Clear(xVendor_L);
        Clear(xBrand_L);
        Clear(xShop_L);
        Clear(xAssortment_L);
        Clear(xMainDivision_L);
        Clear(xDivision_L);
        Clear(xMainWaregroup_L);
        Clear(xItemCategory_L);
        Clear(xItemNo_L);
        Clear(DialogMgt_LC);

        PhysInventoryLedgerEntry_LT.Reset();
        PhysInventoryLedgerEntry_LT.SetRange("Document No.", PostPhysInvtOrderHeader_PT."No.");

        if TempPhysInventoryDeviances_PTT.GetFilter("Item Category Filter") <> '' then
            PhysInventoryLedgerEntry_LT.SetFilter("BET FN Item Category Code", TempPhysInventoryDeviances_PTT.GetFilter("Item Category Filter"));
        if TempPhysInventoryDeviances_PTT.GetFilter("Item No. Filter") <> '' then
            PhysInventoryLedgerEntry_LT.SetFilter("Item No.", TempPhysInventoryDeviances_PTT.GetFilter("Item No. Filter"));
        if PhysInventoryLedgerEntry_LT.FindSet() then begin
            DialogMgt_LC.OpenDialog(PhysInventoryLedgerEntry_LT.Count(), CalculateLbl);
            CreatePostLine(PhysInventoryLedgerEntry_LT, TempPhysInventoryDeviances_PTT, EntryNo_P, 0, 0);
            LastLocationHeader_L := EntryNo_P;
            repeat

                if (xDivision_L <> PhysInventoryLedgerEntry_LT."BET FN Division") and
                    (StartingLevel_P <= StartingLevel_P::Division) and
                    Hierarchy_P then begin
                    CreatePostLine(PhysInventoryLedgerEntry_LT, TempPhysInventoryDeviances_PTT, EntryNo_P, LastMainDivisionHeader_L, 1);
                    LastDivisionHeader_L := EntryNo_P;
                end else
                    if (StartingLevel_P > StartingLevel_P::Division) then
                        LastDivisionHeader_L := LastLocationHeader_L;

                if (xMainWaregroup_L <> PhysInventoryLedgerEntry_LT."BET FN Main Waregroup") and
                    (StartingLevel_P <= StartingLevel_P::"Main Waregroup") and
                    Hierarchy_P then begin
                    CreatePostLine(PhysInventoryLedgerEntry_LT, TempPhysInventoryDeviances_PTT, EntryNo_P, LastDivisionHeader_L, 2);
                    LastMainWaregroupHeader_L := EntryNo_P;
                end else
                    if (StartingLevel_P > StartingLevel_P::"Main Waregroup") then
                        LastMainWaregroupHeader_L := LastDivisionHeader_L;

                if (xItemCategory_L <> PhysInventoryLedgerEntry_LT."BET FN Item Category Code") and
                    (StartingLevel_P <= StartingLevel_P::"Item Category") then begin
                    CreatePostLine(PhysInventoryLedgerEntry_LT, TempPhysInventoryDeviances_PTT, EntryNo_P, LastShopHeaderNo_L, 3);
                    LastItemCatHeader_L := EntryNo_P;
                end else
                    if (StartingLevel_P > StartingLevel_P::"Item Category") then
                        LastItemCatHeader_L := LastMainWaregroupHeader_L;

                if (xItemNo_L <> PhysInventoryLedgerEntry_LT."Item No.") then begin
                    CreatePostLine(PhysInventoryLedgerEntry_LT, TempPhysInventoryDeviances_PTT, EntryNo_P, LastItemCatHeader_L, 4);
                    LastItemNoHeader_L := EntryNo_P;
                end;

                if (xItemNo_L <> PhysInventoryLedgerEntry_LT."Item No.") or (xItemColour_L <> PhysInventoryLedgerEntry_LT."BET FN Colour") then begin
                    CreatePostLine(PhysInventoryLedgerEntry_LT, TempPhysInventoryDeviances_PTT, EntryNo_P, LastItemNoHeader_L, 5);
                    LastItemColourHeader_L := EntryNo_P;
                end;

                CreatePostLine(PhysInventoryLedgerEntry_LT, TempPhysInventoryDeviances_PTT, EntryNo_P, LastItemColourHeader_L, 6);

                xItemCategory_L := PhysInventoryLedgerEntry_LT."BET FN Item Category Code";
                xItemNo_L := PhysInventoryLedgerEntry_LT."Item No.";
                xItemColour_L := PhysInventoryLedgerEntry_LT."BET FN Colour";
                xMainWaregroup_L := PhysInventoryLedgerEntry_LT."BET FN Main Waregroup";
                xDivision_L := PhysInventoryLedgerEntry_LT."BET FN Division";
                DialogMgt_LC.UpdateDialog(0);
            until PhysInventoryLedgerEntry_LT.Next() = 0;
            DialogMgt_LC.CloseDialog();
        end;
    end;

    local procedure CreatePostLine(PhysInventoryLedgerEntry_PT: Record "Phys. Inventory Ledger Entry"; var TempPhysInventoryDeviances_PTT: Record "BET FN Temporary Phys Invt Dev" temporary; var EntryNo_P: Integer; ApplyToEntryNo_P: Integer; StartingLevel_P: Option " ",Division,"Main Waregroup","Item Category",Item,"Item Colour")
    var
        ColoursAssigned_LT: Record "BET FN Colours Assigned";
        Item_LT: Record Item;
        ItemCategory_LT: Record "Item Category";
        MainWaregroup_LT: Record "BET FN Main Waregroup";
        Division_LT: Record "BET FN Division";
        Location_LT: Record Location;
    begin
        TempPhysInventoryDeviances_PTT.InitNextRecord(TempPhysInventoryDeviances_PTT, EntryNo_P, ApplyToEntryNo_P);

        TempPhysInventoryDeviances_PTT."Location Code" := PhysInventoryLedgerEntry_PT."Location Code";
        TempPhysInventoryDeviances_PTT."Source Type" := TempPhysInventoryDeviances_PTT."Source Type"::"Post. Phys. Invt. Order";
        TempPhysInventoryDeviances_PTT."Source Doc. No" := PhysInventoryLedgerEntry_PT."Document No.";
        TempPhysInventoryDeviances_PTT.Level := TempPhysInventoryDeviances_PTT.Level::Document;

        TempPhysInventoryDeviances_PTT."Item Category Code" := PhysInventoryLedgerEntry_PT."BET FN Item Category Code";
        TempPhysInventoryDeviances_PTT."Item No." := PhysInventoryLedgerEntry_PT."Item No.";
        TempPhysInventoryDeviances_PTT.Colour := PhysInventoryLedgerEntry_PT."BET FN Colour";
        TempPhysInventoryDeviances_PTT."Variant Code" := PhysInventoryLedgerEntry_PT."Variant Code";
        TempPhysInventoryDeviances_PTT."Size Run Code" := PhysInventoryLedgerEntry_PT."BET FN Size Run";
        TempPhysInventoryDeviances_PTT."Size Run" := PhysInventoryLedgerEntry_PT."BET FN Size";

        Location_LT.Get(PhysInventoryLedgerEntry_PT."Location Code");
        TempPhysInventoryDeviances_PTT.Description := PhysInventoryLedgerEntry_PT."Location Code" +
                                                      ' ' +
                                                      Location_LT.Name;


        case StartingLevel_P of
            StartingLevel_P::" ":
                begin
                    TempPhysInventoryDeviances_PTT.Level := TempPhysInventoryDeviances_PTT.Level::Document;
                    Location_LT.Get(PhysInventoryLedgerEntry_PT."Location Code");
                    TempPhysInventoryDeviances_PTT.Description := PhysInventoryLedgerEntry_PT."Location Code" +
                                                                  ' ' +
                                                                  Location_LT.Name;
                end;
            StartingLevel_P::Division:
                begin
                    TempPhysInventoryDeviances_PTT.Level := TempPhysInventoryDeviances_PTT.Level::Division;
                    if Division_LT.Get(PhysInventoryLedgerEntry_PT."BET FN Division") then;
                    TempPhysInventoryDeviances_PTT.Description := PhysInventoryLedgerEntry_PT."BET FN Division" +
                                                                    ' ' +
                                                                    Division_LT.Description;
                end;
            StartingLevel_P::"Main Waregroup":
                begin
                    TempPhysInventoryDeviances_PTT.Level := TempPhysInventoryDeviances_PTT.Level::"Main Waregroup";
                    if MainWaregroup_LT.Get(PhysInventoryLedgerEntry_PT."BET FN Main Waregroup") then;
                    TempPhysInventoryDeviances_PTT.Description := PhysInventoryLedgerEntry_PT."BET FN Main Waregroup" +
                                                                    ' ' +
                                                                    MainWaregroup_LT.Description;
                end;
            StartingLevel_P::"Item Category":
                begin
                    TempPhysInventoryDeviances_PTT.Level := TempPhysInventoryDeviances_PTT.Level::"Item Category";
                    ItemCategory_LT.Get(PhysInventoryLedgerEntry_PT."BET FN Item Category Code");
                    TempPhysInventoryDeviances_PTT.Description := PhysInventoryLedgerEntry_PT."BET FN Item Category Code" +
                                                                    ' ' +
                                                                    ItemCategory_LT.Description;
                    TempPhysInventoryDeviances_PTT.SetRange("Item Category Filter", PhysInventoryLedgerEntry_PT."BET FN Item Category Code");
                end;
            StartingLevel_P::Item:
                begin
                    TempPhysInventoryDeviances_PTT.Level := TempPhysInventoryDeviances_PTT.Level::Item;
                    Item_LT.Get(PhysInventoryLedgerEntry_PT."Item No.");
                    TempPhysInventoryDeviances_PTT.Description := PhysInventoryLedgerEntry_PT."Item No." +
                                                                  ' ' +
                                                                  Item_LT.Description;
                    TempPhysInventoryDeviances_PTT.SetRange("Item No. Filter", PhysInventoryLedgerEntry_PT."Item No.");
                end;
            StartingLevel_P::"Item Colour":
                begin
                    TempPhysInventoryDeviances_PTT.Level := TempPhysInventoryDeviances_PTT.Level::"Item Colour";
                    Item_LT.Get(PhysInventoryLedgerEntry_PT."Item No.");
                    ColoursAssigned_LT.Get(PhysInventoryLedgerEntry_PT."Item No.", PhysInventoryLedgerEntry_PT."BET FN Colour");
                    TempPhysInventoryDeviances_PTT.Description := PhysInventoryLedgerEntry_PT."Item No." +
                                                                  ' ' +
                                                                  PhysInventoryLedgerEntry_PT.Description +
                                                                  ' ' +
                                                                  ColoursAssigned_LT."Colour Description";
                    TempPhysInventoryDeviances_PTT.SetRange("Colour Filter", PhysInventoryLedgerEntry_PT."BET FN Colour");
                end;
            else begin
                    TempPhysInventoryDeviances_PTT.Level := TempPhysInventoryDeviances_PTT.Level::"Item Variant";
                    Item_LT.Get(PhysInventoryLedgerEntry_PT."Item No.");
                    ColoursAssigned_LT.Get(PhysInventoryLedgerEntry_PT."Item No.", PhysInventoryLedgerEntry_PT."BET FN Colour");
                    TempPhysInventoryDeviances_PTT.Description := PhysInventoryLedgerEntry_PT."Item No." +
                                                                  ' ' +
                                                                  PhysInventoryLedgerEntry_PT.Description +
                                                                  ' ' +
                                                                  ColoursAssigned_LT."Colour Description" +
                                                                  ' ' +
                                                                  PhysInventoryLedgerEntry_PT."BET FN Size Run" +
                                                                  ' ' +
                                                                  PhysInventoryLedgerEntry_PT."BET FN Size";
                    CalcDeviance(TempPhysInventoryDeviances_PTT);
                    CalcDevianceAmounts(TempPhysInventoryDeviances_PTT);
                end
        end;

        TempPhysInventoryDeviances_PTT.Modify();
    end;

    local procedure CalcDeviance(var TempPhysInventoryDeviances_PTT: Record "BET FN Temporary Phys Invt Dev" temporary)
    var
        TempTempPhysInventoryDeviance_LTT: Record "BET FN Temporary Phys Invt Dev" temporary;
        PhysInventoryOrderLine_LT: Record "Phys. Invt. Order Line";
        PhysInventoryLedgerEntry_LT: Record "Phys. Inventory Ledger Entry";
        Difference_L: Decimal;
    begin
        if TempPhysInventoryDeviances_PTT."Source Type" = TempPhysInventoryDeviances_PTT."Source Type"::"Phys. Invt. Order" then begin
            PhysInventoryOrderLine_LT.Reset();
            PhysInventoryOrderLine_LT.SetRange("Document No.", TempPhysInventoryDeviances_PTT."Source Doc. No");
            if TempPhysInventoryDeviances_PTT.GetFilter("Item Category Filter") <> '' then
                PhysInventoryOrderLine_LT.SetFilter("Item Category Code", TempPhysInventoryDeviances_PTT.GetFilter("Item Category Filter"));
            if TempPhysInventoryDeviances_PTT.GetFilter("Item No. Filter") <> '' then
                PhysInventoryOrderLine_LT.SetFilter("Item No.", TempPhysInventoryDeviances_PTT.GetFilter("Item No. Filter"));
            if TempPhysInventoryDeviances_PTT."Variant Code" <> '' then
                PhysInventoryOrderLine_LT.SetRange("Variant Code", TempPhysInventoryDeviances_PTT."Variant Code");
            if TempPhysInventoryDeviances_PTT.GetFilter("Colour Filter") <> '' then
                PhysInventoryOrderLine_LT.SetFilter("BET FN Colour", TempPhysInventoryDeviances_PTT.GetFilter("Colour Filter"));
            if PhysInventoryOrderLine_LT.FindFirst() then begin
                PhysInventoryOrderLine_LT.CalcSums("Pos. Qty. (Base)");
                PhysInventoryOrderLine_LT.CalcSums("Neg. Qty. (Base)");
                PhysInventoryOrderLine_LT.CalcSums("Qty. Expected (Base)");
                PhysInventoryOrderLine_LT.CalcSums("Qty. Recorded (Base)");
                TempPhysInventoryDeviances_PTT."Qty. Expected (Base)" := PhysInventoryOrderLine_LT."Qty. Expected (Base)";
                TempPhysInventoryDeviances_PTT."Qty. Recorded (Base)" := PhysInventoryOrderLine_LT."Qty. Recorded (Base)";
                TempPhysInventoryDeviances_PTT."Pos. Qty. (Base)" := PhysInventoryOrderLine_LT."Pos. Qty. (Base)";
                TempPhysInventoryDeviances_PTT."Neg. Qty. (Base)" := PhysInventoryOrderLine_LT."Neg. Qty. (Base)";
                TempPhysInventoryDeviances_PTT.Deviance := TempPhysInventoryDeviances_PTT."Qty. Recorded (Base)" -
                                                                 TempPhysInventoryDeviances_PTT."Qty. Expected (Base)";
                TempPhysInventoryDeviances_PTT."Sales Quantity" := GetSalesQtyLastPhysInventory(TempPhysInventoryDeviances_PTT);
                TempPhysInventoryDeviances_PTT."Has Difference" := TempPhysInventoryDeviances_PTT.Deviance <> 0;
            end;
        end else
            if TempPhysInventoryDeviances_PTT."Source Type" = TempPhysInventoryDeviances_PTT."Source Type"::"Post. Phys. Invt. Order" then begin
                Clear(Difference_L);
                PhysInventoryLedgerEntry_LT.Reset();
                PhysInventoryLedgerEntry_LT.SetRange("Document No.", TempPhysInventoryDeviances_PTT."Source Doc. No");
                if TempPhysInventoryDeviances_PTT.GetFilter("Item Category Filter") <> '' then
                    PhysInventoryLedgerEntry_LT.SetFilter("BET FN Item Category Code", TempPhysInventoryDeviances_PTT.GetFilter("Item Category Filter"));
                if TempPhysInventoryDeviances_PTT.GetFilter("Item No. Filter") <> '' then
                    PhysInventoryLedgerEntry_LT.SetFilter("Item No.", TempPhysInventoryDeviances_PTT.GetFilter("Item No. Filter"));
                if TempPhysInventoryDeviances_PTT."Variant Code" <> '' then
                    PhysInventoryLedgerEntry_LT.SetRange("Variant Code", TempPhysInventoryDeviances_PTT."Variant Code");
                if TempPhysInventoryDeviances_PTT.Colour <> '' then
                    PhysInventoryLedgerEntry_LT.SetRange("BET FN Colour", TempPhysInventoryDeviances_PTT.Colour);
                if PhysInventoryLedgerEntry_LT.FindFirst() then begin
                    TempPhysInventoryDeviances_PTT."Qty. Expected (Base)" := PhysInventoryLedgerEntry_LT."Qty. (Calculated)";
                    TempPhysInventoryDeviances_PTT."Qty. Recorded (Base)" := PhysInventoryLedgerEntry_LT."Qty. (Phys. Inventory)";
                    Difference_L := TempPhysInventoryDeviances_PTT."Qty. Recorded (Base)" - TempPhysInventoryDeviances_PTT."Qty. Expected (Base)";
                    if Difference_L > 0 then
                        TempPhysInventoryDeviances_PTT."Pos. Qty. (Base)" := Difference_L
                    else
                        TempPhysInventoryDeviances_PTT."Neg. Qty. (Base)" := -Difference_L;
                    TempPhysInventoryDeviances_PTT.Deviance := TempPhysInventoryDeviances_PTT."Qty. Recorded (Base)" -
                                                                     TempPhysInventoryDeviances_PTT."Qty. Expected (Base)";
                    TempPhysInventoryDeviances_PTT."Sales Quantity" := GetSalesQtyLastPhysInventory(TempPhysInventoryDeviances_PTT);
                    TempPhysInventoryDeviances_PTT."Has Difference" := (TempPhysInventoryDeviances_PTT."Pos. Qty. (Base)" <> 0) or
                                                                        (TempPhysInventoryDeviances_PTT."Neg. Qty. (Base)" <> 0);
                end;
            end;

        TempTempPhysInventoryDeviance_LTT.Copy(TempPhysInventoryDeviances_PTT, true);
        while TempTempPhysInventoryDeviance_LTT."Applies to Entry No." <> 0 do begin
            TempTempPhysInventoryDeviance_LTT.Get(TempTempPhysInventoryDeviance_LTT."Applies to Entry No.");
            TempTempPhysInventoryDeviance_LTT."Qty. Expected (Base)" += TempPhysInventoryDeviances_PTT."Qty. Expected (Base)";
            TempTempPhysInventoryDeviance_LTT."Qty. Recorded (Base)" += TempPhysInventoryDeviances_PTT."Qty. Recorded (Base)";
            TempTempPhysInventoryDeviance_LTT."Pos. Qty. (Base)" += TempPhysInventoryDeviances_PTT."Pos. Qty. (Base)";
            TempTempPhysInventoryDeviance_LTT."Neg. Qty. (Base)" += TempPhysInventoryDeviances_PTT."Neg. Qty. (Base)";
            TempTempPhysInventoryDeviance_LTT."Sales Quantity" += TempPhysInventoryDeviances_PTT."Sales Quantity";
            TempTempPhysInventoryDeviance_LTT.Deviance += TempPhysInventoryDeviances_PTT.Deviance;
            if not TempTempPhysInventoryDeviance_LTT."Has Difference" then
                TempTempPhysInventoryDeviance_LTT."Has Difference" := TempPhysInventoryDeviances_PTT."Has Difference";
            TempTempPhysInventoryDeviance_LTT.Modify();
        end;
    end;

    local procedure CalcDevianceAmounts(var TempPhysInventoryDeviances_PTT: Record "BET FN Temporary Phys Invt Dev" temporary)
    var
        TempTempPhysInventoryDeviance_LTT: Record "BET FN Temporary Phys Invt Dev" temporary;
        PhysInventoryOrderLine_LT: Record "Phys. Invt. Order Line";
        PhysInventoryLedgerEntry_LT: Record "Phys. Inventory Ledger Entry";
        TempSalesLine_LTT: Record "Sales Line" temporary;
        ItemVariant_LT: Record "Item Variant";
        Location_LT: Record Location;
        SalesPriceCalcFunctions_LC: Codeunit "BET FN Sales Price Calc Funcs";
        ItemCostManagement_LC: Codeunit ItemCostManagement;
        xItemNo_L: Code[20];
        UnitCost_L: Decimal;
        Quantity_L: Decimal;
    begin
        Clear(xItemNo_L);
        Clear(ItemCostManagement_LC);

        Clear(ItemVariant_LT);
        Clear(Location_LT);
        Clear(UnitCost_L);
        Clear(Quantity_L);

        case true of
            TempPhysInventoryDeviances_PTT."Source Type" = TempPhysInventoryDeviances_PTT."Source Type"::"Phys. Invt. Order":
                begin
                    PhysInventoryOrderLine_LT.Reset();
                    PhysInventoryOrderLine_LT.SetRange("Document No.", TempPhysInventoryDeviances_PTT."Source Doc. No");
                    PhysInventoryOrderLine_LT.SetFilter("Item No.", TempPhysInventoryDeviances_PTT.GetFilter("Item No. Filter"));
                    PhysInventoryOrderLine_LT.SetRange("Variant Code", TempPhysInventoryDeviances_PTT."Variant Code");
                    if PhysInventoryOrderLine_LT.FindSet(false, false) then begin
                        ItemVariant_LT.Get(PhysInventoryOrderLine_LT."Item No.", PhysInventoryOrderLine_LT."Variant Code");
                        Location_LT.Get(PhysInventoryOrderLine_LT."Location Code");
                        Quantity_L := PhysInventoryOrderLine_LT."Qty. Recorded (Base)" - PhysInventoryOrderLine_LT."Qty. Expected (Base)";
                    end;
                end;
            TempPhysInventoryDeviances_PTT."Source Type" = TempPhysInventoryDeviances_PTT."Source Type"::"Post. Phys. Invt. Order":
                begin
                    PhysInventoryLedgerEntry_LT.Reset();
                    PhysInventoryLedgerEntry_LT.SetRange("Document No.", TempPhysInventoryDeviances_PTT."Source Doc. No");
                    PhysInventoryLedgerEntry_LT.SetFilter("Item No.", TempPhysInventoryDeviances_PTT.GetFilter("Item No. Filter"));
                    PhysInventoryLedgerEntry_LT.SetRange("Variant Code", TempPhysInventoryDeviances_PTT."Variant Code");
                    if PhysInventoryLedgerEntry_LT.FindSet() then begin
                        ItemVariant_LT.Get(PhysInventoryLedgerEntry_LT."Item No.", PhysInventoryLedgerEntry_LT."Variant Code");
                        Location_LT.Get(PhysInventoryLedgerEntry_LT."Location Code");
                        Quantity_L := PhysInventoryLedgerEntry_LT."Qty. (Phys. Inventory)" - PhysInventoryLedgerEntry_LT."Qty. (Calculated)";
                    end;
                end;
        end;

        // VK-Werte berechnen....
        SalesPriceCalcFunctions_LC.GetSalesPrice_FN(TempSalesLine_LTT, '',
                                              ItemVariant_LT."Item No.", ItemVariant_LT, '', '',
                                              Location_LT."BET FN Location Price Group", WorkDate());

        // VK-Werte zuweisen....
        TempPhysInventoryDeviances_PTT."Sales Amount" := Quantity_L * TempSalesLine_LTT."Unit Price";


        // EK-Werte berechnen....
        //TODO? KeyDataCalcMgt_LC.GetAverageUnitCostForPhysicalInvLine(ItemVariant_LT."Item No.",ItemVariant_LT.Code,Location_LT.Code,UnitCost_L);

        // EK-Werte zuweisen....
        TempPhysInventoryDeviances_PTT."Purchase Amount" := Quantity_L * UnitCost_L;


        /*
        Clear(xItemNo_L);
        Clear(ItemCostManagement_LC);
        IF TempPhysInventoryDeviances_PTT."Source Type" = TempPhysInventoryDeviances_PTT."Source Type"::"Phys. Invt. Order" then begin
          PhysInventoryOrderLine_LT.Reset();
          PhysInventoryOrderLine_LT.SetRange("Document No.",TempPhysInventoryDeviances_PTT."Source Doc. No");
          IF TempPhysInventoryDeviances_PTT.GetFilter("Item No. Filter") <> '' THEN
            PhysInventoryOrderLine_LT.SetFilter("Item No.",TempPhysInventoryDeviances_PTT.GetFilter("Item No. Filter"));
          IF TempPhysInventoryDeviances_PTT."Variant Code" <> '' THEN
            PhysInventoryOrderLine_LT.SetRange("Variant Code",TempPhysInventoryDeviances_PTT."Variant Code");
          IF PhysInventoryOrderLine_LT.FindSet() then begin
            Item_LT.Get(PhysInventoryOrderLine_LT."Item No.");
            FashionSetup_LT.GET;
            ItemVariant_LT.Get(PhysInventoryOrderLine_LT."Item No.",PhysInventoryOrderLine_LT."Variant Code");
            SalesPriceCalcMgt_LC.GetSalesPrice_FN(SalesLine_LTT,'',PhysInventoryOrderLine_LT."Item No.",ItemVariant_LT,'','',Location_LT."Price Group POS" {FashionSetup_LT."Retail Price Group"},WORKDATE);
        
            TempPhysInventoryDeviances_PTT."Sales Amount" := (PhysInventoryOrderLine_LT."Qty. Recorded (Base)" - PhysInventoryOrderLine_LT."Qty. Expected (Base)")
                                                              * SalesLine_LTT."Unit Price";
        
            IF ItemCostManagement_LC.CalculateAverageCost(Item_LT,UnitCost_L,UnitCost2_L) then begin
              TempPhysInventoryDeviances_PTT."Purchase Amount" := (PhysInventoryOrderLine_LT."Qty. Recorded (Base)" - PhysInventoryOrderLine_LT."Qty. Expected (Base)")
                                                                   * UnitCost_L;
            end else begin
              TempPhysInventoryDeviances_PTT."Purchase Amount" := (PhysInventoryOrderLine_LT."Qty. Recorded (Base)" - PhysInventoryOrderLine_LT."Qty. Expected (Base)")
                                                                   * Item_LT."Unit Cost";
            end;
          end;
        END ELSE IF TempPhysInventoryDeviances_PTT."Source Type" = TempPhysInventoryDeviances_PTT."Source Type"::"Post. Phys. Invt. Order" then begin
          PhysInventoryLedgerEntry_LT.Reset();
          PhysInventoryLedgerEntry_LT.SetRange("Document No.",TempPhysInventoryDeviances_PTT."Source Doc. No");
          IF TempPhysInventoryDeviances_PTT.GetFilter("Item No. Filter") <> '' THEN
            PhysInventoryLedgerEntry_LT.SetFilter("Item No.",TempPhysInventoryDeviances_PTT.GetFilter("Item No. Filter"));
          IF TempPhysInventoryDeviances_PTT."Variant Code" <> '' THEN
            PhysInventoryLedgerEntry_LT.SetRange("Variant Code",TempPhysInventoryDeviances_PTT."Variant Code");
          IF PhysInventoryLedgerEntry_LT.FindSet() then begin
            Item_LT.Get(PhysInventoryLedgerEntry_LT."Item No.");
            FashionSetup_LT.GET;
            ItemVariant_LT.Get(PhysInventoryLedgerEntry_LT."Item No.",PhysInventoryLedgerEntry_LT."Variant Code");
            SalesPriceCalcMgt_LC.GetSalesPrice_FN(SalesLine_LTT,'',PhysInventoryLedgerEntry_LT."Item No.",ItemVariant_LT,'','',FashionSetup_LT."Retail Price Group",PhysInventoryLedgerEntry_LT."Posting Date");
            TempPhysInventoryDeviances_PTT."Sales Amount" := (PhysInventoryLedgerEntry_LT."Qty. (Phys. Inventory)" - PhysInventoryLedgerEntry_LT."Qty. (Calculated)")
                                                              * SalesLine_LTT."Unit Price";
        
            IF ItemCostManagement_LC.CalculateAverageCost(Item_LT,UnitCost_L,UnitCost2_L) then begin
              TempPhysInventoryDeviances_PTT."Purchase Amount" := (PhysInventoryLedgerEntry_LT."Qty. (Phys. Inventory)" - PhysInventoryLedgerEntry_LT."Qty. (Calculated)")
                                                                   * UnitCost_L;
            end else begin
              TempPhysInventoryDeviances_PTT."Purchase Amount" := (PhysInventoryOrderLine_LT."Qty. Recorded (Base)" - PhysInventoryOrderLine_LT."Qty. Expected (Base)")
                                                                   * Item_LT."Unit Cost";
            end;
          end;
        end;
        */


        Clear(TempTempPhysInventoryDeviance_LTT);
        TempTempPhysInventoryDeviance_LTT.Copy(TempPhysInventoryDeviances_PTT, true);
        while TempTempPhysInventoryDeviance_LTT."Applies to Entry No." <> 0 do begin
            TempTempPhysInventoryDeviance_LTT.Get(TempTempPhysInventoryDeviance_LTT."Applies to Entry No.");
            TempTempPhysInventoryDeviance_LTT."Purchase Amount" += TempPhysInventoryDeviances_PTT."Purchase Amount";
            TempTempPhysInventoryDeviance_LTT."Sales Amount" += TempPhysInventoryDeviances_PTT."Sales Amount";
            TempTempPhysInventoryDeviance_LTT."Sales Amount Past" += TempPhysInventoryDeviances_PTT."Sales Amount Past";
            if TempTempPhysInventoryDeviance_LTT."Sales Amount Past" <> 0 then
                TempTempPhysInventoryDeviance_LTT."Deviation Sales Amount" := (TempTempPhysInventoryDeviance_LTT."Sales Amount" / TempTempPhysInventoryDeviance_LTT."Sales Amount Past") * 100;
            TempTempPhysInventoryDeviance_LTT.Modify();
        end;

    end;

    local procedure GetSalesQtyLastPhysInventory(var TempPhysInventoryDeviances_PTT: Record "BET FN Temporary Phys Invt Dev" temporary): Decimal
    // var
    //     FashionSetup_LT: Record "Fashion Setup";
    //     SalesQty_L: Decimal;
    //     StartingDate_L: Date;
    //     EndingDate_L: Date;
    begin
        //HM CZ 29.08.13
        /*
        GetLastPhysInventoryDate(TempPhysInventoryDeviances_PTT,StartingDate_L,EndingDate_L);
        SalesQty_L := KeyFigureMgt_LC.CalcQuantity(TempPhysInventoryDeviances_PTT."Item No.",
                                                   TempPhysInventoryDeviances_PTT."Variant Code",
                                                   TempPhysInventoryDeviances_PTT."Location Code",
                                                   1,
                                                   StartingDate_L,
                                                   EndingDate_L);
        exit(-SalesQty_L);
        */

    end;

    [Scope('OnPrem')]
    procedure GetLastPhysInventoryDate(var TempPhysInventoryDeviances_PTT: Record "BET FN Temporary Phys Invt Dev" temporary; var StartingDate_P: Date; var EndingDate_P: Date)
    var
        PostPhysInvtOrderHeader_LT: Record "Pstd. Phys. Invt. Order Hdr";
        PostPhysInvtOrderHeader1_LT: Record "Pstd. Phys. Invt. Order Hdr";
        PhysInventoryOrderHeader_LT: Record "Phys. Invt. Order Header";
    begin
        Clear(StartingDate_P);
        Clear(EndingDate_P);
        if TempPhysInventoryDeviances_PTT."Source Type" = TempPhysInventoryDeviances_PTT."Source Type"::"Phys. Invt. Order" then begin
            if not PhysInventoryOrderHeader_LT.Get(TempPhysInventoryDeviances_PTT."Source Doc. No") then
                Clear(PhysInventoryOrderHeader_LT);
            EndingDate_P := PhysInventoryOrderHeader_LT."Posting Date";
            PostPhysInvtOrderHeader_LT.Reset();
            PostPhysInvtOrderHeader_LT.SetCurrentKey("Location Code", "Posting Date");
            PostPhysInvtOrderHeader_LT.SetRange("Location Code", TempPhysInventoryDeviances_PTT."Location Code");
            PostPhysInvtOrderHeader_LT.SetFilter("Posting Date", '<%1', PhysInventoryOrderHeader_LT."Posting Date");
            if PostPhysInvtOrderHeader_LT.FindLast() then
                StartingDate_P := PostPhysInvtOrderHeader_LT."Posting Date";
        end else
            if TempPhysInventoryDeviances_PTT."Source Type" = TempPhysInventoryDeviances_PTT."Source Type"::"Post. Phys. Invt. Order" then begin
                PostPhysInvtOrderHeader_LT.Reset();
                if not PostPhysInvtOrderHeader1_LT.Get(TempPhysInventoryDeviances_PTT."Source Doc. No") then
                    Clear(PostPhysInvtOrderHeader1_LT);
                EndingDate_P := PostPhysInvtOrderHeader1_LT."Posting Date";
                PostPhysInvtOrderHeader_LT.SetCurrentKey("Location Code", "Posting Date");
                PostPhysInvtOrderHeader_LT.SetRange("Location Code", TempPhysInventoryDeviances_PTT."Location Code");
                PostPhysInvtOrderHeader_LT.SetFilter("Posting Date", '<%1', PostPhysInvtOrderHeader1_LT."Posting Date");
                if PostPhysInvtOrderHeader_LT.FindLast() then
                    StartingDate_P := PostPhysInvtOrderHeader_LT."Posting Date";
            end;
    end;

    [Scope('OnPrem')]
    procedure CalcFromTempInventoryDeviancePageFast(var TempPhysInventoryDeviances_PTT: Record "BET FN Temporary Phys Invt Dev" temporary; LocationFilter_P: Text; DateFilter_P: Text; SourceType_P: Option " ","Phys. Invt. Order","Post. Phys. Invt. Order"; StartingLevel_P: Integer; DocumentFilter_P: Text; var FilterTempPhysInventoryDeviances_PTT: Record "BET FN Temporary Phys Invt Dev" temporary)
    var
        PhysInventoryOrderHeader_LT: Record "Phys. Invt. Order Header";
        PostPhysInvtOrderHeader_LT: Record "Pstd. Phys. Invt. Order Hdr";
        EntryNo_L: Integer;
    begin
        // Fast ?
        TempPhysInventoryDeviances_PTT.Reset();
        TempPhysInventoryDeviances_PTT.DeleteAll();
        Clear(EntryNo_L);

        if (SourceType_P = SourceType_P::" ") or (SourceType_P = SourceType_P::"Phys. Invt. Order") then begin
            PhysInventoryOrderHeader_LT.Reset();
            if DateFilter_P <> '' then
                PhysInventoryOrderHeader_LT.SetFilter("Posting Date", DateFilter_P);
            if LocationFilter_P <> '' then
                PhysInventoryOrderHeader_LT.SetFilter("Location Code", LocationFilter_P);
            if DocumentFilter_P <> '' then
                PhysInventoryOrderHeader_LT.SetFilter("No.", DocumentFilter_P);
            if PhysInventoryOrderHeader_LT.FindSet() then begin
                repeat
                    TempPhysInventoryDeviances_PTT.CopyFilters(FilterTempPhysInventoryDeviances_PTT);
                    CalcAllPhysInventoryOrderDevianceFast(PhysInventoryOrderHeader_LT, TempPhysInventoryDeviances_PTT, StartingLevel_P, EntryNo_L);
                until PhysInventoryOrderHeader_LT.Next() = 0;
            end;
        end;

        if (SourceType_P = SourceType_P::" ") or (SourceType_P = SourceType_P::"Post. Phys. Invt. Order") then begin
            PostPhysInvtOrderHeader_LT.Reset();
            if DateFilter_P <> '' then
                PostPhysInvtOrderHeader_LT.SetFilter("Posting Date", DateFilter_P);
            if LocationFilter_P <> '' then
                PostPhysInvtOrderHeader_LT.SetFilter("Location Code", LocationFilter_P);
            if DocumentFilter_P <> '' then
                PostPhysInvtOrderHeader_LT.SetRange("No.", DocumentFilter_P);
            if PostPhysInvtOrderHeader_LT.FindSet() then begin
                repeat
                    TempPhysInventoryDeviances_PTT.CopyFilters(FilterTempPhysInventoryDeviances_PTT);
                    CalcAllPostPhysInventoryOrderDevianceFast(PostPhysInvtOrderHeader_LT, TempPhysInventoryDeviances_PTT, StartingLevel_P, EntryNo_L);
                until PostPhysInvtOrderHeader_LT.Next() = 0;
            end;
        end;

        TempPhysInventoryDeviances_PTT.Reset();
    end;

    [Scope('OnPrem')]
    procedure CalcAllPhysInventoryOrderDevianceFast(PhysInventoryOrderHeader_PT: Record "Phys. Invt. Order Header"; var TempPhysInventoryDeviances_PTT: Record "BET FN Temporary Phys Invt Dev" temporary; StartingLevel_P: Option " ",Division,"Main Waregroup","Item Category",Item,"Item Colour"; var EntryNo_P: Integer)
    var
        SavePhysInvDeviance_LT: Record "BET FN Temporary Phys Invt Dev";
        PhysInvDevianceLoop_LQ: Query "BET FN Phys Invt Deviance Loop";
        xDivision_L: Code[10];
        xMainWaregroup_L: Code[10];
        xItemCategory_L: Code[10];
        xItemNo_L: Code[20];
        xItemColour_L: Code[35];
        Once_L: Boolean;
        SumEntryNo_L: array[6] of Integer;
        i: Integer;
        LastDiaUpdateTime_L: DateTime;
        Dia_L: Dialog;
        Donut_L: Option "-","\","|","/";
        CalculateDeviancesLbl: Label 'Calculate Deviances #1#', Comment = '%1';
        QueryDataLbl: Label 'Query Data';
        FormatTxt: Label '_/_';
    begin
        // BEDAV USC 03.11.15 xItemColour_L Code 10=>Code35

        // Fast ?

        xDivision_L := FormatTxt;
        xMainWaregroup_L := FormatTxt;
        xItemCategory_L := FormatTxt;
        xItemNo_L := FormatTxt;

        PhysInvDevianceLoop_LQ.SetRange(DocumentNo_Filter, PhysInventoryOrderHeader_PT."No.");

        if TempPhysInventoryDeviances_PTT.GetFilter("Item Category Filter") <> '' then
            PhysInvDevianceLoop_LQ.SetFilter(ItemCategoryCode, TempPhysInventoryDeviances_PTT.GetFilter("Item Category Filter"));
        if TempPhysInventoryDeviances_PTT.GetFilter("Item No. Filter") <> '' then
            PhysInvDevianceLoop_LQ.SetFilter(ItemNo, TempPhysInventoryDeviances_PTT.GetFilter("Item No. Filter"));

        if TempPhysInventoryDeviances_PTT.GetFilter("Item No.2 Filter") <> '' then
            PhysInvDevianceLoop_LQ.SetFilter(ItemNo2_Filter, TempPhysInventoryDeviances_PTT.GetFilter("Item No.2 Filter"));

        LastDiaUpdateTime_L := CurrentDateTime();
        Dia_L.Open(CalculateDeviancesLbl);
        Dia_L.Update(1, QueryDataLbl);
        if PhysInvDevianceLoop_LQ.Open() then begin
            Once_L := true;

            Clear(SumEntryNo_L);

            while PhysInvDevianceLoop_LQ.Read() do begin

                // Lagerort
                if Once_L then begin
                    CreateLineFast(PhysInvDevianceLoop_LQ, TempPhysInventoryDeviances_PTT, EntryNo_P, 0, 0);
                    SumEntryNo_L[1] := EntryNo_P;
                    Once_L := not Once_L;
                end;

                // Abteilung
                if (xDivision_L <> PhysInvDevianceLoop_LQ.DivisionCode) and
                   (StartingLevel_P <= StartingLevel_P::Division) then begin
                    CreateLineFast(PhysInvDevianceLoop_LQ, TempPhysInventoryDeviances_PTT, EntryNo_P, SumEntryNo_L[1], 1);
                    SumEntryNo_L[2] := EntryNo_P;
                end else
                    if (StartingLevel_P > StartingLevel_P::Division) then
                        SumEntryNo_L[2] := SumEntryNo_L[1];

                // Hauptwarengruppe
                if (xMainWaregroup_L <> PhysInvDevianceLoop_LQ.MainWaregroupCode) and
                   (StartingLevel_P <= StartingLevel_P::"Main Waregroup") then begin
                    CreateLineFast(PhysInvDevianceLoop_LQ, TempPhysInventoryDeviances_PTT, EntryNo_P, SumEntryNo_L[2], 2);
                    SumEntryNo_L[3] := EntryNo_P;
                end else
                    if (StartingLevel_P > StartingLevel_P::"Main Waregroup") then
                        SumEntryNo_L[3] := SumEntryNo_L[2];

                // Artikelkategorie
                if (xItemCategory_L <> PhysInvDevianceLoop_LQ.ItemCategoryCode) and
                   (StartingLevel_P <= StartingLevel_P::"Item Category") then begin
                    CreateLineFast(PhysInvDevianceLoop_LQ, TempPhysInventoryDeviances_PTT, EntryNo_P, SumEntryNo_L[3], 3);
                    SumEntryNo_L[4] := EntryNo_P;
                end else
                    if (StartingLevel_P > StartingLevel_P::"Item Category") then
                        SumEntryNo_L[4] := SumEntryNo_L[3];

                // Artikel
                if (xItemNo_L <> PhysInvDevianceLoop_LQ.ItemNo) then begin
                    CreateLineFast(PhysInvDevianceLoop_LQ, TempPhysInventoryDeviances_PTT, EntryNo_P, SumEntryNo_L[4], 4);
                    SumEntryNo_L[5] := EntryNo_P;
                end;

                // Artikelfarbe
                if (xItemNo_L <> PhysInvDevianceLoop_LQ.ItemNo) or (xItemColour_L <> PhysInvDevianceLoop_LQ.Colour) then begin
                    CreateLineFast(PhysInvDevianceLoop_LQ, TempPhysInventoryDeviances_PTT, EntryNo_P, SumEntryNo_L[5], 5);
                    SumEntryNo_L[6] := EntryNo_P;
                end;

                // Artikelvariante
                CreateLineFast(PhysInvDevianceLoop_LQ, TempPhysInventoryDeviances_PTT, EntryNo_P, SumEntryNo_L[6], 6);

                // Zwischensummen aufdatieren
                SavePhysInvDeviance_LT := TempPhysInventoryDeviances_PTT;
                for i := 1 to 6 do begin
                    if (i = 1) or (i >= (StartingLevel_P + 1)) then begin
                        TempPhysInventoryDeviances_PTT.Get(SumEntryNo_L[i]);
                        TempPhysInventoryDeviances_PTT."Purchase Amount" += SavePhysInvDeviance_LT."Purchase Amount";
                        TempPhysInventoryDeviances_PTT."Sales Amount" += SavePhysInvDeviance_LT."Sales Amount";
                        TempPhysInventoryDeviances_PTT."Sales Amount Past" += SavePhysInvDeviance_LT."Sales Amount Past";
                        if TempPhysInventoryDeviances_PTT."Sales Amount Past" <> 0 then
                            TempPhysInventoryDeviances_PTT."Deviation Sales Amount" :=
                              (TempPhysInventoryDeviances_PTT."Sales Amount" /
                               TempPhysInventoryDeviances_PTT."Sales Amount Past") * 100;

                        TempPhysInventoryDeviances_PTT."Qty. Expected (Base)" += SavePhysInvDeviance_LT."Qty. Expected (Base)";
                        TempPhysInventoryDeviances_PTT."Qty. Recorded (Base)" += SavePhysInvDeviance_LT."Qty. Recorded (Base)";
                        TempPhysInventoryDeviances_PTT."Pos. Qty. (Base)" += SavePhysInvDeviance_LT."Pos. Qty. (Base)";
                        TempPhysInventoryDeviances_PTT."Neg. Qty. (Base)" += SavePhysInvDeviance_LT."Neg. Qty. (Base)";
                        TempPhysInventoryDeviances_PTT."Sales Quantity" += SavePhysInvDeviance_LT."Sales Quantity";
                        TempPhysInventoryDeviances_PTT.Deviance += SavePhysInvDeviance_LT.Deviance;
                        if not TempPhysInventoryDeviances_PTT."Has Difference" then
                            TempPhysInventoryDeviances_PTT."Has Difference" := SavePhysInvDeviance_LT."Has Difference";

                        TempPhysInventoryDeviances_PTT.Modify();
                    end;
                end;

                xItemCategory_L := PhysInvDevianceLoop_LQ.ItemCategoryCode;
                xItemNo_L := PhysInvDevianceLoop_LQ.ItemNo;
                xItemColour_L := PhysInvDevianceLoop_LQ.Colour;
                xMainWaregroup_L := PhysInvDevianceLoop_LQ.MainWaregroupCode;
                xDivision_L := PhysInvDevianceLoop_LQ.DivisionCode;

                if (CurrentDateTime() - LastDiaUpdateTime_L) > 150 then begin
                    if Donut_L < 3 then
                        Donut_L := Donut_L + 1
                    else
                        Donut_L := 0;
                    Dia_L.Update(1, Donut_L);
                    LastDiaUpdateTime_L := CurrentDateTime();
                end;

            end;
        end;
        Dia_L.Close();
    end;

    [Scope('OnPrem')]
    procedure CalcAllPostPhysInventoryOrderDevianceFast(PostPhysInvtOrderHeader_PT: Record "Pstd. Phys. Invt. Order Hdr"; var TempPhysInventoryDeviances_PTT: Record "BET FN Temporary Phys Invt Dev" temporary; StartingLevel_P: Option " ",Division,"Main Waregroup","Item Category",Item,"Item Colour"; var EntryNo_P: Integer)
    var
        SavePhysInvDeviance_LT: Record "BET FN Temporary Phys Invt Dev";
        PhysInvDevianceLoop_LQ: Query "BET FN Phys Post Invt Dev Loop";
        xDivision_L: Code[10];
        xMainWaregroup_L: Code[10];
        xItemCategory_L: Code[10];
        xItemNo_L: Code[20];
        xItemColour_L: Code[35];
        Once_L: Boolean;
        SumEntryNo_L: array[6] of Integer;
        i: Integer;
        LastDiaUpdateTime_L: DateTime;
        Dia_L: Dialog;
        Donut_L: Option "-","\","|","/";
        CalculateDeviancesLbl: Label 'Calculate Deviances #1#', Comment = '%1';
        QueryDataLbl: Label 'Query Data';
    begin
        // BEDAV USC 03.11.15 xItemColour_L Code 10=>Code35

        // Fast ?

        PhysInvDevianceLoop_LQ.SetRange(DocumentNo, PostPhysInvtOrderHeader_PT."No.");

        if TempPhysInventoryDeviances_PTT.GetFilter("Item Category Filter") <> '' then
            PhysInvDevianceLoop_LQ.SetFilter(ItemCategoryCode, TempPhysInventoryDeviances_PTT.GetFilter("Item Category Filter"));
        if TempPhysInventoryDeviances_PTT.GetFilter("Item No. Filter") <> '' then
            PhysInvDevianceLoop_LQ.SetFilter(ItemNo, TempPhysInventoryDeviances_PTT.GetFilter("Item No. Filter"));

        LastDiaUpdateTime_L := CurrentDateTime();
        Dia_L.Open(CalculateDeviancesLbl);
        Dia_L.Update(1, QueryDataLbl);
        if PhysInvDevianceLoop_LQ.Open() then begin
            Once_L := true;

            Clear(SumEntryNo_L);

            while PhysInvDevianceLoop_LQ.Read() do begin

                // Lagerort
                if Once_L then begin
                    CreatePostLineFast(PhysInvDevianceLoop_LQ, TempPhysInventoryDeviances_PTT, EntryNo_P, 0, 0);
                    SumEntryNo_L[1] := EntryNo_P;
                    Once_L := not Once_L;
                end;

                if (xDivision_L <> PhysInvDevianceLoop_LQ.DivisionCode) and
                    (StartingLevel_P <= StartingLevel_P::Division) then begin
                    CreatePostLineFast(PhysInvDevianceLoop_LQ, TempPhysInventoryDeviances_PTT, EntryNo_P, SumEntryNo_L[1], 1);
                    SumEntryNo_L[2] := EntryNo_P;
                end else
                    if (StartingLevel_P > StartingLevel_P::Division) then
                        SumEntryNo_L[2] := SumEntryNo_L[1];

                if (xMainWaregroup_L <> PhysInvDevianceLoop_LQ.MainWaregroupCode) and
                    (StartingLevel_P <= StartingLevel_P::"Main Waregroup") then begin
                    CreatePostLineFast(PhysInvDevianceLoop_LQ, TempPhysInventoryDeviances_PTT, EntryNo_P, SumEntryNo_L[2], 2);
                    SumEntryNo_L[3] := EntryNo_P;
                end else
                    if (StartingLevel_P > StartingLevel_P::"Main Waregroup") then
                        SumEntryNo_L[3] := SumEntryNo_L[2];

                if (xItemCategory_L <> PhysInvDevianceLoop_LQ.ItemCategoryCode) and
                    (StartingLevel_P <= StartingLevel_P::"Item Category") then begin
                    CreatePostLineFast(PhysInvDevianceLoop_LQ, TempPhysInventoryDeviances_PTT, EntryNo_P, SumEntryNo_L[3], 3);
                    SumEntryNo_L[4] := EntryNo_P;
                end else
                    if (StartingLevel_P > StartingLevel_P::"Item Category") then
                        SumEntryNo_L[4] := SumEntryNo_L[3];

                if (xItemNo_L <> PhysInvDevianceLoop_LQ.ItemNo) then begin
                    CreatePostLineFast(PhysInvDevianceLoop_LQ, TempPhysInventoryDeviances_PTT, EntryNo_P, SumEntryNo_L[4], 4);
                    SumEntryNo_L[5] := EntryNo_P;
                end;

                if (xItemNo_L <> PhysInvDevianceLoop_LQ.ItemNo) or (xItemColour_L <> PhysInvDevianceLoop_LQ.Colour) then begin
                    CreatePostLineFast(PhysInvDevianceLoop_LQ, TempPhysInventoryDeviances_PTT, EntryNo_P, SumEntryNo_L[5], 5);
                    SumEntryNo_L[6] := EntryNo_P;
                end;

                CreatePostLineFast(PhysInvDevianceLoop_LQ, TempPhysInventoryDeviances_PTT, EntryNo_P, SumEntryNo_L[6], 6);

                // Zwischensummen aufdatieren
                SavePhysInvDeviance_LT := TempPhysInventoryDeviances_PTT;
                for i := 1 to 6 do begin
                    if (i = 1) or (i >= (StartingLevel_P + 1)) then begin
                        TempPhysInventoryDeviances_PTT.Get(SumEntryNo_L[i]);
                        TempPhysInventoryDeviances_PTT."Purchase Amount" += SavePhysInvDeviance_LT."Purchase Amount";
                        TempPhysInventoryDeviances_PTT."Sales Amount" += SavePhysInvDeviance_LT."Sales Amount";
                        TempPhysInventoryDeviances_PTT."Sales Amount Past" += SavePhysInvDeviance_LT."Sales Amount Past";
                        if TempPhysInventoryDeviances_PTT."Sales Amount Past" <> 0 then
                            TempPhysInventoryDeviances_PTT."Deviation Sales Amount" :=
                              (TempPhysInventoryDeviances_PTT."Sales Amount" /
                               TempPhysInventoryDeviances_PTT."Sales Amount Past") * 100;

                        TempPhysInventoryDeviances_PTT."Qty. Expected (Base)" += SavePhysInvDeviance_LT."Qty. Expected (Base)";
                        TempPhysInventoryDeviances_PTT."Qty. Recorded (Base)" += SavePhysInvDeviance_LT."Qty. Recorded (Base)";
                        TempPhysInventoryDeviances_PTT."Pos. Qty. (Base)" += SavePhysInvDeviance_LT."Pos. Qty. (Base)";
                        TempPhysInventoryDeviances_PTT."Neg. Qty. (Base)" += SavePhysInvDeviance_LT."Neg. Qty. (Base)";
                        TempPhysInventoryDeviances_PTT."Sales Quantity" += SavePhysInvDeviance_LT."Sales Quantity";
                        TempPhysInventoryDeviances_PTT.Deviance += SavePhysInvDeviance_LT.Deviance;
                        if not TempPhysInventoryDeviances_PTT."Has Difference" then
                            TempPhysInventoryDeviances_PTT."Has Difference" := SavePhysInvDeviance_LT."Has Difference";

                        TempPhysInventoryDeviances_PTT.Modify();
                    end;
                end;

                xItemCategory_L := PhysInvDevianceLoop_LQ.ItemCategoryCode;
                xItemNo_L := PhysInvDevianceLoop_LQ.ItemNo;
                xItemColour_L := PhysInvDevianceLoop_LQ.Colour;
                xMainWaregroup_L := PhysInvDevianceLoop_LQ.MainWaregroupCode;
                xDivision_L := PhysInvDevianceLoop_LQ.DivisionCode;

                if (CurrentDateTime() - LastDiaUpdateTime_L) > 150 then begin
                    if Donut_L < 3 then
                        Donut_L := Donut_L + 1
                    else
                        Donut_L := 0;
                    Dia_L.Update(1, Donut_L);
                    LastDiaUpdateTime_L := CurrentDateTime();
                end;

            end;
        end;
        Dia_L.Close();
    end;

    [Scope('OnPrem')]
    procedure CreateLineFast(var PhysInvDevianceLoop_PQ: Query "BET FN Phys Invt Deviance Loop"; var TempPhysInventoryDeviances_PTT: Record "BET FN Temporary Phys Invt Dev" temporary; var EntryNo_P: Integer; ApplyToEntryNo_P: Integer; StartingLevel_P: Option " ",Division,"Main Waregroup","Item Category",Item,"Item Colour")
    begin
        // Fast ?
        TempPhysInventoryDeviances_PTT.InitNextRecord(TempPhysInventoryDeviances_PTT, EntryNo_P, ApplyToEntryNo_P);
        TempPhysInventoryDeviances_PTT."Source Type" := TempPhysInventoryDeviances_PTT."Source Type"::"Phys. Invt. Order";
        TempPhysInventoryDeviances_PTT."Location Code" := PhysInvDevianceLoop_PQ.LocationCode;
        TempPhysInventoryDeviances_PTT."Source Doc. No" := PhysInvDevianceLoop_PQ.DocumentNo;
        TempPhysInventoryDeviances_PTT."Item Category Code" := PhysInvDevianceLoop_PQ.ItemCategoryCode;
        TempPhysInventoryDeviances_PTT."Item No." := PhysInvDevianceLoop_PQ.ItemNo;
        TempPhysInventoryDeviances_PTT.Colour := PhysInvDevianceLoop_PQ.Colour;
        TempPhysInventoryDeviances_PTT."Variant Code" := PhysInvDevianceLoop_PQ.VariantCode;
        TempPhysInventoryDeviances_PTT."Size Run Code" := PhysInvDevianceLoop_PQ.SizeRun;
        TempPhysInventoryDeviances_PTT."Size Run" := PhysInvDevianceLoop_PQ.Size;

        case StartingLevel_P of
            StartingLevel_P::" ":
                begin
                    TempPhysInventoryDeviances_PTT.Level := TempPhysInventoryDeviances_PTT.Level::Document;
                    TempPhysInventoryDeviances_PTT.Description :=
                      PhysInvDevianceLoop_PQ.LocationCode + ' ' +
                      PhysInvDevianceLoop_PQ.LocationName;
                end;
            StartingLevel_P::Division:
                begin
                    TempPhysInventoryDeviances_PTT.Level := TempPhysInventoryDeviances_PTT.Level::Division;
                    TempPhysInventoryDeviances_PTT.Description :=
                      PhysInvDevianceLoop_PQ.DivisionCode + ' ' +
                      PhysInvDevianceLoop_PQ.DivisionDescription;
                end;
            StartingLevel_P::"Main Waregroup":
                begin
                    TempPhysInventoryDeviances_PTT.Level := TempPhysInventoryDeviances_PTT.Level::"Main Waregroup";
                    TempPhysInventoryDeviances_PTT.Description :=
                      PhysInvDevianceLoop_PQ.MainWaregroupCode + ' ' +
                      PhysInvDevianceLoop_PQ.MainWGDescription;
                end;
            StartingLevel_P::"Item Category":
                begin
                    TempPhysInventoryDeviances_PTT.Level := TempPhysInventoryDeviances_PTT.Level::"Item Category";
                    TempPhysInventoryDeviances_PTT.Description :=
                      PhysInvDevianceLoop_PQ.ItemCategoryCode + ' ' +
                      PhysInvDevianceLoop_PQ.ItemCatDescription;
                    TempPhysInventoryDeviances_PTT.SetRange("Item Category Filter", PhysInvDevianceLoop_PQ.ItemCategoryCode);
                end;
            StartingLevel_P::Item:
                begin
                    TempPhysInventoryDeviances_PTT.Level := TempPhysInventoryDeviances_PTT.Level::Item;
                    TempPhysInventoryDeviances_PTT.Description :=
                      PhysInvDevianceLoop_PQ.No2 + ' ' +
                      PhysInvDevianceLoop_PQ.Description;
                    TempPhysInventoryDeviances_PTT.SetRange("Item No. Filter", PhysInvDevianceLoop_PQ.ItemNo);
                end;
            StartingLevel_P::"Item Colour":
                begin
                    TempPhysInventoryDeviances_PTT.Level := TempPhysInventoryDeviances_PTT.Level::"Item Colour";
                    TempPhysInventoryDeviances_PTT.Description :=
                      PhysInvDevianceLoop_PQ.No2 + ' ' +
                      PhysInvDevianceLoop_PQ.Colour + ' - ' +
                      PhysInvDevianceLoop_PQ.Description;
                    TempPhysInventoryDeviances_PTT.SetRange("Colour Filter", PhysInvDevianceLoop_PQ.Colour);
                end;
            else begin
                    TempPhysInventoryDeviances_PTT.Level := TempPhysInventoryDeviances_PTT.Level::"Item Variant";
                    TempPhysInventoryDeviances_PTT.Description :=
                      PhysInvDevianceLoop_PQ.No2 + ' ' +
                      PhysInvDevianceLoop_PQ.Colour + ' - ' +
                      PhysInvDevianceLoop_PQ.SizeRun + ' ' +
                      PhysInvDevianceLoop_PQ.Size + ' - ' +
                      PhysInvDevianceLoop_PQ.Description;

                    CalcDevianceFast(PhysInvDevianceLoop_PQ, TempPhysInventoryDeviances_PTT);
                    CalcDevianceAmountsFast(PhysInvDevianceLoop_PQ, TempPhysInventoryDeviances_PTT);
                end
        end;

        TempPhysInventoryDeviances_PTT.Modify();
    end;

    [Scope('OnPrem')]
    procedure CreatePostLineFast(var PhysInvDevianceLoop_PQ: Query "BET FN Phys Post Invt Dev Loop"; var TempPhysInventoryDeviances_PTT: Record "BET FN Temporary Phys Invt Dev" temporary; var EntryNo_P: Integer; ApplyToEntryNo_P: Integer; StartingLevel_P: Option " ",Division,"Main Waregroup","Item Category",Item,"Item Colour")
    begin
        TempPhysInventoryDeviances_PTT.InitNextRecord(TempPhysInventoryDeviances_PTT, EntryNo_P, ApplyToEntryNo_P);

        TempPhysInventoryDeviances_PTT."Location Code" := PhysInvDevianceLoop_PQ.LocationCode;
        TempPhysInventoryDeviances_PTT."Source Type" := TempPhysInventoryDeviances_PTT."Source Type"::"Post. Phys. Invt. Order";
        TempPhysInventoryDeviances_PTT."Source Doc. No" := PhysInvDevianceLoop_PQ.DocumentNo;
        TempPhysInventoryDeviances_PTT.Level := TempPhysInventoryDeviances_PTT.Level::Document;
        TempPhysInventoryDeviances_PTT."Item Category Code" := PhysInvDevianceLoop_PQ.ItemCategoryCode;
        TempPhysInventoryDeviances_PTT."Item No." := PhysInvDevianceLoop_PQ.ItemNo;
        TempPhysInventoryDeviances_PTT.Colour := PhysInvDevianceLoop_PQ.Colour;
        TempPhysInventoryDeviances_PTT."Variant Code" := PhysInvDevianceLoop_PQ.VariantCode;
        TempPhysInventoryDeviances_PTT."Size Run Code" := PhysInvDevianceLoop_PQ.SizeRun;
        TempPhysInventoryDeviances_PTT."Size Run" := PhysInvDevianceLoop_PQ.Size;
        TempPhysInventoryDeviances_PTT.Description := PhysInvDevianceLoop_PQ.LocationCode + ' ' +
                                                               PhysInvDevianceLoop_PQ.LocationName;

        case StartingLevel_P of
            StartingLevel_P::" ":
                begin
                    TempPhysInventoryDeviances_PTT.Level := TempPhysInventoryDeviances_PTT.Level::Document;
                    TempPhysInventoryDeviances_PTT.Description :=
                      PhysInvDevianceLoop_PQ.LocationCode + ' ' +
                      PhysInvDevianceLoop_PQ.LocationName;
                end;
            StartingLevel_P::Division:
                begin
                    TempPhysInventoryDeviances_PTT.Level := TempPhysInventoryDeviances_PTT.Level::Division;
                    TempPhysInventoryDeviances_PTT.Description :=
                      PhysInvDevianceLoop_PQ.DivisionCode + ' ' +
                      PhysInvDevianceLoop_PQ.DivisionDescription;
                end;
            StartingLevel_P::"Main Waregroup":
                begin
                    TempPhysInventoryDeviances_PTT.Level := TempPhysInventoryDeviances_PTT.Level::"Main Waregroup";
                    TempPhysInventoryDeviances_PTT.Description :=
                      PhysInvDevianceLoop_PQ.MainWaregroupCode + ' ' +
                      PhysInvDevianceLoop_PQ.MainWGDescription;
                end;
            StartingLevel_P::"Item Category":
                begin
                    TempPhysInventoryDeviances_PTT.Level := TempPhysInventoryDeviances_PTT.Level::"Item Category";
                    TempPhysInventoryDeviances_PTT.Description :=
                      PhysInvDevianceLoop_PQ.ItemCategoryCode + ' ' +
                      PhysInvDevianceLoop_PQ.ItemCatDescription;
                    TempPhysInventoryDeviances_PTT.SetRange("Item Category Filter", PhysInvDevianceLoop_PQ.ItemCategoryCode);
                end;
            StartingLevel_P::Item:
                begin
                    TempPhysInventoryDeviances_PTT.Level := TempPhysInventoryDeviances_PTT.Level::Item;
                    TempPhysInventoryDeviances_PTT.Description :=
                      PhysInvDevianceLoop_PQ.ItemNo + ' ' +
                      PhysInvDevianceLoop_PQ.Description;
                    TempPhysInventoryDeviances_PTT.SetRange("Item No. Filter", PhysInvDevianceLoop_PQ.ItemNo);
                end;
            StartingLevel_P::"Item Colour":
                begin
                    TempPhysInventoryDeviances_PTT.Level := TempPhysInventoryDeviances_PTT.Level::"Item Colour";
                    TempPhysInventoryDeviances_PTT.Description :=
                      PhysInvDevianceLoop_PQ.ItemNo + ' ' +
                      PhysInvDevianceLoop_PQ.Description + ' ' +
                      PhysInvDevianceLoop_PQ.ColourDescription;
                    TempPhysInventoryDeviances_PTT.SetRange("Colour Filter", PhysInvDevianceLoop_PQ.Colour);
                end;
            else begin
                    TempPhysInventoryDeviances_PTT.Level := TempPhysInventoryDeviances_PTT.Level::"Item Variant";
                    TempPhysInventoryDeviances_PTT.Description :=
                      PhysInvDevianceLoop_PQ.ItemNo + ' ' +
                      PhysInvDevianceLoop_PQ.Description + ' ' +
                      PhysInvDevianceLoop_PQ.ColourDescription + ' ' +
                      PhysInvDevianceLoop_PQ.SizeRun + ' ' +
                      PhysInvDevianceLoop_PQ.Size;
                    CalcDeviancePostFast(PhysInvDevianceLoop_PQ, TempPhysInventoryDeviances_PTT);
                    CalcDevianceAmountsPostFast(PhysInvDevianceLoop_PQ, TempPhysInventoryDeviances_PTT);
                end
        end;

        TempPhysInventoryDeviances_PTT.Modify();
    end;

    [Scope('OnPrem')]
    procedure CalcDevianceFast(var PhysInvDevianceLoop_PQ: Query "BET FN Phys Invt Deviance Loop"; var TempPhysInventoryDeviances_PTT: Record "BET FN Temporary Phys Invt Dev" temporary)
    begin
        // Fast ?
        TempPhysInventoryDeviances_PTT."Qty. Expected (Base)" := PhysInvDevianceLoop_PQ.QtyExpectedBase_Sum;
        TempPhysInventoryDeviances_PTT."Qty. Recorded (Base)" := PhysInvDevianceLoop_PQ.QtyRecordedBase_Sum;
        TempPhysInventoryDeviances_PTT."Pos. Qty. (Base)" := PhysInvDevianceLoop_PQ.PosQtyBase_Sum;
        TempPhysInventoryDeviances_PTT."Neg. Qty. (Base)" := PhysInvDevianceLoop_PQ.NegQtyBase_Sum;

        TempPhysInventoryDeviances_PTT.Deviance := TempPhysInventoryDeviances_PTT."Qty. Recorded (Base)" -
                                                   TempPhysInventoryDeviances_PTT."Qty. Expected (Base)";

        TempPhysInventoryDeviances_PTT."Sales Quantity" := GetSalesQtyLastPhysInventory(TempPhysInventoryDeviances_PTT);
        TempPhysInventoryDeviances_PTT."Has Difference" := TempPhysInventoryDeviances_PTT.Deviance <> 0;
    end;

    [Scope('OnPrem')]
    procedure CalcDeviancePostFast(var PhysInvDevianceLoop_PQ: Query "BET FN Phys Post Invt Dev Loop"; var TempPhysInventoryDeviances_PTT: Record "BET FN Temporary Phys Invt Dev" temporary)
    var
        Difference_L: Decimal;
    begin
        // Fast ?
        TempPhysInventoryDeviances_PTT."Qty. Expected (Base)" := PhysInvDevianceLoop_PQ.QtyExpectedBase_Sum;
        TempPhysInventoryDeviances_PTT."Qty. Recorded (Base)" := PhysInvDevianceLoop_PQ.QtyRecordedBase_Sum;

        Difference_L := TempPhysInventoryDeviances_PTT."Qty. Recorded (Base)" - TempPhysInventoryDeviances_PTT."Qty. Expected (Base)";

        if Difference_L > 0 then
            TempPhysInventoryDeviances_PTT."Pos. Qty. (Base)" := Difference_L
        else
            TempPhysInventoryDeviances_PTT."Neg. Qty. (Base)" := -Difference_L;

        TempPhysInventoryDeviances_PTT.Deviance := TempPhysInventoryDeviances_PTT."Qty. Recorded (Base)" -
                                                   TempPhysInventoryDeviances_PTT."Qty. Expected (Base)";

        TempPhysInventoryDeviances_PTT."Sales Quantity" := GetSalesQtyLastPhysInventory(TempPhysInventoryDeviances_PTT);
        TempPhysInventoryDeviances_PTT."Has Difference" := (TempPhysInventoryDeviances_PTT."Pos. Qty. (Base)" <> 0) or
                                                           (TempPhysInventoryDeviances_PTT."Neg. Qty. (Base)" <> 0);
    end;

    [Scope('OnPrem')]
    procedure CalcDevianceAmountsFast(var PhysInvDevianceLoop_PQ: Query "BET FN Phys Invt Deviance Loop"; var TempPhysInventoryDeviances_PTT: Record "BET FN Temporary Phys Invt Dev" temporary)
    var
        Quantity_L: Decimal;
    begin
        // Fast ?
        Quantity_L := PhysInvDevianceLoop_PQ.QtyRecordedBase_Sum - PhysInvDevianceLoop_PQ.QtyExpectedBase_Sum;
        TempPhysInventoryDeviances_PTT."Sales Amount" := Quantity_L * PhysInvDevianceLoop_PQ.GrossSalesPriceLCY;
        TempPhysInventoryDeviances_PTT."Purchase Amount" := Quantity_L * PhysInvDevianceLoop_PQ.UnitCost;
    end;

    [Scope('OnPrem')]
    procedure CalcDevianceAmountsPostFast(var PhysInvDevianceLoop_PQ: Query "BET FN Phys Post Invt Dev Loop"; var TempPhysInventoryDeviances_PTT: Record "BET FN Temporary Phys Invt Dev" temporary)
    var
        Quantity_L: Decimal;
    begin
        // Fast ?
        Quantity_L := PhysInvDevianceLoop_PQ.QtyRecordedBase_Sum - PhysInvDevianceLoop_PQ.QtyExpectedBase_Sum;
        TempPhysInventoryDeviances_PTT."Sales Amount" := Quantity_L * PhysInvDevianceLoop_PQ.GrossSalesPriceLCY;
        TempPhysInventoryDeviances_PTT."Purchase Amount" := Quantity_L * PhysInvDevianceLoop_PQ.UnitCost;
    end;
}

