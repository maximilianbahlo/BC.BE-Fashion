/// <summary>
/// [store-manager]
/// Modules: 
/// </summary>
codeunit 5079321 "BET FN Mobile Item Info Mgt"
{
    Access = Public;
    Permissions = tabledata "BET FN Colours Assigned" = r,
        tabledata "BET FN Material" = r,
        tabledata "BET FN Mobile Item Info" = ri,
        tabledata "BET FN Season" = r,
        tabledata "BET FN Size Runs Assigned" = r,
        tabledata "Item" = r,
        tabledata "Item Reference" = r,
        tabledata "Item Variant" = r;

    /// <summary>
    /// FindItemVariant.
    /// </summary>
    /// <param name="BETFNMobileItemInfScn">VAR Record "BET FN Mobile Item Inf Scn".</param>
    /// <param name="LocationCode">Code[10].</param>
    procedure FindItemVariant(var BETFNMobileItemInfScn: Record "BET FN Mobile Item Inf Scn"; LocationCode: Code[10])
    var
        Item: Record Item;
        ItemReference: Record "Item Reference";
        ItemVariant: Record "Item Variant";
        GTINNotExistNotification: Notification;
        FoundItemVariant: Boolean;
        GTINCode: Code[20];
        GTINNotExistLbl: Label 'Barcode %1 doesn''t exist.', Comment = '%1';
        ItemVarNotExistErr: Label 'Item %1 has no item variants.', Comment = '%1';
    begin
        if BETFNMobileItemInfScn.Barcode = ' ' then
            exit;

        // Search level 1: GTIN
        GTINCode := '';
        ItemReference.Reset();
        ItemReference.BETFNSetGTINReferenceTypeFilter();
        ItemReference.SetRange("Reference No.", BETFNMobileItemInfScn.Barcode);

        if ItemReference.FindFirst() then begin
            ItemVariant.Get(ItemReference."Item No.", ItemReference."Variant Code");
            GTINCode := CopyStr(ItemReference."Reference No.", 1, MaxStrLen(GTINCode));
            FoundItemVariant := true;
        end;

        // Search level 2: Item reference
        if not FoundItemVariant then begin
            ItemReference.Reset();
            ItemReference.SetRange("Reference No.", BETFNMobileItemInfScn.Barcode);
            ItemReference.SetFilter("Variant Code", '<>''''');

            if ItemReference.FindFirst() then begin
                ItemVariant.Get(ItemReference."Item No.", ItemReference."Variant Code");
                FoundItemVariant := true;
            end else begin
                // fall back to item level if no item variant has been found
                ItemReference.SetRange("Variant Code");

                if ItemReference.FindFirst() then begin
                    ItemVariant.Reset();
                    ItemVariant.SetRange("Item No.", ItemReference."Item No.");

                    if not ItemVariant.FindFirst() then
                        Error(ItemVarNotExistErr, ItemReference."Item No.");

                    FoundItemVariant := true;
                end;
            end;
        end;

        // Search level 3: item "Vendor Item No".
        if not FoundItemVariant then begin
            Item.Reset();
            Item.SetRange("Vendor Item No.", BETFNMobileItemInfScn.Barcode);

            ItemVariant.Reset();
            ItemVariant.SetRange("Item No.", Item."No.");

            if not ItemVariant.FindFirst() then
                Error(ItemVarNotExistErr, Item."No.");

            FoundItemVariant := true;
        end;

        if not FoundItemVariant then begin
            GTINNotExistNotification.Message(StrSubstNo(GTINNotExistLbl, BETFNMobileItemInfScn.Barcode));
            GTINNotExistNotification.Scope(NotificationScope::LocalScope);
            GTINNotExistNotification.Send();
        end
        else
            ModelInsert(ItemVariant, LocationCode, GTINCode);

    end;

    /// <summary>
    /// ModelInsert.
    /// </summary>
    /// <param name="ItemVariant">Record "Item Variant".</param>
    /// <param name="LocationCode">Code[10].</param>
    /// <param name="EANCode">Code[20].</param>
    procedure ModelInsert(ItemVariant: Record "Item Variant"; LocationCode: Code[10]; EANCode: Code[20])
    var
        BETFNColoursAssigned: Record "BET FN Colours Assigned";
        ItemReference: Record "Item Reference";
        BETFNMaterial: Record "BET FN Material";
        TempBETFNMobileItemInfo: Record "BET FN Mobile Item Info" temporary;
        BETFNSeason: Record "BET FN Season";
        BETFNSizeRunsAssigned: Record "BET FN Size Runs Assigned";
        Item: Record Item;
        BETFNSalesPriceCalcFuncs: Codeunit "BET FN Sales Price Calc Funcs";
        IsHandled: Boolean;
    begin
        Item.Get(ItemVariant."Item No.");
        BETFNColoursAssigned.Get(ItemVariant."Item No.", ItemVariant."BET FN Colour");
        BETFNSizeRunsAssigned.Get(ItemVariant."BET FN Size Run", ItemVariant."Item No.");

        if EANCode = '' then begin
            ItemReference.Reset();
            ItemReference.BETFNSetGTINReferenceTypeFilter();
            ItemReference.SetRange("Item No.", ItemVariant."Item No.");
            ItemReference.SetRange("Variant Code", ItemVariant.Code);

            if ItemReference.FindFirst() then
                EANCode := CopyStr(ItemReference."Reference No.", 1, MaxStrLen(EANCode));
        end;

        TempBETFNMobileItemInfo.Init();
        TempBETFNMobileItemInfo."EAN Code" := EANCode;
        TempBETFNMobileItemInfo."Item No." := ItemVariant."Item No.";
        TempBETFNMobileItemInfo."Item No. 2" := Item."No. 2";
        TempBETFNMobileItemInfo."Variant Code" := ItemVariant.Code;

        if (ItemVariant.Description <> '') or (ItemVariant."Description 2" <> '') then begin
            TempBETFNMobileItemInfo."Item Description" := ItemVariant.Description;
            TempBETFNMobileItemInfo."Item Description 2" := ItemVariant."Description 2";
        end else begin
            TempBETFNMobileItemInfo."Item Description" := Item.Description;
            TempBETFNMobileItemInfo."Item Description 2" := Item."Description 2";
        end;

        TempBETFNMobileItemInfo."Colour Code" := BETFNColoursAssigned."Colour Code";
        TempBETFNMobileItemInfo."Colour Description" := CopyStr(BETFNColoursAssigned."Colour Code" + ' ' + BETFNColoursAssigned."Colour Description", 1, 250);
        TempBETFNMobileItemInfo."Size Run Code" := ItemVariant."BET FN Size Run";
        TempBETFNMobileItemInfo."Size Run Description" := CopyStr(ItemVariant."BET FN Size Run" + ' ' + BETFNSizeRunsAssigned.Description, 1, 250);
        TempBETFNMobileItemInfo."Size Code" := ItemVariant."BET FN Size";

        OnBeforeGetMaterial(TempBETFNMobileItemInfo, Item, IsHandled);
        if not IsHandled then
            if Item."BET FN Main Material" <> '' then begin
                BETFNMaterial.Get(Item."BET FN Main Material");
                TempBETFNMobileItemInfo."Material Code" := BETFNMaterial.Code;
                TempBETFNMobileItemInfo."Material Description" := CopyStr(BETFNMaterial.Code + ' ' + BETFNMaterial.Description, 1, 100);
            end;

        TempBETFNMobileItemInfo."Brand Code" := Item."BET FN Brand";

        Item.CalcFields("BET FN Brand Description", "BET FN Division Description", "BET FN Main Waregroup Desc", "BET FN Item Category Desc",
        "BET FN FDim1 Description", "BET FN FDim2 Description", "BET FN FDim3 Description", "BET FN FDim4 Description", "BET FN FDim5 Description",
        "BET FN FDim6 Description", "BET FN FDim7 Description", "BET FN FDim8 Description", "BET FN FDim9 Description", "BET FN FDim10 Description");

        TempBETFNMobileItemInfo."Brand Description" := CopyStr(Item."BET FN Brand" + ' ' + Item."BET FN Brand Description", 1, 100);

        TempBETFNMobileItemInfo."Division Code" := Item."BET FN Division";
        TempBETFNMobileItemInfo."Division Description" := CopyStr(Item."BET FN Division" + ' ' + Item."BET FN Division Description", 1, 100);
        TempBETFNMobileItemInfo."Main Waregroup Code" := Item."BET FN Main Waregroup";
        TempBETFNMobileItemInfo."Main Waregroup Description" := CopyStr(Item."BET FN Main Waregroup" + ' ' + Item."BET FN Main Waregroup Desc", 1, 100);
        TempBETFNMobileItemInfo."Item Category Code" := CopyStr(Item."Item Category Code", 1, 10);
        TempBETFNMobileItemInfo."Item Category Description" := CopyStr(Item."Item Category Code" + ' ' + Item."BET FN Item Category Desc", 1, 100);

        if Item."BET FN Season" <> '' then begin
            BETFNSeason.Get(Item."BET FN Season");
            TempBETFNMobileItemInfo."Season Code" := Item."BET FN Season";
            TempBETFNMobileItemInfo."Season Description" := CopyStr(Item."BET FN Season" + ' ' + BETFNSeason.Description, 1, 10);
        end;

        TempBETFNMobileItemInfo."Location Code" := LocationCode;

        TempBETFNMobileItemInfo.FDim1 := Item."BET FN FDim1";
        TempBETFNMobileItemInfo."FDim1 Description" := CopyStr(Item."BET FN FDim1" + ' ' + Item."BET FN FDim1 Description", 1, 100);
        TempBETFNMobileItemInfo.FDim2 := Item."BET FN FDim2";
        TempBETFNMobileItemInfo."FDim2 Description" := CopyStr(Item."BET FN FDim2" + ' ' + Item."BET FN FDim2 Description", 1, 100);
        TempBETFNMobileItemInfo.FDim3 := Item."BET FN FDim3";
        TempBETFNMobileItemInfo."FDim3 Description" := CopyStr(Item."BET FN FDim3" + ' ' + Item."BET FN FDim3 Description", 1, 100);
        TempBETFNMobileItemInfo.FDim4 := Item."BET FN FDim4";
        TempBETFNMobileItemInfo."FDim4 Description" := CopyStr(Item."BET FN FDim4" + ' ' + Item."BET FN FDim4 Description", 1, 100);
        TempBETFNMobileItemInfo.FDim5 := Item."BET FN FDim5";
        TempBETFNMobileItemInfo."FDim5 Description" := CopyStr(Item."BET FN FDim5" + ' ' + Item."BET FN FDim5 Description", 1, 100);
        TempBETFNMobileItemInfo.FDim6 := Item."BET FN FDim6";
        TempBETFNMobileItemInfo."FDim6 Description" := CopyStr(Item."BET FN FDim6" + ' ' + Item."BET FN FDim6 Description", 1, 100);
        TempBETFNMobileItemInfo.FDim7 := Item."BET FN FDim7";
        TempBETFNMobileItemInfo."FDim7 Description" := CopyStr(Item."BET FN FDim7" + ' ' + Item."BET FN FDim7 Description", 1, 100);
        TempBETFNMobileItemInfo.FDim8 := Item."BET FN FDim8";
        TempBETFNMobileItemInfo."FDim8 Description" := CopyStr(Item."BET FN FDim8" + ' ' + Item."BET FN FDim8 Description", 1, 100);
        TempBETFNMobileItemInfo.FDim9 := Item."BET FN FDim9";
        TempBETFNMobileItemInfo."FDim9 Description" := CopyStr(Item."BET FN FDim9" + ' ' + Item."BET FN FDim9 Description", 1, 100);
        TempBETFNMobileItemInfo.FDim10 := Item."BET FN FDim10";
        TempBETFNMobileItemInfo."FDim10 Description" := CopyStr(Item."BET FN FDim10" + ' ' + Item."BET FN FDim10 Description", 1, 100);

        TempBETFNMobileItemInfo."Unit Price" := BETFNSalesPriceCalcFuncs.GetGrossSalesPriceForLocation_FN("Sales Line Type"::Item, TempBETFNMobileItemInfo."Item No.", ItemVariant."Code", TempBETFNMobileItemInfo."Location Code", '', WorkDate());
        TempBETFNMobileItemInfo."Inventory on Store" := GetInventory(TempBETFNMobileItemInfo, ItemVariant);
        TempBETFNMobileItemInfo.Insert();

        TempBETFNMobileItemInfo.Get(TempBETFNMobileItemInfo."EAN Code");
        Page.Run(Page::"BET FN Mobile Item Info", TempBETFNMobileItemInfo);
    end;

    /// <summary>
    /// ShowItemSizesAndInventory.
    /// </summary>
    /// <param name="BETFNMobileItemInfo">Record "BET FN Mobile Item Info".</param>
    [Obsolete('#38558: is not used and will be removed', '26.3')]
    procedure ShowItemSizesAndInventory(BETFNMobileItemInfo: Record "BET FN Mobile Item Info")
    var
#pragma warning disable AL0432    
        BETFNEAN: Record "BET FN EAN";
#pragma warning restore AL0432
        TempBETFNMobileItemSizes: Record "BET FN Mobile Item Sizes" temporary;
        ItemVariant: Record "Item Variant";
        BETFNSalesPriceCalcFuncs: Codeunit "BET FN Sales Price Calc Funcs";
        BETFNMobileSizeInfo: Page "BET FN Mobile Size Info";
        Counter: Integer;
    begin
        ItemVariant.Reset();
        ItemVariant.SetCurrentKey("BET FN Size Run", "BET FN Size", "BET FN Colour", "BET FN Sequence", "BET FN Sequence Size");
        ItemVariant.SetRange("Item No.", BETFNMobileItemInfo."Item No.");
        ItemVariant.SetRange("BET FN Colour", BETFNMobileItemInfo."Colour Code");
        if ItemVariant.FindSet() then begin
            Counter := 1;
            repeat
                TempBETFNMobileItemSizes.Init();
                TempBETFNMobileItemSizes."Entry No." := Counter;
                Counter := Counter + 1;
                TempBETFNMobileItemSizes."Size Run Code" := ItemVariant."BET FN Size Run";
                TempBETFNMobileItemSizes."Size Code" := ItemVariant."BET FN Size";
                TempBETFNMobileItemSizes."Unit price" := BETFNSalesPriceCalcFuncs.GetGrossSalesPriceForLocation_FN("Sales Line Type"::Item, BETFNMobileItemInfo."Item No.", ItemVariant."Code", BETFNMobileItemInfo."Location Code", '', WorkDate());
                TempBETFNMobileItemSizes.Inventory := GetInventory(BETFNMobileItemInfo, ItemVariant);
                TempBETFNMobileItemSizes."Variant Code" := ItemVariant.Code;
                TempBETFNMobileItemSizes.Insert();
            until ItemVariant.Next() = 0;
        end;

        BETFNMobileSizeInfo.LookupMode(true);
        BETFNMobileSizeInfo.SetTemporaryRecord(TempBETFNMobileItemSizes);
        if BETFNMobileSizeInfo.RunModal() = Action::LookupOK then begin
            BETFNMobileSizeInfo.GetRecord(TempBETFNMobileItemSizes);
            ItemVariant.Get(BETFNMobileItemInfo."Item No.", TempBETFNMobileItemSizes."Variant Code");
            BETFNEAN.SetRange("Variant Code", ItemVariant.Code);
            BETFNEAN.SetRange(Size, ItemVariant."BET FN Size");
            ModelInsert(ItemVariant, BETFNMobileItemInfo."Location Code", BETFNEAN.Code);
        end;
    end;

    local procedure GetInventory(var BETFNMobileItemInfo: Record "BET FN Mobile Item Info"; var ItemVariant: Record "Item Variant"): Decimal
    var
        ValueEntry: Record "Value Entry";
    begin
        ValueEntry.Reset();
        ValueEntry.SetCurrentKey("Item No.", "Valuation Date", "Location Code", "Variant Code");
        ValueEntry.SetRange("Item No.", BETFNMobileItemInfo."Item No.");
        ValueEntry.SetRange("Variant Code", ItemVariant.Code);
        ValueEntry.SetRange("Location Code", BETFNMobileItemInfo."Location Code");
        ValueEntry.CalcSums("Item Ledger Entry Quantity");
        exit(ValueEntry."Item Ledger Entry Quantity");
    end;

    [IntegrationEvent(false, false)]
    local procedure OnBeforeGetMaterial(var BETFNMobileItemInfo: Record "BET FN Mobile Item Info" temporary; Item: Record Item; var IsHandled: Boolean)
    begin
    end;
}