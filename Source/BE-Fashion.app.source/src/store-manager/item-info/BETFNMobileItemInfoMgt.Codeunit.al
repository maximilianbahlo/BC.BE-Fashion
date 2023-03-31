/// <summary>
/// [store-manager]
/// Modules: 
/// </summary>
codeunit 5079321 "BET FN Mobile Item Info Mgt"
{

    trigger OnRun()
    begin

    end;

    procedure FindItemVariant(var BETFNMobileItemSearch: Record "BET FN Mobile Item Inf Scn"; LocationCode: Code[10])
    var
        BETFNEAN: Record "BET FN EAN";
        Item: Record Item;
        ItemReference: Record "Item Reference";
        ItemVariant: Record "Item Variant";
        EANNotExistNotification: Notification;
        FoundItemVariant: Boolean;
        EANCode: Code[20];
        EANNotExistLbl: Label 'Barcode %1 doesn''t exist.';
        ItemVarNotExistErr: Label 'Item %1 has no item variants.';
    begin
        if BETFNMobileItemSearch.Barcode = ' ' then begin
            exit;
        end;

        // Search level 1: EAN
        EANCode := '';
        if BETFNEAN.Get(BETFNMobileItemSearch.Barcode) then begin
            ItemVariant.Get(BETFNEAN."Item No.", BETFNEAN."Variant Code");
            EANCode := BETFNEAN.Code;
            FoundItemVariant := true;
        end;

        // Search level 2: Item reference
        If not FoundItemVariant then begin
            ItemReference.Reset();
            ItemReference.SetRange("Reference No.", BETFNMobileItemSearch.Barcode);
            ItemReference.SetFilter("Variant Code", '<>''''');
            If ItemReference.FindFirst() then begin
                ItemVariant.Get(ItemReference."Item No.", ItemReference."Variant Code");
                FoundItemVariant := true;
            end else begin
                // fall back to item level if no item variant has been found
                ItemReference.SetRange("Variant Code");
                If ItemReference.FindFirst() then begin
                    ItemVariant.Reset();
                    ItemVariant.SetRange("Item No.", ItemReference."Item No.");
                    if not ItemVariant.FindFirst() then
                        Error(ItemVarNotExistErr, ItemReference."Item No.");
                    FoundItemVariant := true;
                end;
            end;
        end;

        // Search level 3: item "Vendor Item No".
        If not FoundItemVariant then begin
            Item.Reset();
            Item.SetRange("Vendor Item No.", BETFNMobileItemSearch.Barcode);
            ItemVariant.Reset();
            ItemVariant.SetRange("Item No.", Item."No.");
            if not ItemVariant.FindFirst() then
                Error(ItemVarNotExistErr, Item."No.");
            FoundItemVariant := true;
        end;

        if not FoundItemVariant then begin
            EANNotExistNotification.Message := StrSubstNo(EANNotExistLbl, BETFNMobileItemSearch.Barcode);
            EANNotExistNotification.Scope := NotificationScope::LocalScope;
            EANNotExistNotification.Send();
        end
        else
            ModelInsert(ItemVariant, LocationCode, EANCode);

    end;

    procedure ModelInsert(ItemVariant: Record "Item Variant"; LocationCode: Code[10]; EANCode: Code[20])
    var
        BETFNMobileItemInfo: Record "BET FN Mobile Item Info";
        BETFNMobileItemInfoPage: Page "BET FN Mobile Item Info";
        Item: Record Item;
        BETFNColoursAssigned: Record "BET FN Colours Assigned";
        BETFNSizeRunsAssigned: Record "BET FN Size Runs Assigned";
        BETFNMaterial: Record "BET FN Material";
        BETFNSeason: Record "BET FN Season";
        BETFNEAN: Record "BET FN EAN";
        BETFNSalesPriceCalcFuncs: Codeunit "BET FN Sales Price Calc Funcs";
    begin
        Location := LocationCode;
        Item.Get(ItemVariant."Item No.");
        BETFNColoursAssigned.Get(ItemVariant."Item No.", ItemVariant."BET FN Colour");
        BETFNSizeRunsAssigned.Get(ItemVariant."BET FN Size Run", ItemVariant."Item No.");

        if EANCode = '' then begin
            BETFNEAN.Reset();
            BETFNEAN.SetRange("Item No.", ItemVariant."Item No.");
            BETFNEAN.SetRange("Variant Code", ItemVariant.Code);
            if BETFNEAN.FindFirst() then begin
                EANCode := BETFNEAN.Code;
            end;
        end;

        BETFNMobileItemInfo.Init();
        BETFNMobileItemInfo."EAN Code" := EANCode;
        BETFNMobileItemInfo."Item No." := ItemVariant."Item No.";
        BETFNMobileItemInfo."Item No. 2" := Item."No. 2";
        BETFNMobileItemInfo."Variant Code" := ItemVariant.Code;

        if (ItemVariant.Description <> '') or (ItemVariant."Description 2" <> '') then begin
            BETFNMobileItemInfo."Item Description" := ItemVariant.Description;
            BETFNMobileItemInfo."Item Description 2" := ItemVariant."Description 2";
        end else begin
            BETFNMobileItemInfo."Item Description" := Item.Description;
            BETFNMobileItemInfo."Item Description 2" := Item."Description 2";
        end;

        BETFNMobileItemInfo."Colour Code" := BETFNColoursAssigned."Colour Code";
        BETFNMobileItemInfo."Colour Description" := StrSubstNo('%1', BETFNColoursAssigned."Colour Code" + ' ' + BETFNColoursAssigned."Colour Description");
        BETFNMobileItemInfo."Size Run Code" := ItemVariant."BET FN Size Run";
        BETFNMobileItemInfo."Size Run Description" := StrSubstNo('%1', ItemVariant."BET FN Size Run" + ' ' + BETFNSizeRunsAssigned.Description);
        BETFNMobileItemInfo."Size Code" := ItemVariant."BET FN Size";

        if Item."BET FN Main Material" <> '' then begin
            BETFNMaterial.Get(Item."BET FN Main Material");
            BETFNMobileItemInfo."Material Code" := BETFNMaterial.Code;
            BETFNMobileItemInfo."Material Description" := StrSubstNo('%1', BETFNMaterial.Code + ' ' + BETFNMaterial.Description);
        end;

        BETFNMobileItemInfo."Brand Code" := Item."BET FN Brand";

        Item.CalcFields("BET FN Brand Description", "BET FN Division Description", "BET FN Main Waregroup Desc", "BET FN Item Category Desc",
        "BET FN FDim1 Description", "BET FN FDim2 Description", "BET FN FDim3 Description", "BET FN FDim4 Description", "BET FN FDim5 Description",
        "BET FN FDim6 Description", "BET FN FDim7 Description", "BET FN FDim8 Description", "BET FN FDim9 Description", "BET FN FDim10 Description");

        BETFNMobileItemInfo."Brand Description" := StrSubstNo('%1', Item."BET FN Brand" + ' ' + Item."BET FN Brand Description");

        BETFNMobileItemInfo."Division Code" := Item."BET FN Division";
        BETFNMobileItemInfo."Division Description" := StrSubstNo('%1', Item."BET FN Division" + ' ' + Item."BET FN Division Description");
        BETFNMobileItemInfo."Main Waregroup Code" := Item."BET FN Main Waregroup";
        BETFNMobileItemInfo."Main Waregroup Description" := StrSubstNo('%1', Item."BET FN Main Waregroup" + ' ' + Item."BET FN Main Waregroup Desc");
        BETFNMobileItemInfo."Item Category Code" := Item."Item Category Code";
        BETFNMobileItemInfo."Item Category Description" := StrSubstNo('%1', Item."Item Category Code" + ' ' + Item."BET FN Item Category Desc");

        if Item."BET FN Season" <> '' then begin
            BETFNSeason.Get(Item."BET FN Season");
            BETFNMobileItemInfo."Season Code" := Item."BET FN Season";
            BETFNMobileItemInfo."Season Description" := StrSubstNo('%1', Item."BET FN Season" + ' ' + BETFNSeason.Description);
        end;

        BETFNMobileItemInfo."Location Code" := LocationCode;

        BETFNMobileItemInfo.FDim1 := Item."BET FN FDim1";
        BETFNMobileItemInfo."FDim1 Description" := StrSubstNo('%1', Item."BET FN FDim1" + ' ' + Item."BET FN FDim1 Description");
        BETFNMobileItemInfo.FDim2 := Item."BET FN FDim2";
        BETFNMobileItemInfo."FDim2 Description" := StrSubstNo('%1', Item."BET FN FDim2" + ' ' + Item."BET FN FDim2 Description");
        BETFNMobileItemInfo.FDim3 := Item."BET FN FDim3";
        BETFNMobileItemInfo."FDim3 Description" := StrSubstNo('%1', Item."BET FN FDim3" + ' ' + Item."BET FN FDim3 Description");
        BETFNMobileItemInfo.FDim4 := Item."BET FN FDim4";
        BETFNMobileItemInfo."FDim4 Description" := StrSubstNo('%1', Item."BET FN FDim4" + ' ' + Item."BET FN FDim4 Description");
        BETFNMobileItemInfo.FDim5 := Item."BET FN FDim5";
        BETFNMobileItemInfo."FDim5 Description" := StrSubstNo('%1', Item."BET FN FDim5" + ' ' + Item."BET FN FDim5 Description");
        BETFNMobileItemInfo.FDim6 := Item."BET FN FDim6";
        BETFNMobileItemInfo."FDim6 Description" := StrSubstNo('%1', Item."BET FN FDim6" + ' ' + Item."BET FN FDim6 Description");
        BETFNMobileItemInfo.FDim7 := Item."BET FN FDim7";
        BETFNMobileItemInfo."FDim7 Description" := StrSubstNo('%1', Item."BET FN FDim7" + ' ' + Item."BET FN FDim7 Description");
        BETFNMobileItemInfo.FDim8 := Item."BET FN FDim8";
        BETFNMobileItemInfo."FDim8 Description" := StrSubstNo('%1', Item."BET FN FDim8" + ' ' + Item."BET FN FDim8 Description");
        BETFNMobileItemInfo.FDim9 := Item."BET FN FDim9";
        BETFNMobileItemInfo."FDim9 Description" := StrSubstNo('%1', Item."BET FN FDim9" + ' ' + Item."BET FN FDim9 Description");
        BETFNMobileItemInfo.FDim10 := Item."BET FN FDim10";
        BETFNMobileItemInfo."FDim10 Description" := StrSubstNo('%1', Item."BET FN FDim10" + ' ' + Item."BET FN FDim10 Description");

        BETFNMobileItemInfo."Unit Price" := BETFNSalesPriceCalcFuncs.GetGrossSalesPriceForLocation_FN("Sales Line Type"::"Item", BETFNMobileItemInfo."Item No.", ItemVariant."Code", BETFNMobileItemInfo."Location Code", WorkDate());

        BETFNMobileItemInfo.Insert();

        BETFNMobileItemInfo.Get(BETFNMobileItemInfo."EAN Code");
        Page.Run(Page::"BET FN Mobile Item Info", BETFNMobileItemInfo);
    end;

    procedure ShowItemSizesAndInventory(BETFNMobileItemInfo: Record "BET FN Mobile Item Info")
    var
        TempBETFNItemInvertory: Record "BET FN Mobile Item Sizes" temporary;
        BETFNMobileSizeInfo: Page "BET FN Mobile Size Info";
        ItemVariant: Record "Item Variant";
        BETFNSalesPriceCalcFuncs: Codeunit "BET FN Sales Price Calc Funcs";
        BETFNEAN: Record "BET FN EAN";
        Counter: Integer;
    begin
        ItemVariant.Reset();
        ItemVariant.SetCurrentKey("BET FN Size Run", "BET FN Size", "BET FN Colour", "BET FN Sequence", "BET FN Sequence Size");
        ItemVariant.SetRange("Item No.", BETFNMobileItemInfo."Item No.");
        ItemVariant.SetRange("BET FN Colour", BETFNMobileItemInfo."Colour Code");
        if ItemVariant.FindSet() then begin
            Counter := 1;
            repeat
                TempBETFNItemInvertory.Init();
                TempBETFNItemInvertory."Entry No." := Counter;
                Counter := Counter + 1;
                TempBETFNItemInvertory."Size Run Code" := ItemVariant."BET FN Size Run";
                TempBETFNItemInvertory."Size Code" := ItemVariant."BET FN Size";
                TempBETFNItemInvertory."Unit price" := BETFNSalesPriceCalcFuncs.GetGrossSalesPriceForLocation_FN("Sales Line Type"::"Item", BETFNMobileItemInfo."Item No.", ItemVariant."Code", BETFNMobileItemInfo."Location Code", WorkDate());
                TempBETFNItemInvertory.Inventory := GetInventory(BETFNMobileItemInfo, ItemVariant);
                TempBETFNItemInvertory."Variant Code" := ItemVariant.Code;
                TempBETFNItemInvertory.Insert();
            until ItemVariant.Next() = 0;
        end;

        BETFNMobileSizeInfo.LookupMode(true);
        BETFNMobileSizeInfo.SetTemporaryRecord(TempBETFNItemInvertory);
        if BETFNMobileSizeInfo.RunModal() = Action::LookupOK then begin
            BETFNMobileSizeInfo.GetRecord(TempBETFNItemInvertory);
            ItemVariant.Get(BETFNMobileItemInfo."Item No.", TempBETFNItemInvertory."Variant Code");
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

    var
        Location: Code[10];

}