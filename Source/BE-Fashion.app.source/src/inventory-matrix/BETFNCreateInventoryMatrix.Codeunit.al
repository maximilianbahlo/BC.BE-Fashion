/// <summary>
/// [inventory-matrix]
/// Modules: 
/// </summary>
codeunit 5079330 "BET FN Create Inventory Matrix"
{
    // Fashion NOS Sollmengen auf geänderten Primärschlüssel geändert, keine Kommentare eingefügt, da sonst nicht lesbar -->entsprechende Fkt. vergleichen
    // 
    // BEDAV   FN  BSF 09.07.2015 - mandantenübergreifende Berechnung der Bestände
    // BEDAV   USC 03.11.15 Anpassung an neues Farbdatenmodell
    // BEDAV   SF  22.02.16 StartCreateMatrix erw. um Parmater Warenausgang  (ShowWhsShipment_P), new fkt. CreateWhsShipLine
    // beterna USC 14.02.18 bei Zuweisungen zu Inventorymatrix.Text COPYSTR eingefügt, um Länge von 50 nicht zu überschreiten
    // beterna ROP 12.06.18 #1141 Anp. CreateInventoryLine, StartCreateMatrix, CreateSizeLine, FieldKeepInStockQtyIsEditable, WriteKeepInStockQty,GetSizes,CreateSalesLine,CreatePurchaseLine,CreateSalesOrderLine,CreatePurchaseOrderLine,CreateWhsShipLine,
    // beterna ROP 12.06.18 Anp.WriteKeepInStockQty


    trigger OnRun()
    begin
    end;

    var
        ItemsWithInventoryOnly_G: Boolean;
        CurrSizeLineNo_G: Integer;
        BETFNTypeofSortingGlobal: Enum "BET FN Type of Sorting";

    /// <summary>
    /// #region [store-manager]
    /// </summary>
    /// <param name="BETFNTypeofSorting"></param>
    procedure SetStoremanagerLocationSorting(BETFNTypeofSorting: Enum "BET FN Type of Sorting")
    begin
        BETFNTypeofSortingGlobal := BETFNTypeofSorting;
    end;

    procedure StartCreateMatrix(var InventoryMatrixFilter_PT: Record "BET FN Inventory Matrix"; var InventoryMatrix_PT: Record "BET FN Inventory Matrix"; ShowInventory_P: Boolean; ShowSale_P: Boolean; ShowPurchase_P: Boolean; ShowSalesOrder_P: Boolean; ShowPurchaseOrder_P: Boolean; ShowKeepInStockQty_P: Boolean; ShowWhsShipment_P: Boolean)
    var
        Item_LT: Record Item;
        ColourAssigned_LT: Record "BET FN Colours Assigned";
        SizeRunsAssigned_LT: Record "BET FN Size Runs Assigned";
        Location_LT: Record Location;
        NextLineNo_P: Integer;
        Sizes_L: array[40] of Code[10];
        Window_L: Dialog;
        Index_L: Integer;
        Count_L: Integer;
        FirstItem_L: Boolean;
        DateBuffer_L: Date;
        ChooseValuesLbl: Label 'Choose values to show.';
        CreateInventoryMatrixLbl: Label 'Create Inventory Matrix               \';
        ItemsLbl: Label 'Items:';
    begin
        //FN ROP 12.06.18...Sizes_L[20] --> Sizes_L[40]
        Location_LT.Reset();
        if BETFNTypeofSortingGlobal = BETFNTypeofSortingGlobal::"Storemanager Sequence" then
            Location_LT.SetCurrentKey("BET FN Store Manager Sequence");
        Location_LT.SetFilter(Code, InventoryMatrixFilter_PT.GetFilter("Location Filter"));

        if (not ShowInventory_P) and (not ShowSale_P) and (not ShowPurchase_P) and (not ShowSalesOrder_P) and (not ShowPurchaseOrder_P)
           and (not ShowKeepInStockQty_P)
        then
            Error(ChooseValuesLbl);

        InventoryMatrix_PT.DeleteAll();

        FirstItem_L := true;
        Item_LT.Reset();
        Item_LT.SetFilter("No.", InventoryMatrixFilter_PT.GetFilter("Item No. Filter"));
        Item_LT.SetFilter("No. 2", InventoryMatrixFilter_PT.GetFilter("Item No. 2 Filter"));
        Item_LT.SetFilter("BET FN Division", InventoryMatrixFilter_PT.GetFilter("Division Filter"));
        Item_LT.SetFilter("BET FN Main Waregroup", InventoryMatrixFilter_PT.GetFilter("Main Waregroup Filter"));
        Item_LT.SetFilter("Item Category Code", InventoryMatrixFilter_PT.GetFilter("Item Category Filter"));
        Item_LT.SetFilter("BET FN Brand", InventoryMatrixFilter_PT.GetFilter("Brand Filter"));
        Item_LT.SetFilter("Vendor No.", InventoryMatrixFilter_PT.GetFilter("Vendor Filter"));
        Item_LT.SetFilter("BET FN Season", InventoryMatrixFilter_PT.GetFilter("Season Filter"));

        if Item_LT.Find('-') then begin
            Window_L.Open(CreateInventoryMatrixLbl +
                          ItemsLbl + ' @1@@@@@@@@@@@@@@@@@@@@@@@@@@@@\');

            Count_L := Item_LT.Count();

            repeat
                Index_L := Index_L + 1;
                Window_L.Update(1, Round(Index_L / Count_L * 10000, 1));

                if CheckIfItemHasInventory(InventoryMatrixFilter_PT, Item_LT."No.", '', '', '') then
                    if Item_LT."BET FN Identification Nos Type" = Item_LT."BET FN Identification Nos Type"::Default then
                        CreateMatrixForStandardItem(Item_LT,
                                                    NextLineNo_P,
                                                    InventoryMatrixFilter_PT,
                                                    InventoryMatrix_PT,
                                                    ShowInventory_P,
                                                    ShowSale_P,
                                                    ShowPurchase_P,
                                                    ShowSalesOrder_P,
                                                    ShowPurchaseOrder_P,
                                                    ShowKeepInStockQty_P)
                    else begin
                        SizeRunsAssigned_LT.Reset();
                        SizeRunsAssigned_LT.SetFilter("Size Run", InventoryMatrixFilter_PT.GetFilter("Size Run Filter"));
                        SizeRunsAssigned_LT.SetRange("Item No.", Item_LT."No.");
                        if SizeRunsAssigned_LT.Find('-') then begin
                            FirstItem_L := false;
                            repeat
                                if CheckIfItemHasInventory(InventoryMatrixFilter_PT, Item_LT."No.", '',
                                                           SizeRunsAssigned_LT."Size Run", '')
                                then begin
                                    ColourAssigned_LT.Reset();
                                    ColourAssigned_LT.SetRange("Item No.", Item_LT."No.");
                                    ColourAssigned_LT.SetFilter("Colour Code", InventoryMatrixFilter_PT.GetFilter("Colour Filter"));
                                    if ColourAssigned_LT.Find('-') then begin
                                        Clear(Sizes_L);
                                        CreateSizeLine(Item_LT, SizeRunsAssigned_LT, InventoryMatrix_PT, NextLineNo_P, Sizes_L);
                                        CurrSizeLineNo_G := InventoryMatrix_PT."Line No.";  // BEDAV USC USC 28.03.14
                                        repeat
                                            if CheckIfItemHasInventory(InventoryMatrixFilter_PT, Item_LT."No.",
                                                                       ColourAssigned_LT."Colour Code",
                                                                       SizeRunsAssigned_LT."Size Run", '')
                                            then begin
                                                Location_LT.FindSet();
                                                // Zahlen für Gesamtunternehmen (lagerortunabhängig)...
                                                if (InventoryMatrixFilter_PT.GetFilter("Location Filter") = '') and
                                                   CheckIfItemHasInventory(InventoryMatrixFilter_PT, Item_LT."No.",
                                                                           ColourAssigned_LT."Colour Code",
                                                                           SizeRunsAssigned_LT."Size Run",
                                                                           '')
                                                then begin
                                                    if ShowPurchase_P then
                                                        CreatePurchaseLine(Item_LT."No.", ColourAssigned_LT."Colour Code", SizeRunsAssigned_LT."Size Run",
                                                                           '', InventoryMatrix_PT,
                                                                           InventoryMatrixFilter_PT.GetFilter("Date Filter Purchase"), NextLineNo_P, Sizes_L);

                                                    if ShowSale_P then
                                                        CreateSalesLine(Item_LT."No.", ColourAssigned_LT."Colour Code", SizeRunsAssigned_LT."Size Run",
                                                                        '', InventoryMatrix_PT,
                                                                        InventoryMatrixFilter_PT.GetFilter("Date Filter Sales"), NextLineNo_P, Sizes_L);

                                                    if ShowInventory_P then begin
                                                        Clear(DateBuffer_L);
                                                        if InventoryMatrixFilter_PT.GetFilter("Date Filter Inventory") <> '' then
                                                            DateBuffer_L := InventoryMatrixFilter_PT.GetRangeMax("Date Filter Inventory");
                                                        CreateInventoryLine(Item_LT."No.", ColourAssigned_LT."Colour Code", SizeRunsAssigned_LT."Size Run",
                                                                            '', InventoryMatrix_PT,
                                                                            DateBuffer_L, NextLineNo_P, Sizes_L, '', InventoryMatrixFilter_PT);
                                                    end;

                                                    if ShowPurchaseOrder_P then
                                                        CreatePurchaseOrderLine(Item_LT."No.", ColourAssigned_LT."Colour Code", SizeRunsAssigned_LT."Size Run",
                                                                                '', InventoryMatrix_PT,
                                                                                InventoryMatrixFilter_PT.GetFilter("Date Filter Purchase Order"),
                                                                                NextLineNo_P, Sizes_L);

                                                    if ShowSalesOrder_P then
                                                        CreateSalesOrderLine(Item_LT."No.", ColourAssigned_LT."Colour Code", SizeRunsAssigned_LT."Size Run",
                                                                             '', InventoryMatrix_PT,
                                                                             InventoryMatrixFilter_PT.GetFilter("Date Filter Sales Order"), NextLineNo_P, Sizes_L);

                                                    //BEDAV SF 22.02.16...
                                                    if ShowWhsShipment_P then
                                                        CreateWhsShipLine(Item_LT."No.", ColourAssigned_LT."Colour Code", SizeRunsAssigned_LT."Size Run",
                                                                          '', InventoryMatrix_PT,
                                                                          InventoryMatrixFilter_PT.GetFilter("Date Filter Whs. Shipment"), NextLineNo_P, Sizes_L);
                                                    //...BEDAV SF 22.02.16

                                                    CreateEmptyLine(Item_LT."No.", SizeRunsAssigned_LT."Size Run", InventoryMatrix_PT, NextLineNo_P);
                                                end;
                                                //...Zahlen für Gesamtunternehmen
                                                repeat
                                                    // Transitlager sollen nur angezeigt werden, wenn es eine "Transfer Route" gibt.
                                                    // D.h. inaktive Transitlager werden übersprungen
                                                    if CheckLocation(Location_LT) then
                                                        if CheckIfItemHasInventory(InventoryMatrixFilter_PT, Item_LT."No.",
                                                                                   ColourAssigned_LT."Colour Code",
                                                                                   SizeRunsAssigned_LT."Size Run",
                                                                                   Location_LT.Code)
                                                        then begin
                                                            if ShowPurchase_P then
                                                                CreatePurchaseLine(Item_LT."No.", ColourAssigned_LT."Colour Code", SizeRunsAssigned_LT."Size Run",
                                                                                   Location_LT.Code, InventoryMatrix_PT,
                                                                                   InventoryMatrixFilter_PT.GetFilter("Date Filter Purchase"), NextLineNo_P, Sizes_L);

                                                            if ShowSale_P then
                                                                CreateSalesLine(Item_LT."No.", ColourAssigned_LT."Colour Code", SizeRunsAssigned_LT."Size Run",
                                                                                Location_LT.Code, InventoryMatrix_PT,
                                                                                InventoryMatrixFilter_PT.GetFilter("Date Filter Sales"), NextLineNo_P, Sizes_L);

                                                            if ShowInventory_P then begin
                                                                Clear(DateBuffer_L);
                                                                if InventoryMatrixFilter_PT.GetFilter("Date Filter Inventory") <> '' then
                                                                    DateBuffer_L := InventoryMatrixFilter_PT.GetRangeMax("Date Filter Inventory");

                                                                CreateInventoryLine(Item_LT."No.", ColourAssigned_LT."Colour Code", SizeRunsAssigned_LT."Size Run",
                                                                                    Location_LT.Code, InventoryMatrix_PT,
                                                                                    // BEDAV FN BSF 09.07.2015 ...
                                                                                    //statt:
                                                                                    //DateBuffer_L,NextLineNo_P,Sizes_L,'');
                                                                                    DateBuffer_L, NextLineNo_P, Sizes_L, Location_LT."BET FN Attached To Company", InventoryMatrixFilter_PT);
                                                                // ... BEDAV FN BSF 09.07.2015
                                                            end;

                                                            if ShowKeepInStockQty_P then
                                                                CreateKeepInStockQtyLine(Item_LT."No.", ColourAssigned_LT."Colour Code", SizeRunsAssigned_LT."Size Run",
                                                                                         Location_LT.Code, InventoryMatrix_PT, InventoryMatrixFilter_PT,
                                                                                         NextLineNo_P, Sizes_L);

                                                            if ShowPurchaseOrder_P then
                                                                CreatePurchaseOrderLine(Item_LT."No.", ColourAssigned_LT."Colour Code", SizeRunsAssigned_LT."Size Run",
                                                                                      Location_LT.Code, InventoryMatrix_PT,
                                                                                      InventoryMatrixFilter_PT.GetFilter("Date Filter Purchase Order"),
                                                                                      NextLineNo_P, Sizes_L);

                                                            if ShowSalesOrder_P then
                                                                CreateSalesOrderLine(Item_LT."No.", ColourAssigned_LT."Colour Code", SizeRunsAssigned_LT."Size Run",
                                                                                     Location_LT.Code, InventoryMatrix_PT,
                                                                                   InventoryMatrixFilter_PT.GetFilter("Date Filter Sales Order"), NextLineNo_P, Sizes_L);

                                                            //BEDAV SF 22.02.16...
                                                            if ShowWhsShipment_P then
                                                                CreateWhsShipLine(Item_LT."No.", ColourAssigned_LT."Colour Code", SizeRunsAssigned_LT."Size Run",
                                                                                  Location_LT.Code, InventoryMatrix_PT,
                                                                                  InventoryMatrixFilter_PT.GetFilter("Date Filter Whs. Shipment"), NextLineNo_P, Sizes_L); //BEDAV bf SF 16.02.16 "Date Filter Sales"
                                                                                                                                                                           //...BEDAV SF 22.02.16
                                                        end;
                                                until Location_LT.Next() = 0;
                                                CreateEmptyLine(Item_LT."No.", SizeRunsAssigned_LT."Size Run", InventoryMatrix_PT, NextLineNo_P); //HB AxS 05.03.14
                                            end;
                                        until ColourAssigned_LT.Next() = 0;
                                    end;
                                end;
                            until SizeRunsAssigned_LT.Next() = 0;
                        end;
                    end;
            until Item_LT.Next() = 0;
            Window_L.Close();
        end;
    end;

    procedure CreateSizeLine(Item_PT: Record Item; SizeRunsAssigned_PT: Record "BET FN Size Runs Assigned"; var InventoryMatrix_PT: Record "BET FN Inventory Matrix"; var NextLineNo_P: Integer; var Sizes_P: array[40] of Code[10])
    var
        SizesAssigned_LT: Record "BET FN Sizes Assigned";
        ItemVariant_LT: Record "Item Variant";
        RecRef_L: RecordRef;
        FieldRef_L: FieldRef;
        Count_L: Integer;
        SizeRunLbl: Label 'Size Run';
        VariantsLbl: Label 'Variant(s)';
    begin
        //FN ROP 12.06.18...Sizes_P[20]--> Sizes_P[40]

        NextLineNo_P := NextLineNo_P + 10000;
        InventoryMatrix_PT.Init();
        InventoryMatrix_PT."Line No." := NextLineNo_P;
        InventoryMatrix_PT.Insert();
        InventoryMatrix_PT."Item No." := Item_PT."No.";
        InventoryMatrix_PT."Line Type" := InventoryMatrix_PT."Line Type"::Size;
        if Item_PT."BET FN Identification Nos Type" = Item_PT."BET FN Identification Nos Type"::Default then begin
            InventoryMatrix_PT."Size Run" := '';
            InventoryMatrix_PT.Text := VariantsLbl;

            RecRef_L.GetTable(InventoryMatrix_PT);

            ItemVariant_LT.Reset();
            ItemVariant_LT.SetCurrentKey("Item No.");
            ItemVariant_LT.SetRange("Item No.", Item_PT."No.");
            if ItemVariant_LT.Find('-') then
                repeat
                    Count_L := Count_L + 1;
                    //FN ROP 12.06.18...
                    FieldRef_L := RecRef_L.Field(InventoryMatrix_PT.FieldNo("Field 1") - 1 + Count_L);
                    //statt:FieldRef_L := RecRef_L.Field(29 + Count_L);
                    // ...FN ROP 12.06.18

                    FieldRef_L.Value(ItemVariant_LT.Code);
                    Sizes_P[Count_L] := ItemVariant_LT.Code;
                until ItemVariant_LT.Next() = 0;
            RecRef_L.Modify();
        end else begin
            InventoryMatrix_PT."Size Run" := SizeRunsAssigned_PT."Size Run";
            InventoryMatrix_PT.Text := SizeRunLbl + ' ' + SizeRunsAssigned_PT."Size Run";
            InventoryMatrix_PT."Item Description" := Item_PT.Description;
            InventoryMatrix_PT.Modify();

            SizesAssigned_LT.Reset();
            SizesAssigned_LT.SetCurrentKey("Size Run", Sequence);
            SizesAssigned_LT.SetRange("Size Run", SizeRunsAssigned_PT."Size Run");
            if SizesAssigned_LT.Find('-') then begin
                RecRef_L.GetTable(InventoryMatrix_PT);
                repeat
                    Count_L := Count_L + 1;
                    //FN ROP 12.06.18...
                    FieldRef_L := RecRef_L.Field(InventoryMatrix_PT.FieldNo("Field 1") - 1 + Count_L);
                    //statt:FieldRef_L := RecRef_L.Field(29 + Count_L);
                    // ...FN ROP 12.06.18

                    FieldRef_L.Value(SizesAssigned_LT.Size);
                    Sizes_P[Count_L] := SizesAssigned_LT.Size;
                //FN ROP 12.06.18...
                until (SizesAssigned_LT.Next() = 0) or (Count_L = 40);
                //statt:until (SizesAssigned_LT.Next() = 0) OR (Count_L = 20);
                // ...FN ROP 12.06.18
                RecRef_L.Modify();
            end;
        end;
    end;

    procedure CreateInventoryLine(ItemNo_P: Code[20]; Colour_P: Code[35]; SizeRun_P: Code[10]; LocationCode_P: Code[10]; var InventoryMatrix_PT: Record "BET FN Inventory Matrix"; Datefilter_P: Date; var NextLineNo_P: Integer; Sizes_P: array[40] of Code[10]; Company_P: Text[30]; var InventoryMatrixFilter_PT: Record "BET FN Inventory Matrix")
    var
        Item_LT: Record Item;
        ColoursAssigned_LT: Record "BET FN Colours Assigned";
        ItemVariant_LT: Record "Item Variant";
        Location_LT: Record Location;
        Company_LT: Record Company;
        ValueEntry_LT: Record "Value Entry";
        RecRef_L: RecordRef;
        FieldRef_L: FieldRef;
        i_L: Integer;
        QtyBuffer_L: Decimal;
        CheckCompanyInLocationFilter_L: Boolean;
        OldFieldValue_L: Decimal;
    begin
        // BEDAV USC 03.11.15 Colour_P Code 10=>Code35
        // FN ROP 12.06.18 Sizes_P[20] --> Sizes_P[40]

        // BEDAV FN BSF 09.07.2015 ...
        NextLineNo_P := NextLineNo_P + 10000;
        InventoryMatrix_PT.Reset();
        InventoryMatrix_PT.Init();
        InventoryMatrix_PT."Line No." := NextLineNo_P;
        InventoryMatrix_PT.Insert();

        InventoryMatrix_PT."Item No." := ItemNo_P;
        InventoryMatrix_PT.Colour := Colour_P;

        Item_LT.Get(InventoryMatrix_PT."Item No.");
        InventoryMatrix_PT."Item No. 2" := Item_LT."No. 2";

        if ColoursAssigned_LT.Get(InventoryMatrix_PT."Item No.", InventoryMatrix_PT.Colour) then
            InventoryMatrix_PT."Colour Description" := ColoursAssigned_LT."Colour Description";

        InventoryMatrix_PT."Line Type" := InventoryMatrix_PT."Line Type"::Inventory;
        InventoryMatrix_PT."Size Run" := SizeRun_P;
        InventoryMatrix_PT."Location Code" := LocationCode_P;
        if Location_LT.Get(LocationCode_P) then
            InventoryMatrix_PT."Location Name" := Location_LT.Name;
        InventoryMatrix_PT."Item Description" := Item_LT.Description;
        InventoryMatrix_PT.Text := CopyStr(InventoryMatrix_PT.Colour + '  ' + InventoryMatrix_PT."Colour Description", 1, 50);  // beterna USC 14.02.18 COPYSTR eingefügt
        InventoryMatrix_PT."Size Line No." := CurrSizeLineNo_G;
        InventoryMatrix_PT.Modify();

        RecRef_L.GetTable(InventoryMatrix_PT);

        // set Company Filter by Location
        CheckCompanyInLocationFilter_L := false;
        if Company_P = '' then begin
            if LocationCode_P = '' then begin
                if InventoryMatrixFilter_PT.GetFilter("Location Filter") <> '' then begin
                    Location_LT.Reset();
                    Location_LT.SetCurrentKey("BET FN Attached To Company");
                    Location_LT.SetFilter(Code, InventoryMatrixFilter_PT.GetFilter("Location Filter"));
                    Location_LT.SetRange("BET FN Attached To Company", '');
                    // if one location is not attached - all companies must be checked
                    CheckCompanyInLocationFilter_L := Location_LT.IsEmpty();
                end;
                // else all Companies
            end else
                if Location_LT."BET FN Attached To Company" <> '' then
                    Company_LT.SetFilter(Name, Location_LT."BET FN Attached To Company");
            // else all Companies
        end else
            Company_LT.SetRange(Name, Company_P);

        // calculate Values per Company
        if Company_LT.FindSet() then
            repeat
                if CalculateThisCompany(Company_LT.Name,
                                        InventoryMatrixFilter_PT,
                                        CheckCompanyInLocationFilter_L) then begin
                    ValueEntry_LT.Reset();
                    if ValueEntry_LT.ChangeCompany(Company_LT.Name) then begin
                        ValueEntry_LT.SetCurrentKey("Item No.", "Variant Code", "BET FN Colour", "BET FN Size Run", "BET FN Size", "Item Ledger Entry Type", "Location Code");
                        ValueEntry_LT.SetRange("Item No.", ItemNo_P);

                        if LocationCode_P = '' then           // wg. Zahlen für Gesamtunternehmen
                            ValueEntry_LT.SetFilter("Location Code", InventoryMatrixFilter_PT.GetFilter("Location Filter"))
                        else
                            ValueEntry_LT.SetRange("Location Code", LocationCode_P);

                        ValueEntry_LT.SetFilter("BET FN Colour", Colour_P);
                        ValueEntry_LT.SetFilter("BET FN Size Run", SizeRun_P);

                        if Datefilter_P <> 0D then
                            ValueEntry_LT.SetFilter("Posting Date", '..%1', Datefilter_P);

                        for i_L := 1 to ArrayLen(Sizes_P) do
                            if Sizes_P[i_L] <> '' then begin
                                if Item_LT."BET FN Identification Nos Type" = Item_LT."BET FN Identification Nos Type"::Default then
                                    ValueEntry_LT.SetRange("Variant Code", Sizes_P[i_L])
                                else
                                    ValueEntry_LT.SetRange("BET FN Size", Sizes_P[i_L]);
                                if not ValueEntry_LT.IsEmpty() then begin
                                    ValueEntry_LT.CalcSums("Item Ledger Entry Quantity");

                                    FieldRef_L := RecRef_L.Field(InventoryMatrix_PT.FieldNo("Field 1") + i_L - 1);
                                    if ValueEntry_LT."Item Ledger Entry Quantity" <> 0 then begin
                                        if Format(FieldRef_L.Value()) = '' then
                                            OldFieldValue_L := 0
                                        else
                                            Evaluate(OldFieldValue_L, Format(FieldRef_L.Value()));
                                        FieldRef_L.Value(Format(OldFieldValue_L + ValueEntry_LT."Item Ledger Entry Quantity"));
                                        QtyBuffer_L := QtyBuffer_L + ValueEntry_LT."Item Ledger Entry Quantity";
                                    end;
                                end;
                            end;

                        if Item_LT."BET FN Identification Nos Type" = Item_LT."BET FN Identification Nos Type"::Default then begin
                            ItemVariant_LT.Reset();
                            ItemVariant_LT.SetCurrentKey("Item No.");
                            ItemVariant_LT.SetRange("Item No.", Item_LT."No.");
                            if ItemVariant_LT.IsEmpty() then begin
                                ValueEntry_LT.CalcSums("Item Ledger Entry Quantity");
                                FieldRef_L := RecRef_L.Field(InventoryMatrix_PT.FieldNo("Field 1"));
                                if ValueEntry_LT."Item Ledger Entry Quantity" <> 0 then begin
                                    if Format(FieldRef_L.Value()) = '' then
                                        OldFieldValue_L := 0
                                    else
                                        Evaluate(OldFieldValue_L, Format(FieldRef_L.Value()));
                                    FieldRef_L.Value(Format(OldFieldValue_L + ValueEntry_LT."Item Ledger Entry Quantity"));
                                    QtyBuffer_L := QtyBuffer_L + ValueEntry_LT."Item Ledger Entry Quantity";
                                end;
                            end;
                        end;
                    end;
                end;
            until Company_LT.Next() = 0;

        FieldRef_L := RecRef_L.Field(InventoryMatrix_PT.FieldNo(InventoryMatrix_PT."Total Quantity"));
        FieldRef_L.Value(QtyBuffer_L);
        RecRef_L.Modify();
        // ... BEDAV FN BSF 09.07.2015
    end;

    procedure CreateSalesLine(ItemNo_P: Code[20]; Colour_P: Code[35]; SizeRun_P: Code[10]; Location_P: Code[10]; var InventoryMatrix_PT: Record "BET FN Inventory Matrix"; Datefilter_P: Text[30]; var NextLineNo_P: Integer; Sizes_P: array[40] of Code[10])
    var
        Location_LT: Record Location;
        ValueEntry_LT: Record "Value Entry";
        Item_LT: Record Item;
        ColoursAssigned_LT: Record "BET FN Colours Assigned";
        ItemVariant_LT: Record "Item Variant";
        RecRef_L: RecordRef;
        FieldRef_L: FieldRef;
        i_L: Integer;
        QtyBuffer_L: Decimal;
    begin
        // BEDAV USC 03.11.15 Colour_P Code 10=>Code35
        // FN ROP 12.06.18...Sizes_P[20]--> Sizes_P[40]

        ValueEntry_LT.Reset();
        ValueEntry_LT.SetCurrentKey("Item No.", "Variant Code", "BET FN Colour", "BET FN Size Run", "BET FN Size", "Item Ledger Entry Type", "Location Code");
        ValueEntry_LT.SetRange("Item Ledger Entry Type", ValueEntry_LT."Item Ledger Entry Type"::Sale);
        ValueEntry_LT.SetRange("Item No.", ItemNo_P);
        if Location_P <> '' then  // Zahlen für Gesamtunternehmen
            ValueEntry_LT.SetRange("Location Code", Location_P);

        ValueEntry_LT.SetFilter("BET FN Colour", Colour_P);
        ValueEntry_LT.SetFilter("BET FN Size Run", SizeRun_P);

        ValueEntry_LT.SetFilter("Posting Date", Datefilter_P);

        NextLineNo_P := NextLineNo_P + 10000;
        InventoryMatrix_PT.Reset();
        InventoryMatrix_PT.Init();
        InventoryMatrix_PT."Line No." := NextLineNo_P;
        InventoryMatrix_PT.Insert();

        InventoryMatrix_PT."Item No." := ItemNo_P;
        InventoryMatrix_PT.Colour := Colour_P;

        Item_LT.Get(InventoryMatrix_PT."Item No.");
        InventoryMatrix_PT."Item No. 2" := Item_LT."No. 2";

        if ColoursAssigned_LT.Get(InventoryMatrix_PT."Item No.", InventoryMatrix_PT.Colour) then
            InventoryMatrix_PT."Colour Description" := ColoursAssigned_LT."Colour Description";

        InventoryMatrix_PT."Line Type" := InventoryMatrix_PT."Line Type"::Sale;
        InventoryMatrix_PT."Size Run" := SizeRun_P;
        InventoryMatrix_PT."Location Code" := Location_P;
        // BEDAV USC 01.11.13 ...
        if Location_LT.Get(Location_P) then
            InventoryMatrix_PT."Location Name" := Location_LT.Name;
        // ..BEDAV USC 01.11.13
        InventoryMatrix_PT."Item Description" := Item_LT.Description;
        InventoryMatrix_PT.Text := CopyStr(InventoryMatrix_PT.Colour + '  ' + InventoryMatrix_PT."Colour Description", 1, 50);  // beterna USC 14.02.18 COPYSTR eingefügt
        InventoryMatrix_PT."Size Line No." := CurrSizeLineNo_G;  // BEDAV USC USC 28.03.14
        InventoryMatrix_PT.Modify();

        RecRef_L.GetTable(InventoryMatrix_PT);
        for i_L := 1 to ArrayLen(Sizes_P) do
            if Sizes_P[i_L] <> '' then begin

                if Item_LT."BET FN Identification Nos Type" = Item_LT."BET FN Identification Nos Type"::Default then
                    ValueEntry_LT.SetRange("Variant Code", Sizes_P[i_L])
                else
                    ValueEntry_LT.SetRange("BET FN Size", Sizes_P[i_L]);

                ValueEntry_LT.CalcSums("Item Ledger Entry Quantity");
                FieldRef_L := RecRef_L.Field(InventoryMatrix_PT.FieldNo("Field 1") + i_L - 1);
                if ValueEntry_LT."Item Ledger Entry Quantity" <> 0 then begin
                    FieldRef_L.Value(Format(ValueEntry_LT."Item Ledger Entry Quantity" * -1));
                    QtyBuffer_L := QtyBuffer_L + (ValueEntry_LT."Item Ledger Entry Quantity" * -1);
                end;
            end;

        if Item_LT."BET FN Identification Nos Type" = Item_LT."BET FN Identification Nos Type"::Default then begin
            ItemVariant_LT.Reset();
            ItemVariant_LT.SetCurrentKey("Item No.");
            ItemVariant_LT.SetRange("Item No.", Item_LT."No.");
            if ItemVariant_LT.IsEmpty() then begin
                ValueEntry_LT.CalcSums("Item Ledger Entry Quantity");
                FieldRef_L := RecRef_L.Field(InventoryMatrix_PT.FieldNo("Field 1"));
                if ValueEntry_LT."Item Ledger Entry Quantity" <> 0 then begin
                    FieldRef_L.Value(Format(ValueEntry_LT."Item Ledger Entry Quantity" * -1));
                    QtyBuffer_L := QtyBuffer_L + (ValueEntry_LT."Item Ledger Entry Quantity" * -1);
                end;
            end;
        end;

        FieldRef_L := RecRef_L.Field(InventoryMatrix_PT.FieldNo(InventoryMatrix_PT."Total Quantity"));
        FieldRef_L.Value(QtyBuffer_L);
        RecRef_L.Modify();
    end;

    procedure CreatePurchaseLine(ItemNo_P: Code[20]; Colour_P: Code[35]; SizeRun_P: Code[10]; Location_P: Code[10]; var InventoryMatrix_PT: Record "BET FN Inventory Matrix"; Datefilter_P: Text[30]; var NextLineNo_P: Integer; Sizes_P: array[40] of Code[10])
    var
        Location_LT: Record Location;
        ValueEntry_LT: Record "Value Entry";
        Item_LT: Record Item;
        ColoursAssigned_LT: Record "BET FN Colours Assigned";
        ItemVariant_LT: Record "Item Variant";
        RecRef_L: RecordRef;
        FieldRef_L: FieldRef;
        QtyBuffer_L: Decimal;
        i_L: Integer;
    begin
        // BEDAV USC 03.11.15 Colour_P Code 10=>Code35
        // FN ROP 12.06.18...Sizes_P[20]-->Sizes_P[40]

        ValueEntry_LT.Reset();
        ValueEntry_LT.SetCurrentKey("Item No.", "Variant Code", "BET FN Colour", "BET FN Size Run", "BET FN Size", "Item Ledger Entry Type", "Location Code");
        ValueEntry_LT.SetRange("Item Ledger Entry Type", ValueEntry_LT."Item Ledger Entry Type"::Purchase);
        ValueEntry_LT.SetRange("Item No.", ItemNo_P);
        if Location_P <> '' then  // Zahlen für Gesamtunternehmen
            ValueEntry_LT.SetRange("Location Code", Location_P);

        ValueEntry_LT.SetFilter("BET FN Colour", Colour_P);
        ValueEntry_LT.SetFilter("BET FN Size Run", SizeRun_P);

        ValueEntry_LT.SetFilter("Posting Date", Datefilter_P);

        NextLineNo_P := NextLineNo_P + 10000;
        InventoryMatrix_PT.Reset();
        InventoryMatrix_PT.Init();
        InventoryMatrix_PT."Line No." := NextLineNo_P;
        InventoryMatrix_PT.Insert();

        InventoryMatrix_PT."Item No." := ItemNo_P;
        InventoryMatrix_PT.Colour := Colour_P;

        Item_LT.Get(InventoryMatrix_PT."Item No.");
        InventoryMatrix_PT."Item No. 2" := Item_LT."No. 2";

        if ColoursAssigned_LT.Get(InventoryMatrix_PT."Item No.", InventoryMatrix_PT.Colour) then
            InventoryMatrix_PT."Colour Description" := ColoursAssigned_LT."Colour Description";

        InventoryMatrix_PT."Line Type" := InventoryMatrix_PT."Line Type"::Purchase;
        InventoryMatrix_PT."Size Run" := SizeRun_P;
        InventoryMatrix_PT."Location Code" := Location_P;
        // BEDAV USC 01.11.13 ...
        if Location_LT.Get(Location_P) then
            InventoryMatrix_PT."Location Name" := Location_LT.Name;
        // ..BEDAV USC 01.11.13
        InventoryMatrix_PT."Item Description" := Item_LT.Description;
        InventoryMatrix_PT.Text := CopyStr(InventoryMatrix_PT.Colour + '  ' + InventoryMatrix_PT."Colour Description", 1, 50);  // beterna USC 14.02.18 COPYSTR eingefügt
        InventoryMatrix_PT."Size Line No." := CurrSizeLineNo_G;  // BEDAV USC USC 28.03.14
        InventoryMatrix_PT.Modify();

        RecRef_L.GetTable(InventoryMatrix_PT);
        for i_L := 1 to ArrayLen(Sizes_P) do
            if Sizes_P[i_L] <> '' then begin
                if Item_LT."BET FN Identification Nos Type" = Item_LT."BET FN Identification Nos Type"::Default then
                    ValueEntry_LT.SetRange("Variant Code", Sizes_P[i_L])
                else
                    ValueEntry_LT.SetRange("BET FN Size", Sizes_P[i_L]);

                ValueEntry_LT.CalcSums("Item Ledger Entry Quantity");
                FieldRef_L := RecRef_L.Field(InventoryMatrix_PT.FieldNo("Field 1") + i_L - 1);
                if ValueEntry_LT."Item Ledger Entry Quantity" <> 0 then begin
                    FieldRef_L.Value(Format(ValueEntry_LT."Item Ledger Entry Quantity"));
                    QtyBuffer_L := QtyBuffer_L + (ValueEntry_LT."Item Ledger Entry Quantity");
                end;
            end;

        if Item_LT."BET FN Identification Nos Type" = Item_LT."BET FN Identification Nos Type"::Default then begin
            ItemVariant_LT.Reset();
            ItemVariant_LT.SetCurrentKey("Item No.");
            ItemVariant_LT.SetRange("Item No.", Item_LT."No.");
            if ItemVariant_LT.IsEmpty() then begin
                ValueEntry_LT.CalcSums("Item Ledger Entry Quantity");
                FieldRef_L := RecRef_L.Field(InventoryMatrix_PT.FieldNo("Field 1"));
                if ValueEntry_LT."Item Ledger Entry Quantity" <> 0 then begin
                    FieldRef_L.Value(Format(ValueEntry_LT."Item Ledger Entry Quantity"));
                    QtyBuffer_L := QtyBuffer_L + (ValueEntry_LT."Item Ledger Entry Quantity");
                end;
            end;
        end;

        FieldRef_L := RecRef_L.Field(InventoryMatrix_PT.FieldNo(InventoryMatrix_PT."Total Quantity"));
        FieldRef_L.Value(QtyBuffer_L);
        RecRef_L.Modify();
    end;

    procedure CreateSalesOrderLine(ItemNo_P: Code[20]; Colour_P: Code[35]; SizeRun_P: Code[10]; Location_P: Code[10]; var InventoryMatrix_PT: Record "BET FN Inventory Matrix"; Datefilter_P: Text[30]; var NextLineNo_P: Integer; Sizes_P: array[40] of Code[10])
    var
        Location_LT: Record Location;
        SalesLine_LT: Record "Sales Line";
        ItemVariant_LT: Record "Item Variant";
        Item_LT: Record Item;
        ColoursAssigned_LT: Record "BET FN Colours Assigned";
        RecRef_L: RecordRef;
        FieldRef_L: FieldRef;
        QtyBuffer_L: Decimal;
        i_L: Integer;
    begin
        // BEDAV USC 03.11.15 Colour_P Code 10=>Code35
        // FN ROP 12.06.18 ... Sizes_P[20]--> Sizes_P[40]

        SalesLine_LT.Reset();
        SalesLine_LT.SetCurrentKey("No.", "Variant Code", "Location Code", "Shipment Date", Type);
        SalesLine_LT.SetRange("Document Type", SalesLine_LT."Document Type"::Order);
        SalesLine_LT.SetRange(Type, SalesLine_LT.Type::Item);
        SalesLine_LT.SetRange("No.", ItemNo_P);
        if Location_P <> '' then  // wg. Zahlen für Gesamtunternehmen
            SalesLine_LT.SetRange("Location Code", Location_P);
        SalesLine_LT.SetFilter("Shipment Date", Datefilter_P);

        NextLineNo_P := NextLineNo_P + 10000;
        InventoryMatrix_PT.Reset();
        InventoryMatrix_PT.Init();
        InventoryMatrix_PT."Line No." := NextLineNo_P;
        InventoryMatrix_PT.Insert();

        InventoryMatrix_PT."Item No." := ItemNo_P;
        InventoryMatrix_PT.Colour := Colour_P;

        Item_LT.Get(InventoryMatrix_PT."Item No.");
        InventoryMatrix_PT."Item No. 2" := Item_LT."No. 2";

        if ColoursAssigned_LT.Get(InventoryMatrix_PT."Item No.", InventoryMatrix_PT.Colour) then
            InventoryMatrix_PT."Colour Description" := ColoursAssigned_LT."Colour Description";

        InventoryMatrix_PT."Line Type" := InventoryMatrix_PT."Line Type"::"Sales Order";
        InventoryMatrix_PT."Size Run" := SizeRun_P;
        InventoryMatrix_PT."Location Code" := Location_P;
        // BEDAV USC 01.11.13 ...
        if Location_LT.Get(Location_P) then
            InventoryMatrix_PT."Location Name" := Location_LT.Name;
        // ..BEDAV USC 01.11.13
        InventoryMatrix_PT."Item Description" := Item_LT.Description;
        InventoryMatrix_PT.Text := CopyStr(InventoryMatrix_PT.Colour + '  ' + InventoryMatrix_PT."Colour Description", 1, 50);  // beterna USC 14.02.18 COPYSTR eingefügt
        InventoryMatrix_PT."Size Line No." := CurrSizeLineNo_G;  // BEDAV USC USC 28.03.14
        InventoryMatrix_PT.Modify();

        RecRef_L.GetTable(InventoryMatrix_PT);
        for i_L := 1 to ArrayLen(Sizes_P) do
            if Sizes_P[i_L] <> '' then begin
                ItemVariant_LT.Reset();

                if Item_LT."BET FN Identification Nos Type" = Item_LT."BET FN Identification Nos Type"::Default then begin
                    ItemVariant_LT.SetCurrentKey("Item No.", Code);
                    ItemVariant_LT.SetRange("Item No.", ItemNo_P);
                    ItemVariant_LT.SetRange(Code, Sizes_P[i_L]);
                end else begin
                    ItemVariant_LT.SetCurrentKey("Item No.", "BET FN Size Run", "BET FN Size", "BET FN Colour");
                    ItemVariant_LT.SetRange("Item No.", ItemNo_P);
                    ItemVariant_LT.SetRange("BET FN Size Run", SizeRun_P);
                    ItemVariant_LT.SetRange("BET FN Size", Sizes_P[i_L]);
                    ItemVariant_LT.SetRange("BET FN Colour", Colour_P);
                end;
                if ItemVariant_LT.FindFirst() then begin
                    SalesLine_LT.SetRange("Variant Code", ItemVariant_LT.Code);

                    SalesLine_LT.CalcSums("Outstanding Qty. (Base)");
                    FieldRef_L := RecRef_L.Field(InventoryMatrix_PT.FieldNo("Field 1") + i_L - 1);
                    if SalesLine_LT."Outstanding Qty. (Base)" <> 0 then begin
                        FieldRef_L.Value(Format(SalesLine_LT."Outstanding Qty. (Base)"));
                        QtyBuffer_L := QtyBuffer_L + (SalesLine_LT."Outstanding Qty. (Base)");
                    end;
                end;
            end;

        if Item_LT."BET FN Identification Nos Type" = Item_LT."BET FN Identification Nos Type"::Default then begin
            ItemVariant_LT.SetCurrentKey("Item No.", Code);
            ItemVariant_LT.SetRange("Item No.", ItemNo_P);
            if ItemVariant_LT.IsEmpty() then begin
                SalesLine_LT.CalcSums("Outstanding Qty. (Base)");
                FieldRef_L := RecRef_L.Field(InventoryMatrix_PT.FieldNo("Field 1"));
                if SalesLine_LT."Outstanding Qty. (Base)" <> 0 then begin
                    FieldRef_L.Value(Format(SalesLine_LT."Outstanding Qty. (Base)"));
                    QtyBuffer_L := QtyBuffer_L + (SalesLine_LT."Outstanding Qty. (Base)");
                end;
            end;
        end;

        FieldRef_L := RecRef_L.Field(InventoryMatrix_PT.FieldNo(InventoryMatrix_PT."Total Quantity"));
        FieldRef_L.Value(QtyBuffer_L);
        RecRef_L.Modify();
    end;

    procedure CreatePurchaseOrderLine(ItemNo_P: Code[20]; Colour_P: Code[35]; SizeRun_P: Code[10]; Location_P: Code[10]; var InventoryMatrix_PT: Record "BET FN Inventory Matrix"; Datefilter_P: Text[30]; var NextLineNo_P: Integer; Sizes_P: array[40] of Code[10])
    var
        Location_LT: Record Location;
        PurchaseLine_LT: Record "Purchase Line";
        Item_LT: Record Item;
        ColoursAssigned_LT: Record "BET FN Colours Assigned";
        ItemVariant_LT: Record "Item Variant";
        RecRef_L: RecordRef;
        FieldRef_L: FieldRef;
        QtyBuffer_L: Decimal;
        i_L: Integer;
    begin
        // BEDAV USC 03.11.15 ColourCode_P Code 10=>Code35
        // FN ROP 12.06.18...Sizes_P[20]-->Sizes_P[40]

        PurchaseLine_LT.Reset();
        PurchaseLine_LT.SetCurrentKey("Document Type", "Document No.", Type, "No.", "BET FN Size Run", "BET FN Size",
                                      "BET FN Colour", "BET FN Lot Code", "Location Code", "Expected Receipt Date");
        PurchaseLine_LT.SetRange("Document Type", PurchaseLine_LT."Document Type"::Order);
        PurchaseLine_LT.SetRange(Type, PurchaseLine_LT.Type::Item);
        PurchaseLine_LT.SetRange("No.", ItemNo_P);
        if Location_P <> '' then  // wg. Zahlen für Gesamtunternehmen
            PurchaseLine_LT.SetRange("Location Code", Location_P);

        PurchaseLine_LT.SetFilter("BET FN Colour", Colour_P);
        PurchaseLine_LT.SetFilter("BET FN Size Run", SizeRun_P);

        PurchaseLine_LT.SetFilter("Expected Receipt Date", Datefilter_P);

        NextLineNo_P := NextLineNo_P + 10000;
        InventoryMatrix_PT.Reset();
        InventoryMatrix_PT.Init();
        InventoryMatrix_PT."Line No." := NextLineNo_P;
        InventoryMatrix_PT.Insert();

        InventoryMatrix_PT."Item No." := ItemNo_P;
        InventoryMatrix_PT.Colour := Colour_P;

        Item_LT.Get(InventoryMatrix_PT."Item No.");
        InventoryMatrix_PT."Item No. 2" := Item_LT."No. 2";

        if ColoursAssigned_LT.Get(InventoryMatrix_PT."Item No.", InventoryMatrix_PT.Colour) then
            InventoryMatrix_PT."Colour Description" := ColoursAssigned_LT."Colour Description";

        InventoryMatrix_PT."Line Type" := InventoryMatrix_PT."Line Type"::"Purch. Order";
        InventoryMatrix_PT."Size Run" := SizeRun_P;
        InventoryMatrix_PT."Location Code" := Location_P;
        // BEDAV USC 01.11.13 ...
        if Location_LT.Get(Location_P) then
            InventoryMatrix_PT."Location Name" := Location_LT.Name;
        // ..BEDAV USC 01.11.13
        InventoryMatrix_PT."Item Description" := Item_LT.Description;
        InventoryMatrix_PT.Text := CopyStr(InventoryMatrix_PT.Colour + '  ' + InventoryMatrix_PT."Colour Description", 1, 50);  // beterna USC 14.02.18 COPYSTR eingefügt
        InventoryMatrix_PT."Size Line No." := CurrSizeLineNo_G;  // BEDAV USC USC 28.03.14
        InventoryMatrix_PT.Modify();

        RecRef_L.GetTable(InventoryMatrix_PT);
        for i_L := 1 to ArrayLen(Sizes_P) do
            if Sizes_P[i_L] <> '' then begin
                if Item_LT."BET FN Identification Nos Type" = Item_LT."BET FN Identification Nos Type"::Default then begin
                    PurchaseLine_LT.SetCurrentKey("No.", "Variant Code", "Document Type", Type, "Location Code", "Expected Receipt Date");
                    PurchaseLine_LT.SetRange("Variant Code", Sizes_P[i_L]);
                end else
                    PurchaseLine_LT.SetRange("BET FN Size", Sizes_P[i_L]);

                PurchaseLine_LT.CalcSums("Outstanding Qty. (Base)");
                FieldRef_L := RecRef_L.Field(InventoryMatrix_PT.FieldNo("Field 1") + i_L - 1);
                if PurchaseLine_LT."Outstanding Qty. (Base)" <> 0 then begin
                    FieldRef_L.Value(Format(PurchaseLine_LT."Outstanding Qty. (Base)"));
                    QtyBuffer_L := QtyBuffer_L + (PurchaseLine_LT."Outstanding Qty. (Base)");
                end;
            end;

        if Item_LT."BET FN Identification Nos Type" = Item_LT."BET FN Identification Nos Type"::Default then begin
            ItemVariant_LT.SetCurrentKey("Item No.", Code);
            ItemVariant_LT.SetRange("Item No.", ItemNo_P);
            if ItemVariant_LT.IsEmpty() then begin
                PurchaseLine_LT.CalcSums("Outstanding Qty. (Base)");
                FieldRef_L := RecRef_L.Field(InventoryMatrix_PT.FieldNo("Field 1"));
                if PurchaseLine_LT."Outstanding Qty. (Base)" <> 0 then begin
                    FieldRef_L.Value(Format(PurchaseLine_LT."Outstanding Qty. (Base)"));
                    QtyBuffer_L := QtyBuffer_L + (PurchaseLine_LT."Outstanding Qty. (Base)");
                end;
            end;
        end;

        FieldRef_L := RecRef_L.Field(InventoryMatrix_PT.FieldNo(InventoryMatrix_PT."Total Quantity"));
        FieldRef_L.Value(QtyBuffer_L);
        RecRef_L.Modify();
    end;

    procedure CreateWhsShipLine(ItemNo_P: Code[20]; Colour_P: Code[35]; SizeRun_P: Code[10]; Location_P: Code[10]; var InventoryMatrix_PT: Record "BET FN Inventory Matrix"; Datefilter_P: Text[30]; var NextLineNo_P: Integer; Sizes_P: array[40] of Code[10])
    var
        Location_LT: Record Location;
        WarehouseShipmentLine_LT: Record "Warehouse Shipment Line";
        Item_LT: Record Item;
        ColoursAssigned_LT: Record "BET FN Colours Assigned";
        ItemVariant_LT: Record "Item Variant";
        RecRef_L: RecordRef;
        FieldRef_L: FieldRef;
        i_L: Integer;
        QtyBuffer_L: Decimal;
    begin
        //BEDAV SF 22.02.16
        //FN ROP 12.06.18...Sizes_P[20]-->Sizes_P[40]

        WarehouseShipmentLine_LT.Reset();
        WarehouseShipmentLine_LT.SetCurrentKey("Item No.", "Location Code", "BET FN Size Run", "BET FN Size", "BET FN Colour", "BET FN Header Status", "Shipment Date");
        WarehouseShipmentLine_LT.SetRange("Item No.", ItemNo_P);

        if Location_P <> '' then  // Zahlen für Gesamtunternehmen
            WarehouseShipmentLine_LT.SetRange("Location Code", Location_P);

        WarehouseShipmentLine_LT.SetFilter("BET FN Colour", Colour_P);
        WarehouseShipmentLine_LT.SetFilter("BET FN Size Run", SizeRun_P);

        WarehouseShipmentLine_LT.SetFilter("Shipment Date", Datefilter_P);

        NextLineNo_P := NextLineNo_P + 10000;
        InventoryMatrix_PT.Reset();
        InventoryMatrix_PT.Init();
        InventoryMatrix_PT."Line No." := NextLineNo_P;
        InventoryMatrix_PT.Insert();

        InventoryMatrix_PT."Item No." := ItemNo_P;
        InventoryMatrix_PT.Colour := Colour_P;

        Item_LT.Get(InventoryMatrix_PT."Item No.");
        InventoryMatrix_PT."Item No. 2" := Item_LT."No. 2";

        if ColoursAssigned_LT.Get(InventoryMatrix_PT."Item No.", InventoryMatrix_PT.Colour) then
            InventoryMatrix_PT."Colour Description" := ColoursAssigned_LT."Colour Description";

        InventoryMatrix_PT."Line Type" := InventoryMatrix_PT."Line Type"::"Whs.Shipment";
        InventoryMatrix_PT."Size Run" := SizeRun_P;
        InventoryMatrix_PT."Location Code" := Location_P;
        if Location_LT.Get(Location_P) then
            InventoryMatrix_PT."Location Name" := Location_LT.Name;
        InventoryMatrix_PT."Item Description" := Item_LT.Description;
        InventoryMatrix_PT.Text := CopyStr(InventoryMatrix_PT.Colour + '  ' + InventoryMatrix_PT."Colour Description", 1, 50);  // beterna USC 14.02.18 COPYSTR eingefügt
        InventoryMatrix_PT."Size Line No." := CurrSizeLineNo_G;
        InventoryMatrix_PT.Modify();

        RecRef_L.GetTable(InventoryMatrix_PT);
        for i_L := 1 to ArrayLen(Sizes_P) do
            if Sizes_P[i_L] <> '' then begin

                if Item_LT."BET FN Identification Nos Type" = Item_LT."BET FN Identification Nos Type"::Default then
                    WarehouseShipmentLine_LT.SetRange("Variant Code", Sizes_P[i_L])
                else
                    WarehouseShipmentLine_LT.SetRange("BET FN Size", Sizes_P[i_L]);

                WarehouseShipmentLine_LT.CalcSums("Qty. Outstanding (Base)");
                FieldRef_L := RecRef_L.Field(InventoryMatrix_PT.FieldNo("Field 1") + i_L - 1);
                if WarehouseShipmentLine_LT."Qty. Outstanding (Base)" <> 0 then begin
                    FieldRef_L.Value(Format(WarehouseShipmentLine_LT."Qty. Outstanding (Base)"));
                    QtyBuffer_L := QtyBuffer_L + (WarehouseShipmentLine_LT."Qty. Outstanding (Base)");
                end;
            end;

        if Item_LT."BET FN Identification Nos Type" = Item_LT."BET FN Identification Nos Type"::Default then begin
            ItemVariant_LT.Reset();
            ItemVariant_LT.SetCurrentKey("Item No.");
            ItemVariant_LT.SetRange("Item No.", Item_LT."No.");
            if ItemVariant_LT.IsEmpty() then begin
                WarehouseShipmentLine_LT.CalcSums("Qty. Outstanding (Base)");
                FieldRef_L := RecRef_L.Field(InventoryMatrix_PT.FieldNo("Field 1"));
                if WarehouseShipmentLine_LT."Qty. Outstanding (Base)" <> 0 then begin
                    FieldRef_L.Value(Format(WarehouseShipmentLine_LT."Qty. Outstanding (Base)"));
                    QtyBuffer_L := QtyBuffer_L + (WarehouseShipmentLine_LT."Qty. Outstanding (Base)");
                end;
            end;
        end;

        FieldRef_L := RecRef_L.Field(InventoryMatrix_PT.FieldNo(InventoryMatrix_PT."Total Quantity"));
        FieldRef_L.Value(QtyBuffer_L);
        RecRef_L.Modify();
    end;

    procedure CreateEmptyLine(ItemNo_P: Code[20]; SizeRun_P: Code[10]; var InventoryMatrix_PT: Record "BET FN Inventory Matrix"; var NextLineNo_P: Integer)
    var
        EmptyLineTxt: Label '------------------------';
    begin
        NextLineNo_P := NextLineNo_P + 10000;

        InventoryMatrix_PT.Init();
        InventoryMatrix_PT."Line No." := NextLineNo_P;
        InventoryMatrix_PT."Item No." := ItemNo_P;
        InventoryMatrix_PT."Size Run" := SizeRun_P;
        InventoryMatrix_PT."Line Type" := InventoryMatrix_PT."Line Type"::" ";
        InventoryMatrix_PT.Text := EmptyLineTxt;
        // BEDAV USC USC 28.03.14...
        if SizeRun_P <> '' then
            InventoryMatrix_PT."Size Line No." := CurrSizeLineNo_G;
        // ..BEDAV USC USC 28.03.14
        InventoryMatrix_PT.Insert();
    end;

    [Obsolete('Pending removal, replaced by CreateKeepInStockQtyLine() with additional parameter', '21.5')]
    procedure CreateKeepInStockQtyLine(ItemNo_P: Code[20]; Colour_P: Code[35]; SizeRun_P: Code[10]; Location_P: Code[10]; var InventoryMatrix_PT: Record "BET FN Inventory Matrix"; var NextLineNo_P: Integer; Sizes_P: array[40] of Code[10])
    var
        Location_LT: Record Location;
        KeepInStockQty_LT: Record "BET FN Keep In Stock Qties";
        ItemVariant_LT: Record "Item Variant";
        Item_LT: Record Item;
        ColoursAssigned_LT: Record "BET FN Colours Assigned";
        RecRef_L: RecordRef;
        FieldRef_L: FieldRef;
        QtyBuffer_L: Decimal;
        i_L: Integer;
    begin
        // BEDAV USC 03.11.15 Colour_P Code 10=>Code35
        // FN ROP 12.06.18...Sizes_P[20]-->Sizes_P[40]

        NextLineNo_P := NextLineNo_P + 10000;
        InventoryMatrix_PT.Reset();
        InventoryMatrix_PT.Init();
        InventoryMatrix_PT."Line No." := NextLineNo_P;
        InventoryMatrix_PT.Insert();

        InventoryMatrix_PT."Item No." := ItemNo_P;
        InventoryMatrix_PT.Colour := Colour_P;

        Item_LT.Get(InventoryMatrix_PT."Item No.");
        InventoryMatrix_PT."Item No. 2" := Item_LT."No. 2";

        if ColoursAssigned_LT.Get(InventoryMatrix_PT."Item No.", InventoryMatrix_PT.Colour) then
            InventoryMatrix_PT."Colour Description" := ColoursAssigned_LT."Colour Description";

        InventoryMatrix_PT."Line Type" := InventoryMatrix_PT."Line Type"::"Keep in Stock Quantities";
        InventoryMatrix_PT."Size Run" := SizeRun_P;
        InventoryMatrix_PT."Location Code" := Location_P;
        // BEDAV USC 01.11.13 ...
        if Location_LT.Get(Location_P) then
            InventoryMatrix_PT."Location Name" := Location_LT.Name;
        // ..BEDAV USC 01.11.13
        InventoryMatrix_PT."Item Description" := Item_LT.Description;
        InventoryMatrix_PT.Text := CopyStr(InventoryMatrix_PT.Colour + '  ' + InventoryMatrix_PT."Colour Description", 1, 50);  // beterna USC 14.02.18 COPYSTR eingefügt
        InventoryMatrix_PT."Size Line No." := CurrSizeLineNo_G;  // BEDAV USC USC 28.03.14
        InventoryMatrix_PT.Modify();

        RecRef_L.GetTable(InventoryMatrix_PT);

        for i_L := 1 to ArrayLen(Sizes_P) do
            if Sizes_P[i_L] <> '' then begin
                if Item_LT."BET FN Identification Nos Type" = Item_LT."BET FN Identification Nos Type"::Default then begin
                    ItemVariant_LT.Reset();
                    ItemVariant_LT.SetCurrentKey("Item No.", Code);
                    ItemVariant_LT.SetRange("Item No.", ItemNo_P);
                    ItemVariant_LT.SetRange(Code, Sizes_P[i_L]);
                end else begin
                    ItemVariant_LT.Reset();
                    ItemVariant_LT.SetCurrentKey("Item No.", "BET FN Size Run", "BET FN Size", "BET FN Colour");
                    ItemVariant_LT.SetRange("Item No.", ItemNo_P);
                    ItemVariant_LT.SetRange("BET FN Size Run", SizeRun_P);
                    ItemVariant_LT.SetRange("BET FN Size", Sizes_P[i_L]);
                    ItemVariant_LT.SetRange("BET FN Colour", Colour_P);
                end;
                if ItemVariant_LT.FindFirst() then
                    if KeepInStockQty_LT.Get(ItemVariant_LT."Item No.", ItemVariant_LT.Code, Location_P, 0D) and
                      (KeepInStockQty_LT."Keep in Stock Quantity" <> 0)
                    then begin
                        FieldRef_L := RecRef_L.Field(InventoryMatrix_PT.FieldNo("Field 1") + i_L - 1);
                        FieldRef_L.Value(Format(KeepInStockQty_LT."Keep in Stock Quantity"));
                        QtyBuffer_L := QtyBuffer_L + (KeepInStockQty_LT."Keep in Stock Quantity");
                    end;
            end;

        if Item_LT."BET FN Identification Nos Type" = Item_LT."BET FN Identification Nos Type"::Default then begin
            ItemVariant_LT.SetCurrentKey("Item No.", Code);
            ItemVariant_LT.SetRange("Item No.", ItemNo_P);
            if ItemVariant_LT.IsEmpty() then
                if KeepInStockQty_LT.Get(ItemVariant_LT."Item No.", '', Location_P, 0D) and
                  (KeepInStockQty_LT."Keep in Stock Quantity" <> 0)
                then begin
                    FieldRef_L := RecRef_L.Field(InventoryMatrix_PT.FieldNo("Field 1"));
                    FieldRef_L.Value(Format(KeepInStockQty_LT."Keep in Stock Quantity"));
                    QtyBuffer_L := QtyBuffer_L + (KeepInStockQty_LT."Keep in Stock Quantity");
                end;
        end;

        FieldRef_L := RecRef_L.Field(InventoryMatrix_PT.FieldNo(InventoryMatrix_PT."Total Quantity"));
        FieldRef_L.Value(QtyBuffer_L);
        RecRef_L.Modify();

        InventoryMatrix_PT.Get(InventoryMatrix_PT."Line No.");
        InventoryMatrix_PT."Start Date Keep in Stock Qty." := KeepInStockQty_LT."Starting Date";
        InventoryMatrix_PT.Modify();
    end;

    procedure CreateKeepInStockQtyLine(ItemNo_P: Code[20]; Colour_P: Code[35]; SizeRun_P: Code[10]; Location_P: Code[10]; var InventoryMatrix_PT: Record "BET FN Inventory Matrix"; var InventoryMatrixFilter_PT: Record "BET FN Inventory Matrix"; var NextLineNo_P: Integer; Sizes_P: array[40] of Code[10])
    var
        BETFNFashionSetup: Record "BET FN Fashion Setup";
        Location_LT: Record Location;
        KeepInStockQty_LT: Record "BET FN Keep In Stock Qties";
        ItemVariant_LT: Record "Item Variant";
        Item_LT: Record Item;
        ColoursAssigned_LT: Record "BET FN Colours Assigned";
        RecRef_L: RecordRef;
        FieldRef_L: FieldRef;
        QtyBuffer_L: Decimal;
        i_L: Integer;
    begin
        // BEDAV USC 03.11.15 Colour_P Code 10=>Code35
        // FN ROP 12.06.18...Sizes_P[20]-->Sizes_P[40]
        NextLineNo_P := NextLineNo_P + 10000;
        InventoryMatrix_PT.Reset();
        InventoryMatrix_PT.Init();
        InventoryMatrix_PT."Line No." := NextLineNo_P;
        InventoryMatrix_PT.Insert();

        BETFNFashionSetup.Get();

        InventoryMatrix_PT."Item No." := ItemNo_P;
        InventoryMatrix_PT.Colour := Colour_P;

        Item_LT.Get(InventoryMatrix_PT."Item No.");
        InventoryMatrix_PT."Item No. 2" := Item_LT."No. 2";

        if ColoursAssigned_LT.Get(InventoryMatrix_PT."Item No.", InventoryMatrix_PT.Colour) then
            InventoryMatrix_PT."Colour Description" := ColoursAssigned_LT."Colour Description";

        InventoryMatrix_PT."Line Type" := InventoryMatrix_PT."Line Type"::"Keep in Stock Quantities";
        InventoryMatrix_PT."Size Run" := SizeRun_P;
        InventoryMatrix_PT."Location Code" := Location_P;
        // BEDAV USC 01.11.13 ...
        if Location_LT.Get(Location_P) then
            InventoryMatrix_PT."Location Name" := Location_LT.Name;
        // ..BEDAV USC 01.11.13
        InventoryMatrix_PT."Item Description" := Item_LT.Description;
        InventoryMatrix_PT.Text := CopyStr(InventoryMatrix_PT.Colour + '  ' + InventoryMatrix_PT."Colour Description", 1, 50);  // beterna USC 14.02.18 COPYSTR eingefügt
        InventoryMatrix_PT."Size Line No." := CurrSizeLineNo_G;  // BEDAV USC USC 28.03.14
        InventoryMatrix_PT.Modify();

        RecRef_L.GetTable(InventoryMatrix_PT);

        for i_L := 1 to ArrayLen(Sizes_P) do
            if Sizes_P[i_L] <> '' then begin
                if Item_LT."BET FN Identification Nos Type" = Item_LT."BET FN Identification Nos Type"::Default then begin
                    ItemVariant_LT.Reset();
                    ItemVariant_LT.SetCurrentKey("Item No.", Code);
                    ItemVariant_LT.SetRange("Item No.", ItemNo_P);
                    ItemVariant_LT.SetRange(Code, Sizes_P[i_L]);
                end else begin
                    ItemVariant_LT.Reset();
                    ItemVariant_LT.SetCurrentKey("Item No.", "BET FN Size Run", "BET FN Size", "BET FN Colour");
                    ItemVariant_LT.SetRange("Item No.", ItemNo_P);
                    ItemVariant_LT.SetRange("BET FN Size Run", SizeRun_P);
                    ItemVariant_LT.SetRange("BET FN Size", Sizes_P[i_L]);
                    ItemVariant_LT.SetRange("BET FN Colour", Colour_P);
                end;
                if ItemVariant_LT.FindFirst() then begin
                    // only finds the specific record in keep in stock qty (not a range of start dates)
                    KeepInStockQty_LT.Reset();
                    KeepInStockQty_LT.SetCurrentKey("Item No.", "Variant Code", "Location Code", "Starting Date");
                    KeepInStockQty_LT.SetRange("Item No.", ItemVariant_LT."Item No.");
                    KeepInStockQty_LT.SetRange("Variant Code", ItemVariant_LT.Code);
                    KeepInStockQty_LT.SetRange("Location Code", Location_P);
                    KeepInStockQty_LT.SetFilter("Keep in Stock Quantity", '>%1', 0);
                    KeepInStockQty_LT.SetFilter("Starting Date", '..%1', WorkDate());
                    KeepInStockQty_LT.SetFilter("Ending Date", '%1..|%2', WorkDate(), 0D);
                    if KeepInStockQty_LT.FindLast() then begin
                        FieldRef_L := RecRef_L.Field(InventoryMatrix_PT.FieldNo("Field 1") + i_L - 1);
                        FieldRef_L.Value(Format(KeepInStockQty_LT."Keep in Stock Quantity"));
                        QtyBuffer_L := QtyBuffer_L + (KeepInStockQty_LT."Keep in Stock Quantity");
                    end;
                end else begin
                    FieldRef_L := RecRef_L.Field(InventoryMatrix_PT.FieldNo("Field 1") + i_L - 1);
                    FieldRef_L.Value(Format(BETFNFashionSetup."Symb. Invalid Variants Matrix"));
                end;
            end else begin
                FieldRef_L := RecRef_L.Field(InventoryMatrix_PT.FieldNo("Field 1") + i_L - 1);
                FieldRef_L.Value(Format(BETFNFashionSetup."Symb. Invalid Variants Matrix"));
            end;

        if Item_LT."BET FN Identification Nos Type" = Item_LT."BET FN Identification Nos Type"::Default then begin
            ItemVariant_LT.SetCurrentKey("Item No.", Code);
            ItemVariant_LT.SetRange("Item No.", ItemNo_P);
            if ItemVariant_LT.IsEmpty() then
                if KeepInStockQty_LT.Get(ItemVariant_LT."Item No.", '', Location_P, InventoryMatrix_PT."Start Date Keep in Stock Qty.") and
                  (KeepInStockQty_LT."Keep in Stock Quantity" <> 0)
                then begin
                    FieldRef_L := RecRef_L.Field(InventoryMatrix_PT.FieldNo("Field 1"));
                    FieldRef_L.Value(Format(KeepInStockQty_LT."Keep in Stock Quantity"));
                    QtyBuffer_L := QtyBuffer_L + (KeepInStockQty_LT."Keep in Stock Quantity");
                end;
        end;

        FieldRef_L := RecRef_L.Field(InventoryMatrix_PT.FieldNo(InventoryMatrix_PT."Total Quantity"));
        FieldRef_L.Value(QtyBuffer_L);
        RecRef_L.Modify();

        // InventoryMatrix_PT.Get(InventoryMatrix_PT."Line No.");
        // InventoryMatrix_PT."Start Date Keep in Stock Qty." := KeepInStockQty_LT."Starting Date";
        // InventoryMatrix_PT.Modify();
    end;

    [Obsolete('Pending removal, replaced by WriteKeepInStockQty() with additional parameter', '21.5')]
    procedure WriteKeepInStockQty(var InventoryMatrix_PT: Record "BET FN Inventory Matrix"; SetConfirm_P: Boolean)
    var
        KeepinStockQuantities_LT: Record "BET FN Keep In Stock Qties";
        ItemVariant_LT: Record "Item Variant";
        Item_LT: Record Item;
        TempInventoryMatrix_LTT: Record "BET FN Inventory Matrix" temporary;
        RecRef_L: RecordRef;
        FieldRef_L: FieldRef;
        Sizes_L: array[40] of Code[10];
        i_L: Integer;
        Count_L: Integer;
        DecimalBuffer_L: Decimal;
        Window_L: Dialog;
        Index_L: Integer;
        CountDialog_L: Integer;
        SaveKeepInStockQuantitiesTxt: Label 'Save keep in stock quantities @1@@@@@@@@@@@@@@@@@@@@';
        SaveKeepInStockQtyQst: Label 'Would you like to save the keep in stock quantities?';
    begin
        //FN ROP 12.09.18 Size_L 20--> 40
        if SetConfirm_P then
            if not Confirm(SaveKeepInStockQtyQst) then
                exit;
        // BEDAV TK 06.05.13..
        TempInventoryMatrix_LTT.Reset();
        TempInventoryMatrix_LTT.DeleteAll();
        InventoryMatrix_PT.Reset();
        if InventoryMatrix_PT.Find('-') then
            repeat
                TempInventoryMatrix_LTT.Init();
                TempInventoryMatrix_LTT := InventoryMatrix_PT;
                TempInventoryMatrix_LTT.Insert();
            until InventoryMatrix_PT.Next() = 0;
        // ..BEDAV TK 06.05.13

        InventoryMatrix_PT.Reset();
        InventoryMatrix_PT.SetRange("Line Type", InventoryMatrix_PT."Line Type"::"Keep in Stock Quantities");
        if InventoryMatrix_PT.Find('-') then begin
            Window_L.Open(SaveKeepInStockQuantitiesTxt);
            CountDialog_L := InventoryMatrix_PT.Count();
            repeat
                Index_L := Index_L + 1;
                Count_L := 0;
                Window_L.Update(1, Round(Index_L / CountDialog_L * 10000, 1));

                // BEDAV TK 06.05.13..
                //GetSizes(InventoryMatrix_PT,InventoryMatrix_PT."Item No.",InventoryMatrix_PT."Size Run",Sizes_L); statt dessen
                TempInventoryMatrix_LTT.Get(InventoryMatrix_PT."Line No.");
                GetSizes(TempInventoryMatrix_LTT, TempInventoryMatrix_LTT."Item No.", TempInventoryMatrix_LTT."Size Run", Sizes_L);
                // ..BEDAV TK 06.05.13
                RecRef_L.GetTable(InventoryMatrix_PT);

                for i_L := InventoryMatrix_PT.FieldNo(InventoryMatrix_PT."Field 1") to
                            //FN ROP 12.06.18...
                            InventoryMatrix_PT.FieldNo(InventoryMatrix_PT."Field 40") do begin
                    //statt:InventoryMatrix_PT.FieldNo(InventoryMatrix_PT."Field 20") do
                    // ...FN ROP 12.06.18
                    Count_L := Count_L + 1;
                    Item_LT.Get(InventoryMatrix_PT."Item No.");
                    if Item_LT."BET FN Identification Nos Type" = Item_LT."BET FN Identification Nos Type"::Default then begin
                        ItemVariant_LT.Reset();
                        ItemVariant_LT.SetCurrentKey("Item No.", Code);
                        ItemVariant_LT.SetRange("Item No.", InventoryMatrix_PT."Item No.");
                        ItemVariant_LT.SetRange(Code, Sizes_L[Count_L]);
                    end else begin
                        ItemVariant_LT.Reset();
                        ItemVariant_LT.SetCurrentKey("Item No.", "BET FN Size Run", "BET FN Size", "BET FN Colour");
                        ItemVariant_LT.SetRange("Item No.", InventoryMatrix_PT."Item No.");
                        ItemVariant_LT.SetRange("BET FN Size Run", InventoryMatrix_PT."Size Run");
                        ItemVariant_LT.SetRange("BET FN Size", Sizes_L[Count_L]);
                        ItemVariant_LT.SetRange("BET FN Colour", InventoryMatrix_PT.Colour);
                    end;
                    if ItemVariant_LT.FindFirst() then begin
                        DecimalBuffer_L := 0;
                        FieldRef_L := RecRef_L.Field(InventoryMatrix_PT.FieldNo("Field 1") + Count_L - 1);

                        if (Evaluate(DecimalBuffer_L, Format(FieldRef_L.Value())) and (DecimalBuffer_L <> 0))
                        // OR (InventoryMatrix_PT."Start Date Keep in Stock Qty." <> 0D)  BEDAV USC 04.02.13
                        then begin
                            if not KeepinStockQuantities_LT.Get(ItemVariant_LT."Item No.", ItemVariant_LT.Code, InventoryMatrix_PT."Location Code", 0D)
                            then begin
                                KeepinStockQuantities_LT.Init();
                                KeepinStockQuantities_LT."Item No." := ItemVariant_LT."Item No.";
                                KeepinStockQuantities_LT."Variant Code" := ItemVariant_LT.Code;
                                KeepinStockQuantities_LT."Location Code" := InventoryMatrix_PT."Location Code";
                                KeepinStockQuantities_LT.Insert(true);
                            end;

                            // KeepinStockQuantities_LT."Start Date" := InventoryMatrix_PT."Start Date Keep in Stock Qty.";  BEDAV USC 04.02.13
                            KeepinStockQuantities_LT."Keep in Stock Quantity" := DecimalBuffer_L;
                            KeepinStockQuantities_LT.Modify();
                        end else
                            if KeepinStockQuantities_LT.Get(ItemVariant_LT."Item No.", ItemVariant_LT.Code, InventoryMatrix_PT."Location Code", 0D) then
                                KeepinStockQuantities_LT.Delete(true);
                    end;
                end;

                if Item_LT."BET FN Identification Nos Type" = Item_LT."BET FN Identification Nos Type"::Default then begin
                    Clear(ItemVariant_LT);
                    ItemVariant_LT.SetCurrentKey("Item No.", Code);
                    ItemVariant_LT.SetRange("Item No.", InventoryMatrix_PT."Item No.");
                    if ItemVariant_LT.IsEmpty() then begin
                        DecimalBuffer_L := 0;
                        FieldRef_L := RecRef_L.Field(InventoryMatrix_PT.FieldNo("Field 1"));

                        if Evaluate(DecimalBuffer_L, Format(FieldRef_L.Value())) and (DecimalBuffer_L <> 0) or
                           (InventoryMatrix_PT."Start Date Keep in Stock Qty." <> 0D)
                        then begin
                            if not KeepinStockQuantities_LT.Get('', InventoryMatrix_PT."Item No.", InventoryMatrix_PT."Location Code")
                            then begin
                                KeepinStockQuantities_LT.Init();
                                KeepinStockQuantities_LT."Item No." := InventoryMatrix_PT."Item No.";
                                KeepinStockQuantities_LT."Variant Code" := '';
                                KeepinStockQuantities_LT."Location Code" := InventoryMatrix_PT."Location Code";
                                KeepinStockQuantities_LT.Insert(true);
                            end;

                            KeepinStockQuantities_LT."Starting Date" := InventoryMatrix_PT."Start Date Keep in Stock Qty.";
                            KeepinStockQuantities_LT."Keep in Stock Quantity" := DecimalBuffer_L;
                            KeepinStockQuantities_LT.Modify();
                        end else
                            if KeepinStockQuantities_LT.Get(InventoryMatrix_PT."Item No.", '', InventoryMatrix_PT."Location Code", 0D) then
                                KeepinStockQuantities_LT.Delete(true);
                    end;
                end;
            until InventoryMatrix_PT.Next() = 0;
            Window_L.Close();
        end;
    end;

    procedure WriteKeepInStockQty(var InventoryMatrix_PT: Record "BET FN Inventory Matrix"; var InventoryMatrixFilter_PT: Record "BET FN Inventory Matrix"; SetConfirm_P: Boolean)
    var
        KeepinStockQuantities_LT: Record "BET FN Keep In Stock Qties";
        ItemVariant_LT: Record "Item Variant";
        Item_LT: Record Item;
        TempInventoryMatrix_LTT: Record "BET FN Inventory Matrix" temporary;
        RecRef_L: RecordRef;
        FieldRef_L: FieldRef;
        Sizes_L: array[40] of Code[10];
        i_L: Integer;
        Count_L: Integer;
        DecimalBuffer_L: Decimal;
        Window_L: Dialog;
        Index_L: Integer;
        CountDialog_L: Integer;
        SaveKeepInStockQuantitiesLabel: Label 'Save the keep in stock quantities @1@@@@@@@@@@@@@@@@@@@@';
        SaveKeepInStockQst: Label 'Save the keep in stock quantities?';
    begin
        //FN ROP 12.09.18 Size_L 20--> 40
        if SetConfirm_P then
            if not Confirm(SaveKeepInStockQst) then
                exit;
        // BEDAV TK 06.05.13..
        TempInventoryMatrix_LTT.Reset();
        TempInventoryMatrix_LTT.DeleteAll();
        InventoryMatrix_PT.Reset();
        if InventoryMatrix_PT.FindSet() then
            repeat
                TempInventoryMatrix_LTT.Init();
                TempInventoryMatrix_LTT := InventoryMatrix_PT;
                TempInventoryMatrix_LTT.Insert();
            until InventoryMatrix_PT.Next() = 0;
        // ..BEDAV TK 06.05.13

        InventoryMatrix_PT.Reset();
        InventoryMatrix_PT.SetRange("Line Type", InventoryMatrix_PT."Line Type"::"Keep in Stock Quantities");
        if InventoryMatrix_PT.FindSet() then begin
            Window_L.Open(SaveKeepInStockQuantitiesLabel);
            CountDialog_L := InventoryMatrix_PT.Count();
            repeat
                Index_L := Index_L + 1;
                Count_L := 0;
                Window_L.Update(1, Round(Index_L / CountDialog_L * 10000, 1));

                // BEDAV TK 06.05.13..
                //GetSizes(InventoryMatrix_PT,InventoryMatrix_PT."Item No.",InventoryMatrix_PT."Size Run",Sizes_L); statt dessen
                TempInventoryMatrix_LTT.Get(InventoryMatrix_PT."Line No.");
                GetSizes(TempInventoryMatrix_LTT, TempInventoryMatrix_LTT."Item No.", TempInventoryMatrix_LTT."Size Run", Sizes_L);
                // ..BEDAV TK 06.05.13
                RecRef_L.GetTable(InventoryMatrix_PT);

                for i_L := InventoryMatrix_PT.FieldNo(InventoryMatrix_PT."Field 1") to
                            //FN ROP 12.06.18...
                            InventoryMatrix_PT.FieldNo(InventoryMatrix_PT."Field 40") do begin
                    //statt:InventoryMatrix_PT.FieldNo(InventoryMatrix_PT."Field 20") do
                    // ...FN ROP 12.06.18
                    Count_L := Count_L + 1;
                    Item_LT.Get(InventoryMatrix_PT."Item No.");
                    if Item_LT."BET FN Identification Nos Type" = Item_LT."BET FN Identification Nos Type"::Default then begin
                        ItemVariant_LT.Reset();
                        ItemVariant_LT.SetCurrentKey("Item No.", Code);
                        ItemVariant_LT.SetRange("Item No.", InventoryMatrix_PT."Item No.");
                        ItemVariant_LT.SetRange(Code, Sizes_L[Count_L]);
                    end else begin
                        ItemVariant_LT.Reset();
                        ItemVariant_LT.SetCurrentKey("Item No.", "BET FN Size Run", "BET FN Size", "BET FN Colour");
                        ItemVariant_LT.SetRange("Item No.", InventoryMatrix_PT."Item No.");
                        ItemVariant_LT.SetRange("BET FN Size Run", InventoryMatrix_PT."Size Run");
                        ItemVariant_LT.SetRange("BET FN Size", Sizes_L[Count_L]);
                        ItemVariant_LT.SetRange("BET FN Colour", InventoryMatrix_PT.Colour);
                    end;
                    if ItemVariant_LT.FindFirst() then begin
                        DecimalBuffer_L := 0;
                        FieldRef_L := RecRef_L.Field(InventoryMatrix_PT.FieldNo("Field 1") + Count_L - 1);

                        if Evaluate(DecimalBuffer_L, Format(FieldRef_L.Value())) then begin
                            if not KeepinStockQuantities_LT.Get(ItemVariant_LT."Item No.", ItemVariant_LT.Code, InventoryMatrix_PT."Location Code", InventoryMatrixFilter_PT."Start Date Keep in Stock Qty.") then begin
                                KeepinStockQuantities_LT.Init();
                                KeepinStockQuantities_LT.Validate("Item No.", ItemVariant_LT."Item No.");
                                KeepinStockQuantities_LT.Validate("Variant Code", ItemVariant_LT.Code);
                                KeepinStockQuantities_LT.Validate("Location Code", InventoryMatrix_PT."Location Code");
                                KeepinStockQuantities_LT.Validate("Starting Date", InventoryMatrixFilter_PT."Start Date Keep in Stock Qty.");

                                if InventoryMatrixFilter_PT."Ending Date Keep in Stock Qty." <> 0D then
                                    KeepinStockQuantities_LT."Ending Date" := InventoryMatrixFilter_PT."Ending Date Keep in Stock Qty.";

                                OnBeforeCreateKeepInStockQty(KeepinStockQuantities_LT, InventoryMatrix_PT, InventoryMatrixFilter_PT);
                                KeepinStockQuantities_LT.Insert(true);

                                SetEndingDateOnExistingKeepInStockQtyLines(KeepinStockQuantities_LT);
                            end;
                            if KeepinStockQuantities_LT."Keep in Stock Quantity" <> DecimalBuffer_L then begin
                                KeepinStockQuantities_LT."Keep in Stock Quantity" := DecimalBuffer_L;
                                KeepinStockQuantities_LT.Modify();

                                if KeepinStockQuantities_LT."Keep in Stock Quantity" = 0 then
                                    KeepinStockQuantities_LT.Delete();
                            end;
                            if KeepinStockQuantities_LT."Ending Date" <> InventoryMatrixFilter_PT."Ending Date Keep in Stock Qty." then begin
                                KeepinStockQuantities_LT."Ending Date" := InventoryMatrixFilter_PT."Ending Date Keep in Stock Qty.";
                                KeepinStockQuantities_LT.Modify();
                            end;
                        end
                    end;
                end;

                if Item_LT."BET FN Identification Nos Type" = Item_LT."BET FN Identification Nos Type"::Default then begin
                    Clear(ItemVariant_LT);
                    ItemVariant_LT.SetCurrentKey("Item No.", Code);
                    ItemVariant_LT.SetRange("Item No.", InventoryMatrix_PT."Item No.");
                    if ItemVariant_LT.IsEmpty() then begin
                        DecimalBuffer_L := 0;
                        FieldRef_L := RecRef_L.Field(InventoryMatrix_PT.FieldNo("Field 1"));

                        if Evaluate(DecimalBuffer_L, Format(FieldRef_L.Value())) and (DecimalBuffer_L <> 0)
                        then begin
                            if not KeepinStockQuantities_LT.Get('', InventoryMatrix_PT."Item No.", InventoryMatrix_PT."Location Code")
                            then begin
                                KeepinStockQuantities_LT.Init();
                                KeepinStockQuantities_LT."Item No." := InventoryMatrix_PT."Item No.";
                                KeepinStockQuantities_LT."Variant Code" := '';
                                KeepinStockQuantities_LT."Location Code" := InventoryMatrix_PT."Location Code";

                                OnBeforeCreateKeepInStockQty2(KeepinStockQuantities_LT, InventoryMatrix_PT, InventoryMatrixFilter_PT);
                                KeepinStockQuantities_LT.Insert(true);
                            end;

                            // KeepinStockQuantities_LT."Starting Date" := InventoryMatrix_PT."Start Date Keep in Stock Qty.";
                            KeepinStockQuantities_LT."Keep in Stock Quantity" := DecimalBuffer_L;
                            KeepinStockQuantities_LT.Modify();
                        end else
                            if KeepinStockQuantities_LT.Get(InventoryMatrix_PT."Item No.", '', InventoryMatrix_PT."Location Code", 0D) then
                                KeepinStockQuantities_LT.Delete(true);
                    end;
                end;
            until InventoryMatrix_PT.Next() = 0;
            Window_L.Close();
        end;
    end;

    local procedure SetEndingDateOnExistingKeepInStockQtyLines(BETFNKeepInStockQties: Record "BET FN Keep In Stock Qties")
    var
        BETFNKeepInStockQties2: Record "BET FN Keep In Stock Qties";
    begin
        BETFNKeepInStockQties2.Reset();
        BETFNKeepInStockQties2.SetRange("Item No.", BETFNKeepInStockQties."Item No.");
        BETFNKeepInStockQties2.SetRange("Variant Code", BETFNKeepInStockQties."Variant Code");
        BETFNKeepInStockQties2.SetRange("Location Code", BETFNKeepInStockQties."Location Code");
        BETFNKeepInStockQties2.SetFilter("Ending Date", '%1|>=%2', 0D, BETFNKeepInStockQties."Starting Date");
        BETFNKeepInStockQties2.SetFilter("Starting Date", '<%1', BETFNKeepInStockQties."Starting Date");

        if not BETFNKeepInStockQties2.FindSet(true) then
            exit;
        repeat
            BETFNKeepInStockQties2.Validate("Ending Date", CalcDate('<-1D>', BETFNKeepInStockQties."Starting Date"));
            BETFNKeepInStockQties2.Modify(true);
        until BETFNKeepInStockQties2.Next() = 0;
    end;

    procedure GetSizes(var InventoryMatrix_PT: Record "BET FN Inventory Matrix"; ItemNo_P: Code[20]; SizeRun_P: Code[10]; var Sizes_P: array[40] of Code[10])
    var
        RecRef_L: RecordRef;
        FieldRef_L: FieldRef;
        i_L: Integer;
        Count_L: Integer;
        LineNoBuffer_L: Integer;
    begin
        //FN ROP 12.06.18...Sizes_P[20]-->Sizes_P[40]

        LineNoBuffer_L := InventoryMatrix_PT."Line No.";
        InventoryMatrix_PT.Reset();
        InventoryMatrix_PT.SetRange("Line Type", InventoryMatrix_PT."Line Type"::Size);
        InventoryMatrix_PT.SetRange("Item No.", ItemNo_P);
        InventoryMatrix_PT.SetRange("Size Run", SizeRun_P);
        InventoryMatrix_PT.FindFirst();
        RecRef_L.GetTable(InventoryMatrix_PT);
        for i_L := InventoryMatrix_PT.FieldNo(InventoryMatrix_PT."Field 1") to
                    //FN ROP 12.06.18...
                    InventoryMatrix_PT.FieldNo(InventoryMatrix_PT."Field 40") do begin
            //statt:InventoryMatrix_PT.FieldNo(InventoryMatrix_PT."Field 20") do
            // ...FN ROP 12.06.18
            Count_L := Count_L + 1;
            FieldRef_L := RecRef_L.Field(InventoryMatrix_PT.FieldNo("Field 1") + Count_L - 1);
            Sizes_P[Count_L] := Format(FieldRef_L.Value());
        end;

        InventoryMatrix_PT.Reset();
        InventoryMatrix_PT.Get(LineNoBuffer_L);
    end;

    procedure FieldKeepInStockQtyIsEditable(var InventoryMatrixRec_PT: Record "BET FN Inventory Matrix"; var InventoryMatrix_PT: Record "BET FN Inventory Matrix"; FieldNo_P: Integer): Boolean
    var
        ItemVariant_LT: Record "Item Variant";
        Item_LT: Record Item;
        Sizes_L: array[40] of Code[10];
        IsHandled: Boolean;
        IsEditable: Boolean;
    begin
        IsHandled := false;
        OnBeforeFieldKeepInStockQtyIsEditable(InventoryMatrixRec_PT, InventoryMatrix_PT, FieldNo_P, IsEditable, IsHandled);
        if IsHandled then
            exit(IsEditable);

        GetSizes(InventoryMatrix_PT, InventoryMatrixRec_PT."Item No.", InventoryMatrixRec_PT."Size Run", Sizes_L);
        Item_LT.Get(InventoryMatrixRec_PT."Item No.");
        if Item_LT."BET FN Identification Nos Type" = Item_LT."BET FN Identification Nos Type"::Default then begin
            ItemVariant_LT.Reset();
            ItemVariant_LT.SetCurrentKey("Item No.", Code);
            ItemVariant_LT.SetRange("Item No.", InventoryMatrixRec_PT."Item No.");
            if ItemVariant_LT.IsEmpty() then
                exit(true);

            //FN ROP 12.06.18...
            ItemVariant_LT.SetRange(Code, Sizes_L[FieldNo_P - (InventoryMatrix_PT.FieldNo("Field 1") - 1)]);
            //statt:ItemVariant_LT.SetRange(Code,Sizes_L[FieldNo_P - 29]);
            // ...FN ROP 12.06.18

        end else begin
            ItemVariant_LT.Reset();
            ItemVariant_LT.SetCurrentKey("Item No.", "BET FN Size Run", "BET FN Size", "BET FN Colour");
            ItemVariant_LT.SetRange("Item No.", InventoryMatrixRec_PT."Item No.");
            ItemVariant_LT.SetRange("BET FN Size Run", InventoryMatrixRec_PT."Size Run");

            //FN ROP 12.06.18...
            ItemVariant_LT.SetRange("BET FN Size", Sizes_L[FieldNo_P - (InventoryMatrix_PT.FieldNo("Field 1") - 1)]);
            //statt:ItemVariant_LT.SetRange(Size,Sizes_L[FieldNo_P - 29]);
            // ...FN ROP 12.06.18

            ItemVariant_LT.SetRange("BET FN Colour", InventoryMatrixRec_PT.Colour);
        end;

        if not ItemVariant_LT.IsEmpty() then
            exit(true)
        else
            exit(false);
    end;

    [Obsolete('Pending removal, replaced by CopyKeepInStockQty() in "BET FN Copy Keep In Stck Qty"', '21.5')]
    procedure CopyKeepInStockQty(var InventoryMatrixRec_PT: Record "BET FN Inventory Matrix"; var InventoryMatrix_PT: Record "BET FN Inventory Matrix"; var Item_PT: Record Item; IgnoreColours_P: Boolean; DeleteExistingQuantities_P: Boolean; LocationFilter_P: Code[50])
    var
        KeepInStockQty_LT: Record "BET FN Keep In Stock Qties";
        TempInventoryMatrix_LTT: Record "BET FN Inventory Matrix" temporary;
        Item_LT: Record Item;
        ItemVariant_LT: Record "Item Variant";
        Item2_LT: Record Item;
        UseLine_L: Boolean;
        CountItemVariants_L: Integer;
        Dialog_L: Dialog;
        CountTotal_L: Integer;
        IndexTotal_L: Integer;
        CountItem_L: Integer;
        IndexItem_L: Integer;
        CopyKeepInStockQuantitiesQst: Label 'Would you like to copy the keep in stock quantities from item %1 to itemselection %2?', Comment = '%1 %2';
        CopyFromItemLbl: Label 'Copy from item #1######## Colour #2###### Size #3###### Location #4######\', Comment = '%1 %2 %3 %4';
        CopyToItemLbl: Label 'Copy to Item @5@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@\';
        TotalLbl: Label 'Total               @6@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@';
        NotAllowedForDefaultItemsErr: Label 'Not allowed for Default Items.';
        FilterItemOfNoNecessaryErr: Label 'Filter item of no. or item category is necessary.';
        KeepInStockQuantitiesCopiedMsg: Label 'Keep in Stock Quantities copied to %1 item variants.', Comment = '%1';
    begin
        if not Confirm(StrSubstNo(CopyKeepInStockQuantitiesQst, InventoryMatrixRec_PT."Item No.", Item_PT.GetFilters())) then
            exit;

        Item2_LT.Get(InventoryMatrixRec_PT."Item No.");
        if Item2_LT."BET FN Identification Nos Type" <> Item2_LT."BET FN Identification Nos Type"::Default then
            Error(NotAllowedForDefaultItemsErr);

        if (Item_PT.GetFilter("No.") = '') and (Item_PT.GetFilter("Item Category Code") = '') then
            Error(FilterItemOfNoNecessaryErr);

        if DeleteExistingQuantities_P then
            DeleteKeepInStockQtyFromCopy(Item_PT, InventoryMatrixRec_PT."Item No.");

        InventoryMatrix_PT.Reset();
        InventoryMatrix_PT.SetRange("Item No.", InventoryMatrixRec_PT."Item No.");
        InventoryMatrix_PT.SetRange("Line Type", InventoryMatrix_PT."Line Type"::"Keep in Stock Quantities");

        if LocationFilter_P <> '' then
            InventoryMatrix_PT.SetFilter("Location Code", '%1', LocationFilter_P);

        if InventoryMatrix_PT.Find('-') then begin
            Dialog_L.Open(CopyFromItemLbl +
                          CopyToItemLbl +
                          TotalLbl);
            CountTotal_L := InventoryMatrix_PT.Count();
            repeat
                // bei "Farbfilter ignorieren" prüfen ob, Artikel Länge Lagerort schon verarbeitet
                if IgnoreColours_P then begin
                    TempInventoryMatrix_LTT.Reset();
                    TempInventoryMatrix_LTT.SetRange("Item No.", InventoryMatrix_PT."Item No.");
                    TempInventoryMatrix_LTT.SetRange("Size Run", InventoryMatrix_PT."Size Run");
                    TempInventoryMatrix_LTT.SetRange("Location Code", InventoryMatrix_PT."Location Code");
                    if not TempInventoryMatrix_LTT.FindFirst() then begin
                        TempInventoryMatrix_LTT.Init();
                        TempInventoryMatrix_LTT.TransferFields(InventoryMatrix_PT);
                        TempInventoryMatrix_LTT.Insert();
                        UseLine_L := true;
                    end else
                        UseLine_L := false;
                end else
                    UseLine_L := true;

                Dialog_L.Update(1, InventoryMatrix_PT."Item No.");
                Dialog_L.Update(2, InventoryMatrix_PT.Colour);
                Dialog_L.Update(3, InventoryMatrix_PT."Size Run");
                Dialog_L.Update(4, InventoryMatrix_PT."Location Code");
                IndexTotal_L := IndexTotal_L + 1;
                Dialog_L.Update(6, Round(IndexTotal_L / CountTotal_L * 10000, 1));

                if UseLine_L then begin

                    KeepInStockQty_LT.Reset();
                    KeepInStockQty_LT.SetCurrentKey("Item No.", Colour, "Location Code");
                    KeepInStockQty_LT.SetRange("Location Code", InventoryMatrix_PT."Location Code");
                    KeepInStockQty_LT.SetRange("Item No.", InventoryMatrix_PT."Item No.");
                    KeepInStockQty_LT.SetRange("Size Run", InventoryMatrix_PT."Size Run");
                    KeepInStockQty_LT.SetRange(Colour, InventoryMatrix_PT.Colour);
                    if KeepInStockQty_LT.Find('-') then
                        repeat
                            Item_LT.Reset();
                            Item_LT.CopyFilters(Item_PT);
                            CountItem_L := Item_LT.Count();
                            IndexItem_L := 0;
                            if Item_LT.Find('-') then
                                repeat
                                    if Item_LT."BET FN Identification Nos Type" <> Item_LT."BET FN Identification Nos Type"::Default then
                                        Error(NotAllowedForDefaultItemsErr);

                                    IndexItem_L := IndexItem_L + 1;
                                    Dialog_L.Update(5, Round(IndexItem_L / CountItem_L * 10000, 1));
                                    if Item_LT."No." <> InventoryMatrix_PT."Item No." then begin

                                        ItemVariant_LT.Reset();
                                        ItemVariant_LT.SetCurrentKey("Item No.", "BET FN Size Run", "BET FN Size", "BET FN Colour");
                                        ItemVariant_LT.SetRange("Item No.", Item_LT."No.");
                                        ItemVariant_LT.SetRange("BET FN Size Run", KeepInStockQty_LT."Size Run");
                                        ItemVariant_LT.SetRange("BET FN Size", KeepInStockQty_LT.Size);

                                        if not IgnoreColours_P then
                                            ItemVariant_LT.SetRange("BET FN Colour", KeepInStockQty_LT.Colour);

                                        if ItemVariant_LT.Find('-') then
                                            repeat
                                                CreateKeepInStockQtyFromCopy(KeepInStockQty_LT, ItemVariant_LT);
                                                CountItemVariants_L := CountItemVariants_L + 1;
                                            until ItemVariant_LT.Next() = 0;
                                    end;
                                until Item_LT.Next() = 0;
                        until KeepInStockQty_LT.Next() = 0;
                end;
            until InventoryMatrix_PT.Next() = 0;
            Dialog_L.Close();
        end;
        Message(KeepInStockQuantitiesCopiedMsg, CountItemVariants_L);
    end;

    [Obsolete('Pending removal, replaced by CopyKeepInStockQty() in "BET FN Copy Keep In Stck Qty"', '21.5')]
    procedure CreateKeepInStockQtyFromCopy(SourceKeepInStockQty_PT: Record "BET FN Keep In Stock Qties"; NewItemVariant_PT: Record "Item Variant")
    var
        KeepInStockQty_LT: Record "BET FN Keep In Stock Qties";
    begin
        if not KeepInStockQty_LT.Get(NewItemVariant_PT."Item No.", NewItemVariant_PT.Code, SourceKeepInStockQty_PT."Location Code", 0D) then begin
            KeepInStockQty_LT.Init();
            KeepInStockQty_LT."Variant Code" := NewItemVariant_PT.Code;
            KeepInStockQty_LT."Item No." := NewItemVariant_PT."Item No.";
            KeepInStockQty_LT."Location Code" := SourceKeepInStockQty_PT."Location Code";
            KeepInStockQty_LT.Insert(true);
        end;

        KeepInStockQty_LT."Keep in Stock Quantity" := SourceKeepInStockQty_PT."Keep in Stock Quantity";
        KeepInStockQty_LT.Modify();
    end;

    [Obsolete('Pending removal, replaced by CopyKeepInStockQty() in "BET FN Copy Keep In Stck Qty"', '21.5')]
    procedure DeleteKeepInStockQtyFromCopy(var Item_PT: Record Item; SourceItemNo_P: Code[20])
    var
        KeepInStockQuantities_LT: Record "BET FN Keep In Stock Qties";
        Dialog_L: Dialog;
        Index_L: Integer;
        Count_L: Integer;
        DeleteKeepInStockQuantitiesLbl: Label 'Delete keep in stock quantities for items @1@@@@@@@@@@@';
    begin
        if Item_PT.Find('-') then begin
            Dialog_L.Open(DeleteKeepInStockQuantitiesLbl);
            Count_L := Item_PT.Count();
            repeat
                if Item_PT."No." <> SourceItemNo_P then begin
                    Index_L := Index_L + 1;
                    Dialog_L.Update(1, Round(Index_L / Count_L * 10000, 1));
                    KeepInStockQuantities_LT.Reset();
                    KeepInStockQuantities_LT.SetRange("Item No.", Item_PT."No.");
                    KeepInStockQuantities_LT.DeleteAll(true);
                end;
            until Item_PT.Next() = 0;
            Dialog_L.Close();
        end;
    end;

    procedure SetItemsWithInventoryOnly(ItemsWithInventoryOnly_P: Boolean)
    begin
        ItemsWithInventoryOnly_G := ItemsWithInventoryOnly_P;
    end;

    procedure CheckIfItemHasInventory(var InventoryMatrixFilter_PT: Record "BET FN Inventory Matrix"; ItemNo_P: Code[20]; Colour_P: Code[35]; SizeRun_P: Code[10]; LocationCode_P: Code[10]): Boolean
    var
        Location_LT: Record Location;
        Company_LT: Record Company;
        CheckCompanyInLocationFilter_L: Boolean;
    begin
        // BEDAV USC 03.11.15 Colour_P Code 10=>Code35
        if not ItemsWithInventoryOnly_G then
            exit(true);

        // BEDAV FN BSF 09.07.2015 ...
        CheckCompanyInLocationFilter_L := false;
        if LocationCode_P = '' then begin
            if InventoryMatrixFilter_PT.GetFilter("Location Filter") <> '' then begin
                Location_LT.Reset();
                Location_LT.SetCurrentKey("BET FN Attached To Company");
                Location_LT.SetFilter(Code, InventoryMatrixFilter_PT.GetFilter("Location Filter"));
                Location_LT.SetRange("BET FN Attached To Company", '');
                CheckCompanyInLocationFilter_L := Location_LT.IsEmpty();
            end;
            // else all Companies
        end else
            if Location_LT."BET FN Attached To Company" <> '' then
                Company_LT.SetFilter(Name, Location_LT."BET FN Attached To Company");

        if Company_LT.FindSet() then
            repeat

                if CalculateThisCompany(Company_LT.Name,
                                        InventoryMatrixFilter_PT,
                                        CheckCompanyInLocationFilter_L) then
                    if CheckIfCompanyItemHasInventory(InventoryMatrixFilter_PT, ItemNo_P, Colour_P, SizeRun_P, LocationCode_P, Company_LT.Name) then
                        exit(true);

            until Company_LT.Next() = 0;
        exit(false);


        /*
        ItemLedgerEntry_LT.Reset();
        ItemLedgerEntry_LT.SetCurrentKey("Item No.",Open);
        ItemLedgerEntry_LT.SetRange("Item No.",ItemNo_P);
        ItemLedgerEntry_LT.SetRange(Open,true);
        ItemLedgerEntry_LT.SetFilter("Location Code",InventoryMatrixFilter_PT.GetFilter("Location Filter"));
        
        if Colour_P <> '' then
          ItemLedgerEntry_LT.SetRange(Colour,Colour_P);
        if SizeRun_P <> '' then
          ItemLedgerEntry_LT.SetRange("Size Run",SizeRun_P);
        if LocationCode_P <> '' then
          ItemLedgerEntry_LT.SetRange("Location Code",LocationCode_P);
        
        exit(NOT ItemLedgerEntry_LT.IsEmpty());
        */
        // ... BEDAV FN BSF 09.07.2015

    end;

    procedure CheckLocation(Loc_PT: Record Location) LocaActiv_R: Boolean
    var
        TransferRoute_LT: Record "Transfer Route";
    begin
        LocaActiv_R := false;
        // Prüfung aktive Transitlager:
        if Loc_PT."Use As In-Transit" then begin
            TransferRoute_LT.Reset();
            TransferRoute_LT.SetFilter(TransferRoute_LT."Transfer-from Code", '<>%1', '');
            TransferRoute_LT.SetFilter(TransferRoute_LT."Transfer-to Code", '<>%1', '');
            TransferRoute_LT.SetRange(TransferRoute_LT."In-Transit Code", Loc_PT.Code);
            if not TransferRoute_LT.IsEmpty() then
                LocaActiv_R := true;
        end else
            // Zentrallager und aktive Läden anzeigen
            LocaActiv_R := Loc_PT."BET FN Main Warehouse" or Loc_PT."BET FN Active";
    end;

    procedure CreateMatrixForStandardItem(var Item_PT: Record Item; var NextLineNo_P: Integer; var InventoryMatrixFilter_PT: Record "BET FN Inventory Matrix"; var InventoryMatrix_PT: Record "BET FN Inventory Matrix"; ShowInventory_P: Boolean; ShowSale_P: Boolean; ShowPurchase_P: Boolean; ShowSalesOrder_P: Boolean; ShowPurchaseOrder_P: Boolean; ShowKeepInStockQty_P: Boolean)
    var
        Location_LT: Record Location;
        SizeRunsAssigned_LT: Record "BET FN Size Runs Assigned";
        Sizes_L: array[20] of Code[10];
        DateBuffer_L: Date;
    begin
        Location_LT.Reset();
        Location_LT.SetFilter(Code, InventoryMatrixFilter_PT.GetFilter("Location Filter"));
        Clear(Sizes_L);
        CreateSizeLine(Item_PT, SizeRunsAssigned_LT, InventoryMatrix_PT, NextLineNo_P, Sizes_L);
        Location_LT.Find('-');
        if CheckIfItemHasInventory(InventoryMatrixFilter_PT, Item_PT."No.", '', '', '') then begin
            if ShowPurchase_P then
                CreatePurchaseLine(Item_PT."No.", '', '', '', InventoryMatrix_PT,
                                   InventoryMatrixFilter_PT.GetFilter("Date Filter Purchase"), NextLineNo_P, Sizes_L);

            if ShowSale_P then
                CreateSalesLine(Item_PT."No.", '', '', '', InventoryMatrix_PT,
                                InventoryMatrixFilter_PT.GetFilter("Date Filter Sales"), NextLineNo_P, Sizes_L);

            if ShowInventory_P then begin
                Clear(DateBuffer_L);
                if InventoryMatrixFilter_PT.GetFilter("Date Filter Inventory") <> '' then
                    DateBuffer_L := InventoryMatrixFilter_PT.GetRangeMax("Date Filter Inventory");

                // BEDAV FN BSF 09.07.2015 ...
                /* statt:
                CreateInventoryLine(Item_PT."No.",'','','',InventoryMatrix_PT,DateBuffer_L,NextLineNo_P,Sizes_L,'');
                */
                CreateInventoryLine(Item_PT."No.", '', '', '', InventoryMatrix_PT, DateBuffer_L, NextLineNo_P, Sizes_L, '', InventoryMatrixFilter_PT);
                // ... BEDAV FN BSF 09.07.2015
            end;

            if ShowPurchaseOrder_P then
                CreatePurchaseOrderLine(Item_PT."No.", '', '', '', InventoryMatrix_PT,
                                        InventoryMatrixFilter_PT.GetFilter("Date Filter Purchase Order"),
                                        NextLineNo_P, Sizes_L);

            if ShowSalesOrder_P then
                CreateSalesOrderLine(Item_PT."No.", '', '', '', InventoryMatrix_PT,
                                     InventoryMatrixFilter_PT.GetFilter("Date Filter Sales Order"), NextLineNo_P, Sizes_L);
        end;
        CreateEmptyLine(Item_PT."No.", '', InventoryMatrix_PT, NextLineNo_P);

        repeat
            // Transitlager sollen nur angezeigt werden, wenn es eine "Transfer Route" gibt.
            // D.h. inaktive Transitlager werden übersprungen
            if CheckLocation(Location_LT) then
                if CheckIfItemHasInventory(InventoryMatrixFilter_PT, Item_PT."No.", '', '', Location_LT.Code) then begin

                    if ShowPurchase_P then
                        CreatePurchaseLine(Item_PT."No.", '', '', Location_LT.Code, InventoryMatrix_PT,
                                           InventoryMatrixFilter_PT.GetFilter("Date Filter Purchase"), NextLineNo_P, Sizes_L);

                    if ShowSale_P then
                        CreateSalesLine(Item_PT."No.", '', '', Location_LT.Code, InventoryMatrix_PT,
                                        InventoryMatrixFilter_PT.GetFilter("Date Filter Sales"), NextLineNo_P, Sizes_L);

                    if ShowInventory_P then begin
                        Clear(DateBuffer_L);
                        if InventoryMatrixFilter_PT.GetFilter("Date Filter Inventory") <> '' then
                            DateBuffer_L := InventoryMatrixFilter_PT.GetRangeMax("Date Filter Inventory");

                        CreateInventoryLine(Item_PT."No.", '', '', Location_LT.Code, InventoryMatrix_PT,
                                            // BEDAV FN BSF 09.07.2015 ...
                                            /* statt:
                                            DateBuffer_L,NextLineNo_P,Sizes_L,'');
                                            */
                                            DateBuffer_L, NextLineNo_P, Sizes_L, Location_LT."BET FN Attached To Company", InventoryMatrixFilter_PT);
                        // ... BEDAV FN BSF 09.07.2015
                    end;

                    if ShowKeepInStockQty_P then
                        CreateKeepInStockQtyLine(Item_PT."No.", '', '', Location_LT.Code, InventoryMatrix_PT, InventoryMatrixFilter_PT, NextLineNo_P, Sizes_L);

                    if ShowPurchaseOrder_P then
                        CreatePurchaseOrderLine(Item_PT."No.", '', '', Location_LT.Code, InventoryMatrix_PT,
                                              InventoryMatrixFilter_PT.GetFilter("Date Filter Purchase Order"),
                                              NextLineNo_P, Sizes_L);

                    if ShowSalesOrder_P then
                        CreateSalesOrderLine(Item_PT."No.", '', '', Location_LT.Code, InventoryMatrix_PT,
                                           InventoryMatrixFilter_PT.GetFilter("Date Filter Sales Order"), NextLineNo_P, Sizes_L);

                end;
        until Location_LT.Next() = 0;

    end;

    procedure CheckIfCompanyItemHasInventory(var InventoryMatrixFilter_PT: Record "BET FN Inventory Matrix"; ItemNo_P: Code[20]; Colour_P: Code[35]; SizeRun_P: Code[10]; LocationCode_P: Code[10]; Company_P: Text): Boolean
    var
        ItemLedgerEntry_LT: Record "Item Ledger Entry";
    begin
        // BEDAV USC 03.11.15 ColourCode_P Code10=>Code35

        // BEDAV FN BSF 09.07.2015 ...
        if not ItemsWithInventoryOnly_G then
            exit(true);

        if Company_P <> '' then
            if ItemLedgerEntry_LT.ChangeCompany(Company_P) then begin
                ItemLedgerEntry_LT.Reset();
                ItemLedgerEntry_LT.SetCurrentKey("Item No.", Open);
                ItemLedgerEntry_LT.SetRange("Item No.", ItemNo_P);
                ItemLedgerEntry_LT.SetRange(Open, true);
                ItemLedgerEntry_LT.SetFilter("Location Code", InventoryMatrixFilter_PT.GetFilter("Location Filter"));

                if Colour_P <> '' then
                    ItemLedgerEntry_LT.SetRange("BET FN Colour", Colour_P);
                if SizeRun_P <> '' then
                    ItemLedgerEntry_LT.SetRange("BET FN Size Run", SizeRun_P);
                if LocationCode_P <> '' then
                    ItemLedgerEntry_LT.SetRange("Location Code", LocationCode_P);

                exit(not ItemLedgerEntry_LT.IsEmpty());
            end;
        // ... BEDAV EB BSF 09.07.2015
    end;

    local procedure CalculateThisCompany(ThisCompanyName_P: Text; var InventoryMatrixFilter_PT: Record "BET FN Inventory Matrix"; CheckCompanyInLocationFilter_P: Boolean) CalculateThisCompany_L: Boolean
    var
        Location_LT: Record Location;
        CheckCompanyFilter_LT: Record Company;
    begin
        // BEDAV FN BSF 09.07.2015 ...
        if CheckCompanyInLocationFilter_P then begin
            Location_LT.Reset();
            Location_LT.SetCurrentKey("BET FN Attached To Company");
            Location_LT.SetFilter(Code, InventoryMatrixFilter_PT.GetFilter("Location Filter"));
            Location_LT.SetRange("BET FN Attached To Company", ThisCompanyName_P);
            CalculateThisCompany_L := not Location_LT.IsEmpty();         // is this company attached to one location in the location filter?
        end else
            CalculateThisCompany_L := true;
        if CalculateThisCompany_L and (InventoryMatrixFilter_PT.GetFilter("Company Filter") <> '') then begin
            // set company filter by user
            CheckCompanyFilter_LT.Reset();
            CheckCompanyFilter_LT.SetFilter(Name, InventoryMatrixFilter_PT.GetFilter("Company Filter"));
            CheckCompanyFilter_LT.Name := ThisCompanyName_P;
            CalculateThisCompany_L := not CheckCompanyFilter_LT.IsEmpty(); // is this company in the company filter which was set by the user?
        end;
        // ... BEDAV EB BSF 09.07.2015
    end;

    #region Events
    [IntegrationEvent(false, false)]
    local procedure OnBeforeFieldKeepInStockQtyIsEditable(var InventoryMatrixRec_PT: Record "BET FN Inventory Matrix"; var InventoryMatrix_PT: Record "BET FN Inventory Matrix"; FieldNo_P: Integer; var IsEditable: Boolean; var IsHandled: Boolean)
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnBeforeCreateKeepInStockQty(var BETFNKeepinStockQties: Record "BET FN Keep In Stock Qties"; InventoryMatrix: Record "BET FN Inventory Matrix"; InventoryMatrixFilter: Record "BET FN Inventory Matrix")
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnBeforeCreateKeepInStockQty2(var BETFNKeepinStockQties: Record "BET FN Keep In Stock Qties"; InventoryMatrix: Record "BET FN Inventory Matrix"; InventoryMatrixFilter: Record "BET FN Inventory Matrix")
    begin
    end;
    #endregion Events
}

