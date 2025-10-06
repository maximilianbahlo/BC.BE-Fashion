/// <summary>
/// [inventory-matrix]
/// Modules: 
/// </summary>
codeunit 5079330 "BET FN Create Inventory Matrix"
{
    Access = Public;
    Permissions = tabledata "BET FN Colours Assigned" = r,
                      tabledata "BET FN Fashion Setup" = r,
                      tabledata "BET FN Inventory Matrix" = rmid,
                      tabledata "BET FN Item Variant Structure" = rm,
                      tabledata "BET FN Keep In Stock Qties" = rmid,
                      tabledata "BET FN Size Runs Assigned" = r,
                      tabledata "BET FN Sizes Assigned" = r,
                      tabledata "Company" = r,
                      tabledata "Item" = r,
                      tabledata "Item Ledger Entry" = r,
                      tabledata "Item Variant" = r,
                      tabledata "Location" = r,
                      tabledata "Purchase Line" = r,
                      tabledata "Sales Line" = r,
                      tabledata "Transfer Route" = r,
                      tabledata "Value Entry" = r,
                      tabledata "Warehouse Shipment Line" = r;

    var
        ItemsWithInventoryOnly_G: Boolean;
        BETFNTypeofSortingGlobal: Enum "BET FN Type of Sorting";
        CurrSizeLineNo_G: Integer;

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
        ColourAssigned_LT: Record "BET FN Colours Assigned";
        SizeRunsAssigned_LT: Record "BET FN Size Runs Assigned";
        Item_LT: Record Item;
        Location_LT: Record Location;
        BETFNFashionSetup: Record "BET FN Fashion Setup";
        TempBETFNItemVariantStructureSizeRun: Record "BET FN Item Variant Structure" temporary;
        TempBETFNItemVariantStructureColour: Record "BET FN Item Variant Structure" temporary;
        BETFNHelpersSetup: Codeunit "BET FN Helpers - Setup";
        Sizes_L: array[40] of Code[10];
        DateBuffer_L: Date;
        Window_L: Dialog;
        Count_L: Integer;
        Index_L: Integer;
        NextLineNo_P: Integer;
        ChooseValuesLbl: Label 'Choose values to show.';
        CreateInventoryMatrixLbl: Label 'Create Inventory Matrix               \';
        ItemsLbl: Label 'Items:';
    begin
        Location_LT.Reset();
        if BETFNTypeofSortingGlobal = BETFNTypeofSortingGlobal::"Storemanager Sequence" then
            Location_LT.SetCurrentKey("BET FN Store Manager Sequence");
        Location_LT.SetFilter(Code, InventoryMatrixFilter_PT.GetFilter("Location Filter"));

        if (not ShowInventory_P) and (not ShowSale_P) and (not ShowPurchase_P) and (not ShowSalesOrder_P) and (not ShowPurchaseOrder_P)
           and (not ShowKeepInStockQty_P)
        then
            Error(ChooseValuesLbl);

        InventoryMatrix_PT.DeleteAll();

        Item_LT.Reset();
        Item_LT.SetFilter("No.", InventoryMatrixFilter_PT.GetFilter("Item No. Filter"));
        Item_LT.SetFilter("No. 2", InventoryMatrixFilter_PT.GetFilter("Item No. 2 Filter"));
        Item_LT.SetFilter("BET FN Division", InventoryMatrixFilter_PT.GetFilter("Division Filter"));
        Item_LT.SetFilter("BET FN Main Waregroup", InventoryMatrixFilter_PT.GetFilter("Main Waregroup Filter"));
        Item_LT.SetFilter("Item Category Code", InventoryMatrixFilter_PT.GetFilter("Item Category Filter"));
        Item_LT.SetFilter("BET FN Brand", InventoryMatrixFilter_PT.GetFilter("Brand Filter"));
        Item_LT.SetFilter("Vendor No.", InventoryMatrixFilter_PT.GetFilter("Vendor Filter"));
        Item_LT.SetFilter("BET FN Season", InventoryMatrixFilter_PT.GetFilter("Season Filter"));

        OnAfterSetItemFilters(Item_LT, InventoryMatrixFilter_PT);

        if not Item_LT.Find('-') then
            exit;

        BETFNHelpersSetup.GetFashionSetup(BETFNFashionSetup);

        Window_L.Open(CreateInventoryMatrixLbl +
                        ItemsLbl + ' @1@@@@@@@@@@@@@@@@@@@@@@@@@@@@\');

        Count_L := Item_LT.Count();

        repeat
            Index_L := Index_L + 1;
            Window_L.Update(1, Round(Index_L / Count_L * 10000, 1));

            if CheckIfItemHasInventoryEx(InventoryMatrixFilter_PT, Item_LT."No.", '', '', '', '') then
                if Item_LT."BET FN Identification Nos Type" = Item_LT."BET FN Identification Nos Type"::Default then
                    CreateMatrixForStandardItem(
                        Item_LT,
                        NextLineNo_P,
                        InventoryMatrixFilter_PT,
                        InventoryMatrix_PT,
                        ShowInventory_P,
                        ShowSale_P,
                        ShowPurchase_P,
                        ShowSalesOrder_P,
                        ShowPurchaseOrder_P,
                        ShowKeepInStockQty_P
                    )
                else
                    if BETFNFashionSetup."Use former Matrix Calculation" then begin
#pragma warning disable AL0432                        
                        SizeRunsAssigned_LT.Reset();
                        SizeRunsAssigned_LT.SetFilter("Size Run", InventoryMatrixFilter_PT.GetFilter("Size Run Filter"));
                        SizeRunsAssigned_LT.SetRange("Item No.", Item_LT."No.");
                        if SizeRunsAssigned_LT.Find('-') then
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
                                        CurrSizeLineNo_G := InventoryMatrix_PT."Line No.";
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
                                                        CreatePurchaseLine(
                                                            Item_LT."No.",
                                                            ColourAssigned_LT."Colour Code",
                                                            SizeRunsAssigned_LT."Size Run",
                                                            '',
                                                            InventoryMatrix_PT,
                                                            CopyStr(InventoryMatrixFilter_PT.GetFilter("Date Filter Purchase"), 1, 30),
                                                            NextLineNo_P,
                                                            Sizes_L
                                                        );

                                                    if ShowSale_P then
                                                        CreateSalesLine(
                                                            Item_LT."No.",
                                                            ColourAssigned_LT."Colour Code",
                                                            SizeRunsAssigned_LT."Size Run",
                                                            '',
                                                            InventoryMatrix_PT,
                                                            CopyStr(InventoryMatrixFilter_PT.GetFilter("Date Filter Sales"), 1, 30),
                                                            NextLineNo_P,
                                                            Sizes_L
                                                        );

                                                    if ShowInventory_P then begin
                                                        Clear(DateBuffer_L);
                                                        if InventoryMatrixFilter_PT.GetFilter("Date Filter Inventory") <> '' then
                                                            DateBuffer_L := InventoryMatrixFilter_PT.GetRangeMax("Date Filter Inventory");
                                                        CreateInventoryLine(
                                                            Item_LT."No.",
                                                            ColourAssigned_LT."Colour Code",
                                                            SizeRunsAssigned_LT."Size Run",
                                                            '',
                                                            InventoryMatrix_PT,
                                                            DateBuffer_L,
                                                            NextLineNo_P,
                                                            Sizes_L,
                                                            '',
                                                            InventoryMatrixFilter_PT
                                                        );
                                                    end;

                                                    if ShowPurchaseOrder_P then
                                                        CreatePurchaseOrderLine(
                                                            Item_LT."No.",
                                                            ColourAssigned_LT."Colour Code",
                                                            SizeRunsAssigned_LT."Size Run",
                                                            '',
                                                            InventoryMatrix_PT,
                                                            CopyStr(InventoryMatrixFilter_PT.GetFilter("Date Filter Purchase Order"), 1, 30),
                                                            NextLineNo_P,
                                                            Sizes_L
                                                        );

                                                    if ShowSalesOrder_P then
                                                        CreateSalesOrderLine(
                                                            Item_LT."No.",
                                                            ColourAssigned_LT."Colour Code",
                                                            SizeRunsAssigned_LT."Size Run",
                                                            '',
                                                            InventoryMatrix_PT,
                                                            CopyStr(InventoryMatrixFilter_PT.GetFilter("Date Filter Sales Order"), 1, 30),
                                                            NextLineNo_P,
                                                            Sizes_L
                                                        );

                                                    if ShowWhsShipment_P then
                                                        CreateWhsShipLine(
                                                            Item_LT."No.",
                                                            ColourAssigned_LT."Colour Code",
                                                            SizeRunsAssigned_LT."Size Run",
                                                            '',
                                                            InventoryMatrix_PT,
                                                            CopyStr(InventoryMatrixFilter_PT.GetFilter("Date Filter Whs. Shipment"), 1, 30),
                                                            NextLineNo_P,
                                                            Sizes_L
                                                        );

                                                    CreateEmptyLine(Item_LT."No.", SizeRunsAssigned_LT."Size Run", InventoryMatrix_PT, NextLineNo_P);
                                                end;
                                                repeat
                                                    // Transitlager sollen nur angezeigt werden, wenn es eine "Transfer Route" gibt.
                                                    // D.h. inaktive Transitlager werden übersprungen
                                                    if CheckLocation(Location_LT) then
                                                        if CheckIfItemHasInventory(
                                                            InventoryMatrixFilter_PT,
                                                            Item_LT."No.",
                                                            ColourAssigned_LT."Colour Code",
                                                            SizeRunsAssigned_LT."Size Run",
                                                            Location_LT.Code
                                                        )
                                                        then begin
                                                            if ShowPurchase_P then
                                                                CreatePurchaseLine(
                                                                    Item_LT."No.",
                                                                    ColourAssigned_LT."Colour Code",
                                                                    SizeRunsAssigned_LT."Size Run",
                                                                    Location_LT.Code,
                                                                    InventoryMatrix_PT,
                                                                    CopyStr(InventoryMatrixFilter_PT.GetFilter("Date Filter Purchase"), 1, 30),
                                                                    NextLineNo_P,
                                                                    Sizes_L
                                                                );

                                                            if ShowSale_P then
                                                                CreateSalesLine(
                                                                    Item_LT."No.",
                                                                    ColourAssigned_LT."Colour Code",
                                                                    SizeRunsAssigned_LT."Size Run",
                                                                    Location_LT.Code,
                                                                    InventoryMatrix_PT,
                                                                    CopyStr(InventoryMatrixFilter_PT.GetFilter("Date Filter Sales"), 1, 30),
                                                                    NextLineNo_P,
                                                                    Sizes_L
                                                                );

                                                            if ShowInventory_P then begin
                                                                Clear(DateBuffer_L);
                                                                if InventoryMatrixFilter_PT.GetFilter("Date Filter Inventory") <> '' then
                                                                    DateBuffer_L := InventoryMatrixFilter_PT.GetRangeMax("Date Filter Inventory");

                                                                CreateInventoryLine(
                                                                    Item_LT."No.",
                                                                    ColourAssigned_LT."Colour Code",
                                                                    SizeRunsAssigned_LT."Size Run",
                                                                    Location_LT.Code,
                                                                    InventoryMatrix_PT,
                                                                    DateBuffer_L,
                                                                    NextLineNo_P,
                                                                    Sizes_L,
                                                                    Location_LT."BET FN Attached To Company",
                                                                    InventoryMatrixFilter_PT
                                                                );
                                                            end;

                                                            if ShowKeepInStockQty_P then
                                                                CreateKeepInStockQtyLine(
                                                                    Item_LT."No.",
                                                                    ColourAssigned_LT."Colour Code",
                                                                    SizeRunsAssigned_LT."Size Run",
                                                                    Location_LT.Code,
                                                                    InventoryMatrix_PT,
                                                                    InventoryMatrixFilter_PT,
                                                                    NextLineNo_P,
                                                                    Sizes_L
                                                                );

                                                            if ShowPurchaseOrder_P then
                                                                CreatePurchaseOrderLine(
                                                                    Item_LT."No.",
                                                                    ColourAssigned_LT."Colour Code",
                                                                    SizeRunsAssigned_LT."Size Run",
                                                                    Location_LT.Code,
                                                                    InventoryMatrix_PT,
                                                                    CopyStr(InventoryMatrixFilter_PT.GetFilter("Date Filter Purchase Order"), 1, 30),
                                                                    NextLineNo_P, Sizes_L
                                                                );

                                                            if ShowSalesOrder_P then
                                                                CreateSalesOrderLine(
                                                                    Item_LT."No.",
                                                                    ColourAssigned_LT."Colour Code",
                                                                    SizeRunsAssigned_LT."Size Run",
                                                                    Location_LT.Code,
                                                                    InventoryMatrix_PT,
                                                                    CopyStr(InventoryMatrixFilter_PT.GetFilter("Date Filter Sales Order"), 1, 30),
                                                                    NextLineNo_P,
                                                                    Sizes_L
                                                                );

                                                            if ShowWhsShipment_P then
                                                                CreateWhsShipLine(
                                                                    Item_LT."No.",
                                                                    ColourAssigned_LT."Colour Code",
                                                                    SizeRunsAssigned_LT."Size Run",
                                                                    Location_LT.Code,
                                                                    InventoryMatrix_PT,
                                                                    CopyStr(InventoryMatrixFilter_PT.GetFilter("Date Filter Whs. Shipment"), 1, 30),
                                                                    NextLineNo_P,
                                                                    Sizes_L
                                                                );
                                                        end;
                                                until Location_LT.Next() = 0;
                                                CreateEmptyLine(Item_LT."No.", SizeRunsAssigned_LT."Size Run", InventoryMatrix_PT, NextLineNo_P); //HB AxS 05.03.14
                                            end;
                                        until ColourAssigned_LT.Next() = 0;
                                    end;
                                end;
                            until SizeRunsAssigned_LT.Next() = 0;
#pragma warning restore AL0432
                    end else begin
                        AnalyseAndSortItemVariants(Item_LT."No.",
                                                    InventoryMatrixFilter_PT.GetFilter("Size Run Filter"),
                                                    InventoryMatrixFilter_PT.GetFilter("Colour Filter"),
                                                    TempBETFNItemVariantStructureSizeRun);

                        TempBETFNItemVariantStructureColour.Copy(TempBETFNItemVariantStructureSizeRun, true);

                        TempBETFNItemVariantStructureSizeRun.Reset();
                        TempBETFNItemVariantStructureSizeRun.SetRange("Item No.", Item_LT."No.");
                        TempBETFNItemVariantStructureSizeRun.SetRange(Type, TempBETFNItemVariantStructureSizeRun.Type::"Size Run");

                        if TempBETFNItemVariantStructureSizeRun.Find('-') then
                            repeat
                                if CheckIfItemHasInventoryEx(InventoryMatrixFilter_PT, Item_LT."No.", '', '', '', TempBETFNItemVariantStructureSizeRun.GetVariantFilter()) then begin
                                    TempBETFNItemVariantStructureColour.Reset();
                                    TempBETFNItemVariantStructureColour.SetRange("Item No.", TempBETFNItemVariantStructureSizeRun."Item No.");
                                    TempBETFNItemVariantStructureColour.SetRange("Size Run Code", TempBETFNItemVariantStructureSizeRun."Size Run Code");
                                    TempBETFNItemVariantStructureColour.SetRange(Type, TempBETFNItemVariantStructureColour.Type::Colour);

                                    if TempBETFNItemVariantStructureColour.Find('-') then begin
                                        Clear(Sizes_L);
                                        CreateSizeLine(Item_LT, TempBETFNItemVariantStructureSizeRun."Size Run Code", InventoryMatrix_PT, NextLineNo_P, Sizes_L);
                                        CurrSizeLineNo_G := InventoryMatrix_PT."Line No.";

                                        repeat
                                            if CheckIfItemHasInventoryEx(InventoryMatrixFilter_PT, TempBETFNItemVariantStructureColour."Item No.", '', '', '', TempBETFNItemVariantStructureColour.GetVariantFilter()) then begin
                                                // allgemein über alle Lagerorte
                                                if InventoryMatrixFilter_PT.GetFilter("Location Filter") = '' then begin
                                                    if ShowPurchase_P then
                                                        CreatePurchaseLine(
                                                            '',
                                                            InventoryMatrix_PT,
                                                            CopyStr(InventoryMatrixFilter_PT.GetFilter("Date Filter Purchase"), 1, 30),
                                                            NextLineNo_P,
                                                            Sizes_L,
                                                            TempBETFNItemVariantStructureColour,
                                                            CurrSizeLineNo_G);

                                                    if ShowSale_P then
                                                        CreateSalesLine(
                                                            '',
                                                            InventoryMatrix_PT,
                                                            CopyStr(InventoryMatrixFilter_PT.GetFilter("Date Filter Sales"), 1, 30),
                                                            NextLineNo_P,
                                                            Sizes_L,
                                                            TempBETFNItemVariantStructureColour,
                                                            CurrSizeLineNo_G);

                                                    if ShowInventory_P then begin
                                                        Clear(DateBuffer_L);
                                                        if InventoryMatrixFilter_PT.GetFilter("Date Filter Inventory") <> '' then
                                                            DateBuffer_L := InventoryMatrixFilter_PT.GetRangeMax("Date Filter Inventory");

                                                        CreateInventoryLine(
                                                            '',
                                                            InventoryMatrix_PT,
                                                            DateBuffer_L,
                                                            NextLineNo_P,
                                                            Sizes_L,
                                                            '',
                                                            InventoryMatrixFilter_PT,
                                                            TempBETFNItemVariantStructureColour,
                                                            CurrSizeLineNo_G);
                                                    end;

                                                    if ShowPurchaseOrder_P then
                                                        CreatePurchaseOrderLine(
                                                            '',
                                                            InventoryMatrix_PT,
                                                            CopyStr(InventoryMatrixFilter_PT.GetFilter("Date Filter Purchase Order"), 1, 30),
                                                            NextLineNo_P,
                                                            Sizes_L,
                                                            TempBETFNItemVariantStructureColour,
                                                            CurrSizeLineNo_G);

                                                    if ShowSalesOrder_P then
                                                        CreateSalesOrderLine(
                                                            '',
                                                            InventoryMatrix_PT,
                                                            CopyStr(InventoryMatrixFilter_PT.GetFilter("Date Filter Sales Order"), 1, 30),
                                                            NextLineNo_P,
                                                            Sizes_L,
                                                            TempBETFNItemVariantStructureColour,
                                                            CurrSizeLineNo_G);

                                                    if ShowWhsShipment_P then
                                                        CreateWhsShipLine(
                                                            '',
                                                            InventoryMatrix_PT,
                                                            CopyStr(InventoryMatrixFilter_PT.GetFilter("Date Filter Whs. Shipment"), 1, 30),
                                                            NextLineNo_P,
                                                            Sizes_L,
                                                            TempBETFNItemVariantStructureColour,
                                                            CurrSizeLineNo_G);

                                                    CreateEmptyLine(Item_LT."No.", TempBETFNItemVariantStructureSizeRun."Size Run Code", InventoryMatrix_PT, NextLineNo_P);
                                                end;

                                                Location_LT.FindSet(false);  // must exist

                                                repeat
                                                    // Transitlager sollen nur angezeigt werden, wenn es eine "Transfer Route" gibt.
                                                    // D.h. inaktive Transitlager werden übersprungen
                                                    if CheckLocation(Location_LT) then
                                                        if CheckIfItemHasInventoryEx(
                                                            InventoryMatrixFilter_PT,
                                                            Item_LT."No.",
                                                            '',
                                                            '',
                                                            Location_LT.Code,
                                                            TempBETFNItemVariantStructureColour.GetVariantFilter())
                                                        then begin
                                                            if ShowPurchase_P then
                                                                CreatePurchaseLine(
                                                                    Location_LT.Code,
                                                                    InventoryMatrix_PT,
                                                                    CopyStr(InventoryMatrixFilter_PT.GetFilter("Date Filter Purchase"), 1, 30),
                                                                    NextLineNo_P,
                                                                    Sizes_L,
                                                                    TempBETFNItemVariantStructureColour,
                                                                    CurrSizeLineNo_G);

                                                            if ShowSale_P then
                                                                CreateSalesLine(
                                                                    Location_LT.Code,
                                                                    InventoryMatrix_PT,
                                                                    CopyStr(InventoryMatrixFilter_PT.GetFilter("Date Filter Sales"), 1, 30),
                                                                    NextLineNo_P,
                                                                    Sizes_L,
                                                                    TempBETFNItemVariantStructureColour,
                                                                    CurrSizeLineNo_G);

                                                            if ShowInventory_P then begin
                                                                Clear(DateBuffer_L);
                                                                if InventoryMatrixFilter_PT.GetFilter("Date Filter Inventory") <> '' then
                                                                    DateBuffer_L := InventoryMatrixFilter_PT.GetRangeMax("Date Filter Inventory");

                                                                CreateInventoryLine(
                                                                    Location_LT.Code,
                                                                    InventoryMatrix_PT,
                                                                    DateBuffer_L,
                                                                    NextLineNo_P,
                                                                    Sizes_L,
                                                                    Location_LT."BET FN Attached To Company",
                                                                    InventoryMatrixFilter_PT,
                                                                    TempBETFNItemVariantStructureColour,
                                                                    CurrSizeLineNo_G);
                                                            end;

                                                            if ShowKeepInStockQty_P then
                                                                CreateKeepInStockQtyLine(
                                                                    Location_LT.Code,
                                                                    InventoryMatrix_PT,
                                                                    NextLineNo_P,
                                                                    Sizes_L,
                                                                    TempBETFNItemVariantStructureColour,
                                                                    CurrSizeLineNo_G);

                                                            if ShowPurchaseOrder_P then
                                                                CreatePurchaseOrderLine(
                                                                    Location_LT.Code,
                                                                    InventoryMatrix_PT,
                                                                    CopyStr(InventoryMatrixFilter_PT.GetFilter("Date Filter Purchase Order"), 1, 30),
                                                                    NextLineNo_P,
                                                                    Sizes_L,
                                                                    TempBETFNItemVariantStructureColour,
                                                                    CurrSizeLineNo_G);

                                                            if ShowSalesOrder_P then
                                                                CreateSalesOrderLine(
                                                                    Location_LT.Code,
                                                                    InventoryMatrix_PT,
                                                                    CopyStr(InventoryMatrixFilter_PT.GetFilter("Date Filter Sales Order"), 1, 30),
                                                                    NextLineNo_P,
                                                                    Sizes_L,
                                                                    TempBETFNItemVariantStructureColour,
                                                                    CurrSizeLineNo_G);

                                                            if ShowWhsShipment_P then
                                                                CreateWhsShipLine(
                                                                    Location_LT.Code,
                                                                    InventoryMatrix_PT,
                                                                    CopyStr(InventoryMatrixFilter_PT.GetFilter("Date Filter Whs. Shipment"), 1, 30),
                                                                    NextLineNo_P,
                                                                    Sizes_L,
                                                                    TempBETFNItemVariantStructureColour,
                                                                    CurrSizeLineNo_G);
                                                        end;
                                                until Location_LT.Next() = 0;

                                                CreateEmptyLine(Item_LT."No.", TempBETFNItemVariantStructureSizeRun."Size Run Code", InventoryMatrix_PT, NextLineNo_P);
                                            end;
                                        until TempBETFNItemVariantStructureColour.Next() = 0;
                                    end;
                                end;
                            until TempBETFNItemVariantStructureSizeRun.Next() = 0;
                    end;
        until Item_LT.Next() = 0;
        Window_L.Close();
    end;

    [Obsolete('#33436: replaced by CreateSizeLine with SizeRunCode parameter', '25.1')]
    procedure CreateSizeLine(Item_PT: Record Item; SizeRunsAssigned_PT: Record "BET FN Size Runs Assigned"; var InventoryMatrix_PT: Record "BET FN Inventory Matrix"; var NextLineNo_P: Integer; var Sizes_P: array[40] of Code[10])
    var
        SizesAssigned_LT: Record "BET FN Sizes Assigned";
        ItemVariant_LT: Record "Item Variant";
        RecRef_L: RecordRef;
        FieldRef_L: FieldRef;
        Count_L: Integer;
        SizeRunTxt: Label 'Size Run';
        VariantsTxt: Label 'Variant(s)';
    begin
        NextLineNo_P := NextLineNo_P + 10000;
        InventoryMatrix_PT.Init();
        InventoryMatrix_PT."Line No." := NextLineNo_P;
        InventoryMatrix_PT.Insert();
        InventoryMatrix_PT."Item No." := Item_PT."No.";
        InventoryMatrix_PT."Line Type" := InventoryMatrix_PT."Line Type"::Size;
        if Item_PT."BET FN Identification Nos Type" = Item_PT."BET FN Identification Nos Type"::Default then begin
            InventoryMatrix_PT."Size Run" := '';
            InventoryMatrix_PT.Text := VariantsTxt;

            RecRef_L.GetTable(InventoryMatrix_PT);

            ItemVariant_LT.Reset();
            ItemVariant_LT.SetCurrentKey("Item No.");
            ItemVariant_LT.SetRange("Item No.", Item_PT."No.");
            if ItemVariant_LT.Find('-') then
                repeat
                    Count_L := Count_L + 1;
                    FieldRef_L := RecRef_L.Field(InventoryMatrix_PT.FieldNo("Field 1") - 1 + Count_L);
                    FieldRef_L.Value(ItemVariant_LT.Code);
                    Sizes_P[Count_L] := ItemVariant_LT.Code;
                until ItemVariant_LT.Next() = 0;
            RecRef_L.Modify();
        end else begin
            InventoryMatrix_PT."Size Run" := SizeRunsAssigned_PT."Size Run";
            InventoryMatrix_PT.Text := SizeRunTxt + ' ' + SizeRunsAssigned_PT."Size Run";
            InventoryMatrix_PT."Item Description" := Item_PT.Description;
            InventoryMatrix_PT.Modify();

            SizesAssigned_LT.Reset();
            SizesAssigned_LT.SetCurrentKey("Size Run", Sequence);
            SizesAssigned_LT.SetRange("Size Run", SizeRunsAssigned_PT."Size Run");
            if SizesAssigned_LT.Find('-') then begin
                RecRef_L.GetTable(InventoryMatrix_PT);
                repeat
                    Count_L := Count_L + 1;
                    FieldRef_L := RecRef_L.Field(InventoryMatrix_PT.FieldNo("Field 1") - 1 + Count_L);
                    FieldRef_L.Value(SizesAssigned_LT.Size);
                    Sizes_P[Count_L] := SizesAssigned_LT.Size;
                until (SizesAssigned_LT.Next() = 0) or (Count_L = 40);
                RecRef_L.Modify();
            end;
        end;
    end;

    procedure CreateSizeLine(Item: Record Item; SizeRunCode: Code[10]; var TempBETFNInventoryMatrix: Record "BET FN Inventory Matrix" temporary; var NextLineNo: Integer; var Sizes: array[40] of Code[10])
    var
        BETFNSizesAssigned: Record "BET FN Sizes Assigned";
        ItemVariant: Record "Item Variant";
        RecRef: RecordRef;
        FieldRef: FieldRef;
        Count: Integer;
        SizeRunLbl: Label 'Size Run';
        VariantsLbl: Label 'Variant(s)';
    begin
        NextLineNo := NextLineNo + 10000;
        TempBETFNInventoryMatrix.Init();
        TempBETFNInventoryMatrix."Line No." := NextLineNo;
        TempBETFNInventoryMatrix.Insert();
        TempBETFNInventoryMatrix."Item No." := Item."No.";
        TempBETFNInventoryMatrix."Line Type" := TempBETFNInventoryMatrix."Line Type"::Size;

        if Item."BET FN Identification Nos Type" = Item."BET FN Identification Nos Type"::Default then begin
            TempBETFNInventoryMatrix."Size Run" := '';
            TempBETFNInventoryMatrix.Text := VariantsLbl;

            RecRef.GetTable(TempBETFNInventoryMatrix);

            ItemVariant.Reset();
            ItemVariant.SetCurrentKey("Item No.");
            ItemVariant.SetRange("Item No.", Item."No.");

            if not ItemVariant.Find('-') then
                exit;

            repeat
                Count += 1;
                FieldRef := RecRef.Field(TempBETFNInventoryMatrix.FieldNo("Field 1") - 1 + Count);
                FieldRef.Value(ItemVariant.Code);
                Sizes[Count] := ItemVariant.Code;
            until (ItemVariant.Next() = 0) or (Count = 40);

            RecRef.Modify();
        end else begin
            TempBETFNInventoryMatrix."Size Run" := SizeRunCode;
            TempBETFNInventoryMatrix.Text := SizeRunLbl + ' ' + SizeRunCode;
            TempBETFNInventoryMatrix."Item Description" := Item.Description;
            TempBETFNInventoryMatrix.Modify();

            BETFNSizesAssigned.Reset();
            BETFNSizesAssigned.SetCurrentKey("Size Run", Sequence);
            BETFNSizesAssigned.SetRange("Size Run", SizeRunCode);
            BETFNSizesAssigned.SetLoadFields(Size);

            if not BETFNSizesAssigned.FindSet(false) then
                exit;

            RecRef.GetTable(TempBETFNInventoryMatrix);

            repeat
                Count += 1;
                FieldRef := RecRef.Field(TempBETFNInventoryMatrix.FieldNo("Field 1") - 1 + Count);
                FieldRef.Value(BETFNSizesAssigned.Size);
                Sizes[Count] := BETFNSizesAssigned.Size;
            until (BETFNSizesAssigned.Next() = 0) or (Count = 40);

            RecRef.Modify();
        end;
    end;

    procedure CreateInventoryLine(ItemNo_P: Code[20]; Colour_P: Code[35]; SizeRun_P: Code[10]; LocationCode_P: Code[10]; var InventoryMatrix_PT: Record "BET FN Inventory Matrix"; Datefilter_P: Date; var NextLineNo_P: Integer; Sizes_P: array[40] of Code[10]; Company_P: Text[30]; var InventoryMatrixFilter_PT: Record "BET FN Inventory Matrix")
    var
        ColoursAssigned_LT: Record "BET FN Colours Assigned";
        Company_LT: Record Company;
        Item_LT: Record Item;
        ItemVariant_LT: Record "Item Variant";
        Location_LT: Record Location;
        ValueEntry_LT: Record "Value Entry";
        RecRef_L: RecordRef;
        FieldRef_L: FieldRef;
        CheckCompanyInLocationFilter_L: Boolean;
        OldFieldValue_L: Decimal;
        QtyBuffer_L: Decimal;
        i_L: Integer;
    begin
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
        InventoryMatrix_PT.Text := CopyStr(InventoryMatrix_PT.Colour + '  ' + InventoryMatrix_PT."Colour Description", 1, 50);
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
    end;

    procedure CreateInventoryLine(LocationCode: Code[10]; var BETFNInventoryMatrix: Record "BET FN Inventory Matrix"; DateFilter: Date; var NextLineNo: Integer; Sizes: array[40] of Code[10]; CompanyName: Text[30]; var BETFNInventoryMatrixFilter: Record "BET FN Inventory Matrix"; var TempBETFNItemVariantStructure: Record "BET FN Item Variant Structure" temporary; SizeLineNo: Integer)
    var
        BETFNColoursAssigned: Record "BET FN Colours Assigned";
        Company: Record Company;
        Item: Record Item;
        ItemVariant: Record "Item Variant";
        Location: Record Location;
        ValueEntry: Record "Value Entry";
        TempBETFNItemVariantStructureSize: Record "BET FN Item Variant Structure" temporary;
        RecRef: RecordRef;
        FieldRef: FieldRef;
        CheckCompanyInLocationFilter: Boolean;
        OldFieldValue: Decimal;
        QtyBuffer: Decimal;
        idx: Integer;
        DoCalculate: Boolean;
    begin
        NextLineNo := NextLineNo + 10000;

        BETFNInventoryMatrix.Reset();
        BETFNInventoryMatrix.Init();
        BETFNInventoryMatrix."Line No." := NextLineNo;
        BETFNInventoryMatrix.Insert();

        BETFNInventoryMatrix."Item No." := TempBETFNItemVariantStructure."Item No.";
        BETFNInventoryMatrix.Colour := TempBETFNItemVariantStructure."Colour Code";

        Item.SetLoadFields("No. 2", Description, "BET FN Identification Nos Type");
        Item.Get(BETFNInventoryMatrix."Item No.");
        BETFNInventoryMatrix."Item No. 2" := Item."No. 2";

        BETFNColoursAssigned.SetLoadFields("Colour Description");
        if BETFNColoursAssigned.Get(BETFNInventoryMatrix."Item No.", BETFNInventoryMatrix.Colour) then
            BETFNInventoryMatrix."Colour Description" := BETFNColoursAssigned."Colour Description";

        BETFNInventoryMatrix."Line Type" := BETFNInventoryMatrix."Line Type"::Inventory;
        BETFNInventoryMatrix."Size Run" := TempBETFNItemVariantStructure."Size Run Code";
        BETFNInventoryMatrix."Location Code" := LocationCode;

        if LocationCode <> '' then begin
            Location.SetLoadFields(Name, "BET FN Attached To Company");

            if Location.Get(LocationCode) then
                BETFNInventoryMatrix."Location Name" := Location.Name;
        end;

        BETFNInventoryMatrix."Item Description" := Item.Description;
        BETFNInventoryMatrix.Text := CopyStr(BETFNInventoryMatrix.Colour + '  ' + BETFNInventoryMatrix."Colour Description", 1, 50);
        BETFNInventoryMatrix."Size Line No." := SizeLineNo;
        BETFNInventoryMatrix.Modify();

        RecRef.GetTable(BETFNInventoryMatrix);

        // set Company Filter by Location
        CheckCompanyInLocationFilter := false;

        if CompanyName = '' then begin
            if LocationCode = '' then begin
                if BETFNInventoryMatrixFilter.GetFilter("Location Filter") <> '' then begin
                    Location.Reset();
                    Location.SetCurrentKey("BET FN Attached To Company");
                    Location.SetFilter(Code, BETFNInventoryMatrixFilter.GetFilter("Location Filter"));
                    Location.SetRange("BET FN Attached To Company", '');
                    // if one location is not attached - all companies must be checked
                    CheckCompanyInLocationFilter := Location.IsEmpty();
                end;
                // else all Companies
            end else
                if Location."BET FN Attached To Company" <> '' then
                    Company.SetFilter(Name, Location."BET FN Attached To Company");
            // else all Companies
        end else
            Company.SetRange(Name, CompanyName);

        TempBETFNItemVariantStructureSize.Copy(TempBETFNItemVariantStructure, true);

        // calculate Values per Company
        if Company.FindSet(false) then
            repeat
                if CalculateThisCompany(Company.Name, BETFNInventoryMatrixFilter, CheckCompanyInLocationFilter) then begin
                    ValueEntry.Reset();

                    if ValueEntry.ChangeCompany(Company.Name) then begin
                        ValueEntry.SetCurrentKey("Item No.", "Posting Date", "Item Ledger Entry Type", "Entry Type", "Variance Type", "Item Charge No.", "Location Code", "Variant Code", "Global Dimension 1 Code", "Global Dimension 2 Code", "Source Type", "Source No.");
                        ValueEntry.SetRange("Item No.", TempBETFNItemVariantStructure."Item No.");

                        if LocationCode = '' then           // wg. Zahlen für Gesamtunternehmen
                            ValueEntry.SetFilter("Location Code", BETFNInventoryMatrixFilter.GetFilter("Location Filter"))
                        else
                            ValueEntry.SetRange("Location Code", LocationCode);

                        if DateFilter <> 0D then
                            ValueEntry.SetFilter("Posting Date", '..%1', DateFilter);

                        for idx := 1 to ArrayLen(Sizes) do
                            if Sizes[idx] <> '' then begin
                                DoCalculate := false;

                                if Item."BET FN Identification Nos Type" = Item."BET FN Identification Nos Type"::Default then begin
                                    ValueEntry.SetRange("Variant Code", Sizes[idx]);
                                    DoCalculate := true;
                                end else begin
                                    TempBETFNItemVariantStructureSize.Reset();
                                    TempBETFNItemVariantStructureSize.SetRange("Item No.", TempBETFNItemVariantStructure."Item No.");
                                    TempBETFNItemVariantStructureSize.SetRange("Size Run Code", TempBETFNItemVariantStructure."Size Run Code");
                                    TempBETFNItemVariantStructureSize.SetRange("Colour Code", TempBETFNItemVariantStructure."Colour Code");
                                    TempBETFNItemVariantStructureSize.SetRange("Size Code", Sizes[idx]);
                                    TempBETFNItemVariantStructureSize.SetRange(Type, TempBETFNItemVariantStructureSize.Type::Size);

                                    if TempBETFNItemVariantStructureSize.FindFirst() then begin
                                        ValueEntry.SetFilter("Variant Code", TempBETFNItemVariantStructureSize.GetVariantFilter());
                                        DoCalculate := true;
                                    end;
                                end;

                                if DoCalculate then begin
                                    ValueEntry.CalcSums("Item Ledger Entry Quantity");

                                    FieldRef := RecRef.Field(BETFNInventoryMatrix.FieldNo("Field 1") + idx - 1);
                                    if ValueEntry."Item Ledger Entry Quantity" <> 0 then begin
                                        if Format(FieldRef.Value()) = '' then
                                            OldFieldValue := 0
                                        else
                                            Evaluate(OldFieldValue, Format(FieldRef.Value()));

                                        FieldRef.Value(Format(OldFieldValue + ValueEntry."Item Ledger Entry Quantity"));

                                        QtyBuffer := QtyBuffer + ValueEntry."Item Ledger Entry Quantity";
                                    end;
                                end;
                            end;

                        if Item."BET FN Identification Nos Type" = Item."BET FN Identification Nos Type"::Default then begin
                            ItemVariant.Reset();
                            ItemVariant.SetCurrentKey("Item No.");
                            ItemVariant.SetRange("Item No.", Item."No.");

                            if ItemVariant.IsEmpty() then begin
                                ValueEntry.CalcSums("Item Ledger Entry Quantity");

                                FieldRef := RecRef.Field(BETFNInventoryMatrix.FieldNo("Field 1"));

                                if ValueEntry."Item Ledger Entry Quantity" <> 0 then begin
                                    if Format(FieldRef.Value()) = '' then
                                        OldFieldValue := 0
                                    else
                                        Evaluate(OldFieldValue, Format(FieldRef.Value()));
                                    FieldRef.Value(Format(OldFieldValue + ValueEntry."Item Ledger Entry Quantity"));
                                    QtyBuffer := QtyBuffer + ValueEntry."Item Ledger Entry Quantity";
                                end;
                            end;
                        end;
                    end;
                end;
            until Company.Next() = 0;

        FieldRef := RecRef.Field(BETFNInventoryMatrix.FieldNo("Total Quantity"));
        FieldRef.Value(QtyBuffer);
        RecRef.Modify();
    end;

    procedure CreateSalesLine(ItemNo_P: Code[20];
        Colour_P: Code[35];
        SizeRun_P: Code[10];
        Location_P: Code[10]; var
                                  InventoryMatrix_PT: Record "BET FN Inventory Matrix";
                                  Datefilter_P: Text[30];

    var
        NextLineNo_P: Integer;
        Sizes_P: array[40] of Code[10])
    var
        ColoursAssigned_LT: Record "BET FN Colours Assigned";
        Item_LT: Record Item;
        ItemVariant_LT: Record "Item Variant";
        Location_LT: Record Location;
        ValueEntry_LT: Record "Value Entry";
        RecRef_L: RecordRef;
        FieldRef_L: FieldRef;
        QtyBuffer_L: Decimal;
        i_L: Integer;
    begin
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
        if Location_LT.Get(Location_P) then
            InventoryMatrix_PT."Location Name" := Location_LT.Name;
        InventoryMatrix_PT."Item Description" := Item_LT.Description;
        InventoryMatrix_PT.Text := CopyStr(InventoryMatrix_PT.Colour + '  ' + InventoryMatrix_PT."Colour Description", 1, 50);
        InventoryMatrix_PT."Size Line No." := CurrSizeLineNo_G;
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

    procedure CreateSalesLine(LocationCode: Code[10]; var BETFNInventoryMatrix: Record "BET FN Inventory Matrix"; DateFilter: Text[30]; var NextLineNo: Integer; Sizes: array[40] of Code[10]; var TempBETFNItemVariantStructure: Record "BET FN Item Variant Structure" temporary; SizeLineNo: Integer)
    var
        BETFNColoursAssigned: Record "BET FN Colours Assigned";
        Item: Record Item;
        ItemVariant: Record "Item Variant";
        Location: Record Location;
        ValueEntry: Record "Value Entry";
        TempBETFNItemVariantStructureSize: Record "BET FN Item Variant Structure" temporary;
        RecRef: RecordRef;
        FieldRef: FieldRef;
        QtyBuffer: Decimal;
        idx: Integer;
        DoCalculate: Boolean;
    begin
        ValueEntry.Reset();
        ValueEntry.SetCurrentKey("Item No.", "Posting Date", "Item Ledger Entry Type", "Entry Type", "Variance Type", "Item Charge No.", "Location Code", "Variant Code", "Global Dimension 1 Code", "Global Dimension 2 Code", "Source Type", "Source No.");
        ValueEntry.SetRange("Item Ledger Entry Type", ValueEntry."Item Ledger Entry Type"::Sale);
        ValueEntry.SetRange("Item No.", TempBETFNItemVariantStructure."Item No.");

        if LocationCode <> '' then  // Zahlen für Gesamtunternehmen
            ValueEntry.SetRange("Location Code", LocationCode);

        ValueEntry.SetFilter("Posting Date", DateFilter);

        NextLineNo := NextLineNo + 10000;

        BETFNInventoryMatrix.Reset();
        BETFNInventoryMatrix.Init();
        BETFNInventoryMatrix."Line No." := NextLineNo;
        BETFNInventoryMatrix.Insert();

        BETFNInventoryMatrix."Item No." := TempBETFNItemVariantStructure."Item No.";
        BETFNInventoryMatrix.Colour := TempBETFNItemVariantStructure."Colour Code";

        Item.SetLoadFields("No. 2", Description, "BET FN Identification Nos Type");
        Item.Get(BETFNInventoryMatrix."Item No.");

        BETFNInventoryMatrix."Item No. 2" := Item."No. 2";

        BETFNColoursAssigned.SetLoadFields("Colour Description");

        if BETFNColoursAssigned.Get(BETFNInventoryMatrix."Item No.", BETFNInventoryMatrix.Colour) then
            BETFNInventoryMatrix."Colour Description" := BETFNColoursAssigned."Colour Description";

        BETFNInventoryMatrix."Line Type" := BETFNInventoryMatrix."Line Type"::Sale;
        BETFNInventoryMatrix."Size Run" := TempBETFNItemVariantStructure."Size Run Code";
        BETFNInventoryMatrix."Location Code" := LocationCode;

        if LocationCode <> '' then begin
            Location.SetLoadFields(Name);

            if Location.Get(LocationCode) then
                BETFNInventoryMatrix."Location Name" := Location.Name;
        end;

        BETFNInventoryMatrix."Item Description" := Item.Description;
        BETFNInventoryMatrix.Text := CopyStr(BETFNInventoryMatrix.Colour + '  ' + BETFNInventoryMatrix."Colour Description", 1, MaxStrLen(BETFNInventoryMatrix.Text));
        BETFNInventoryMatrix."Size Line No." := SizeLineNo;
        BETFNInventoryMatrix.Modify();

        RecRef.GetTable(BETFNInventoryMatrix);

        TempBETFNItemVariantStructureSize.Copy(TempBETFNItemVariantStructure, true);

        QtyBuffer := 0;

        for idx := 1 to ArrayLen(Sizes) do
            if Sizes[idx] <> '' then begin
                DoCalculate := false;

                if Item."BET FN Identification Nos Type" = Item."BET FN Identification Nos Type"::Default then begin
                    ValueEntry.SetRange("Variant Code", Sizes[idx]);
                    DoCalculate := true;
                end else begin
                    TempBETFNItemVariantStructureSize.Reset();
                    TempBETFNItemVariantStructureSize.SetRange("Item No.", TempBETFNItemVariantStructure."Item No.");
                    TempBETFNItemVariantStructureSize.SetRange("Size Run Code", TempBETFNItemVariantStructure."Size Run Code");
                    TempBETFNItemVariantStructureSize.SetRange("Colour Code", TempBETFNItemVariantStructure."Colour Code");
                    TempBETFNItemVariantStructureSize.SetRange("Size Code", Sizes[idx]);
                    TempBETFNItemVariantStructureSize.SetRange(Type, TempBETFNItemVariantStructureSize.Type::Size);

                    if TempBETFNItemVariantStructureSize.FindFirst() then begin
                        ValueEntry.SetFilter("Variant Code", TempBETFNItemVariantStructureSize.GetVariantFilter());
                        DoCalculate := true;
                    end;
                end;

                if DoCalculate then begin
                    ValueEntry.CalcSums("Item Ledger Entry Quantity");

                    FieldRef := RecRef.Field(BETFNInventoryMatrix.FieldNo("Field 1") + idx - 1);

                    if ValueEntry."Item Ledger Entry Quantity" <> 0 then begin
                        FieldRef.Value(Format(ValueEntry."Item Ledger Entry Quantity"));
                        QtyBuffer := QtyBuffer + ValueEntry."Item Ledger Entry Quantity";
                    end;
                end;
            end;

        if Item."BET FN Identification Nos Type" = Item."BET FN Identification Nos Type"::Default then begin
            ItemVariant.Reset();
            ItemVariant.SetCurrentKey("Item No.");
            ItemVariant.SetRange("Item No.", TempBETFNItemVariantStructure."Item No.");

            if ItemVariant.IsEmpty() then begin
                ValueEntry.CalcSums("Item Ledger Entry Quantity");
                FieldRef := RecRef.Field(BETFNInventoryMatrix.FieldNo("Field 1"));

                if ValueEntry."Item Ledger Entry Quantity" <> 0 then begin
                    FieldRef.Value(Format(ValueEntry."Item Ledger Entry Quantity"));
                    QtyBuffer := QtyBuffer + (ValueEntry."Item Ledger Entry Quantity");
                end;
            end;
        end;

        FieldRef := RecRef.Field(BETFNInventoryMatrix.FieldNo("Total Quantity"));
        FieldRef.Value(QtyBuffer);
        RecRef.Modify();
    end;

    procedure CreatePurchaseLine(ItemNo_P: Code[20]; Colour_P: Code[35]; SizeRun_P: Code[10]; Location_P: Code[10]; var InventoryMatrix_PT: Record "BET FN Inventory Matrix"; Datefilter_P: Text[30]; var NextLineNo_P: Integer; Sizes_P: array[40] of Code[10])
    var
        ColoursAssigned_LT: Record "BET FN Colours Assigned";
        Item_LT: Record Item;
        ItemVariant_LT: Record "Item Variant";
        Location_LT: Record Location;
        ValueEntry_LT: Record "Value Entry";
        RecRef_L: RecordRef;
        FieldRef_L: FieldRef;
        QtyBuffer_L: Decimal;
        i_L: Integer;
    begin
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
        if Location_LT.Get(Location_P) then
            InventoryMatrix_PT."Location Name" := Location_LT.Name;
        InventoryMatrix_PT."Item Description" := Item_LT.Description;
        InventoryMatrix_PT.Text := CopyStr(InventoryMatrix_PT.Colour + '  ' + InventoryMatrix_PT."Colour Description", 1, 50);
        InventoryMatrix_PT."Size Line No." := CurrSizeLineNo_G;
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

    procedure CreatePurchaseLine(LocationCode: Code[10]; var BETFNInventoryMatrix: Record "BET FN Inventory Matrix"; DateFilter: Text[30]; var NextLineNo: Integer; Sizes: array[40] of Code[10]; var TempBETFNItemVariantStructure: Record "BET FN Item Variant Structure" temporary; SizeLineNo: Integer)
    var
        BETFNColoursAssigned: Record "BET FN Colours Assigned";
        Item: Record Item;
        ItemVariant: Record "Item Variant";
        Location: Record Location;
        ValueEntry: Record "Value Entry";
        TempBETFNItemVariantStructureSize: Record "BET FN Item Variant Structure" temporary;
        RecRef: RecordRef;
        FieldRef: FieldRef;
        QtyBuffer: Decimal;
        idx: Integer;
        DoCalculate: Boolean;
    begin
        ValueEntry.Reset();
        ValueEntry.SetCurrentKey("Item No.", "Posting Date", "Item Ledger Entry Type", "Entry Type", "Variance Type", "Item Charge No.", "Location Code", "Variant Code", "Global Dimension 1 Code", "Global Dimension 2 Code", "Source Type", "Source No.");
        ValueEntry.SetRange("Item Ledger Entry Type", ValueEntry."Item Ledger Entry Type"::Purchase);
        ValueEntry.SetRange("Item No.", TempBETFNItemVariantStructure."Item No.");

        if LocationCode <> '' then  // Zahlen für Gesamtunternehmen
            ValueEntry.SetRange("Location Code", LocationCode);

        ValueEntry.SetFilter("Posting Date", DateFilter);

        NextLineNo := NextLineNo + 10000;
        BETFNInventoryMatrix.Reset();
        BETFNInventoryMatrix.Init();
        BETFNInventoryMatrix."Line No." := NextLineNo;
        BETFNInventoryMatrix.Insert();

        BETFNInventoryMatrix."Item No." := TempBETFNItemVariantStructure."Item No.";
        BETFNInventoryMatrix.Colour := TempBETFNItemVariantStructure."Colour Code";

        Item.SetLoadFields("No. 2", Description, "BET FN Identification Nos Type");
        Item.Get(BETFNInventoryMatrix."Item No.");
        BETFNInventoryMatrix."Item No. 2" := Item."No. 2";

        BETFNColoursAssigned.SetLoadFields("Colour Description");

        if BETFNColoursAssigned.Get(BETFNInventoryMatrix."Item No.", BETFNInventoryMatrix.Colour) then
            BETFNInventoryMatrix."Colour Description" := BETFNColoursAssigned."Colour Description";

        BETFNInventoryMatrix."Line Type" := BETFNInventoryMatrix."Line Type"::Purchase;
        BETFNInventoryMatrix."Size Run" := TempBETFNItemVariantStructure."Size Run Code";
        BETFNInventoryMatrix."Location Code" := LocationCode;

        if LocationCode <> '' then begin
            Location.SetLoadFields(Name);

            if Location.Get(LocationCode) then
                BETFNInventoryMatrix."Location Name" := Location.Name;
        end;

        BETFNInventoryMatrix."Item Description" := Item.Description;
        BETFNInventoryMatrix.Text := CopyStr(BETFNInventoryMatrix.Colour + '  ' + BETFNInventoryMatrix."Colour Description", 1, 50);
        BETFNInventoryMatrix."Size Line No." := SizeLineNo;
        BETFNInventoryMatrix.Modify();

        RecRef.GetTable(BETFNInventoryMatrix);

        TempBETFNItemVariantStructureSize.Copy(TempBETFNItemVariantStructure, true);

        QtyBuffer := 0;

        for idx := 1 to ArrayLen(Sizes) do
            if Sizes[idx] <> '' then begin
                DoCalculate := false;

                if Item."BET FN Identification Nos Type" = Item."BET FN Identification Nos Type"::Default then begin
                    ValueEntry.SetRange("Variant Code", Sizes[idx]);
                    DoCalculate := true;
                end else begin
                    TempBETFNItemVariantStructureSize.Reset();
                    TempBETFNItemVariantStructureSize.SetRange("Item No.", TempBETFNItemVariantStructure."Item No.");
                    TempBETFNItemVariantStructureSize.SetRange("Size Run Code", TempBETFNItemVariantStructure."Size Run Code");
                    TempBETFNItemVariantStructureSize.SetRange("Colour Code", TempBETFNItemVariantStructure."Colour Code");
                    TempBETFNItemVariantStructureSize.SetRange("Size Code", Sizes[idx]);
                    TempBETFNItemVariantStructureSize.SetRange(Type, TempBETFNItemVariantStructureSize.Type::Size);

                    if TempBETFNItemVariantStructureSize.FindFirst() then begin
                        ValueEntry.SetFilter("Variant Code", TempBETFNItemVariantStructureSize.GetVariantFilter());
                        DoCalculate := true;
                    end;
                end;

                if DoCalculate then begin
                    ValueEntry.CalcSums("Item Ledger Entry Quantity");

                    FieldRef := RecRef.Field(BETFNInventoryMatrix.FieldNo("Field 1") + idx - 1);

                    if ValueEntry."Item Ledger Entry Quantity" <> 0 then begin
                        FieldRef.Value(Format(ValueEntry."Item Ledger Entry Quantity"));
                        QtyBuffer := QtyBuffer + (ValueEntry."Item Ledger Entry Quantity");
                    end;
                end;
            end;

        if Item."BET FN Identification Nos Type" = Item."BET FN Identification Nos Type"::Default then begin
            ItemVariant.Reset();
            ItemVariant.SetCurrentKey("Item No.");
            ItemVariant.SetRange("Item No.", TempBETFNItemVariantStructure."Item No.");

            if ItemVariant.IsEmpty() then begin
                ValueEntry.CalcSums("Item Ledger Entry Quantity");
                FieldRef := RecRef.Field(BETFNInventoryMatrix.FieldNo("Field 1"));

                if ValueEntry."Item Ledger Entry Quantity" <> 0 then begin
                    FieldRef.Value(Format(ValueEntry."Item Ledger Entry Quantity"));
                    QtyBuffer := QtyBuffer + (ValueEntry."Item Ledger Entry Quantity");
                end;
            end;
        end;

        FieldRef := RecRef.Field(BETFNInventoryMatrix.FieldNo("Total Quantity"));
        FieldRef.Value(QtyBuffer);
        RecRef.Modify();
    end;

    procedure CreateSalesOrderLine(ItemNo_P: Code[20]; Colour_P: Code[35]; SizeRun_P: Code[10]; Location_P: Code[10]; var InventoryMatrix_PT: Record "BET FN Inventory Matrix"; Datefilter_P: Text[30]; var NextLineNo_P: Integer; Sizes_P: array[40] of Code[10])
    var
        ColoursAssigned_LT: Record "BET FN Colours Assigned";
        Item_LT: Record Item;
        ItemVariant_LT: Record "Item Variant";
        Location_LT: Record Location;
        SalesLine_LT: Record "Sales Line";
        RecRef_L: RecordRef;
        FieldRef_L: FieldRef;
        QtyBuffer_L: Decimal;
        i_L: Integer;
    begin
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
        if Location_LT.Get(Location_P) then
            InventoryMatrix_PT."Location Name" := Location_LT.Name;
        InventoryMatrix_PT."Item Description" := Item_LT.Description;
        InventoryMatrix_PT.Text := CopyStr(InventoryMatrix_PT.Colour + '  ' + InventoryMatrix_PT."Colour Description", 1, 50);
        InventoryMatrix_PT."Size Line No." := CurrSizeLineNo_G;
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

    procedure CreateSalesOrderLine(LocationCode: Code[10]; var BETFNInventoryMatrix: Record "BET FN Inventory Matrix"; DateFilter: Text[30]; var NextLineNo: Integer; Sizes: array[40] of Code[10]; var TempBETFNItemVariantStructure: Record "BET FN Item Variant Structure" temporary; SizeLineNo: Integer)
    var
        BETFNColoursAssigned: Record "BET FN Colours Assigned";
        Item: Record Item;
        ItemVariant: Record "Item Variant";
        Location: Record Location;
        SalesLine: Record "Sales Line";
        TempBETFNItemVariantStructureSize: Record "BET FN Item Variant Structure" temporary;
        RecRef: RecordRef;
        FieldRef: FieldRef;
        QtyBuffer: Decimal;
        idx: Integer;
        DoCalculate: Boolean;
    begin
        SalesLine.Reset();
        SalesLine.SetCurrentKey("No.", "Variant Code", "Location Code", "Document Type", Type, "Document No.", "Drop Shipment", "Shipment Date", "Line No.");
        SalesLine.SetRange("Document Type", SalesLine."Document Type"::Order);
        SalesLine.SetRange(Type, SalesLine.Type::Item);
        SalesLine.SetRange("No.", TempBETFNItemVariantStructure."Item No.");

        if LocationCode <> '' then  // wg. Zahlen für Gesamtunternehmen
            SalesLine.SetRange("Location Code", LocationCode);

        if DateFilter <> '' then
            SalesLine.SetFilter("Shipment Date", DateFilter);

        NextLineNo := NextLineNo + 10000;

        BETFNInventoryMatrix.Reset();
        BETFNInventoryMatrix.Init();
        BETFNInventoryMatrix."Line No." := NextLineNo;
        BETFNInventoryMatrix.Insert();

        BETFNInventoryMatrix."Item No." := TempBETFNItemVariantStructure."Item No.";
        BETFNInventoryMatrix.Colour := TempBETFNItemVariantStructure."Colour Code";

        Item.SetLoadFields("No. 2", Description, "BET FN Identification Nos Type");
        Item.Get(BETFNInventoryMatrix."Item No.");
        BETFNInventoryMatrix."Item No. 2" := Item."No. 2";

        BETFNColoursAssigned.SetLoadFields("Colour Description");

        if BETFNColoursAssigned.Get(BETFNInventoryMatrix."Item No.", BETFNInventoryMatrix.Colour) then
            BETFNInventoryMatrix."Colour Description" := BETFNColoursAssigned."Colour Description";

        BETFNInventoryMatrix."Line Type" := BETFNInventoryMatrix."Line Type"::"Sales Order";
        BETFNInventoryMatrix."Size Run" := TempBETFNItemVariantStructure."Size Run Code";
        BETFNInventoryMatrix."Location Code" := LocationCode;

        if LocationCode <> '' then begin
            Location.SetLoadFields(Name);

            if Location.Get(LocationCode) then
                BETFNInventoryMatrix."Location Name" := Location.Name;
        end;

        BETFNInventoryMatrix."Item Description" := Item.Description;
        BETFNInventoryMatrix.Text := CopyStr(BETFNInventoryMatrix.Colour + '  ' + BETFNInventoryMatrix."Colour Description", 1, 50);
        BETFNInventoryMatrix."Size Line No." := SizeLineNo;
        BETFNInventoryMatrix.Modify();

        RecRef.GetTable(BETFNInventoryMatrix);

        TempBETFNItemVariantStructureSize.Copy(TempBETFNItemVariantStructure, true);

        for idx := 1 to ArrayLen(Sizes) do
            if Sizes[idx] <> '' then begin
                DoCalculate := false;

                if Item."BET FN Identification Nos Type" = Item."BET FN Identification Nos Type"::Default then begin
                    SalesLine.SetRange("Variant Code", Sizes[idx]);
                    DoCalculate := true;
                end else begin
                    TempBETFNItemVariantStructureSize.Reset();
                    TempBETFNItemVariantStructureSize.SetRange("Item No.", TempBETFNItemVariantStructure."Item No.");
                    TempBETFNItemVariantStructureSize.SetRange("Size Run Code", TempBETFNItemVariantStructure."Size Run Code");
                    TempBETFNItemVariantStructureSize.SetRange("Colour Code", TempBETFNItemVariantStructure."Colour Code");
                    TempBETFNItemVariantStructureSize.SetRange("Size Code", Sizes[idx]);
                    TempBETFNItemVariantStructureSize.SetRange(Type, TempBETFNItemVariantStructureSize.Type::Size);

                    if TempBETFNItemVariantStructureSize.FindFirst() then begin
                        SalesLine.SetFilter("Variant Code", TempBETFNItemVariantStructureSize.GetVariantFilter());
                        DoCalculate := true;
                    end;
                end;

                if DoCalculate then begin
                    SalesLine.CalcSums("Outstanding Qty. (Base)");

                    FieldRef := RecRef.Field(BETFNInventoryMatrix.FieldNo("Field 1") + idx - 1);

                    if SalesLine."Outstanding Qty. (Base)" <> 0 then begin
                        FieldRef.Value(Format(SalesLine."Outstanding Qty. (Base)"));
                        QtyBuffer := QtyBuffer + (SalesLine."Outstanding Qty. (Base)");
                    end;
                end;
            end;

        if Item."BET FN Identification Nos Type" = Item."BET FN Identification Nos Type"::Default then begin
            ItemVariant.Reset();
            ItemVariant.SetCurrentKey("Item No.", Code);
            ItemVariant.SetRange("Item No.", TempBETFNItemVariantStructure."Item No.");

            if ItemVariant.IsEmpty() then begin
                SalesLine.CalcSums("Outstanding Qty. (Base)");
                FieldRef := RecRef.Field(BETFNInventoryMatrix.FieldNo("Field 1"));

                if SalesLine."Outstanding Qty. (Base)" <> 0 then begin
                    FieldRef.Value(Format(SalesLine."Outstanding Qty. (Base)"));
                    QtyBuffer := QtyBuffer + (SalesLine."Outstanding Qty. (Base)");
                end;
            end;
        end;

        FieldRef := RecRef.Field(BETFNInventoryMatrix.FieldNo("Total Quantity"));
        FieldRef.Value(QtyBuffer);
        RecRef.Modify();
    end;

    procedure CreatePurchaseOrderLine(ItemNo_P: Code[20]; Colour_P: Code[35]; SizeRun_P: Code[10]; Location_P: Code[10]; var InventoryMatrix_PT: Record "BET FN Inventory Matrix"; Datefilter_P: Text[30]; var NextLineNo_P: Integer; Sizes_P: array[40] of Code[10])
    var
        ColoursAssigned_LT: Record "BET FN Colours Assigned";
        Item_LT: Record Item;
        ItemVariant_LT: Record "Item Variant";
        Location_LT: Record Location;
        PurchaseLine_LT: Record "Purchase Line";
        RecRef_L: RecordRef;
        FieldRef_L: FieldRef;
        QtyBuffer_L: Decimal;
        i_L: Integer;
    begin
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
        if Location_LT.Get(Location_P) then
            InventoryMatrix_PT."Location Name" := Location_LT.Name;
        InventoryMatrix_PT."Item Description" := Item_LT.Description;
        InventoryMatrix_PT.Text := CopyStr(InventoryMatrix_PT.Colour + '  ' + InventoryMatrix_PT."Colour Description", 1, 50);
        InventoryMatrix_PT."Size Line No." := CurrSizeLineNo_G;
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

    procedure CreatePurchaseOrderLine(LocationCode: Code[10]; var BETFNInventoryMatrix: Record "BET FN Inventory Matrix"; DateFilter: Text[30]; var NextLineNo: Integer; Sizes: array[40] of Code[10]; var TempBETFNItemVariantStructure: Record "BET FN Item Variant Structure" temporary; SizeLineNo: Integer)
    var
        BETFNColoursAssigned: Record "BET FN Colours Assigned";
        Item: Record Item;
        ItemVariant: Record "Item Variant";
        Location: Record Location;
        PurchaseLine: Record "Purchase Line";
        TempBETFNItemVariantStructureSize: Record "BET FN Item Variant Structure" temporary;
        RecRef: RecordRef;
        FieldRef: FieldRef;
        QtyBuffer: Decimal;
        idx: Integer;
        DoCalculate: Boolean;
    begin
        PurchaseLine.Reset();
        PurchaseLine.SetCurrentKey("No.", "Variant Code", "Drop Shipment", "Location Code", "Expected Receipt Date", Type, "Document No.", "Document Type", "Line No.");
        PurchaseLine.SetRange("Document Type", PurchaseLine."Document Type"::Order);
        PurchaseLine.SetRange(Type, PurchaseLine.Type::Item);
        PurchaseLine.SetRange("No.", TempBETFNItemVariantStructure."Item No.");

        if LocationCode <> '' then  // wg. Zahlen für Gesamtunternehmen
            PurchaseLine.SetRange("Location Code", LocationCode);

        PurchaseLine.SetFilter("Expected Receipt Date", DateFilter);

        NextLineNo := NextLineNo + 10000;

        BETFNInventoryMatrix.Reset();
        BETFNInventoryMatrix.Init();
        BETFNInventoryMatrix."Line No." := NextLineNo;
        BETFNInventoryMatrix.Insert();

        BETFNInventoryMatrix."Item No." := TempBETFNItemVariantStructure."Item No.";
        BETFNInventoryMatrix.Colour := TempBETFNItemVariantStructure."Colour Code";

        Item.SetLoadFields("No. 2", Description, "BET FN Identification Nos Type");
        Item.Get(BETFNInventoryMatrix."Item No.");
        BETFNInventoryMatrix."Item No. 2" := Item."No. 2";

        BETFNColoursAssigned.SetLoadFields("Colour Description");

        if BETFNColoursAssigned.Get(BETFNInventoryMatrix."Item No.", BETFNInventoryMatrix.Colour) then
            BETFNInventoryMatrix."Colour Description" := BETFNColoursAssigned."Colour Description";

        BETFNInventoryMatrix."Line Type" := BETFNInventoryMatrix."Line Type"::"Purch. Order";
        BETFNInventoryMatrix."Size Run" := TempBETFNItemVariantStructure."Size Run Code";
        BETFNInventoryMatrix."Location Code" := LocationCode;

        if LocationCode <> '' then begin
            Location.SetLoadFields(Name);

            if Location.Get(LocationCode) then
                BETFNInventoryMatrix."Location Name" := Location.Name;
        end;

        BETFNInventoryMatrix."Item Description" := Item.Description;
        BETFNInventoryMatrix.Text := CopyStr(BETFNInventoryMatrix.Colour + '  ' + BETFNInventoryMatrix."Colour Description", 1, 50);
        BETFNInventoryMatrix."Size Line No." := SizeLineNo;
        BETFNInventoryMatrix.Modify();

        RecRef.GetTable(BETFNInventoryMatrix);
        TempBETFNItemVariantStructureSize.Copy(TempBETFNItemVariantStructure, true);

        for idx := 1 to ArrayLen(Sizes) do
            if Sizes[idx] <> '' then begin
                DoCalculate := false;

                if Item."BET FN Identification Nos Type" = Item."BET FN Identification Nos Type"::Default then begin
                    PurchaseLine.SetRange("Variant Code", Sizes[idx]);
                    DoCalculate := true;
                end else begin
                    TempBETFNItemVariantStructureSize.Reset();
                    TempBETFNItemVariantStructureSize.SetRange("Item No.", TempBETFNItemVariantStructure."Item No.");
                    TempBETFNItemVariantStructureSize.SetRange("Size Run Code", TempBETFNItemVariantStructure."Size Run Code");
                    TempBETFNItemVariantStructureSize.SetRange("Colour Code", TempBETFNItemVariantStructure."Colour Code");
                    TempBETFNItemVariantStructureSize.SetRange("Size Code", Sizes[idx]);
                    TempBETFNItemVariantStructureSize.SetRange(Type, TempBETFNItemVariantStructureSize.Type::Size);

                    if TempBETFNItemVariantStructureSize.FindFirst() then begin
                        PurchaseLine.SetFilter("Variant Code", TempBETFNItemVariantStructureSize.GetVariantFilter());
                        DoCalculate := true;
                    end;
                end;

                if DoCalculate then begin
                    PurchaseLine.CalcSums("Outstanding Qty. (Base)");

                    FieldRef := RecRef.Field(BETFNInventoryMatrix.FieldNo("Field 1") + idx - 1);

                    if PurchaseLine."Outstanding Qty. (Base)" <> 0 then begin
                        FieldRef.Value(Format(PurchaseLine."Outstanding Qty. (Base)"));
                        QtyBuffer := QtyBuffer + (PurchaseLine."Outstanding Qty. (Base)");
                    end;
                end;
            end;

        if Item."BET FN Identification Nos Type" = Item."BET FN Identification Nos Type"::Default then begin
            ItemVariant.Reset();
            ItemVariant.SetCurrentKey("Item No.", Code);
            ItemVariant.SetRange("Item No.", TempBETFNItemVariantStructure."Item No.");

            if ItemVariant.IsEmpty() then begin
                PurchaseLine.CalcSums("Outstanding Qty. (Base)");
                FieldRef := RecRef.Field(BETFNInventoryMatrix.FieldNo("Field 1"));

                if PurchaseLine."Outstanding Qty. (Base)" <> 0 then begin
                    FieldRef.Value(Format(PurchaseLine."Outstanding Qty. (Base)"));
                    QtyBuffer := QtyBuffer + (PurchaseLine."Outstanding Qty. (Base)");
                end;
            end;
        end;

        FieldRef := RecRef.Field(BETFNInventoryMatrix.FieldNo("Total Quantity"));
        FieldRef.Value(QtyBuffer);
        RecRef.Modify();
    end;

    procedure CreateWhsShipLine(ItemNo_P: Code[20]; Colour_P: Code[35]; SizeRun_P: Code[10]; Location_P: Code[10]; var InventoryMatrix_PT: Record "BET FN Inventory Matrix"; Datefilter_P: Text[30]; var NextLineNo_P: Integer; Sizes_P: array[40] of Code[10])
    var
        ColoursAssigned_LT: Record "BET FN Colours Assigned";
        Item_LT: Record Item;
        ItemVariant_LT: Record "Item Variant";
        Location_LT: Record Location;
        WarehouseShipmentLine_LT: Record "Warehouse Shipment Line";
        RecRef_L: RecordRef;
        FieldRef_L: FieldRef;
        QtyBuffer_L: Decimal;
        i_L: Integer;
    begin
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
        InventoryMatrix_PT.Text := CopyStr(InventoryMatrix_PT.Colour + '  ' + InventoryMatrix_PT."Colour Description", 1, 50);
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

    procedure CreateWhsShipLine(LocationCode: Code[10]; var BETFNInventoryMatrix: Record "BET FN Inventory Matrix"; DateFilter: Text[30]; var NextLineNo: Integer; Sizes: array[40] of Code[10]; var TempBETFNItemVariantStructure: Record "BET FN Item Variant Structure" temporary; SizeLineNo: Integer)
    var
        BETFNColoursAssigned: Record "BET FN Colours Assigned";
        Item: Record Item;
        ItemVariant: Record "Item Variant";
        Location: Record Location;
        WarehouseShipmentLine: Record "Warehouse Shipment Line";
        TempBETFNItemVariantStructureSize: Record "BET FN Item Variant Structure" temporary;
        RecRef: RecordRef;
        FieldRef: FieldRef;
        QtyBuffer: Decimal;
        idx: Integer;
        DoCalculate: Boolean;
    begin
        WarehouseShipmentLine.Reset();
        WarehouseShipmentLine.SetCurrentKey("Item No.", "Location Code", "Variant Code");
        WarehouseShipmentLine.SetRange("Item No.", TempBETFNItemVariantStructure."Item No.");

        if LocationCode <> '' then  // Zahlen für Gesamtunternehmen
            WarehouseShipmentLine.SetRange("Location Code", LocationCode);

        if DateFilter <> '' then
            WarehouseShipmentLine.SetFilter("Shipment Date", DateFilter);

        NextLineNo := NextLineNo + 10000;

        BETFNInventoryMatrix.Reset();
        BETFNInventoryMatrix.Init();
        BETFNInventoryMatrix."Line No." := NextLineNo;
        BETFNInventoryMatrix.Insert();

        BETFNInventoryMatrix."Item No." := TempBETFNItemVariantStructure."Item No.";
        BETFNInventoryMatrix.Colour := TempBETFNItemVariantStructure."Colour Code";

        Item.SetLoadFields("No. 2", Description, "BET FN Identification Nos Type");
        Item.Get(BETFNInventoryMatrix."Item No.");
        BETFNInventoryMatrix."Item No. 2" := Item."No. 2";

        BETFNColoursAssigned.SetLoadFields("Colour Description");

        if BETFNColoursAssigned.Get(BETFNInventoryMatrix."Item No.", BETFNInventoryMatrix.Colour) then
            BETFNInventoryMatrix."Colour Description" := BETFNColoursAssigned."Colour Description";

        BETFNInventoryMatrix."Line Type" := BETFNInventoryMatrix."Line Type"::"Whs.Shipment";
        BETFNInventoryMatrix."Size Run" := TempBETFNItemVariantStructure."Size Run Code";
        BETFNInventoryMatrix."Location Code" := LocationCode;

        if LocationCode <> '' then begin
            Location.SetLoadFields(Name);

            if Location.Get(LocationCode) then
                BETFNInventoryMatrix."Location Name" := Location.Name;
        end;

        BETFNInventoryMatrix."Item Description" := Item.Description;
        BETFNInventoryMatrix.Text := CopyStr(BETFNInventoryMatrix.Colour + '  ' + BETFNInventoryMatrix."Colour Description", 1, 50);
        BETFNInventoryMatrix."Size Line No." := SizeLineNo;
        BETFNInventoryMatrix.Modify();

        RecRef.GetTable(BETFNInventoryMatrix);
        TempBETFNItemVariantStructureSize.Copy(TempBETFNItemVariantStructure, true);

        for idx := 1 to ArrayLen(Sizes) do
            if Sizes[idx] <> '' then begin
                DoCalculate := false;

                if Item."BET FN Identification Nos Type" = Item."BET FN Identification Nos Type"::Default then begin
                    WarehouseShipmentLine.SetRange("Variant Code", Sizes[idx]);
                    DoCalculate := true;
                end else begin
                    TempBETFNItemVariantStructureSize.Reset();
                    TempBETFNItemVariantStructureSize.SetRange("Item No.", TempBETFNItemVariantStructure."Item No.");
                    TempBETFNItemVariantStructureSize.SetRange("Size Run Code", TempBETFNItemVariantStructure."Size Run Code");
                    TempBETFNItemVariantStructureSize.SetRange("Colour Code", TempBETFNItemVariantStructure."Colour Code");
                    TempBETFNItemVariantStructureSize.SetRange("Size Code", Sizes[idx]);
                    TempBETFNItemVariantStructureSize.SetRange(Type, TempBETFNItemVariantStructureSize.Type::Size);

                    if TempBETFNItemVariantStructureSize.FindFirst() then begin
                        WarehouseShipmentLine.SetFilter("Variant Code", TempBETFNItemVariantStructureSize.GetVariantFilter());
                        DoCalculate := true;
                    end;
                end;

                if DoCalculate then begin
                    WarehouseShipmentLine.CalcSums("Qty. Outstanding (Base)");

                    FieldRef := RecRef.Field(BETFNInventoryMatrix.FieldNo("Field 1") + idx - 1);

                    if WarehouseShipmentLine."Qty. Outstanding (Base)" <> 0 then begin
                        FieldRef.Value(Format(WarehouseShipmentLine."Qty. Outstanding (Base)"));
                        QtyBuffer := QtyBuffer + WarehouseShipmentLine."Qty. Outstanding (Base)";
                    end;
                end;
            end;

        if Item."BET FN Identification Nos Type" = Item."BET FN Identification Nos Type"::Default then begin
            ItemVariant.Reset();
            ItemVariant.SetCurrentKey("Item No.");
            ItemVariant.SetRange("Item No.", Item."No.");

            if ItemVariant.IsEmpty() then begin
                WarehouseShipmentLine.CalcSums("Qty. Outstanding (Base)");

                FieldRef := RecRef.Field(BETFNInventoryMatrix.FieldNo("Field 1"));
                if WarehouseShipmentLine."Qty. Outstanding (Base)" <> 0 then begin
                    FieldRef.Value(Format(WarehouseShipmentLine."Qty. Outstanding (Base)"));
                    QtyBuffer := QtyBuffer + (WarehouseShipmentLine."Qty. Outstanding (Base)");
                end;
            end;
        end;

        FieldRef := RecRef.Field(BETFNInventoryMatrix.FieldNo("Total Quantity"));
        FieldRef.Value(QtyBuffer);
        RecRef.Modify();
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
        if SizeRun_P <> '' then
            InventoryMatrix_PT."Size Line No." := CurrSizeLineNo_G;
        InventoryMatrix_PT.Insert();
    end;

    procedure CreateKeepInStockQtyLine(ItemNo_P: Code[20]; Colour_P: Code[35]; SizeRun_P: Code[10]; Location_P: Code[10]; var InventoryMatrix_PT: Record "BET FN Inventory Matrix"; var InventoryMatrixFilter_PT: Record "BET FN Inventory Matrix"; var NextLineNo_P: Integer; Sizes_P: array[40] of Code[10])
    var
        ColoursAssigned_LT: Record "BET FN Colours Assigned";
        BETFNFashionSetup: Record "BET FN Fashion Setup";
        KeepInStockQty_LT: Record "BET FN Keep In Stock Qties";
        Item_LT: Record Item;
        ItemVariant_LT: Record "Item Variant";
        Location_LT: Record Location;
        RecRef_L: RecordRef;
        FieldRef_L: FieldRef;
        QtyBuffer_L: Decimal;
        i_L: Integer;
    begin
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
        if Location_LT.Get(Location_P) then
            InventoryMatrix_PT."Location Name" := Location_LT.Name;
        InventoryMatrix_PT."Item Description" := Item_LT.Description;
        InventoryMatrix_PT.Text := CopyStr(InventoryMatrix_PT.Colour + '  ' + InventoryMatrix_PT."Colour Description", 1, 50);
        InventoryMatrix_PT."Size Line No." := CurrSizeLineNo_G;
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
    end;

    procedure CreateKeepInStockQtyLine(LocationCode: Code[10]; var BETFNInventoryMatrix: Record "BET FN Inventory Matrix"; var NextLineNo: Integer; Sizes: array[40] of Code[10]; var TempBETFNItemVariantStructure: Record "BET FN Item Variant Structure" temporary; SizeLineNo: Integer)
    var
        BETFNColoursAssigned: Record "BET FN Colours Assigned";
        BETFNFashionSetup: Record "BET FN Fashion Setup";
        BETFNKeepInStockQties: Record "BET FN Keep In Stock Qties";
        Item: Record Item;
        ItemVariant: Record "Item Variant";
        Location: Record Location;
        TempBETFNItemVariantStructureSize: Record "BET FN Item Variant Structure" temporary;
        BETFNHelpersSetup: Codeunit "BET FN Helpers - Setup";
        RecRef: RecordRef;
        FieldRef: FieldRef;
        QtyBuffer: Decimal;
        idx: Integer;
        DoCalculate: Boolean;
    begin
        NextLineNo := NextLineNo + 10000;

        BETFNInventoryMatrix.Reset();
        BETFNInventoryMatrix.Init();
        BETFNInventoryMatrix."Line No." := NextLineNo;
        BETFNInventoryMatrix.Insert();

        BETFNHelpersSetup.GetFashionSetup(BETFNFashionSetup);

        BETFNInventoryMatrix."Item No." := TempBETFNItemVariantStructure."Item No.";
        BETFNInventoryMatrix.Colour := TempBETFNItemVariantStructure."Colour Code";

        Item.SetLoadFields("No. 2", Description, "BET FN Identification Nos Type");
        Item.Get(BETFNInventoryMatrix."Item No.");
        BETFNInventoryMatrix."Item No. 2" := Item."No. 2";

        BETFNColoursAssigned.SetLoadFields("Colour Description");

        if BETFNColoursAssigned.Get(BETFNInventoryMatrix."Item No.", BETFNInventoryMatrix.Colour) then
            BETFNInventoryMatrix."Colour Description" := BETFNColoursAssigned."Colour Description";

        BETFNInventoryMatrix."Line Type" := BETFNInventoryMatrix."Line Type"::"Keep in Stock Quantities";
        BETFNInventoryMatrix."Size Run" := TempBETFNItemVariantStructure."Size Run Code";
        BETFNInventoryMatrix."Location Code" := LocationCode;

        if LocationCode <> '' then begin
            Location.SetLoadFields(Name);

            if Location.Get(LocationCode) then
                BETFNInventoryMatrix."Location Name" := Location.Name;
        end;

        BETFNInventoryMatrix."Item Description" := Item.Description;
        BETFNInventoryMatrix.Text := CopyStr(BETFNInventoryMatrix.Colour + '  ' + BETFNInventoryMatrix."Colour Description", 1, 50);
        BETFNInventoryMatrix."Size Line No." := SizeLineNo;
        BETFNInventoryMatrix.Modify();

        BETFNKeepInStockQties.Reset();
        BETFNKeepInStockQties.SetCurrentKey("Item No.", "Variant Code", "Location Code", "Starting Date");
        BETFNKeepInStockQties.SetRange("Item No.", BETFNInventoryMatrix."Item No.");
        BETFNKeepInStockQties.SetRange("Location Code", LocationCode);
        BETFNKeepInStockQties.SetFilter("Keep in Stock Quantity", '>%1', 0);
        BETFNKeepInStockQties.SetFilter("Starting Date", '..%1', WorkDate());
        BETFNKeepInStockQties.SetFilter("Ending Date", '%1..|%2', WorkDate(), 0D);
        BETFNKeepInStockQties.SetLoadFields("Keep in Stock Quantity");

        RecRef.GetTable(BETFNInventoryMatrix);

        TempBETFNItemVariantStructureSize.Copy(TempBETFNItemVariantStructure, true);

        for idx := 1 to ArrayLen(Sizes) do
            if Sizes[idx] <> '' then begin
                DoCalculate := false;

                if Item."BET FN Identification Nos Type" = Item."BET FN Identification Nos Type"::Default then begin
                    BETFNKeepInStockQties.SetRange("Variant Code", Sizes[idx]);
                    DoCalculate := true;
                end else begin
                    TempBETFNItemVariantStructureSize.Reset();
                    TempBETFNItemVariantStructureSize.SetRange("Item No.", TempBETFNItemVariantStructure."Item No.");
                    TempBETFNItemVariantStructureSize.SetRange("Size Run Code", TempBETFNItemVariantStructure."Size Run Code");
                    TempBETFNItemVariantStructureSize.SetRange("Colour Code", TempBETFNItemVariantStructure."Colour Code");
                    TempBETFNItemVariantStructureSize.SetRange("Size Code", Sizes[idx]);
                    TempBETFNItemVariantStructureSize.SetRange(Type, TempBETFNItemVariantStructureSize.Type::Size);

                    if TempBETFNItemVariantStructureSize.FindFirst() then begin
                        BETFNKeepInStockQties.SetFilter("Variant Code", TempBETFNItemVariantStructureSize.GetVariantFilter());
                        DoCalculate := true;
                    end;
                end;

                if DoCalculate then begin
                    if BETFNKeepInStockQties.FindLast() then begin
                        FieldRef := RecRef.Field(BETFNInventoryMatrix.FieldNo("Field 1") + idx - 1);
                        FieldRef.Value(Format(BETFNKeepInStockQties."Keep in Stock Quantity"));
                        QtyBuffer := QtyBuffer + (BETFNKeepInStockQties."Keep in Stock Quantity");
                    end;
                end else begin
                    FieldRef := RecRef.Field(BETFNInventoryMatrix.FieldNo("Field 1") + idx - 1);
                    FieldRef.Value(Format(BETFNFashionSetup."Symb. Invalid Variants Matrix"));
                end;
            end else begin
                FieldRef := RecRef.Field(BETFNInventoryMatrix.FieldNo("Field 1") + idx - 1);
                FieldRef.Value(Format(BETFNFashionSetup."Symb. Invalid Variants Matrix"));
            end;

        if Item."BET FN Identification Nos Type" = Item."BET FN Identification Nos Type"::Default then begin
            ItemVariant.Reset();
            ItemVariant.SetCurrentKey("Item No.", Code);
            ItemVariant.SetRange("Item No.", TempBETFNItemVariantStructure."Item No.");

            if ItemVariant.IsEmpty() then
                if BETFNKeepInStockQties.Get(ItemVariant."Item No.", '', LocationCode, BETFNInventoryMatrix."Start Date Keep in Stock Qty.") and (BETFNKeepInStockQties."Keep in Stock Quantity" <> 0) then begin
                    FieldRef := RecRef.Field(BETFNInventoryMatrix.FieldNo("Field 1"));
                    FieldRef.Value(Format(BETFNKeepInStockQties."Keep in Stock Quantity"));
                    QtyBuffer := QtyBuffer + (BETFNKeepInStockQties."Keep in Stock Quantity");
                end;
        end;

        FieldRef := RecRef.Field(BETFNInventoryMatrix.FieldNo("Total Quantity"));
        FieldRef.Value(QtyBuffer);
        RecRef.Modify();
    end;

    procedure WriteKeepInStockQty(var InventoryMatrix: Record "BET FN Inventory Matrix"; var InventoryMatrixFilter: Record "BET FN Inventory Matrix"; SetConfirm: Boolean)
    var
        TempBETFNInventoryMatrix: Record "BET FN Inventory Matrix" temporary;
        BETFNKeepInStockQties: Record "BET FN Keep In Stock Qties";
        Item: Record Item;
        ItemVariant: Record "Item Variant";
        ConfirmManagement: Codeunit "Confirm Management";
        RecordRef: RecordRef;
        FieldRef: FieldRef;
        IsHandled: Boolean;
        Sizes: array[40] of Code[10];
        DecimalBuffer: Decimal;
        Dialog: Dialog;
        Count: Integer;
        CountDialog_L: Integer;
        i: Integer;
        Index: Integer;
        SaveKeepInStockQst: Label 'Save the keep in stock quantities?';
        SaveKeepInStockQuantitiesLbl: Label 'Save the keep in stock quantities @1@@@@@@@@@@@@@@@@@@@@';
    begin
        OnBeforeWriteKeepInStockQty(InventoryMatrix, InventoryMatrixFilter, SetConfirm, IsHandled);
        if IsHandled then
            exit;

        if SetConfirm then
            if not ConfirmManagement.GetResponse(SaveKeepInStockQst, false) then
                exit;
        TempBETFNInventoryMatrix.Reset();
        TempBETFNInventoryMatrix.DeleteAll();
        InventoryMatrix.Reset();
        if InventoryMatrix.FindSet() then
            repeat
                TempBETFNInventoryMatrix.Init();
                TempBETFNInventoryMatrix := InventoryMatrix;
                TempBETFNInventoryMatrix.Insert();
            until InventoryMatrix.Next() = 0;

        InventoryMatrix.Reset();
        InventoryMatrix.SetRange("Line Type", InventoryMatrix."Line Type"::"Keep in Stock Quantities");
        if InventoryMatrix.FindSet() then begin
            Dialog.Open(SaveKeepInStockQuantitiesLbl);
            CountDialog_L := InventoryMatrix.Count();
            repeat
                Index := Index + 1;
                Count := 0;
                Dialog.Update(1, Round(Index / CountDialog_L * 10000, 1));

                TempBETFNInventoryMatrix.Get(InventoryMatrix."Line No.");
                GetSizes(TempBETFNInventoryMatrix, TempBETFNInventoryMatrix."Item No.", TempBETFNInventoryMatrix."Size Run", Sizes);
                RecordRef.GetTable(InventoryMatrix);

                for i := InventoryMatrix.FieldNo(InventoryMatrix."Field 1") to
                            InventoryMatrix.FieldNo(InventoryMatrix."Field 40") do begin
                    Count := Count + 1;
                    Item.Get(InventoryMatrix."Item No.");
                    if Item."BET FN Identification Nos Type" = Item."BET FN Identification Nos Type"::Default then begin
                        ItemVariant.Reset();
                        ItemVariant.SetCurrentKey("Item No.", Code);
                        ItemVariant.SetRange("Item No.", InventoryMatrix."Item No.");
                        ItemVariant.SetRange(Code, Sizes[Count]);
                    end else begin
                        ItemVariant.Reset();
                        ItemVariant.SetCurrentKey("Item No.", "BET FN Size Run", "BET FN Size", "BET FN Colour");
                        ItemVariant.SetRange("Item No.", InventoryMatrix."Item No.");
                        ItemVariant.SetRange("BET FN Size Run", InventoryMatrix."Size Run");
                        ItemVariant.SetRange("BET FN Size", Sizes[Count]);
                        ItemVariant.SetRange("BET FN Colour", InventoryMatrix.Colour);
                    end;
                    if ItemVariant.FindFirst() then begin
                        DecimalBuffer := 0;
                        FieldRef := RecordRef.Field(InventoryMatrix.FieldNo("Field 1") + Count - 1);

                        if Evaluate(DecimalBuffer, Format(FieldRef.Value())) then begin
                            // Create new KeepInStockQty line
                            if not BETFNKeepInStockQties.Get(ItemVariant."Item No.", ItemVariant.Code, InventoryMatrix."Location Code", InventoryMatrixFilter."Start Date Keep in Stock Qty.") then begin
                                BETFNKeepInStockQties.Init();
                                BETFNKeepInStockQties.Validate("Item No.", ItemVariant."Item No.");
                                BETFNKeepInStockQties.Validate("Variant Code", ItemVariant.Code);
                                BETFNKeepInStockQties.Validate("Location Code", InventoryMatrix."Location Code");
                                BETFNKeepInStockQties.Validate("Starting Date", InventoryMatrixFilter."Start Date Keep in Stock Qty.");

                                if InventoryMatrixFilter."Ending Date Keep in Stock Qty." <> 0D then
                                    BETFNKeepInStockQties."Ending Date" := InventoryMatrixFilter."Ending Date Keep in Stock Qty.";

                                OnBeforeCreateKeepInStockQty(BETFNKeepInStockQties, InventoryMatrix, InventoryMatrixFilter);
                                BETFNKeepInStockQties.Insert(true);

                                SetEndingDateOnExistingKeepInStockQtyLines(BETFNKeepInStockQties);
                            end;
                            // Update Qty
                            if BETFNKeepInStockQties."Keep in Stock Quantity" <> DecimalBuffer then begin
                                BETFNKeepInStockQties."Keep in Stock Quantity" := DecimalBuffer;
                                BETFNKeepInStockQties.Modify();

                                if BETFNKeepInStockQties."Keep in Stock Quantity" = 0 then
                                    BETFNKeepInStockQties.Delete();
                            end;
                            // Update Ending Date
                            if BETFNKeepInStockQties."Ending Date" <> InventoryMatrixFilter."Ending Date Keep in Stock Qty." then begin
                                BETFNKeepInStockQties."Ending Date" := InventoryMatrixFilter."Ending Date Keep in Stock Qty.";
                                BETFNKeepInStockQties.Modify();
                            end;
                        end
                    end;
                end;

                if Item."BET FN Identification Nos Type" = Item."BET FN Identification Nos Type"::Default then begin
                    Clear(ItemVariant);
                    ItemVariant.SetCurrentKey("Item No.", Code);
                    ItemVariant.SetRange("Item No.", InventoryMatrix."Item No.");
                    if ItemVariant.IsEmpty() then begin
                        DecimalBuffer := 0;
                        FieldRef := RecordRef.Field(InventoryMatrix.FieldNo("Field 1"));

                        if Evaluate(DecimalBuffer, Format(FieldRef.Value())) and (DecimalBuffer <> 0)
                        then begin
                            if not BETFNKeepInStockQties.Get('', InventoryMatrix."Item No.", InventoryMatrix."Location Code")
                            then begin
                                BETFNKeepInStockQties.Init();
                                BETFNKeepInStockQties."Item No." := InventoryMatrix."Item No.";
                                BETFNKeepInStockQties."Variant Code" := '';
                                BETFNKeepInStockQties."Location Code" := InventoryMatrix."Location Code";

                                OnBeforeCreateKeepInStockQty2(BETFNKeepInStockQties, InventoryMatrix, InventoryMatrixFilter);
                                BETFNKeepInStockQties.Insert(true);
                            end;

                            BETFNKeepInStockQties."Keep in Stock Quantity" := DecimalBuffer;
                            BETFNKeepInStockQties.Modify();
                        end else
                            if BETFNKeepInStockQties.Get(InventoryMatrix."Item No.", '', InventoryMatrix."Location Code", 0D) then
                                BETFNKeepInStockQties.Delete(true);
                    end;
                end;
            until InventoryMatrix.Next() = 0;
            Dialog.Close();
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
        Count_L: Integer;
        i_L: Integer;
        LineNoBuffer_L: Integer;
    begin
        LineNoBuffer_L := InventoryMatrix_PT."Line No.";
        InventoryMatrix_PT.Reset();
        InventoryMatrix_PT.SetRange("Line Type", InventoryMatrix_PT."Line Type"::Size);
        InventoryMatrix_PT.SetRange("Item No.", ItemNo_P);
        InventoryMatrix_PT.SetRange("Size Run", SizeRun_P);
        InventoryMatrix_PT.FindFirst();
        RecRef_L.GetTable(InventoryMatrix_PT);
        for i_L := InventoryMatrix_PT.FieldNo(InventoryMatrix_PT."Field 1") to
                    InventoryMatrix_PT.FieldNo(InventoryMatrix_PT."Field 40") do begin
            Count_L := Count_L + 1;
            FieldRef_L := RecRef_L.Field(InventoryMatrix_PT.FieldNo("Field 1") + Count_L - 1);
            Sizes_P[Count_L] := Format(FieldRef_L.Value());
        end;

        InventoryMatrix_PT.Reset();
        InventoryMatrix_PT.Get(LineNoBuffer_L);
    end;

    procedure FieldKeepInStockQtyIsEditable(var InventoryMatrixRec_PT: Record "BET FN Inventory Matrix"; var InventoryMatrix_PT: Record "BET FN Inventory Matrix"; FieldNo_P: Integer): Boolean
    var
        Item_LT: Record Item;
        ItemVariant_LT: Record "Item Variant";
        IsEditable: Boolean;
        IsHandled: Boolean;
        Sizes_L: array[40] of Code[10];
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

            ItemVariant_LT.SetRange(Code, Sizes_L[FieldNo_P - (InventoryMatrix_PT.FieldNo("Field 1") - 1)]);

        end else begin
            ItemVariant_LT.Reset();
            ItemVariant_LT.SetCurrentKey("Item No.", "BET FN Size Run", "BET FN Size", "BET FN Colour");
            ItemVariant_LT.SetRange("Item No.", InventoryMatrixRec_PT."Item No.");
            ItemVariant_LT.SetRange("BET FN Size Run", InventoryMatrixRec_PT."Size Run");
            ItemVariant_LT.SetRange("BET FN Size", Sizes_L[FieldNo_P - (InventoryMatrix_PT.FieldNo("Field 1") - 1)]);
            ItemVariant_LT.SetRange("BET FN Colour", InventoryMatrixRec_PT.Colour);
        end;

        if not ItemVariant_LT.IsEmpty() then
            exit(true)
        else
            exit(false);
    end;

    procedure SetItemsWithInventoryOnly(ItemsWithInventoryOnly_P: Boolean)
    begin
        ItemsWithInventoryOnly_G := ItemsWithInventoryOnly_P;
    end;

#pragma warning disable AL0432
    [Obsolete('#33436: replaced by CheckIfItemHasInventory with VariantFilter parameter', '25.1')]
    procedure CheckIfItemHasInventory(var InventoryMatrixFilter_PT: Record "BET FN Inventory Matrix"; ItemNo_P: Code[20]; Colour_P: Code[35]; SizeRun_P: Code[10]; LocationCode_P: Code[10]): Boolean
    var
        Company_LT: Record Company;
        Location_LT: Record Location;
        CheckCompanyInLocationFilter_L: Boolean;
    begin
        if not ItemsWithInventoryOnly_G then
            exit(true);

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
    end;

    [Obsolete('#37147: replaced by CheckIfItemHasInventoryEx with VariantFilter Text parameter', '25.4')]
    procedure CheckIfItemHasInventory(var InventoryMatrixFilter_PT: Record "BET FN Inventory Matrix"; ItemNo_P: Code[20]; Colour_P: Code[35]; SizeRun_P: Code[10]; LocationCode_P: Code[10]; VariantFilter: Code[2048]): Boolean
    var
        Company_LT: Record Company;
        Location_LT: Record Location;
        CheckCompanyInLocationFilter_L: Boolean;
    begin
        if not ItemsWithInventoryOnly_G then
            exit(true);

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
                    if CheckIfCompanyItemHasInventory(InventoryMatrixFilter_PT, ItemNo_P, Colour_P, SizeRun_P, LocationCode_P, Company_LT.Name, VariantFilter) then
                        exit(true);

            until Company_LT.Next() = 0;
        exit(false);
    end;
#pragma warning restore AL0432

    procedure CheckIfItemHasInventoryEx(var InventoryMatrixFilter_PT: Record "BET FN Inventory Matrix"; ItemNo_P: Code[20]; Colour_P: Code[35]; SizeRun_P: Code[10]; LocationCode_P: Code[10]; VariantFilter: Text): Boolean
    var
        Company_LT: Record Company;
        Location_LT: Record Location;
        CheckCompanyInLocationFilter_L: Boolean;
    begin
        if not ItemsWithInventoryOnly_G then
            exit(true);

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
                    if CheckIfCompanyItemHasInventory(InventoryMatrixFilter_PT, ItemNo_P, Colour_P, SizeRun_P, LocationCode_P, Company_LT.Name, VariantFilter) then
                        exit(true);

            until Company_LT.Next() = 0;
        exit(false);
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

#pragma warning disable AL0432
    procedure CreateMatrixForStandardItem(var Item_PT: Record Item; var NextLineNo_P: Integer; var InventoryMatrixFilter_PT: Record "BET FN Inventory Matrix"; var InventoryMatrix_PT: Record "BET FN Inventory Matrix"; ShowInventory_P: Boolean; ShowSale_P: Boolean; ShowPurchase_P: Boolean; ShowSalesOrder_P: Boolean; ShowPurchaseOrder_P: Boolean; ShowKeepInStockQty_P: Boolean)
    var
        SizeRunsAssigned_LT: Record "BET FN Size Runs Assigned";
        Location_LT: Record Location;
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
                                   CopyStr(InventoryMatrixFilter_PT.GetFilter("Date Filter Purchase"), 1, 30), NextLineNo_P, Sizes_L);

            if ShowSale_P then
                CreateSalesLine(Item_PT."No.", '', '', '', InventoryMatrix_PT,
                                CopyStr(InventoryMatrixFilter_PT.GetFilter("Date Filter Sales"), 1, 30), NextLineNo_P, Sizes_L);

            if ShowInventory_P then begin
                Clear(DateBuffer_L);
                if InventoryMatrixFilter_PT.GetFilter("Date Filter Inventory") <> '' then
                    DateBuffer_L := InventoryMatrixFilter_PT.GetRangeMax("Date Filter Inventory");
                CreateInventoryLine(Item_PT."No.", '', '', '', InventoryMatrix_PT, DateBuffer_L, NextLineNo_P, Sizes_L, '', InventoryMatrixFilter_PT);
            end;

            if ShowPurchaseOrder_P then
                CreatePurchaseOrderLine(Item_PT."No.", '', '', '', InventoryMatrix_PT,
                                        CopyStr(InventoryMatrixFilter_PT.GetFilter("Date Filter Purchase Order"), 1, 30),
                                        NextLineNo_P, Sizes_L);

            if ShowSalesOrder_P then
                CreateSalesOrderLine(Item_PT."No.", '', '', '', InventoryMatrix_PT,
                                      CopyStr(InventoryMatrixFilter_PT.GetFilter("Date Filter Sales Order"), 1, 30), NextLineNo_P, Sizes_L);
        end;
        CreateEmptyLine(Item_PT."No.", '', InventoryMatrix_PT, NextLineNo_P);

        repeat
            // Transitlager sollen nur angezeigt werden, wenn es eine "Transfer Route" gibt.
            // D.h. inaktive Transitlager werden übersprungen
            if CheckLocation(Location_LT) then
                if CheckIfItemHasInventory(InventoryMatrixFilter_PT, Item_PT."No.", '', '', Location_LT.Code) then begin

                    if ShowPurchase_P then
                        CreatePurchaseLine(Item_PT."No.", '', '', Location_LT.Code, InventoryMatrix_PT,
                                           CopyStr(InventoryMatrixFilter_PT.GetFilter("Date Filter Purchase"), 1, 30), NextLineNo_P, Sizes_L);

                    if ShowSale_P then
                        CreateSalesLine(Item_PT."No.", '', '', Location_LT.Code, InventoryMatrix_PT,
                                        CopyStr(InventoryMatrixFilter_PT.GetFilter("Date Filter Sales"), 1, 30), NextLineNo_P, Sizes_L);

                    if ShowInventory_P then begin
                        Clear(DateBuffer_L);
                        if InventoryMatrixFilter_PT.GetFilter("Date Filter Inventory") <> '' then
                            DateBuffer_L := InventoryMatrixFilter_PT.GetRangeMax("Date Filter Inventory");

                        CreateInventoryLine(Item_PT."No.", '', '', Location_LT.Code, InventoryMatrix_PT,
                                            DateBuffer_L, NextLineNo_P, Sizes_L, Location_LT."BET FN Attached To Company", InventoryMatrixFilter_PT);
                    end;

                    if ShowKeepInStockQty_P then
                        CreateKeepInStockQtyLine(Item_PT."No.", '', '', Location_LT.Code, InventoryMatrix_PT, InventoryMatrixFilter_PT, NextLineNo_P, Sizes_L);

                    if ShowPurchaseOrder_P then
                        CreatePurchaseOrderLine(Item_PT."No.", '', '', Location_LT.Code, InventoryMatrix_PT,
                                              CopyStr(InventoryMatrixFilter_PT.GetFilter("Date Filter Purchase Order"), 1, 30),
                                              NextLineNo_P, Sizes_L);

                    if ShowSalesOrder_P then
                        CreateSalesOrderLine(Item_PT."No.", '', '', Location_LT.Code, InventoryMatrix_PT,
                                           CopyStr(InventoryMatrixFilter_PT.GetFilter("Date Filter Sales Order"), 1, 30), NextLineNo_P, Sizes_L);

                end;
        until Location_LT.Next() = 0;

    end;
#pragma warning restore AL0432

    [Obsolete('#33436: replaced by CheckIfCompanyItemHasInventory with VariantFilter parameter', '25.1')]
    procedure CheckIfCompanyItemHasInventory(var InventoryMatrixFilter_PT: Record "BET FN Inventory Matrix"; ItemNo_P: Code[20]; Colour_P: Code[35]; SizeRun_P: Code[10]; LocationCode_P: Code[10]; Company_P: Text): Boolean
    var
        ItemLedgerEntry_LT: Record "Item Ledger Entry";
    begin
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
    end;

    [Obsolete('#37147: replaced by CheckIfCompanyItemHasInventory with VariantFilter Text parameter', '25.4')]
    procedure CheckIfCompanyItemHasInventory(var InventoryMatrixFilter_PT: Record "BET FN Inventory Matrix"; ItemNo_P: Code[20]; Colour_P: Code[35]; SizeRun_P: Code[10]; LocationCode_P: Code[10]; Company_P: Text; VariantFilter: Code[2048]): Boolean
    var
        ItemLedgerEntry_LT: Record "Item Ledger Entry";
    begin
        if not ItemsWithInventoryOnly_G then
            exit(true);

        if Company_P = '' then
            exit(false);


        if not ItemLedgerEntry_LT.ChangeCompany(Company_P) then
            exit(false);

        ItemLedgerEntry_LT.Reset();
        ItemLedgerEntry_LT.SetCurrentKey("Item No.", Open, "Variant Code", Positive, "Location Code", "Posting Date");
        ItemLedgerEntry_LT.SetRange("Item No.", ItemNo_P);
        ItemLedgerEntry_LT.SetRange(Open, true);
        ItemLedgerEntry_LT.SetFilter("Location Code", InventoryMatrixFilter_PT.GetFilter("Location Filter"));
        if LocationCode_P <> '' then
            ItemLedgerEntry_LT.SetRange("Location Code", LocationCode_P);

        if VariantFilter <> '' then
            ItemLedgerEntry_LT.SetFilter("Variant Code", VariantFilter)
        else begin
            if Colour_P <> '' then
                ItemLedgerEntry_LT.SetRange("BET FN Colour", Colour_P);

            if SizeRun_P <> '' then
                ItemLedgerEntry_LT.SetRange("BET FN Size Run", SizeRun_P);
        end;

        exit(not ItemLedgerEntry_LT.IsEmpty());
    end;

    procedure CheckIfCompanyItemHasInventory(var InventoryMatrixFilter_PT: Record "BET FN Inventory Matrix"; ItemNo_P: Code[20]; Colour_P: Code[35]; SizeRun_P: Code[10]; LocationCode_P: Code[10]; Company_P: Text; VariantFilter: Text): Boolean
    var
        ItemLedgerEntry_LT: Record "Item Ledger Entry";
    begin
        if not ItemsWithInventoryOnly_G then
            exit(true);

        if Company_P = '' then
            exit(false);


        if not ItemLedgerEntry_LT.ChangeCompany(Company_P) then
            exit(false);

        ItemLedgerEntry_LT.Reset();
        ItemLedgerEntry_LT.SetCurrentKey("Item No.", Open, "Variant Code", Positive, "Location Code", "Posting Date");
        ItemLedgerEntry_LT.SetRange("Item No.", ItemNo_P);
        ItemLedgerEntry_LT.SetRange(Open, true);
        ItemLedgerEntry_LT.SetFilter("Location Code", InventoryMatrixFilter_PT.GetFilter("Location Filter"));
        if LocationCode_P <> '' then
            ItemLedgerEntry_LT.SetRange("Location Code", LocationCode_P);

        if VariantFilter <> '' then
            ItemLedgerEntry_LT.SetFilter("Variant Code", VariantFilter)
        else begin
            if Colour_P <> '' then
                ItemLedgerEntry_LT.SetRange("BET FN Colour", Colour_P);

            if SizeRun_P <> '' then
                ItemLedgerEntry_LT.SetRange("BET FN Size Run", SizeRun_P);
        end;

        exit(not ItemLedgerEntry_LT.IsEmpty());
    end;

    local procedure CalculateThisCompany(ThisCompanyName_P: Text; var InventoryMatrixFilter_PT: Record "BET FN Inventory Matrix"; CheckCompanyInLocationFilter_P: Boolean) CalculateThisCompany_L: Boolean
    var
        CheckCompanyFilter_LT: Record Company;
        Location_LT: Record Location;
    begin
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
            CheckCompanyFilter_LT.Name := CopyStr(ThisCompanyName_P, 1, 30);
            CalculateThisCompany_L := not CheckCompanyFilter_LT.IsEmpty(); // is this company in the company filter which was set by the user?
        end;
    end;

    local procedure AnalyseAndSortItemVariants(ItemNo: Code[20]; SizeRunFilter: Text; ColourFilter: Text; var TempBETFNItemVariantStructure: Record "BET FN Item Variant Structure" temporary)
    var
        ItemVariant: Record "Item Variant";
        TempBETFNItemVariantStructure2: Record "BET FN Item Variant Structure" temporary;
        EntryNoSizeRun: Integer;
        EntryNoColour: Integer;
        EntryNoVariant: Integer;
    begin
        TempBETFNItemVariantStructure.Reset();
        TempBETFNItemVariantStructure.DeleteAll();

        ItemVariant.Reset();
        ItemVariant.SetCurrentKey("Item No.", "BET FN Colour", "BET FN Size Run", "BET FN Sequence Size");
        ItemVariant.SetRange("Item No.", ItemNo);
        if SizeRunFilter <> '' then
            ItemVariant.SetFilter("BET FN Size Run", SizeRunFilter);
        if ColourFilter <> '' then
            ItemVariant.SetFilter("BET FN Colour", ColourFilter);
        ItemVariant.SetLoadFields("Item No.", Code, "BET FN Colour", "BET FN Size Run", "BET FN Size");

        if not ItemVariant.FindSet(false) then
            exit;

        EntryNoSizeRun := 1;
        EntryNoColour := 1;
        EntryNoVariant := 1;

        TempBETFNItemVariantStructure2.Copy(TempBETFNItemVariantStructure, true);

        repeat
            TempBETFNItemVariantStructure2.Reset();
            TempBETFNItemVariantStructure2.SetRange(Type, TempBETFNItemVariantStructure2.Type::"Size Run");
            TempBETFNItemVariantStructure2.SetRange("Item No.", ItemVariant."Item No.");
            TempBETFNItemVariantStructure2.SetRange("Size Run Code", ItemVariant."BET FN Size Run");

            if not TempBETFNItemVariantStructure2.FindFirst() then begin
                Clear(TempBETFNItemVariantStructure);
                TempBETFNItemVariantStructure.Type := TempBETFNItemVariantStructure.Type::"Size Run";
                TempBETFNItemVariantStructure."Entry No." := EntryNoSizeRun;
                TempBETFNItemVariantStructure."Item No." := ItemVariant."Item No.";
                TempBETFNItemVariantStructure."Size Run Code" := ItemVariant."BET FN Size Run";
                TempBETFNItemVariantStructure.SetVariantFilter(ItemVariant.Code);
                TempBETFNItemVariantStructure.Insert();

                EntryNoSizeRun += 1;
            end else begin
                TempBETFNItemVariantStructure2.AddVariantFilter('|' + ItemVariant.Code);
                TempBETFNItemVariantStructure2.Modify();
            end;

            TempBETFNItemVariantStructure2.Reset();
            TempBETFNItemVariantStructure2.SetRange(Type, TempBETFNItemVariantStructure2.Type::Colour);
            TempBETFNItemVariantStructure2.SetRange("Item No.", ItemVariant."Item No.");
            TempBETFNItemVariantStructure2.SetRange("Size Run Code", ItemVariant."BET FN Size Run");
            TempBETFNItemVariantStructure2.SetRange("Colour Code", ItemVariant."BET FN Colour");

            if not TempBETFNItemVariantStructure2.FindFirst() then begin
                Clear(TempBETFNItemVariantStructure);
                TempBETFNItemVariantStructure.Type := TempBETFNItemVariantStructure.Type::Colour;
                TempBETFNItemVariantStructure."Entry No." := EntryNoColour;
                TempBETFNItemVariantStructure."Item No." := ItemVariant."Item No.";
                TempBETFNItemVariantStructure."Size Run Code" := ItemVariant."BET FN Size Run";
                TempBETFNItemVariantStructure."Colour Code" := ItemVariant."BET FN Colour";
                TempBETFNItemVariantStructure.SetVariantFilter(ItemVariant.Code);
                TempBETFNItemVariantStructure.Insert();

                EntryNoColour += 1;
            end else begin
                TempBETFNItemVariantStructure2.AddVariantFilter('|' + ItemVariant.Code);
                TempBETFNItemVariantStructure2.Modify();
            end;

            Clear(TempBETFNItemVariantStructure);
            TempBETFNItemVariantStructure.Type := TempBETFNItemVariantStructure.Type::Size;
            TempBETFNItemVariantStructure."Entry No." := EntryNoVariant;
            TempBETFNItemVariantStructure."Item No." := ItemVariant."Item No.";
            TempBETFNItemVariantStructure."Size Run Code" := ItemVariant."BET FN Size Run";
            TempBETFNItemVariantStructure."Colour Code" := ItemVariant."BET FN Colour";
            TempBETFNItemVariantStructure."Size Code" := ItemVariant."BET FN Size";
            TempBETFNItemVariantStructure.SetVariantFilter(ItemVariant.Code);
            TempBETFNItemVariantStructure.Insert();

            EntryNoVariant += 1;
        until ItemVariant.Next() = 0;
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


    [IntegrationEvent(false, false)]
    local procedure OnBeforeWriteKeepInStockQty(var InventoryMatrix_PT: Record "BET FN Inventory Matrix"; var InventoryMatrixFilter_PT: Record "BET FN Inventory Matrix"; SetConfirm_P: Boolean; var IsHandled: Boolean)
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnAfterSetItemFilters(var Item: Record Item; var BETFNInventoryMatrix: Record "BET FN Inventory Matrix")
    begin
    end;
    #endregion Events
}

