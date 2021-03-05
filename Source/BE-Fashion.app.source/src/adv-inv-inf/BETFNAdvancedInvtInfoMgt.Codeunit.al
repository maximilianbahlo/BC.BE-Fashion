/// <summary>
/// [adv-inv-inf]
/// Modules: 
/// </summary>
codeunit 5079208 "BET FN Advanced Invt Info Mgt"
{
    // beterna ROP 13.06.18 - #1141 Anp. Fkt. InsertVariants, InsertEmptyLine, InsertQuantityInformation, InsertTheoreticalInventoryLine, InsertTotalLine


    trigger OnRun()
    begin
    end;

    var
        TempAdvancedInventoryInformation_GTT: Record "BET FN Advanced Inventory Info" temporary;
        ItemNoFilter_G: Text[1024];
        ColourFilter_G: Text[1024];
        LocationFilter_G: Text[1024];
        SizeFilter_G: Text[1024];
        ItemNo2Filter_G: Text[1024];

    [Scope('OnPrem')]
    procedure SetTextIndentation(Indentation_P: Integer): Text
    var
        Spaces_L: Text;
        i: Integer;
    begin
        if Indentation_P = 0 then
            exit('');

        for i := 1 to Indentation_P * 3 do begin
            if Spaces_L <> '' then
                Spaces_L := Spaces_L + ' '
            else
                Spaces_L := ' ';
        end;

        exit(Spaces_L);
    end;

    [Scope('OnPrem')]
    procedure SetLocationFilter(var Location_R: Text)
    var
        FashionSetup_LT: Record "BET FN Fashion Setup";
    begin
        FashionSetup_LT.Get();
        Location_R := FashionSetup_LT."Central Warehouse Whole Sale";
    end;

    [Scope('OnPrem')]
    procedure SetGlobalFilters(ItemNoFilter_P: Text[1024]; ColourFilter_P: Text[1024]; LocationFilter_P: Text[1024]; SizeFilter_P: Text[1024]; ItemNo2Filter_P: Text[1024])
    begin
        ItemNoFilter_G := ItemNoFilter_P;
        ColourFilter_G := ColourFilter_P;
        LocationFilter_G := LocationFilter_P;
        SizeFilter_G := SizeFilter_P;
        ItemNo2Filter_G := ItemNo2Filter_P;
    end;

    [Scope('OnPrem')]
    procedure CheckGlobalFiltersEmpty(): Boolean
    begin
        if (ItemNoFilter_G = '') and
          (ColourFilter_G = '') and
          (LocationFilter_G = '') and
          (SizeFilter_G = '') and
          (ItemNo2Filter_G = '') then
            exit(true);
    end;

    [Scope('OnPrem')]
    procedure CheckIfVariantExist(ItemNo_P: Code[20]; Colour_P: Code[10]; SizeRun_P: Code[10]; var ItemVariant_RTT: Record "Item Variant" temporary): Boolean
    var
        ItemVariant_LT: Record "Item Variant";
    begin
        ItemVariant_RTT.Reset();
        if not ItemVariant_RTT.IsEmpty() then
            ItemVariant_RTT.DeleteAll();

        ItemVariant_LT.Reset();
        ItemVariant_LT.SetCurrentKey("Item No.", "BET FN Colour", "BET FN Size Run", "BET FN Sequence Size");
        ItemVariant_LT.SetRange("Item No.", ItemNo_P);
        ItemVariant_LT.SetRange("BET FN Colour", Colour_P);
        ItemVariant_LT.SetRange("BET FN Size Run", SizeRun_P);
        ItemVariant_LT.SetFilter("BET FN Size", SizeFilter_G);
        if ItemVariant_LT.IsEmpty() then
            exit(false);

        ItemVariant_LT.Find('-');
        repeat
            if not ItemVariant_RTT.Get(ItemVariant_LT."Item No.", ItemVariant_LT.Code) then begin
                ItemVariant_RTT.Init();
                ItemVariant_RTT := ItemVariant_LT;
                ItemVariant_RTT.Insert();
            end;
        until ItemVariant_LT.Next() = 0;

        exit(not ItemVariant_RTT.IsEmpty());
    end;

    [Scope('OnPrem')]
    procedure CheckIfInventoryForLocationExist(LocationFilter_P: Text[100]; var ItemVariant_PTT: Record "Item Variant" temporary): Boolean
    var
        ItemLedgerEntry_LT: Record "Item Ledger Entry";
    begin


        ItemVariant_PTT.Reset();
        ItemVariant_PTT.SetCurrentKey("Item No.", "BET FN Colour", "BET FN Size Run", "BET FN Sequence Size");
        if ItemVariant_PTT.FindSet() then begin

            ItemLedgerEntry_LT.Reset();
            ItemLedgerEntry_LT.SetCurrentKey("Item No.", "Entry Type", "Variant Code", "Drop Shipment", "Location Code", "Posting Date");
            if LocationFilter_P <> '' then
                ItemLedgerEntry_LT.SetFilter("Location Code", LocationFilter_P);

            ItemLedgerEntry_LT.SetRange("Item No.", ItemVariant_PTT."Item No.");
            ItemLedgerEntry_LT.CalcSums(Quantity);
            if ItemLedgerEntry_LT.Quantity = 0 then
                exit(false);

            repeat
                ItemLedgerEntry_LT.SetRange("Variant Code", ItemVariant_PTT.Code);
                ItemLedgerEntry_LT.CalcSums(Quantity);
                if ItemLedgerEntry_LT.Quantity <> 0 then
                    exit(true);
            until ItemVariant_PTT.Next() = 0;
        end;

        exit(false);
    end;

    [Scope('OnPrem')]
    procedure CheckIfSalesQuantityExist(LocationFilter_P: Text[100]; ItemNo_P: Code[20]; Colour_P: Code[10]; SizeRun_P: Code[10]): Boolean
    var
        AdvancedInvInformationSO_LQ: Query "BET FN Advanced Invt Info SO";
    begin
        if LocationFilter_P <> '' then
            AdvancedInvInformationSO_LQ.SetFilter(Location_Code_Filter, LocationFilter_P);
        AdvancedInvInformationSO_LQ.SetRange(No_Filter, ItemNo_P);
        AdvancedInvInformationSO_LQ.SetRange(Colour_Filter, Colour_P);
        AdvancedInvInformationSO_LQ.SetRange(Size_Run_Filter, SizeRun_P);
        AdvancedInvInformationSO_LQ.SetFilter(OutstQtyBase_Filter, '>0');
        AdvancedInvInformationSO_LQ.TopNumberOfRows(1);
        AdvancedInvInformationSO_LQ.Open();
        exit(AdvancedInvInformationSO_LQ.Read());
    end;

    [Scope('OnPrem')]
    procedure CheckIfPurchaseQuantityExist(LocationFilter_P: Text[100]; ItemNo_P: Code[20]; Colour_P: Code[10]; SizeRun_P: Code[10]): Boolean
    var
        AdvancedInvInformationPO_LQ: Query "BET FN Advanced Invt Info PO";
    begin
        Clear(AdvancedInvInformationPO_LQ);
        if LocationFilter_P <> '' then
            AdvancedInvInformationPO_LQ.SetFilter(Location_Code_Filter, LocationFilter_P);
        AdvancedInvInformationPO_LQ.SetRange(No_Filter, ItemNo_P);
        AdvancedInvInformationPO_LQ.SetRange(Colour_Filter, Colour_P);
        AdvancedInvInformationPO_LQ.SetRange(Size_Run_Filter, SizeRun_P);
        AdvancedInvInformationPO_LQ.SetFilter(OutstQtyBase_Filter, '>0');
        AdvancedInvInformationPO_LQ.SetFilter(Variant_Code, '<>%1', '');
        AdvancedInvInformationPO_LQ.TopNumberOfRows(1);
        AdvancedInvInformationPO_LQ.Open();
        exit(AdvancedInvInformationPO_LQ.Read());
    end;

    local procedure CheckIfAssemblyConsumptionQuantityExist(LocationFilter_P: Text[100]; ItemNo_P: Code[20]; Colour_P: Code[10]; SizeRun_P: Code[10]): Boolean
    var
        AdvancedInvInformationAC_LQ: Query "BET FN Advanced Invt Info AC";
    begin

        Clear(AdvancedInvInformationAC_LQ);
        if LocationFilter_P <> '' then
            AdvancedInvInformationAC_LQ.SetFilter(Location_Code_Filter, LocationFilter_P);
        AdvancedInvInformationAC_LQ.SetRange(No_Filter, ItemNo_P);
        AdvancedInvInformationAC_LQ.SetRange(Colour_Filter, Colour_P);
        AdvancedInvInformationAC_LQ.SetRange(Size_Run_Filter, SizeRun_P);
        AdvancedInvInformationAC_LQ.SetFilter(Remaining_Quantity_Filter, '>0');
        AdvancedInvInformationAC_LQ.TopNumberOfRows(1);
        AdvancedInvInformationAC_LQ.Open();
        exit(AdvancedInvInformationAC_LQ.Read());
    end;

    local procedure CheckIfAssemblyOutputQuantityExist(LocationFilter_P: Text[100]; ItemNo_P: Code[20]; Colour_P: Code[10]; SizeRun_P: Code[10]): Boolean
    var
        AdvancedInvInformationAO_LQ: Query "BET FN Advanced Invt Info AO";
    begin
        //Verbrauch von Material (Artikel) für Montage
        Clear(AdvancedInvInformationAO_LQ);
        if LocationFilter_P <> '' then
            AdvancedInvInformationAO_LQ.SetFilter(Location_Code_Filter, LocationFilter_P);
        AdvancedInvInformationAO_LQ.SetRange(ItemNo_Filter, ItemNo_P);
        AdvancedInvInformationAO_LQ.SetRange(Colour_Filter, Colour_P);
        AdvancedInvInformationAO_LQ.SetRange(Size_Run_Filter, SizeRun_P);
        AdvancedInvInformationAO_LQ.SetFilter(Remaining_Quantity_Filter, '>0');
        AdvancedInvInformationAO_LQ.TopNumberOfRows(1);
        AdvancedInvInformationAO_LQ.Open();
        exit(AdvancedInvInformationAO_LQ.Read());
    end;

    local procedure CheckIfTransferShipmentQuantityExist(LocationFilter_P: Text[100]; ItemNo_P: Code[20]; Colour_P: Code[10]; SizeRun_P: Code[10]): Boolean
    var
        AdvancedInvInformationTS_LQ: Query "BET FN Advanced Invt Info TR";
    begin
        //Umlagerungsausgang
        Clear(AdvancedInvInformationTS_LQ);
        if LocationFilter_P <> '' then
            AdvancedInvInformationTS_LQ.SetFilter(From_Location_Filter, LocationFilter_P);
        AdvancedInvInformationTS_LQ.SetRange(ItemNo_Filter, ItemNo_P);
        AdvancedInvInformationTS_LQ.SetRange(Colour_Filter, Colour_P);
        AdvancedInvInformationTS_LQ.SetRange(Size_Run_Filter, SizeRun_P);
        AdvancedInvInformationTS_LQ.SetFilter(Outstanding_Quantity_Filter, '>0');
        AdvancedInvInformationTS_LQ.TopNumberOfRows(1);
        AdvancedInvInformationTS_LQ.Open();
        exit(AdvancedInvInformationTS_LQ.Read());
    end;

    local procedure CheckIfTransferReceiptQuantityExist(LocationFilter_P: Text[100]; ItemNo_P: Code[20]; Colour_P: Code[10]; SizeRun_P: Code[10]): Boolean
    var
        AdvancedInvInformationTR_LQ: Query "BET FN Advanced Invt Info TR";
        QutstQtyFound_L: Boolean;
        TransferQtyFound_L: Boolean;
    begin
        //Umlagerungseingang
        QutstQtyFound_L := false;
        TransferQtyFound_L := false;

        //### Restmenge prüfen:
        Clear(AdvancedInvInformationTR_LQ);
        if LocationFilter_P <> '' then
            AdvancedInvInformationTR_LQ.SetFilter(To_Location_Filter, LocationFilter_P);
        AdvancedInvInformationTR_LQ.SetRange(ItemNo_Filter, ItemNo_P);
        AdvancedInvInformationTR_LQ.SetRange(Colour_Filter, Colour_P);
        AdvancedInvInformationTR_LQ.SetRange(Size_Run_Filter, SizeRun_P);
        AdvancedInvInformationTR_LQ.SetFilter(Outstanding_Quantity_Filter, '>0');
        AdvancedInvInformationTR_LQ.TopNumberOfRows(1);
        AdvancedInvInformationTR_LQ.Open();
        QutstQtyFound_L := AdvancedInvInformationTR_LQ.Read();

        //### jetzt auf Menge in Transit prüfen:
        Clear(AdvancedInvInformationTR_LQ);
        if LocationFilter_P <> '' then
            AdvancedInvInformationTR_LQ.SetFilter(To_Location_Filter, LocationFilter_P);
        AdvancedInvInformationTR_LQ.SetRange(ItemNo_Filter, ItemNo_P);
        AdvancedInvInformationTR_LQ.SetRange(Colour_Filter, Colour_P);
        AdvancedInvInformationTR_LQ.SetRange(Size_Run_Filter, SizeRun_P);
        AdvancedInvInformationTR_LQ.SetFilter(Qty_in_Transit_Filter, '>0');
        AdvancedInvInformationTR_LQ.TopNumberOfRows(1);
        AdvancedInvInformationTR_LQ.Open();
        TransferQtyFound_L := AdvancedInvInformationTR_LQ.Read();

        exit(QutstQtyFound_L or TransferQtyFound_L);
    end;

    [Scope('OnPrem')]
    procedure CheckIfAdviceQuantityExist(LocationFilter_P: Text[100]; ItemNo_P: Code[20]; Colour_P: Code[10]; SizeRun_P: Code[10]): Boolean
    var
        AdvancedInvInformationAD_LQ: Query "BET FN Advanced Invt Info AD";
    begin
        Clear(AdvancedInvInformationAD_LQ);
        if LocationFilter_P <> '' then
            AdvancedInvInformationAD_LQ.SetFilter(Location_Code_Filter, LocationFilter_P);
        AdvancedInvInformationAD_LQ.SetRange(ItemNo_Filter, ItemNo_P);
        AdvancedInvInformationAD_LQ.SetRange(Colour_Filter, Colour_P);
        AdvancedInvInformationAD_LQ.SetRange(Size_Run_Filter, SizeRun_P);
        AdvancedInvInformationAD_LQ.SetFilter(OutstQtyBase_Filter, '>0');
        AdvancedInvInformationAD_LQ.SetFilter(Variant_Code, '<>%1', '');
        AdvancedInvInformationAD_LQ.TopNumberOfRows(1);
        AdvancedInvInformationAD_LQ.Open();
        exit(AdvancedInvInformationAD_LQ.Read());
    end;

    [Scope('OnPrem')]
    procedure CheckIfProductionOutputQuantityExist(LocationFilter_P: Text[100]; ItemNo_P: Code[20]; Colour_P: Code[10]; SizeRun_P: Code[10]): Boolean
    var
        AdvancedInvInformationPRO_LQ: Query "BET FN Advanced Invt Info PRO";
    begin
        Clear(AdvancedInvInformationPRO_LQ);
        if LocationFilter_P <> '' then
            AdvancedInvInformationPRO_LQ.SetFilter(Location_Code_Filter, LocationFilter_P);
        AdvancedInvInformationPRO_LQ.SetRange(ItemNo_Filter, ItemNo_P);
        AdvancedInvInformationPRO_LQ.SetRange(Colour_Filter, Colour_P);
        AdvancedInvInformationPRO_LQ.SetRange(Size_Run_Filter, SizeRun_P);
        AdvancedInvInformationPRO_LQ.SetFilter(RemainingQtyBase_Filter, '>0');
        AdvancedInvInformationPRO_LQ.SetFilter(Variant_Code, '<>%1', '');
        AdvancedInvInformationPRO_LQ.TopNumberOfRows(1);
        AdvancedInvInformationPRO_LQ.Open();
        exit(AdvancedInvInformationPRO_LQ.Read());
    end;

    [Scope('OnPrem')]
    procedure CheckIfProductionConsumptionQuantityExist(LocationFilter_P: Text[100]; ItemNo_P: Code[20]; Colour_P: Code[10]; SizeRun_P: Code[10]): Boolean
    var
        AdvancedInvInformationPRL_LQ: Query "BET FN Advanced Invt Info PRL";
    begin
        Clear(AdvancedInvInformationPRL_LQ);
        if LocationFilter_P <> '' then
            AdvancedInvInformationPRL_LQ.SetFilter(Location_Code_Filter, LocationFilter_P);
        AdvancedInvInformationPRL_LQ.SetRange(ItemNo_Filter, ItemNo_P);
        AdvancedInvInformationPRL_LQ.SetRange(Colour_Filter, Colour_P);
        AdvancedInvInformationPRL_LQ.SetRange(Size_Run_Filter, SizeRun_P);
        AdvancedInvInformationPRL_LQ.SetFilter(RemainingQtyBase_Filter, '>0');
        AdvancedInvInformationPRL_LQ.SetFilter(Variant_Code, '<>%1', '');
        AdvancedInvInformationPRL_LQ.TopNumberOfRows(1);
        AdvancedInvInformationPRL_LQ.Open();
        exit(AdvancedInvInformationPRL_LQ.Read());
    end;

    [Scope('OnPrem')]
    procedure GetCustomerName(Customer_P: Code[20]): Text
    var
        Customer_LT: Record Customer;
    begin
        if Customer_LT.Get(Customer_P) then
            exit(Customer_LT.Name);
    end;

    [Scope('OnPrem')]
    procedure GetVendorName(Vendor_P: Code[20]): Text
    var
        Vendor_LT: Record Vendor;
    begin
        if Vendor_LT.Get(Vendor_P) then
            exit(Vendor_LT.Name);
    end;

    [Scope('OnPrem')]
    procedure GetItemDescription(var AdvancedInventoryInformation_PTT: Record "BET FN Advanced Inventory Info" temporary): Text
    var
        Item_LT: Record Item;
    begin
        if Item_LT.Get(AdvancedInventoryInformation_PTT."Item No.") then
            exit(Item_LT.Description);
    end;

    [Scope('OnPrem')]
    procedure GetColourText(var AdvancedInventoryInformation_PTT: Record "BET FN Advanced Inventory Info" temporary): Text
    var
        ColoursAssigned_LT: Record "BET FN Colours Assigned";
    begin
        if ColoursAssigned_LT.Get(AdvancedInventoryInformation_PTT."Item No.", AdvancedInventoryInformation_PTT.Colour) then
            exit(ColoursAssigned_LT."Colour Description");
    end;

    [Scope('OnPrem')]
    procedure CopyMainInventoryLineInformations(var AdvancedInventoryInformation_PTT: Record "BET FN Advanced Inventory Info" temporary)
    begin
        TempAdvancedInventoryInformation_GTT := AdvancedInventoryInformation_PTT;
    end;

    [Scope('OnPrem')]
    procedure CreateAdvancedInventoryMatrix(var AdvancedInventoryInformation_RTT: Record "BET FN Advanced Inventory Info" temporary; GroupLocations_P: Boolean)
    var
        Item_LT: Record Item;
        ColoursAssigned_LT: Record "BET FN Colours Assigned";
        SizeRunsAssigned_LT: Record "BET FN Size Runs Assigned";
        TempItemVariant_LTT: Record "Item Variant" temporary;
        DialogMgt_LC: Codeunit "BET FN Dialog Mgt";
        TextArray_L: array[5] of Text[100];
        CountArray_L: array[5] of Integer;
        NextEntryNo_L: Integer;
        CreateMatrixTxt: Label 'Create Matrix';
    begin
        AdvancedInventoryInformation_RTT.Reset();
        if not AdvancedInventoryInformation_RTT.IsEmpty() then
            AdvancedInventoryInformation_RTT.DeleteAll();

        if CheckGlobalFiltersEmpty() then
            exit;

        TextArray_L[1] := Item_LT.TableCaption();
        TextArray_L[2] := ColoursAssigned_LT.TableCaption();

        NextEntryNo_L := 1;

        //### Artikel
        Item_LT.Reset();
        if ItemNoFilter_G <> '' then
            Item_LT.SetFilter("No.", ItemNoFilter_G);

        if ItemNo2Filter_G <> '' then
            Item_LT.SetFilter("No. 2", ItemNo2Filter_G);

        if Item_LT.FindSet() then begin
            CountArray_L[1] := Item_LT.Count();
            DialogMgt_LC.OpenDialogMultiLine(2, TextArray_L, CreateMatrixTxt);
            DialogMgt_LC.SetCountArray(2, CountArray_L);
            DialogMgt_LC.UpdateCountArray(1, Item_LT.Count(), false);
            repeat
                DialogMgt_LC.UpdateDialogMultiLine(1, 10);

                //### Artikelfarben
                ColoursAssigned_LT.Reset();
                ColoursAssigned_LT.SetRange("Item No.", Item_LT."No.");
                if ColourFilter_G <> '' then
                    ColoursAssigned_LT.SetFilter("Colour Code", ColourFilter_G);
                if ColoursAssigned_LT.FindSet() then begin
                    CountArray_L[2] := ColoursAssigned_LT.Count();
                    DialogMgt_LC.UpdateCountArray(2, ColoursAssigned_LT.Count(), false);
                    repeat
                        DialogMgt_LC.UpdateDialogMultiLine(2, 0);

                        //### Größengänge
                        SizeRunsAssigned_LT.Reset();
                        SizeRunsAssigned_LT.SetCurrentKey("Item No.", "Size Run");
                        SizeRunsAssigned_LT.SetRange("Item No.", Item_LT."No.");
                        if SizeRunsAssigned_LT.FindSet() then begin
                            repeat

                                //### Prüfe ob Artikel/Farbe/GG überhaupt Variante besitzt
                                if CheckIfVariantExist(Item_LT."No.", ColoursAssigned_LT."Colour Code", SizeRunsAssigned_LT."Size Run", TempItemVariant_LTT) and
                                  (CheckIfInventoryForLocationExist(LocationFilter_G, TempItemVariant_LTT) or
                                   CheckIfSalesQuantityExist(LocationFilter_G, Item_LT."No.", ColoursAssigned_LT."Colour Code", SizeRunsAssigned_LT."Size Run") or
                                   CheckIfPurchaseQuantityExist(LocationFilter_G, Item_LT."No.", ColoursAssigned_LT."Colour Code", SizeRunsAssigned_LT."Size Run") or
                                   CheckIfAssemblyOutputQuantityExist(LocationFilter_G, Item_LT."No.", ColoursAssigned_LT."Colour Code", SizeRunsAssigned_LT."Size Run") or
                                   CheckIfAssemblyConsumptionQuantityExist(LocationFilter_G, Item_LT."No.", ColoursAssigned_LT."Colour Code", SizeRunsAssigned_LT."Size Run") or
                                   CheckIfTransferShipmentQuantityExist(LocationFilter_G, Item_LT."No.", ColoursAssigned_LT."Colour Code", SizeRunsAssigned_LT."Size Run") or
                                   CheckIfTransferReceiptQuantityExist(LocationFilter_G, Item_LT."No.", ColoursAssigned_LT."Colour Code", SizeRunsAssigned_LT."Size Run"))

                                   then begin

                                    //### Bestandszeile
                                    InsertItemInventoryLine(AdvancedInventoryInformation_RTT,
                                                            Item_LT."No.",
                                                            ColoursAssigned_LT."Colour Code",
                                                            SizeRunsAssigned_LT."Size Run",
                                                            NextEntryNo_L,
                                                            TempItemVariant_LTT,
                                                            Item_LT);

                                    //### Bestandszeilen pro Lagerort
                                    InsertLocationInventoryLines(AdvancedInventoryInformation_RTT, NextEntryNo_L, TempItemVariant_LTT, Item_LT);

                                    //### VK-Aufträge
                                    InsertSalesOrderLines(AdvancedInventoryInformation_RTT, NextEntryNo_L, Item_LT, GroupLocations_P);

                                    //### Bestellungen
                                    InsertPurchaseOrderLines(AdvancedInventoryInformation_RTT, NextEntryNo_L, Item_LT, GroupLocations_P);

                                    //### Avise
                                    InsertAdviceLines(AdvancedInventoryInformation_RTT, NextEntryNo_L, Item_LT, GroupLocations_P);

                                    //### Montage Verbrauch
                                    InsertAssemblyConsumptionLines(AdvancedInventoryInformation_RTT, NextEntryNo_L, Item_LT, GroupLocations_P);

                                    //### Montage Zugang:
                                    InsertAssemblyOutputLines(AdvancedInventoryInformation_RTT, NextEntryNo_L, Item_LT, GroupLocations_P);

                                    //### Umlagerungsausgang:
                                    InsertTransferShipmentLines(AdvancedInventoryInformation_RTT, NextEntryNo_L, Item_LT, GroupLocations_P);

                                    //### Umlagerungseingang:
                                    InsertTransferReceiptLines(AdvancedInventoryInformation_RTT, NextEntryNo_L, Item_LT, GroupLocations_P);

                                    //### Produktion Zugang
                                    InsertProductionOutput(AdvancedInventoryInformation_RTT, NextEntryNo_L, Item_LT, GroupLocations_P);

                                    //### Produktion Verbrauch
                                    InsertProductionConsumption(AdvancedInventoryInformation_RTT, NextEntryNo_L, Item_LT, GroupLocations_P);
                                end;

                            until SizeRunsAssigned_LT.Next() = 0;
                        end;
                    until ColoursAssigned_LT.Next() = 0;
                end;

            until Item_LT.Next() = 0;
            DialogMgt_LC.CloseDialog();
        end;

        AdvancedInventoryInformation_RTT.Reset();
        if AdvancedInventoryInformation_RTT.FindFirst() then;

        ConvertToDate2Friday(AdvancedInventoryInformation_RTT);

        //### 2. Durchlauf: Umsortieren und Einfügen von Leerzeilen, Summenzeilen, theoret. Beständen, etc.
        ResortTempTable(AdvancedInventoryInformation_RTT, GroupLocations_P);
    end;

    [Scope('OnPrem')]
    procedure CalculateInventory(LocationFilter_P: Text[100]; ItemNo_P: Code[20]; Variant_P: Code[10]; var Quantity_R: Decimal)
    var
        Item_LT: Record Item;
        InventoryPerLocation_LQ: Query "BET FN Inventory Per Location";
    begin
        Clear(Quantity_R);
        Clear(InventoryPerLocation_LQ);
        // beterna CLI 20.05.20 #1238...
        // statt:
        // InventoryPerLocation_LQ.SetRange(ItemNo_Filter,ItemNo_P);
        // InventoryPerLocation_LQ.SetRange(Variant_Filter,Variant_P);
        // InventoryPerLocation_LQ.SetFilter(Location_Filter,LocationFilter_P);
        InventoryPerLocation_LQ.SetRange(ItemNo, ItemNo_P);
        InventoryPerLocation_LQ.SetRange(VariantCode, Variant_P);
        InventoryPerLocation_LQ.SetFilter(LocationCode, LocationFilter_P);
        InventoryPerLocation_LQ.SetRange(Type, Item_LT.Type::Inventory);
        // ...beterna CLI 20.05.20
        InventoryPerLocation_LQ.Open();
        while InventoryPerLocation_LQ.Read() do
            Quantity_R += InventoryPerLocation_LQ.InventoryQty_Sum;

        //STATT:
        // Clear(Quantity_R);
        //
        // FashionStat_LT.Reset();
        //
        // IF LocationFilter_P <> '' THEN
        //  FashionStat_LT.SetFilter(LocFT, LocationFilter_P);
        //
        // IF ItemNo_P <> '' THEN
        //  FashionStat_LT.SetRange(ItemFT, ItemNo_P);
        //
        // IF ItemVariant_LT.Get(ItemNo_P, Variant_P) THEN  BEGIN
        //  FashionStat_LT.SetRange(SizeRunFT, ItemVariant_LT."Size Run");
        //  FashionStat_LT.SetRange(SizeFT, ItemVariant_LT.Size);
        //  FashionStat_LT.SetRange(ColourFT, ItemVariant_LT.Colour);
        //  FashionStat_LT.CALCFIELDS("Inventory Quantity");
        //  Quantity_R := FashionStat_LT."Inventory Quantity";
        // end else begin
        //  Quantity_R := 0;
        // end;
    end;

    [Scope('OnPrem')]
    procedure CalculateSalesQuantity(Location_P: Code[10]; DocumentNo_P: Code[20]; ItemNo_P: Code[20]; Variant_P: Code[10]; StartDate_P: Date; EndDate_P: Date; var Quantity_R: Decimal)
    var
        AdvancedInvInformationSO_LQ: Query "BET FN Advanced Invt Info SO";
    begin
        Clear(Quantity_R);
        Clear(AdvancedInvInformationSO_LQ);

        if Location_P <> '' then
            AdvancedInvInformationSO_LQ.SetRange(Location_Code_Filter, Location_P);

        if DocumentNo_P <> '' then
            AdvancedInvInformationSO_LQ.SetRange(Document_No_Filter, DocumentNo_P);

        if ItemNo_P <> '' then
            AdvancedInvInformationSO_LQ.SetRange(No_Filter, ItemNo_P);

        if Variant_P <> '' then
            AdvancedInvInformationSO_LQ.SetRange(Variant_Code_Filter, Variant_P);

        if EndDate_P <> 0D then begin
            AdvancedInvInformationSO_LQ.SetRange(Shipment_Date, StartDate_P, EndDate_P);
        end else begin
            if StartDate_P <> 0D then begin
                AdvancedInvInformationSO_LQ.SetFilter(Shipment_Date, '>=%1', StartDate_P);
            end;
        end;
        AdvancedInvInformationSO_LQ.SetFilter(OutstQtyBase_Filter, '>0');

        AdvancedInvInformationSO_LQ.Open();
        while AdvancedInvInformationSO_LQ.Read() do
            Quantity_R += AdvancedInvInformationSO_LQ.Outstanding_Quantity_Base;
        AdvancedInvInformationSO_LQ.Close();
    end;

    [Scope('OnPrem')]
    procedure CalculatePurchaseQuantity(Location_P: Code[10]; DocumentNo_P: Code[20]; ItemNo_P: Code[20]; Variant_P: Code[10]; StartDate_P: Date; EndDate_P: Date; var Quantity_R: Decimal)
    var
        AdvancedInvInformationPO_LQ: Query "BET FN Advanced Invt Info PO";
    begin
        Clear(Quantity_R);

        if Location_P <> '' then
            AdvancedInvInformationPO_LQ.SetRange(Location_Code_Filter, Location_P);

        if DocumentNo_P <> '' then
            AdvancedInvInformationPO_LQ.SetRange(Document_No_Filter, DocumentNo_P);

        if ItemNo_P <> '' then
            AdvancedInvInformationPO_LQ.SetRange(No_Filter, ItemNo_P);

        if Variant_P <> '' then
            AdvancedInvInformationPO_LQ.SetRange(Variant_Code_Filter, Variant_P);

        if EndDate_P <> 0D then begin
            AdvancedInvInformationPO_LQ.SetRange(Expected_Receipt_Date, StartDate_P, EndDate_P);
        end else begin
            if StartDate_P <> 0D then begin
                AdvancedInvInformationPO_LQ.SetFilter(Expected_Receipt_Date, '>=%1', StartDate_P);
            end;
        end;
        AdvancedInvInformationPO_LQ.SetFilter(OutstQtyBase_Filter, '>0');

        AdvancedInvInformationPO_LQ.Open();
        while AdvancedInvInformationPO_LQ.Read() do
            Quantity_R += AdvancedInvInformationPO_LQ.Outstanding_Quantity_Base;
        AdvancedInvInformationPO_LQ.Close();
    end;

    [Scope('OnPrem')]
    procedure CalculateAdviceQuantity(Location_P: Code[10]; DocumentNo_P: Code[20]; ItemNo_P: Code[20]; Variant_P: Code[10]; StartDate_P: Date; EndDate_P: Date; var Quantity_R: Decimal)
    var
        AdvancedInvInformationAD_LQ: Query "BET FN Advanced Invt Info AD";
    begin
        Clear(Quantity_R);

        if Location_P <> '' then
            AdvancedInvInformationAD_LQ.SetRange(Location_Code_Filter, Location_P);

        if DocumentNo_P <> '' then
            AdvancedInvInformationAD_LQ.SetRange(Document_No_Filter, DocumentNo_P);

        if ItemNo_P <> '' then
            AdvancedInvInformationAD_LQ.SetRange(ItemNo_Filter, ItemNo_P);

        if Variant_P <> '' then
            AdvancedInvInformationAD_LQ.SetRange(Variant_Code_Filter, Variant_P);

        if EndDate_P <> 0D then begin
            AdvancedInvInformationAD_LQ.SetRange(Expected_Receipt_Date, StartDate_P, EndDate_P);
        end else begin
            if StartDate_P <> 0D then begin
                AdvancedInvInformationAD_LQ.SetFilter(Expected_Receipt_Date, '>=%1', StartDate_P);
            end;
        end;
        AdvancedInvInformationAD_LQ.SetFilter(OutstQtyBase_Filter, '>0');

        AdvancedInvInformationAD_LQ.Open();
        while AdvancedInvInformationAD_LQ.Read() do
            Quantity_R += AdvancedInvInformationAD_LQ.Outstanding_Quantity_Base;
        AdvancedInvInformationAD_LQ.Close();
    end;

    [Scope('OnPrem')]
    procedure CalculateProductionOutputQuantity(Location_P: Code[10]; DocumentNo_P: Code[20]; ItemNo_P: Code[20]; Variant_P: Code[10]; StartDate_P: Date; EndDate_P: Date; var Quantity_R: Decimal)
    var
        AdvancedInvInformationPRO_LQ: Query "BET FN Advanced Invt Info PRO";
    begin
        Clear(Quantity_R);

        if Location_P <> '' then
            AdvancedInvInformationPRO_LQ.SetRange(Location_Code_Filter, Location_P);

        if DocumentNo_P <> '' then
            AdvancedInvInformationPRO_LQ.SetRange(ProdOrderNo_Filter, DocumentNo_P);

        if ItemNo_P <> '' then
            AdvancedInvInformationPRO_LQ.SetRange(ItemNo_Filter, ItemNo_P);

        if Variant_P <> '' then
            AdvancedInvInformationPRO_LQ.SetRange(Variant_Code_Filter, Variant_P);

        if EndDate_P <> 0D then begin
            AdvancedInvInformationPRO_LQ.SetRange(Due_Date, StartDate_P, EndDate_P);
        end else begin
            if StartDate_P <> 0D then begin
                AdvancedInvInformationPRO_LQ.SetFilter(Due_Date, '>=%1', StartDate_P);
            end;
        end;
        AdvancedInvInformationPRO_LQ.SetFilter(RemainingQtyBase_Filter, '>0');

        AdvancedInvInformationPRO_LQ.Open();
        while AdvancedInvInformationPRO_LQ.Read() do
            Quantity_R += AdvancedInvInformationPRO_LQ.RemainingQtyBase;
        AdvancedInvInformationPRO_LQ.Close();
    end;

    [Scope('OnPrem')]
    procedure CalculateProductionConsumptionQuantity(Location_P: Code[10]; DocumentNo_P: Code[20]; ItemNo_P: Code[20]; Variant_P: Code[10]; StartDate_P: Date; EndDate_P: Date; var Quantity_R: Decimal)
    var
        AdvancedInvInformationPRL_LQ: Query "BET FN Advanced Invt Info PRL";
    begin
        Clear(Quantity_R);

        if Location_P <> '' then
            AdvancedInvInformationPRL_LQ.SetRange(Location_Code_Filter, Location_P);

        if DocumentNo_P <> '' then
            AdvancedInvInformationPRL_LQ.SetRange(Prod_Order_No_Filter, DocumentNo_P);

        if ItemNo_P <> '' then
            AdvancedInvInformationPRL_LQ.SetRange(ItemNo_Filter, ItemNo_P);

        if Variant_P <> '' then
            AdvancedInvInformationPRL_LQ.SetRange(Variant_Code_Filter, Variant_P);

        if EndDate_P <> 0D then begin
            AdvancedInvInformationPRL_LQ.SetRange(Due_Date, StartDate_P, EndDate_P);
        end else begin
            if StartDate_P <> 0D then begin
                AdvancedInvInformationPRL_LQ.SetFilter(Due_Date, '>=%1', StartDate_P);
            end;
        end;
        AdvancedInvInformationPRL_LQ.SetFilter(RemainingQtyBase_Filter, '>0');

        AdvancedInvInformationPRL_LQ.Open();
        while AdvancedInvInformationPRL_LQ.Read() do
            Quantity_R += AdvancedInvInformationPRL_LQ.Remaining_Qty_Base;
        AdvancedInvInformationPRL_LQ.Close();
    end;

    [Scope('OnPrem')]
    procedure InsertItemInventoryLine(var AdvancedInventoryInformation_RTT: Record "BET FN Advanced Inventory Info" temporary; ItemNo_P: Code[20]; Colour_P: Code[10]; SizeRun_P: Code[10]; var NextEntryNo_P: Integer; var ItemVariant_PTT: Record "Item Variant"; Item_PT: Record Item)
    var
        InventoryForColourTxt: Label 'Inventory for colour %1 %2', Comment = '%1, %2';
    begin
        AdvancedInventoryInformation_RTT.Init();
        AdvancedInventoryInformation_RTT."Entry No." := NextEntryNo_P;
        NextEntryNo_P += 1;
        AdvancedInventoryInformation_RTT."Line Type" := AdvancedInventoryInformation_RTT."Line Type"::Inventory;
        AdvancedInventoryInformation_RTT.Indentation := 0;
        AdvancedInventoryInformation_RTT."Item No." := ItemNo_P;
        AdvancedInventoryInformation_RTT."Vendor No." := Item_PT."Vendor No."; //BEDAV SCH BL 15.01.2016
        AdvancedInventoryInformation_RTT."Item Description" := GetItemDescription(AdvancedInventoryInformation_RTT);
        AdvancedInventoryInformation_RTT.Colour := Colour_P;
        AdvancedInventoryInformation_RTT."Colour Text" := GetColourText(AdvancedInventoryInformation_RTT);
        AdvancedInventoryInformation_RTT."Size Run" := SizeRun_P;
        AdvancedInventoryInformation_RTT.Text :=
          SetTextIndentation(AdvancedInventoryInformation_RTT.Indentation)
          + StrSubstNo(InventoryForColourTxt, AdvancedInventoryInformation_RTT.Colour, AdvancedInventoryInformation_RTT."Colour Text");

        InsertDateInformation(AdvancedInventoryInformation_RTT, WorkDate());

        InsertVariants(AdvancedInventoryInformation_RTT, ItemVariant_PTT);

        //### Hauptzeile merken u.a. wegen Varianten RecRef
        CopyMainInventoryLineInformations(AdvancedInventoryInformation_RTT);

        InsertQuantityInformation(AdvancedInventoryInformation_RTT);
        AdvancedInventoryInformation_RTT."Line Type 2" := AdvancedInventoryInformation_RTT."Line Type 2"::Inventory;
        AdvancedInventoryInformation_RTT.Insert();
    end;

    [Scope('OnPrem')]
    procedure InsertLocationInventoryLines(var AdvancedInventoryInformation_RTT: Record "BET FN Advanced Inventory Info" temporary; var NextEntryNo_R: Integer; var ItemVariant_PTT: Record "Item Variant" temporary; Item_PT: Record Item): Boolean
    var
        Location_LT: Record Location;
        LineCreated_L: Boolean;
        InventoryForLocationTxt: Label 'Inventory for location %1 %2', Comment = '%1, %2';
    begin
        LineCreated_L := false;
        Location_LT.Reset();
        if LocationFilter_G <> '' then
            Location_LT.SetFilter(Code, LocationFilter_G);
        if Location_LT.FindSet() then begin
            repeat
                if CheckIfInventoryForLocationExist(Location_LT.Code, ItemVariant_PTT) then begin
                    AdvancedInventoryInformation_RTT.Init();
                    AdvancedInventoryInformation_RTT := TempAdvancedInventoryInformation_GTT;
                    AdvancedInventoryInformation_RTT."Entry No." := NextEntryNo_R;
                    NextEntryNo_R += 1;
                    AdvancedInventoryInformation_RTT."Line Type" := AdvancedInventoryInformation_RTT."Line Type"::Location;
                    AdvancedInventoryInformation_RTT.Indentation := 1;
                    AdvancedInventoryInformation_RTT."Item No." := ItemVariant_PTT."Item No.";
                    AdvancedInventoryInformation_RTT."Vendor No." := Item_PT."Vendor No.";
                    AdvancedInventoryInformation_RTT."Location Code" := Location_LT.Code;
                    AdvancedInventoryInformation_RTT.Text := SetTextIndentation(AdvancedInventoryInformation_RTT.Indentation)
                                                             + StrSubstNo(InventoryForLocationTxt, Location_LT.Code, Location_LT.Name);
                    InsertDateInformation(AdvancedInventoryInformation_RTT, WorkDate());
                    InsertQuantityInformation(AdvancedInventoryInformation_RTT);
                    AdvancedInventoryInformation_RTT."Line Type 2" := AdvancedInventoryInformation_RTT."Line Type 2"::Location;
                    AdvancedInventoryInformation_RTT.Insert();
                    if not LineCreated_L then
                        LineCreated_L := true;
                end;
            until Location_LT.Next() = 0;
        end;

        exit(LineCreated_L);
    end;

    [Scope('OnPrem')]
    procedure InsertSalesOrderLines(var AdvancedInventoryInformation_RTT: Record "BET FN Advanced Inventory Info" temporary; var NextEntryNo_R: Integer; Item_PT: Record Item; GroupLocations_P: Boolean): Boolean
    var
        Location_LT: Record Location;
    begin
        if GroupLocations_P then begin

            //### mit Lagerortgruppierung: je Lagerort einen separaten Block bilden
            Location_LT.Reset();
            if LocationFilter_G <> '' then
                Location_LT.SetFilter(Code, LocationFilter_G);

            if Location_LT.FindSet() then begin
                repeat
                    InsertSalesOrderLinesDetail(AdvancedInventoryInformation_RTT, NextEntryNo_R, Item_PT, Location_LT.Code);
                until Location_LT.Next() = 0;
            end;
        end else begin
            //### ohne Lagerortgruppierung:
            InsertSalesOrderLinesDetail(AdvancedInventoryInformation_RTT, NextEntryNo_R, Item_PT, LocationFilter_G);
        end;
    end;

    local procedure InsertSalesOrderLinesDetail(var AdvancedInventoryInformation_RTT: Record "BET FN Advanced Inventory Info" temporary; var NextEntryNo_R: Integer; Item_PT: Record Item; LocationFilter_P: Text[100])
    var
        AdvancedInvInformationSO_LQ: Query "BET FN Advanced Invt Info SO";
        xDocumentNo_L: Code[20];
        xDate_L: Date;
        SalesOrderTxt: Label '%1 - Sales Order %2 - %3', Comment = '%1, %2, %3';
    begin
        if CheckIfSalesQuantityExist(LocationFilter_P,
                                     TempAdvancedInventoryInformation_GTT."Item No.",
                                     TempAdvancedInventoryInformation_GTT.Colour,
                                     TempAdvancedInventoryInformation_GTT."Size Run") then begin
            AdvancedInvInformationSO_LQ.SetFilter(Location_Code_Filter, LocationFilter_P);
            AdvancedInvInformationSO_LQ.SetRange(No_Filter, TempAdvancedInventoryInformation_GTT."Item No.");
            AdvancedInvInformationSO_LQ.SetRange(Colour_Filter, TempAdvancedInventoryInformation_GTT.Colour);
            AdvancedInvInformationSO_LQ.SetRange(Size_Run_Filter, TempAdvancedInventoryInformation_GTT."Size Run");
            AdvancedInvInformationSO_LQ.SetFilter(OutstQtyBase_Filter, '>0');
            AdvancedInvInformationSO_LQ.Open();

            while AdvancedInvInformationSO_LQ.Read() do begin

                if (xDocumentNo_L <> AdvancedInvInformationSO_LQ.Document_No)
                  or (xDate_L <> AdvancedInvInformationSO_LQ.Shipment_Date) then begin
                    xDocumentNo_L := AdvancedInvInformationSO_LQ.Document_No;
                    xDate_L := AdvancedInvInformationSO_LQ.Shipment_Date;

                    //### Auftragsdetails:
                    AdvancedInventoryInformation_RTT.Init();
                    AdvancedInventoryInformation_RTT := TempAdvancedInventoryInformation_GTT;
                    AdvancedInventoryInformation_RTT."Entry No." := NextEntryNo_R;
                    NextEntryNo_R += 1;
                    AdvancedInventoryInformation_RTT."Line Type" := AdvancedInventoryInformation_RTT."Line Type"::"Sales Order Detail";
                    AdvancedInventoryInformation_RTT."Line Type 2" := AdvancedInventoryInformation_RTT."Line Type 2"::Detail;
                    AdvancedInventoryInformation_RTT.Indentation := GetIndentationDetailLines();
                    AdvancedInventoryInformation_RTT."Item No." := Item_PT."No.";
                    AdvancedInventoryInformation_RTT."Vendor No." := Item_PT."Vendor No.";
                    AdvancedInventoryInformation_RTT."Item No. 2" := Item_PT."No. 2";
                    AdvancedInventoryInformation_RTT."Location Code" := AdvancedInvInformationSO_LQ.Location_Code;
                    AdvancedInventoryInformation_RTT."Document No." := AdvancedInvInformationSO_LQ.Document_No;
                    AdvancedInventoryInformation_RTT."Order Type (variable)" := AdvancedInvInformationSO_LQ.Order_Type_variable;
                    AdvancedInventoryInformation_RTT."Activity Date" := AdvancedInvInformationSO_LQ.Shipment_Date;
                    AdvancedInventoryInformation_RTT."Option Order" := AdvancedInvInformationSO_LQ.Option_Order;
                    AdvancedInventoryInformation_RTT.Text := SetTextIndentation(AdvancedInventoryInformation_RTT.Indentation) + StrSubstNo(SalesOrderTxt,
                                                                                                                   AdvancedInvInformationSO_LQ.Order_Type_variable,
                                                                                                                   AdvancedInvInformationSO_LQ.Document_No,
                                                                                                                   GetCustomerName(AdvancedInvInformationSO_LQ.Sell_to_Customer_No));
                    InsertDateInformation(AdvancedInventoryInformation_RTT, AdvancedInvInformationSO_LQ.Shipment_Date);
                    InsertQuantityInformation(AdvancedInventoryInformation_RTT);
                    AdvancedInventoryInformation_RTT.Insert();
                end;
            end;
        end;
    end;

    [Scope('OnPrem')]
    procedure InsertPurchaseOrderLines(var AdvancedInventoryInformation_RTT: Record "BET FN Advanced Inventory Info" temporary; var NextEntryNo_R: Integer; Item_PT: Record Item; GroupLocations_P: Boolean): Boolean
    var
        Location_LT: Record Location;
    begin
        if GroupLocations_P then begin

            //### mit Lagerortgruppierung: je Lagerort einen separaten Block bilden
            Location_LT.Reset();
            if LocationFilter_G <> '' then
                Location_LT.SetFilter(Code, LocationFilter_G);

            if Location_LT.FindSet() then begin
                repeat
                    InsertPurchaseOrderLinesDetail(AdvancedInventoryInformation_RTT, NextEntryNo_R, Item_PT, Location_LT.Code);
                until Location_LT.Next() = 0;
            end;
        end else begin
            //### ohne Lagerortgruppierung:
            InsertPurchaseOrderLinesDetail(AdvancedInventoryInformation_RTT, NextEntryNo_R, Item_PT, LocationFilter_G);
        end;
    end;

    local procedure InsertPurchaseOrderLinesDetail(var AdvancedInventoryInformation_RTT: Record "BET FN Advanced Inventory Info" temporary; var NextEntryNo_R: Integer; Item_PT: Record Item; LocationFilter_P: Text[100])
    var
        AdvancedInvInformationPO_LQ: Query "BET FN Advanced Invt Info PO";
        xDocumentNo_L: Code[20];
        xDate_L: Date;
        PurchaseOrderTxt: Label '%1 - Purchase Order %2 - %3 - %4', Comment = '%1, %2, %3, %4';
    begin
        //### Detailzeilen EK-Bestellungen:

        if CheckIfPurchaseQuantityExist(LocationFilter_P,
                                        TempAdvancedInventoryInformation_GTT."Item No.",
                                        TempAdvancedInventoryInformation_GTT.Colour,
                                        TempAdvancedInventoryInformation_GTT."Size Run") then begin
            AdvancedInvInformationPO_LQ.SetFilter(Location_Code_Filter, LocationFilter_P);
            AdvancedInvInformationPO_LQ.SetRange(No_Filter, TempAdvancedInventoryInformation_GTT."Item No.");
            AdvancedInvInformationPO_LQ.SetRange(Colour_Filter, TempAdvancedInventoryInformation_GTT.Colour);
            AdvancedInvInformationPO_LQ.SetRange(Size_Run_Filter, TempAdvancedInventoryInformation_GTT."Size Run");
            AdvancedInvInformationPO_LQ.SetFilter(OutstQtyBase_Filter, '>0');
            AdvancedInvInformationPO_LQ.Open();

            while AdvancedInvInformationPO_LQ.Read() do begin
                if (xDocumentNo_L <> AdvancedInvInformationPO_LQ.Document_No)
                  or (xDate_L <> AdvancedInvInformationPO_LQ.Expected_Receipt_Date) then begin
                    xDocumentNo_L := AdvancedInvInformationPO_LQ.Document_No;
                    xDate_L := AdvancedInvInformationPO_LQ.Expected_Receipt_Date;

                    AdvancedInventoryInformation_RTT.Init();
                    AdvancedInventoryInformation_RTT := TempAdvancedInventoryInformation_GTT;
                    AdvancedInventoryInformation_RTT."Entry No." := NextEntryNo_R;
                    NextEntryNo_R += 1;
                    AdvancedInventoryInformation_RTT."Line Type" := AdvancedInventoryInformation_RTT."Line Type"::"Purchase Order Detail";
                    AdvancedInventoryInformation_RTT."Line Type 2" := AdvancedInventoryInformation_RTT."Line Type 2"::Detail;
                    AdvancedInventoryInformation_RTT.Indentation := GetIndentationDetailLines();
                    AdvancedInventoryInformation_RTT."Item No." := Item_PT."No.";
                    AdvancedInventoryInformation_RTT."Vendor No." := Item_PT."Vendor No.";
                    AdvancedInventoryInformation_RTT."Item No. 2" := Item_PT."No. 2";
                    AdvancedInventoryInformation_RTT."Location Code" := AdvancedInvInformationPO_LQ.Location_Code;
                    AdvancedInventoryInformation_RTT."Document No." := AdvancedInvInformationPO_LQ.Document_No;
                    AdvancedInventoryInformation_RTT."Order Type (variable)" := AdvancedInvInformationPO_LQ.Order_Type_variable;
                    AdvancedInventoryInformation_RTT."Activity Date" := AdvancedInvInformationPO_LQ.Expected_Receipt_Date;
                    AdvancedInventoryInformation_RTT.Text := SetTextIndentation(AdvancedInventoryInformation_RTT.Indentation) + StrSubstNo(PurchaseOrderTxt,
                                                                                                                         AdvancedInvInformationPO_LQ.Order_Type_variable,
                                                                                                                         AdvancedInvInformationPO_LQ.Document_No,
                                                                                                                         AdvancedInvInformationPO_LQ.Buy_from_Vendor_No,
                                                                                                                         GetVendorName(AdvancedInvInformationPO_LQ.Buy_from_Vendor_No));

                    InsertDateInformation(AdvancedInventoryInformation_RTT, AdvancedInvInformationPO_LQ.Expected_Receipt_Date);
                    InsertQuantityInformation(AdvancedInventoryInformation_RTT);
                    AdvancedInventoryInformation_RTT.Insert();
                end;
            end;
        end;
    end;

    [Scope('OnPrem')]
    procedure InsertAdviceLines(var AdvancedInventoryInformation_RTT: Record "BET FN Advanced Inventory Info" temporary; var NextEntryNo_R: Integer; Item_PT: Record Item; GroupLocations_P: Boolean): Boolean
    var
        Location_LT: Record Location;
    begin
        if GroupLocations_P then begin

            //### mit Lagerortgruppierung: je Lagerort einen separaten Block bilden
            Location_LT.Reset();
            if LocationFilter_G <> '' then
                Location_LT.SetFilter(Code, LocationFilter_G);

            if Location_LT.FindSet() then begin
                repeat
                    InsertAdviceLinesDetail(AdvancedInventoryInformation_RTT, NextEntryNo_R, Item_PT, Location_LT.Code);
                until Location_LT.Next() = 0;
            end;
        end else begin
            //### ohne Lagerortgruppierung:
            InsertAdviceLinesDetail(AdvancedInventoryInformation_RTT, NextEntryNo_R, Item_PT, LocationFilter_G);
        end;
    end;

    local procedure InsertAdviceLinesDetail(var AdvancedInventoryInformation_RTT: Record "BET FN Advanced Inventory Info" temporary; var NextEntryNo_R: Integer; Item_PT: Record Item; LocationFilter_P: Text[100])
    var
        AdvancedInvInformationAD_LQ: Query "BET FN Advanced Invt Info AD";
        xDocumentNo_L: Code[20];
        xDate_L: Date;
        AdviceTxt: Label '%1 - Advice %2 - %3 - %4', Comment = '%1, %2, %3, %4';
    begin
        //### Detailzeilen EK-Bestellungen:
        if CheckIfAdviceQuantityExist(LocationFilter_P,
                                      TempAdvancedInventoryInformation_GTT."Item No.",
                                      TempAdvancedInventoryInformation_GTT.Colour,
                                      TempAdvancedInventoryInformation_GTT."Size Run") then begin
            AdvancedInvInformationAD_LQ.SetFilter(Location_Code_Filter, LocationFilter_P);
            AdvancedInvInformationAD_LQ.SetRange(ItemNo_Filter, TempAdvancedInventoryInformation_GTT."Item No.");
            AdvancedInvInformationAD_LQ.SetRange(Colour_Filter, TempAdvancedInventoryInformation_GTT.Colour);
            AdvancedInvInformationAD_LQ.SetRange(Size_Run_Filter, TempAdvancedInventoryInformation_GTT."Size Run");
            AdvancedInvInformationAD_LQ.SetFilter(OutstQtyBase_Filter, '>0');
            AdvancedInvInformationAD_LQ.Open();

            while AdvancedInvInformationAD_LQ.Read() do begin
                if (xDocumentNo_L <> AdvancedInvInformationAD_LQ.Document_No)
                  or (xDate_L <> AdvancedInvInformationAD_LQ.Expected_Receipt_Date) then begin
                    xDocumentNo_L := AdvancedInvInformationAD_LQ.Document_No;
                    xDate_L := AdvancedInvInformationAD_LQ.Expected_Receipt_Date;

                    AdvancedInventoryInformation_RTT.Init();
                    AdvancedInventoryInformation_RTT := TempAdvancedInventoryInformation_GTT;
                    AdvancedInventoryInformation_RTT."Entry No." := NextEntryNo_R;
                    NextEntryNo_R += 1;
                    AdvancedInventoryInformation_RTT."Line Type" := AdvancedInventoryInformation_RTT."Line Type"::"Advice Order Detail";
                    AdvancedInventoryInformation_RTT."Line Type 2" := AdvancedInventoryInformation_RTT."Line Type 2"::Detail;
                    AdvancedInventoryInformation_RTT.Indentation := GetIndentationDetailLines();
                    AdvancedInventoryInformation_RTT."Item No." := Item_PT."No.";
                    AdvancedInventoryInformation_RTT."Vendor No." := Item_PT."Vendor No.";
                    AdvancedInventoryInformation_RTT."Item No. 2" := Item_PT."No. 2";
                    AdvancedInventoryInformation_RTT."Location Code" := AdvancedInvInformationAD_LQ.Location_Code;
                    AdvancedInventoryInformation_RTT."Document No." := AdvancedInvInformationAD_LQ.Document_No;
                    AdvancedInventoryInformation_RTT."Activity Date" := AdvancedInvInformationAD_LQ.Expected_Receipt_Date;
                    AdvancedInventoryInformation_RTT.Text := SetTextIndentation(AdvancedInventoryInformation_RTT.Indentation) + StrSubstNo(AdviceTxt,
                                                                                                                         AdvancedInvInformationAD_LQ.Order_Type_variable,
                                                                                                                         AdvancedInvInformationAD_LQ.Document_No,
                                                                                                                         AdvancedInvInformationAD_LQ.Buy_from_Vendor_No,
                                                                                                                         GetVendorName(AdvancedInvInformationAD_LQ.Buy_from_Vendor_No));

                    InsertDateInformation(AdvancedInventoryInformation_RTT, AdvancedInvInformationAD_LQ.Expected_Receipt_Date);
                    InsertQuantityInformation(AdvancedInventoryInformation_RTT);
                    AdvancedInventoryInformation_RTT.Insert();
                end;
            end;
        end;
    end;

    [Scope('OnPrem')]
    procedure InsertProductionOutput(var AdvancedInventoryInformation_RTT: Record "BET FN Advanced Inventory Info" temporary; var NextEntryNo_R: Integer; Item_PT: Record Item; GroupLocations_P: Boolean): Boolean
    var
        Location_LT: Record Location;
    begin
        if GroupLocations_P then begin

            //### mit Lagerortgruppierung: je Lagerort einen separaten Block bilden
            Location_LT.Reset();
            if LocationFilter_G <> '' then
                Location_LT.SetFilter(Code, LocationFilter_G);

            if Location_LT.FindSet() then begin
                repeat
                    InsertProductionOutputDetail(AdvancedInventoryInformation_RTT, NextEntryNo_R, Item_PT, Location_LT.Code);
                until Location_LT.Next() = 0;
            end;
        end else begin
            //### ohne Lagerortgruppierung:
            InsertProductionOutputDetail(AdvancedInventoryInformation_RTT, NextEntryNo_R, Item_PT, LocationFilter_G);
        end;
    end;

    local procedure InsertProductionOutputDetail(var AdvancedInventoryInformation_RTT: Record "BET FN Advanced Inventory Info" temporary; var NextEntryNo_R: Integer; Item_PT: Record Item; LocationFilter_P: Text[100])
    var
        AdvancedInvInformationPRO_LQ: Query "BET FN Advanced Invt Info PRO";
        xDocumentNo_L: Code[20];
        xDate_L: Date;
        ProdOutputTxt: Label '%1 - Prod.Output %2 - %3 - %4', Comment = '%1, %2, %3, %4';
    begin
        //### Detailzeilen FA Zugang:
        if CheckIfProductionOutputQuantityExist(LocationFilter_P,
                                                TempAdvancedInventoryInformation_GTT."Item No.",
                                                TempAdvancedInventoryInformation_GTT.Colour,
                                                TempAdvancedInventoryInformation_GTT."Size Run") then begin
            AdvancedInvInformationPRO_LQ.SetFilter(Location_Code_Filter, LocationFilter_P);
            AdvancedInvInformationPRO_LQ.SetRange(ItemNo_Filter, TempAdvancedInventoryInformation_GTT."Item No.");
            AdvancedInvInformationPRO_LQ.SetRange(Colour_Filter, TempAdvancedInventoryInformation_GTT.Colour);
            AdvancedInvInformationPRO_LQ.SetRange(Size_Run_Filter, TempAdvancedInventoryInformation_GTT."Size Run");
            AdvancedInvInformationPRO_LQ.SetFilter(RemainingQtyBase_Filter, '>0');
            AdvancedInvInformationPRO_LQ.Open();

            while AdvancedInvInformationPRO_LQ.Read() do begin
                if (xDocumentNo_L <> AdvancedInvInformationPRO_LQ.Prod_Order_No)
                  or (xDate_L <> AdvancedInvInformationPRO_LQ.Due_Date) then begin
                    xDocumentNo_L := AdvancedInvInformationPRO_LQ.Prod_Order_No;
                    xDate_L := AdvancedInvInformationPRO_LQ.Due_Date;

                    AdvancedInventoryInformation_RTT.Init();
                    AdvancedInventoryInformation_RTT := TempAdvancedInventoryInformation_GTT;
                    AdvancedInventoryInformation_RTT."Entry No." := NextEntryNo_R;
                    NextEntryNo_R += 1;
                    AdvancedInventoryInformation_RTT."Line Type" := AdvancedInventoryInformation_RTT."Line Type"::"Production Output Detail";
                    AdvancedInventoryInformation_RTT."Line Type 2" := AdvancedInventoryInformation_RTT."Line Type 2"::Detail;
                    AdvancedInventoryInformation_RTT.Indentation := GetIndentationDetailLines();
                    AdvancedInventoryInformation_RTT."Item No." := Item_PT."No.";
                    AdvancedInventoryInformation_RTT."Vendor No." := Item_PT."Vendor No.";
                    AdvancedInventoryInformation_RTT."Item No. 2" := Item_PT."No. 2";
                    AdvancedInventoryInformation_RTT."Location Code" := AdvancedInvInformationPRO_LQ.Location_Code;
                    AdvancedInventoryInformation_RTT."Document No." := AdvancedInvInformationPRO_LQ.Prod_Order_No;
                    AdvancedInventoryInformation_RTT."Activity Date" := AdvancedInvInformationPRO_LQ.Due_Date;
                    AdvancedInventoryInformation_RTT.Text := SetTextIndentation(AdvancedInventoryInformation_RTT.Indentation) + StrSubstNo(ProdOutputTxt,
                                                                                                                         '',
                                                                                                                         AdvancedInvInformationPRO_LQ.Prod_Order_No,
                                                                                                                         '',
                                                                                                                         GetVendorName(''));

                    InsertDateInformation(AdvancedInventoryInformation_RTT, AdvancedInvInformationPRO_LQ.Due_Date);
                    InsertQuantityInformation(AdvancedInventoryInformation_RTT);
                    AdvancedInventoryInformation_RTT.Insert();
                end;
            end;
        end;
    end;

    [Scope('OnPrem')]
    procedure InsertProductionConsumption(var AdvancedInventoryInformation_RTT: Record "BET FN Advanced Inventory Info" temporary; var NextEntryNo_R: Integer; Item_PT: Record Item; GroupLocations_P: Boolean): Boolean
    var
        Location_LT: Record Location;
    begin
        if GroupLocations_P then begin

            //### mit Lagerortgruppierung: je Lagerort einen separaten Block bilden
            Location_LT.Reset();
            if LocationFilter_G <> '' then
                Location_LT.SetFilter(Code, LocationFilter_G);

            if Location_LT.FindSet() then begin
                repeat
                    InsertProductionConsumptionDetail(AdvancedInventoryInformation_RTT, NextEntryNo_R, Item_PT, Location_LT.Code);
                until Location_LT.Next() = 0;
            end;
        end else begin
            //### ohne Lagerortgruppierung:
            InsertProductionConsumptionDetail(AdvancedInventoryInformation_RTT, NextEntryNo_R, Item_PT, LocationFilter_G);
        end;
    end;

    local procedure InsertProductionConsumptionDetail(var AdvancedInventoryInformation_RTT: Record "BET FN Advanced Inventory Info" temporary; var NextEntryNo_R: Integer; Item_PT: Record Item; LocationFilter_P: Text[100])
    var
        AdvancedInvInformationPRL_LQ: Query "BET FN Advanced Invt Info PRL";
        xDocumentNo_L: Code[20];
        xDate_L: Date;
        ProdOutputTxt: Label '%1 - Prod.Output %2 - %3 - %4', Comment = '%1, %2, %3, %4';
    begin
        //### Detailzeilen FA Verbrauch:
        if CheckIfProductionConsumptionQuantityExist(LocationFilter_P,
                                                      TempAdvancedInventoryInformation_GTT."Item No.",
                                                      TempAdvancedInventoryInformation_GTT.Colour,
                                                      TempAdvancedInventoryInformation_GTT."Size Run") then begin
            AdvancedInvInformationPRL_LQ.SetFilter(Location_Code_Filter, LocationFilter_P);
            AdvancedInvInformationPRL_LQ.SetRange(ItemNo_Filter, TempAdvancedInventoryInformation_GTT."Item No.");
            AdvancedInvInformationPRL_LQ.SetRange(Colour_Filter, TempAdvancedInventoryInformation_GTT.Colour);
            AdvancedInvInformationPRL_LQ.SetRange(Size_Run_Filter, TempAdvancedInventoryInformation_GTT."Size Run");
            AdvancedInvInformationPRL_LQ.SetFilter(RemainingQtyBase_Filter, '>0');
            AdvancedInvInformationPRL_LQ.Open();

            while AdvancedInvInformationPRL_LQ.Read() do begin
                if (xDocumentNo_L <> AdvancedInvInformationPRL_LQ.Prod_Order_No)
                  or (xDate_L <> AdvancedInvInformationPRL_LQ.Due_Date) then begin
                    xDocumentNo_L := AdvancedInvInformationPRL_LQ.Prod_Order_No;
                    xDate_L := AdvancedInvInformationPRL_LQ.Due_Date;

                    AdvancedInventoryInformation_RTT.Init();
                    AdvancedInventoryInformation_RTT := TempAdvancedInventoryInformation_GTT;
                    AdvancedInventoryInformation_RTT."Entry No." := NextEntryNo_R;
                    NextEntryNo_R += 1;
                    AdvancedInventoryInformation_RTT."Line Type" := AdvancedInventoryInformation_RTT."Line Type"::"Production Consumption Detail";
                    AdvancedInventoryInformation_RTT."Line Type 2" := AdvancedInventoryInformation_RTT."Line Type 2"::Detail;
                    AdvancedInventoryInformation_RTT.Indentation := GetIndentationDetailLines();
                    AdvancedInventoryInformation_RTT."Item No." := Item_PT."No.";
                    AdvancedInventoryInformation_RTT."Vendor No." := Item_PT."Vendor No.";
                    AdvancedInventoryInformation_RTT."Item No. 2" := Item_PT."No. 2";
                    AdvancedInventoryInformation_RTT."Location Code" := AdvancedInvInformationPRL_LQ.Location_Code;
                    AdvancedInventoryInformation_RTT."Document No." := AdvancedInvInformationPRL_LQ.Prod_Order_No;
                    AdvancedInventoryInformation_RTT."Activity Date" := AdvancedInvInformationPRL_LQ.Due_Date;
                    AdvancedInventoryInformation_RTT.Text := SetTextIndentation(AdvancedInventoryInformation_RTT.Indentation) + StrSubstNo(ProdOutputTxt,
                                                                                                                         '',
                                                                                                                         AdvancedInvInformationPRL_LQ.Prod_Order_No,
                                                                                                                         '',
                                                                                                                         GetVendorName(''));

                    InsertDateInformation(AdvancedInventoryInformation_RTT, AdvancedInvInformationPRL_LQ.Due_Date);
                    InsertQuantityInformation(AdvancedInventoryInformation_RTT);
                    AdvancedInventoryInformation_RTT.Insert();
                end;
            end;
        end;
    end;

    local procedure InsertAssemblyConsumptionLines(var AdvancedInventoryInformation_RTT: Record "BET FN Advanced Inventory Info" temporary; var NextEntryNo_R: Integer; Item_PT: Record Item; GroupLocations_P: Boolean): Boolean
    var
        Location_LT: Record Location;
    begin
        //Assembly Lines
        if GroupLocations_P then begin
            //### mit Lagerortgruppierung: je Lagerort einen separaten Block bilden
            Location_LT.Reset();
            if LocationFilter_G <> '' then
                Location_LT.SetFilter(Code, LocationFilter_G);

            if Location_LT.FindSet() then begin
                repeat
                    InsertAssemblyConsumptionLinesDetail(AdvancedInventoryInformation_RTT, NextEntryNo_R, Item_PT, Location_LT.Code);
                until Location_LT.Next() = 0;
            end;
        end else begin
            //### ohne Lagerortgruppierung:
            InsertAssemblyConsumptionLinesDetail(AdvancedInventoryInformation_RTT, NextEntryNo_R, Item_PT, LocationFilter_G);
        end;
    end;

    local procedure InsertAssemblyConsumptionLinesDetail(var AdvancedInventoryInformation_RTT: Record "BET FN Advanced Inventory Info" temporary; var NextEntryNo_R: Integer; Item_PT: Record Item; LocationFilter_P: Text[100])
    var
        AdvancedInvInformationAC_LQ: Query "BET FN Advanced Invt Info AC";
        xDocumentNo_L: Code[20];
        AssemblyConsumptionTxt: Label '%1 - Assembly comsumption', Comment = '%1';
    begin
        //### Montageverbrauch Detailzeilen

        if CheckIfAssemblyConsumptionQuantityExist(LocationFilter_P,
                                                  TempAdvancedInventoryInformation_GTT."Item No.",
                                                  TempAdvancedInventoryInformation_GTT.Colour,
                                                  TempAdvancedInventoryInformation_GTT."Size Run") then begin
            AdvancedInvInformationAC_LQ.SetFilter(Location_Code_Filter, LocationFilter_P);
            AdvancedInvInformationAC_LQ.SetRange(No_Filter, TempAdvancedInventoryInformation_GTT."Item No.");
            AdvancedInvInformationAC_LQ.SetRange(Colour_Filter, TempAdvancedInventoryInformation_GTT.Colour);
            AdvancedInvInformationAC_LQ.SetRange(Size_Run_Filter, TempAdvancedInventoryInformation_GTT."Size Run");
            AdvancedInvInformationAC_LQ.SetFilter(Remaining_Quantity_Filter, '>0');
            AdvancedInvInformationAC_LQ.Open();
            while AdvancedInvInformationAC_LQ.Read() do begin
                if (xDocumentNo_L <> AdvancedInvInformationAC_LQ.Document_No) then begin
                    xDocumentNo_L := AdvancedInvInformationAC_LQ.Document_No;

                    //### Montagedetails
                    AdvancedInventoryInformation_RTT.Init();
                    AdvancedInventoryInformation_RTT := TempAdvancedInventoryInformation_GTT;
                    AdvancedInventoryInformation_RTT."Entry No." := NextEntryNo_R;
                    NextEntryNo_R += 1;
                    AdvancedInventoryInformation_RTT."Line Type" := AdvancedInventoryInformation_RTT."Line Type"::"Assembly Cons. Detail";
                    AdvancedInventoryInformation_RTT."Line Type 2" := AdvancedInventoryInformation_RTT."Line Type 2"::Detail;
                    AdvancedInventoryInformation_RTT.Indentation := GetIndentationDetailLines();
                    AdvancedInventoryInformation_RTT."Item No." := Item_PT."No.";
                    AdvancedInventoryInformation_RTT."Vendor No." := Item_PT."Vendor No.";
                    AdvancedInventoryInformation_RTT."Item No. 2" := Item_PT."No. 2";
                    AdvancedInventoryInformation_RTT."Location Code" := AdvancedInvInformationAC_LQ.Location_Code;
                    AdvancedInventoryInformation_RTT."Document No." := AdvancedInvInformationAC_LQ.Document_No;

                    AdvancedInventoryInformation_RTT."Activity Date" := AdvancedInvInformationAC_LQ.Due_Date;
                    AdvancedInventoryInformation_RTT.Text := SetTextIndentation(AdvancedInventoryInformation_RTT.Indentation)
                                                               + StrSubstNo(AssemblyConsumptionTxt, AdvancedInvInformationAC_LQ.Document_No);

                    InsertDateInformation(AdvancedInventoryInformation_RTT, AdvancedInvInformationAC_LQ.Due_Date);

                    InsertQuantityInformation(AdvancedInventoryInformation_RTT);
                    AdvancedInventoryInformation_RTT.Insert();
                end;
            end;
        end;
    end;

    [Scope('OnPrem')]
    procedure InsertAssemblyOutputLines(var AdvancedInventoryInformation_RTT: Record "BET FN Advanced Inventory Info" temporary; var NextEntryNo_R: Integer; Item_PT: Record Item; GroupLocations_P: Boolean): Boolean
    var
        Location_LT: Record Location;
    begin
        //Assembly Header

        if GroupLocations_P then begin

            //### mit Lagerortgruppierung: je Lagerort einen separaten Block bilden
            Location_LT.Reset();
            if LocationFilter_G <> '' then
                Location_LT.SetFilter(Code, LocationFilter_G);

            if Location_LT.FindSet() then begin
                repeat
                    InsertAssemblyOutputLinesDetail(AdvancedInventoryInformation_RTT, NextEntryNo_R, Item_PT, Location_LT.Code);
                until Location_LT.Next() = 0;
            end;
        end else begin
            //### ohne Lagerortgruppierung:
            InsertAssemblyOutputLinesDetail(AdvancedInventoryInformation_RTT, NextEntryNo_R, Item_PT, LocationFilter_G);
        end;
    end;

    local procedure InsertAssemblyOutputLinesDetail(var AdvancedInventoryInformation_RTT: Record "BET FN Advanced Inventory Info" temporary; var NextEntryNo_R: Integer; Item_PT: Record Item; LocationFilter_P: Text[100])
    var
        AdvancedInvInformationAO_LQ: Query "BET FN Advanced Invt Info AO";
        xDocumentNo_L: Code[20];
        xDate_L: Date;
        AssemblyOutputTxt: Label '%1 - Assembly Output', Comment = '%1';
    begin
        //### Montagezugänge

        if CheckIfAssemblyOutputQuantityExist(LocationFilter_P,
                                              TempAdvancedInventoryInformation_GTT."Item No.",
                                              TempAdvancedInventoryInformation_GTT.Colour,
                                              TempAdvancedInventoryInformation_GTT."Size Run") then begin
            AdvancedInvInformationAO_LQ.SetFilter(Location_Code_Filter, LocationFilter_P);
            AdvancedInvInformationAO_LQ.SetRange(ItemNo_Filter, TempAdvancedInventoryInformation_GTT."Item No.");
            AdvancedInvInformationAO_LQ.SetRange(Colour_Filter, TempAdvancedInventoryInformation_GTT.Colour);
            AdvancedInvInformationAO_LQ.SetRange(Size_Run_Filter, TempAdvancedInventoryInformation_GTT."Size Run");
            AdvancedInvInformationAO_LQ.SetFilter(Remaining_Quantity_Filter, '>0');
            AdvancedInvInformationAO_LQ.Open();

            while AdvancedInvInformationAO_LQ.Read() do begin

                if (xDocumentNo_L <> AdvancedInvInformationAO_LQ.Document_No)
                  or (xDate_L <> AdvancedInvInformationAO_LQ.Due_Date) then begin
                    xDocumentNo_L := AdvancedInvInformationAO_LQ.Document_No;
                    xDate_L := AdvancedInvInformationAO_LQ.Due_Date;

                    AdvancedInventoryInformation_RTT.Init();
                    AdvancedInventoryInformation_RTT := TempAdvancedInventoryInformation_GTT;
                    AdvancedInventoryInformation_RTT."Entry No." := NextEntryNo_R;
                    NextEntryNo_R += 1;
                    AdvancedInventoryInformation_RTT."Line Type" := AdvancedInventoryInformation_RTT."Line Type"::"Assembly Output Detail";
                    AdvancedInventoryInformation_RTT."Line Type 2" := AdvancedInventoryInformation_RTT."Line Type 2"::Detail;
                    AdvancedInventoryInformation_RTT.Indentation := GetIndentationDetailLines();
                    AdvancedInventoryInformation_RTT."Item No." := Item_PT."No.";
                    AdvancedInventoryInformation_RTT."Vendor No." := Item_PT."Vendor No."; //BEDAV SCH BL 15.01.2016
                    AdvancedInventoryInformation_RTT."Item No. 2" := Item_PT."No. 2";
                    AdvancedInventoryInformation_RTT."Location Code" := AdvancedInvInformationAO_LQ.Location_Code;
                    AdvancedInventoryInformation_RTT."Document No." := AdvancedInvInformationAO_LQ.Document_No;
                    AdvancedInventoryInformation_RTT."Activity Date" := AdvancedInvInformationAO_LQ.Due_Date;
                    AdvancedInventoryInformation_RTT.Text := SetTextIndentation(AdvancedInventoryInformation_RTT.Indentation)
                                                               + StrSubstNo(AssemblyOutputTxt, AdvancedInvInformationAO_LQ.Document_No);

                    InsertDateInformation(AdvancedInventoryInformation_RTT, AdvancedInvInformationAO_LQ.Due_Date);
                    InsertQuantityInformation(AdvancedInventoryInformation_RTT);
                    AdvancedInventoryInformation_RTT.Insert();
                end;
            end;
        end;
    end;

    local procedure InsertTransferShipmentLines(var AdvancedInventoryInformation_RTT: Record "BET FN Advanced Inventory Info" temporary; var NextEntryNo_R: Integer; Item_PT: Record Item; GroupLocations_P: Boolean): Boolean
    var
        Location_LT: Record Location;
    begin
        //Umlagerungsausgänge

        if GroupLocations_P then begin

            //### mit Lagerortgruppierung: je Lagerort einen separaten Block bilden
            Location_LT.Reset();
            if LocationFilter_G <> '' then
                Location_LT.SetFilter(Code, LocationFilter_G);

            if Location_LT.FindSet() then begin
                repeat
                    InsertTransferShipmentLinesDetail(AdvancedInventoryInformation_RTT, NextEntryNo_R, Item_PT, Location_LT.Code);
                until Location_LT.Next() = 0;
            end;
        end else begin
            //### ohne Lagerortgruppierung:
            InsertTransferShipmentLinesDetail(AdvancedInventoryInformation_RTT, NextEntryNo_R, Item_PT, LocationFilter_G);
        end;
    end;

    local procedure InsertTransferShipmentLinesDetail(var AdvancedInventoryInformation_RTT: Record "BET FN Advanced Inventory Info" temporary; var NextEntryNo_R: Integer; Item_PT: Record Item; LocationFilter_P: Text[100])
    var
        AdvancedInvInformationTR_LQ: Query "BET FN Advanced Invt Info TR";
        xDocumentNo_L: Code[20];
        xDate_L: Date;
        TransferShipmentTxt: Label '%1 - Transfer Shipment', Comment = '%1';
    begin
        //### Funktion erstellt nur Detailzeilen (mit KW und Belegnummern); die Summenzeilen werden erst später eingefügt
        if CheckIfTransferShipmentQuantityExist(LocationFilter_P,
                                                TempAdvancedInventoryInformation_GTT."Item No.",
                                                TempAdvancedInventoryInformation_GTT.Colour,
                                                TempAdvancedInventoryInformation_GTT."Size Run") then begin
            AdvancedInvInformationTR_LQ.SetFilter(From_Location_Filter, LocationFilter_P);
            AdvancedInvInformationTR_LQ.SetRange(ItemNo_Filter, TempAdvancedInventoryInformation_GTT."Item No.");
            AdvancedInvInformationTR_LQ.SetRange(Colour_Filter, TempAdvancedInventoryInformation_GTT.Colour);
            AdvancedInvInformationTR_LQ.SetRange(Size_Run_Filter, TempAdvancedInventoryInformation_GTT."Size Run");
            AdvancedInvInformationTR_LQ.SetFilter(Outstanding_Quantity_Filter, '>0');
            AdvancedInvInformationTR_LQ.Open();

            while AdvancedInvInformationTR_LQ.Read() do begin

                if (xDocumentNo_L <> AdvancedInvInformationTR_LQ.Document_No)
                  or (xDate_L <> AdvancedInvInformationTR_LQ.Shipment_Date) then begin
                    xDocumentNo_L := AdvancedInvInformationTR_LQ.Document_No;
                    xDate_L := AdvancedInvInformationTR_LQ.Shipment_Date;

                    //### Detailzeilen (Belege):
                    AdvancedInventoryInformation_RTT.Init();
                    AdvancedInventoryInformation_RTT := TempAdvancedInventoryInformation_GTT;
                    AdvancedInventoryInformation_RTT."Entry No." := NextEntryNo_R;
                    NextEntryNo_R += 1;
                    AdvancedInventoryInformation_RTT."Line Type" := AdvancedInventoryInformation_RTT."Line Type"::"Transfer Shipment Detail";
                    AdvancedInventoryInformation_RTT."Line Type 2" := AdvancedInventoryInformation_RTT."Line Type 2"::Detail;
                    AdvancedInventoryInformation_RTT.Indentation := GetIndentationDetailLines();
                    AdvancedInventoryInformation_RTT."Item No." := Item_PT."No.";
                    AdvancedInventoryInformation_RTT."Vendor No." := Item_PT."Vendor No."; //BEDAV SCH BL 15.01.2016
                    AdvancedInventoryInformation_RTT."Item No. 2" := Item_PT."No. 2";
                    AdvancedInventoryInformation_RTT."Location Code" := AdvancedInvInformationTR_LQ.Transfer_from_Code;
                    AdvancedInventoryInformation_RTT."Document No." := AdvancedInvInformationTR_LQ.Document_No;
                    AdvancedInventoryInformation_RTT."Activity Date" := AdvancedInvInformationTR_LQ.Shipment_Date;
                    AdvancedInventoryInformation_RTT.Text := SetTextIndentation(AdvancedInventoryInformation_RTT.Indentation)
                                                             + StrSubstNo(TransferShipmentTxt, AdvancedInvInformationTR_LQ.Document_No);
                    InsertDateInformation(AdvancedInventoryInformation_RTT, AdvancedInvInformationTR_LQ.Shipment_Date);
                    InsertQuantityInformation(AdvancedInventoryInformation_RTT);
                    AdvancedInventoryInformation_RTT.Insert();
                end;
            end;
        end;
    end;

    local procedure InsertTransferReceiptLines(var AdvancedInventoryInformation_RTT: Record "BET FN Advanced Inventory Info" temporary; var NextEntryNo_R: Integer; Item_PT: Record Item; GroupLocations_P: Boolean): Boolean
    var
        Location_LT: Record Location;
    begin
        //Umlagerungseingänge

        if GroupLocations_P then begin

            //### mit Lagerortgruppierung: je Lagerort einen separaten Block bilden
            Location_LT.Reset();
            if LocationFilter_G <> '' then
                Location_LT.SetFilter(Code, LocationFilter_G);

            if Location_LT.FindSet() then begin
                repeat
                    InsertTransferReceiptLinesDetail(AdvancedInventoryInformation_RTT, NextEntryNo_R, Item_PT, Location_LT.Code);
                until Location_LT.Next() = 0;
            end;
        end else begin
            //### ohne Lagerortgruppierung:
            InsertTransferReceiptLinesDetail(AdvancedInventoryInformation_RTT, NextEntryNo_R, Item_PT, LocationFilter_G);
        end;
    end;

    local procedure InsertTransferReceiptLinesDetail(var AdvancedInventoryInformation_RTT: Record "BET FN Advanced Inventory Info" temporary; var NextEntryNo_R: Integer; Item_PT: Record Item; LocationFilter_P: Text[100])
    var
        AdvancedInvInformationTR_LQ: Query "BET FN Advanced Invt Info TR";
        xDocumentNo_L: Code[20];
        xDate_L: Date;
        TransferReceiptTxt: Label '%1 - Transfer Receipt', Comment = '%1';
    begin
        //### Funktion erstellt nur Detailzeilen (mit KW und Belegnummern);
        if CheckIfTransferReceiptQuantityExist(LocationFilter_P,
                                               TempAdvancedInventoryInformation_GTT."Item No.",
                                               TempAdvancedInventoryInformation_GTT.Colour,
                                               TempAdvancedInventoryInformation_GTT."Size Run") then begin
            AdvancedInvInformationTR_LQ.SetFilter(To_Location_Filter, LocationFilter_P);
            AdvancedInvInformationTR_LQ.SetRange(ItemNo_Filter, TempAdvancedInventoryInformation_GTT."Item No.");
            AdvancedInvInformationTR_LQ.SetRange(Colour_Filter, TempAdvancedInventoryInformation_GTT.Colour);
            AdvancedInvInformationTR_LQ.SetRange(Size_Run_Filter, TempAdvancedInventoryInformation_GTT."Size Run");
            AdvancedInvInformationTR_LQ.SetFilter(Outstanding_Quantity_Filter, '>0');
            AdvancedInvInformationTR_LQ.Open();

            while AdvancedInvInformationTR_LQ.Read() do begin

                if (xDocumentNo_L <> AdvancedInvInformationTR_LQ.Document_No)
                  or (xDate_L <> AdvancedInvInformationTR_LQ.Shipment_Date) then begin //### BEDAV SCH ASH 160413

                    xDocumentNo_L := AdvancedInvInformationTR_LQ.Document_No;
                    xDate_L := AdvancedInvInformationTR_LQ.Shipment_Date;                 //### BEDAV SCH ASH 160413

                    //### Detailzeilen (Belege):
                    AdvancedInventoryInformation_RTT.Init();
                    AdvancedInventoryInformation_RTT := TempAdvancedInventoryInformation_GTT;
                    AdvancedInventoryInformation_RTT."Entry No." := NextEntryNo_R;
                    NextEntryNo_R += 1;
                    AdvancedInventoryInformation_RTT."Line Type" := AdvancedInventoryInformation_RTT."Line Type"::"Transfer Receipt Detail";
                    AdvancedInventoryInformation_RTT."Line Type 2" := AdvancedInventoryInformation_RTT."Line Type 2"::Detail;
                    AdvancedInventoryInformation_RTT.Indentation := GetIndentationDetailLines();
                    AdvancedInventoryInformation_RTT."Item No." := Item_PT."No.";
                    AdvancedInventoryInformation_RTT."Vendor No." := Item_PT."Vendor No."; //BEDAV SCH BL 15.01.2016
                    AdvancedInventoryInformation_RTT."Item No. 2" := Item_PT."No. 2";
                    AdvancedInventoryInformation_RTT."Location Code" := AdvancedInvInformationTR_LQ.Transfer_to_Code;
                    AdvancedInventoryInformation_RTT."Document No." := AdvancedInvInformationTR_LQ.Document_No;
                    AdvancedInventoryInformation_RTT."Activity Date" := AdvancedInvInformationTR_LQ.Shipment_Date;
                    AdvancedInventoryInformation_RTT.Text := SetTextIndentation(AdvancedInventoryInformation_RTT.Indentation)
                                                             + StrSubstNo(TransferReceiptTxt, AdvancedInvInformationTR_LQ.Document_No);
                    InsertDateInformation(AdvancedInventoryInformation_RTT, AdvancedInvInformationTR_LQ.Shipment_Date);
                    InsertQuantityInformation(AdvancedInventoryInformation_RTT);
                    AdvancedInventoryInformation_RTT.Insert();
                end;
            end;
        end;
    end;

    [Scope('OnPrem')]
    procedure InsertEmptyLine(var AdvancedInventoryInformation_RTT: Record "BET FN Advanced Inventory Info" temporary; var NextEntryNo_R: Integer; Indented_P: Boolean)
    // var
    // Hyphen1Txt: Label '----------';
    // Hyphen2Txt: Label '------------------------';
    begin
        exit;   //### BEDAV SCH ASH 151210 : deaktiviert

        // AdvancedInventoryInformation_RTT.Init();
        // AdvancedInventoryInformation_RTT."Entry No." := NextEntryNo_R;
        // NextEntryNo_R += 1;
        // AdvancedInventoryInformation_RTT."Line Type" := AdvancedInventoryInformation_RTT."Line Type"::Separator;
        // AdvancedInventoryInformation_RTT."Item No." := SetTextIndentation(AdvancedInventoryInformation_RTT.Indentation) + Hyphen1Txt;
        // AdvancedInventoryInformation_RTT."Item Description" := SetTextIndentation(AdvancedInventoryInformation_RTT.Indentation) + Hyphen1Txt;
        // AdvancedInventoryInformation_RTT.Colour := SetTextIndentation(AdvancedInventoryInformation_RTT.Indentation) + Hyphen1Txt;
        // AdvancedInventoryInformation_RTT."Colour Text" := SetTextIndentation(AdvancedInventoryInformation_RTT.Indentation) + Hyphen1Txt;
        // AdvancedInventoryInformation_RTT."Size Run" := SetTextIndentation(AdvancedInventoryInformation_RTT.Indentation) + Hyphen1Txt;
        // AdvancedInventoryInformation_RTT."Item Layout" := SetTextIndentation(AdvancedInventoryInformation_RTT.Indentation) + Hyphen1Txt;

        // AdvancedInventoryInformation_RTT."Document No." := SetTextIndentation(AdvancedInventoryInformation_RTT.Indentation) + Hyphen1Txt;
        // AdvancedInventoryInformation_RTT."Location Code" := SetTextIndentation(AdvancedInventoryInformation_RTT.Indentation) + Hyphen1Txt;

        // if Indented_P then begin
        //     AdvancedInventoryInformation_RTT.Indentation := 1;
        // end;
        // AdvancedInventoryInformation_RTT.Text := SetTextIndentation(AdvancedInventoryInformation_RTT.Indentation) + Hyphen2Txt;
        // AdvancedInventoryInformation_RTT."Total Quantity" := Hyphen1Txt;
        // AdvancedInventoryInformation_RTT."Value 1" := Hyphen1Txt;
        // AdvancedInventoryInformation_RTT."Value 2" := Hyphen1Txt;
        // AdvancedInventoryInformation_RTT."Value 3" := Hyphen1Txt;
        // AdvancedInventoryInformation_RTT."Value 4" := Hyphen1Txt;
        // AdvancedInventoryInformation_RTT."Value 5" := Hyphen1Txt;
        // AdvancedInventoryInformation_RTT."Value 6" := Hyphen1Txt;
        // AdvancedInventoryInformation_RTT."Value 7" := Hyphen1Txt;
        // AdvancedInventoryInformation_RTT."Value 8" := Hyphen1Txt;
        // AdvancedInventoryInformation_RTT."Value 9" := Hyphen1Txt;
        // AdvancedInventoryInformation_RTT."Value 10" := Hyphen1Txt;
        // AdvancedInventoryInformation_RTT."Value 11" := Hyphen1Txt;
        // AdvancedInventoryInformation_RTT."Value 12" := Hyphen1Txt;
        // AdvancedInventoryInformation_RTT."Value 13" := Hyphen1Txt;
        // AdvancedInventoryInformation_RTT."Value 14" := Hyphen1Txt;
        // AdvancedInventoryInformation_RTT."Value 15" := Hyphen1Txt;
        // AdvancedInventoryInformation_RTT."Value 16" := Hyphen1Txt;
        // AdvancedInventoryInformation_RTT."Value 17" := Hyphen1Txt;
        // AdvancedInventoryInformation_RTT."Value 18" := Hyphen1Txt;
        // AdvancedInventoryInformation_RTT."Value 19" := Hyphen1Txt;
        // AdvancedInventoryInformation_RTT."Value 20" := Hyphen1Txt;

        // //FN ROP 13.06.18...
        // AdvancedInventoryInformation_RTT."Value 21" := Hyphen1Txt;
        // AdvancedInventoryInformation_RTT."Value 22" := Hyphen1Txt;
        // AdvancedInventoryInformation_RTT."Value 23" := Hyphen1Txt;
        // AdvancedInventoryInformation_RTT."Value 24" := Hyphen1Txt;
        // AdvancedInventoryInformation_RTT."Value 25" := Hyphen1Txt;
        // AdvancedInventoryInformation_RTT."Value 26" := Hyphen1Txt;
        // AdvancedInventoryInformation_RTT."Value 27" := Hyphen1Txt;
        // AdvancedInventoryInformation_RTT."Value 28" := Hyphen1Txt;
        // AdvancedInventoryInformation_RTT."Value 29" := Hyphen1Txt;
        // AdvancedInventoryInformation_RTT."Value 30" := Hyphen1Txt;
        // AdvancedInventoryInformation_RTT."Value 31" := Hyphen1Txt;
        // AdvancedInventoryInformation_RTT."Value 32" := Hyphen1Txt;
        // AdvancedInventoryInformation_RTT."Value 33" := Hyphen1Txt;
        // AdvancedInventoryInformation_RTT."Value 34" := Hyphen1Txt;
        // AdvancedInventoryInformation_RTT."Value 35" := Hyphen1Txt;
        // AdvancedInventoryInformation_RTT."Value 36" := Hyphen1Txt;
        // AdvancedInventoryInformation_RTT."Value 37" := Hyphen1Txt;
        // AdvancedInventoryInformation_RTT."Value 38" := Hyphen1Txt;
        // AdvancedInventoryInformation_RTT."Value 39" := Hyphen1Txt;
        // AdvancedInventoryInformation_RTT."Value 40" := Hyphen1Txt;
        // // ...FN ROP 13.06.18

        // AdvancedInventoryInformation_RTT."Line Type 2" := AdvancedInventoryInformation_RTT."Line Type 2"::Separator;

        // AdvancedInventoryInformation_RTT.Insert();
    end;

    [Scope('OnPrem')]
    procedure InsertVariants(var AdvancedInventoryInformation_RTT: Record "BET FN Advanced Inventory Info" temporary; var ItemVariant_PTT: Record "Item Variant")
    var
        RecordRef_LRR: RecordRef;
        FieldRef_LFR: FieldRef;
        FieldCounter_L: Integer;
    begin
        ItemVariant_PTT.Reset();
        ItemVariant_PTT.SetCurrentKey("Item No.", "BET FN Colour", "BET FN Size Run", "BET FN Sequence Size");
        if ItemVariant_PTT.FindSet() then begin
            RecordRef_LRR.GetTable(AdvancedInventoryInformation_RTT);
            FieldCounter_L := 1;
            repeat

                //FN ROP 13.06.18...
                FieldRef_LFR := RecordRef_LRR.Field((TempAdvancedInventoryInformation_GTT.FieldNo("Variant 1") - 1) + FieldCounter_L);
                //statt:FieldRef_LFR := RecordRef_LRR.Field(100 + FieldCounter_L);
                // ...FN ROP 13.06.18

                FieldRef_LFR.Value(ItemVariant_PTT.Code);
                FieldCounter_L := FieldCounter_L + 1;

            //FN ROP 13.06.18...
            until (ItemVariant_PTT.Next() = 0) or (FieldCounter_L > 40);
            //statt:until (ItemVariant_PTT.Next() = 0) OR (FieldCounter_L = 20);//An dieser Stelle wäre =21 oder >20 richtig
            // ...FN ROP 13.06.18

            RecordRef_LRR.SetTable(AdvancedInventoryInformation_RTT);
        end;
    end;

    [Scope('OnPrem')]
    procedure InsertDateInformation(var AdvancedInventoryInformation_RTT: Record "BET FN Advanced Inventory Info" temporary; Date_P: Date)
    var
        NewDate_L: Date;
    begin
        if Date_P <> 0D then begin
            AdvancedInventoryInformation_RTT."From Date" := CalcDate('<-CW>', Date_P);
            AdvancedInventoryInformation_RTT."To Date" := CalcDate('<CW>', Date_P);
            AdvancedInventoryInformation_RTT."Calendar Week" := Date2DWY(Date_P, 2);
            AdvancedInventoryInformation_RTT."Calendar Year" := Date2DWY(Date_P, 3);

            //### KW-Gruppierung für Sortierung (alte Belege müssen in kommender KW angezeigt werden):
            if WorkDate() <= Date_P then begin
                //### Belegdatum liegt in Zukunft: normale Einsortierung in die KW:
                AdvancedInventoryInformation_RTT."Calendar Week Sorting" := AdvancedInventoryInformation_RTT."Calendar Week";
                AdvancedInventoryInformation_RTT."Calendar Year Sorting" := AdvancedInventoryInformation_RTT."Calendar Year";
            end else begin
                //### Belegdatum liegt in Vergangenheit: Einsortierung kommende KW (Basis: WORKDATE):
                NewDate_L := CalcDate('<+CW>', WorkDate());
                AdvancedInventoryInformation_RTT."Calendar Week Sorting" := Date2DWY(NewDate_L, 2);
                AdvancedInventoryInformation_RTT."Calendar Year Sorting" := Date2DWY(NewDate_L, 3);

                //### Summenzeilen für alte Belege : alles bis Ende der akt. KW:
                AdvancedInventoryInformation_RTT."From Date" := 0D;
                AdvancedInventoryInformation_RTT."To Date" := NewDate_L;
            end;
        end else begin
            AdvancedInventoryInformation_RTT."From Date" := Date_P;
            AdvancedInventoryInformation_RTT."To Date" := Date_P;
            AdvancedInventoryInformation_RTT."Calendar Week" := 0;
            AdvancedInventoryInformation_RTT."Calendar Year" := 0;
        end;
    end;

    [Scope('OnPrem')]
    procedure InsertQuantityInformation(var AdvancedInventoryInformation_RTT: Record "BET FN Advanced Inventory Info" temporary)
    var
        RecordRef_LRR: RecordRef;
        FieldRef_LFR: FieldRef;
        Quantity_L: Decimal;
        TotalQuantity_L: Decimal;
        FieldCounter_L: Integer;
        TextVar_L: Text;
    begin
        RecordRef_LRR.GetTable(AdvancedInventoryInformation_RTT);
        FieldCounter_L := 1;
        repeat

            //FN ROP 13.06.18...
            FieldRef_LFR := RecordRef_LRR.Field((AdvancedInventoryInformation_RTT.FieldNo("Variant 1") - 1) + FieldCounter_L);
            //statt:FieldRef_LFR := RecordRef_LRR.Field(100 + FieldCounter_L);
            // ...FN ROP 13.06.18

            if Format(FieldRef_LFR.Value()) <> '' then begin

                TextVar_L := Format(FieldRef_LFR.Value());

                case AdvancedInventoryInformation_RTT."Line Type" of
                    AdvancedInventoryInformation_RTT."Line Type"::Inventory:
                        begin
                            CalculateInventory(LocationFilter_G,
                                                AdvancedInventoryInformation_RTT."Item No.",
                                                Format(FieldRef_LFR.Value()),
                                                Quantity_L);
                        end;
                    AdvancedInventoryInformation_RTT."Line Type"::Location:
                        begin
                            CalculateInventory(AdvancedInventoryInformation_RTT."Location Code",
                                                AdvancedInventoryInformation_RTT."Item No.",
                                                Format(FieldRef_LFR.Value()),
                                                Quantity_L);
                        end;
                    AdvancedInventoryInformation_RTT."Line Type"::"Sales Order":
                        begin
                            CalculateSalesQuantity(AdvancedInventoryInformation_RTT."Location Code",
                                                    '',
                                                    AdvancedInventoryInformation_RTT."Item No.",
                                                    Format(FieldRef_LFR.Value()),
                                                    AdvancedInventoryInformation_RTT."From Date",
                                                    AdvancedInventoryInformation_RTT."To Date",
                                                    Quantity_L);
                        end;
                    AdvancedInventoryInformation_RTT."Line Type"::"Sales Order Detail":
                        begin
                            CalculateSalesQuantity(AdvancedInventoryInformation_RTT."Location Code",
                                                    AdvancedInventoryInformation_RTT."Document No.",
                                                    AdvancedInventoryInformation_RTT."Item No.",
                                                    Format(FieldRef_LFR.Value()),
                                                    AdvancedInventoryInformation_RTT."From Date",
                                                    AdvancedInventoryInformation_RTT."To Date",
                                                    Quantity_L);
                        end;
                    AdvancedInventoryInformation_RTT."Line Type"::"Purchase Order":
                        begin
                            CalculatePurchaseQuantity(AdvancedInventoryInformation_RTT."Location Code",
                                                        '',
                                                        AdvancedInventoryInformation_RTT."Item No.",
                                                        Format(FieldRef_LFR.Value()),
                                                        AdvancedInventoryInformation_RTT."From Date",
                                                        AdvancedInventoryInformation_RTT."To Date",
                                                        Quantity_L);
                        end;
                    AdvancedInventoryInformation_RTT."Line Type"::"Purchase Order Detail":
                        begin
                            CalculatePurchaseQuantity(AdvancedInventoryInformation_RTT."Location Code",
                                                        AdvancedInventoryInformation_RTT."Document No.",
                                                        AdvancedInventoryInformation_RTT."Item No.",
                                                        Format(FieldRef_LFR.Value()),
                                                        AdvancedInventoryInformation_RTT."From Date",
                                                        AdvancedInventoryInformation_RTT."To Date",
                                                        Quantity_L);
                        end;
                    AdvancedInventoryInformation_RTT."Line Type"::"Assembly Output":
                        begin
                            CalculateAssemblyOutputQuantity(AdvancedInventoryInformation_RTT."Location Code",
                                                            '',
                                                            AdvancedInventoryInformation_RTT."Item No.",
                                                            Format(FieldRef_LFR.Value()),
                                                            AdvancedInventoryInformation_RTT."From Date",
                                                            AdvancedInventoryInformation_RTT."To Date",
                                                            Quantity_L);
                        end;
                    AdvancedInventoryInformation_RTT."Line Type"::"Assembly Output Detail":
                        begin
                            CalculateAssemblyOutputQuantity(AdvancedInventoryInformation_RTT."Location Code",
                                                            AdvancedInventoryInformation_RTT."Document No.",
                                                            AdvancedInventoryInformation_RTT."Item No.",
                                                            Format(FieldRef_LFR.Value()),
                                                            AdvancedInventoryInformation_RTT."From Date",
                                                            AdvancedInventoryInformation_RTT."To Date",
                                                            Quantity_L);
                        end;
                    AdvancedInventoryInformation_RTT."Line Type"::"Transfer Shipment":
                        begin
                            CalculateTransferShipmentQuantity(AdvancedInventoryInformation_RTT."Location Code",
                                                                '',
                                                                AdvancedInventoryInformation_RTT."Item No.",
                                                                Format(FieldRef_LFR.Value()),
                                                                AdvancedInventoryInformation_RTT."From Date",
                                                                AdvancedInventoryInformation_RTT."To Date",
                                                                Quantity_L);
                        end;
                    AdvancedInventoryInformation_RTT."Line Type"::"Transfer Shipment Detail":
                        begin
                            CalculateTransferShipmentQuantity(AdvancedInventoryInformation_RTT."Location Code",
                                                                AdvancedInventoryInformation_RTT."Document No.",
                                                                AdvancedInventoryInformation_RTT."Item No.",
                                                                Format(FieldRef_LFR.Value()),
                                                                AdvancedInventoryInformation_RTT."From Date",
                                                                AdvancedInventoryInformation_RTT."To Date",
                                                                Quantity_L);
                        end;
                    AdvancedInventoryInformation_RTT."Line Type"::"Transfer Receipt":
                        begin
                            CalculateTransferReceiptQuantity(AdvancedInventoryInformation_RTT."Location Code",
                                                                '',
                                                                AdvancedInventoryInformation_RTT."Item No.",
                                                                Format(FieldRef_LFR.Value()),
                                                                AdvancedInventoryInformation_RTT."From Date",
                                                                AdvancedInventoryInformation_RTT."To Date",
                                                                Quantity_L);
                        end;
                    AdvancedInventoryInformation_RTT."Line Type"::"Transfer Receipt Detail":
                        begin
                            CalculateTransferReceiptQuantity(AdvancedInventoryInformation_RTT."Location Code",
                                                                AdvancedInventoryInformation_RTT."Document No.",
                                                                AdvancedInventoryInformation_RTT."Item No.",
                                                                Format(FieldRef_LFR.Value()),
                                                                AdvancedInventoryInformation_RTT."From Date",
                                                                AdvancedInventoryInformation_RTT."To Date",
                                                                Quantity_L);
                        end;
                    AdvancedInventoryInformation_RTT."Line Type"::"Assembly Cons.":
                        begin
                            CalculateAssemblyConsumptionQuantity(AdvancedInventoryInformation_RTT."Location Code",
                                                                            '',
                                                                            AdvancedInventoryInformation_RTT."Item No.",
                                                                            Format(FieldRef_LFR.Value()),
                                                                            AdvancedInventoryInformation_RTT."From Date",
                                                                            AdvancedInventoryInformation_RTT."To Date",
                                                                            Quantity_L);
                        end;
                    AdvancedInventoryInformation_RTT."Line Type"::"Assembly Cons. Detail":
                        begin
                            CalculateAssemblyConsumptionQuantity(AdvancedInventoryInformation_RTT."Location Code",
                                                                            AdvancedInventoryInformation_RTT."Document No.",
                                                                            AdvancedInventoryInformation_RTT."Item No.",
                                                                            Format(FieldRef_LFR.Value()),
                                                                            AdvancedInventoryInformation_RTT."From Date",
                                                                            AdvancedInventoryInformation_RTT."To Date",
                                                                            Quantity_L);
                        end;
                    AdvancedInventoryInformation_RTT."Line Type"::"Advice Order":
                        begin
                            CalculateAdviceQuantity(AdvancedInventoryInformation_RTT."Location Code",
                                                    '',
                                                    AdvancedInventoryInformation_RTT."Item No.",
                                                    Format(FieldRef_LFR.Value()),
                                                    AdvancedInventoryInformation_RTT."From Date",
                                                    AdvancedInventoryInformation_RTT."To Date",
                                                    Quantity_L);
                        end;
                    AdvancedInventoryInformation_RTT."Line Type"::"Advice Order Detail":
                        begin
                            CalculateAdviceQuantity(AdvancedInventoryInformation_RTT."Location Code",
                                                    AdvancedInventoryInformation_RTT."Document No.",
                                                    AdvancedInventoryInformation_RTT."Item No.",
                                                    Format(FieldRef_LFR.Value()),
                                                    AdvancedInventoryInformation_RTT."From Date",
                                                    AdvancedInventoryInformation_RTT."To Date",
                                                    Quantity_L);
                        end;
                    AdvancedInventoryInformation_RTT."Line Type"::"Production Output":
                        begin
                            CalculateProductionOutputQuantity(AdvancedInventoryInformation_RTT."Location Code",
                                                                '',
                                                                AdvancedInventoryInformation_RTT."Item No.",
                                                                Format(FieldRef_LFR.Value()),
                                                                AdvancedInventoryInformation_RTT."From Date",
                                                                AdvancedInventoryInformation_RTT."To Date",
                                                                Quantity_L);
                        end;
                    AdvancedInventoryInformation_RTT."Line Type"::"Production Output Detail":
                        begin
                            CalculateProductionOutputQuantity(AdvancedInventoryInformation_RTT."Location Code",
                                                                AdvancedInventoryInformation_RTT."Document No.",
                                                                AdvancedInventoryInformation_RTT."Item No.",
                                                                Format(FieldRef_LFR.Value()),
                                                                AdvancedInventoryInformation_RTT."From Date",
                                                                AdvancedInventoryInformation_RTT."To Date",
                                                                Quantity_L);
                        end;
                    AdvancedInventoryInformation_RTT."Line Type"::"Production Consumption":
                        begin
                            CalculateProductionConsumptionQuantity(AdvancedInventoryInformation_RTT."Location Code",
                                                                    '',
                                                                    AdvancedInventoryInformation_RTT."Item No.",
                                                                    Format(FieldRef_LFR.Value()),
                                                                    AdvancedInventoryInformation_RTT."From Date",
                                                                    AdvancedInventoryInformation_RTT."To Date",
                                                                    Quantity_L);
                        end;
                    AdvancedInventoryInformation_RTT."Line Type"::"Production Consumption Detail":
                        begin
                            CalculateProductionConsumptionQuantity(AdvancedInventoryInformation_RTT."Location Code",
                                                                    AdvancedInventoryInformation_RTT."Document No.",
                                                                    AdvancedInventoryInformation_RTT."Item No.",
                                                                    Format(FieldRef_LFR.Value()),
                                                                    AdvancedInventoryInformation_RTT."From Date",
                                                                    AdvancedInventoryInformation_RTT."To Date",
                                                                    Quantity_L);
                        end;
                end;

                //bei abgehenden Mengen '-' davorsetzen
                case AdvancedInventoryInformation_RTT."Line Type" of
                    AdvancedInventoryInformation_RTT."Line Type"::"Sales Order",
                    AdvancedInventoryInformation_RTT."Line Type"::"Sales Order Detail",
                    AdvancedInventoryInformation_RTT."Line Type"::"Transfer Shipment",
                    AdvancedInventoryInformation_RTT."Line Type"::"Transfer Shipment Detail",
                    AdvancedInventoryInformation_RTT."Line Type"::"Assembly Cons.",
                    AdvancedInventoryInformation_RTT."Line Type"::"Assembly Cons. Detail",
                    AdvancedInventoryInformation_RTT."Line Type"::"Production Consumption",
                    AdvancedInventoryInformation_RTT."Line Type"::"Production Consumption Detail":
                        begin
                            Quantity_L := -Quantity_L;
                        end;
                end;

                FieldRef_LFR := RecordRef_LRR.Field(200 + FieldCounter_L);
                if Quantity_L <> 0 then
                    FieldRef_LFR.Value(Quantity_L)
                else
                    FieldRef_LFR.Value('');

                TotalQuantity_L := TotalQuantity_L + Quantity_L;
            end;

            FieldCounter_L := FieldCounter_L + 1;
        //FN ROP 13.06.18...
        until FieldCounter_L > 40;
        //statt:until FieldCounter_L = 20; //Hier wäre >20 order = 20 richtig
        // ...FN ROP 13.06.18

        RecordRef_LRR.SetTable(AdvancedInventoryInformation_RTT);

        if TotalQuantity_L <> 0 then
            AdvancedInventoryInformation_RTT."Total Quantity" := Format(TotalQuantity_L)
        else
            AdvancedInventoryInformation_RTT."Total Quantity" := '';
    end;

    local procedure InsertTotalLine(var AdvancedInventoryInformation_RTT: Record "BET FN Advanced Inventory Info" temporary; var NextEntryNo_R: Integer; LocationCode_P: Code[10]; var AdvancedInventoryInformationDetail_PTT: Record "BET FN Advanced Inventory Info" temporary)
    var
        Text_L: Text;
        TransferShipmentCWTxt: Label 'Transfer Shipment CW %1 %2', Comment = '%1, %2';
        TransferReceiptCWTxt: Label 'Transfer Receipt CW %1 %2', Comment = '%1, %2';
        AssemblyOutputCWTxt: Label 'Assembly Output CW %1 %2', Comment = '%1, %2';
        AssemblyConsumptionCWTxt: Label 'Assembly comsumption CW %1 %2', Comment = '%1, %2';
        PurchaseOrdersCWTxt: Label 'Purchase Orders CW %1 %2', Comment = '%1, %2';
        SalesOrdersCWTxt: Label 'Sales Orders CW %1 %2', Comment = '%1, %2';
        AvisKWTxt: Label 'Avis KW %1 %2', Comment = '%1, %2';
        ProdGainKWTxt: Label 'Prod. Zugang KW %1 %2', Comment = '%1, %2';
        ProdConsumptionKWTxt: Label 'Prod. Verbrauch KW %1 %2', Comment = '%1, %2';
    begin
        //### Funktion erstellt nur Kopfzeile (mit KW und Zeilenart) zu bereits vorhandenen Detailzeilen

        AdvancedInventoryInformation_RTT.Init();
        AdvancedInventoryInformation_RTT := TempAdvancedInventoryInformation_GTT;

        //### anhand der übergebenen Detailzeile die entsprechende Zeilenart der Summenzeile auswählen:
        case AdvancedInventoryInformationDetail_PTT."Line Type" of
            AdvancedInventoryInformationDetail_PTT."Line Type"::"Sales Order Detail":
                AdvancedInventoryInformation_RTT."Line Type" := AdvancedInventoryInformationDetail_PTT."Line Type"::"Sales Order";
            AdvancedInventoryInformationDetail_PTT."Line Type"::"Purchase Order Detail":
                AdvancedInventoryInformation_RTT."Line Type" := AdvancedInventoryInformationDetail_PTT."Line Type"::"Purchase Order";
            AdvancedInventoryInformationDetail_PTT."Line Type"::"Assembly Output Detail":
                AdvancedInventoryInformation_RTT."Line Type" := AdvancedInventoryInformationDetail_PTT."Line Type"::"Assembly Output";
            AdvancedInventoryInformationDetail_PTT."Line Type"::"Transfer Shipment Detail":
                AdvancedInventoryInformation_RTT."Line Type" := AdvancedInventoryInformationDetail_PTT."Line Type"::"Transfer Shipment";
            AdvancedInventoryInformationDetail_PTT."Line Type"::"Transfer Receipt Detail":
                AdvancedInventoryInformation_RTT."Line Type" := AdvancedInventoryInformationDetail_PTT."Line Type"::"Transfer Receipt";
            AdvancedInventoryInformationDetail_PTT."Line Type"::"Assembly Cons. Detail":
                AdvancedInventoryInformation_RTT."Line Type" := AdvancedInventoryInformationDetail_PTT."Line Type"::"Assembly Cons.";
            AdvancedInventoryInformationDetail_PTT."Line Type"::"Advice Order Detail":
                AdvancedInventoryInformation_RTT."Line Type" := AdvancedInventoryInformationDetail_PTT."Line Type"::"Advice Order";
            AdvancedInventoryInformationDetail_PTT."Line Type"::"Production Output Detail":
                AdvancedInventoryInformation_RTT."Line Type" := AdvancedInventoryInformationDetail_PTT."Line Type"::"Production Output";
            AdvancedInventoryInformationDetail_PTT."Line Type"::"Production Consumption Detail":
                AdvancedInventoryInformation_RTT."Line Type" := AdvancedInventoryInformationDetail_PTT."Line Type"::"Production Consumption";

            else
                exit;   //### Abbruch wenn andere Zeile (Separator, Bestand, etc.)
        end;

        AdvancedInventoryInformation_RTT."Entry No." := NextEntryNo_R;
        NextEntryNo_R += 1;

        AdvancedInventoryInformation_RTT.Indentation := GetIndentationTotalLines();
        AdvancedInventoryInformation_RTT."Item No." := AdvancedInventoryInformationDetail_PTT."Item No.";
        AdvancedInventoryInformation_RTT."Vendor No." := AdvancedInventoryInformationDetail_PTT."Vendor No."; //BEDAV SCH BL 15.01.2016
        AdvancedInventoryInformation_RTT."Item No. 2" := AdvancedInventoryInformationDetail_PTT."Item No. 2";
        AdvancedInventoryInformation_RTT."Location Code" := LocationCode_P;       //### leer oder Lagerort (bei Lagerortgruppierung)
        AdvancedInventoryInformation_RTT."Size Run" := AdvancedInventoryInformationDetail_PTT."Size Run";
        AdvancedInventoryInformation_RTT.Colour := AdvancedInventoryInformationDetail_PTT.Colour;
        AdvancedInventoryInformation_RTT."Variant 1" := AdvancedInventoryInformationDetail_PTT."Variant 1";
        AdvancedInventoryInformation_RTT."Variant 2" := AdvancedInventoryInformationDetail_PTT."Variant 2";
        AdvancedInventoryInformation_RTT."Variant 3" := AdvancedInventoryInformationDetail_PTT."Variant 3";
        AdvancedInventoryInformation_RTT."Variant 4" := AdvancedInventoryInformationDetail_PTT."Variant 4";
        AdvancedInventoryInformation_RTT."Variant 5" := AdvancedInventoryInformationDetail_PTT."Variant 5";
        AdvancedInventoryInformation_RTT."Variant 6" := AdvancedInventoryInformationDetail_PTT."Variant 6";
        AdvancedInventoryInformation_RTT."Variant 7" := AdvancedInventoryInformationDetail_PTT."Variant 7";
        AdvancedInventoryInformation_RTT."Variant 8" := AdvancedInventoryInformationDetail_PTT."Variant 8";
        AdvancedInventoryInformation_RTT."Variant 9" := AdvancedInventoryInformationDetail_PTT."Variant 9";
        AdvancedInventoryInformation_RTT."Variant 10" := AdvancedInventoryInformationDetail_PTT."Variant 10";
        AdvancedInventoryInformation_RTT."Variant 11" := AdvancedInventoryInformationDetail_PTT."Variant 11";
        AdvancedInventoryInformation_RTT."Variant 12" := AdvancedInventoryInformationDetail_PTT."Variant 12";
        AdvancedInventoryInformation_RTT."Variant 13" := AdvancedInventoryInformationDetail_PTT."Variant 13";
        AdvancedInventoryInformation_RTT."Variant 14" := AdvancedInventoryInformationDetail_PTT."Variant 14";
        AdvancedInventoryInformation_RTT."Variant 15" := AdvancedInventoryInformationDetail_PTT."Variant 15";
        AdvancedInventoryInformation_RTT."Variant 16" := AdvancedInventoryInformationDetail_PTT."Variant 16";
        AdvancedInventoryInformation_RTT."Variant 17" := AdvancedInventoryInformationDetail_PTT."Variant 17";
        AdvancedInventoryInformation_RTT."Variant 18" := AdvancedInventoryInformationDetail_PTT."Variant 18";
        AdvancedInventoryInformation_RTT."Variant 19" := AdvancedInventoryInformationDetail_PTT."Variant 19";
        AdvancedInventoryInformation_RTT."Variant 20" := AdvancedInventoryInformationDetail_PTT."Variant 20";

        //FN ROP 13.06.18...
        AdvancedInventoryInformation_RTT."Variant 21" := AdvancedInventoryInformationDetail_PTT."Variant 21";
        AdvancedInventoryInformation_RTT."Variant 22" := AdvancedInventoryInformationDetail_PTT."Variant 22";
        AdvancedInventoryInformation_RTT."Variant 23" := AdvancedInventoryInformationDetail_PTT."Variant 23";
        AdvancedInventoryInformation_RTT."Variant 24" := AdvancedInventoryInformationDetail_PTT."Variant 24";
        AdvancedInventoryInformation_RTT."Variant 25" := AdvancedInventoryInformationDetail_PTT."Variant 25";
        AdvancedInventoryInformation_RTT."Variant 26" := AdvancedInventoryInformationDetail_PTT."Variant 26";
        AdvancedInventoryInformation_RTT."Variant 27" := AdvancedInventoryInformationDetail_PTT."Variant 27";
        AdvancedInventoryInformation_RTT."Variant 28" := AdvancedInventoryInformationDetail_PTT."Variant 28";
        AdvancedInventoryInformation_RTT."Variant 29" := AdvancedInventoryInformationDetail_PTT."Variant 29";
        AdvancedInventoryInformation_RTT."Variant 30" := AdvancedInventoryInformationDetail_PTT."Variant 30";
        AdvancedInventoryInformation_RTT."Variant 31" := AdvancedInventoryInformationDetail_PTT."Variant 31";
        AdvancedInventoryInformation_RTT."Variant 32" := AdvancedInventoryInformationDetail_PTT."Variant 32";
        AdvancedInventoryInformation_RTT."Variant 33" := AdvancedInventoryInformationDetail_PTT."Variant 33";
        AdvancedInventoryInformation_RTT."Variant 34" := AdvancedInventoryInformationDetail_PTT."Variant 34";
        AdvancedInventoryInformation_RTT."Variant 35" := AdvancedInventoryInformationDetail_PTT."Variant 35";
        AdvancedInventoryInformation_RTT."Variant 36" := AdvancedInventoryInformationDetail_PTT."Variant 36";
        AdvancedInventoryInformation_RTT."Variant 37" := AdvancedInventoryInformationDetail_PTT."Variant 37";
        AdvancedInventoryInformation_RTT."Variant 38" := AdvancedInventoryInformationDetail_PTT."Variant 38";
        AdvancedInventoryInformation_RTT."Variant 39" := AdvancedInventoryInformationDetail_PTT."Variant 39";
        AdvancedInventoryInformation_RTT."Variant 40" := AdvancedInventoryInformationDetail_PTT."Variant 40";
        // ...FN ROP 13.06.18

        InsertDateInformation(AdvancedInventoryInformation_RTT, AdvancedInventoryInformationDetail_PTT."Activity Date");

        //### dyn. Beschreibung:
        case AdvancedInventoryInformation_RTT."Line Type" of
            AdvancedInventoryInformation_RTT."Line Type"::"Transfer Shipment":
                Text_L := StrSubstNo(TransferShipmentCWTxt, AdvancedInventoryInformation_RTT."Calendar Week Sorting", AdvancedInventoryInformation_RTT."Calendar Year Sorting");
            AdvancedInventoryInformation_RTT."Line Type"::"Transfer Receipt":
                Text_L := StrSubstNo(TransferReceiptCWTxt, AdvancedInventoryInformation_RTT."Calendar Week Sorting", AdvancedInventoryInformation_RTT."Calendar Year Sorting");
            AdvancedInventoryInformation_RTT."Line Type"::"Assembly Output":
                Text_L := StrSubstNo(AssemblyOutputCWTxt, AdvancedInventoryInformation_RTT."Calendar Week Sorting", AdvancedInventoryInformation_RTT."Calendar Year Sorting");
            AdvancedInventoryInformation_RTT."Line Type"::"Assembly Cons.":
                Text_L := StrSubstNo(AssemblyConsumptionCWTxt, AdvancedInventoryInformation_RTT."Calendar Week Sorting", AdvancedInventoryInformation_RTT."Calendar Year Sorting");
            AdvancedInventoryInformation_RTT."Line Type"::"Purchase Order":
                Text_L := StrSubstNo(PurchaseOrdersCWTxt, AdvancedInventoryInformation_RTT."Calendar Week Sorting", AdvancedInventoryInformation_RTT."Calendar Year Sorting");
            AdvancedInventoryInformation_RTT."Line Type"::"Sales Order":
                Text_L := StrSubstNo(SalesOrdersCWTxt, AdvancedInventoryInformation_RTT."Calendar Week Sorting", AdvancedInventoryInformation_RTT."Calendar Year Sorting");
            AdvancedInventoryInformation_RTT."Line Type"::"Advice Order":
                Text_L := StrSubstNo(AvisKWTxt, AdvancedInventoryInformation_RTT."Calendar Week Sorting", AdvancedInventoryInformation_RTT."Calendar Year Sorting");
            AdvancedInventoryInformation_RTT."Line Type"::"Production Output":
                Text_L := StrSubstNo(ProdGainKWTxt, AdvancedInventoryInformation_RTT."Calendar Week Sorting", AdvancedInventoryInformation_RTT."Calendar Year Sorting");
            AdvancedInventoryInformation_RTT."Line Type"::"Production Consumption":
                Text_L := StrSubstNo(ProdConsumptionKWTxt, AdvancedInventoryInformation_RTT."Calendar Week Sorting", AdvancedInventoryInformation_RTT."Calendar Year Sorting");

        end;

        //### KW und Jahr aus Sortierfeldern übernehmen (wichtig für alte Belege --> kommen in Folgewoche der aktuellen KW):
        AdvancedInventoryInformation_RTT."Calendar Week" := AdvancedInventoryInformation_RTT."Calendar Week Sorting";
        AdvancedInventoryInformation_RTT."Calendar Year" := AdvancedInventoryInformation_RTT."Calendar Year Sorting";

        AdvancedInventoryInformation_RTT.Text := SetTextIndentation(AdvancedInventoryInformation_RTT.Indentation) + Text_L;

        InsertQuantityInformation(AdvancedInventoryInformation_RTT);
        AdvancedInventoryInformation_RTT."Line Type 2" := AdvancedInventoryInformation_RTT."Line Type 2"::Total;
        AdvancedInventoryInformation_RTT.Insert();
    end;

    local procedure CalculateAssemblyConsumptionQuantity(Location_P: Code[10]; DocumentNo_P: Code[20]; ItemNo_P: Code[20]; Variant_P: Code[10]; StartDate_P: Date; EndDate_P: Date; var Quantity_R: Decimal)
    var
        AdvancedInvInformationAC_LQ: Query "BET FN Advanced Invt Info AC";
    begin
        //Mengen Montageverbrauch
        Clear(Quantity_R);
        Clear(AdvancedInvInformationAC_LQ);

        if Location_P <> '' then
            AdvancedInvInformationAC_LQ.SetRange(Location_Code_Filter, Location_P);

        if DocumentNo_P <> '' then
            AdvancedInvInformationAC_LQ.SetRange(Document_No_Filter, DocumentNo_P);

        if ItemNo_P <> '' then
            AdvancedInvInformationAC_LQ.SetRange(No_Filter, ItemNo_P);

        if Variant_P <> '' then
            AdvancedInvInformationAC_LQ.SetRange(Variant_Code_Filter, Variant_P);

        if EndDate_P <> 0D then begin
            AdvancedInvInformationAC_LQ.SetRange(Due_Date, StartDate_P, EndDate_P);
        end else begin
            if StartDate_P <> 0D then begin
                AdvancedInvInformationAC_LQ.SetFilter(Due_Date, '>=%1', StartDate_P);
            end;
        end;

        AdvancedInvInformationAC_LQ.SetFilter(Remaining_Quantity_Filter, '>0');

        AdvancedInvInformationAC_LQ.Open();
        while AdvancedInvInformationAC_LQ.Read() do
            Quantity_R += AdvancedInvInformationAC_LQ.Remaining_Quantity;
        AdvancedInvInformationAC_LQ.Close();
    end;

    local procedure CalculateAssemblyOutputQuantity(Location_P: Code[10]; DocumentNo_P: Code[20]; ItemNo_P: Code[20]; Variant_P: Code[10]; StartDate_P: Date; EndDate_P: Date; var Quantity_R: Decimal)
    var
        AdvancedInvInformationAO_LQ: Query "BET FN Advanced Invt Info AO";
    begin
        Clear(Quantity_R);
        Clear(AdvancedInvInformationAO_LQ);

        if Location_P <> '' then
            AdvancedInvInformationAO_LQ.SetFilter(Location_Code_Filter, Location_P);

        if DocumentNo_P <> '' then
            AdvancedInvInformationAO_LQ.SetRange(Document_No_Filter, DocumentNo_P);

        if ItemNo_P <> '' then
            AdvancedInvInformationAO_LQ.SetRange(ItemNo_Filter, ItemNo_P);

        if Variant_P <> '' then
            AdvancedInvInformationAO_LQ.SetRange(Variant_Code_Filter, Variant_P);

        if EndDate_P <> 0D then begin
            AdvancedInvInformationAO_LQ.SetRange(Due_Date, StartDate_P, EndDate_P);
        end else begin
            if StartDate_P <> 0D then begin
                AdvancedInvInformationAO_LQ.SetFilter(Due_Date, '>=%1', StartDate_P);
            end;
        end;
        AdvancedInvInformationAO_LQ.SetFilter(Remaining_Quantity_Filter, '>0');

        AdvancedInvInformationAO_LQ.Open();
        while AdvancedInvInformationAO_LQ.Read() do
            Quantity_R += AdvancedInvInformationAO_LQ.Remaining_Quantity;
        AdvancedInvInformationAO_LQ.Close();
    end;

    local procedure CalculateTransferShipmentQuantity(Location_P: Code[10]; DocumentNo_P: Code[20]; ItemNo_P: Code[20]; Variant_P: Code[10]; StartDate_P: Date; EndDate_P: Date; var Quantity_R: Decimal)
    var
        AdvancedInvInformationTR_LQ: Query "BET FN Advanced Invt Info TR";
    begin
        Clear(Quantity_R);
        Clear(AdvancedInvInformationTR_LQ);

        if Location_P <> '' then
            AdvancedInvInformationTR_LQ.SetRange(From_Location_Filter, Location_P);

        if DocumentNo_P <> '' then
            AdvancedInvInformationTR_LQ.SetRange(Document_No_Filter, DocumentNo_P);

        if ItemNo_P <> '' then
            AdvancedInvInformationTR_LQ.SetRange(ItemNo_Filter, ItemNo_P);

        if Variant_P <> '' then
            AdvancedInvInformationTR_LQ.SetRange(Variant_Code_Filter, Variant_P);

        if EndDate_P <> 0D then begin
            AdvancedInvInformationTR_LQ.SetRange(Shipment_Date, StartDate_P, EndDate_P);
        end else begin
            if StartDate_P <> 0D then begin
                AdvancedInvInformationTR_LQ.SetFilter(Shipment_Date, '>=%1', StartDate_P);
            end;
        end;
        AdvancedInvInformationTR_LQ.SetFilter(Outstanding_Quantity_Filter, '>0');

        AdvancedInvInformationTR_LQ.Open();
        while AdvancedInvInformationTR_LQ.Read() do
            Quantity_R += AdvancedInvInformationTR_LQ.Outstanding_Quantity;
        AdvancedInvInformationTR_LQ.Close();
    end;

    local procedure CalculateTransferReceiptQuantity(Location_P: Code[10]; DocumentNo_P: Code[20]; ItemNo_P: Code[20]; Variant_P: Code[10]; StartDate_P: Date; EndDate_P: Date; var Quantity_R: Decimal)
    var
        AdvancedInvInformationTR_LQ: Query "BET FN Advanced Invt Info TR";
    begin
        Clear(Quantity_R);
        Clear(AdvancedInvInformationTR_LQ);

        if Location_P <> '' then
            AdvancedInvInformationTR_LQ.SetRange(To_Location_Filter, Location_P);

        if DocumentNo_P <> '' then
            AdvancedInvInformationTR_LQ.SetRange(Document_No_Filter, DocumentNo_P);

        if ItemNo_P <> '' then
            AdvancedInvInformationTR_LQ.SetRange(ItemNo_Filter, ItemNo_P);

        if Variant_P <> '' then
            AdvancedInvInformationTR_LQ.SetRange(Variant_Code_Filter, Variant_P);

        if EndDate_P <> 0D then begin
            AdvancedInvInformationTR_LQ.SetRange(Shipment_Date, StartDate_P, EndDate_P);
        end else begin
            if StartDate_P <> 0D then begin
                AdvancedInvInformationTR_LQ.SetFilter(Shipment_Date, '>=%1', StartDate_P);
            end;
        end;

        AdvancedInvInformationTR_LQ.Open();
        while AdvancedInvInformationTR_LQ.Read() do
            Quantity_R += (AdvancedInvInformationTR_LQ.Outstanding_Quantity + AdvancedInvInformationTR_LQ.Qty_in_Transit);

        AdvancedInvInformationTR_LQ.Close();
    end;

    [Scope('OnPrem')]
    procedure OpenDocument(var AdvancedInventoryInformation_PTT: Record "BET FN Advanced Inventory Info" temporary)
    var
        AssemblyHeader_LT: Record "Assembly Header";
        SalesHeader_LT: Record "Sales Header";
        PurchaseHeader_LT: Record "Purchase Header";
        TransferHeader_LT: Record "Transfer Header";
        ProductionOrder_LT: Record "Production Order";
        AdviceHeader_LT: Record "BET FN Advice Header";
    begin
        if AdvancedInventoryInformation_PTT."Document No." = '' then
            exit;

        case AdvancedInventoryInformation_PTT."Line Type" of
            //### Montagezugang,
            AdvancedInventoryInformation_PTT."Line Type"::"Assembly Output Detail",
            AdvancedInventoryInformation_PTT."Line Type"::"Assembly Cons. Detail":
                // AdvancedInventoryInformation_PTT."Line Type"::"16":
                begin
                    AssemblyHeader_LT.Reset();
                    AssemblyHeader_LT.Get(AssemblyHeader_LT."Document Type"::Order, AdvancedInventoryInformation_PTT."Document No.");
                    AssemblyHeader_LT.SetRecFilter();
                    Page.Run(Page::"Assembly Order", AssemblyHeader_LT);
                end;

            //### VK-Auftrag:
            AdvancedInventoryInformation_PTT."Line Type"::"Sales Order Detail":
                begin
                    SalesHeader_LT.Reset();
                    SalesHeader_LT.Get(SalesHeader_LT."Document Type"::Order, AdvancedInventoryInformation_PTT."Document No.");
                    SalesHeader_LT.SetRecFilter();
                    Page.Run(Page::"Sales Order", SalesHeader_LT);
                end;

            //### EK-Bestellung:
            AdvancedInventoryInformation_PTT."Line Type"::"Purchase Order Detail":
                begin
                    PurchaseHeader_LT.Reset();
                    PurchaseHeader_LT.Get(PurchaseHeader_LT."Document Type"::Order, AdvancedInventoryInformation_PTT."Document No.");
                    PurchaseHeader_LT.SetRecFilter();
                    Page.Run(Page::"Purchase Order", PurchaseHeader_LT);
                end;

            //### Montageverbrauch:
            // AdvancedInventoryInformation_PTT."Line Type"::"Assembly Cons. Detail":
            // begin
            //         //### BEDAV SCH ASH 151126 : PA statt MA:
            //         //      AssemblyHeader_LT.Reset();
            //         //      AssemblyHeader_LT.Get(AssemblyHeader_LT."Document Type"::Order, AdvancedInventoryInformation_PTT."Document No.");
            //         //      AssemblyHeader_LT.SETRECFILTER;
            //         //      Page.Run(Page::"Assembly Order", AssemblyHeader_LT);
            //         //### ...BEDAV SCH ASH 151126
            //     end;

            //### Umlagerung (Eingang + Ausgang):
            AdvancedInventoryInformation_PTT."Line Type"::"Transfer Shipment Detail",
            AdvancedInventoryInformation_PTT."Line Type"::"Transfer Receipt Detail":
                begin
                    TransferHeader_LT.Reset();
                    TransferHeader_LT.Get(AdvancedInventoryInformation_PTT."Document No.");
                    TransferHeader_LT.SetRecFilter();
                    Page.Run(Page::"Transfer Order", TransferHeader_LT);
                end;

            //### Produktion:
            AdvancedInventoryInformation_PTT."Line Type"::"Production Consumption",
            AdvancedInventoryInformation_PTT."Line Type"::"Production Consumption Detail",
            AdvancedInventoryInformation_PTT."Line Type"::"Production Output",
            AdvancedInventoryInformation_PTT."Line Type"::"Production Output Detail":
                begin
                    ProductionOrder_LT.Reset();
                    ProductionOrder_LT.SetRange("No.", AdvancedInventoryInformation_PTT."Document No.");
                    ProductionOrder_LT.FindFirst();
                    Page.Run(Page::"Firm Planned Prod. Order", ProductionOrder_LT);
                end;

            //### Avise
            AdvancedInventoryInformation_PTT."Line Type"::"Advice Order Detail":
                begin
                    AdviceHeader_LT.Reset();
                    AdviceHeader_LT.Get(AdvancedInventoryInformation_PTT."Document No.");
                    AdviceHeader_LT.SetRecFilter();
                    Page.Run(Page::"BET FN Advice", AdviceHeader_LT);
                end;
        end;
    end;

    [Scope('OnPrem')]
    procedure CallFromOrderProposalLine(OrderProposalLine_PT: Record "BET FN Order Proposal Line")
    var
        AdvancedInventoryInformation_LP: Page "BET FN Advanced Inventory Info";
    begin
        Clear(AdvancedInventoryInformation_LP);
        AdvancedInventoryInformation_LP.SetItemFilter(OrderProposalLine_PT."Item No.");
        AdvancedInventoryInformation_LP.SetColourFilter(OrderProposalLine_PT.Colour);
        AdvancedInventoryInformation_LP.Run();
    end;

    local procedure ResortTempTable(var AdvancedInventoryInformation_RTT: Record "BET FN Advanced Inventory Info" temporary; GroupLocations_P: Boolean)
    var
        Location_LT: Record Location;
        TempAdvancedInvInfo_LTT: Record "BET FN Advanced Inventory Info" temporary;
        TempLastLine_LTT: Record "BET FN Advanced Inventory Info" temporary;
        TempTheoreticalInventory_LTT: Record "BET FN Advanced Inventory Info" temporary;
        NewEntryNo_L: Integer;
    begin
        TempAdvancedInvInfo_LTT.Reset();
        TempAdvancedInvInfo_LTT.DeleteAll();

        //### temp. Arbeitstabelle erstellen:
        AdvancedInventoryInformation_RTT.Reset();
        if AdvancedInventoryInformation_RTT.FindSet() then begin
            repeat
                TempAdvancedInvInfo_LTT.Init();
                TempAdvancedInvInfo_LTT.TransferFields(AdvancedInventoryInformation_RTT);

                //fehlerhafte Lagerorte rausschmeißen:
                if Location_LT.Get(AdvancedInventoryInformation_RTT."Location Code") or
                  (AdvancedInventoryInformation_RTT."Line Type 2" in
                    [AdvancedInventoryInformation_RTT."Line Type 2"::Inventory, AdvancedInventoryInformation_RTT."Line Type 2"::Location]) then
                    TempAdvancedInvInfo_LTT.Insert();

            until AdvancedInventoryInformation_RTT.Next() = 0;
        end;

        //### Zieltabelle leeren:
        AdvancedInventoryInformation_RTT.Reset();
        AdvancedInventoryInformation_RTT.DeleteAll();


        //### Zieltabelle wieder füllen mit neuer Sortierung/Gruppierung/etc. :
        TempAdvancedInvInfo_LTT.Reset();

        NewEntryNo_L := 0;


        //### getrennte Verarbeitung für Ansicht mit und ohne Lagerortgruppierung:
        if GroupLocations_P then begin

            //################################
            //### mit Lagerortgruppierung: ###
            //################################
            TempAdvancedInvInfo_LTT.SetCurrentKey("Item No.", Colour, "Size Run", "Location Code", "Calendar Year Sorting", "Calendar Week Sorting", "Line Type", "Calendar Year", "Calendar Week");

            if TempAdvancedInvInfo_LTT.FindSet() then begin
                repeat
                    NewEntryNo_L += 1;

                    //### th. Bestand:
                    //### wenn KW-Wechsel :
                    //### - wenn letzte Zeile eine Detailzeile war, dann theor. Bestand einfügen
                    //### - sonst: theor. Bestand zurücksetzen
                    if (TempAdvancedInvInfo_LTT."Calendar Week Sorting" <> TempLastLine_LTT."Calendar Week Sorting") or
                        (TempAdvancedInvInfo_LTT."Calendar Year Sorting" <> TempLastLine_LTT."Calendar Year Sorting") or
                        (TempAdvancedInvInfo_LTT."Line Type" = TempAdvancedInvInfo_LTT."Line Type"::Inventory) then begin
                        if (TempLastLine_LTT."Line Type 2" = TempLastLine_LTT."Line Type 2"::Detail) then begin
                            InsertTheoreticalInventoryLine(AdvancedInventoryInformation_RTT, TempTheoreticalInventory_LTT, TempLastLine_LTT, NewEntryNo_L);
                        end;
                    end;

                    //### theoret. Bestand bei Artikel-/Farb-/GG-Wechsel zurücksetzen (bei Lagerortgruppierung auf bei Lagerortwechsel):
                    if (TempAdvancedInvInfo_LTT."Item No." <> TempLastLine_LTT."Item No.") or
                        (TempAdvancedInvInfo_LTT.Colour <> TempLastLine_LTT.Colour) or
                        (TempAdvancedInvInfo_LTT."Size Run" <> TempLastLine_LTT."Size Run") then begin
                        InitTheoreticalInventoryLine(TempTheoreticalInventory_LTT, TempAdvancedInvInfo_LTT);
                    end;

                    //### bei Lagerortwechsel :
                    if (TempLastLine_LTT."Location Code" <> TempAdvancedInvInfo_LTT."Location Code") then begin

                        //### Zeile für theor. Bestand initialisieren:
                        InitTheoreticalInventoryLine(TempTheoreticalInventory_LTT, TempAdvancedInvInfo_LTT);

                        //### Leerzeile nach Bestandszeilen:
                        if (TempLastLine_LTT."Location Code" <> '') then begin
                            InsertEmptyLine(AdvancedInventoryInformation_RTT, NewEntryNo_L, true);
                        end;
                    end;

                    //### Summenzeilen einfügen:
                    if (TempAdvancedInvInfo_LTT."Line Type" <> TempLastLine_LTT."Line Type") or
                        (TempAdvancedInvInfo_LTT."Calendar Week Sorting" <> TempLastLine_LTT."Calendar Week Sorting") or
                        (TempAdvancedInvInfo_LTT."Calendar Year Sorting" <> TempLastLine_LTT."Calendar Year Sorting") then begin
                        InsertTotalLine(AdvancedInventoryInformation_RTT,
                                        NewEntryNo_L,
                                        TempAdvancedInvInfo_LTT."Location Code",
                                        TempAdvancedInvInfo_LTT);
                    end;

                    AdvancedInventoryInformation_RTT.Init();
                    AdvancedInventoryInformation_RTT.TransferFields(TempAdvancedInvInfo_LTT);
                    AdvancedInventoryInformation_RTT."Entry No." := NewEntryNo_L;
                    AdvancedInventoryInformation_RTT.Insert();

                    //### theoretischen Bestand hochrechnen:
                    if TempAdvancedInvInfo_LTT."Line Type 2" in [TempAdvancedInvInfo_LTT."Line Type 2"::Location, TempAdvancedInvInfo_LTT."Line Type 2"::Detail] then begin
                        UpdateTheorecitalInventory(TempTheoreticalInventory_LTT, TempAdvancedInvInfo_LTT);
                    end;

                    //### letzte Zeile merken für Leerzeilen etc.:
                    TempLastLine_LTT := TempAdvancedInvInfo_LTT;
                until TempAdvancedInvInfo_LTT.Next() = 0;

                //### nochmal theor. Bestand:
                NewEntryNo_L += 1;
                InsertTheoreticalInventoryLine(AdvancedInventoryInformation_RTT, TempTheoreticalInventory_LTT, TempLastLine_LTT, NewEntryNo_L);
            end;


        end else begin

            //#################################
            //### ohne Lagerortgruppierung: ###
            //#################################

            TempAdvancedInvInfo_LTT.SetCurrentKey("Item No.", Colour, "Size Run", "Calendar Year Sorting", "Calendar Week Sorting", "Line Type", "Calendar Year", "Calendar Week");

            if TempAdvancedInvInfo_LTT.FindSet() then begin
                repeat
                    NewEntryNo_L += 1;

                    //### th. Bestand:
                    //### wenn KW-Wechsel :
                    //### - wenn letzte Zeile eine Detailzeile war, dann theor. Bestand einfügen
                    //### - sonst: theor. Bestand zurücksetzen
                    if (TempAdvancedInvInfo_LTT."Calendar Week Sorting" <> TempLastLine_LTT."Calendar Week Sorting") or
                        (TempAdvancedInvInfo_LTT."Calendar Year Sorting" <> TempLastLine_LTT."Calendar Year Sorting") or
                        (TempAdvancedInvInfo_LTT."Line Type" = TempAdvancedInvInfo_LTT."Line Type"::Inventory) then begin
                        if (TempLastLine_LTT."Line Type 2" = TempLastLine_LTT."Line Type 2"::Detail) then begin
                            InsertTheoreticalInventoryLine(AdvancedInventoryInformation_RTT, TempTheoreticalInventory_LTT, TempLastLine_LTT, NewEntryNo_L);
                        end;
                    end;

                    //### theoret. Bestand bei Artikel-/Farb-/GG-Wechsel zurücksetzen (bei Lagerortgruppierung auf bei Lagerortwechsel):
                    if (TempAdvancedInvInfo_LTT."Item No." <> TempLastLine_LTT."Item No.") or
                        (TempAdvancedInvInfo_LTT.Colour <> TempLastLine_LTT.Colour) or
                        (TempAdvancedInvInfo_LTT."Size Run" <> TempLastLine_LTT."Size Run") then begin
                        InitTheoreticalInventoryLine(TempTheoreticalInventory_LTT, TempAdvancedInvInfo_LTT);
                    end;

                    //### Leerzeile vor Bestandszeilen:
                    if (TempAdvancedInvInfo_LTT."Line Type" = TempAdvancedInvInfo_LTT."Line Type"::Inventory) then
                        InsertEmptyLine(AdvancedInventoryInformation_RTT, NewEntryNo_L, true);

                    //### Summenzeilen einfügen:
                    if (TempAdvancedInvInfo_LTT."Line Type" <> TempLastLine_LTT."Line Type") or
                        (TempAdvancedInvInfo_LTT."Calendar Week Sorting" <> TempLastLine_LTT."Calendar Week Sorting") or
                        (TempAdvancedInvInfo_LTT."Calendar Year Sorting" <> TempLastLine_LTT."Calendar Year Sorting") then begin
                        InsertTotalLine(AdvancedInventoryInformation_RTT,
                                        NewEntryNo_L,
                                        '',
                                        TempAdvancedInvInfo_LTT);
                    end;

                    AdvancedInventoryInformation_RTT.Init();
                    AdvancedInventoryInformation_RTT.TransferFields(TempAdvancedInvInfo_LTT);
                    AdvancedInventoryInformation_RTT."Entry No." := NewEntryNo_L;
                    AdvancedInventoryInformation_RTT.Insert();

                    //### theoretischen Bestand hochrechnen:
                    if TempAdvancedInvInfo_LTT."Line Type 2" in [TempAdvancedInvInfo_LTT."Line Type 2"::Location, TempAdvancedInvInfo_LTT."Line Type 2"::Detail] then begin
                        UpdateTheorecitalInventory(TempTheoreticalInventory_LTT, TempAdvancedInvInfo_LTT);
                    end;

                    //### letzte Zeile merken für Leerzeilen etc.:
                    TempLastLine_LTT := TempAdvancedInvInfo_LTT;
                until TempAdvancedInvInfo_LTT.Next() = 0;
            end;

            //### nochmal theor. Bestand:
            NewEntryNo_L += 1;
            InsertTheoreticalInventoryLine(AdvancedInventoryInformation_RTT, TempTheoreticalInventory_LTT, TempLastLine_LTT, NewEntryNo_L);
        end;
        //### ...BEDAV SCH ASH 151124
    end;

    local procedure GetIndentationDetailLines(): Integer
    begin
        exit(3);
    end;

    local procedure GetIndentationTotalLines(): Integer
    begin
        exit(2);
    end;

    local procedure InitTheoreticalInventoryLine(var TheoreticalInventoryLine_RTT: Record "BET FN Advanced Inventory Info" temporary; var AdvancedInventoryInformation_PTT: Record "BET FN Advanced Inventory Info" temporary)
    begin
        //### Zeile für theoretischen Bestand initialisieren:
        TheoreticalInventoryLine_RTT.Init();
        TheoreticalInventoryLine_RTT."Item No." := AdvancedInventoryInformation_PTT."Item No.";
        TheoreticalInventoryLine_RTT."Vendor No." := AdvancedInventoryInformation_PTT."Vendor No."; //BEDAV SCH BL 15.01.2016
        TheoreticalInventoryLine_RTT."Item No. 2" := AdvancedInventoryInformation_PTT."Item No. 2";
        TheoreticalInventoryLine_RTT."Item Description" := AdvancedInventoryInformation_PTT."Item Description";
        TheoreticalInventoryLine_RTT.Colour := AdvancedInventoryInformation_PTT.Colour;
        TheoreticalInventoryLine_RTT."Colour Text" := AdvancedInventoryInformation_PTT."Colour Text";
        TheoreticalInventoryLine_RTT."Size Run" := AdvancedInventoryInformation_PTT."Size Run";
        TheoreticalInventoryLine_RTT."Location Code" := AdvancedInventoryInformation_PTT."Location Code";
    end;

    local procedure UpdateTheorecitalInventory(var TheoreticalInventoryLine_RTT: Record "BET FN Advanced Inventory Info" temporary; var AdvancedInventoryInformation_PTT: Record "BET FN Advanced Inventory Info" temporary)
    var
        SrcRecRef_LRR: RecordRef;
        DestRecRef_LRR: RecordRef;
        SrcFieldRef_LFR: FieldRef;
        DestFieldRef_LFR: FieldRef;
        FieldCounter_L: Integer;
        TotalQuantity_L: Decimal;
        SrcQty_L: Decimal;
        DestQty_L: Decimal;
    begin
        //### Berechnung des theoretischen Bestandes:
        SrcRecRef_LRR.GetTable(AdvancedInventoryInformation_PTT);
        DestRecRef_LRR.GetTable(TheoreticalInventoryLine_RTT);
        FieldCounter_L := 1;
        TotalQuantity_L := 0;
        repeat
            SrcFieldRef_LFR := SrcRecRef_LRR.Field(200 + FieldCounter_L);
            DestFieldRef_LFR := DestRecRef_LRR.Field(200 + FieldCounter_L);

            if not Evaluate(SrcQty_L, Format(SrcFieldRef_LFR.Value())) then
                SrcQty_L := 0;
            if not Evaluate(DestQty_L, Format(DestFieldRef_LFR.Value())) then
                DestQty_L := 0;

            //### Wert addieren/subtrahieren:
            if SrcQty_L <> 0 then begin
                case AdvancedInventoryInformation_PTT."Line Type" of

                    //### Zugänge:
                    AdvancedInventoryInformation_PTT."Line Type"::Location,
                    AdvancedInventoryInformation_PTT."Line Type"::"Purchase Order Detail",
                    AdvancedInventoryInformation_PTT."Line Type"::"Assembly Output Detail",
                    AdvancedInventoryInformation_PTT."Line Type"::"Transfer Receipt Detail",
                    AdvancedInventoryInformation_PTT."Line Type"::"Production Output Detail",
                    AdvancedInventoryInformation_PTT."Line Type"::"Advice Order Detail":
                        begin
                            DestQty_L := DestQty_L + SrcQty_L;
                        end;
                    //### Abgänge:
                    AdvancedInventoryInformation_PTT."Line Type"::"Sales Order Detail",
                    AdvancedInventoryInformation_PTT."Line Type"::"Transfer Shipment Detail",
                    AdvancedInventoryInformation_PTT."Line Type"::"Assembly Cons. Detail",
                    AdvancedInventoryInformation_PTT."Line Type"::"Production Consumption Detail":
                        begin
                            //Abgänge sind jetzt negativ hinterlegt, daher jetzt addieren
                            DestQty_L := DestQty_L + SrcQty_L;
                        end;
                    else
                        exit;
                end;
            end;

            //### Menge zurückschreiben:
            DestFieldRef_LFR := DestRecRef_LRR.Field(200 + FieldCounter_L);
            if DestQty_L <> 0 then
                DestFieldRef_LFR.Value(DestQty_L)
            else
                DestFieldRef_LFR.Value('');

            TotalQuantity_L := TotalQuantity_L + DestQty_L;

            FieldCounter_L += 1;
        until FieldCounter_L = 20;
        DestRecRef_LRR.SetTable(TheoreticalInventoryLine_RTT);

        //### Summe:
        if TotalQuantity_L <> 0 then
            TheoreticalInventoryLine_RTT."Total Quantity" := Format(TotalQuantity_L)
        else
            TheoreticalInventoryLine_RTT."Total Quantity" := '';
    end;

    local procedure InsertTheoreticalInventoryLine(var AdvancedInventoryInformation_RTT: Record "BET FN Advanced Inventory Info" temporary; var TheoreticalInventoryLine_PTT: Record "BET FN Advanced Inventory Info" temporary; var LastLine_PTT: Record "BET FN Advanced Inventory Info" temporary; var NextEntryNo_R: Integer)
    var
        TheoreticalInventoryTxt: Label 'Theoretical Inventory';
    begin
        //### Zeile mit theoretischem Bestand einfügen:

        AdvancedInventoryInformation_RTT.Init();
        AdvancedInventoryInformation_RTT := TheoreticalInventoryLine_PTT;     //### Summen aus kumulierter Zeile übernehmen
        AdvancedInventoryInformation_RTT."Entry No." := NextEntryNo_R;
        NextEntryNo_R += 1;

        AdvancedInventoryInformation_RTT."Line Type" := AdvancedInventoryInformation_RTT."Line Type"::TheoreticalInv;
        AdvancedInventoryInformation_RTT."Line Type 2" := AdvancedInventoryInformation_RTT."Line Type 2"::TheoreticalInv;
        AdvancedInventoryInformation_RTT.Indentation := GetIndentationTotalLines();
        AdvancedInventoryInformation_RTT.Text := SetTextIndentation(AdvancedInventoryInformation_RTT.Indentation) + TheoreticalInventoryTxt;

        AdvancedInventoryInformation_RTT."Calendar Week" := LastLine_PTT."Calendar Week Sorting";
        AdvancedInventoryInformation_RTT."Calendar Year" := LastLine_PTT."Calendar Year Sorting";
        AdvancedInventoryInformation_RTT."Calendar Week Sorting" := LastLine_PTT."Calendar Week Sorting";
        AdvancedInventoryInformation_RTT."Calendar Year Sorting" := LastLine_PTT."Calendar Year Sorting";
        AdvancedInventoryInformation_RTT."Item No." := LastLine_PTT."Item No.";
        AdvancedInventoryInformation_RTT.Colour := LastLine_PTT.Colour;
        AdvancedInventoryInformation_RTT."Variant 1" := LastLine_PTT."Variant 1";
        AdvancedInventoryInformation_RTT."Variant 2" := LastLine_PTT."Variant 2";
        AdvancedInventoryInformation_RTT."Variant 3" := LastLine_PTT."Variant 3";
        AdvancedInventoryInformation_RTT."Variant 4" := LastLine_PTT."Variant 4";
        AdvancedInventoryInformation_RTT."Variant 5" := LastLine_PTT."Variant 5";
        AdvancedInventoryInformation_RTT."Variant 6" := LastLine_PTT."Variant 6";
        AdvancedInventoryInformation_RTT."Variant 7" := LastLine_PTT."Variant 7";
        AdvancedInventoryInformation_RTT."Variant 8" := LastLine_PTT."Variant 8";
        AdvancedInventoryInformation_RTT."Variant 9" := LastLine_PTT."Variant 9";
        AdvancedInventoryInformation_RTT."Variant 10" := LastLine_PTT."Variant 10";
        AdvancedInventoryInformation_RTT."Variant 11" := LastLine_PTT."Variant 11";
        AdvancedInventoryInformation_RTT."Variant 12" := LastLine_PTT."Variant 12";
        AdvancedInventoryInformation_RTT."Variant 13" := LastLine_PTT."Variant 13";
        AdvancedInventoryInformation_RTT."Variant 14" := LastLine_PTT."Variant 14";
        AdvancedInventoryInformation_RTT."Variant 15" := LastLine_PTT."Variant 15";
        AdvancedInventoryInformation_RTT."Variant 16" := LastLine_PTT."Variant 16";
        AdvancedInventoryInformation_RTT."Variant 17" := LastLine_PTT."Variant 17";
        AdvancedInventoryInformation_RTT."Variant 18" := LastLine_PTT."Variant 18";
        AdvancedInventoryInformation_RTT."Variant 19" := LastLine_PTT."Variant 19";
        AdvancedInventoryInformation_RTT."Variant 20" := LastLine_PTT."Variant 20";

        //FN ROP 13.06.18...
        AdvancedInventoryInformation_RTT."Variant 21" := LastLine_PTT."Variant 21";
        AdvancedInventoryInformation_RTT."Variant 22" := LastLine_PTT."Variant 22";
        AdvancedInventoryInformation_RTT."Variant 23" := LastLine_PTT."Variant 23";
        AdvancedInventoryInformation_RTT."Variant 24" := LastLine_PTT."Variant 24";
        AdvancedInventoryInformation_RTT."Variant 25" := LastLine_PTT."Variant 25";
        AdvancedInventoryInformation_RTT."Variant 26" := LastLine_PTT."Variant 26";
        AdvancedInventoryInformation_RTT."Variant 27" := LastLine_PTT."Variant 27";
        AdvancedInventoryInformation_RTT."Variant 28" := LastLine_PTT."Variant 28";
        AdvancedInventoryInformation_RTT."Variant 29" := LastLine_PTT."Variant 29";
        AdvancedInventoryInformation_RTT."Variant 30" := LastLine_PTT."Variant 30";
        AdvancedInventoryInformation_RTT."Variant 31" := LastLine_PTT."Variant 31";
        AdvancedInventoryInformation_RTT."Variant 32" := LastLine_PTT."Variant 32";
        AdvancedInventoryInformation_RTT."Variant 33" := LastLine_PTT."Variant 33";
        AdvancedInventoryInformation_RTT."Variant 34" := LastLine_PTT."Variant 34";
        AdvancedInventoryInformation_RTT."Variant 35" := LastLine_PTT."Variant 35";
        AdvancedInventoryInformation_RTT."Variant 36" := LastLine_PTT."Variant 36";
        AdvancedInventoryInformation_RTT."Variant 37" := LastLine_PTT."Variant 37";
        AdvancedInventoryInformation_RTT."Variant 38" := LastLine_PTT."Variant 38";
        AdvancedInventoryInformation_RTT."Variant 39" := LastLine_PTT."Variant 39";
        AdvancedInventoryInformation_RTT."Variant 40" := LastLine_PTT."Variant 40";
        // ...FN ROP 13.06.18

        AdvancedInventoryInformation_RTT.Insert();
    end;

    local procedure ConvertToDate2Friday(var AdvancedInventoryInformation_RTT: Record "BET FN Advanced Inventory Info" temporary)
    var
        DayNumber_L: Integer;
    begin

        AdvancedInventoryInformation_RTT.Reset();
        AdvancedInventoryInformation_RTT.SetFilter("To Date", '<>%1', 0D);
        if AdvancedInventoryInformation_RTT.FindSet() then begin
            repeat
                DayNumber_L := Date2DWY(AdvancedInventoryInformation_RTT."To Date", 1);
                case DayNumber_L of
                    6:
                        begin
                            AdvancedInventoryInformation_RTT."To Date" := CalcDate('<-1D>', AdvancedInventoryInformation_RTT."To Date");
                            AdvancedInventoryInformation_RTT.Modify();
                        end;
                    7:
                        begin
                            AdvancedInventoryInformation_RTT."To Date" := CalcDate('<-2D>', AdvancedInventoryInformation_RTT."To Date");
                            AdvancedInventoryInformation_RTT.Modify();
                        end;
                end;
            until AdvancedInventoryInformation_RTT.Next() = 0;
        end;
    end;
}