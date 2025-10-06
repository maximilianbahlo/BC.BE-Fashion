/// <summary>
/// [adv-inv-inf]
/// Modules: 
/// </summary>
codeunit 5079208 "BET FN Advanced Invt Info Mgt"
{
    Access = Public;
    Permissions = tabledata "Assembly Header" = r,
                      tabledata "BET FN Advanced Inventory Info" = rmid,
                      tabledata "BET FN Advice Header" = r,
                      tabledata "BET FN Colours Assigned" = r,
                      tabledata "BET FN Fashion Setup" = r,
                      tabledata "BET FN Size Runs Assigned" = r,
                      tabledata "Customer" = r,
                      tabledata "Item" = r,
                      tabledata "Item Ledger Entry" = r,
                      tabledata "Item Variant" = rid,
                      tabledata "Location" = r,
                      tabledata "Production Order" = r,
                      tabledata "Purchase Header" = r,
                      tabledata "Sales Header" = r,
                      tabledata "Transfer Header" = r,
                      tabledata "Vendor" = r;

    var
        TempBETFNAdvancedInventoryInfoGlobal: Record "BET FN Advanced Inventory Info" temporary;
        TempBETFNAdvancedInventoryInfoGlobal2: Record "BET FN Advanced Inventory Info" temporary;
        BETFNAdvInvInfoLotNos: Codeunit "BET FN Adv Inv Info Lot Nos";
        ColourFilterGlobal: Text;
        ItemNo2FilterGlobal: Text;
        ItemNoFilterGlobal: Text;
        LocationFilterGlobal: Text;
        SizeFilterGlobal: Text;

    /// <summary>
    /// Set text indentation.
    /// </summary>
    /// <param name="Indentation">Integer.</param>
    /// <returns>Return value of type Text.</returns>
    procedure SetTextIndentation(Indentation: Integer): Text
    var
        i: Integer;
        Spaces: Text;
    begin
        if Indentation = 0 then
            exit('');

        for i := 1 to Indentation * 3 do
            if Spaces <> '' then
                Spaces := Spaces + ' '
            else
                Spaces := ' ';

        exit(Spaces);
    end;

    /// <summary>
    /// Set Location filter.
    /// </summary>
    /// <param name="Location">VAR Text.</param>
    procedure SetLocationFilter(var Location: Text)
    var
        BETFNFashionSetup: Record "BET FN Fashion Setup";
    begin
        BETFNFashionSetup.Get();
        Location := BETFNFashionSetup."Central Warehouse Whole Sale";
    end;

    /// <summary>
    /// Set global filters.
    /// </summary>
    /// <param name="ItemNoFilter">Text[1024].</param>
    /// <param name="ColourFilter">Text[1024].</param>
    /// <param name="LocationFilter">Text[1024].</param>
    /// <param name="SizeFilter">Text[1024].</param>
    /// <param name="ItemNo2Filter">Text[1024].</param>
    [Obsolete('#32289 Pending removal - Parameter length 1024->Inf. ', '24.2')]
    procedure SetGlobalFilters(ItemNoFilter: Text[1024]; ColourFilter: Text[1024]; LocationFilter: Text[1024]; SizeFilter: Text[1024]; ItemNo2Filter: Text[1024])
    begin
        ItemNoFilterGlobal := ItemNoFilter;
        ColourFilterGlobal := ColourFilter;
        LocationFilterGlobal := LocationFilter;
        SizeFilterGlobal := SizeFilter;
        ItemNo2FilterGlobal := ItemNo2Filter;
    end;
    /// <summary>
    /// Set global filters.
    /// </summary>
    /// <param name="ItemNoFilter">Text.</param>
    /// <param name="ColourFilter">Text.</param>
    /// <param name="LocationFilter">Text.</param>
    /// <param name="SizeFilter">Text.</param>
    /// <param name="ItemNo2Filter">Text.</param>
    procedure SetFilters(ItemNoFilterToSet: Text; ColourFilterToSet: Text; LocationFilterToSet: Text; SizeFilterToSet: Text; ItemNo2FilterToSet: Text)
    begin
        ItemNoFilterGlobal := ItemNoFilterToSet;
        ColourFilterGlobal := ColourFilterToSet;
        LocationFilterGlobal := LocationFilterToSet;
        SizeFilterGlobal := SizeFilterToSet;
        ItemNo2FilterGlobal := ItemNo2FilterToSet;
    end;
    /// <summary>
    /// Check global filters empty.
    /// </summary>
    /// <returns>Return value of type Boolean.</returns>
    procedure CheckGlobalFiltersEmpty(): Boolean
    var
        Result: Boolean;
    begin
        Result := true;
        OnBeforeCheckGlobalFiltersEmpty(TempBETFNAdvancedInventoryInfoGlobal2, Result);
        if (ItemNoFilterGlobal = '') and
          (ColourFilterGlobal = '') and
          (LocationFilterGlobal = '') and
          (SizeFilterGlobal = '') and
          (ItemNo2FilterGlobal = '') and
          Result
          then
            exit(true);
    end;

    /// <summary>
    /// Check if Variant exist.
    /// </summary>
    /// <param name="ItemNo">Code[20].</param>
    /// <param name="Colour">Code[35].</param>
    /// <param name="SizeRun">Code[10].</param>
    /// <param name="TempItemVariant">Temporary VAR Record "Item Variant".</param>
    /// <returns>Return value of type Boolean.</returns>
    procedure CheckIfVariantExist(ItemNo: Code[20]; Colour: Code[35]; SizeRun: Code[10]; var TempItemVariant: Record "Item Variant" temporary): Boolean
    var
        ItemVariant: Record "Item Variant";
    begin
        TempItemVariant.Reset();
        if not TempItemVariant.IsEmpty() then
            TempItemVariant.DeleteAll();

        ItemVariant.Reset();
        ItemVariant.SetCurrentKey("Item No.", "BET FN Colour", "BET FN Size Run", "BET FN Sequence Size");
        ItemVariant.SetRange("Item No.", ItemNo);
        ItemVariant.SetRange("BET FN Colour", Colour);
        ItemVariant.SetRange("BET FN Size Run", SizeRun);
        ItemVariant.SetFilter("BET FN Size", SizeFilterGlobal);
        if ItemVariant.IsEmpty() then
            exit(false);

        ItemVariant.Find('-');
        repeat
            if not TempItemVariant.Get(ItemVariant."Item No.", ItemVariant.Code) then begin
                TempItemVariant.Init();
                TempItemVariant := ItemVariant;
                TempItemVariant.Insert();
            end;
        until ItemVariant.Next() = 0;

        exit(not TempItemVariant.IsEmpty());
    end;

    /// <summary>
    /// Check if inventory for Location exist.
    /// </summary>
    /// <param name="LocationFilter">Text[100].</param>
    /// <param name="TempItemVariant">Temporary VAR Record "Item Variant".</param>
    /// <returns>Return value of type Boolean.</returns>
    [Obsolete('#32289 Pending removal - Parameter length 100->Inf. ', '24.2')]
    procedure CheckIfInventoryForLocationExist(LocationFilter: Text[100]; var TempItemVariant: Record "Item Variant" temporary): Boolean
    var
        ItemLedgerEntry: Record "Item Ledger Entry";
    begin


        TempItemVariant.Reset();
        TempItemVariant.SetCurrentKey("Item No.", "BET FN Colour", "BET FN Size Run", "BET FN Sequence Size");
        if TempItemVariant.FindSet() then begin

            ItemLedgerEntry.Reset();
            ItemLedgerEntry.SetCurrentKey("Item No.", "Entry Type", "Variant Code", "Drop Shipment", "Location Code", "Posting Date");
            if LocationFilter <> '' then
                ItemLedgerEntry.SetFilter("Location Code", LocationFilter);

            ItemLedgerEntry.SetRange("Item No.", TempItemVariant."Item No.");
            ItemLedgerEntry.CalcSums(Quantity);
            if ItemLedgerEntry.Quantity = 0 then
                exit(false);

            repeat
                ItemLedgerEntry.SetRange("Variant Code", TempItemVariant.Code);
                ItemLedgerEntry.CalcSums(Quantity);
                if ItemLedgerEntry.Quantity <> 0 then
                    exit(true);
            until TempItemVariant.Next() = 0;
        end;

        exit(false);
    end;
    /// <summary>
    /// Check if inventory for Location exist.
    /// </summary>
    /// <param name="LocationFilter">Text.</param>
    /// <param name="TempItemVariant">Temporary VAR Record "Item Variant".</param>
    /// <returns>Return value of type Boolean.</returns>
    procedure CheckIfInventoryForLocationExist2(LocationFilter: Text; var TempItemVariant: Record "Item Variant" temporary): Boolean
    var
        ItemLedgerEntry: Record "Item Ledger Entry";
    begin


        TempItemVariant.Reset();
        TempItemVariant.SetCurrentKey("Item No.", "BET FN Colour", "BET FN Size Run", "BET FN Sequence Size");
        if TempItemVariant.FindSet() then begin

            ItemLedgerEntry.Reset();
            ItemLedgerEntry.SetCurrentKey("Item No.", "Entry Type", "Variant Code", "Drop Shipment", "Location Code", "Posting Date");
            if LocationFilter <> '' then
                ItemLedgerEntry.SetFilter("Location Code", LocationFilter);

            ItemLedgerEntry.SetRange("Item No.", TempItemVariant."Item No.");
            ItemLedgerEntry.CalcSums(Quantity);
            if ItemLedgerEntry.Quantity = 0 then
                exit(false);

            repeat
                ItemLedgerEntry.SetRange("Variant Code", TempItemVariant.Code);
                ItemLedgerEntry.CalcSums(Quantity);
                if ItemLedgerEntry.Quantity <> 0 then
                    exit(true);
            until TempItemVariant.Next() = 0;
        end;

        exit(false);
    end;
    /// <summary>
    /// Check if Sales Quantity exist.
    /// </summary>
    /// <param name="LocationFilter">Text[100].</param>
    /// <param name="ItemNo">Code[20].</param>
    /// <param name="Colour">Code[35].</param>
    /// <param name="SizeRun">Code[10].</param>
    /// <returns>Return value of type Boolean.</returns>
    [Obsolete('#32289 Pending removal - Parameter length 100->Inf. ', '24.2')]
    procedure CheckIfSalesQuantityExist(LocationFilter: Text[100]; ItemNo: Code[20]; Colour: Code[35]; SizeRun: Code[10]): Boolean
    var
        BETFNAdvancedInvtInfoSO: Query "BET FN Advanced Invt Info SO";
    begin
        if LocationFilter <> '' then
            BETFNAdvancedInvtInfoSO.SetFilter(Location_Code_Filter, LocationFilter);
        BETFNAdvancedInvtInfoSO.SetRange(No_Filter, ItemNo);
        BETFNAdvancedInvtInfoSO.SetRange(Colour_Filter, Colour);
        BETFNAdvancedInvtInfoSO.SetRange(Size_Run_Filter, SizeRun);
        BETFNAdvancedInvtInfoSO.SetFilter(OutstQtyBase_Filter, '>0');
        BETFNAdvancedInvtInfoSO.TopNumberOfRows(1);
        BETFNAdvancedInvtInfoSO.Open();
        exit(BETFNAdvancedInvtInfoSO.Read());
    end;
    /// <summary>
    /// Check if Sales Quantity exist.
    /// </summary>
    /// <param name="LocationFilter">Text.</param>
    /// <param name="ItemNo">Code[20].</param>
    /// <param name="Colour">Code[35].</param>
    /// <param name="SizeRun">Code[10].</param>
    /// <returns>Return value of type Boolean.</returns>
    procedure CheckIfSalesQuantityExist2(LocationFilter: Text; ItemNo: Code[20]; Colour: Code[35]; SizeRun: Code[10]): Boolean
    var
        BETFNAdvancedInvtInfoSO: Query "BET FN Advanced Invt Info SO";
    begin
        if LocationFilter <> '' then
            BETFNAdvancedInvtInfoSO.SetFilter(Location_Code_Filter, LocationFilter);
        BETFNAdvancedInvtInfoSO.SetRange(No_Filter, ItemNo);
        BETFNAdvancedInvtInfoSO.SetRange(Colour_Filter, Colour);
        BETFNAdvancedInvtInfoSO.SetRange(Size_Run_Filter, SizeRun);
        BETFNAdvancedInvtInfoSO.SetFilter(OutstQtyBase_Filter, '>0');
        BETFNAdvancedInvtInfoSO.TopNumberOfRows(1);
        BETFNAdvancedInvtInfoSO.Open();
        exit(BETFNAdvancedInvtInfoSO.Read());
    end;
    /// <summary>
    /// Check if Purchase Quantity exist.
    /// </summary>
    /// <param name="LocationFilter">Text[100].</param>
    /// <param name="ItemNo">Code[20].</param>
    /// <param name="Colour">Code[35].</param>
    /// <param name="SizeRun">Code[10].</param>
    /// <returns>Return value of type Boolean.</returns>
    [Obsolete('#32289 Pending removal - Parameter length 100->Inf. ', '24.2')]
    procedure CheckIfPurchaseQuantityExist(LocationFilter: Text[100]; ItemNo: Code[20]; Colour: Code[35]; SizeRun: Code[10]): Boolean
    var
        BETFNAdvancedInvtInfoPO: Query "BET FN Advanced Invt Info PO";
    begin
        Clear(BETFNAdvancedInvtInfoPO);
        if LocationFilter <> '' then
            BETFNAdvancedInvtInfoPO.SetFilter(Location_Code_Filter, LocationFilter);
        BETFNAdvancedInvtInfoPO.SetRange(No_Filter, ItemNo);
        BETFNAdvancedInvtInfoPO.SetRange(Colour_Filter, Colour);
        BETFNAdvancedInvtInfoPO.SetRange(Size_Run_Filter, SizeRun);
        BETFNAdvancedInvtInfoPO.SetFilter(OutstQtyBase_Filter, '>0');
        BETFNAdvancedInvtInfoPO.SetFilter(Variant_Code, '<>%1', '');
        BETFNAdvancedInvtInfoPO.TopNumberOfRows(1);
        BETFNAdvancedInvtInfoPO.Open();
        exit(BETFNAdvancedInvtInfoPO.Read());
    end;

    /// <summary>
    /// Check if Purchase Quantity exist.
    /// </summary>
    /// <param name="LocationFilter">Text.</param>
    /// <param name="ItemNo">Code[20].</param>
    /// <param name="Colour">Code[35].</param>
    /// <param name="SizeRun">Code[10].</param>
    /// <returns>Return value of type Boolean.</returns>
    procedure CheckIfPurchaseQuantityExist2(LocationFilter: Text; ItemNo: Code[20]; Colour: Code[35]; SizeRun: Code[10]): Boolean
    var
        BETFNAdvancedInvtInfoPO: Query "BET FN Advanced Invt Info PO";
    begin
        Clear(BETFNAdvancedInvtInfoPO);
        if LocationFilter <> '' then
            BETFNAdvancedInvtInfoPO.SetFilter(Location_Code_Filter, LocationFilter);
        BETFNAdvancedInvtInfoPO.SetRange(No_Filter, ItemNo);
        BETFNAdvancedInvtInfoPO.SetRange(Colour_Filter, Colour);
        BETFNAdvancedInvtInfoPO.SetRange(Size_Run_Filter, SizeRun);
        BETFNAdvancedInvtInfoPO.SetFilter(OutstQtyBase_Filter, '>0');
        BETFNAdvancedInvtInfoPO.SetFilter(Variant_Code, '<>%1', '');
        BETFNAdvancedInvtInfoPO.TopNumberOfRows(1);
        BETFNAdvancedInvtInfoPO.Open();
        exit(BETFNAdvancedInvtInfoPO.Read());
    end;

    local procedure CheckIfAssemblyConsumptionQuantityExist(LocationFilter: Text; ItemNo: Code[20]; Colour: Code[35]; SizeRun: Code[10]): Boolean
    var
        BETFNAdvancedInvtInfoAC: Query "BET FN Advanced Invt Info AC";
    begin

        Clear(BETFNAdvancedInvtInfoAC);
        if LocationFilter <> '' then
            BETFNAdvancedInvtInfoAC.SetFilter(Location_Code_Filter, LocationFilter);
        BETFNAdvancedInvtInfoAC.SetRange(No_Filter, ItemNo);
        BETFNAdvancedInvtInfoAC.SetRange(Colour_Filter, Colour);
        BETFNAdvancedInvtInfoAC.SetRange(Size_Run_Filter, SizeRun);
        BETFNAdvancedInvtInfoAC.SetFilter(Remaining_Quantity_Filter, '>0');
        BETFNAdvancedInvtInfoAC.TopNumberOfRows(1);
        BETFNAdvancedInvtInfoAC.Open();
        exit(BETFNAdvancedInvtInfoAC.Read());
    end;

    local procedure CheckIfAssemblyOutputQuantityExist(LocationFilter: Text; ItemNo: Code[20]; Colour: Code[35]; SizeRun: Code[10]): Boolean
    var
        BETFNAdvancedInvtInfoAO: Query "BET FN Advanced Invt Info AO";
    begin
        //Verbrauch von Material (Artikel) für Montage
        Clear(BETFNAdvancedInvtInfoAO);
        if LocationFilter <> '' then
            BETFNAdvancedInvtInfoAO.SetFilter(Location_Code_Filter, LocationFilter);
        BETFNAdvancedInvtInfoAO.SetRange(ItemNo_Filter, ItemNo);
        BETFNAdvancedInvtInfoAO.SetRange(Colour_Filter, Colour);
        BETFNAdvancedInvtInfoAO.SetRange(Size_Run_Filter, SizeRun);
        BETFNAdvancedInvtInfoAO.SetFilter(Remaining_Quantity_Filter, '>0');
        BETFNAdvancedInvtInfoAO.TopNumberOfRows(1);
        BETFNAdvancedInvtInfoAO.Open();
        exit(BETFNAdvancedInvtInfoAO.Read());
    end;

    local procedure CheckIfTransferShipmentQuantityExist(LocationFilter: Text; ItemNo: Code[20]; Colour: Code[35]; SizeRun: Code[10]): Boolean
    var
        BETFNAdvancedInvtInfoTR: Query "BET FN Advanced Invt Info TR";
    begin
        //Umlagerungsausgang
        Clear(BETFNAdvancedInvtInfoTR);
        if LocationFilter <> '' then
            BETFNAdvancedInvtInfoTR.SetFilter(From_Location_Filter, LocationFilter);
        BETFNAdvancedInvtInfoTR.SetRange(ItemNo_Filter, ItemNo);
        BETFNAdvancedInvtInfoTR.SetRange(Colour_Filter, Colour);
        BETFNAdvancedInvtInfoTR.SetRange(Size_Run_Filter, SizeRun);
        BETFNAdvancedInvtInfoTR.SetFilter(Outstanding_Quantity_Filter, '>0');
        BETFNAdvancedInvtInfoTR.TopNumberOfRows(1);
        BETFNAdvancedInvtInfoTR.Open();
        exit(BETFNAdvancedInvtInfoTR.Read());
    end;

    local procedure CheckIfTransferReceiptQuantityExist(LocationFilter: Text; ItemNo: Code[20]; Colour: Code[35]; SizeRun: Code[10]): Boolean
    var
        BETFNAdvancedInvtInfoTR: Query "BET FN Advanced Invt Info TR";
        QutstQtyFound: Boolean;
        TransferQtyFound: Boolean;
    begin
        //Umlagerungseingang
        QutstQtyFound := false;
        TransferQtyFound := false;

        //### Restmenge prüfen:
        Clear(BETFNAdvancedInvtInfoTR);
        if LocationFilter <> '' then
            BETFNAdvancedInvtInfoTR.SetFilter(To_Location_Filter, LocationFilter);
        BETFNAdvancedInvtInfoTR.SetRange(ItemNo_Filter, ItemNo);
        BETFNAdvancedInvtInfoTR.SetRange(Colour_Filter, Colour);
        BETFNAdvancedInvtInfoTR.SetRange(Size_Run_Filter, SizeRun);
        BETFNAdvancedInvtInfoTR.SetFilter(Outstanding_Quantity_Filter, '>0');
        BETFNAdvancedInvtInfoTR.TopNumberOfRows(1);
        BETFNAdvancedInvtInfoTR.Open();
        QutstQtyFound := BETFNAdvancedInvtInfoTR.Read();

        //### jetzt auf Menge in Transit prüfen:
        Clear(BETFNAdvancedInvtInfoTR);
        if LocationFilter <> '' then
            BETFNAdvancedInvtInfoTR.SetFilter(To_Location_Filter, LocationFilter);
        BETFNAdvancedInvtInfoTR.SetRange(ItemNo_Filter, ItemNo);
        BETFNAdvancedInvtInfoTR.SetRange(Colour_Filter, Colour);
        BETFNAdvancedInvtInfoTR.SetRange(Size_Run_Filter, SizeRun);
        BETFNAdvancedInvtInfoTR.SetFilter(Qty_in_Transit_Filter, '>0');
        BETFNAdvancedInvtInfoTR.TopNumberOfRows(1);
        BETFNAdvancedInvtInfoTR.Open();
        TransferQtyFound := BETFNAdvancedInvtInfoTR.Read();

        exit(QutstQtyFound or TransferQtyFound);
    end;

    /// <summary>
    /// Check if Advice Quantity exist.
    /// </summary>
    /// <param name="LocationFilter">Text[100].</param>
    /// <param name="ItemNo">Code[20].</param>
    /// <param name="Colour">Code[35].</param>
    /// <param name="SizeRun">Code[10].</param>
    /// <returns>Return value of type Boolean.</returns>
    [Obsolete('#32289 Pending removal - Parameter length 100->Inf. ', '24.2')]
    procedure CheckIfAdviceQuantityExist(LocationFilter: Text[100]; ItemNo: Code[20]; Colour: Code[35]; SizeRun: Code[10]): Boolean
    var
        BETFNAdvancedInvtInfoAD: Query "BET FN Advanced Invt Info AD";
    begin
        Clear(BETFNAdvancedInvtInfoAD);
        if LocationFilter <> '' then
            BETFNAdvancedInvtInfoAD.SetFilter(Target_Location_Code_Filter, LocationFilter);
        BETFNAdvancedInvtInfoAD.SetRange(ItemNo_Filter, ItemNo);
        BETFNAdvancedInvtInfoAD.SetRange(Colour_Filter, Colour);
        BETFNAdvancedInvtInfoAD.SetRange(Size_Run_Filter, SizeRun);
        BETFNAdvancedInvtInfoAD.SetFilter(OutstQtyBase_Filter, '>0');
        BETFNAdvancedInvtInfoAD.SetFilter(Variant_Code, '<>%1', '');
        BETFNAdvancedInvtInfoAD.TopNumberOfRows(1);
        BETFNAdvancedInvtInfoAD.Open();
        exit(BETFNAdvancedInvtInfoAD.Read());
    end;
    /// <summary>
    /// Check if Advice Quantity exist.
    /// </summary>
    /// <param name="LocationFilter">Text.</param>
    /// <param name="ItemNo">Code[20].</param>
    /// <param name="Colour">Code[35].</param>
    /// <param name="SizeRun">Code[10].</param>
    /// <returns>Return value of type Boolean.</returns>
    procedure CheckIfAdviceQuantityExist2(LocationFilter: Text; ItemNo: Code[20]; Colour: Code[35]; SizeRun: Code[10]): Boolean
    var
        BETFNAdvancedInvtInfoAD: Query "BET FN Advanced Invt Info AD";
    begin
        Clear(BETFNAdvancedInvtInfoAD);
        if LocationFilter <> '' then
            BETFNAdvancedInvtInfoAD.SetFilter(Target_Location_Code_Filter, LocationFilter);
        BETFNAdvancedInvtInfoAD.SetRange(ItemNo_Filter, ItemNo);
        BETFNAdvancedInvtInfoAD.SetRange(Colour_Filter, Colour);
        BETFNAdvancedInvtInfoAD.SetRange(Size_Run_Filter, SizeRun);
        BETFNAdvancedInvtInfoAD.SetFilter(OutstQtyBase_Filter, '>0');
        BETFNAdvancedInvtInfoAD.SetFilter(Variant_Code, '<>%1', '');
        BETFNAdvancedInvtInfoAD.TopNumberOfRows(1);
        BETFNAdvancedInvtInfoAD.Open();
        exit(BETFNAdvancedInvtInfoAD.Read());
    end;
    /// <summary>
    /// Check if Production Output Quantity exist.
    /// </summary>
    /// <param name="LocationFilter">Text[100].</param>
    /// <param name="ItemNo">Code[20].</param>
    /// <param name="Colour">Code[35].</param>
    /// <param name="SizeRun">Code[10].</param>
    /// <returns>Return value of type Boolean.</returns>
    [Obsolete('#32289 Pending removal - Parameter length 1024/100->Inf. ', '24.2')]
    procedure CheckIfProductionOutputQuantityExist(LocationFilter: Text[100]; ItemNo: Code[20]; Colour: Code[35]; SizeRun: Code[10]): Boolean
    var
        BETFNAdvancedInvtInfoPRO: Query "BET FN Advanced Invt Info PRO";
    begin
        Clear(BETFNAdvancedInvtInfoPRO);
        if LocationFilter <> '' then
            BETFNAdvancedInvtInfoPRO.SetFilter(Location_Code_Filter, LocationFilter);
        BETFNAdvancedInvtInfoPRO.SetRange(ItemNo_Filter, ItemNo);
        BETFNAdvancedInvtInfoPRO.SetRange(Colour_Filter, Colour);
        BETFNAdvancedInvtInfoPRO.SetRange(Size_Run_Filter, SizeRun);
        BETFNAdvancedInvtInfoPRO.SetFilter(RemainingQtyBase_Filter, '>0');
        BETFNAdvancedInvtInfoPRO.SetFilter(Variant_Code, '<>%1', '');
        BETFNAdvancedInvtInfoPRO.TopNumberOfRows(1);
        BETFNAdvancedInvtInfoPRO.Open();
        exit(BETFNAdvancedInvtInfoPRO.Read());
    end;

    /// <summary>
    /// Check if Production Output Quantity exist.
    /// </summary>
    /// <param name="LocationFilter">Text.</param>
    /// <param name="ItemNo">Code[20].</param>
    /// <param name="Colour">Code[35].</param>
    /// <param name="SizeRun">Code[10].</param>
    /// <returns>Return value of type Boolean.</returns>
    procedure CheckIfProductionOutputQuantityExist2(LocationFilter: Text; ItemNo: Code[20]; Colour: Code[35]; SizeRun: Code[10]): Boolean
    var
        BETFNAdvancedInvtInfoPRO: Query "BET FN Advanced Invt Info PRO";
    begin
        Clear(BETFNAdvancedInvtInfoPRO);
        if LocationFilter <> '' then
            BETFNAdvancedInvtInfoPRO.SetFilter(Location_Code_Filter, LocationFilter);
        BETFNAdvancedInvtInfoPRO.SetRange(ItemNo_Filter, ItemNo);
        BETFNAdvancedInvtInfoPRO.SetRange(Colour_Filter, Colour);
        BETFNAdvancedInvtInfoPRO.SetRange(Size_Run_Filter, SizeRun);
        BETFNAdvancedInvtInfoPRO.SetFilter(RemainingQtyBase_Filter, '>0');
        BETFNAdvancedInvtInfoPRO.SetFilter(Variant_Code, '<>%1', '');
        BETFNAdvancedInvtInfoPRO.TopNumberOfRows(1);
        BETFNAdvancedInvtInfoPRO.Open();
        exit(BETFNAdvancedInvtInfoPRO.Read());
    end;

    /// <summary>
    /// Check if Production Consumption Quantity exist.
    /// </summary>
    /// <param name="LocationFilter">Text[100].</param>
    /// <param name="ItemNo">Code[20].</param>
    /// <param name="Colour">Code[35].</param>
    /// <param name="SizeRun">Code[10].</param>
    /// <returns>Return value of type Boolean.</returns>
    [Obsolete('#32289 Pending removal - Parameter length 1024/100->Inf. ', '24.2')]
    procedure CheckIfProductionConsumptionQuantityExist(LocationFilter: Text[100]; ItemNo: Code[20]; Colour: Code[35]; SizeRun: Code[10]): Boolean
    var
        BETFNAdvancedInvtInfoPRL: Query "BET FN Advanced Invt Info PRL";
    begin
        Clear(BETFNAdvancedInvtInfoPRL);
        if LocationFilter <> '' then
            BETFNAdvancedInvtInfoPRL.SetFilter(Location_Code_Filter, LocationFilter);
        BETFNAdvancedInvtInfoPRL.SetRange(ItemNo_Filter, ItemNo);
        BETFNAdvancedInvtInfoPRL.SetRange(Colour_Filter, Colour);
        BETFNAdvancedInvtInfoPRL.SetRange(Size_Run_Filter, SizeRun);
        BETFNAdvancedInvtInfoPRL.SetFilter(RemainingQtyBase_Filter, '>0');
        BETFNAdvancedInvtInfoPRL.SetFilter(Variant_Code, '<>%1', '');
        BETFNAdvancedInvtInfoPRL.TopNumberOfRows(1);
        BETFNAdvancedInvtInfoPRL.Open();
        exit(BETFNAdvancedInvtInfoPRL.Read());
    end;

    /// <summary>
    /// Check if Production Consumption Quantity exist.
    /// </summary>
    /// <param name="LocationFilter">Text.</param>
    /// <param name="ItemNo">Code[20].</param>
    /// <param name="Colour">Code[35].</param>
    /// <param name="SizeRun">Code[10].</param>
    /// <returns>Return value of type Boolean.</returns>
    procedure CheckIfProductionConsumptionQuantityExist2(LocationFilter: Text; ItemNo: Code[20]; Colour: Code[35]; SizeRun: Code[10]): Boolean
    var
        BETFNAdvancedInvtInfoPRL: Query "BET FN Advanced Invt Info PRL";
    begin
        Clear(BETFNAdvancedInvtInfoPRL);
        if LocationFilter <> '' then
            BETFNAdvancedInvtInfoPRL.SetFilter(Location_Code_Filter, LocationFilter);
        BETFNAdvancedInvtInfoPRL.SetRange(ItemNo_Filter, ItemNo);
        BETFNAdvancedInvtInfoPRL.SetRange(Colour_Filter, Colour);
        BETFNAdvancedInvtInfoPRL.SetRange(Size_Run_Filter, SizeRun);
        BETFNAdvancedInvtInfoPRL.SetFilter(RemainingQtyBase_Filter, '>0');
        BETFNAdvancedInvtInfoPRL.SetFilter(Variant_Code, '<>%1', '');
        BETFNAdvancedInvtInfoPRL.TopNumberOfRows(1);
        BETFNAdvancedInvtInfoPRL.Open();
        exit(BETFNAdvancedInvtInfoPRL.Read());
    end;
    /// <summary>
    /// Get Customer Name.
    /// </summary>
    /// <param name="CustomerParam">Code[20].</param>
    /// <returns>Return value of type Text.</returns>
    procedure GetCustomerName(CustomerParam: Code[20]): Text
    var
        Customer: Record Customer;
    begin
        if Customer.Get(CustomerParam) then
            exit(Customer.Name);
    end;

    /// <summary>
    /// Get Vendor Name.
    /// </summary>
    /// <param name="VendorParam">Code[20].</param>
    /// <returns>Return value of type Text.</returns>
    procedure GetVendorName(VendorParam: Code[20]): Text
    var
        Vendor: Record Vendor;
    begin
        if Vendor.Get(VendorParam) then
            exit(Vendor.Name);
    end;

    /// <summary>
    /// Get Item Description.
    /// </summary>
    /// <param name="tempBETFNAdvancedInventoryInfo">Temporary VAR Record "BET FN Advanced Inventory Info".</param>
    /// <returns>Return value of type Text.</returns>
    procedure GetItemDescription(var tempBETFNAdvancedInventoryInfo: Record "BET FN Advanced Inventory Info" temporary): Text
    var
        Item: Record Item;
    begin
        if Item.Get(tempBETFNAdvancedInventoryInfo."Item No.") then
            exit(Item.Description);
    end;

    /// <summary>
    /// Get Colour Text.
    /// </summary>
    /// <param name="tempBETFNAdvancedInventoryInfo">Temporary VAR Record "BET FN Advanced Inventory Info".</param>
    /// <returns>Return value of type Text.</returns>
    procedure GetColourText(var tempBETFNAdvancedInventoryInfo: Record "BET FN Advanced Inventory Info" temporary): Text
    var
        BETFNColoursAssigned: Record "BET FN Colours Assigned";
    begin
        if BETFNColoursAssigned.Get(tempBETFNAdvancedInventoryInfo."Item No.", tempBETFNAdvancedInventoryInfo.Colour) then
            exit(BETFNColoursAssigned."Colour Description");
    end;

    /// <summary>
    /// Copy Main Inventory Line Informations.
    /// </summary>
    /// <param name="tempBETFNAdvancedInventoryInfo">Temporary VAR Record "BET FN Advanced Inventory Info".</param>
    procedure CopyMainInventoryLineInformations(var tempBETFNAdvancedInventoryInfo: Record "BET FN Advanced Inventory Info" temporary)
    begin
        TempBETFNAdvancedInventoryInfoGlobal := tempBETFNAdvancedInventoryInfo;
    end;

    /// <summary>
    /// Create Advanced Inventory Matrix.
    /// </summary>
    /// <param name="tempBETFNAdvancedInventoryInfo">Temporary VAR Record "BET FN Advanced Inventory Info".</param>
    /// <param name="GroupLocations">Boolean.</param>
    procedure CreateAdvancedInventoryMatrix(var tempBETFNAdvancedInventoryInfo: Record "BET FN Advanced Inventory Info" temporary; GroupLocations: Boolean)
    var
        BETFNColoursAssigned: Record "BET FN Colours Assigned";
        BETFNCSizeRunsAssigned: Record "BET FN Size Runs Assigned";
        Item: Record Item;
        TempItemVariant: Record "Item Variant" temporary;
        BETFNDialogMgt: Codeunit "BET FN Dialog Mgt";
        CountArray: array[5] of Integer;
        NextEntryNo: Integer;
        CreateMatrixTxt: Label 'Create Matrix';
        TextArray: array[5] of Text[100];
    begin
        TempBETFNAdvancedInventoryInfoGlobal2.CopyFilters(tempBETFNAdvancedInventoryInfo);
        tempBETFNAdvancedInventoryInfo.Reset();
        if not tempBETFNAdvancedInventoryInfo.IsEmpty() then
            tempBETFNAdvancedInventoryInfo.DeleteAll();
        if CheckGlobalFiltersEmpty() then
            exit;

        TextArray[1] := CopyStr(Item.TableCaption(), 1, 100);
        TextArray[2] := CopyStr(BETFNColoursAssigned.TableCaption(), 1, 100);

        NextEntryNo := 1;

        //### Artikel
        Item.Reset();
        if ItemNoFilterGlobal <> '' then
            Item.SetFilter("No.", ItemNoFilterGlobal);
        if ItemNo2FilterGlobal <> '' then
            Item.SetFilter("No. 2", ItemNo2FilterGlobal);

        OnAfterItemFilter(TempBETFNAdvancedInventoryInfoGlobal2, Item);
        if Item.FindSet() then begin
            CountArray[1] := Item.Count();
            BETFNDialogMgt.OpenDialogMultiLine(2, TextArray, CreateMatrixTxt);
            BETFNDialogMgt.SetCountArray(2, CountArray);
            BETFNDialogMgt.UpdateCountArray(1, Item.Count(), false);
            repeat
                BETFNDialogMgt.UpdateDialogMultiLine(1, 10);

                //### Artikelfarben
                BETFNColoursAssigned.Reset();
                BETFNColoursAssigned.SetRange("Item No.", Item."No.");
                if ColourFilterGlobal <> '' then
                    BETFNColoursAssigned.SetFilter("Colour Code", ColourFilterGlobal);
                if BETFNColoursAssigned.FindSet() then begin
                    CountArray[2] := BETFNColoursAssigned.Count();
                    BETFNDialogMgt.UpdateCountArray(2, BETFNColoursAssigned.Count(), false);
                    repeat
                        BETFNDialogMgt.UpdateDialogMultiLine(2, 0);

                        //### Größengänge
                        BETFNCSizeRunsAssigned.Reset();
                        BETFNCSizeRunsAssigned.SetCurrentKey("Item No.", "Size Run");
                        BETFNCSizeRunsAssigned.SetRange("Item No.", Item."No.");
                        if BETFNCSizeRunsAssigned.FindSet() then
                            repeat

                                //### Prüfe ob Artikel/Farbe/GG überhaupt Variante besitzt
                                if CheckIfVariantExist(Item."No.", BETFNColoursAssigned."Colour Code", BETFNCSizeRunsAssigned."Size Run", TempItemVariant) and
                                      (CheckIfInventoryForLocationExist2(LocationFilterGlobal, TempItemVariant) or
                                       CheckIfSalesQuantityExist2(LocationFilterGlobal, Item."No.", BETFNColoursAssigned."Colour Code", BETFNCSizeRunsAssigned."Size Run") or
                                       CheckIfPurchaseQuantityExist2(LocationFilterGlobal, Item."No.", BETFNColoursAssigned."Colour Code", BETFNCSizeRunsAssigned."Size Run") or
                                       CheckIfAssemblyOutputQuantityExist(LocationFilterGlobal, Item."No.", BETFNColoursAssigned."Colour Code", BETFNCSizeRunsAssigned."Size Run") or
                                       CheckIfAssemblyConsumptionQuantityExist(LocationFilterGlobal, Item."No.", BETFNColoursAssigned."Colour Code", BETFNCSizeRunsAssigned."Size Run") or
                                       CheckIfTransferShipmentQuantityExist(LocationFilterGlobal, Item."No.", BETFNColoursAssigned."Colour Code", BETFNCSizeRunsAssigned."Size Run") or
                                       CheckIfTransferReceiptQuantityExist(LocationFilterGlobal, Item."No.", BETFNColoursAssigned."Colour Code", BETFNCSizeRunsAssigned."Size Run")
                                       or CheckIfAdviceQuantityExist2(LocationFilterGlobal, Item."No.", BETFNColoursAssigned."Colour Code", BETFNCSizeRunsAssigned."Size Run")
                                       )
                                       then begin

                                    //### Bestandszeile
                                    InsertItemInventoryLine(tempBETFNAdvancedInventoryInfo,
                                                                Item."No.",
                                                                BETFNColoursAssigned."Colour Code",
                                                                BETFNCSizeRunsAssigned."Size Run",
                                                                NextEntryNo,
                                                                TempItemVariant,
                                                                Item);

                                    //### Bestandszeilen pro Lagerort
                                    InsertLocationInventoryLines(tempBETFNAdvancedInventoryInfo, NextEntryNo, TempItemVariant, Item);

                                    //### VK-Aufträge
                                    InsertSalesOrderLines(tempBETFNAdvancedInventoryInfo, NextEntryNo, Item, GroupLocations);

                                    //### Bestellungen
                                    InsertPurchaseOrderLines(tempBETFNAdvancedInventoryInfo, NextEntryNo, Item, GroupLocations);

                                    //### Avise
                                    InsertAdviceLines(tempBETFNAdvancedInventoryInfo, NextEntryNo, Item, GroupLocations);

                                    //### Montage Verbrauch
                                    InsertAssemblyConsumptionLines(tempBETFNAdvancedInventoryInfo, NextEntryNo, Item, GroupLocations);

                                    //### Montage Zugang:
                                    InsertAssemblyOutputLines(tempBETFNAdvancedInventoryInfo, NextEntryNo, Item, GroupLocations);

                                    //### Umlagerungsausgang:
                                    InsertTransferShipmentLines(tempBETFNAdvancedInventoryInfo, NextEntryNo, Item, GroupLocations);

                                    //### Umlagerungseingang:
                                    InsertTransferReceiptLines(tempBETFNAdvancedInventoryInfo, NextEntryNo, Item, GroupLocations);

                                    //### Produktion Zugang
                                    InsertProductionOutput(tempBETFNAdvancedInventoryInfo, NextEntryNo, Item, GroupLocations);

                                    //### Produktion Verbrauch
                                    InsertProductionConsumption(tempBETFNAdvancedInventoryInfo, NextEntryNo, Item, GroupLocations);
                                end;

                            until BETFNCSizeRunsAssigned.Next() = 0;
                    until BETFNColoursAssigned.Next() = 0;
                end;

            until Item.Next() = 0;
            BETFNDialogMgt.CloseDialog();
        end;

        tempBETFNAdvancedInventoryInfo.Reset();
        if tempBETFNAdvancedInventoryInfo.FindFirst() then;

        ConvertToDate2Friday(tempBETFNAdvancedInventoryInfo);

        //### 2. Durchlauf: Umsortieren und Einfügen von Leerzeilen, Summenzeilen, theoret. Beständen, etc.
        ResortTempTable(tempBETFNAdvancedInventoryInfo, GroupLocations);

        // e.g. remember used filters:
        OnAfterCreateAdvancedInventoryMatrix(TempBETFNAdvancedInventoryInfoGlobal2, tempBETFNAdvancedInventoryInfo);
    end;

    /// <summary>
    /// Calculate Inventory.
    /// </summary>
    /// <param name="LocationFilter">Text[100].</param>
    /// <param name="ItemNo">Code[20].</param>
    /// <param name="Variant">Code[10].</param>
    /// <param name="Quantity">VAR Decimal.</param>
    [Obsolete('#32289 Pending removal - Parameter length 1024/100->Inf. ', '24.2')]
    procedure CalculateInventory(LocationFilter: Text[100]; ItemNo: Code[20]; Variant: Code[10]; var Quantity: Decimal)
    var
        Item: Record Item;
        BETFNInventoryPerLocation: Query "BET FN Inventory Per Location";
    begin
        Clear(Quantity);
        Clear(BETFNInventoryPerLocation);
        // statt:
        // InventoryPerLocation_LQ.SetRange(ItemNo_Filter,ItemNo);
        // InventoryPerLocation_LQ.SetRange(Variant_Filter,Variant);
        // InventoryPerLocation_LQ.SetFilter(Location_Filter,LocationFilter);
        BETFNInventoryPerLocation.SetRange(ItemNo, ItemNo);
        BETFNInventoryPerLocation.SetRange(VariantCode, Variant);
        BETFNInventoryPerLocation.SetFilter(LocationCode, LocationFilter);
        BETFNInventoryPerLocation.SetRange(Type, Item.Type::Inventory);
        BETFNInventoryPerLocation.Open();
        while BETFNInventoryPerLocation.Read() do
            Quantity += BETFNInventoryPerLocation.InventoryQty_Sum;

        //STATT:
        // Clear(Quantity);
        //
        // FashionStat_LT.Reset();
        //
        // if LocationFilter <> '' then
        //  FashionStat_LT.SetFilter(LocFT, LocationFilter);
        //
        // if ItemNo <> '' then
        //  FashionStat_LT.SetRange(ItemFT, ItemNo);
        //
        // if ItemVariant_LT.Get(ItemNo, Variant) then  BEGIN
        //  FashionStat_LT.SetRange(SizeRunFT, ItemVariant_LT."Size Run");
        //  FashionStat_LT.SetRange(SizeFT, ItemVariant_LT.Size);
        //  FashionStat_LT.SetRange(ColourFT, ItemVariant_LT.Colour);
        //  FashionStat_LT.CalcFields("Inventory Quantity");
        //  Quantity := FashionStat_LT."Inventory Quantity";
        // end else begin
        //  Quantity := 0;
        // end;
    end;

    /// <summary>
    /// Calculate Inventory.
    /// </summary>
    /// <param name="LocationFilter">Text.</param>
    /// <param name="ItemNo">Code[20].</param>
    /// <param name="Variant">Code[10].</param>
    /// <param name="Quantity">VAR Decimal.</param>
    procedure CalculateInventory2(LocationFilter: Text; ItemNo: Code[20]; Variant: Code[10]; var Quantity: Decimal)
    var
        Item: Record Item;
        BETFNInventoryPerLocation: Query "BET FN Inventory Per Location";
    begin
        Clear(Quantity);
        Clear(BETFNInventoryPerLocation);

        BETFNInventoryPerLocation.SetRange(ItemNo, ItemNo);
        BETFNInventoryPerLocation.SetRange(VariantCode, Variant);
        BETFNInventoryPerLocation.SetFilter(LocationCode, LocationFilter);
        BETFNInventoryPerLocation.SetRange(Type, Item.Type::Inventory);

        BETFNInventoryPerLocation.Open();
        while BETFNInventoryPerLocation.Read() do
            Quantity += BETFNInventoryPerLocation.InventoryQty_Sum;
    end;

    /// <summary>
    /// Calculate Sales Quantity.
    /// </summary>
    /// <param name="Location">Code[10].</param>
    /// <param name="DocumentNo">Code[20].</param>
    /// <param name="ItemNo">Code[20].</param>
    /// <param name="Variant">Code[10].</param>
    /// <param name="StartDate">Date.</param>
    /// <param name="EndDate">Date.</param>
    /// <param name="Quantity">VAR Decimal.</param>
    procedure CalculateSalesQuantity(Location: Code[10]; DocumentNo: Code[20]; ItemNo: Code[20]; Variant: Code[10]; StartDate: Date; EndDate: Date; var Quantity: Decimal)
    var
        BETFNAdvancedInvtInfoSO: Query "BET FN Advanced Invt Info SO";
    begin
        Clear(Quantity);
        Clear(BETFNAdvancedInvtInfoSO);

        if Location <> '' then
            BETFNAdvancedInvtInfoSO.SetRange(Location_Code_Filter, Location);

        if DocumentNo <> '' then
            BETFNAdvancedInvtInfoSO.SetRange(Document_No_Filter, DocumentNo);

        if ItemNo <> '' then
            BETFNAdvancedInvtInfoSO.SetRange(No_Filter, ItemNo);

        if Variant <> '' then
            BETFNAdvancedInvtInfoSO.SetRange(Variant_Code_Filter, Variant);

        if EndDate <> 0D then
            BETFNAdvancedInvtInfoSO.SetRange(Shipment_Date, StartDate, EndDate)
        else
            if StartDate <> 0D then
                BETFNAdvancedInvtInfoSO.SetFilter(Shipment_Date, '>=%1', StartDate);
        BETFNAdvancedInvtInfoSO.SetFilter(OutstQtyBase_Filter, '>0');

        BETFNAdvancedInvtInfoSO.Open();
        while BETFNAdvancedInvtInfoSO.Read() do
            Quantity += BETFNAdvancedInvtInfoSO.Outstanding_Quantity_Base;
        BETFNAdvancedInvtInfoSO.Close();
    end;

    /// <summary>
    /// Calculate Purchase Quantity.
    /// </summary>
    /// <param name="Location">Code[10].</param>
    /// <param name="DocumentNo">Code[20].</param>
    /// <param name="ItemNo">Code[20].</param>
    /// <param name="Variant">Code[10].</param>
    /// <param name="StartDate">Date.</param>
    /// <param name="EndDate">Date.</param>
    /// <param name="Quantity">VAR Decimal.</param>
    procedure CalculatePurchaseQuantity(Location: Code[10]; DocumentNo: Code[20]; ItemNo: Code[20]; Variant: Code[10]; StartDate: Date; EndDate: Date; var Quantity: Decimal)
    var
        BETFNAdvancedInvtInfoPO: Query "BET FN Advanced Invt Info PO";
    begin
        Clear(Quantity);

        if Location <> '' then
            BETFNAdvancedInvtInfoPO.SetRange(Location_Code_Filter, Location);

        if DocumentNo <> '' then
            BETFNAdvancedInvtInfoPO.SetRange(Document_No_Filter, DocumentNo);

        if ItemNo <> '' then
            BETFNAdvancedInvtInfoPO.SetRange(No_Filter, ItemNo);

        if Variant <> '' then
            BETFNAdvancedInvtInfoPO.SetRange(Variant_Code_Filter, Variant);

        if EndDate <> 0D then
            BETFNAdvancedInvtInfoPO.SetRange(Expected_Receipt_Date, StartDate, EndDate)
        else
            if StartDate <> 0D then
                BETFNAdvancedInvtInfoPO.SetFilter(Expected_Receipt_Date, '>=%1', StartDate);
        BETFNAdvancedInvtInfoPO.SetFilter(OutstQtyBase_Filter, '>0');

        BETFNAdvancedInvtInfoPO.Open();
        while BETFNAdvancedInvtInfoPO.Read() do
            Quantity += BETFNAdvancedInvtInfoPO.Outstanding_Quantity_Base;
        BETFNAdvancedInvtInfoPO.Close();
    end;

    /// <summary>
    /// Calculate Advice Quantity.
    /// </summary>
    /// <param name="Location">Code[10].</param>
    /// <param name="DocumentNo">Code[20].</param>
    /// <param name="ItemNo">Code[20].</param>
    /// <param name="Variant">Code[10].</param>
    /// <param name="StartDate">Date.</param>
    /// <param name="EndDate">Date.</param>
    /// <param name="Quantity">VAR Decimal.</param>
    procedure CalculateAdviceQuantity(Location: Code[10]; DocumentNo: Code[20]; ItemNo: Code[20]; Variant: Code[10]; StartDate: Date; EndDate: Date; var Quantity: Decimal)
    var
        BETFNAdvancedInvtInfoAD: Query "BET FN Advanced Invt Info AD";
    begin
        Clear(Quantity);

        if Location <> '' then
            BETFNAdvancedInvtInfoAD.SetRange(Target_Location_Code_Filter, Location);

        if DocumentNo <> '' then
            BETFNAdvancedInvtInfoAD.SetRange(Document_No_Filter, DocumentNo);

        if ItemNo <> '' then
            BETFNAdvancedInvtInfoAD.SetRange(ItemNo_Filter, ItemNo);

        if Variant <> '' then
            BETFNAdvancedInvtInfoAD.SetRange(Variant_Code_Filter, Variant);

        if EndDate <> 0D then
            BETFNAdvancedInvtInfoAD.SetRange(Expected_Receipt_Date, StartDate, EndDate)
        else
            if StartDate <> 0D then
                BETFNAdvancedInvtInfoAD.SetFilter(Expected_Receipt_Date, '>=%1', StartDate);
        BETFNAdvancedInvtInfoAD.SetFilter(OutstQtyBase_Filter, '>0');

        BETFNAdvancedInvtInfoAD.Open();
        while BETFNAdvancedInvtInfoAD.Read() do
            Quantity += BETFNAdvancedInvtInfoAD.Outstanding_Quantity_Base;
        BETFNAdvancedInvtInfoAD.Close();
    end;

    /// <summary>
    /// Calculate Production Output Quantity.
    /// </summary>
    /// <param name="Location">Code[10].</param>
    /// <param name="DocumentNo">Code[20].</param>
    /// <param name="ItemNo">Code[20].</param>
    /// <param name="Variant">Code[10].</param>
    /// <param name="StartDate">Date.</param>
    /// <param name="EndDate">Date.</param>
    /// <param name="Quantity">VAR Decimal.</param>
    procedure CalculateProductionOutputQuantity(Location: Code[10]; DocumentNo: Code[20]; ItemNo: Code[20]; Variant: Code[10]; StartDate: Date; EndDate: Date; var Quantity: Decimal)
    var
        BETFNAdvancedInvtInfoPRO: Query "BET FN Advanced Invt Info PRO";
    begin
        Clear(Quantity);

        if Location <> '' then
            BETFNAdvancedInvtInfoPRO.SetRange(Location_Code_Filter, Location);

        if DocumentNo <> '' then
            BETFNAdvancedInvtInfoPRO.SetRange(ProdOrderNo_Filter, DocumentNo);

        if ItemNo <> '' then
            BETFNAdvancedInvtInfoPRO.SetRange(ItemNo_Filter, ItemNo);

        if Variant <> '' then
            BETFNAdvancedInvtInfoPRO.SetRange(Variant_Code_Filter, Variant);

        if EndDate <> 0D then
            BETFNAdvancedInvtInfoPRO.SetRange(Due_Date, StartDate, EndDate)
        else
            if StartDate <> 0D then
                BETFNAdvancedInvtInfoPRO.SetFilter(Due_Date, '>=%1', StartDate);
        BETFNAdvancedInvtInfoPRO.SetFilter(RemainingQtyBase_Filter, '>0');

        BETFNAdvancedInvtInfoPRO.Open();
        while BETFNAdvancedInvtInfoPRO.Read() do
            Quantity += BETFNAdvancedInvtInfoPRO.RemainingQtyBase;
        BETFNAdvancedInvtInfoPRO.Close();
    end;

    /// <summary>
    /// Calculate Production Consumption Quantity.
    /// </summary>
    /// <param name="Location">Code[10].</param>
    /// <param name="DocumentNo">Code[20].</param>
    /// <param name="ItemNo">Code[20].</param>
    /// <param name="Variant">Code[10].</param>
    /// <param name="StartDate">Date.</param>
    /// <param name="EndDate">Date.</param>
    /// <param name="Quantity">VAR Decimal.</param>
    procedure CalculateProductionConsumptionQuantity(Location: Code[10]; DocumentNo: Code[20]; ItemNo: Code[20]; Variant: Code[10]; StartDate: Date; EndDate: Date; var Quantity: Decimal)
    var
        BETFNAdvancedInvtInfoPRL: Query "BET FN Advanced Invt Info PRL";
    begin
        Clear(Quantity);

        if Location <> '' then
            BETFNAdvancedInvtInfoPRL.SetRange(Location_Code_Filter, Location);

        if DocumentNo <> '' then
            BETFNAdvancedInvtInfoPRL.SetRange(Prod_Order_No_Filter, DocumentNo);

        if ItemNo <> '' then
            BETFNAdvancedInvtInfoPRL.SetRange(ItemNo_Filter, ItemNo);

        if Variant <> '' then
            BETFNAdvancedInvtInfoPRL.SetRange(Variant_Code_Filter, Variant);

        if EndDate <> 0D then
            BETFNAdvancedInvtInfoPRL.SetRange(Due_Date, StartDate, EndDate)
        else
            if StartDate <> 0D then
                BETFNAdvancedInvtInfoPRL.SetFilter(Due_Date, '>=%1', StartDate);
        BETFNAdvancedInvtInfoPRL.SetFilter(RemainingQtyBase_Filter, '>0');

        BETFNAdvancedInvtInfoPRL.Open();
        while BETFNAdvancedInvtInfoPRL.Read() do
            Quantity += BETFNAdvancedInvtInfoPRL.Remaining_Qty_Base;
        BETFNAdvancedInvtInfoPRL.Close();
    end;

    /// <summary>
    /// Insert Item Inventory Line.
    /// </summary>
    /// <param name="tempBETFNAdvancedInventoryInfo">Temporary VAR Record "BET FN Advanced Inventory Info".</param>
    /// <param name="ItemNo">Code[20].</param>
    /// <param name="Colour">Code[35].</param>
    /// <param name="SizeRun">Code[10].</param>
    /// <param name="NextEntryNo">VAR Integer.</param>
    /// <param name="ItemVariant">VAR Record "Item Variant".</param>
    /// <param name="Item">Record Item.</param>
    procedure InsertItemInventoryLine(var tempBETFNAdvancedInventoryInfo: Record "BET FN Advanced Inventory Info" temporary; ItemNo: Code[20]; Colour: Code[35]; SizeRun: Code[10]; var NextEntryNo: Integer; var ItemVariant: Record "Item Variant"; Item: Record Item)
    var
        InventoryForColourTxt: Label 'Inventory for colour %1 %2', Comment = '%1, %2';
    begin
        tempBETFNAdvancedInventoryInfo.Init();
        tempBETFNAdvancedInventoryInfo."Entry No." := NextEntryNo;
        NextEntryNo += 1;
        tempBETFNAdvancedInventoryInfo."Line Type" := tempBETFNAdvancedInventoryInfo."Line Type"::Inventory;
        tempBETFNAdvancedInventoryInfo.Indentation := 0;
        tempBETFNAdvancedInventoryInfo."Item No." := ItemNo;
        tempBETFNAdvancedInventoryInfo."Vendor No." := Item."Vendor No.";
        tempBETFNAdvancedInventoryInfo."Item Description" := CopyStr(GetItemDescription(tempBETFNAdvancedInventoryInfo), 1, 100);
        tempBETFNAdvancedInventoryInfo.Colour := Colour;
        tempBETFNAdvancedInventoryInfo."Colour Text" := CopyStr(GetColourText(tempBETFNAdvancedInventoryInfo), 1, 50);
        tempBETFNAdvancedInventoryInfo."Size Run" := SizeRun;
        tempBETFNAdvancedInventoryInfo.Text :=
          SetTextIndentation(tempBETFNAdvancedInventoryInfo.Indentation)
          + StrSubstNo(InventoryForColourTxt, tempBETFNAdvancedInventoryInfo.Colour, tempBETFNAdvancedInventoryInfo."Colour Text");

        InsertDateInformation(tempBETFNAdvancedInventoryInfo, WorkDate());

        InsertVariants(tempBETFNAdvancedInventoryInfo, ItemVariant);

        //### Hauptzeile merken u.a. wegen Varianten RecRef
        CopyMainInventoryLineInformations(tempBETFNAdvancedInventoryInfo);

        InsertQuantityInformation(tempBETFNAdvancedInventoryInfo);
        tempBETFNAdvancedInventoryInfo."Line Type 2" := tempBETFNAdvancedInventoryInfo."Line Type 2"::Inventory;
        tempBETFNAdvancedInventoryInfo.Insert();
    end;

    /// <summary>
    /// Insert Location Inventory Lines.
    /// </summary>
    /// <param name="tempBETFNAdvancedInventoryInfo">Temporary VAR Record "BET FN Advanced Inventory Info".</param>
    /// <param name="NextEntryNo">VAR Integer.</param>
    /// <param name="tempItemVariant">Temporary VAR Record "Item Variant".</param>
    /// <param name="Item">Record Item.</param>
    /// <returns>Return value of type Boolean.</returns>
    procedure InsertLocationInventoryLines(var tempBETFNAdvancedInventoryInfo: Record "BET FN Advanced Inventory Info" temporary; var NextEntryNo: Integer; var tempItemVariant: Record "Item Variant" temporary; Item: Record Item): Boolean
    var
        Location: Record Location;
        LineCreated_L: Boolean;
        InventoryForLocationTxt: Label 'Inventory for location %1 %2', Comment = '%1, %2';
    begin
        LineCreated_L := false;
        Location.Reset();
        Location.SetRange("BET FN Advice Location", false);
        if LocationFilterGlobal <> '' then
            Location.SetFilter(Code, LocationFilterGlobal);
        if Location.FindSet() then
            repeat
                if CheckIfInventoryForLocationExist2(Location.Code, tempItemVariant) then begin
                    tempBETFNAdvancedInventoryInfo.Init();
                    tempBETFNAdvancedInventoryInfo := TempBETFNAdvancedInventoryInfoGlobal;
                    tempBETFNAdvancedInventoryInfo."Entry No." := NextEntryNo;
                    NextEntryNo += 1;
                    tempBETFNAdvancedInventoryInfo."Line Type" := tempBETFNAdvancedInventoryInfo."Line Type"::Location;
                    tempBETFNAdvancedInventoryInfo.Indentation := 1;
                    tempBETFNAdvancedInventoryInfo."Item No." := tempItemVariant."Item No.";
                    tempBETFNAdvancedInventoryInfo."Vendor No." := Item."Vendor No.";
                    tempBETFNAdvancedInventoryInfo."Location Code" := Location.Code;
                    tempBETFNAdvancedInventoryInfo.Text := SetTextIndentation(tempBETFNAdvancedInventoryInfo.Indentation)
                                                             + StrSubstNo(InventoryForLocationTxt, Location.Code, Location.Name);
                    InsertDateInformation(tempBETFNAdvancedInventoryInfo, WorkDate());
                    InsertQuantityInformation(tempBETFNAdvancedInventoryInfo);
                    tempBETFNAdvancedInventoryInfo."Line Type 2" := tempBETFNAdvancedInventoryInfo."Line Type 2"::Location;
                    tempBETFNAdvancedInventoryInfo.Insert();
                    BETFNAdvInvInfoLotNos.ShowLotNos2(tempBETFNAdvancedInventoryInfo, NextEntryNo, SizeFilterGlobal);
                    if not LineCreated_L then
                        LineCreated_L := true;
#pragma warning disable AL0432
#pragma warning disable AA0139
                    OnAfterInsertLocationInventoryLinesPerLocation(tempBETFNAdvancedInventoryInfo, TempBETFNAdvancedInventoryInfoGlobal, NextEntryNo, tempItemVariant, Item, SizeFilterGlobal);
#pragma warning restore AA0139
#pragma warning restore AL0432
                    OnAfterInsertLocationInventoryLinesPerLocation2(tempBETFNAdvancedInventoryInfo, TempBETFNAdvancedInventoryInfoGlobal, NextEntryNo, tempItemVariant, Item, SizeFilterGlobal);
                end;
            until Location.Next() = 0;

        exit(LineCreated_L);
    end;

    /// <summary>
    /// Insert Sales Order Lines.
    /// </summary>
    /// <param name="tempBETFNAdvancedInventoryInfo">Temporary VAR Record "BET FN Advanced Inventory Info".</param>
    /// <param name="NextEntryNo">VAR Integer.</param>
    /// <param name="Item">Record Item.</param>
    /// <param name="GroupLocations">Boolean.</param>
    /// <returns>Return value of type Boolean.</returns>
    procedure InsertSalesOrderLines(var tempBETFNAdvancedInventoryInfo: Record "BET FN Advanced Inventory Info" temporary; var NextEntryNo: Integer; Item: Record Item; GroupLocations: Boolean): Boolean
    var
        Location: Record Location;
    begin
        if GroupLocations then begin

            //### mit Lagerortgruppierung: je Lagerort einen separaten Block bilden
            Location.Reset();
            if LocationFilterGlobal <> '' then
                Location.SetFilter(Code, LocationFilterGlobal);

            if Location.FindSet() then
                repeat
                    InsertSalesOrderLinesDetail(tempBETFNAdvancedInventoryInfo, NextEntryNo, Item, Location.Code);
                until Location.Next() = 0;
        end else
            //### ohne Lagerortgruppierung:
            InsertSalesOrderLinesDetail(tempBETFNAdvancedInventoryInfo, NextEntryNo, Item, LocationFilterGlobal);
    end;

    local procedure InsertSalesOrderLinesDetail(var tempBETFNAdvancedInventoryInfo: Record "BET FN Advanced Inventory Info" temporary; var NextEntryNo: Integer; Item: Record Item; LocationFilter: Text)
    var
        BETFNAdvancedInvtInfoSO: Query "BET FN Advanced Invt Info SO";
        xDocumentNo: Code[20];
        xDate: Date;
        SalesOrderTxt: Label '%1 - Sales Order %2 - %3', Comment = '%1, %2, %3';
    begin
        if CheckIfSalesQuantityExist2(LocationFilter,
                                     TempBETFNAdvancedInventoryInfoGlobal."Item No.",
                                     TempBETFNAdvancedInventoryInfoGlobal.Colour,
                                     TempBETFNAdvancedInventoryInfoGlobal."Size Run") then begin
            BETFNAdvancedInvtInfoSO.SetFilter(Location_Code_Filter, LocationFilter);
            BETFNAdvancedInvtInfoSO.SetRange(No_Filter, TempBETFNAdvancedInventoryInfoGlobal."Item No.");
            BETFNAdvancedInvtInfoSO.SetRange(Colour_Filter, TempBETFNAdvancedInventoryInfoGlobal.Colour);
            BETFNAdvancedInvtInfoSO.SetRange(Size_Run_Filter, TempBETFNAdvancedInventoryInfoGlobal."Size Run");
            BETFNAdvancedInvtInfoSO.SetFilter(OutstQtyBase_Filter, '>0');
            BETFNAdvancedInvtInfoSO.Open();
            xDocumentNo := '';
            xDate := 0D;
            while BETFNAdvancedInvtInfoSO.Read() do

                if (xDocumentNo <> BETFNAdvancedInvtInfoSO.Document_No)
                  or (xDate <> BETFNAdvancedInvtInfoSO.Shipment_Date) then begin
                    xDocumentNo := BETFNAdvancedInvtInfoSO.Document_No;
                    xDate := BETFNAdvancedInvtInfoSO.Shipment_Date;

                    //### Auftragsdetails:
                    tempBETFNAdvancedInventoryInfo.Init();
                    tempBETFNAdvancedInventoryInfo := TempBETFNAdvancedInventoryInfoGlobal;
                    tempBETFNAdvancedInventoryInfo."Entry No." := NextEntryNo;
                    NextEntryNo += 1;
                    tempBETFNAdvancedInventoryInfo."Line Type" := tempBETFNAdvancedInventoryInfo."Line Type"::"Sales Order Detail";
                    tempBETFNAdvancedInventoryInfo."Line Type 2" := tempBETFNAdvancedInventoryInfo."Line Type 2"::Detail;
                    tempBETFNAdvancedInventoryInfo.Indentation := GetIndentationDetailLines();
                    tempBETFNAdvancedInventoryInfo."Item No." := Item."No.";
                    tempBETFNAdvancedInventoryInfo."Vendor No." := Item."Vendor No.";
                    tempBETFNAdvancedInventoryInfo."Item No. 2" := Item."No. 2";
                    tempBETFNAdvancedInventoryInfo."Location Code" := BETFNAdvancedInvtInfoSO.Location_Code;
                    tempBETFNAdvancedInventoryInfo."Document No." := BETFNAdvancedInvtInfoSO.Document_No;
                    tempBETFNAdvancedInventoryInfo."Order Type (variable)" := BETFNAdvancedInvtInfoSO.Order_Type_variable;
                    tempBETFNAdvancedInventoryInfo."Activity Date" := BETFNAdvancedInvtInfoSO.Shipment_Date;
                    tempBETFNAdvancedInventoryInfo."Option Order" := BETFNAdvancedInvtInfoSO.Option_Order;
                    tempBETFNAdvancedInventoryInfo.Text := SetTextIndentation(tempBETFNAdvancedInventoryInfo.Indentation) + StrSubstNo(SalesOrderTxt,
                                                                                                                   BETFNAdvancedInvtInfoSO.Order_Type_variable,
                                                                                                                   BETFNAdvancedInvtInfoSO.Document_No,
                                                                                                                   GetCustomerName(BETFNAdvancedInvtInfoSO.Sell_to_Customer_No));
                    InsertDateInformation(tempBETFNAdvancedInventoryInfo, BETFNAdvancedInvtInfoSO.Shipment_Date);
                    InsertQuantityInformation(tempBETFNAdvancedInventoryInfo);
                    tempBETFNAdvancedInventoryInfo.Insert();
                    BETFNAdvInvInfoLotNos.ShowLotNos2(tempBETFNAdvancedInventoryInfo, NextEntryNo, SizeFilterGlobal);
#pragma warning disable AL0432
#pragma warning disable AA0139
                    OnAfterInsertSalesOrderLinesDetail(tempBETFNAdvancedInventoryInfo, TempBETFNAdvancedInventoryInfoGlobal, NextEntryNo, Item, LocationFilter, SizeFilterGlobal, BETFNAdvancedInvtInfoSO);
#pragma warning restore AA0139
#pragma warning restore AL0432
                    OnAfterInsertSalesOrderLinesDetail2(tempBETFNAdvancedInventoryInfo, TempBETFNAdvancedInventoryInfoGlobal, NextEntryNo, Item, LocationFilter, SizeFilterGlobal, BETFNAdvancedInvtInfoSO);
                end;
        end;
    end;

    /// <summary>
    /// Insert Purchase Order Lines.
    /// </summary>
    /// <param name="tempBETFNAdvancedInventoryInfo">Temporary VAR Record "BET FN Advanced Inventory Info".</param>
    /// <param name="NextEntryNo">VAR Integer.</param>
    /// <param name="Item">Record Item.</param>
    /// <param name="GroupLocations">Boolean.</param>
    /// <returns>Return value of type Boolean.</returns>
    procedure InsertPurchaseOrderLines(var tempBETFNAdvancedInventoryInfo: Record "BET FN Advanced Inventory Info" temporary; var NextEntryNo: Integer; Item: Record Item; GroupLocations: Boolean): Boolean
    var
        Location: Record Location;
    begin
        if GroupLocations then begin

            //### mit Lagerortgruppierung: je Lagerort einen separaten Block bilden
            Location.Reset();
            if LocationFilterGlobal <> '' then
                Location.SetFilter(Code, LocationFilterGlobal);

            if Location.FindSet() then
                repeat
                    InsertPurchaseOrderLinesDetail(tempBETFNAdvancedInventoryInfo, NextEntryNo, Item, Location.Code);
                until Location.Next() = 0;
        end else
            //### ohne Lagerortgruppierung:
            InsertPurchaseOrderLinesDetail(tempBETFNAdvancedInventoryInfo, NextEntryNo, Item, LocationFilterGlobal);
    end;

    local procedure InsertPurchaseOrderLinesDetail(var tempBETFNAdvancedInventoryInfo: Record "BET FN Advanced Inventory Info" temporary; var NextEntryNo: Integer; Item: Record Item; LocationFilter: Text)
    var
        BETFNAdvancedInvtInfoPO: Query "BET FN Advanced Invt Info PO";
        xDocumentNo: Code[20];
        xDate: Date;
        PurchaseOrderTxt: Label '%1 - Purchase Order %2 - %3 - %4', Comment = '%1, %2, %3, %4';
    begin
        //### Detailzeilen EK-Bestellungen:

        if CheckIfPurchaseQuantityExist2(LocationFilter,
                                        TempBETFNAdvancedInventoryInfoGlobal."Item No.",
                                        TempBETFNAdvancedInventoryInfoGlobal.Colour,
                                        TempBETFNAdvancedInventoryInfoGlobal."Size Run") then begin
            BETFNAdvancedInvtInfoPO.SetFilter(Location_Code_Filter, LocationFilter);
            BETFNAdvancedInvtInfoPO.SetRange(No_Filter, TempBETFNAdvancedInventoryInfoGlobal."Item No.");
            BETFNAdvancedInvtInfoPO.SetRange(Colour_Filter, TempBETFNAdvancedInventoryInfoGlobal.Colour);
            BETFNAdvancedInvtInfoPO.SetRange(Size_Run_Filter, TempBETFNAdvancedInventoryInfoGlobal."Size Run");
            BETFNAdvancedInvtInfoPO.SetFilter(OutstQtyBase_Filter, '>0');
            BETFNAdvancedInvtInfoPO.Open();
            xDocumentNo := '';
            xDate := 0D;
            while BETFNAdvancedInvtInfoPO.Read() do
                if (xDocumentNo <> BETFNAdvancedInvtInfoPO.Document_No)
                  or (xDate <> BETFNAdvancedInvtInfoPO.Expected_Receipt_Date) then begin
                    xDocumentNo := BETFNAdvancedInvtInfoPO.Document_No;
                    xDate := BETFNAdvancedInvtInfoPO.Expected_Receipt_Date;

                    tempBETFNAdvancedInventoryInfo.Init();
                    tempBETFNAdvancedInventoryInfo := TempBETFNAdvancedInventoryInfoGlobal;
                    tempBETFNAdvancedInventoryInfo."Entry No." := NextEntryNo;
                    NextEntryNo += 1;
                    tempBETFNAdvancedInventoryInfo."Line Type" := tempBETFNAdvancedInventoryInfo."Line Type"::"Purchase Order Detail";
                    tempBETFNAdvancedInventoryInfo."Line Type 2" := tempBETFNAdvancedInventoryInfo."Line Type 2"::Detail;
                    tempBETFNAdvancedInventoryInfo.Indentation := GetIndentationDetailLines();
                    tempBETFNAdvancedInventoryInfo."Item No." := Item."No.";
                    tempBETFNAdvancedInventoryInfo."Vendor No." := Item."Vendor No.";
                    tempBETFNAdvancedInventoryInfo."Item No. 2" := Item."No. 2";
                    tempBETFNAdvancedInventoryInfo."Location Code" := BETFNAdvancedInvtInfoPO.Location_Code;
                    tempBETFNAdvancedInventoryInfo."Document No." := BETFNAdvancedInvtInfoPO.Document_No;
                    tempBETFNAdvancedInventoryInfo."Order Type (variable)" := BETFNAdvancedInvtInfoPO.Order_Type_variable;
                    tempBETFNAdvancedInventoryInfo."Activity Date" := BETFNAdvancedInvtInfoPO.Expected_Receipt_Date;
                    tempBETFNAdvancedInventoryInfo.Text := SetTextIndentation(tempBETFNAdvancedInventoryInfo.Indentation) + StrSubstNo(PurchaseOrderTxt,
                                                                                                                         BETFNAdvancedInvtInfoPO.Order_Type_variable,
                                                                                                                         BETFNAdvancedInvtInfoPO.Document_No,
                                                                                                                         BETFNAdvancedInvtInfoPO.Buy_from_Vendor_No,
                                                                                                                         GetVendorName(BETFNAdvancedInvtInfoPO.Buy_from_Vendor_No));

                    InsertDateInformation(tempBETFNAdvancedInventoryInfo, BETFNAdvancedInvtInfoPO.Expected_Receipt_Date);
                    InsertQuantityInformation(tempBETFNAdvancedInventoryInfo);
                    tempBETFNAdvancedInventoryInfo.Insert();
                    BETFNAdvInvInfoLotNos.ShowLotNos2(tempBETFNAdvancedInventoryInfo, NextEntryNo, SizeFilterGlobal);
#pragma warning disable AL0432
#pragma warning disable AA0139
                    OnAfterInsertPurchaseOrderLinesDetail(tempBETFNAdvancedInventoryInfo, TempBETFNAdvancedInventoryInfoGlobal, NextEntryNo, Item, LocationFilter, SizeFilterGlobal, BETFNAdvancedInvtInfoPO);
#pragma warning restore AA0139
#pragma warning restore AL0432
                    OnAfterInsertPurchaseOrderLinesDetail2(tempBETFNAdvancedInventoryInfo, TempBETFNAdvancedInventoryInfoGlobal, NextEntryNo, Item, LocationFilter, SizeFilterGlobal, BETFNAdvancedInvtInfoPO);
                end;
        end;
    end;

    /// <summary>
    /// Insert Advice Lines.
    /// </summary>
    /// <param name="tempBETFNAdvancedInventoryInfo">Temporary VAR Record "BET FN Advanced Inventory Info".</param>
    /// <param name="NextEntryNo">VAR Integer.</param>
    /// <param name="Item">Record Item.</param>
    /// <param name="GroupLocations">Boolean.</param>
    /// <returns>Return value of type Boolean.</returns>
    procedure InsertAdviceLines(var tempBETFNAdvancedInventoryInfo: Record "BET FN Advanced Inventory Info" temporary; var NextEntryNo: Integer; Item: Record Item; GroupLocations: Boolean): Boolean
    var
        Location: Record Location;
    begin
        if GroupLocations then begin

            //### mit Lagerortgruppierung: je Lagerort einen separaten Block bilden
            Location.Reset();
            if LocationFilterGlobal <> '' then
                Location.SetFilter(Code, LocationFilterGlobal);

            if Location.FindSet() then
                repeat
                    InsertAdviceLinesDetail(tempBETFNAdvancedInventoryInfo, NextEntryNo, Item, Location.Code);
                until Location.Next() = 0;
        end else
            //### ohne Lagerortgruppierung:
            InsertAdviceLinesDetail(tempBETFNAdvancedInventoryInfo, NextEntryNo, Item, LocationFilterGlobal);
    end;

    local procedure InsertAdviceLinesDetail(var tempBETFNAdvancedInventoryInfo: Record "BET FN Advanced Inventory Info" temporary; var NextEntryNo: Integer; Item: Record Item; LocationFilter: Text)
    var
        BETFNAdvancedInvtInfoAD: Query "BET FN Advanced Invt Info AD";
        xDocumentNo: Code[20];
        xDate: Date;
        AdviceTxt: Label '%1 - Advice %2 - %3 - %4', Comment = '%1, %2, %3, %4';
    begin
        //### Detailzeilen EK-Bestellungen:
        if CheckIfAdviceQuantityExist2(LocationFilter,
                                      TempBETFNAdvancedInventoryInfoGlobal."Item No.",
                                      TempBETFNAdvancedInventoryInfoGlobal.Colour,
                                      TempBETFNAdvancedInventoryInfoGlobal."Size Run") then begin
            BETFNAdvancedInvtInfoAD.SetFilter(Target_Location_Code_Filter, LocationFilter);
            BETFNAdvancedInvtInfoAD.SetRange(ItemNo_Filter, TempBETFNAdvancedInventoryInfoGlobal."Item No.");
            BETFNAdvancedInvtInfoAD.SetRange(Colour_Filter, TempBETFNAdvancedInventoryInfoGlobal.Colour);
            BETFNAdvancedInvtInfoAD.SetRange(Size_Run_Filter, TempBETFNAdvancedInventoryInfoGlobal."Size Run");
            BETFNAdvancedInvtInfoAD.SetFilter(OutstQtyBase_Filter, '>0');
            BETFNAdvancedInvtInfoAD.Open();
            xDocumentNo := '';
            xDate := 0D;
            while BETFNAdvancedInvtInfoAD.Read() do
                if (xDocumentNo <> BETFNAdvancedInvtInfoAD.Document_No)
                  or (xDate <> BETFNAdvancedInvtInfoAD.Expected_Receipt_Date) then begin
                    xDocumentNo := BETFNAdvancedInvtInfoAD.Document_No;
                    xDate := BETFNAdvancedInvtInfoAD.Expected_Receipt_Date;

                    tempBETFNAdvancedInventoryInfo.Init();
                    tempBETFNAdvancedInventoryInfo := TempBETFNAdvancedInventoryInfoGlobal;
                    tempBETFNAdvancedInventoryInfo."Entry No." := NextEntryNo;
                    NextEntryNo += 1;
                    tempBETFNAdvancedInventoryInfo."Line Type" := tempBETFNAdvancedInventoryInfo."Line Type"::"Advice Order Detail";
                    tempBETFNAdvancedInventoryInfo."Line Type 2" := tempBETFNAdvancedInventoryInfo."Line Type 2"::Detail;
                    tempBETFNAdvancedInventoryInfo.Indentation := GetIndentationDetailLines();
                    tempBETFNAdvancedInventoryInfo."Item No." := Item."No.";
                    tempBETFNAdvancedInventoryInfo."Vendor No." := Item."Vendor No.";
                    tempBETFNAdvancedInventoryInfo."Item No. 2" := Item."No. 2";
                    tempBETFNAdvancedInventoryInfo."Location Code" := BETFNAdvancedInvtInfoAD.Target_Location_Code;
                    tempBETFNAdvancedInventoryInfo."Document No." := BETFNAdvancedInvtInfoAD.Document_No;
                    tempBETFNAdvancedInventoryInfo."Activity Date" := BETFNAdvancedInvtInfoAD.Expected_Receipt_Date;
                    tempBETFNAdvancedInventoryInfo.Text := SetTextIndentation(tempBETFNAdvancedInventoryInfo.Indentation) + StrSubstNo(AdviceTxt,
                                                                                                                         BETFNAdvancedInvtInfoAD.Order_Type_variable,
                                                                                                                         BETFNAdvancedInvtInfoAD.Document_No,
                                                                                                                         BETFNAdvancedInvtInfoAD.Buy_from_Vendor_No,
                                                                                                                         GetVendorName(BETFNAdvancedInvtInfoAD.Buy_from_Vendor_No));

                    InsertDateInformation(tempBETFNAdvancedInventoryInfo, BETFNAdvancedInvtInfoAD.Expected_Receipt_Date);
                    InsertQuantityInformation(tempBETFNAdvancedInventoryInfo);
                    tempBETFNAdvancedInventoryInfo.Insert();
                    BETFNAdvInvInfoLotNos.ShowLotNos2(tempBETFNAdvancedInventoryInfo, NextEntryNo, SizeFilterGlobal);
#pragma warning disable AL0432
#pragma warning disable AA0139
                    OnAfterInsertInsertAdviceLinesDetail(tempBETFNAdvancedInventoryInfo, TempBETFNAdvancedInventoryInfoGlobal, NextEntryNo, Item, LocationFilter, SizeFilterGlobal, BETFNAdvancedInvtInfoAD);
#pragma warning restore AA0139
#pragma warning restore AL0432
                    OnAfterInsertInsertAdviceLinesDetail2(tempBETFNAdvancedInventoryInfo, TempBETFNAdvancedInventoryInfoGlobal, NextEntryNo, Item, LocationFilter, SizeFilterGlobal, BETFNAdvancedInvtInfoAD);
                end;
        end;
    end;

    /// <summary>
    /// Insert Production Output.
    /// </summary>
    /// <param name="tempBETFNAdvancedInventoryInfo">Temporary VAR Record "BET FN Advanced Inventory Info".</param>
    /// <param name="NextEntryNo">VAR Integer.</param>
    /// <param name="Item">Record Item.</param>
    /// <param name="GroupLocations">Boolean.</param>
    /// <returns>Return value of type Boolean.</returns>
    procedure InsertProductionOutput(var tempBETFNAdvancedInventoryInfo: Record "BET FN Advanced Inventory Info" temporary; var NextEntryNo: Integer; Item: Record Item; GroupLocations: Boolean): Boolean
    var
        Location: Record Location;
    begin
        if GroupLocations then begin

            //### mit Lagerortgruppierung: je Lagerort einen separaten Block bilden
            Location.Reset();
            if LocationFilterGlobal <> '' then
                Location.SetFilter(Code, LocationFilterGlobal);

            if Location.FindSet() then
                repeat
                    InsertProductionOutputDetail(tempBETFNAdvancedInventoryInfo, NextEntryNo, Item, Location.Code);
                until Location.Next() = 0;
        end else
            //### ohne Lagerortgruppierung:
            InsertProductionOutputDetail(tempBETFNAdvancedInventoryInfo, NextEntryNo, Item, LocationFilterGlobal);
    end;

    local procedure InsertProductionOutputDetail(var tempBETFNAdvancedInventoryInfo: Record "BET FN Advanced Inventory Info" temporary; var NextEntryNo: Integer; Item: Record Item; LocationFilter: Text)
    var
        BETFNAdvancedInvtInfoPRO: Query "BET FN Advanced Invt Info PRO";
        xDocumentNo: Code[20];
        xDate: Date;
        ProdOutputTxt: Label '%1 - Prod.Output %2 - %3 - %4', Comment = '%1, %2, %3, %4';
    begin
        //### Detailzeilen FA Zugang:
        if CheckIfProductionOutputQuantityExist2(LocationFilter,
                                                TempBETFNAdvancedInventoryInfoGlobal."Item No.",
                                                TempBETFNAdvancedInventoryInfoGlobal.Colour,
                                                TempBETFNAdvancedInventoryInfoGlobal."Size Run") then begin
            BETFNAdvancedInvtInfoPRO.SetFilter(Location_Code_Filter, LocationFilter);
            BETFNAdvancedInvtInfoPRO.SetRange(ItemNo_Filter, TempBETFNAdvancedInventoryInfoGlobal."Item No.");
            BETFNAdvancedInvtInfoPRO.SetRange(Colour_Filter, TempBETFNAdvancedInventoryInfoGlobal.Colour);
            BETFNAdvancedInvtInfoPRO.SetRange(Size_Run_Filter, TempBETFNAdvancedInventoryInfoGlobal."Size Run");
            BETFNAdvancedInvtInfoPRO.SetFilter(RemainingQtyBase_Filter, '>0');
            BETFNAdvancedInvtInfoPRO.Open();
            xDocumentNo := '';
            xDate := 0D;
            while BETFNAdvancedInvtInfoPRO.Read() do
                if (xDocumentNo <> BETFNAdvancedInvtInfoPRO.Prod_Order_No)
                  or (xDate <> BETFNAdvancedInvtInfoPRO.Due_Date) then begin
                    xDocumentNo := BETFNAdvancedInvtInfoPRO.Prod_Order_No;
                    xDate := BETFNAdvancedInvtInfoPRO.Due_Date;

                    tempBETFNAdvancedInventoryInfo.Init();
                    tempBETFNAdvancedInventoryInfo := TempBETFNAdvancedInventoryInfoGlobal;
                    tempBETFNAdvancedInventoryInfo."Entry No." := NextEntryNo;
                    NextEntryNo += 1;
                    tempBETFNAdvancedInventoryInfo."Line Type" := tempBETFNAdvancedInventoryInfo."Line Type"::"Production Output Detail";
                    tempBETFNAdvancedInventoryInfo."Line Type 2" := tempBETFNAdvancedInventoryInfo."Line Type 2"::Detail;
                    tempBETFNAdvancedInventoryInfo.Indentation := GetIndentationDetailLines();
                    tempBETFNAdvancedInventoryInfo."Item No." := Item."No.";
                    tempBETFNAdvancedInventoryInfo."Vendor No." := Item."Vendor No.";
                    tempBETFNAdvancedInventoryInfo."Item No. 2" := Item."No. 2";
                    tempBETFNAdvancedInventoryInfo."Location Code" := BETFNAdvancedInvtInfoPRO.Location_Code;
                    tempBETFNAdvancedInventoryInfo."Document No." := BETFNAdvancedInvtInfoPRO.Prod_Order_No;
                    tempBETFNAdvancedInventoryInfo."Activity Date" := BETFNAdvancedInvtInfoPRO.Due_Date;
                    tempBETFNAdvancedInventoryInfo.Text := SetTextIndentation(tempBETFNAdvancedInventoryInfo.Indentation) + StrSubstNo(ProdOutputTxt,
                                                                                                                         '',
                                                                                                                         BETFNAdvancedInvtInfoPRO.Prod_Order_No,
                                                                                                                         '',
                                                                                                                         GetVendorName(''));

                    InsertDateInformation(tempBETFNAdvancedInventoryInfo, BETFNAdvancedInvtInfoPRO.Due_Date);
                    InsertQuantityInformation(tempBETFNAdvancedInventoryInfo);
                    tempBETFNAdvancedInventoryInfo.Insert();
                    BETFNAdvInvInfoLotNos.ShowLotNos2(tempBETFNAdvancedInventoryInfo, NextEntryNo, SizeFilterGlobal);
#pragma warning disable AL0432
#pragma warning disable AA0139
                    OnAfterInsertProductionOutputDetail(tempBETFNAdvancedInventoryInfo, TempBETFNAdvancedInventoryInfoGlobal, NextEntryNo, Item, LocationFilter, SizeFilterGlobal, BETFNAdvancedInvtInfoPRO);
#pragma warning restore AA0139
#pragma warning restore AL0432
                    OnAfterInsertProductionOutputDetail2(tempBETFNAdvancedInventoryInfo, TempBETFNAdvancedInventoryInfoGlobal, NextEntryNo, Item, LocationFilter, SizeFilterGlobal, BETFNAdvancedInvtInfoPRO);
                end;
        end;
    end;

    /// <summary>
    /// Insert Production Consumption.
    /// </summary>
    /// <param name="tempBETFNAdvancedInventoryInfo">Temporary VAR Record "BET FN Advanced Inventory Info".</param>
    /// <param name="NextEntryNo">VAR Integer.</param>
    /// <param name="Item">Record Item.</param>
    /// <param name="GroupLocations">Boolean.</param>
    /// <returns>Return value of type Boolean.</returns>
    procedure InsertProductionConsumption(var tempBETFNAdvancedInventoryInfo: Record "BET FN Advanced Inventory Info" temporary; var NextEntryNo: Integer; Item: Record Item; GroupLocations: Boolean): Boolean
    var
        Location: Record Location;
    begin
        if GroupLocations then begin

            //### mit Lagerortgruppierung: je Lagerort einen separaten Block bilden
            Location.Reset();
            if LocationFilterGlobal <> '' then
                Location.SetFilter(Code, LocationFilterGlobal);

            if Location.FindSet() then
                repeat
                    InsertProductionConsumptionDetail(tempBETFNAdvancedInventoryInfo, NextEntryNo, Item, Location.Code);
                until Location.Next() = 0;
        end else
            //### ohne Lagerortgruppierung:
            InsertProductionConsumptionDetail(tempBETFNAdvancedInventoryInfo, NextEntryNo, Item, LocationFilterGlobal);
    end;

    local procedure InsertProductionConsumptionDetail(var tempBETFNAdvancedInventoryInfo: Record "BET FN Advanced Inventory Info" temporary; var NextEntryNo: Integer; Item: Record Item; LocationFilter: Text)
    var
        BETFNAdvancedInvtInfoPRL: Query "BET FN Advanced Invt Info PRL";
        xDocumentNo: Code[20];
        xDate: Date;
        ProdOutputTxt: Label '%1 - Prod.Output %2 - %3 - %4', Comment = '%1, %2, %3, %4';
    begin
        //### Detailzeilen FA Verbrauch:
        if CheckIfProductionConsumptionQuantityExist2(LocationFilter,
                                                      TempBETFNAdvancedInventoryInfoGlobal."Item No.",
                                                      TempBETFNAdvancedInventoryInfoGlobal.Colour,
                                                      TempBETFNAdvancedInventoryInfoGlobal."Size Run") then begin
            BETFNAdvancedInvtInfoPRL.SetFilter(Location_Code_Filter, LocationFilter);
            BETFNAdvancedInvtInfoPRL.SetRange(ItemNo_Filter, TempBETFNAdvancedInventoryInfoGlobal."Item No.");
            BETFNAdvancedInvtInfoPRL.SetRange(Colour_Filter, TempBETFNAdvancedInventoryInfoGlobal.Colour);
            BETFNAdvancedInvtInfoPRL.SetRange(Size_Run_Filter, TempBETFNAdvancedInventoryInfoGlobal."Size Run");
            BETFNAdvancedInvtInfoPRL.SetFilter(RemainingQtyBase_Filter, '>0');
            BETFNAdvancedInvtInfoPRL.Open();
            xDocumentNo := '';
            xDate := 0D;
            while BETFNAdvancedInvtInfoPRL.Read() do
                if (xDocumentNo <> BETFNAdvancedInvtInfoPRL.Prod_Order_No)
                  or (xDate <> BETFNAdvancedInvtInfoPRL.Due_Date) then begin
                    xDocumentNo := BETFNAdvancedInvtInfoPRL.Prod_Order_No;
                    xDate := BETFNAdvancedInvtInfoPRL.Due_Date;

                    tempBETFNAdvancedInventoryInfo.Init();
                    tempBETFNAdvancedInventoryInfo := TempBETFNAdvancedInventoryInfoGlobal;
                    tempBETFNAdvancedInventoryInfo."Entry No." := NextEntryNo;
                    NextEntryNo += 1;
                    tempBETFNAdvancedInventoryInfo."Line Type" := tempBETFNAdvancedInventoryInfo."Line Type"::"Production Consumption Detail";
                    tempBETFNAdvancedInventoryInfo."Line Type 2" := tempBETFNAdvancedInventoryInfo."Line Type 2"::Detail;
                    tempBETFNAdvancedInventoryInfo.Indentation := GetIndentationDetailLines();
                    tempBETFNAdvancedInventoryInfo."Item No." := Item."No.";
                    tempBETFNAdvancedInventoryInfo."Vendor No." := Item."Vendor No.";
                    tempBETFNAdvancedInventoryInfo."Item No. 2" := Item."No. 2";
                    tempBETFNAdvancedInventoryInfo."Location Code" := BETFNAdvancedInvtInfoPRL.Location_Code;
                    tempBETFNAdvancedInventoryInfo."Document No." := BETFNAdvancedInvtInfoPRL.Prod_Order_No;
                    tempBETFNAdvancedInventoryInfo."Activity Date" := BETFNAdvancedInvtInfoPRL.Due_Date;
                    tempBETFNAdvancedInventoryInfo.Text := SetTextIndentation(tempBETFNAdvancedInventoryInfo.Indentation) + StrSubstNo(ProdOutputTxt,
                                                                                                                         '',
                                                                                                                         BETFNAdvancedInvtInfoPRL.Prod_Order_No,
                                                                                                                         '',
                                                                                                                         GetVendorName(''));

                    InsertDateInformation(tempBETFNAdvancedInventoryInfo, BETFNAdvancedInvtInfoPRL.Due_Date);
                    InsertQuantityInformation(tempBETFNAdvancedInventoryInfo);
                    tempBETFNAdvancedInventoryInfo.Insert();
                    BETFNAdvInvInfoLotNos.ShowLotNos2(tempBETFNAdvancedInventoryInfo, NextEntryNo, SizeFilterGlobal);
#pragma warning disable AL0432
#pragma warning disable AA0139
                    OnAfterInsertProductionConsumptionDetail(tempBETFNAdvancedInventoryInfo, TempBETFNAdvancedInventoryInfoGlobal, NextEntryNo, Item, LocationFilter, SizeFilterGlobal, BETFNAdvancedInvtInfoPRL);
#pragma warning restore AA0139
#pragma warning restore AL0432
                    OnAfterInsertProductionConsumptionDetail2(tempBETFNAdvancedInventoryInfo, TempBETFNAdvancedInventoryInfoGlobal, NextEntryNo, Item, LocationFilter, SizeFilterGlobal, BETFNAdvancedInvtInfoPRL);
                end;
        end;
    end;

    local procedure InsertAssemblyConsumptionLines(var tempBETFNAdvancedInventoryInfo: Record "BET FN Advanced Inventory Info" temporary; var NextEntryNo: Integer; Item: Record Item; GroupLocations: Boolean): Boolean
    var
        Location: Record Location;
    begin
        //Assembly Lines
        if GroupLocations then begin
            //### mit Lagerortgruppierung: je Lagerort einen separaten Block bilden
            Location.Reset();
            if LocationFilterGlobal <> '' then
                Location.SetFilter(Code, LocationFilterGlobal);

            if Location.FindSet() then
                repeat
                    InsertAssemblyConsumptionLinesDetail(tempBETFNAdvancedInventoryInfo, NextEntryNo, Item, Location.Code);
                until Location.Next() = 0;
        end else
            //### ohne Lagerortgruppierung:
            InsertAssemblyConsumptionLinesDetail(tempBETFNAdvancedInventoryInfo, NextEntryNo, Item, LocationFilterGlobal);
    end;

    local procedure InsertAssemblyConsumptionLinesDetail(var tempBETFNAdvancedInventoryInfo: Record "BET FN Advanced Inventory Info" temporary; var NextEntryNo: Integer; Item: Record Item; LocationFilter: Text)
    var
        BETFNAdvancedInvtInfoAC: Query "BET FN Advanced Invt Info AC";
        xDocumentNo: Code[20];
        AssemblyConsumptionTxt: Label '%1 - Assembly comsumption', Comment = '%1';
    begin
        //### Montageverbrauch Detailzeilen

        if CheckIfAssemblyConsumptionQuantityExist(LocationFilter,
                                                  TempBETFNAdvancedInventoryInfoGlobal."Item No.",
                                                  TempBETFNAdvancedInventoryInfoGlobal.Colour,
                                                  TempBETFNAdvancedInventoryInfoGlobal."Size Run") then begin
            BETFNAdvancedInvtInfoAC.SetFilter(Location_Code_Filter, LocationFilter);
            BETFNAdvancedInvtInfoAC.SetRange(No_Filter, TempBETFNAdvancedInventoryInfoGlobal."Item No.");
            BETFNAdvancedInvtInfoAC.SetRange(Colour_Filter, TempBETFNAdvancedInventoryInfoGlobal.Colour);
            BETFNAdvancedInvtInfoAC.SetRange(Size_Run_Filter, TempBETFNAdvancedInventoryInfoGlobal."Size Run");
            BETFNAdvancedInvtInfoAC.SetFilter(Remaining_Quantity_Filter, '>0');
            BETFNAdvancedInvtInfoAC.Open();
            xDocumentNo := '';
            while BETFNAdvancedInvtInfoAC.Read() do
                if (xDocumentNo <> BETFNAdvancedInvtInfoAC.Document_No) then begin
                    xDocumentNo := BETFNAdvancedInvtInfoAC.Document_No;

                    //### Montagedetails
                    tempBETFNAdvancedInventoryInfo.Init();
                    tempBETFNAdvancedInventoryInfo := TempBETFNAdvancedInventoryInfoGlobal;
                    tempBETFNAdvancedInventoryInfo."Entry No." := NextEntryNo;
                    NextEntryNo += 1;
                    tempBETFNAdvancedInventoryInfo."Line Type" := tempBETFNAdvancedInventoryInfo."Line Type"::"Assembly Cons. Detail";
                    tempBETFNAdvancedInventoryInfo."Line Type 2" := tempBETFNAdvancedInventoryInfo."Line Type 2"::Detail;
                    tempBETFNAdvancedInventoryInfo.Indentation := GetIndentationDetailLines();
                    tempBETFNAdvancedInventoryInfo."Item No." := Item."No.";
                    tempBETFNAdvancedInventoryInfo."Vendor No." := Item."Vendor No.";
                    tempBETFNAdvancedInventoryInfo."Item No. 2" := Item."No. 2";
                    tempBETFNAdvancedInventoryInfo."Location Code" := BETFNAdvancedInvtInfoAC.Location_Code;
                    tempBETFNAdvancedInventoryInfo."Document No." := BETFNAdvancedInvtInfoAC.Document_No;

                    tempBETFNAdvancedInventoryInfo."Activity Date" := BETFNAdvancedInvtInfoAC.Due_Date;
                    tempBETFNAdvancedInventoryInfo.Text := SetTextIndentation(tempBETFNAdvancedInventoryInfo.Indentation)
                                                               + StrSubstNo(AssemblyConsumptionTxt, BETFNAdvancedInvtInfoAC.Document_No);

                    InsertDateInformation(tempBETFNAdvancedInventoryInfo, BETFNAdvancedInvtInfoAC.Due_Date);

                    InsertQuantityInformation(tempBETFNAdvancedInventoryInfo);
                    tempBETFNAdvancedInventoryInfo.Insert();
                    BETFNAdvInvInfoLotNos.ShowLotNos2(tempBETFNAdvancedInventoryInfo, NextEntryNo, SizeFilterGlobal);
#pragma warning disable AL0432
#pragma warning disable AA0139
                    OnAfterInsertAssemblyConsumptionLinesDetail(tempBETFNAdvancedInventoryInfo, TempBETFNAdvancedInventoryInfoGlobal, NextEntryNo, Item, LocationFilter, SizeFilterGlobal, BETFNAdvancedInvtInfoAC);
#pragma warning restore AA0139
#pragma warning restore AL0432
                    OnAfterInsertAssemblyConsumptionLinesDetail2(tempBETFNAdvancedInventoryInfo, TempBETFNAdvancedInventoryInfoGlobal, NextEntryNo, Item, LocationFilter, SizeFilterGlobal, BETFNAdvancedInvtInfoAC);
                end;
        end;
    end;

    /// <summary>
    /// Insert Assembly Output Lines.
    /// </summary>
    /// <param name="tempBETFNAdvancedInventoryInfo">Temporary VAR Record "BET FN Advanced Inventory Info".</param>
    /// <param name="NextEntryNo">VAR Integer.</param>
    /// <param name="Item">Record Item.</param>
    /// <param name="GroupLocations">Boolean.</param>
    /// <returns>Return value of type Boolean.</returns>
    procedure InsertAssemblyOutputLines(var tempBETFNAdvancedInventoryInfo: Record "BET FN Advanced Inventory Info" temporary; var NextEntryNo: Integer; Item: Record Item; GroupLocations: Boolean): Boolean
    var
        Location: Record Location;
    begin
        //Assembly Header

        if GroupLocations then begin

            //### mit Lagerortgruppierung: je Lagerort einen separaten Block bilden
            Location.Reset();
            if LocationFilterGlobal <> '' then
                Location.SetFilter(Code, LocationFilterGlobal);

            if Location.FindSet() then
                repeat
                    InsertAssemblyOutputLinesDetail(tempBETFNAdvancedInventoryInfo, NextEntryNo, Item, Location.Code);
                until Location.Next() = 0;
        end else
            //### ohne Lagerortgruppierung:
            InsertAssemblyOutputLinesDetail(tempBETFNAdvancedInventoryInfo, NextEntryNo, Item, LocationFilterGlobal);
    end;

    local procedure InsertAssemblyOutputLinesDetail(var tempBETFNAdvancedInventoryInfo: Record "BET FN Advanced Inventory Info" temporary; var NextEntryNo: Integer; Item: Record Item; LocationFilter: Text)
    var
        BETFNAdvancedInvtInfoAO: Query "BET FN Advanced Invt Info AO";
        xDocumentNo: Code[20];
        xDate: Date;
        AssemblyOutputTxt: Label '%1 - Assembly Output', Comment = '%1';
    begin
        //### Montagezugänge

        if CheckIfAssemblyOutputQuantityExist(LocationFilter,
                                              TempBETFNAdvancedInventoryInfoGlobal."Item No.",
                                              TempBETFNAdvancedInventoryInfoGlobal.Colour,
                                              TempBETFNAdvancedInventoryInfoGlobal."Size Run") then begin
            BETFNAdvancedInvtInfoAO.SetFilter(Location_Code_Filter, LocationFilter);
            BETFNAdvancedInvtInfoAO.SetRange(ItemNo_Filter, TempBETFNAdvancedInventoryInfoGlobal."Item No.");
            BETFNAdvancedInvtInfoAO.SetRange(Colour_Filter, TempBETFNAdvancedInventoryInfoGlobal.Colour);
            BETFNAdvancedInvtInfoAO.SetRange(Size_Run_Filter, TempBETFNAdvancedInventoryInfoGlobal."Size Run");
            BETFNAdvancedInvtInfoAO.SetFilter(Remaining_Quantity_Filter, '>0');
            BETFNAdvancedInvtInfoAO.Open();
            xDocumentNo := '';
            xDate := 0D;
            while BETFNAdvancedInvtInfoAO.Read() do

                if (xDocumentNo <> BETFNAdvancedInvtInfoAO.Document_No)
                  or (xDate <> BETFNAdvancedInvtInfoAO.Due_Date) then begin
                    xDocumentNo := BETFNAdvancedInvtInfoAO.Document_No;
                    xDate := BETFNAdvancedInvtInfoAO.Due_Date;

                    tempBETFNAdvancedInventoryInfo.Init();
                    tempBETFNAdvancedInventoryInfo := TempBETFNAdvancedInventoryInfoGlobal;
                    tempBETFNAdvancedInventoryInfo."Entry No." := NextEntryNo;
                    NextEntryNo += 1;
                    tempBETFNAdvancedInventoryInfo."Line Type" := tempBETFNAdvancedInventoryInfo."Line Type"::"Assembly Output Detail";
                    tempBETFNAdvancedInventoryInfo."Line Type 2" := tempBETFNAdvancedInventoryInfo."Line Type 2"::Detail;
                    tempBETFNAdvancedInventoryInfo.Indentation := GetIndentationDetailLines();
                    tempBETFNAdvancedInventoryInfo."Item No." := Item."No.";
                    tempBETFNAdvancedInventoryInfo."Vendor No." := Item."Vendor No.";
                    tempBETFNAdvancedInventoryInfo."Item No. 2" := Item."No. 2";
                    tempBETFNAdvancedInventoryInfo."Location Code" := BETFNAdvancedInvtInfoAO.Location_Code;
                    tempBETFNAdvancedInventoryInfo."Document No." := BETFNAdvancedInvtInfoAO.Document_No;
                    tempBETFNAdvancedInventoryInfo."Activity Date" := BETFNAdvancedInvtInfoAO.Due_Date;
                    tempBETFNAdvancedInventoryInfo.Text := SetTextIndentation(tempBETFNAdvancedInventoryInfo.Indentation)
                                                               + StrSubstNo(AssemblyOutputTxt, BETFNAdvancedInvtInfoAO.Document_No);

                    InsertDateInformation(tempBETFNAdvancedInventoryInfo, BETFNAdvancedInvtInfoAO.Due_Date);
                    InsertQuantityInformation(tempBETFNAdvancedInventoryInfo);
                    tempBETFNAdvancedInventoryInfo.Insert();
                    BETFNAdvInvInfoLotNos.ShowLotNos2(tempBETFNAdvancedInventoryInfo, NextEntryNo, SizeFilterGlobal);
#pragma warning disable AL0432
#pragma warning disable AA0139
                    OnAfterInsertAssemblyOutputLinesDetail(tempBETFNAdvancedInventoryInfo, TempBETFNAdvancedInventoryInfoGlobal, NextEntryNo, Item, LocationFilter, SizeFilterGlobal, BETFNAdvancedInvtInfoAO);
#pragma warning restore AA0139
#pragma warning restore AL0432
                    OnAfterInsertAssemblyOutputLinesDetail2(tempBETFNAdvancedInventoryInfo, TempBETFNAdvancedInventoryInfoGlobal, NextEntryNo, Item, LocationFilter, SizeFilterGlobal, BETFNAdvancedInvtInfoAO);
                end;
        end;
    end;

    local procedure InsertTransferShipmentLines(var tempBETFNAdvancedInventoryInfo: Record "BET FN Advanced Inventory Info" temporary; var NextEntryNo: Integer; Item: Record Item; GroupLocations: Boolean): Boolean
    var
        Location: Record Location;
    begin
        //Umlagerungsausgänge

        if GroupLocations then begin

            //### mit Lagerortgruppierung: je Lagerort einen separaten Block bilden
            Location.Reset();
            if LocationFilterGlobal <> '' then
                Location.SetFilter(Code, LocationFilterGlobal);

            if Location.FindSet() then
                repeat
                    InsertTransferShipmentLinesDetail(tempBETFNAdvancedInventoryInfo, NextEntryNo, Item, Location.Code);
                until Location.Next() = 0;
        end else
            //### ohne Lagerortgruppierung:
            InsertTransferShipmentLinesDetail(tempBETFNAdvancedInventoryInfo, NextEntryNo, Item, LocationFilterGlobal);
    end;

    local procedure InsertTransferShipmentLinesDetail(var tempBETFNAdvancedInventoryInfo: Record "BET FN Advanced Inventory Info" temporary; var NextEntryNo: Integer; Item: Record Item; LocationFilter: Text)
    var
        BETFNAdvancedInvtInfoTR: Query "BET FN Advanced Invt Info TR";
        xDocumentNo: Code[20];
        xDate: Date;
        TransferShipmentTxt: Label '%1 - Transfer Shipment', Comment = '%1';
    begin
        //### Funktion erstellt nur Detailzeilen (mit KW und Belegnummern); die Summenzeilen werden erst später eingefügt
        if CheckIfTransferShipmentQuantityExist(LocationFilter,
                                                TempBETFNAdvancedInventoryInfoGlobal."Item No.",
                                                TempBETFNAdvancedInventoryInfoGlobal.Colour,
                                                TempBETFNAdvancedInventoryInfoGlobal."Size Run") then begin
            BETFNAdvancedInvtInfoTR.SetFilter(From_Location_Filter, LocationFilter);
            BETFNAdvancedInvtInfoTR.SetRange(ItemNo_Filter, TempBETFNAdvancedInventoryInfoGlobal."Item No.");
            BETFNAdvancedInvtInfoTR.SetRange(Colour_Filter, TempBETFNAdvancedInventoryInfoGlobal.Colour);
            BETFNAdvancedInvtInfoTR.SetRange(Size_Run_Filter, TempBETFNAdvancedInventoryInfoGlobal."Size Run");
            BETFNAdvancedInvtInfoTR.SetFilter(Outstanding_Quantity_Filter, '>0');
            BETFNAdvancedInvtInfoTR.Open();
            xDocumentNo := '';
            xDate := 0D;
            while BETFNAdvancedInvtInfoTR.Read() do

                if (xDocumentNo <> BETFNAdvancedInvtInfoTR.Document_No)
                  or (xDate <> BETFNAdvancedInvtInfoTR.Shipment_Date) then begin
                    xDocumentNo := BETFNAdvancedInvtInfoTR.Document_No;
                    xDate := BETFNAdvancedInvtInfoTR.Shipment_Date;

                    //### Detailzeilen (Belege):
                    tempBETFNAdvancedInventoryInfo.Init();
                    tempBETFNAdvancedInventoryInfo := TempBETFNAdvancedInventoryInfoGlobal;
                    tempBETFNAdvancedInventoryInfo."Entry No." := NextEntryNo;
                    NextEntryNo += 1;
                    tempBETFNAdvancedInventoryInfo."Line Type" := tempBETFNAdvancedInventoryInfo."Line Type"::"Transfer Shipment Detail";
                    tempBETFNAdvancedInventoryInfo."Line Type 2" := tempBETFNAdvancedInventoryInfo."Line Type 2"::Detail;
                    tempBETFNAdvancedInventoryInfo.Indentation := GetIndentationDetailLines();
                    tempBETFNAdvancedInventoryInfo."Item No." := Item."No.";
                    tempBETFNAdvancedInventoryInfo."Vendor No." := Item."Vendor No.";
                    tempBETFNAdvancedInventoryInfo."Item No. 2" := Item."No. 2";
                    tempBETFNAdvancedInventoryInfo."Location Code" := BETFNAdvancedInvtInfoTR.Transfer_from_Code;
                    tempBETFNAdvancedInventoryInfo."Document No." := BETFNAdvancedInvtInfoTR.Document_No;
                    tempBETFNAdvancedInventoryInfo."Activity Date" := BETFNAdvancedInvtInfoTR.Shipment_Date;
                    tempBETFNAdvancedInventoryInfo.Text := SetTextIndentation(tempBETFNAdvancedInventoryInfo.Indentation)
                                                             + StrSubstNo(TransferShipmentTxt, BETFNAdvancedInvtInfoTR.Document_No);
                    InsertDateInformation(tempBETFNAdvancedInventoryInfo, BETFNAdvancedInvtInfoTR.Shipment_Date);
                    InsertQuantityInformation(tempBETFNAdvancedInventoryInfo);
                    tempBETFNAdvancedInventoryInfo.Insert();
                    BETFNAdvInvInfoLotNos.ShowLotNos2(tempBETFNAdvancedInventoryInfo, NextEntryNo, SizeFilterGlobal);
#pragma warning disable AL0432
#pragma warning disable AA0139
                    OnAfterInsertTransferShipmentLinesDetail(tempBETFNAdvancedInventoryInfo, TempBETFNAdvancedInventoryInfoGlobal, NextEntryNo, Item, LocationFilter, SizeFilterGlobal, BETFNAdvancedInvtInfoTR);
#pragma warning restore AA0139
#pragma warning restore AL0432
                    OnAfterInsertTransferShipmentLinesDetail2(tempBETFNAdvancedInventoryInfo, TempBETFNAdvancedInventoryInfoGlobal, NextEntryNo, Item, LocationFilter, SizeFilterGlobal, BETFNAdvancedInvtInfoTR);
                end;
        end;
    end;

    local procedure InsertTransferReceiptLines(var tempBETFNAdvancedInventoryInfo: Record "BET FN Advanced Inventory Info" temporary; var NextEntryNo: Integer; Item: Record Item; GroupLocations: Boolean): Boolean
    var
        Location: Record Location;
    begin
        //Umlagerungseingänge

        if GroupLocations then begin

            //### mit Lagerortgruppierung: je Lagerort einen separaten Block bilden
            Location.Reset();
            if LocationFilterGlobal <> '' then
                Location.SetFilter(Code, LocationFilterGlobal);

            if Location.FindSet() then
                repeat
                    InsertTransferReceiptLinesDetail(tempBETFNAdvancedInventoryInfo, NextEntryNo, Item, Location.Code);
                until Location.Next() = 0;
        end else
            //### ohne Lagerortgruppierung:
            InsertTransferReceiptLinesDetail(tempBETFNAdvancedInventoryInfo, NextEntryNo, Item, LocationFilterGlobal);
    end;

    local procedure InsertTransferReceiptLinesDetail(var tempBETFNAdvancedInventoryInfo: Record "BET FN Advanced Inventory Info" temporary; var NextEntryNo: Integer; Item: Record Item; LocationFilter: Text)
    var
        BETFNAdvancedInvtInfoTR: Query "BET FN Advanced Invt Info TR";
        xDocumentNo: Code[20];
        xDate: Date;
        TransferReceiptTxt: Label '%1 - Transfer Receipt', Comment = '%1';
    begin
        //### Funktion erstellt nur Detailzeilen (mit KW und Belegnummern);
        if CheckIfTransferReceiptQuantityExist(LocationFilter,
                                               TempBETFNAdvancedInventoryInfoGlobal."Item No.",
                                               TempBETFNAdvancedInventoryInfoGlobal.Colour,
                                               TempBETFNAdvancedInventoryInfoGlobal."Size Run") then begin
            BETFNAdvancedInvtInfoTR.SetFilter(To_Location_Filter, LocationFilter);
            BETFNAdvancedInvtInfoTR.SetRange(ItemNo_Filter, TempBETFNAdvancedInventoryInfoGlobal."Item No.");
            BETFNAdvancedInvtInfoTR.SetRange(Colour_Filter, TempBETFNAdvancedInventoryInfoGlobal.Colour);
            BETFNAdvancedInvtInfoTR.SetRange(Size_Run_Filter, TempBETFNAdvancedInventoryInfoGlobal."Size Run");
            BETFNAdvancedInvtInfoTR.SetFilter(Outstanding_Quantity_Filter, '>0');
            BETFNAdvancedInvtInfoTR.Open();
            xDocumentNo := '';
            xDate := 0D;
            while BETFNAdvancedInvtInfoTR.Read() do

                if (xDocumentNo <> BETFNAdvancedInvtInfoTR.Document_No)
                  or (xDate <> BETFNAdvancedInvtInfoTR.Shipment_Date) then begin

                    xDocumentNo := BETFNAdvancedInvtInfoTR.Document_No;
                    xDate := BETFNAdvancedInvtInfoTR.Shipment_Date;

                    //### Detailzeilen (Belege):
                    tempBETFNAdvancedInventoryInfo.Init();
                    tempBETFNAdvancedInventoryInfo := TempBETFNAdvancedInventoryInfoGlobal;
                    tempBETFNAdvancedInventoryInfo."Entry No." := NextEntryNo;
                    NextEntryNo += 1;
                    tempBETFNAdvancedInventoryInfo."Line Type" := tempBETFNAdvancedInventoryInfo."Line Type"::"Transfer Receipt Detail";
                    tempBETFNAdvancedInventoryInfo."Line Type 2" := tempBETFNAdvancedInventoryInfo."Line Type 2"::Detail;
                    tempBETFNAdvancedInventoryInfo.Indentation := GetIndentationDetailLines();
                    tempBETFNAdvancedInventoryInfo."Item No." := Item."No.";
                    tempBETFNAdvancedInventoryInfo."Vendor No." := Item."Vendor No.";
                    tempBETFNAdvancedInventoryInfo."Item No. 2" := Item."No. 2";
                    tempBETFNAdvancedInventoryInfo."Location Code" := BETFNAdvancedInvtInfoTR.Transfer_to_Code;
                    tempBETFNAdvancedInventoryInfo."Document No." := BETFNAdvancedInvtInfoTR.Document_No;
                    tempBETFNAdvancedInventoryInfo."Activity Date" := BETFNAdvancedInvtInfoTR.Shipment_Date;
                    tempBETFNAdvancedInventoryInfo.Text := SetTextIndentation(tempBETFNAdvancedInventoryInfo.Indentation)
                                                             + StrSubstNo(TransferReceiptTxt, BETFNAdvancedInvtInfoTR.Document_No);
                    InsertDateInformation(tempBETFNAdvancedInventoryInfo, BETFNAdvancedInvtInfoTR.Shipment_Date);
                    InsertQuantityInformation(tempBETFNAdvancedInventoryInfo);
                    tempBETFNAdvancedInventoryInfo.Insert();
                    BETFNAdvInvInfoLotNos.ShowLotNos2(tempBETFNAdvancedInventoryInfo, NextEntryNo, SizeFilterGlobal);
#pragma warning disable AL0432
#pragma warning disable AA0139
                    OnAfterInsertTransferReceiptLinesDetail(tempBETFNAdvancedInventoryInfo, TempBETFNAdvancedInventoryInfoGlobal, NextEntryNo, Item, LocationFilter, SizeFilterGlobal, BETFNAdvancedInvtInfoTR);
#pragma warning restore AA0139
#pragma warning restore AL0432
                    OnAfterInsertTransferReceiptLinesDetail2(tempBETFNAdvancedInventoryInfo, TempBETFNAdvancedInventoryInfoGlobal, NextEntryNo, Item, LocationFilter, SizeFilterGlobal, BETFNAdvancedInvtInfoTR);
                end;
        end;
    end;

    /// <summary>
    /// Insert Empty Line.
    /// </summary>
    /// <param name="tempBETFNAdvancedInventoryInfo">Temporary VAR Record "BET FN Advanced Inventory Info".</param>
    /// <param name="NextEntryNo">VAR Integer.</param>
    /// <param name="Indented_P">Boolean.</param>
    [Obsolete('#30027 procedure will be removed in future updates', '23.4.')]
    procedure InsertEmptyLine(var tempBETFNAdvancedInventoryInfo: Record "BET FN Advanced Inventory Info" temporary; var NextEntryNo: Integer; Indented_P: Boolean)
    // var
    // Hyphen1Txt: Label '----------';
    // Hyphen2Txt: Label '------------------------';
    begin
        exit;

        // tempBETFNAdvancedInventoryInfo.Init();
        // tempBETFNAdvancedInventoryInfo."Entry No." := NextEntryNo;
        // NextEntryNo += 1;
        // tempBETFNAdvancedInventoryInfo."Line Type" := tempBETFNAdvancedInventoryInfo."Line Type"::Separator;
        // tempBETFNAdvancedInventoryInfo."Item No." := SetTextIndentation(tempBETFNAdvancedInventoryInfo.Indentation) + Hyphen1Txt;
        // tempBETFNAdvancedInventoryInfo."Item Description" := SetTextIndentation(tempBETFNAdvancedInventoryInfo.Indentation) + Hyphen1Txt;
        // tempBETFNAdvancedInventoryInfo.Colour := SetTextIndentation(tempBETFNAdvancedInventoryInfo.Indentation) + Hyphen1Txt;
        // tempBETFNAdvancedInventoryInfo."Colour Text" := SetTextIndentation(tempBETFNAdvancedInventoryInfo.Indentation) + Hyphen1Txt;
        // tempBETFNAdvancedInventoryInfo."Size Run" := SetTextIndentation(tempBETFNAdvancedInventoryInfo.Indentation) + Hyphen1Txt;
        // tempBETFNAdvancedInventoryInfo."Item Layout" := SetTextIndentation(tempBETFNAdvancedInventoryInfo.Indentation) + Hyphen1Txt;

        // tempBETFNAdvancedInventoryInfo."Document No." := SetTextIndentation(tempBETFNAdvancedInventoryInfo.Indentation) + Hyphen1Txt;
        // tempBETFNAdvancedInventoryInfo."Location Code" := SetTextIndentation(tempBETFNAdvancedInventoryInfo.Indentation) + Hyphen1Txt;

        // if Indented_P then begin
        //     tempBETFNAdvancedInventoryInfo.Indentation := 1;
        // end;
        // tempBETFNAdvancedInventoryInfo.Text := SetTextIndentation(tempBETFNAdvancedInventoryInfo.Indentation) + Hyphen2Txt;
        // tempBETFNAdvancedInventoryInfo."Total Quantity" := Hyphen1Txt;
        // tempBETFNAdvancedInventoryInfo."Value 1" := Hyphen1Txt;
        // tempBETFNAdvancedInventoryInfo."Value 2" := Hyphen1Txt;
        // tempBETFNAdvancedInventoryInfo."Value 3" := Hyphen1Txt;
        // tempBETFNAdvancedInventoryInfo."Value 4" := Hyphen1Txt;
        // tempBETFNAdvancedInventoryInfo."Value 5" := Hyphen1Txt;
        // tempBETFNAdvancedInventoryInfo."Value 6" := Hyphen1Txt;
        // tempBETFNAdvancedInventoryInfo."Value 7" := Hyphen1Txt;
        // tempBETFNAdvancedInventoryInfo."Value 8" := Hyphen1Txt;
        // tempBETFNAdvancedInventoryInfo."Value 9" := Hyphen1Txt;
        // tempBETFNAdvancedInventoryInfo."Value 10" := Hyphen1Txt;
        // tempBETFNAdvancedInventoryInfo."Value 11" := Hyphen1Txt;
        // tempBETFNAdvancedInventoryInfo."Value 12" := Hyphen1Txt;
        // tempBETFNAdvancedInventoryInfo."Value 13" := Hyphen1Txt;
        // tempBETFNAdvancedInventoryInfo."Value 14" := Hyphen1Txt;
        // tempBETFNAdvancedInventoryInfo."Value 15" := Hyphen1Txt;
        // tempBETFNAdvancedInventoryInfo."Value 16" := Hyphen1Txt;
        // tempBETFNAdvancedInventoryInfo."Value 17" := Hyphen1Txt;
        // tempBETFNAdvancedInventoryInfo."Value 18" := Hyphen1Txt;
        // tempBETFNAdvancedInventoryInfo."Value 19" := Hyphen1Txt;
        // tempBETFNAdvancedInventoryInfo."Value 20" := Hyphen1Txt;

        // 
        // tempBETFNAdvancedInventoryInfo."Value 21" := Hyphen1Txt;
        // tempBETFNAdvancedInventoryInfo."Value 22" := Hyphen1Txt;
        // tempBETFNAdvancedInventoryInfo."Value 23" := Hyphen1Txt;
        // tempBETFNAdvancedInventoryInfo."Value 24" := Hyphen1Txt;
        // tempBETFNAdvancedInventoryInfo."Value 25" := Hyphen1Txt;
        // tempBETFNAdvancedInventoryInfo."Value 26" := Hyphen1Txt;
        // tempBETFNAdvancedInventoryInfo."Value 27" := Hyphen1Txt;
        // tempBETFNAdvancedInventoryInfo."Value 28" := Hyphen1Txt;
        // tempBETFNAdvancedInventoryInfo."Value 29" := Hyphen1Txt;
        // tempBETFNAdvancedInventoryInfo."Value 30" := Hyphen1Txt;
        // tempBETFNAdvancedInventoryInfo."Value 31" := Hyphen1Txt;
        // tempBETFNAdvancedInventoryInfo."Value 32" := Hyphen1Txt;
        // tempBETFNAdvancedInventoryInfo."Value 33" := Hyphen1Txt;
        // tempBETFNAdvancedInventoryInfo."Value 34" := Hyphen1Txt;
        // tempBETFNAdvancedInventoryInfo."Value 35" := Hyphen1Txt;
        // tempBETFNAdvancedInventoryInfo."Value 36" := Hyphen1Txt;
        // tempBETFNAdvancedInventoryInfo."Value 37" := Hyphen1Txt;
        // tempBETFNAdvancedInventoryInfo."Value 38" := Hyphen1Txt;
        // tempBETFNAdvancedInventoryInfo."Value 39" := Hyphen1Txt;
        // tempBETFNAdvancedInventoryInfo."Value 40" := Hyphen1Txt;
        // 

        // tempBETFNAdvancedInventoryInfo."Line Type 2" := tempBETFNAdvancedInventoryInfo."Line Type 2"::Separator;

        // tempBETFNAdvancedInventoryInfo.Insert();
    end;

    /// <summary>
    /// InsertVariants.
    /// </summary>
    /// <param name="tempBETFNAdvancedInventoryInfo">Temporary VAR Record "BET FN Advanced Inventory Info".</param>
    /// <param name="ItemVariant">VAR Record "Item Variant".</param>
    procedure InsertVariants(var tempBETFNAdvancedInventoryInfo: Record "BET FN Advanced Inventory Info" temporary; var ItemVariant: Record "Item Variant")
    var
        RecordRef: RecordRef;
        FieldRef: FieldRef;
        FieldCounter: Integer;
    begin
        ItemVariant.Reset();
        ItemVariant.SetCurrentKey("Item No.", "BET FN Colour", "BET FN Size Run", "BET FN Sequence Size");
        if ItemVariant.FindSet() then begin
            RecordRef.GetTable(tempBETFNAdvancedInventoryInfo);
            FieldCounter := 1;
            repeat
                FieldRef := RecordRef.Field((TempBETFNAdvancedInventoryInfoGlobal.FieldNo("Variant 1") - 1) + FieldCounter);
                //statt:FieldRef := RecordRef.Field(100 + FieldCounter);

                FieldRef.Value(ItemVariant.Code);
                FieldCounter := FieldCounter + 1;
            until (ItemVariant.Next() = 0) or (FieldCounter > 40);
            //statt:until (ItemVariantTT.Next() = 0) OR (FieldCounter = 20);//An dieser Stelle wäre =21 oder >20 richtig

            RecordRef.SetTable(tempBETFNAdvancedInventoryInfo);
        end;
    end;

    /// <summary>
    /// Insert Date Information.
    /// </summary>
    /// <param name="tempBETFNAdvancedInventoryInfo">Temporary VAR Record "BET FN Advanced Inventory Info".</param>
    /// <param name="Date">Date.</param>
    procedure InsertDateInformation(var tempBETFNAdvancedInventoryInfo: Record "BET FN Advanced Inventory Info" temporary; Date: Date)
    var
        NewDate: Date;
    begin
        if Date <> 0D then begin
            tempBETFNAdvancedInventoryInfo."From Date" := CalcDate('<-CW>', Date);
            tempBETFNAdvancedInventoryInfo."To Date" := CalcDate('<CW>', Date);
            tempBETFNAdvancedInventoryInfo."Calendar Week" := Date2DWY(Date, 2);
            tempBETFNAdvancedInventoryInfo."Calendar Year" := Date2DWY(Date, 3);

            //### KW-Gruppierung für Sortierung (alte Belege müssen in kommender KW angezeigt werden):
            if WorkDate() <= Date then begin
                //### Belegdatum liegt in Zukunft: normale Einsortierung in die KW:
                tempBETFNAdvancedInventoryInfo."Calendar Week Sorting" := tempBETFNAdvancedInventoryInfo."Calendar Week";
                tempBETFNAdvancedInventoryInfo."Calendar Year Sorting" := tempBETFNAdvancedInventoryInfo."Calendar Year";
            end else begin
                //### Belegdatum liegt in Vergangenheit: Einsortierung kommende KW (Basis: WORKDATE):
                NewDate := CalcDate('<+CW>', WorkDate());
                tempBETFNAdvancedInventoryInfo."Calendar Week Sorting" := Date2DWY(NewDate, 2);
                tempBETFNAdvancedInventoryInfo."Calendar Year Sorting" := Date2DWY(NewDate, 3);

                //### Summenzeilen für alte Belege : alles bis Ende der akt. KW:
                tempBETFNAdvancedInventoryInfo."From Date" := 0D;
                tempBETFNAdvancedInventoryInfo."To Date" := NewDate;
            end;
        end else begin
            tempBETFNAdvancedInventoryInfo."From Date" := Date;
            tempBETFNAdvancedInventoryInfo."To Date" := Date;
            tempBETFNAdvancedInventoryInfo."Calendar Week" := 0;
            tempBETFNAdvancedInventoryInfo."Calendar Year" := 0;
        end;
    end;

    /// <summary>
    /// Insert Quantity Information.
    /// </summary>
    /// <param name="tempBETFNAdvancedInventoryInfo">Temporary VAR Record "BET FN Advanced Inventory Info".</param>
    procedure InsertQuantityInformation(var tempBETFNAdvancedInventoryInfo: Record "BET FN Advanced Inventory Info" temporary)
    var
        RecordRef: RecordRef;
        FieldRef: FieldRef;
        Quantity: Decimal;
        TotalQuantity: Decimal;
        FieldCounter: Integer;
        TextVar: Text;
    begin
        RecordRef.GetTable(tempBETFNAdvancedInventoryInfo);
        FieldCounter := 1;
        repeat
            FieldRef := RecordRef.Field((tempBETFNAdvancedInventoryInfo.FieldNo("Variant 1") - 1) + FieldCounter);
            //statt:FieldRef := RecordRef.Field(100 + FieldCounter);

            if Format(FieldRef.Value()) <> '' then begin

                TextVar := Format(FieldRef.Value());

                case tempBETFNAdvancedInventoryInfo."Line Type" of
                    tempBETFNAdvancedInventoryInfo."Line Type"::Inventory:

                        CalculateInventory2(LocationFilterGlobal,
                                            tempBETFNAdvancedInventoryInfo."Item No.",
                                            Format(FieldRef.Value()),
                                            Quantity);
                    tempBETFNAdvancedInventoryInfo."Line Type"::Location:

                        CalculateInventory2(tempBETFNAdvancedInventoryInfo."Location Code",
                                            tempBETFNAdvancedInventoryInfo."Item No.",
                                            Format(FieldRef.Value()),
                                            Quantity);
                    tempBETFNAdvancedInventoryInfo."Line Type"::"Sales Order":

                        CalculateSalesQuantity(tempBETFNAdvancedInventoryInfo."Location Code",
                                                '',
                                                tempBETFNAdvancedInventoryInfo."Item No.",
                                                Format(FieldRef.Value()),
                                                tempBETFNAdvancedInventoryInfo."From Date",
                                                tempBETFNAdvancedInventoryInfo."To Date",
                                                Quantity);
                    tempBETFNAdvancedInventoryInfo."Line Type"::"Sales Order Detail":

                        CalculateSalesQuantity(tempBETFNAdvancedInventoryInfo."Location Code",
                                                tempBETFNAdvancedInventoryInfo."Document No.",
                                                tempBETFNAdvancedInventoryInfo."Item No.",
                                                Format(FieldRef.Value()),
                                                tempBETFNAdvancedInventoryInfo."From Date",
                                                tempBETFNAdvancedInventoryInfo."To Date",
                                                Quantity);
                    tempBETFNAdvancedInventoryInfo."Line Type"::"Purchase Order":

                        CalculatePurchaseQuantity(tempBETFNAdvancedInventoryInfo."Location Code",
                                                    '',
                                                    tempBETFNAdvancedInventoryInfo."Item No.",
                                                    Format(FieldRef.Value()),
                                                    tempBETFNAdvancedInventoryInfo."From Date",
                                                    tempBETFNAdvancedInventoryInfo."To Date",
                                                    Quantity);
                    tempBETFNAdvancedInventoryInfo."Line Type"::"Purchase Order Detail":

                        CalculatePurchaseQuantity(tempBETFNAdvancedInventoryInfo."Location Code",
                                                    tempBETFNAdvancedInventoryInfo."Document No.",
                                                    tempBETFNAdvancedInventoryInfo."Item No.",
                                                    Format(FieldRef.Value()),
                                                    tempBETFNAdvancedInventoryInfo."From Date",
                                                    tempBETFNAdvancedInventoryInfo."To Date",
                                                    Quantity);
                    tempBETFNAdvancedInventoryInfo."Line Type"::"Assembly Output":

                        CalculateAssemblyOutputQuantity(tempBETFNAdvancedInventoryInfo."Location Code",
                                                        '',
                                                        tempBETFNAdvancedInventoryInfo."Item No.",
                                                        Format(FieldRef.Value()),
                                                        tempBETFNAdvancedInventoryInfo."From Date",
                                                        tempBETFNAdvancedInventoryInfo."To Date",
                                                        Quantity);
                    tempBETFNAdvancedInventoryInfo."Line Type"::"Assembly Output Detail":

                        CalculateAssemblyOutputQuantity(tempBETFNAdvancedInventoryInfo."Location Code",
                                                        tempBETFNAdvancedInventoryInfo."Document No.",
                                                        tempBETFNAdvancedInventoryInfo."Item No.",
                                                        Format(FieldRef.Value()),
                                                        tempBETFNAdvancedInventoryInfo."From Date",
                                                        tempBETFNAdvancedInventoryInfo."To Date",
                                                        Quantity);
                    tempBETFNAdvancedInventoryInfo."Line Type"::"Transfer Shipment":

                        CalculateTransferShipmentQuantity(tempBETFNAdvancedInventoryInfo."Location Code",
                                                            '',
                                                            tempBETFNAdvancedInventoryInfo."Item No.",
                                                            Format(FieldRef.Value()),
                                                            tempBETFNAdvancedInventoryInfo."From Date",
                                                            tempBETFNAdvancedInventoryInfo."To Date",
                                                            Quantity);
                    tempBETFNAdvancedInventoryInfo."Line Type"::"Transfer Shipment Detail":

                        CalculateTransferShipmentQuantity(tempBETFNAdvancedInventoryInfo."Location Code",
                                                            tempBETFNAdvancedInventoryInfo."Document No.",
                                                            tempBETFNAdvancedInventoryInfo."Item No.",
                                                            Format(FieldRef.Value()),
                                                            tempBETFNAdvancedInventoryInfo."From Date",
                                                            tempBETFNAdvancedInventoryInfo."To Date",
                                                            Quantity);
                    tempBETFNAdvancedInventoryInfo."Line Type"::"Transfer Receipt":

                        CalculateTransferReceiptQuantity(tempBETFNAdvancedInventoryInfo."Location Code",
                                                            '',
                                                            tempBETFNAdvancedInventoryInfo."Item No.",
                                                            Format(FieldRef.Value()),
                                                            tempBETFNAdvancedInventoryInfo."From Date",
                                                            tempBETFNAdvancedInventoryInfo."To Date",
                                                            Quantity);
                    tempBETFNAdvancedInventoryInfo."Line Type"::"Transfer Receipt Detail":

                        CalculateTransferReceiptQuantity(tempBETFNAdvancedInventoryInfo."Location Code",
                                                            tempBETFNAdvancedInventoryInfo."Document No.",
                                                            tempBETFNAdvancedInventoryInfo."Item No.",
                                                            Format(FieldRef.Value()),
                                                            tempBETFNAdvancedInventoryInfo."From Date",
                                                            tempBETFNAdvancedInventoryInfo."To Date",
                                                            Quantity);
                    tempBETFNAdvancedInventoryInfo."Line Type"::"Assembly Cons.":

                        CalculateAssemblyConsumptionQuantity(tempBETFNAdvancedInventoryInfo."Location Code",
                                                                        '',
                                                                        tempBETFNAdvancedInventoryInfo."Item No.",
                                                                        Format(FieldRef.Value()),
                                                                        tempBETFNAdvancedInventoryInfo."From Date",
                                                                        tempBETFNAdvancedInventoryInfo."To Date",
                                                                        Quantity);
                    tempBETFNAdvancedInventoryInfo."Line Type"::"Assembly Cons. Detail":

                        CalculateAssemblyConsumptionQuantity(tempBETFNAdvancedInventoryInfo."Location Code",
                                                                        tempBETFNAdvancedInventoryInfo."Document No.",
                                                                        tempBETFNAdvancedInventoryInfo."Item No.",
                                                                        Format(FieldRef.Value()),
                                                                        tempBETFNAdvancedInventoryInfo."From Date",
                                                                        tempBETFNAdvancedInventoryInfo."To Date",
                                                                        Quantity);
                    tempBETFNAdvancedInventoryInfo."Line Type"::"Advice Order":

                        CalculateAdviceQuantity(tempBETFNAdvancedInventoryInfo."Location Code",
                                                '',
                                                tempBETFNAdvancedInventoryInfo."Item No.",
                                                Format(FieldRef.Value()),
                                                tempBETFNAdvancedInventoryInfo."From Date",
                                                tempBETFNAdvancedInventoryInfo."To Date",
                                                Quantity);
                    tempBETFNAdvancedInventoryInfo."Line Type"::"Advice Order Detail":

                        CalculateAdviceQuantity(tempBETFNAdvancedInventoryInfo."Location Code",
                                                tempBETFNAdvancedInventoryInfo."Document No.",
                                                tempBETFNAdvancedInventoryInfo."Item No.",
                                                Format(FieldRef.Value()),
                                                tempBETFNAdvancedInventoryInfo."From Date",
                                                tempBETFNAdvancedInventoryInfo."To Date",
                                                Quantity);
                    tempBETFNAdvancedInventoryInfo."Line Type"::"Production Output":

                        CalculateProductionOutputQuantity(tempBETFNAdvancedInventoryInfo."Location Code",
                                                            '',
                                                            tempBETFNAdvancedInventoryInfo."Item No.",
                                                            Format(FieldRef.Value()),
                                                            tempBETFNAdvancedInventoryInfo."From Date",
                                                            tempBETFNAdvancedInventoryInfo."To Date",
                                                            Quantity);
                    tempBETFNAdvancedInventoryInfo."Line Type"::"Production Output Detail":

                        CalculateProductionOutputQuantity(tempBETFNAdvancedInventoryInfo."Location Code",
                                                            tempBETFNAdvancedInventoryInfo."Document No.",
                                                            tempBETFNAdvancedInventoryInfo."Item No.",
                                                            Format(FieldRef.Value()),
                                                            tempBETFNAdvancedInventoryInfo."From Date",
                                                            tempBETFNAdvancedInventoryInfo."To Date",
                                                            Quantity);
                    tempBETFNAdvancedInventoryInfo."Line Type"::"Production Consumption":

                        CalculateProductionConsumptionQuantity(tempBETFNAdvancedInventoryInfo."Location Code",
                                                                '',
                                                                tempBETFNAdvancedInventoryInfo."Item No.",
                                                                Format(FieldRef.Value()),
                                                                tempBETFNAdvancedInventoryInfo."From Date",
                                                                tempBETFNAdvancedInventoryInfo."To Date",
                                                                Quantity);
                    tempBETFNAdvancedInventoryInfo."Line Type"::"Production Consumption Detail":

                        CalculateProductionConsumptionQuantity(tempBETFNAdvancedInventoryInfo."Location Code",
                                                                tempBETFNAdvancedInventoryInfo."Document No.",
                                                                tempBETFNAdvancedInventoryInfo."Item No.",
                                                                Format(FieldRef.Value()),
                                                                tempBETFNAdvancedInventoryInfo."From Date",
                                                                tempBETFNAdvancedInventoryInfo."To Date",
                                                                Quantity);
                end;

                //bei abgehenden Mengen '-' davorsetzen
                case tempBETFNAdvancedInventoryInfo."Line Type" of
                    tempBETFNAdvancedInventoryInfo."Line Type"::"Sales Order",
                    tempBETFNAdvancedInventoryInfo."Line Type"::"Sales Order Detail",
                    tempBETFNAdvancedInventoryInfo."Line Type"::"Transfer Shipment",
                    tempBETFNAdvancedInventoryInfo."Line Type"::"Transfer Shipment Detail",
                    tempBETFNAdvancedInventoryInfo."Line Type"::"Assembly Cons.",
                    tempBETFNAdvancedInventoryInfo."Line Type"::"Assembly Cons. Detail",
                    tempBETFNAdvancedInventoryInfo."Line Type"::"Production Consumption",
                    tempBETFNAdvancedInventoryInfo."Line Type"::"Production Consumption Detail":

                        Quantity := -Quantity;
                end;

                FieldRef := RecordRef.Field(200 + FieldCounter);
                if Quantity <> 0 then
                    FieldRef.Value(Quantity)
                else
                    FieldRef.Value('');

                TotalQuantity := TotalQuantity + Quantity;
            end;

            FieldCounter := FieldCounter + 1;
        until FieldCounter > 40;
        //statt:until FieldCounter = 20; //Hier wäre >20 order = 20 richtig

        RecordRef.SetTable(tempBETFNAdvancedInventoryInfo);

        if TotalQuantity <> 0 then
            tempBETFNAdvancedInventoryInfo."Total Quantity" := Format(TotalQuantity)
        else
            tempBETFNAdvancedInventoryInfo."Total Quantity" := '';
    end;

    local procedure InsertTotalLine(var tempBETFNAdvancedInventoryInfo: Record "BET FN Advanced Inventory Info" temporary; var NextEntryNo: Integer; LocationCode_P: Code[10]; var AdvancedInventoryInformationDetail_PTT: Record "BET FN Advanced Inventory Info" temporary)
    var
        AssemblyConsumptionCWTxt: Label 'Assembly comsumption CW %1 %2', Comment = '%1, %2';
        AssemblyOutputCWTxt: Label 'Assembly Output CW %1 %2', Comment = '%1, %2';
        AvisKWTxt: Label 'Avis KW %1 %2', Comment = '%1, %2';
        ProdConsumptionKWTxt: Label 'Prod. Verbrauch KW %1 %2', Comment = '%1, %2';
        ProdGainKWTxt: Label 'Prod. Zugang KW %1 %2', Comment = '%1, %2';
        PurchaseOrdersCWTxt: Label 'Purchase Orders CW %1 %2', Comment = '%1, %2';
        SalesOrdersCWTxt: Label 'Sales Orders CW %1 %2', Comment = '%1, %2';
        TransferReceiptCWTxt: Label 'Transfer Receipt CW %1 %2', Comment = '%1, %2';
        TransferShipmentCWTxt: Label 'Transfer Shipment CW %1 %2', Comment = '%1, %2';
        Text_L: Text;
    begin
        //### Funktion erstellt nur Kopfzeile (mit KW und Zeilenart) zu bereits vorhandenen Detailzeilen

        tempBETFNAdvancedInventoryInfo.Init();
        tempBETFNAdvancedInventoryInfo := TempBETFNAdvancedInventoryInfoGlobal;

        //### anhand der übergebenen Detailzeile die entsprechende Zeilenart der Summenzeile auswählen:
        case AdvancedInventoryInformationDetail_PTT."Line Type" of
            AdvancedInventoryInformationDetail_PTT."Line Type"::"Sales Order Detail":
                tempBETFNAdvancedInventoryInfo."Line Type" := AdvancedInventoryInformationDetail_PTT."Line Type"::"Sales Order";
            AdvancedInventoryInformationDetail_PTT."Line Type"::"Purchase Order Detail":
                tempBETFNAdvancedInventoryInfo."Line Type" := AdvancedInventoryInformationDetail_PTT."Line Type"::"Purchase Order";
            AdvancedInventoryInformationDetail_PTT."Line Type"::"Assembly Output Detail":
                tempBETFNAdvancedInventoryInfo."Line Type" := AdvancedInventoryInformationDetail_PTT."Line Type"::"Assembly Output";
            AdvancedInventoryInformationDetail_PTT."Line Type"::"Transfer Shipment Detail":
                tempBETFNAdvancedInventoryInfo."Line Type" := AdvancedInventoryInformationDetail_PTT."Line Type"::"Transfer Shipment";
            AdvancedInventoryInformationDetail_PTT."Line Type"::"Transfer Receipt Detail":
                tempBETFNAdvancedInventoryInfo."Line Type" := AdvancedInventoryInformationDetail_PTT."Line Type"::"Transfer Receipt";
            AdvancedInventoryInformationDetail_PTT."Line Type"::"Assembly Cons. Detail":
                tempBETFNAdvancedInventoryInfo."Line Type" := AdvancedInventoryInformationDetail_PTT."Line Type"::"Assembly Cons.";
            AdvancedInventoryInformationDetail_PTT."Line Type"::"Advice Order Detail":
                tempBETFNAdvancedInventoryInfo."Line Type" := AdvancedInventoryInformationDetail_PTT."Line Type"::"Advice Order";
            AdvancedInventoryInformationDetail_PTT."Line Type"::"Production Output Detail":
                tempBETFNAdvancedInventoryInfo."Line Type" := AdvancedInventoryInformationDetail_PTT."Line Type"::"Production Output";
            AdvancedInventoryInformationDetail_PTT."Line Type"::"Production Consumption Detail":
                tempBETFNAdvancedInventoryInfo."Line Type" := AdvancedInventoryInformationDetail_PTT."Line Type"::"Production Consumption";

            else
                exit;   //### Abbruch wenn andere Zeile (Separator, Bestand, etc.)
        end;

        tempBETFNAdvancedInventoryInfo."Entry No." := NextEntryNo;
        NextEntryNo += 1;

        tempBETFNAdvancedInventoryInfo.Indentation := GetIndentationTotalLines();
        tempBETFNAdvancedInventoryInfo."Item No." := AdvancedInventoryInformationDetail_PTT."Item No.";
        tempBETFNAdvancedInventoryInfo."Vendor No." := AdvancedInventoryInformationDetail_PTT."Vendor No.";
        tempBETFNAdvancedInventoryInfo."Item No. 2" := AdvancedInventoryInformationDetail_PTT."Item No. 2";
        tempBETFNAdvancedInventoryInfo."Location Code" := LocationCode_P;       //### leer oder Lagerort (bei Lagerortgruppierung)
        tempBETFNAdvancedInventoryInfo."Size Run" := AdvancedInventoryInformationDetail_PTT."Size Run";
        tempBETFNAdvancedInventoryInfo.Colour := AdvancedInventoryInformationDetail_PTT.Colour;
        tempBETFNAdvancedInventoryInfo."Variant 1" := AdvancedInventoryInformationDetail_PTT."Variant 1";
        tempBETFNAdvancedInventoryInfo."Variant 2" := AdvancedInventoryInformationDetail_PTT."Variant 2";
        tempBETFNAdvancedInventoryInfo."Variant 3" := AdvancedInventoryInformationDetail_PTT."Variant 3";
        tempBETFNAdvancedInventoryInfo."Variant 4" := AdvancedInventoryInformationDetail_PTT."Variant 4";
        tempBETFNAdvancedInventoryInfo."Variant 5" := AdvancedInventoryInformationDetail_PTT."Variant 5";
        tempBETFNAdvancedInventoryInfo."Variant 6" := AdvancedInventoryInformationDetail_PTT."Variant 6";
        tempBETFNAdvancedInventoryInfo."Variant 7" := AdvancedInventoryInformationDetail_PTT."Variant 7";
        tempBETFNAdvancedInventoryInfo."Variant 8" := AdvancedInventoryInformationDetail_PTT."Variant 8";
        tempBETFNAdvancedInventoryInfo."Variant 9" := AdvancedInventoryInformationDetail_PTT."Variant 9";
        tempBETFNAdvancedInventoryInfo."Variant 10" := AdvancedInventoryInformationDetail_PTT."Variant 10";
        tempBETFNAdvancedInventoryInfo."Variant 11" := AdvancedInventoryInformationDetail_PTT."Variant 11";
        tempBETFNAdvancedInventoryInfo."Variant 12" := AdvancedInventoryInformationDetail_PTT."Variant 12";
        tempBETFNAdvancedInventoryInfo."Variant 13" := AdvancedInventoryInformationDetail_PTT."Variant 13";
        tempBETFNAdvancedInventoryInfo."Variant 14" := AdvancedInventoryInformationDetail_PTT."Variant 14";
        tempBETFNAdvancedInventoryInfo."Variant 15" := AdvancedInventoryInformationDetail_PTT."Variant 15";
        tempBETFNAdvancedInventoryInfo."Variant 16" := AdvancedInventoryInformationDetail_PTT."Variant 16";
        tempBETFNAdvancedInventoryInfo."Variant 17" := AdvancedInventoryInformationDetail_PTT."Variant 17";
        tempBETFNAdvancedInventoryInfo."Variant 18" := AdvancedInventoryInformationDetail_PTT."Variant 18";
        tempBETFNAdvancedInventoryInfo."Variant 19" := AdvancedInventoryInformationDetail_PTT."Variant 19";
        tempBETFNAdvancedInventoryInfo."Variant 20" := AdvancedInventoryInformationDetail_PTT."Variant 20";
        tempBETFNAdvancedInventoryInfo."Variant 21" := AdvancedInventoryInformationDetail_PTT."Variant 21";
        tempBETFNAdvancedInventoryInfo."Variant 22" := AdvancedInventoryInformationDetail_PTT."Variant 22";
        tempBETFNAdvancedInventoryInfo."Variant 23" := AdvancedInventoryInformationDetail_PTT."Variant 23";
        tempBETFNAdvancedInventoryInfo."Variant 24" := AdvancedInventoryInformationDetail_PTT."Variant 24";
        tempBETFNAdvancedInventoryInfo."Variant 25" := AdvancedInventoryInformationDetail_PTT."Variant 25";
        tempBETFNAdvancedInventoryInfo."Variant 26" := AdvancedInventoryInformationDetail_PTT."Variant 26";
        tempBETFNAdvancedInventoryInfo."Variant 27" := AdvancedInventoryInformationDetail_PTT."Variant 27";
        tempBETFNAdvancedInventoryInfo."Variant 28" := AdvancedInventoryInformationDetail_PTT."Variant 28";
        tempBETFNAdvancedInventoryInfo."Variant 29" := AdvancedInventoryInformationDetail_PTT."Variant 29";
        tempBETFNAdvancedInventoryInfo."Variant 30" := AdvancedInventoryInformationDetail_PTT."Variant 30";
        tempBETFNAdvancedInventoryInfo."Variant 31" := AdvancedInventoryInformationDetail_PTT."Variant 31";
        tempBETFNAdvancedInventoryInfo."Variant 32" := AdvancedInventoryInformationDetail_PTT."Variant 32";
        tempBETFNAdvancedInventoryInfo."Variant 33" := AdvancedInventoryInformationDetail_PTT."Variant 33";
        tempBETFNAdvancedInventoryInfo."Variant 34" := AdvancedInventoryInformationDetail_PTT."Variant 34";
        tempBETFNAdvancedInventoryInfo."Variant 35" := AdvancedInventoryInformationDetail_PTT."Variant 35";
        tempBETFNAdvancedInventoryInfo."Variant 36" := AdvancedInventoryInformationDetail_PTT."Variant 36";
        tempBETFNAdvancedInventoryInfo."Variant 37" := AdvancedInventoryInformationDetail_PTT."Variant 37";
        tempBETFNAdvancedInventoryInfo."Variant 38" := AdvancedInventoryInformationDetail_PTT."Variant 38";
        tempBETFNAdvancedInventoryInfo."Variant 39" := AdvancedInventoryInformationDetail_PTT."Variant 39";
        tempBETFNAdvancedInventoryInfo."Variant 40" := AdvancedInventoryInformationDetail_PTT."Variant 40";

        InsertDateInformation(tempBETFNAdvancedInventoryInfo, AdvancedInventoryInformationDetail_PTT."Activity Date");

        //### dyn. Beschreibung:
        case tempBETFNAdvancedInventoryInfo."Line Type" of
            tempBETFNAdvancedInventoryInfo."Line Type"::"Transfer Shipment":
                Text_L := StrSubstNo(TransferShipmentCWTxt, tempBETFNAdvancedInventoryInfo."Calendar Week Sorting", tempBETFNAdvancedInventoryInfo."Calendar Year Sorting");
            tempBETFNAdvancedInventoryInfo."Line Type"::"Transfer Receipt":
                Text_L := StrSubstNo(TransferReceiptCWTxt, tempBETFNAdvancedInventoryInfo."Calendar Week Sorting", tempBETFNAdvancedInventoryInfo."Calendar Year Sorting");
            tempBETFNAdvancedInventoryInfo."Line Type"::"Assembly Output":
                Text_L := StrSubstNo(AssemblyOutputCWTxt, tempBETFNAdvancedInventoryInfo."Calendar Week Sorting", tempBETFNAdvancedInventoryInfo."Calendar Year Sorting");
            tempBETFNAdvancedInventoryInfo."Line Type"::"Assembly Cons.":
                Text_L := StrSubstNo(AssemblyConsumptionCWTxt, tempBETFNAdvancedInventoryInfo."Calendar Week Sorting", tempBETFNAdvancedInventoryInfo."Calendar Year Sorting");
            tempBETFNAdvancedInventoryInfo."Line Type"::"Purchase Order":
                Text_L := StrSubstNo(PurchaseOrdersCWTxt, tempBETFNAdvancedInventoryInfo."Calendar Week Sorting", tempBETFNAdvancedInventoryInfo."Calendar Year Sorting");
            tempBETFNAdvancedInventoryInfo."Line Type"::"Sales Order":
                Text_L := StrSubstNo(SalesOrdersCWTxt, tempBETFNAdvancedInventoryInfo."Calendar Week Sorting", tempBETFNAdvancedInventoryInfo."Calendar Year Sorting");
            tempBETFNAdvancedInventoryInfo."Line Type"::"Advice Order":
                Text_L := StrSubstNo(AvisKWTxt, tempBETFNAdvancedInventoryInfo."Calendar Week Sorting", tempBETFNAdvancedInventoryInfo."Calendar Year Sorting");
            tempBETFNAdvancedInventoryInfo."Line Type"::"Production Output":
                Text_L := StrSubstNo(ProdGainKWTxt, tempBETFNAdvancedInventoryInfo."Calendar Week Sorting", tempBETFNAdvancedInventoryInfo."Calendar Year Sorting");
            tempBETFNAdvancedInventoryInfo."Line Type"::"Production Consumption":
                Text_L := StrSubstNo(ProdConsumptionKWTxt, tempBETFNAdvancedInventoryInfo."Calendar Week Sorting", tempBETFNAdvancedInventoryInfo."Calendar Year Sorting");

        end;

        //### KW und Jahr aus Sortierfeldern übernehmen (wichtig für alte Belege --> kommen in Folgewoche der aktuellen KW):
        tempBETFNAdvancedInventoryInfo."Calendar Week" := tempBETFNAdvancedInventoryInfo."Calendar Week Sorting";
        tempBETFNAdvancedInventoryInfo."Calendar Year" := tempBETFNAdvancedInventoryInfo."Calendar Year Sorting";

        tempBETFNAdvancedInventoryInfo.Text := SetTextIndentation(tempBETFNAdvancedInventoryInfo.Indentation) + Text_L;

        InsertQuantityInformation(tempBETFNAdvancedInventoryInfo);
        tempBETFNAdvancedInventoryInfo."Line Type 2" := tempBETFNAdvancedInventoryInfo."Line Type 2"::Total;
        tempBETFNAdvancedInventoryInfo.Insert();
    end;

    local procedure CalculateAssemblyConsumptionQuantity(Location: Code[10]; DocumentNo: Code[20]; ItemNo: Code[20]; Variant: Code[10]; StartDate: Date; EndDate: Date; var Quantity: Decimal)
    var
        BETFNAdvancedInvtInfoAC: Query "BET FN Advanced Invt Info AC";
    begin
        //Mengen Montageverbrauch
        Clear(Quantity);
        Clear(BETFNAdvancedInvtInfoAC);

        if Location <> '' then
            BETFNAdvancedInvtInfoAC.SetRange(Location_Code_Filter, Location);

        if DocumentNo <> '' then
            BETFNAdvancedInvtInfoAC.SetRange(Document_No_Filter, DocumentNo);

        if ItemNo <> '' then
            BETFNAdvancedInvtInfoAC.SetRange(No_Filter, ItemNo);

        if Variant <> '' then
            BETFNAdvancedInvtInfoAC.SetRange(Variant_Code_Filter, Variant);

        if EndDate <> 0D then
            BETFNAdvancedInvtInfoAC.SetRange(Due_Date, StartDate, EndDate)
        else
            if StartDate <> 0D then
                BETFNAdvancedInvtInfoAC.SetFilter(Due_Date, '>=%1', StartDate);

        BETFNAdvancedInvtInfoAC.SetFilter(Remaining_Quantity_Filter, '>0');

        BETFNAdvancedInvtInfoAC.Open();
        while BETFNAdvancedInvtInfoAC.Read() do
            Quantity += BETFNAdvancedInvtInfoAC.Remaining_Quantity;
        BETFNAdvancedInvtInfoAC.Close();
    end;

    local procedure CalculateAssemblyOutputQuantity(Location: Code[10]; DocumentNo: Code[20]; ItemNo: Code[20]; Variant: Code[10]; StartDate: Date; EndDate: Date; var Quantity: Decimal)
    var
        BETFNAdvancedInvtInfoAO: Query "BET FN Advanced Invt Info AO";
    begin
        Clear(Quantity);
        Clear(BETFNAdvancedInvtInfoAO);

        if Location <> '' then
            BETFNAdvancedInvtInfoAO.SetFilter(Location_Code_Filter, Location);

        if DocumentNo <> '' then
            BETFNAdvancedInvtInfoAO.SetRange(Document_No_Filter, DocumentNo);

        if ItemNo <> '' then
            BETFNAdvancedInvtInfoAO.SetRange(ItemNo_Filter, ItemNo);

        if Variant <> '' then
            BETFNAdvancedInvtInfoAO.SetRange(Variant_Code_Filter, Variant);

        if EndDate <> 0D then
            BETFNAdvancedInvtInfoAO.SetRange(Due_Date, StartDate, EndDate)
        else
            if StartDate <> 0D then
                BETFNAdvancedInvtInfoAO.SetFilter(Due_Date, '>=%1', StartDate);
        BETFNAdvancedInvtInfoAO.SetFilter(Remaining_Quantity_Filter, '>0');

        BETFNAdvancedInvtInfoAO.Open();
        while BETFNAdvancedInvtInfoAO.Read() do
            Quantity += BETFNAdvancedInvtInfoAO.Remaining_Quantity;
        BETFNAdvancedInvtInfoAO.Close();
    end;

    local procedure CalculateTransferShipmentQuantity(Location: Code[10]; DocumentNo: Code[20]; ItemNo: Code[20]; Variant: Code[10]; StartDate: Date; EndDate: Date; var Quantity: Decimal)
    var
        BETFNAdvancedInvtInfoTR: Query "BET FN Advanced Invt Info TR";
    begin
        Clear(Quantity);
        Clear(BETFNAdvancedInvtInfoTR);

        if Location <> '' then
            BETFNAdvancedInvtInfoTR.SetRange(From_Location_Filter, Location);

        if DocumentNo <> '' then
            BETFNAdvancedInvtInfoTR.SetRange(Document_No_Filter, DocumentNo);

        if ItemNo <> '' then
            BETFNAdvancedInvtInfoTR.SetRange(ItemNo_Filter, ItemNo);

        if Variant <> '' then
            BETFNAdvancedInvtInfoTR.SetRange(Variant_Code_Filter, Variant);

        if EndDate <> 0D then
            BETFNAdvancedInvtInfoTR.SetRange(Shipment_Date, StartDate, EndDate)
        else
            if StartDate <> 0D then
                BETFNAdvancedInvtInfoTR.SetFilter(Shipment_Date, '>=%1', StartDate);
        BETFNAdvancedInvtInfoTR.SetFilter(Outstanding_Quantity_Filter, '>0');

        BETFNAdvancedInvtInfoTR.Open();
        while BETFNAdvancedInvtInfoTR.Read() do
            Quantity += BETFNAdvancedInvtInfoTR.Outstanding_Quantity;
        BETFNAdvancedInvtInfoTR.Close();
    end;

    local procedure CalculateTransferReceiptQuantity(Location: Code[10]; DocumentNo: Code[20]; ItemNo: Code[20]; Variant: Code[10]; StartDate: Date; EndDate: Date; var Quantity: Decimal)
    var
        BETFNAdvancedInvtInfoTR: Query "BET FN Advanced Invt Info TR";
    begin
        Clear(Quantity);
        Clear(BETFNAdvancedInvtInfoTR);

        if Location <> '' then
            BETFNAdvancedInvtInfoTR.SetRange(To_Location_Filter, Location);

        if DocumentNo <> '' then
            BETFNAdvancedInvtInfoTR.SetRange(Document_No_Filter, DocumentNo);

        if ItemNo <> '' then
            BETFNAdvancedInvtInfoTR.SetRange(ItemNo_Filter, ItemNo);

        if Variant <> '' then
            BETFNAdvancedInvtInfoTR.SetRange(Variant_Code_Filter, Variant);

        if EndDate <> 0D then
            BETFNAdvancedInvtInfoTR.SetRange(Shipment_Date, StartDate, EndDate)
        else
            if StartDate <> 0D then
                BETFNAdvancedInvtInfoTR.SetFilter(Shipment_Date, '>=%1', StartDate);

        BETFNAdvancedInvtInfoTR.Open();
        while BETFNAdvancedInvtInfoTR.Read() do
            Quantity += (BETFNAdvancedInvtInfoTR.Outstanding_Quantity + BETFNAdvancedInvtInfoTR.Qty_in_Transit);

        BETFNAdvancedInvtInfoTR.Close();
    end;

    /// <summary>
    /// Open Document.
    /// </summary>
    /// <param name="tempBETFNAdvancedInventoryInfo">Temporary VAR Record "BET FN Advanced Inventory Info".</param>
    procedure OpenDocument(var tempBETFNAdvancedInventoryInfo: Record "BET FN Advanced Inventory Info" temporary)
    var
        AssemblyHeader: Record "Assembly Header";
        BETFNAdviceHeader: Record "BET FN Advice Header";
        ProductionOrder: Record "Production Order";
        PurchaseHeader: Record "Purchase Header";
        SalesHeader: Record "Sales Header";
        TransferHeader: Record "Transfer Header";
        PageManagement: Codeunit "Page Management";
    begin
        if tempBETFNAdvancedInventoryInfo."Document No." = '' then
            exit;

        case tempBETFNAdvancedInventoryInfo."Line Type" of
            //### Montagezugang,
            tempBETFNAdvancedInventoryInfo."Line Type"::"Assembly Output Detail",
            tempBETFNAdvancedInventoryInfo."Line Type"::"Assembly Cons. Detail":
                // tempBETFNAdvancedInventoryInfo."Line Type"::"16":
                begin
                    AssemblyHeader.Reset();
                    AssemblyHeader.Get(AssemblyHeader."Document Type"::Order, tempBETFNAdvancedInventoryInfo."Document No.");
                    AssemblyHeader.SetRecFilter();
                    PageManagement.PageRun(AssemblyHeader);
                end;

            //### VK-Auftrag:
            tempBETFNAdvancedInventoryInfo."Line Type"::"Sales Order Detail":
                begin
                    SalesHeader.Reset();
                    SalesHeader.Get(SalesHeader."Document Type"::Order, tempBETFNAdvancedInventoryInfo."Document No.");
                    SalesHeader.SetRecFilter();
                    PageManagement.PageRun(SalesHeader);
                end;

            //### EK-Bestellung:
            tempBETFNAdvancedInventoryInfo."Line Type"::"Purchase Order Detail":
                begin
                    PurchaseHeader.Reset();
                    PurchaseHeader.Get(PurchaseHeader."Document Type"::Order, tempBETFNAdvancedInventoryInfo."Document No.");
                    PurchaseHeader.SetRecFilter();
                    PageManagement.PageRun(PurchaseHeader);
                end;

            //### Montageverbrauch:
            // tempBETFNAdvancedInventoryInfo."Line Type"::"Assembly Cons. Detail":
            // begin
            //         //      AssemblyHeader.Reset();
            //         //      AssemblyHeader.Get(AssemblyHeader."Document Type"::Order, tempBETFNAdvancedInventoryInfo."Document No.");
            //         //      AssemblyHeader.SetRecFilter();
            //         //      Page.Run(Page::"Assembly Order", AssemblyHeader);
            //     end;

            //### Umlagerung (Eingang + Ausgang):
            tempBETFNAdvancedInventoryInfo."Line Type"::"Transfer Shipment Detail",
            tempBETFNAdvancedInventoryInfo."Line Type"::"Transfer Receipt Detail":
                begin
                    TransferHeader.Reset();
                    TransferHeader.Get(tempBETFNAdvancedInventoryInfo."Document No.");
                    TransferHeader.SetRecFilter();
                    PageManagement.PageRun(TransferHeader);
                end;

            //### Produktion:
            tempBETFNAdvancedInventoryInfo."Line Type"::"Production Consumption",
            tempBETFNAdvancedInventoryInfo."Line Type"::"Production Consumption Detail",
            tempBETFNAdvancedInventoryInfo."Line Type"::"Production Output",
            tempBETFNAdvancedInventoryInfo."Line Type"::"Production Output Detail":
                begin
                    ProductionOrder.Reset();
                    ProductionOrder.SetRange("No.", tempBETFNAdvancedInventoryInfo."Document No.");
                    ProductionOrder.FindFirst();
#pragma warning disable LC0027
                    Page.Run(Page::"Firm Planned Prod. Order", ProductionOrder);
#pragma warning restore LC0027
                end;

            //### Avise
            tempBETFNAdvancedInventoryInfo."Line Type"::"Advice Order Detail":
                begin
                    BETFNAdviceHeader.Reset();
                    BETFNAdviceHeader.Get(tempBETFNAdvancedInventoryInfo."Document No.");
                    BETFNAdviceHeader.SetRecFilter();
                    PageManagement.PageRun(BETFNAdviceHeader);
                end;
        end;
    end;

    /// <summary>
    /// Call From Order Proposal Line.
    /// </summary>
    /// <param name="BETFNOrderProposalLine">Record "BET FN Order Proposal Line".</param>
    procedure CallFromOrderProposalLine(BETFNOrderProposalLine: Record "BET FN Order Proposal Line")
    var
        AdvancedInventoryInformation_LP: Page "BET FN Advanced Invt Info";
    begin
        Clear(AdvancedInventoryInformation_LP);
        AdvancedInventoryInformation_LP.SetItemFilter(BETFNOrderProposalLine."Item No.");
        AdvancedInventoryInformation_LP.SetColourFilter(BETFNOrderProposalLine.Colour);
        AdvancedInventoryInformation_LP.Run();
    end;

    local procedure ResortTempTable(var tempBETFNAdvancedInventoryInfoParam: Record "BET FN Advanced Inventory Info" temporary; GroupLocations: Boolean)
    var
        tempBETFNAdvancedInventoryInfo: Record "BET FN Advanced Inventory Info" temporary;
        tempBETFNAdvancedInventoryInfoLastLine: Record "BET FN Advanced Inventory Info" temporary;
        tempBETFNAdvancedInventoryInfoTheoretical: Record "BET FN Advanced Inventory Info" temporary;
        Location: Record Location;
        NewEntryNo: Integer;
    begin
        tempBETFNAdvancedInventoryInfo.Reset();
        tempBETFNAdvancedInventoryInfo.DeleteAll();

        //### temp. Arbeitstabelle erstellen:
        tempBETFNAdvancedInventoryInfoParam.Reset();
        if tempBETFNAdvancedInventoryInfoParam.FindSet() then
            repeat
                tempBETFNAdvancedInventoryInfo.Init();
                tempBETFNAdvancedInventoryInfo.TransferFields(tempBETFNAdvancedInventoryInfoParam);

                //fehlerhafte Lagerorte rausschmeißen:
                if Location.Get(tempBETFNAdvancedInventoryInfoParam."Location Code") or
                  (tempBETFNAdvancedInventoryInfoParam."Line Type 2" in
                    [tempBETFNAdvancedInventoryInfoParam."Line Type 2"::Inventory, tempBETFNAdvancedInventoryInfoParam."Line Type 2"::Location])
                then
                    tempBETFNAdvancedInventoryInfo.Insert();

            until tempBETFNAdvancedInventoryInfoParam.Next() = 0;

        //### Zieltabelle leeren:
        tempBETFNAdvancedInventoryInfoParam.Reset();
        tempBETFNAdvancedInventoryInfoParam.DeleteAll();


        //### Zieltabelle wieder füllen mit neuer Sortierung/Gruppierung/etc. :
        tempBETFNAdvancedInventoryInfo.Reset();

        NewEntryNo := 0;


        //### getrennte Verarbeitung für Ansicht mit und ohne Lagerortgruppierung:
        if GroupLocations then begin

            //################################
            //### mit Lagerortgruppierung: ###
            //################################
            tempBETFNAdvancedInventoryInfo.SetCurrentKey("Item No.", Colour, "Size Run", "Location Code", "Calendar Year Sorting", "Calendar Week Sorting", "Line Type", "Calendar Year", "Calendar Week");

            if tempBETFNAdvancedInventoryInfo.FindSet() then begin
                repeat
                    NewEntryNo += 1;

                    //### th. Bestand:
                    //### wenn KW-Wechsel :
                    //### - wenn letzte Zeile eine Detailzeile war, dann theor. Bestand einfügen
                    //### - sonst: theor. Bestand zurücksetzen
                    if (tempBETFNAdvancedInventoryInfo."Calendar Week Sorting" <> tempBETFNAdvancedInventoryInfoLastLine."Calendar Week Sorting") or
                        (tempBETFNAdvancedInventoryInfo."Calendar Year Sorting" <> tempBETFNAdvancedInventoryInfoLastLine."Calendar Year Sorting") or
                        (tempBETFNAdvancedInventoryInfo."Line Type" = tempBETFNAdvancedInventoryInfo."Line Type"::Inventory)
                    then
                        if (tempBETFNAdvancedInventoryInfoLastLine."Line Type 2" = tempBETFNAdvancedInventoryInfoLastLine."Line Type 2"::Detail) then
                            InsertTheoreticalInventoryLine(tempBETFNAdvancedInventoryInfoParam, tempBETFNAdvancedInventoryInfoTheoretical, tempBETFNAdvancedInventoryInfoLastLine, NewEntryNo);

                    //### theoret. Bestand bei Artikel-/Farb-/GG-Wechsel zurücksetzen (bei Lagerortgruppierung auf bei Lagerortwechsel):
                    if (tempBETFNAdvancedInventoryInfo."Item No." <> tempBETFNAdvancedInventoryInfoLastLine."Item No.") or
                        (tempBETFNAdvancedInventoryInfo.Colour <> tempBETFNAdvancedInventoryInfoLastLine.Colour) or
                        (tempBETFNAdvancedInventoryInfo."Size Run" <> tempBETFNAdvancedInventoryInfoLastLine."Size Run")
                    then
                        InitTheoreticalInventoryLine(tempBETFNAdvancedInventoryInfoTheoretical, tempBETFNAdvancedInventoryInfo);

                    //### bei Lagerortwechsel :
                    if (tempBETFNAdvancedInventoryInfoLastLine."Location Code" <> tempBETFNAdvancedInventoryInfo."Location Code") then

                        //### Zeile für theor. Bestand initialisieren:
                        InitTheoreticalInventoryLine(tempBETFNAdvancedInventoryInfoTheoretical, tempBETFNAdvancedInventoryInfo);

                    //### Leerzeile nach Bestandszeilen:
                    // if (TempLastLine_LTT."Location Code" <> '') then
                    //     InsertEmptyLine(tempBETFNAdvancedInventoryInfo, NewEntryNo_L, true);


                    //### Summenzeilen einfügen:
                    if (tempBETFNAdvancedInventoryInfo."Line Type" <> tempBETFNAdvancedInventoryInfoLastLine."Line Type") or
                        (tempBETFNAdvancedInventoryInfo."Calendar Week Sorting" <> tempBETFNAdvancedInventoryInfoLastLine."Calendar Week Sorting") or
                        (tempBETFNAdvancedInventoryInfo."Calendar Year Sorting" <> tempBETFNAdvancedInventoryInfoLastLine."Calendar Year Sorting")
                    then
                        InsertTotalLine(tempBETFNAdvancedInventoryInfoParam,
                                        NewEntryNo,
                                        tempBETFNAdvancedInventoryInfo."Location Code",
                                        tempBETFNAdvancedInventoryInfo);

                    tempBETFNAdvancedInventoryInfoParam.Init();
                    tempBETFNAdvancedInventoryInfoParam.TransferFields(tempBETFNAdvancedInventoryInfo);
                    tempBETFNAdvancedInventoryInfoParam."Entry No." := NewEntryNo;
                    tempBETFNAdvancedInventoryInfoParam.Insert();

                    //### theoretischen Bestand hochrechnen:
                    if tempBETFNAdvancedInventoryInfo."Line Type 2" in [tempBETFNAdvancedInventoryInfo."Line Type 2"::Location, tempBETFNAdvancedInventoryInfo."Line Type 2"::Detail] then
                        UpdateTheorecitalInventory(tempBETFNAdvancedInventoryInfoTheoretical, tempBETFNAdvancedInventoryInfo);

                    //### letzte Zeile merken für Leerzeilen etc.:
                    tempBETFNAdvancedInventoryInfoLastLine := tempBETFNAdvancedInventoryInfo;
                until tempBETFNAdvancedInventoryInfo.Next() = 0;

                //### nochmal theor. Bestand:
                NewEntryNo += 1;
                InsertTheoreticalInventoryLine(tempBETFNAdvancedInventoryInfoParam, tempBETFNAdvancedInventoryInfoTheoretical, tempBETFNAdvancedInventoryInfoLastLine, NewEntryNo);
            end;


        end else begin

            //#################################
            //### ohne Lagerortgruppierung: ###
            //#################################

            tempBETFNAdvancedInventoryInfo.SetCurrentKey("Item No.", Colour, "Size Run", "Calendar Year Sorting", "Calendar Week Sorting", "Line Type", "Calendar Year", "Calendar Week");

            if tempBETFNAdvancedInventoryInfo.FindSet() then
                repeat
                    NewEntryNo += 1;

                    //### th. Bestand:
                    //### wenn KW-Wechsel :
                    //### - wenn letzte Zeile eine Detailzeile war, dann theor. Bestand einfügen
                    //### - sonst: theor. Bestand zurücksetzen
                    if (tempBETFNAdvancedInventoryInfo."Calendar Week Sorting" <> tempBETFNAdvancedInventoryInfoLastLine."Calendar Week Sorting") or
                        (tempBETFNAdvancedInventoryInfo."Calendar Year Sorting" <> tempBETFNAdvancedInventoryInfoLastLine."Calendar Year Sorting") or
                        (tempBETFNAdvancedInventoryInfo."Line Type" = tempBETFNAdvancedInventoryInfo."Line Type"::Inventory)
                    then
                        if (tempBETFNAdvancedInventoryInfoLastLine."Line Type 2" = tempBETFNAdvancedInventoryInfoLastLine."Line Type 2"::Detail) then
                            InsertTheoreticalInventoryLine(tempBETFNAdvancedInventoryInfoParam, tempBETFNAdvancedInventoryInfoTheoretical, tempBETFNAdvancedInventoryInfoLastLine, NewEntryNo);

                    //### theoret. Bestand bei Artikel-/Farb-/GG-Wechsel zurücksetzen (bei Lagerortgruppierung auf bei Lagerortwechsel):
                    if (tempBETFNAdvancedInventoryInfo."Item No." <> tempBETFNAdvancedInventoryInfoLastLine."Item No.") or
                        (tempBETFNAdvancedInventoryInfo.Colour <> tempBETFNAdvancedInventoryInfoLastLine.Colour) or
                        (tempBETFNAdvancedInventoryInfo."Size Run" <> tempBETFNAdvancedInventoryInfoLastLine."Size Run")
                    then
                        InitTheoreticalInventoryLine(tempBETFNAdvancedInventoryInfoTheoretical, tempBETFNAdvancedInventoryInfo);

                    //### Leerzeile vor Bestandszeilen:
                    // if (TempAdvancedInvInfo_LTT."Line Type" = TempAdvancedInvInfo_LTT."Line Type"::Inventory) then
                    //     InsertEmptyLine(tempBETFNAdvancedInventoryInfo, NewEntryNo_L, true);

                    //### Summenzeilen einfügen:
                    if (tempBETFNAdvancedInventoryInfo."Line Type" <> tempBETFNAdvancedInventoryInfoLastLine."Line Type") or
                        (tempBETFNAdvancedInventoryInfo."Calendar Week Sorting" <> tempBETFNAdvancedInventoryInfoLastLine."Calendar Week Sorting") or
                        (tempBETFNAdvancedInventoryInfo."Calendar Year Sorting" <> tempBETFNAdvancedInventoryInfoLastLine."Calendar Year Sorting")
                    then
                        InsertTotalLine(tempBETFNAdvancedInventoryInfoParam,
                                        NewEntryNo,
                                        '',
                                        tempBETFNAdvancedInventoryInfo);

                    tempBETFNAdvancedInventoryInfoParam.Init();
                    tempBETFNAdvancedInventoryInfoParam.TransferFields(tempBETFNAdvancedInventoryInfo);
                    tempBETFNAdvancedInventoryInfoParam."Entry No." := NewEntryNo;
                    tempBETFNAdvancedInventoryInfoParam.Insert();

                    //### theoretischen Bestand hochrechnen:
                    if tempBETFNAdvancedInventoryInfo."Line Type 2" in [tempBETFNAdvancedInventoryInfo."Line Type 2"::Location, tempBETFNAdvancedInventoryInfo."Line Type 2"::Detail] then
                        UpdateTheorecitalInventory(tempBETFNAdvancedInventoryInfoTheoretical, tempBETFNAdvancedInventoryInfo);

                    //### letzte Zeile merken für Leerzeilen etc.:
                    tempBETFNAdvancedInventoryInfoLastLine := tempBETFNAdvancedInventoryInfo;
                until tempBETFNAdvancedInventoryInfo.Next() = 0;

            //### nochmal theor. Bestand:
            NewEntryNo += 1;
            InsertTheoreticalInventoryLine(tempBETFNAdvancedInventoryInfoParam, tempBETFNAdvancedInventoryInfoTheoretical, tempBETFNAdvancedInventoryInfoLastLine, NewEntryNo);
        end;
    end;

    local procedure GetIndentationDetailLines(): Integer
    begin
        exit(3);
    end;

    local procedure GetIndentationTotalLines(): Integer
    begin
        exit(2);
    end;

    local procedure InitTheoreticalInventoryLine(var tempBETFNAdvancedInventoryInfoR: Record "BET FN Advanced Inventory Info" temporary; var tempBETFNAdvancedInventoryInfo: Record "BET FN Advanced Inventory Info" temporary)
    begin
        //### Zeile für theoretischen Bestand initialisieren:
        tempBETFNAdvancedInventoryInfoR.Init();
        tempBETFNAdvancedInventoryInfoR."Item No." := tempBETFNAdvancedInventoryInfo."Item No.";
        tempBETFNAdvancedInventoryInfoR."Vendor No." := tempBETFNAdvancedInventoryInfo."Vendor No.";
        tempBETFNAdvancedInventoryInfoR."Item No. 2" := tempBETFNAdvancedInventoryInfo."Item No. 2";
        tempBETFNAdvancedInventoryInfoR."Item Description" := tempBETFNAdvancedInventoryInfo."Item Description";
        tempBETFNAdvancedInventoryInfoR.Colour := tempBETFNAdvancedInventoryInfo.Colour;
        tempBETFNAdvancedInventoryInfoR."Colour Text" := tempBETFNAdvancedInventoryInfo."Colour Text";
        tempBETFNAdvancedInventoryInfoR."Size Run" := tempBETFNAdvancedInventoryInfo."Size Run";
        tempBETFNAdvancedInventoryInfoR."Location Code" := tempBETFNAdvancedInventoryInfo."Location Code";
    end;


    local procedure UpdateTheorecitalInventory(var tempBETFNAdvancedInventoryInfoR: Record "BET FN Advanced Inventory Info" temporary; var tempBETFNAdvancedInventoryInfo: Record "BET FN Advanced Inventory Info" temporary)
    var
        DestRecordRef: RecordRef;
        SrcRecordRef: RecordRef;
        DestFieldRef: FieldRef;
        SrcFieldRef: FieldRef;
        DestQty: Decimal;
        SrcQty: Decimal;
        TotalQuantity: Decimal;
        FieldCounter: Integer;
    begin
        if tempBETFNAdvancedInventoryInfo."Lot Line" or tempBETFNAdvancedInventoryInfo."Lot Group" then
            exit;
        //### Berechnung des theoretischen Bestandes:
        SrcRecordRef.GetTable(tempBETFNAdvancedInventoryInfo);
        DestRecordRef.GetTable(tempBETFNAdvancedInventoryInfoR);
        FieldCounter := 1;
        TotalQuantity := 0;
        repeat
            SrcFieldRef := SrcRecordRef.Field(200 + FieldCounter);
            DestFieldRef := DestRecordRef.Field(200 + FieldCounter);

            if not Evaluate(SrcQty, Format(SrcFieldRef.Value())) then
                SrcQty := 0;
            if not Evaluate(DestQty, Format(DestFieldRef.Value())) then
                DestQty := 0;

            //### Wert addieren/subtrahieren:
            if SrcQty <> 0 then
                case tempBETFNAdvancedInventoryInfo."Line Type" of

                    //### Zugänge:
                    tempBETFNAdvancedInventoryInfo."Line Type"::Location,
                    tempBETFNAdvancedInventoryInfo."Line Type"::"Purchase Order Detail",
                    tempBETFNAdvancedInventoryInfo."Line Type"::"Assembly Output Detail",
                    tempBETFNAdvancedInventoryInfo."Line Type"::"Transfer Receipt Detail",
                    tempBETFNAdvancedInventoryInfo."Line Type"::"Production Output Detail",
                    tempBETFNAdvancedInventoryInfo."Line Type"::"Advice Order Detail":

                        DestQty := DestQty + SrcQty;
                    //### Abgänge:
                    tempBETFNAdvancedInventoryInfo."Line Type"::"Sales Order Detail",
                    tempBETFNAdvancedInventoryInfo."Line Type"::"Transfer Shipment Detail",
                    tempBETFNAdvancedInventoryInfo."Line Type"::"Assembly Cons. Detail",
                    tempBETFNAdvancedInventoryInfo."Line Type"::"Production Consumption Detail":

                        //Abgänge sind jetzt negativ hinterlegt, daher jetzt addieren
                        DestQty := DestQty + SrcQty;
                    else
                        exit;
                end;

            //### Menge zurückschreiben:
            DestFieldRef := DestRecordRef.Field(200 + FieldCounter);
            if DestQty <> 0 then
                DestFieldRef.Value(DestQty)
            else
                DestFieldRef.Value('');

            TotalQuantity := TotalQuantity + DestQty;

            FieldCounter += 1;
        until FieldCounter = 40;
        DestRecordRef.SetTable(tempBETFNAdvancedInventoryInfoR);

        //### Summe:
        if TotalQuantity <> 0 then
            tempBETFNAdvancedInventoryInfoR."Total Quantity" := Format(TotalQuantity)
        else
            tempBETFNAdvancedInventoryInfoR."Total Quantity" := '';
    end;

    local procedure InsertTheoreticalInventoryLine(var tempBETFNAdvancedInventoryInfo: Record "BET FN Advanced Inventory Info" temporary; var tempBETFNAdvancedInventoryInfoP: Record "BET FN Advanced Inventory Info" temporary; var tempBETFNAdvancedInventoryInfoLastLine: Record "BET FN Advanced Inventory Info" temporary; var NextEntryNo: Integer)
    var
        TheoreticalInventoryTxt: Label 'Theoretical Inventory';
    begin
        //### Zeile mit theoretischem Bestand einfügen:

        tempBETFNAdvancedInventoryInfo.Init();
        tempBETFNAdvancedInventoryInfo := tempBETFNAdvancedInventoryInfoP;     //### Summen aus kumulierter Zeile übernehmen
        tempBETFNAdvancedInventoryInfo."Entry No." := NextEntryNo;
        NextEntryNo += 1;

        tempBETFNAdvancedInventoryInfo."Line Type" := tempBETFNAdvancedInventoryInfo."Line Type"::TheoreticalInv;
        tempBETFNAdvancedInventoryInfo."Line Type 2" := tempBETFNAdvancedInventoryInfo."Line Type 2"::TheoreticalInv;
        tempBETFNAdvancedInventoryInfo.Indentation := GetIndentationTotalLines();
        tempBETFNAdvancedInventoryInfo.Text := SetTextIndentation(tempBETFNAdvancedInventoryInfo.Indentation) + TheoreticalInventoryTxt;

        tempBETFNAdvancedInventoryInfo."Calendar Week" := tempBETFNAdvancedInventoryInfoLastLine."Calendar Week Sorting";
        tempBETFNAdvancedInventoryInfo."Calendar Year" := tempBETFNAdvancedInventoryInfoLastLine."Calendar Year Sorting";
        tempBETFNAdvancedInventoryInfo."Calendar Week Sorting" := tempBETFNAdvancedInventoryInfoLastLine."Calendar Week Sorting";
        tempBETFNAdvancedInventoryInfo."Calendar Year Sorting" := tempBETFNAdvancedInventoryInfoLastLine."Calendar Year Sorting";
        tempBETFNAdvancedInventoryInfo."Item No." := tempBETFNAdvancedInventoryInfoLastLine."Item No.";
        tempBETFNAdvancedInventoryInfo.Colour := tempBETFNAdvancedInventoryInfoLastLine.Colour;
        tempBETFNAdvancedInventoryInfo."Variant 1" := tempBETFNAdvancedInventoryInfoLastLine."Variant 1";
        tempBETFNAdvancedInventoryInfo."Variant 2" := tempBETFNAdvancedInventoryInfoLastLine."Variant 2";
        tempBETFNAdvancedInventoryInfo."Variant 3" := tempBETFNAdvancedInventoryInfoLastLine."Variant 3";
        tempBETFNAdvancedInventoryInfo."Variant 4" := tempBETFNAdvancedInventoryInfoLastLine."Variant 4";
        tempBETFNAdvancedInventoryInfo."Variant 5" := tempBETFNAdvancedInventoryInfoLastLine."Variant 5";
        tempBETFNAdvancedInventoryInfo."Variant 6" := tempBETFNAdvancedInventoryInfoLastLine."Variant 6";
        tempBETFNAdvancedInventoryInfo."Variant 7" := tempBETFNAdvancedInventoryInfoLastLine."Variant 7";
        tempBETFNAdvancedInventoryInfo."Variant 8" := tempBETFNAdvancedInventoryInfoLastLine."Variant 8";
        tempBETFNAdvancedInventoryInfo."Variant 9" := tempBETFNAdvancedInventoryInfoLastLine."Variant 9";
        tempBETFNAdvancedInventoryInfo."Variant 10" := tempBETFNAdvancedInventoryInfoLastLine."Variant 10";
        tempBETFNAdvancedInventoryInfo."Variant 11" := tempBETFNAdvancedInventoryInfoLastLine."Variant 11";
        tempBETFNAdvancedInventoryInfo."Variant 12" := tempBETFNAdvancedInventoryInfoLastLine."Variant 12";
        tempBETFNAdvancedInventoryInfo."Variant 13" := tempBETFNAdvancedInventoryInfoLastLine."Variant 13";
        tempBETFNAdvancedInventoryInfo."Variant 14" := tempBETFNAdvancedInventoryInfoLastLine."Variant 14";
        tempBETFNAdvancedInventoryInfo."Variant 15" := tempBETFNAdvancedInventoryInfoLastLine."Variant 15";
        tempBETFNAdvancedInventoryInfo."Variant 16" := tempBETFNAdvancedInventoryInfoLastLine."Variant 16";
        tempBETFNAdvancedInventoryInfo."Variant 17" := tempBETFNAdvancedInventoryInfoLastLine."Variant 17";
        tempBETFNAdvancedInventoryInfo."Variant 18" := tempBETFNAdvancedInventoryInfoLastLine."Variant 18";
        tempBETFNAdvancedInventoryInfo."Variant 19" := tempBETFNAdvancedInventoryInfoLastLine."Variant 19";
        tempBETFNAdvancedInventoryInfo."Variant 20" := tempBETFNAdvancedInventoryInfoLastLine."Variant 20";
        tempBETFNAdvancedInventoryInfo."Variant 21" := tempBETFNAdvancedInventoryInfoLastLine."Variant 21";
        tempBETFNAdvancedInventoryInfo."Variant 22" := tempBETFNAdvancedInventoryInfoLastLine."Variant 22";
        tempBETFNAdvancedInventoryInfo."Variant 23" := tempBETFNAdvancedInventoryInfoLastLine."Variant 23";
        tempBETFNAdvancedInventoryInfo."Variant 24" := tempBETFNAdvancedInventoryInfoLastLine."Variant 24";
        tempBETFNAdvancedInventoryInfo."Variant 25" := tempBETFNAdvancedInventoryInfoLastLine."Variant 25";
        tempBETFNAdvancedInventoryInfo."Variant 26" := tempBETFNAdvancedInventoryInfoLastLine."Variant 26";
        tempBETFNAdvancedInventoryInfo."Variant 27" := tempBETFNAdvancedInventoryInfoLastLine."Variant 27";
        tempBETFNAdvancedInventoryInfo."Variant 28" := tempBETFNAdvancedInventoryInfoLastLine."Variant 28";
        tempBETFNAdvancedInventoryInfo."Variant 29" := tempBETFNAdvancedInventoryInfoLastLine."Variant 29";
        tempBETFNAdvancedInventoryInfo."Variant 30" := tempBETFNAdvancedInventoryInfoLastLine."Variant 30";
        tempBETFNAdvancedInventoryInfo."Variant 31" := tempBETFNAdvancedInventoryInfoLastLine."Variant 31";
        tempBETFNAdvancedInventoryInfo."Variant 32" := tempBETFNAdvancedInventoryInfoLastLine."Variant 32";
        tempBETFNAdvancedInventoryInfo."Variant 33" := tempBETFNAdvancedInventoryInfoLastLine."Variant 33";
        tempBETFNAdvancedInventoryInfo."Variant 34" := tempBETFNAdvancedInventoryInfoLastLine."Variant 34";
        tempBETFNAdvancedInventoryInfo."Variant 35" := tempBETFNAdvancedInventoryInfoLastLine."Variant 35";
        tempBETFNAdvancedInventoryInfo."Variant 36" := tempBETFNAdvancedInventoryInfoLastLine."Variant 36";
        tempBETFNAdvancedInventoryInfo."Variant 37" := tempBETFNAdvancedInventoryInfoLastLine."Variant 37";
        tempBETFNAdvancedInventoryInfo."Variant 38" := tempBETFNAdvancedInventoryInfoLastLine."Variant 38";
        tempBETFNAdvancedInventoryInfo."Variant 39" := tempBETFNAdvancedInventoryInfoLastLine."Variant 39";
        tempBETFNAdvancedInventoryInfo."Variant 40" := tempBETFNAdvancedInventoryInfoLastLine."Variant 40";

        tempBETFNAdvancedInventoryInfo.Insert();
    end;

    local procedure ConvertToDate2Friday(var tempBETFNAdvancedInventoryInfo: Record "BET FN Advanced Inventory Info" temporary)
    var
        DayNumber_L: Integer;
    begin

        tempBETFNAdvancedInventoryInfo.Reset();
        tempBETFNAdvancedInventoryInfo.SetFilter("To Date", '<>%1', 0D);
        if tempBETFNAdvancedInventoryInfo.FindSet() then
            repeat
                DayNumber_L := Date2DWY(tempBETFNAdvancedInventoryInfo."To Date", 1);
                case DayNumber_L of
                    6:
                        begin
                            tempBETFNAdvancedInventoryInfo."To Date" := CalcDate('<-1D>', tempBETFNAdvancedInventoryInfo."To Date");
                            tempBETFNAdvancedInventoryInfo.Modify();
                        end;
                    7:
                        begin
                            tempBETFNAdvancedInventoryInfo."To Date" := CalcDate('<-2D>', tempBETFNAdvancedInventoryInfo."To Date");
                            tempBETFNAdvancedInventoryInfo.Modify();
                        end;
                end;
            until tempBETFNAdvancedInventoryInfo.Next() = 0;
    end;

    [IntegrationEvent(false, false)]
    local procedure OnBeforeCheckGlobalFiltersEmpty(var BETFNAdvancedInventoryInfo: Record "BET FN Advanced Inventory Info"; var Result: Boolean)
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnAfterItemFilter(var BETFNAdvancedInventoryInfo: Record "BET FN Advanced Inventory Info"; var Item: Record Item)
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnAfterCreateAdvancedInventoryMatrix(var TempBETFNAdvancedInventoryInfo2: Record "BET FN Advanced Inventory Info" temporary; var tempBETFNAdvancedInventoryInfo: Record "BET FN Advanced Inventory Info" temporary)
    begin
    end;

    [IntegrationEvent(false, false)]
    [Obsolete('#32289 Pending removal - Parameter length 1024/100->Inf. ', '24.2')]
    local procedure OnAfterInsertLocationInventoryLinesPerLocation(var tempBETFNAdvancedInventoryInfo: Record "BET FN Advanced Inventory Info" temporary; TempBETFNAdvancedInventoryInfo2: Record "BET FN Advanced Inventory Info" temporary; var NextEntryNo: Integer; var tempItemVariant: Record "Item Variant" temporary; Item: Record Item; SizeFilter: Text[1024])
    begin
    end;

    [IntegrationEvent(false, false)]
    [Obsolete('#32289 Pending removal - Parameter length 1024/100->Inf. ', '24.2')]
    local procedure OnAfterInsertSalesOrderLinesDetail(var tempBETFNAdvancedInventoryInfo: Record "BET FN Advanced Inventory Info" temporary; TempBETFNAdvancedInventoryInfo2: Record "BET FN Advanced Inventory Info" temporary; var NextEntryNo: Integer; Item: Record Item; LocationFilter: Text[100]; SizeFilter: Text[1024]; BETFNAdvancedInvtInfoSO: Query "BET FN Advanced Invt Info SO")
    begin
    end;

    [IntegrationEvent(false, false)]
    [Obsolete('#32289 Pending removal - Parameter length 1024/100->Inf. ', '24.2')]
    local procedure OnAfterInsertPurchaseOrderLinesDetail(var tempBETFNAdvancedInventoryInfo: Record "BET FN Advanced Inventory Info" temporary; TempBETFNAdvancedInventoryInfo2: Record "BET FN Advanced Inventory Info" temporary; var NextEntryNo: Integer; Item: Record Item; LocationFilter: Text[100]; SizeFilter: Text[1024]; BETFNAdvancedInvtInfoPO: Query "BET FN Advanced Invt Info PO")
    begin
    end;

    [IntegrationEvent(false, false)]
    [Obsolete('#32289 Pending removal - Parameter length 1024/100->Inf. ', '24.2')]
    local procedure OnAfterInsertInsertAdviceLinesDetail(var tempBETFNAdvancedInventoryInfo: Record "BET FN Advanced Inventory Info" temporary; TempBETFNAdvancedInventoryInfo2: Record "BET FN Advanced Inventory Info" temporary; var NextEntryNo: Integer; Item: Record Item; LocationFilter: Text[100]; SizeFilter: Text[1024]; BETFNAdvancedInvtInfoAD: Query "BET FN Advanced Invt Info AD")
    begin
    end;

    [IntegrationEvent(false, false)]
    [Obsolete('#32289 Pending removal - Parameter length 1024/100->Inf. ', '24.2')]
    local procedure OnAfterInsertProductionOutputDetail(var tempBETFNAdvancedInventoryInfo: Record "BET FN Advanced Inventory Info" temporary; TempBETFNAdvancedInventoryInfo2: Record "BET FN Advanced Inventory Info" temporary; var NextEntryNo: Integer; Item: Record Item; LocationFilter: Text[100]; SizeFilter: Text[1024]; BETFNAdvancedInvtInfoPRO: Query "BET FN Advanced Invt Info PRO")
    begin
    end;

    [IntegrationEvent(false, false)]
    [Obsolete('#32289 Pending removal - Parameter length 1024/100->Inf. ', '24.2')]
    local procedure OnAfterInsertProductionConsumptionDetail(var tempBETFNAdvancedInventoryInfo: Record "BET FN Advanced Inventory Info" temporary; TempBETFNAdvancedInventoryInfo2: Record "BET FN Advanced Inventory Info" temporary; var NextEntryNo: Integer; Item: Record Item; LocationFilter: Text[100]; SizeFilter: Text[1024]; BETFNAdvancedInvtInfoPRL: Query "BET FN Advanced Invt Info PRL")
    begin
    end;

    [IntegrationEvent(false, false)]
    [Obsolete('#32289 Pending removal - Parameter length 1024/100->Inf. ', '24.2')]
    local procedure OnAfterInsertAssemblyConsumptionLinesDetail(var tempBETFNAdvancedInventoryInfo: Record "BET FN Advanced Inventory Info" temporary; TempBETFNAdvancedInventoryInfo2: Record "BET FN Advanced Inventory Info" temporary; var NextEntryNo: Integer; Item: Record Item; LocationFilter: Text[100]; SizeFilter: Text[1024]; BETFNAdvancedInvtInfoAC: Query "BET FN Advanced Invt Info AC")
    begin
    end;

    [IntegrationEvent(false, false)]
    [Obsolete('#32289 Pending removal - Parameter length 1024/100->Inf. ', '24.2')]
    local procedure OnAfterInsertAssemblyOutputLinesDetail(var tempBETFNAdvancedInventoryInfo: Record "BET FN Advanced Inventory Info" temporary; TempBETFNAdvancedInventoryInfo2: Record "BET FN Advanced Inventory Info" temporary; var NextEntryNo: Integer; Item: Record Item; LocationFilter: Text[100]; SizeFilter: Text[1024]; BETFNAdvancedInvtInfoAO: Query "BET FN Advanced Invt Info AO")
    begin
    end;

    [IntegrationEvent(false, false)]
    [Obsolete('#32289 Pending removal - Parameter length 1024/100->Inf. ', '24.2')]
    local procedure OnAfterInsertTransferReceiptLinesDetail(var tempBETFNAdvancedInventoryInfo: Record "BET FN Advanced Inventory Info" temporary; TempBETFNAdvancedInventoryInfo2: Record "BET FN Advanced Inventory Info" temporary; var NextEntryNo: Integer; Item: Record Item; LocationFilter: Text[100]; SizeFilter: Text[1024]; BETFNAdvancedInvtInfoTR: Query "BET FN Advanced Invt Info TR")
    begin
    end;

    [IntegrationEvent(false, false)]
    [Obsolete('#32289 Pending removal - Parameter length 1024/100->Inf. ', '24.2')]
    local procedure OnAfterInsertTransferShipmentLinesDetail(var tempBETFNAdvancedInventoryInfo: Record "BET FN Advanced Inventory Info" temporary; TempBETFNAdvancedInventoryInfo2: Record "BET FN Advanced Inventory Info" temporary; var NextEntryNo: Integer; Item: Record Item; LocationFilter: Text[100]; SizeFilter: Text[1024]; BETFNAdvancedInvtInfoTR: Query "BET FN Advanced Invt Info TR")
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnAfterInsertLocationInventoryLinesPerLocation2(var tempBETFNAdvancedInventoryInfo: Record "BET FN Advanced Inventory Info" temporary; TempBETFNAdvancedInventoryInfo2: Record "BET FN Advanced Inventory Info" temporary; var NextEntryNo: Integer; var tempItemVariant: Record "Item Variant" temporary; Item: Record Item; SizeFilter: Text)
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnAfterInsertSalesOrderLinesDetail2(var tempBETFNAdvancedInventoryInfo: Record "BET FN Advanced Inventory Info" temporary; TempBETFNAdvancedInventoryInfo2: Record "BET FN Advanced Inventory Info" temporary; var NextEntryNo: Integer; Item: Record Item; LocationFilter: Text; SizeFilter: Text; BETFNAdvancedInvtInfoSO: Query "BET FN Advanced Invt Info SO")
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnAfterInsertPurchaseOrderLinesDetail2(var tempBETFNAdvancedInventoryInfo: Record "BET FN Advanced Inventory Info" temporary; TempBETFNAdvancedInventoryInfo2: Record "BET FN Advanced Inventory Info" temporary; var NextEntryNo: Integer; Item: Record Item; LocationFilter: Text; SizeFilter: Text; BETFNAdvancedInvtInfoPO: Query "BET FN Advanced Invt Info PO")
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnAfterInsertInsertAdviceLinesDetail2(var tempBETFNAdvancedInventoryInfo: Record "BET FN Advanced Inventory Info" temporary; TempBETFNAdvancedInventoryInfo2: Record "BET FN Advanced Inventory Info" temporary; var NextEntryNo: Integer; Item: Record Item; LocationFilter: Text; SizeFilter: Text; BETFNAdvancedInvtInfoAD: Query "BET FN Advanced Invt Info AD")
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnAfterInsertProductionOutputDetail2(var tempBETFNAdvancedInventoryInfo: Record "BET FN Advanced Inventory Info" temporary; TempBETFNAdvancedInventoryInfo2: Record "BET FN Advanced Inventory Info" temporary; var NextEntryNo: Integer; Item: Record Item; LocationFilter: Text; SizeFilter: Text; BETFNAdvancedInvtInfoPRO: Query "BET FN Advanced Invt Info PRO")
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnAfterInsertProductionConsumptionDetail2(var tempBETFNAdvancedInventoryInfo: Record "BET FN Advanced Inventory Info" temporary; TempBETFNAdvancedInventoryInfo2: Record "BET FN Advanced Inventory Info" temporary; var NextEntryNo: Integer; Item: Record Item; LocationFilter: Text; SizeFilter: Text; BETFNAdvancedInvtInfoPRL: Query "BET FN Advanced Invt Info PRL")
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnAfterInsertAssemblyConsumptionLinesDetail2(var tempBETFNAdvancedInventoryInfo: Record "BET FN Advanced Inventory Info" temporary; TempBETFNAdvancedInventoryInfo2: Record "BET FN Advanced Inventory Info" temporary; var NextEntryNo: Integer; Item: Record Item; LocationFilter: Text; SizeFilter: Text; BETFNAdvancedInvtInfoAC: Query "BET FN Advanced Invt Info AC")
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnAfterInsertAssemblyOutputLinesDetail2(var tempBETFNAdvancedInventoryInfo: Record "BET FN Advanced Inventory Info" temporary; TempBETFNAdvancedInventoryInfo2: Record "BET FN Advanced Inventory Info" temporary; var NextEntryNo: Integer; Item: Record Item; LocationFilter: Text; SizeFilter: Text; BETFNAdvancedInvtInfoAO: Query "BET FN Advanced Invt Info AO")
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnAfterInsertTransferReceiptLinesDetail2(var tempBETFNAdvancedInventoryInfo: Record "BET FN Advanced Inventory Info" temporary; TempBETFNAdvancedInventoryInfo2: Record "BET FN Advanced Inventory Info" temporary; var NextEntryNo: Integer; Item: Record Item; LocationFilter: Text; SizeFilter: Text; BETFNAdvancedInvtInfoTR: Query "BET FN Advanced Invt Info TR")
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnAfterInsertTransferShipmentLinesDetail2(var tempBETFNAdvancedInventoryInfo: Record "BET FN Advanced Inventory Info" temporary; TempBETFNAdvancedInventoryInfo2: Record "BET FN Advanced Inventory Info" temporary; var NextEntryNo: Integer; Item: Record Item; LocationFilter: Text; SizeFilter: Text; BETFNAdvancedInvtInfoTR: Query "BET FN Advanced Invt Info TR")
    begin
    end;
}
