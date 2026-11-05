/// <summary>
/// Provides functionality for MDE general processes.
/// Modules: [pmde]
/// </summary>
codeunit 5407666 "BET FN MDE General Mgt"
{
    Access = Public;
    Permissions = tabledata "BET FN BE Warehouse Setup" = r,
        tabledata "BET FN Package Header" = r,
        tabledata "BET FN Picking Carriage Header" = r,
        tabledata "BET FN Picking Carriage Line" = r,
        tabledata "Bin" = r,
        tabledata "Bin Content" = r,
        tabledata "Item" = r,
        tabledata "Item Reference" = r,
        tabledata "Item Ledger Entry" = r,
        tabledata "Item Tracking Code" = r,
        tabledata "Item Variant" = r,
        tabledata "BET FN Identification Card" = r,
        tabledata "Location" = r,
        tabledata "Reservation Entry" = r,
        tabledata "User Setup" = r,
        tabledata "Warehouse Activity Header" = rm,
        tabledata "Warehouse Activity Line" = r,
        tabledata "Warehouse Employee" = r,
        tabledata "Warehouse Receipt Header" = r,
        tabledata "Warehouse Receipt Line" = r,
        tabledata "Warehouse Shipment Header" = r;

    /// <summary>
    /// Determines the corresponding value of Enum "BET FN MDE Scanned Value" for a scanned barcode
    /// </summary>
    /// <param name="Value"></param>
    /// <returns>Value of Enum "BET FN MDE Scanned Value" depending on the scanned barcode</returns>
    procedure WhatIsScanned(Value: Code[50]) BETFNMDEScannedValue: Enum "BET FN MDE Scanned Value"
    var
        BETFNPackageHeader: Record "BET FN Package Header";
        BETFNPickingCarriageHeader: Record "BET FN Picking Carriage Header";
        BETFNPickingCarriageLine: Record "BET FN Picking Carriage Line";
        Bin: Record Bin;
        ItemReference: Record "Item Reference";
        WarehouseActivityHeader: Record "Warehouse Activity Header";
        WarehouseActivityLine: Record "Warehouse Activity Line";
        WarehouseEmployee: Record "Warehouse Employee";
        WarehouseReceiptHeader: Record "Warehouse Receipt Header";
        Location: Record Location;
        Item: Record Item;
        IsHandled: Boolean;
        DecimalBuffer: Decimal;
    begin
        OnBeforeWhatIsScanned(CopyStr(Value, 1, 20), BETFNMDEScannedValue, IsHandled);
        if IsHandled then
            exit(BETFNMDEScannedValue);

        // 0 --> kein richtiger Code
        // 1 --> Lageraktivität und WA
        // 2 --> Stellplatz
        // 3 --> EAN
        // 4 --> Lagerort
        // 5 --> Menge
        // 6 --> Paket
        // 7 --> Wareneingang
        // 8--> Kommissionierwaagen (Multi Kom)
        // 9--> Behälternummer (Multi Kom)

        // Lageraktivität
        if (StrLen(Value) <= MaxStrLen(WarehouseActivityHeader."No.")) then begin
            Clear(WarehouseActivityHeader);
            WarehouseActivityHeader.SetRange("No.", Value);
            if not WarehouseActivityHeader.IsEmpty() then
                exit(Enum::"BET FN MDE Scanned Value"::WAH);
        end;

        if StrLen(Value) <= MaxStrLen(WarehouseActivityLine."Whse. Document No.") then begin
            Clear(WarehouseActivityLine);
            WarehouseActivityLine.SetCurrentKey("Whse. Document No.", "Whse. Document Type", "Activity Type", "Whse. Document Line No.", "Action Type", "Unit of Measure Code", "Original Breakbulk", "Breakbulk No.", "Lot No.", "Serial No.", "Assemble to Order");
            WarehouseActivityLine.SetRange("Whse. Document Type", WarehouseActivityLine."Whse. Document Type"::Shipment);
            WarehouseActivityLine.SetRange("Whse. Document No.", Value);
            if not WarehouseActivityLine.IsEmpty() then
                exit(Enum::"BET FN MDE Scanned Value"::WAH);
        end;

        // Stellplatz
        if (StrLen(Value) <= MaxStrLen(Bin.Code)) then begin
            Clear(Bin);
            Bin.SetRange(Code, Value);
            if not Bin.IsEmpty() then
                exit(Enum::"BET FN MDE Scanned Value"::Bin);
        end;

        //Regalnr.
        if (StrLen(Value) <= MaxStrLen(Item."Shelf No.")) then begin
            Clear(Item);
            Item.SetCurrentKey("Shelf No.");
            Item.SetRange("Shelf No.", Value);
            if not Item.IsEmpty() then
                exit(Enum::"BET FN MDE Scanned Value"::Bin);
        end;

        // EAN
        if (StrLen(Value) <= 20) then begin
            ItemReference.Reset();
            ItemReference.BETFNSetGTINReferenceTypeFilter();
            ItemReference.SetRange("Reference No.", Value);

            if ItemReference.FindFirst() then
                exit(Enum::"BET FN MDE Scanned Value"::EAN);
        end;

        OnAfterCheckGTINValue(Value, ItemReference, BETFNMDEScannedValue, IsHandled);

        if IsHandled then
            exit(BETFNMDEScannedValue);

        // Lagerort
        if StrLen(Value) <= MaxStrLen(Location.Code) then
            if WarehouseEmployee.Get(UserId(), CopyStr(Value, 1, MaxStrLen(Location.Code))) then
                exit(Enum::"BET FN MDE Scanned Value"::Location);

        // 8 - Kommissionierwagen
        if (StrLen(Value) <= MaxStrLen(BETFNPickingCarriageHeader."No.")) then begin
            Clear(BETFNPickingCarriageHeader);
            if BETFNPickingCarriageHeader.Get(CopyStr(Value, 1, MaxStrLen(BETFNPickingCarriageHeader."No."))) then
                exit(Enum::"BET FN MDE Scanned Value"::"Picking Trolley");
        end;

        // 9 --> Behälternummer
        if (StrLen(Value) <= MaxStrLen(BETFNPickingCarriageLine.Barcode)) then begin
            Clear(BETFNPickingCarriageLine);
            BETFNPickingCarriageLine.SetCurrentKey(Barcode);
            BETFNPickingCarriageLine.SetRange(Barcode, Value);
            if not BETFNPickingCarriageLine.IsEmpty() then
                exit(Enum::"BET FN MDE Scanned Value"::Container);
        end;


        ItemReference.Reset();
        ItemReference.SetCurrentKey("Reference Type", "Reference No.");
        ItemReference.SetRange("Reference Type", ItemReference."Reference Type"::"Bar Code");
        ItemReference.SetRange("Reference No.", Value);
        if ItemReference.Count() = 1 then
            exit(Enum::"BET FN MDE Scanned Value"::EAN);  //wie EAN behandeln

        if Evaluate(DecimalBuffer, Value) and (DecimalBuffer < 99999) then
            exit(Enum::"BET FN MDE Scanned Value"::Quantity);

        if (StrLen(Value) <= MaxStrLen(BETFNPackageHeader."No.")) then
            if BETFNPackageHeader.Get(CopyStr(Value, 1, MaxStrLen(BETFNPackageHeader."No."))) then
                exit(Enum::"BET FN MDE Scanned Value"::Package);

        if (StrLen(Value) <= MaxStrLen(WarehouseReceiptHeader."No.")) then
            if WarehouseReceiptHeader.Get(CopyStr(Value, 1, MaxStrLen(WarehouseReceiptHeader."No."))) then
                exit(Enum::"BET FN MDE Scanned Value"::"Whse. Receipt");

        // kein richtiger Code
        exit(Enum::"BET FN MDE Scanned Value"::Error);
    end;

    procedure ResolvePickingItemScan(ScanValue: Text; PickingContext: Record "BET FN MDE Process"; var ScanResult: Record "BET FN MDE Process" temporary; var KnownIdentity: Boolean; var ErrorText: Text): Boolean
    var
        WarehouseSetup: Record "BET FN BE Warehouse Setup";
        IdentificationCard: Record "BET FN Identification Card";
        Item: Record Item;
        ItemLedgerEntry: Record "Item Ledger Entry";
        ItemReference: Record "Item Reference";
        ItemTrackingCode: Record "Item Tracking Code";
        ItemVariant: Record "Item Variant";
        TempCandidate: Record "BET FN MDE Process" temporary;
        ScanCode: Code[50];
        IdentityCode: Code[50];
        IsHandled: Boolean;
        Success: Boolean;
        SerialTracked: Boolean;
        LotTracked: Boolean;
        LengthErr: Label 'Picking %1 in location %2 requires a scan of 1 to 50 characters. Scan the complete existing identity or item reference.', Comment = '%1 = pick, %2 = location';
        UnknownErr: Label 'Picking %1 in bin %2 does not recognize scan %3. Check the existing identity or item reference.', Comment = '%1 = pick, %2 = bin, %3 = scan';
        IdentityErr: Label 'Picking %1 has invalid identity data for item %2, variant %3. Check its existing identification card, variant and tracking setup.', Comment = '%1 = pick, %2 = item, %3 = variant';
        SerialErr: Label 'Picking %1 requires the existing serial number for item %2. Scan the serial identity, not a GTIN, reference or lot.', Comment = '%1 = pick, %2 = item';
        LotErr: Label 'Picking %1 requires the existing lot number for item %2. Scan the lot identity, not a GTIN or reference.', Comment = '%1 = pick, %2 = item';
    begin
        Clear(ScanResult);
        Clear(ErrorText);
        KnownIdentity := false;
        if (ScanValue = '') or (StrLen(ScanValue) > MaxStrLen(ScanCode)) then begin
            ErrorText := StrSubstNo(LengthErr, PickingContext."Source Document No.", PickingContext."Location Code");
            exit(false);
        end;
        ScanCode := CopyStr(ScanValue, 1, MaxStrLen(ScanCode));
        WarehouseSetup.Get();
        if WarehouseSetup."Main ScanPage enable Ident No." then begin
            if StrLen(ScanCode) <= MaxStrLen(IdentificationCard."No.") then
                if IdentificationCard.Get(CopyStr(ScanCode, 1, MaxStrLen(IdentificationCard."No."))) then begin
                    KnownIdentity := true;
                    TempCandidate."Item No." := IdentificationCard."Item No.";
                    TempCandidate."Variant Code" := IdentificationCard."Variant Code";
                    if Item.Get(IdentificationCard."Item No.") then
                        if Item."Item Tracking Code" <> '' then
                            if ItemTrackingCode.Get(Item."Item Tracking Code") then
                                if ItemTrackingCode."SN Specific Tracking" or ItemTrackingCode."SN Warehouse Tracking" then begin
                                    TempCandidate."Serial No." := IdentificationCard."No.";
                                    TempCandidate."Lot No." := IdentificationCard."Main Ident No.";
                                end else
                                    if ItemTrackingCode."Lot Specific Tracking" or ItemTrackingCode."Lot Warehouse Tracking" then
                                        TempCandidate."Lot No." := IdentificationCard."No.";
                end;
            if not KnownIdentity then begin
                ItemLedgerEntry.SetRange("Location Code", PickingContext."Location Code");
                ItemLedgerEntry.SetRange("Serial No.", ScanCode);
                KnownIdentity := ItemLedgerEntry.FindFirst();
                if not KnownIdentity then begin
                    ItemLedgerEntry.SetRange("Serial No.");
                    ItemLedgerEntry.SetRange("Lot No.", ScanCode);
                    KnownIdentity := ItemLedgerEntry.FindFirst();
                end;
                if KnownIdentity then begin
                    TempCandidate."Item No." := ItemLedgerEntry."Item No.";
                    TempCandidate."Variant Code" := ItemLedgerEntry."Variant Code";
                    if ItemLedgerEntry."Serial No." = ScanCode then
                        TempCandidate."Serial No." := ItemLedgerEntry."Serial No.";
                    TempCandidate."Lot No." := ItemLedgerEntry."Lot No.";
                end;
            end;
        end;
        if not KnownIdentity then begin
            ItemReference.SetRange("Reference No.", ScanCode);
            if StrLen(ScanCode) in [8, 12, 13, 14] then begin
                ItemReference.BETFNSetGTINReferenceTypeFilter();
                KnownIdentity := ItemReference.FindFirst();
                if KnownIdentity then
                    TempCandidate.GTIN := ScanCode;
            end;
            if not KnownIdentity then begin
                ItemReference.Reset();
                ItemReference.SetRange("Reference No.", ScanCode);
                KnownIdentity := ItemReference.FindFirst();
            end;
            if KnownIdentity then begin
                TempCandidate."Item No." := ItemReference."Item No.";
                TempCandidate."Variant Code" := ItemReference."Variant Code";
            end;
        end;
        if not KnownIdentity then begin
            OnAfterResolvePickingItemScan(ScanValue, 'MDE Picking', PickingContext, TempCandidate, IsHandled, Success, ErrorText);
            if not IsHandled then begin
                ErrorText := StrSubstNo(UnknownErr, PickingContext."Source Document No.", PickingContext."Bin Code", ScanValue);
                exit(false);
            end;
            KnownIdentity := true;
            if not Success then begin
                if ErrorText = '' then
                    ErrorText := StrSubstNo(UnknownErr, PickingContext."Source Document No.", PickingContext."Bin Code", ScanValue);
                exit(false);
            end;
        end;
        ErrorText := StrSubstNo(IdentityErr, PickingContext."Source Document No.", TempCandidate."Item No.", TempCandidate."Variant Code");
        if not Item.Get(TempCandidate."Item No.") then
            exit(false);
        Clear(ItemVariant);
        if Item."BET FN Ident Nos Type Enum" <> Item."BET FN Ident Nos Type Enum"::Default then
            if TempCandidate."Variant Code" = '' then
                exit(false);
        if TempCandidate."Variant Code" <> '' then begin
            if not ItemVariant.Get(Item."No.", TempCandidate."Variant Code") then
                exit(false);
            if Item."BET FN Ident Nos Type Enum" <> Item."BET FN Ident Nos Type Enum"::Default then
                if (ItemVariant."BET FN Colour" = '') or (ItemVariant."BET FN Size Run" = '') or (ItemVariant."BET FN Size" = '') then
                    exit(false);
        end;
        TempCandidate.Colour := ItemVariant."BET FN Colour";
        TempCandidate."Size Run" := ItemVariant."BET FN Size Run";
        TempCandidate.Size := ItemVariant."BET FN Size";
        TempCandidate."Item Descr." := Item.Description;
        TempCandidate."Colour Description" := '';
        if TempCandidate."Variant Code" <> '' then begin
            ItemVariant.CalcFields("BET FN Colour Description");
            TempCandidate."Colour Description" := ItemVariant."BET FN Colour Description";
        end;
        TempCandidate.Barcode := '';
        if StrLen(ScanCode) <= MaxStrLen(TempCandidate.Barcode) then
            TempCandidate.Barcode := CopyStr(ScanCode, 1, MaxStrLen(TempCandidate.Barcode));
        Clear(ItemTrackingCode);
        if Item."Item Tracking Code" <> '' then begin
            if not ItemTrackingCode.Get(Item."Item Tracking Code") then
                exit(false);
            SerialTracked := ItemTrackingCode."SN Specific Tracking" or ItemTrackingCode."SN Warehouse Tracking";
            LotTracked := ItemTrackingCode."Lot Specific Tracking" or ItemTrackingCode."Lot Warehouse Tracking";
        end;
        if SerialTracked then
            if TempCandidate."Serial No." = '' then begin
                ErrorText := StrSubstNo(SerialErr, PickingContext."Source Document No.", Item."No.");
                exit(false);
            end;
        if LotTracked then
            if TempCandidate."Lot No." = '' then begin
                ErrorText := StrSubstNo(LotErr, PickingContext."Source Document No.", Item."No.");
                exit(false);
            end;
        if TempCandidate."Serial No." <> '' then
            if not SerialTracked then
                exit(false);
        if TempCandidate."Lot No." <> '' then
            if not LotTracked then
                exit(false);
        if Item."BET FN Ident Nos Type Enum" in [Item."BET FN Ident Nos Type Enum"::"Single Ident", Item."BET FN Ident Nos Type Enum"::"Group Ident"] then begin
            IdentityCode := TempCandidate."Serial No.";
            if IdentityCode = '' then
                IdentityCode := TempCandidate."Lot No.";
            if StrLen(IdentityCode) > MaxStrLen(IdentificationCard."No.") then
                exit(false);
            if not IdentificationCard.Get(CopyStr(IdentityCode, 1, MaxStrLen(IdentificationCard."No."))) then
                exit(false);
            if (IdentificationCard."Item No." <> Item."No.") or (IdentificationCard."Variant Code" <> TempCandidate."Variant Code") or
               (IdentificationCard."Ident Numbers Type Enum" <> Item."BET FN Ident Nos Type Enum") then
                exit(false);
            if SerialTracked then
                if LotTracked then
                    if TempCandidate."Lot No." <> IdentificationCard."Main Ident No." then
                        exit(false);
        end;
        if TempCandidate.GTIN <> '' then begin
            if not (StrLen(TempCandidate.GTIN) in [8, 12, 13, 14]) then
                exit(false);
            ItemReference.Reset();
            ItemReference.BETFNSetGTINReferenceTypeFilter();
            ItemReference.SetRange("Reference No.", TempCandidate.GTIN);
            ItemReference.SetRange("Item No.", TempCandidate."Item No.");
            ItemReference.SetRange("Variant Code", TempCandidate."Variant Code");
            if ItemReference.IsEmpty() then
                exit(false);
        end;
        TempCandidate."Process Type" := PickingContext."Process Type";
        TempCandidate."Source Table" := PickingContext."Source Table";
        TempCandidate."Source Document Type" := PickingContext."Source Document Type";
        TempCandidate."Source Document No." := PickingContext."Source Document No.";
        TempCandidate."Curr. Package to Pick in" := PickingContext."Curr. Package to Pick in";
        TempCandidate."Picking Carriage No." := PickingContext."Picking Carriage No.";
        TempCandidate."Container No." := PickingContext."Container No.";
        TempCandidate."Next Source Document Line No." := PickingContext."Next Source Document Line No.";
        TempCandidate."Location Code" := PickingContext."Location Code";
        TempCandidate."Bin Code" := PickingContext."Bin Code";
        TempCandidate.Quantity := PickingContext.Quantity;
        ScanResult := TempCandidate;
        Clear(ErrorText);
        exit(true);
    end;

    [IntegrationEvent(false, false)]
    local procedure OnAfterResolvePickingItemScan(ScanValue: Text; ProcessContext: Text; PickingContext: Record "BET FN MDE Process"; var ScanResult: Record "BET FN MDE Process" temporary; var IsHandled: Boolean; var Success: Boolean; var ErrorText: Text)
    begin
    end;

    procedure ResolveFreePutAwayItemScan(ScanValue: Text; FreePutAwayContext: Record "BET FN MDE Process"; var ScanResult: Record "BET FN MDE Process" temporary; var KnownIdentity: Boolean; var ErrorText: Text): Boolean
    var
        WarehouseSetup: Record "BET FN BE Warehouse Setup";
        IdentificationCard: Record "BET FN Identification Card";
        Item: Record Item;
        ItemLedgerEntry: Record "Item Ledger Entry";
        ItemReference: Record "Item Reference";
        ItemTrackingCode: Record "Item Tracking Code";
        ItemVariant: Record "Item Variant";
        TempCandidate: Record "BET FN MDE Process" temporary;
        ScanCode: Code[50];
        IdentityCode: Code[50];
        IsHandled: Boolean;
        Success: Boolean;
        SerialTracked: Boolean;
        LotTracked: Boolean;
        LengthErr: Label 'Free put-away in location %1 from bin %2 requires a scan of 1 to 50 characters. Scan the complete existing identity or item reference.', Comment = '%1 = location, %2 = source bin';
        UnknownErr: Label 'Free put-away in location %1 from bin %2 does not recognize scan %3. Check the existing identity or item reference.', Comment = '%1 = location, %2 = source bin, %3 = scan';
        IdentityErr: Label 'Free put-away in location %1 from bin %2 has invalid identity data for item %3, variant %4. Check its existing identification card, variant and tracking setup.', Comment = '%1 = location, %2 = source bin, %3 = item, %4 = variant';
        SerialErr: Label 'Free put-away in location %1 from bin %2 requires the existing serial number for item %3. Scan the serial identity, not a GTIN, reference or lot.', Comment = '%1 = location, %2 = source bin, %3 = item';
        LotErr: Label 'Free put-away in location %1 from bin %2 requires the existing lot number for item %3. Scan the lot identity, not a GTIN or reference.', Comment = '%1 = location, %2 = source bin, %3 = item';
    begin
        Clear(ScanResult);
        Clear(ErrorText);
        KnownIdentity := false;
        if (ScanValue = '') or (StrLen(ScanValue) > MaxStrLen(ScanCode)) then begin
            ErrorText := StrSubstNo(LengthErr, FreePutAwayContext."Location Code", FreePutAwayContext."Transfer Bin Code");
            exit(false);
        end;
        ScanCode := CopyStr(ScanValue, 1, MaxStrLen(ScanCode));
        WarehouseSetup.Get();
        if WarehouseSetup."Main ScanPage enable Ident No." then begin
            if StrLen(ScanCode) <= MaxStrLen(IdentificationCard."No.") then
                if IdentificationCard.Get(CopyStr(ScanCode, 1, MaxStrLen(IdentificationCard."No."))) then begin
                    KnownIdentity := true;
                    TempCandidate."Item No." := IdentificationCard."Item No.";
                    TempCandidate."Variant Code" := IdentificationCard."Variant Code";
                    if Item.Get(IdentificationCard."Item No.") then
                        if Item."Item Tracking Code" <> '' then
                            if ItemTrackingCode.Get(Item."Item Tracking Code") then
                                if ItemTrackingCode."SN Specific Tracking" or ItemTrackingCode."SN Warehouse Tracking" then begin
                                    TempCandidate."Serial No." := IdentificationCard."No.";
                                    TempCandidate."Lot No." := IdentificationCard."Main Ident No.";
                                end else
                                    if ItemTrackingCode."Lot Specific Tracking" or ItemTrackingCode."Lot Warehouse Tracking" then
                                        TempCandidate."Lot No." := IdentificationCard."No.";
                end;
            if not KnownIdentity then begin
                ItemLedgerEntry.SetRange("Location Code", FreePutAwayContext."Location Code");
                ItemLedgerEntry.SetRange("Serial No.", ScanCode);
                KnownIdentity := ItemLedgerEntry.FindFirst();
                if not KnownIdentity then begin
                    ItemLedgerEntry.SetRange("Serial No.");
                    ItemLedgerEntry.SetRange("Lot No.", ScanCode);
                    KnownIdentity := ItemLedgerEntry.FindFirst();
                end;
                if KnownIdentity then begin
                    TempCandidate."Item No." := ItemLedgerEntry."Item No.";
                    TempCandidate."Variant Code" := ItemLedgerEntry."Variant Code";
                    if ItemLedgerEntry."Serial No." = ScanCode then
                        TempCandidate."Serial No." := ItemLedgerEntry."Serial No.";
                    TempCandidate."Lot No." := ItemLedgerEntry."Lot No.";
                end;
            end;
        end;
        if not KnownIdentity then begin
            ItemReference.SetRange("Reference No.", ScanCode);
            if StrLen(ScanCode) in [8, 12, 13, 14] then begin
                ItemReference.BETFNSetGTINReferenceTypeFilter();
                KnownIdentity := ItemReference.FindFirst();
                if KnownIdentity then
                    TempCandidate.GTIN := ScanCode;
            end;
            if not KnownIdentity then begin
                ItemReference.Reset();
                ItemReference.SetRange("Reference No.", ScanCode);
                KnownIdentity := ItemReference.FindFirst();
            end;
            if KnownIdentity then begin
                TempCandidate."Item No." := ItemReference."Item No.";
                TempCandidate."Variant Code" := ItemReference."Variant Code";
            end;
        end;
        if not KnownIdentity then begin
            OnAfterResolveFreePutAwayItemScan(ScanValue, 'MDE FreePutAway', FreePutAwayContext, TempCandidate, IsHandled, Success, ErrorText);
            if not IsHandled then begin
                ErrorText := StrSubstNo(UnknownErr, FreePutAwayContext."Location Code", FreePutAwayContext."Transfer Bin Code", ScanValue);
                exit(false);
            end;
            KnownIdentity := true;
            if not Success then begin
                if ErrorText = '' then
                    ErrorText := StrSubstNo(UnknownErr, FreePutAwayContext."Location Code", FreePutAwayContext."Transfer Bin Code", ScanValue);
                exit(false);
            end;
        end;
        ErrorText := StrSubstNo(IdentityErr, FreePutAwayContext."Location Code", FreePutAwayContext."Transfer Bin Code", TempCandidate."Item No.", TempCandidate."Variant Code");
        if not Item.Get(TempCandidate."Item No.") then
            exit(false);
        Clear(ItemVariant);
        if Item."BET FN Ident Nos Type Enum" <> Item."BET FN Ident Nos Type Enum"::Default then
            if TempCandidate."Variant Code" = '' then
                exit(false);
        if TempCandidate."Variant Code" <> '' then begin
            if not ItemVariant.Get(Item."No.", TempCandidate."Variant Code") then
                exit(false);
            if Item."BET FN Ident Nos Type Enum" <> Item."BET FN Ident Nos Type Enum"::Default then
                if (ItemVariant."BET FN Colour" = '') or (ItemVariant."BET FN Size Run" = '') or (ItemVariant."BET FN Size" = '') then
                    exit(false);
        end;
        TempCandidate.Colour := ItemVariant."BET FN Colour";
        TempCandidate."Size Run" := ItemVariant."BET FN Size Run";
        TempCandidate.Size := ItemVariant."BET FN Size";
        TempCandidate."Colour Description" := '';
        TempCandidate."Item Descr." := Item.Description;
        if TempCandidate."Variant Code" <> '' then begin
            ItemVariant.CalcFields("BET FN Colour Description");
            TempCandidate."Colour Description" := ItemVariant."BET FN Colour Description";
        end;
        TempCandidate.Barcode := '';
        if StrLen(ScanCode) <= MaxStrLen(TempCandidate.Barcode) then
            TempCandidate.Barcode := CopyStr(ScanCode, 1, MaxStrLen(TempCandidate.Barcode));
        Clear(ItemTrackingCode);
        if Item."Item Tracking Code" <> '' then begin
            if not ItemTrackingCode.Get(Item."Item Tracking Code") then
                exit(false);
            SerialTracked := ItemTrackingCode."SN Specific Tracking" or ItemTrackingCode."SN Warehouse Tracking";
            LotTracked := ItemTrackingCode."Lot Specific Tracking" or ItemTrackingCode."Lot Warehouse Tracking";
        end;
        if SerialTracked then
            if TempCandidate."Serial No." = '' then begin
                ErrorText := StrSubstNo(SerialErr, FreePutAwayContext."Location Code", FreePutAwayContext."Transfer Bin Code", Item."No.");
                exit(false);
            end;
        if LotTracked then
            if TempCandidate."Lot No." = '' then begin
                ErrorText := StrSubstNo(LotErr, FreePutAwayContext."Location Code", FreePutAwayContext."Transfer Bin Code", Item."No.");
                exit(false);
            end;
        if TempCandidate."Serial No." <> '' then
            if not SerialTracked then
                exit(false);
        if TempCandidate."Lot No." <> '' then
            if not LotTracked then
                exit(false);
        if Item."BET FN Ident Nos Type Enum" in [Item."BET FN Ident Nos Type Enum"::"Single Ident", Item."BET FN Ident Nos Type Enum"::"Group Ident"] then begin
            IdentityCode := TempCandidate."Serial No.";
            if IdentityCode = '' then
                IdentityCode := TempCandidate."Lot No.";
            if StrLen(IdentityCode) > MaxStrLen(IdentificationCard."No.") then
                exit(false);
            if not IdentificationCard.Get(CopyStr(IdentityCode, 1, MaxStrLen(IdentificationCard."No."))) then
                exit(false);
            if (IdentificationCard."Item No." <> Item."No.") or (IdentificationCard."Variant Code" <> TempCandidate."Variant Code") or
               (IdentificationCard."Ident Numbers Type Enum" <> Item."BET FN Ident Nos Type Enum") then
                exit(false);
            if SerialTracked then
                if LotTracked then
                    if TempCandidate."Lot No." <> IdentificationCard."Main Ident No." then
                        exit(false);
        end;
        if TempCandidate.GTIN <> '' then begin
            if not (StrLen(TempCandidate.GTIN) in [8, 12, 13, 14]) then
                exit(false);
            ItemReference.Reset();
            ItemReference.BETFNSetGTINReferenceTypeFilter();
            ItemReference.SetRange("Reference No.", TempCandidate.GTIN);
            ItemReference.SetRange("Item No.", TempCandidate."Item No.");
            ItemReference.SetRange("Variant Code", TempCandidate."Variant Code");
            if ItemReference.IsEmpty() then
                exit(false);
        end;
        TempCandidate."Location Code" := FreePutAwayContext."Location Code";
        TempCandidate."Transfer Bin Code" := FreePutAwayContext."Transfer Bin Code";
        TempCandidate."Bin Code" := '';
        TempCandidate.Quantity := FreePutAwayContext.Quantity;
        ScanResult := TempCandidate;
        Clear(ErrorText);
        exit(true);
    end;

    [IntegrationEvent(false, false)]
    local procedure OnAfterResolveFreePutAwayItemScan(ScanValue: Text; ProcessContext: Text; FreePutAwayContext: Record "BET FN MDE Process"; var ScanResult: Record "BET FN MDE Process" temporary; var IsHandled: Boolean; var Success: Boolean; var ErrorText: Text)
    begin
    end;

    procedure ResolveFreeTakeItemScan(ScanValue: Text; FreeTakeContext: Record "BET FN MDE Process"; var ScanResult: Record "BET FN MDE Process" temporary; var KnownIdentity: Boolean; var ErrorText: Text): Boolean
    var
        WarehouseSetup: Record "BET FN BE Warehouse Setup";
        IdentificationCard: Record "BET FN Identification Card";
        Item: Record Item;
        ItemLedgerEntry: Record "Item Ledger Entry";
        ItemReference: Record "Item Reference";
        ItemTrackingCode: Record "Item Tracking Code";
        ItemVariant: Record "Item Variant";
        TempCandidate: Record "BET FN MDE Process" temporary;
        ScanCode: Code[50];
        IdentityCode: Code[50];
        IsHandled: Boolean;
        Success: Boolean;
        SerialTracked: Boolean;
        LotTracked: Boolean;
        LengthErr: Label 'Free take in location %1 from bin %2 to bin %3 requires a scan of 1 to 50 characters. Scan the complete existing identity or item reference.', Comment = '%1 = location, %2 = source bin, %3 = target bin';
        UnknownErr: Label 'Free take in location %1 from bin %2 to bin %3 does not recognize scan %4. Check the existing identity or item reference.', Comment = '%1 = location, %2 = source bin, %3 = target bin, %4 = scan';
        AmbiguousReferenceErr: Label 'Free take in location %1 from bin %2 to bin %3 cannot resolve reference %4 because it identifies different items or variants. Scan a reference assigned to exactly one item and variant.', Comment = '%1 = location, %2 = source bin, %3 = target bin, %4 = scan';
        IdentityErr: Label 'Free take in location %1 from bin %2 has invalid identity data for item %3, variant %4. Check its existing identification card, variant and tracking setup.', Comment = '%1 = location, %2 = source bin, %3 = item, %4 = variant';
        SerialErr: Label 'Free take in location %1 from bin %2 requires the existing serial number for item %3. Scan the serial identity, not a GTIN, reference or lot.', Comment = '%1 = location, %2 = source bin, %3 = item';
        LotErr: Label 'Free take in location %1 from bin %2 requires the existing lot number for item %3. Scan the lot identity, not a GTIN or reference.', Comment = '%1 = location, %2 = source bin, %3 = item';
    begin
        Clear(ScanResult);
        Clear(ErrorText);
        KnownIdentity := false;
        if (ScanValue = '') or (StrLen(ScanValue) > MaxStrLen(ScanCode)) then begin
            ErrorText := StrSubstNo(LengthErr, FreeTakeContext."Location Code", FreeTakeContext."Bin Code", FreeTakeContext."Transfer Bin Code");
            exit(false);
        end;
        ScanCode := CopyStr(ScanValue, 1, MaxStrLen(ScanCode));
        WarehouseSetup.Get();
        if WarehouseSetup."Main ScanPage enable Ident No." then begin
            if StrLen(ScanCode) <= MaxStrLen(IdentificationCard."No.") then
                if IdentificationCard.Get(CopyStr(ScanCode, 1, MaxStrLen(IdentificationCard."No."))) then begin
                    KnownIdentity := true;
                    TempCandidate."Item No." := IdentificationCard."Item No.";
                    TempCandidate."Variant Code" := IdentificationCard."Variant Code";
                    if Item.Get(IdentificationCard."Item No.") then
                        if Item."Item Tracking Code" <> '' then
                            if ItemTrackingCode.Get(Item."Item Tracking Code") then
                                if ItemTrackingCode."SN Specific Tracking" or ItemTrackingCode."SN Warehouse Tracking" then begin
                                    TempCandidate."Serial No." := IdentificationCard."No.";
                                    TempCandidate."Lot No." := IdentificationCard."Main Ident No.";
                                end else
                                    if ItemTrackingCode."Lot Specific Tracking" or ItemTrackingCode."Lot Warehouse Tracking" then
                                        TempCandidate."Lot No." := IdentificationCard."No.";
                end;
            if not KnownIdentity then begin
                ItemLedgerEntry.SetRange("Location Code", FreeTakeContext."Location Code");
                ItemLedgerEntry.SetRange("Serial No.", ScanCode);
                KnownIdentity := ItemLedgerEntry.FindFirst();
                if not KnownIdentity then begin
                    ItemLedgerEntry.SetRange("Serial No.");
                    ItemLedgerEntry.SetRange("Lot No.", ScanCode);
                    KnownIdentity := ItemLedgerEntry.FindFirst();
                end;
                if KnownIdentity then begin
                    TempCandidate."Item No." := ItemLedgerEntry."Item No.";
                    TempCandidate."Variant Code" := ItemLedgerEntry."Variant Code";
                    if ItemLedgerEntry."Serial No." = ScanCode then
                        TempCandidate."Serial No." := ItemLedgerEntry."Serial No.";
                    TempCandidate."Lot No." := ItemLedgerEntry."Lot No.";
                end;
            end;
        end;
        if not KnownIdentity then begin
            ItemReference.SetRange("Reference No.", ScanCode);
            if StrLen(ScanCode) in [8, 12, 13, 14] then begin
                ItemReference.BETFNSetGTINReferenceTypeFilter();
                KnownIdentity := ItemReference.FindFirst();
                if KnownIdentity then
                    TempCandidate.GTIN := ScanCode;
            end;
            if not KnownIdentity then begin
                ItemReference.Reset();
                ItemReference.SetRange("Reference No.", ScanCode);
                KnownIdentity := ItemReference.FindFirst();
            end;
            if KnownIdentity then begin
                TempCandidate."Item No." := ItemReference."Item No.";
                TempCandidate."Variant Code" := ItemReference."Variant Code";
                ErrorText := StrSubstNo(AmbiguousReferenceErr, FreeTakeContext."Location Code", FreeTakeContext."Bin Code", FreeTakeContext."Transfer Bin Code", ScanValue);
                ItemReference.SetFilter("Item No.", '<>%1', TempCandidate."Item No.");
                if not ItemReference.IsEmpty() then
                    exit(false);
                ItemReference.SetRange("Item No.", TempCandidate."Item No.");
                ItemReference.SetFilter("Variant Code", '<>%1', TempCandidate."Variant Code");
                if not ItemReference.IsEmpty() then
                    exit(false);
            end;
        end;
        if not KnownIdentity then begin
            OnAfterResolveFreeTakeItemScan(ScanValue, 'MDE FreeTake', FreeTakeContext, TempCandidate, IsHandled, Success, ErrorText);
            if not IsHandled then begin
                ErrorText := StrSubstNo(UnknownErr, FreeTakeContext."Location Code", FreeTakeContext."Bin Code", FreeTakeContext."Transfer Bin Code", ScanValue);
                exit(false);
            end;
            KnownIdentity := true;
            if not Success then begin
                if ErrorText = '' then
                    ErrorText := StrSubstNo(UnknownErr, FreeTakeContext."Location Code", FreeTakeContext."Bin Code", FreeTakeContext."Transfer Bin Code", ScanValue);
                exit(false);
            end;
        end;
        ErrorText := StrSubstNo(IdentityErr, FreeTakeContext."Location Code", FreeTakeContext."Bin Code", TempCandidate."Item No.", TempCandidate."Variant Code");
        if not Item.Get(TempCandidate."Item No.") then
            exit(false);
        Clear(ItemVariant);
        if Item."BET FN Ident Nos Type Enum" <> Item."BET FN Ident Nos Type Enum"::Default then
            if TempCandidate."Variant Code" = '' then
                exit(false);
        if TempCandidate."Variant Code" <> '' then begin
            if not ItemVariant.Get(Item."No.", TempCandidate."Variant Code") then
                exit(false);
            if Item."BET FN Ident Nos Type Enum" <> Item."BET FN Ident Nos Type Enum"::Default then
                if (ItemVariant."BET FN Colour" = '') or (ItemVariant."BET FN Size Run" = '') or (ItemVariant."BET FN Size" = '') then
                    exit(false);
        end;
        TempCandidate.Colour := ItemVariant."BET FN Colour";
        TempCandidate."Size Run" := ItemVariant."BET FN Size Run";
        TempCandidate.Size := ItemVariant."BET FN Size";
        TempCandidate."Colour Description" := '';
        TempCandidate."Item Descr." := Item.Description;
        if TempCandidate."Variant Code" <> '' then begin
            ItemVariant.CalcFields("BET FN Colour Description");
            TempCandidate."Colour Description" := ItemVariant."BET FN Colour Description";
        end;
        TempCandidate.Barcode := '';
        if StrLen(ScanCode) <= MaxStrLen(TempCandidate.Barcode) then
            TempCandidate.Barcode := CopyStr(ScanCode, 1, MaxStrLen(TempCandidate.Barcode));
        Clear(ItemTrackingCode);
        if Item."Item Tracking Code" <> '' then begin
            if not ItemTrackingCode.Get(Item."Item Tracking Code") then
                exit(false);
            SerialTracked := ItemTrackingCode."SN Specific Tracking" or ItemTrackingCode."SN Warehouse Tracking";
            LotTracked := ItemTrackingCode."Lot Specific Tracking" or ItemTrackingCode."Lot Warehouse Tracking";
        end;
        if SerialTracked then
            if TempCandidate."Serial No." = '' then begin
                ErrorText := StrSubstNo(SerialErr, FreeTakeContext."Location Code", FreeTakeContext."Bin Code", Item."No.");
                exit(false);
            end;
        if LotTracked then
            if TempCandidate."Lot No." = '' then begin
                ErrorText := StrSubstNo(LotErr, FreeTakeContext."Location Code", FreeTakeContext."Bin Code", Item."No.");
                exit(false);
            end;
        if TempCandidate."Serial No." <> '' then
            if not SerialTracked then
                exit(false);
        if TempCandidate."Lot No." <> '' then
            if not LotTracked then
                exit(false);
        if Item."BET FN Ident Nos Type Enum" in [Item."BET FN Ident Nos Type Enum"::"Single Ident", Item."BET FN Ident Nos Type Enum"::"Group Ident"] then begin
            IdentityCode := TempCandidate."Serial No.";
            if IdentityCode = '' then
                IdentityCode := TempCandidate."Lot No.";
            if StrLen(IdentityCode) > MaxStrLen(IdentificationCard."No.") then
                exit(false);
            if not IdentificationCard.Get(CopyStr(IdentityCode, 1, MaxStrLen(IdentificationCard."No."))) then
                exit(false);
            if (IdentificationCard."Item No." <> Item."No.") or (IdentificationCard."Variant Code" <> TempCandidate."Variant Code") or
               (IdentificationCard."Ident Numbers Type Enum" <> Item."BET FN Ident Nos Type Enum") then
                exit(false);
            if SerialTracked then
                if LotTracked then
                    if TempCandidate."Lot No." <> IdentificationCard."Main Ident No." then
                        exit(false);
        end;
        if TempCandidate.GTIN <> '' then begin
            if not (StrLen(TempCandidate.GTIN) in [8, 12, 13, 14]) then
                exit(false);
            ItemReference.Reset();
            ItemReference.BETFNSetGTINReferenceTypeFilter();
            ItemReference.SetRange("Reference No.", TempCandidate.GTIN);
            ItemReference.SetRange("Item No.", TempCandidate."Item No.");
            ItemReference.SetRange("Variant Code", TempCandidate."Variant Code");
            if ItemReference.IsEmpty() then
                exit(false);
        end;
        TempCandidate."Location Code" := FreeTakeContext."Location Code";
        TempCandidate."Bin Code" := FreeTakeContext."Bin Code";
        TempCandidate."Transfer Bin Code" := FreeTakeContext."Transfer Bin Code";
        TempCandidate.Quantity := FreeTakeContext.Quantity;
        ScanResult := TempCandidate;
        Clear(ErrorText);
        exit(true);
    end;

    [IntegrationEvent(false, false)]
    local procedure OnAfterResolveFreeTakeItemScan(ScanValue: Text; ProcessContext: Text; FreeTakeContext: Record "BET FN MDE Process"; var ScanResult: Record "BET FN MDE Process" temporary; var IsHandled: Boolean; var Success: Boolean; var ErrorText: Text)
    begin
    end;

    procedure ResolvePutAwayItemScan(ScanValue: Text; PutAwayContext: Record "BET FN MDE Process"; var ScanResult: Record "BET FN MDE Process" temporary; var KnownIdentity: Boolean; var ErrorText: Text): Boolean
    var
        WarehouseSetup: Record "BET FN BE Warehouse Setup";
        IdentificationCard: Record "BET FN Identification Card";
        Item: Record Item;
        ItemLedgerEntry: Record "Item Ledger Entry";
        ItemReference: Record "Item Reference";
        ItemTrackingCode: Record "Item Tracking Code";
        ItemVariant: Record "Item Variant";
        WarehouseActivityLine: Record "Warehouse Activity Line";
        TempCandidate: Record "BET FN MDE Process" temporary;
        ScanCode: Code[50];
        IdentityCode: Code[50];
        IsHandled: Boolean;
        Success: Boolean;
        SerialTracked: Boolean;
        LotTracked: Boolean;
        LengthErr: Label 'Put-away %1 in location %2 requires a scan of 1 to 50 characters. Scan the complete existing identity or item reference.', Comment = '%1 = document, %2 = location';
        UnknownErr: Label 'Put-away %1 in location %2 does not recognize scan %3. Check the existing identity or item reference.', Comment = '%1 = document, %2 = location, %3 = scan';
        IdentityErr: Label 'Put-away %1 in location %2 has invalid identity data for item %3, variant %4. Check its existing identification card, variant and tracking setup.', Comment = '%1 = document, %2 = location, %3 = item, %4 = variant';
        SerialErr: Label 'Put-away %1 in location %2 requires the existing serial number for item %3. Scan the serial identity, not a GTIN, reference or lot.', Comment = '%1 = document, %2 = location, %3 = item';
        LotErr: Label 'Put-away %1 in location %2 requires the existing lot number for item %3. Scan the lot identity, not a GTIN or reference.', Comment = '%1 = document, %2 = location, %3 = item';
    begin
        Clear(ScanResult);
        Clear(ErrorText);
        KnownIdentity := false;
        if (ScanValue = '') or (StrLen(ScanValue) > MaxStrLen(ScanCode)) then begin
            ErrorText := StrSubstNo(LengthErr, PutAwayContext."Source Document No.", PutAwayContext."Location Code");
            exit(false);
        end;
        ScanCode := CopyStr(ScanValue, 1, MaxStrLen(ScanCode));
        WarehouseSetup.Get();
        if WarehouseSetup."Main ScanPage enable Ident No." then begin
            if StrLen(ScanCode) <= MaxStrLen(IdentificationCard."No.") then
                if IdentificationCard.Get(CopyStr(ScanCode, 1, MaxStrLen(IdentificationCard."No."))) then begin
                    KnownIdentity := true;
                    TempCandidate."Item No." := IdentificationCard."Item No.";
                    TempCandidate."Variant Code" := IdentificationCard."Variant Code";
                    if Item.Get(IdentificationCard."Item No.") then
                        if Item."Item Tracking Code" <> '' then
                            if ItemTrackingCode.Get(Item."Item Tracking Code") then
                                if ItemTrackingCode."SN Specific Tracking" or ItemTrackingCode."SN Warehouse Tracking" then begin
                                    TempCandidate."Serial No." := IdentificationCard."No.";
                                    TempCandidate."Lot No." := IdentificationCard."Main Ident No.";
                                end else
                                    if ItemTrackingCode."Lot Specific Tracking" or ItemTrackingCode."Lot Warehouse Tracking" then
                                        TempCandidate."Lot No." := IdentificationCard."No.";
                end;
            if not KnownIdentity then
                if PutAwayContext."Source Document No." <> '' then begin
                    WarehouseActivityLine.SetRange("Activity Type", WarehouseActivityLine."Activity Type"::"Put-away");
                    WarehouseActivityLine.SetRange("No.", PutAwayContext."Source Document No.");
                    WarehouseActivityLine.SetRange("Location Code", PutAwayContext."Location Code");
                    WarehouseActivityLine.SetFilter("Qty. Outstanding", '>0');
                    WarehouseActivityLine.SetRange("Serial No.", ScanCode);
                    KnownIdentity := WarehouseActivityLine.FindFirst();
                    if not KnownIdentity then begin
                        WarehouseActivityLine.SetRange("Serial No.");
                        WarehouseActivityLine.SetRange("Lot No.", ScanCode);
                        KnownIdentity := WarehouseActivityLine.FindFirst();
                    end;
                    if KnownIdentity then begin
                        TempCandidate."Item No." := WarehouseActivityLine."Item No.";
                        TempCandidate."Variant Code" := WarehouseActivityLine."Variant Code";
                        if WarehouseActivityLine."Serial No." = ScanCode then
                            TempCandidate."Serial No." := WarehouseActivityLine."Serial No.";
                        TempCandidate."Lot No." := WarehouseActivityLine."Lot No.";
                    end;
                end;
            if not KnownIdentity then begin
                ItemLedgerEntry.SetRange("Location Code", PutAwayContext."Location Code");
                ItemLedgerEntry.SetRange("Serial No.", ScanCode);
                KnownIdentity := ItemLedgerEntry.FindFirst();
                if not KnownIdentity then begin
                    ItemLedgerEntry.SetRange("Serial No.");
                    ItemLedgerEntry.SetRange("Lot No.", ScanCode);
                    KnownIdentity := ItemLedgerEntry.FindFirst();
                end;
                if KnownIdentity then begin
                    TempCandidate."Item No." := ItemLedgerEntry."Item No.";
                    TempCandidate."Variant Code" := ItemLedgerEntry."Variant Code";
                    if ItemLedgerEntry."Serial No." = ScanCode then
                        TempCandidate."Serial No." := ItemLedgerEntry."Serial No.";
                    TempCandidate."Lot No." := ItemLedgerEntry."Lot No.";
                end;
            end;
        end;
        if not KnownIdentity then begin
            ItemReference.SetRange("Reference No.", ScanCode);
            if StrLen(ScanCode) in [8, 12, 13, 14] then begin
                ItemReference.BETFNSetGTINReferenceTypeFilter();
                KnownIdentity := ItemReference.FindFirst();
                if KnownIdentity then
                    TempCandidate.GTIN := ScanCode;
            end;
            if not KnownIdentity then begin
                ItemReference.Reset();
                ItemReference.SetRange("Reference No.", ScanCode);
                KnownIdentity := ItemReference.FindFirst();
            end;
            if KnownIdentity then begin
                TempCandidate."Item No." := ItemReference."Item No.";
                TempCandidate."Variant Code" := ItemReference."Variant Code";
            end;
        end;
        if not KnownIdentity then begin
            OnAfterResolvePutAwayItemScan(ScanValue, 'MDE PutAway', PutAwayContext, TempCandidate, IsHandled, Success, ErrorText);
            if not IsHandled then begin
                ErrorText := StrSubstNo(UnknownErr, PutAwayContext."Source Document No.", PutAwayContext."Location Code", ScanValue);
                exit(false);
            end;
            KnownIdentity := true;
            if not Success then begin
                if ErrorText = '' then
                    ErrorText := StrSubstNo(UnknownErr, PutAwayContext."Source Document No.", PutAwayContext."Location Code", ScanValue);
                exit(false);
            end;
        end;
        ErrorText := StrSubstNo(IdentityErr, PutAwayContext."Source Document No.", PutAwayContext."Location Code", TempCandidate."Item No.", TempCandidate."Variant Code");
        if not Item.Get(TempCandidate."Item No.") then
            exit(false);
        Clear(ItemVariant);
        if Item."BET FN Ident Nos Type Enum" <> Item."BET FN Ident Nos Type Enum"::Default then
            if TempCandidate."Variant Code" = '' then
                exit(false);
        if TempCandidate."Variant Code" <> '' then begin
            if not ItemVariant.Get(Item."No.", TempCandidate."Variant Code") then
                exit(false);
            if Item."BET FN Ident Nos Type Enum" <> Item."BET FN Ident Nos Type Enum"::Default then
                if (ItemVariant."BET FN Colour" = '') or (ItemVariant."BET FN Size Run" = '') or (ItemVariant."BET FN Size" = '') then
                    exit(false);
        end;
        TempCandidate.Colour := ItemVariant."BET FN Colour";
        TempCandidate."Size Run" := ItemVariant."BET FN Size Run";
        TempCandidate.Size := ItemVariant."BET FN Size";
        TempCandidate."Item Descr." := Item.Description;
        if TempCandidate."Variant Code" <> '' then begin
            ItemVariant.CalcFields("BET FN Colour Description");
            TempCandidate."Colour Description" := ItemVariant."BET FN Colour Description";
        end;
        if StrLen(ScanCode) <= MaxStrLen(TempCandidate.Barcode) then
            TempCandidate.Barcode := CopyStr(ScanCode, 1, MaxStrLen(TempCandidate.Barcode));
        Clear(ItemTrackingCode);
        if Item."Item Tracking Code" <> '' then begin
            if not ItemTrackingCode.Get(Item."Item Tracking Code") then
                exit(false);
            SerialTracked := ItemTrackingCode."SN Specific Tracking" or ItemTrackingCode."SN Warehouse Tracking";
            LotTracked := ItemTrackingCode."Lot Specific Tracking" or ItemTrackingCode."Lot Warehouse Tracking";
        end;
        if SerialTracked then
            if TempCandidate."Serial No." = '' then begin
                ErrorText := StrSubstNo(SerialErr, PutAwayContext."Source Document No.", PutAwayContext."Location Code", Item."No.");
                exit(false);
            end;
        if LotTracked then
            if TempCandidate."Lot No." = '' then begin
                ErrorText := StrSubstNo(LotErr, PutAwayContext."Source Document No.", PutAwayContext."Location Code", Item."No.");
                exit(false);
            end;
        if TempCandidate."Serial No." <> '' then
            if not SerialTracked then
                exit(false);
        if TempCandidate."Lot No." <> '' then
            if not LotTracked then
                exit(false);
        if Item."BET FN Ident Nos Type Enum" in [Item."BET FN Ident Nos Type Enum"::"Single Ident", Item."BET FN Ident Nos Type Enum"::"Group Ident"] then begin
            IdentityCode := TempCandidate."Serial No.";
            if IdentityCode = '' then
                IdentityCode := TempCandidate."Lot No.";
            if StrLen(IdentityCode) > MaxStrLen(IdentificationCard."No.") then
                exit(false);
            if not IdentificationCard.Get(CopyStr(IdentityCode, 1, MaxStrLen(IdentificationCard."No."))) then
                exit(false);
            if (IdentificationCard."Item No." <> Item."No.") or (IdentificationCard."Variant Code" <> TempCandidate."Variant Code") or
               (IdentificationCard."Ident Numbers Type Enum" <> Item."BET FN Ident Nos Type Enum") then
                exit(false);
            if SerialTracked then
                if LotTracked then
                    if TempCandidate."Lot No." <> IdentificationCard."Main Ident No." then
                        exit(false);
        end;
        if TempCandidate.GTIN <> '' then begin
            ItemReference.Reset();
            ItemReference.BETFNSetGTINReferenceTypeFilter();
            ItemReference.SetRange("Reference No.", TempCandidate.GTIN);
            ItemReference.SetRange("Item No.", TempCandidate."Item No.");
            ItemReference.SetRange("Variant Code", TempCandidate."Variant Code");
            if ItemReference.IsEmpty() then
                exit(false);
        end;
        TempCandidate."Location Code" := PutAwayContext."Location Code";
        TempCandidate."Source Document No." := PutAwayContext."Source Document No.";
        ScanResult := TempCandidate;
        Clear(ErrorText);
        exit(true);
    end;

    [IntegrationEvent(false, false)]
    local procedure OnAfterResolvePutAwayItemScan(ScanValue: Text; ProcessContext: Text; PutAwayContext: Record "BET FN MDE Process"; var ScanResult: Record "BET FN MDE Process" temporary; var IsHandled: Boolean; var Success: Boolean; var ErrorText: Text)
    begin
    end;

    procedure ResolveReceiptItemScan(ScanValue: Text; ReceiptContext: Record "BET FN MDE Process"; var ScanResult: Record "BET FN MDE Process" temporary; var KnownIdentity: Boolean; var ErrorText: Text): Boolean
    var
        WarehouseSetup: Record "BET FN BE Warehouse Setup";
        IdentificationCard: Record "BET FN Identification Card";
        Item: Record Item;
        ItemLedgerEntry: Record "Item Ledger Entry";
        ItemReference: Record "Item Reference";
        ItemTrackingCode: Record "Item Tracking Code";
        ReservationEntry: Record "Reservation Entry";
        WarehouseReceiptLine: Record "Warehouse Receipt Line";
        TempCandidate: Record "BET FN MDE Process" temporary;
        ScanCode: Code[50];
        IsHandled: Boolean;
        Success: Boolean;
        LengthErr: Label 'Receipt %1 in location %2 requires a scan of 1 to 50 characters. Scan the complete identity or reference.', Comment = '%1 = receipt, %2 = location';
        UnknownErr: Label 'Receipt %1 in location %2 does not recognize scan %3. Check the existing identity or item reference.', Comment = '%1 = receipt, %2 = location, %3 = scan';
    begin
        Clear(ScanResult);
        Clear(ErrorText);
        KnownIdentity := false;
        if (ScanValue = '') or (StrLen(ScanValue) > MaxStrLen(ScanCode)) then begin
            ErrorText := StrSubstNo(LengthErr, ReceiptContext."Whse. Receipt No.", ReceiptContext."Location Code");
            exit(false);
        end;
        ScanCode := CopyStr(ScanValue, 1, MaxStrLen(ScanCode));
        WarehouseSetup.Get();
        if WarehouseSetup."Main ScanPage enable Ident No." then begin
            if StrLen(ScanCode) <= MaxStrLen(IdentificationCard."No.") then
                if IdentificationCard.Get(CopyStr(ScanCode, 1, MaxStrLen(IdentificationCard."No."))) then begin
                    KnownIdentity := true;
                    TempCandidate."Item No." := IdentificationCard."Item No.";
                    TempCandidate."Variant Code" := IdentificationCard."Variant Code";
                    case IdentificationCard."Ident Numbers Type Enum" of
                        IdentificationCard."Ident Numbers Type Enum"::"Single Ident":
                            begin
                                TempCandidate."Serial No." := IdentificationCard."No.";
                                TempCandidate."Lot No." := IdentificationCard."Main Ident No.";
                            end;
                        IdentificationCard."Ident Numbers Type Enum"::"Group Ident":
                            TempCandidate."Lot No." := IdentificationCard."No.";
                        else
                            if Item.Get(IdentificationCard."Item No.") then
                                if Item."Item Tracking Code" <> '' then
                                    if ItemTrackingCode.Get(Item."Item Tracking Code") then
                                        if ItemTrackingCode."SN Specific Tracking" or ItemTrackingCode."SN Warehouse Tracking" then begin
                                            TempCandidate."Serial No." := IdentificationCard."No.";
                                            TempCandidate."Lot No." := IdentificationCard."Main Ident No.";
                                        end else
                                            if ItemTrackingCode."Lot Specific Tracking" or ItemTrackingCode."Lot Warehouse Tracking" then
                                                TempCandidate."Lot No." := IdentificationCard."No.";
                    end;
                end;
            if not KnownIdentity then begin
                WarehouseReceiptLine.SetRange("No.", ReceiptContext."Whse. Receipt No.");
                if WarehouseReceiptLine.FindSet() then
                    repeat
                        ReservationEntry.Reset();
                        ReservationEntry.SetRange("Source Type", WarehouseReceiptLine."Source Type");
                        ReservationEntry.SetRange("Source Subtype", WarehouseReceiptLine."Source Subtype");
                        ReservationEntry.SetRange("Source ID", WarehouseReceiptLine."Source No.");
                        ReservationEntry.SetRange("Source Ref. No.", WarehouseReceiptLine."Source Line No.");
                        ReservationEntry.SetRange("Item No.", WarehouseReceiptLine."Item No.");
                        ReservationEntry.SetRange("Variant Code", WarehouseReceiptLine."Variant Code");
                        ReservationEntry.SetRange("Serial No.", ScanCode);
                        KnownIdentity := ReservationEntry.FindFirst();
                        if not KnownIdentity then begin
                            ReservationEntry.SetRange("Serial No.");
                            ReservationEntry.SetRange("Lot No.", ScanCode);
                            KnownIdentity := ReservationEntry.FindFirst();
                        end;
                        if KnownIdentity then begin
                            TempCandidate."Item No." := ReservationEntry."Item No.";
                            TempCandidate."Variant Code" := ReservationEntry."Variant Code";
                            if ReservationEntry."Serial No." = ScanCode then
                                TempCandidate."Serial No." := ReservationEntry."Serial No.";
                            TempCandidate."Lot No." := ReservationEntry."Lot No.";
                        end;
                    until (WarehouseReceiptLine.Next() = 0) or KnownIdentity;
            end;
            if not KnownIdentity then begin
                ItemLedgerEntry.SetRange("Serial No.", ScanCode);
                KnownIdentity := ItemLedgerEntry.FindFirst();
                if not KnownIdentity then begin
                    ItemLedgerEntry.SetRange("Serial No.");
                    ItemLedgerEntry.SetRange("Lot No.", ScanCode);
                    KnownIdentity := ItemLedgerEntry.FindFirst();
                end;
                if KnownIdentity then begin
                    TempCandidate."Item No." := ItemLedgerEntry."Item No.";
                    TempCandidate."Variant Code" := ItemLedgerEntry."Variant Code";
                    if ItemLedgerEntry."Serial No." = ScanCode then
                        TempCandidate."Serial No." := ItemLedgerEntry."Serial No.";
                    TempCandidate."Lot No." := ItemLedgerEntry."Lot No.";
                end;
            end;
        end;
        if not KnownIdentity then begin
            ItemReference.SetRange("Reference No.", ScanCode);
            if StrLen(ScanCode) in [8, 12, 13, 14] then begin
                ItemReference.BETFNSetGTINReferenceTypeFilter();
                KnownIdentity := ItemReference.FindFirst();
                if KnownIdentity then
                    TempCandidate.GTIN := ScanCode;
            end;
            if not KnownIdentity then begin
                ItemReference.Reset();
                ItemReference.SetRange("Reference No.", ScanCode);
                KnownIdentity := ItemReference.FindFirst();
            end;
            if KnownIdentity then begin
                TempCandidate."Item No." := ItemReference."Item No.";
                TempCandidate."Variant Code" := ItemReference."Variant Code";
            end;
        end;
        if not KnownIdentity then begin
            OnAfterResolveReceiptItemScan(ScanValue, 'MDE Receipt', ReceiptContext, TempCandidate, IsHandled, Success, ErrorText);
            if IsHandled then begin
                KnownIdentity := true;
                if not Success then begin
                    if ErrorText = '' then
                        ErrorText := StrSubstNo(UnknownErr, ReceiptContext."Whse. Receipt No.", ReceiptContext."Location Code", ScanValue);
                    exit(false);
                end;
            end else begin
                ErrorText := StrSubstNo(UnknownErr, ReceiptContext."Whse. Receipt No.", ReceiptContext."Location Code", ScanValue);
                exit(false);
            end;
        end;
        if not CheckReceiptIdentity(ReceiptContext, TempCandidate, ErrorText) then
            exit(false);
        TempCandidate."Location Code" := ReceiptContext."Location Code";
        TempCandidate."Whse. Receipt No." := ReceiptContext."Whse. Receipt No.";
        ScanResult := TempCandidate;
        Clear(ErrorText);
        exit(true);
    end;

    local procedure CheckReceiptIdentity(ReceiptContext: Record "BET FN MDE Process"; var Candidate: Record "BET FN MDE Process" temporary; var ErrorText: Text): Boolean
    var
        IdentificationCard: Record "BET FN Identification Card";
        Item: Record Item;
        ItemReference: Record "Item Reference";
        ItemTrackingCode: Record "Item Tracking Code";
        ItemVariant: Record "Item Variant";
        ScanCheckLine: Record "BET FN Scan Check Line";
        IdentityCode: Code[50];
        SerialTracked: Boolean;
        LotTracked: Boolean;
        InvalidErr: Label 'Receipt %1 in location %2 has an invalid identity for item %3, variant %4. Check the existing identification, variant and tracking setup.', Comment = '%1 = receipt, %2 = location, %3 = item, %4 = variant';
        SerialErr: Label 'Receipt %1 requires the serial number for item %2. Scan its existing serial identity, not a GTIN, reference or lot.', Comment = '%1 = receipt, %2 = item';
        LotErr: Label 'Receipt %1 requires the lot number for item %2. Scan its existing lot identity.', Comment = '%1 = receipt, %2 = item';
        LengthErr: Label 'Receipt %1 cannot record serial %2 or lot %3 in its existing tracking fields. Use an identity fitting the scan-control fields; no value was shortened.', Comment = '%1 = receipt, %2 = serial, %3 = lot';
    begin
        ErrorText := StrSubstNo(InvalidErr, ReceiptContext."Whse. Receipt No.", ReceiptContext."Location Code", Candidate."Item No.", Candidate."Variant Code");
        if not Item.Get(Candidate."Item No.") then
            exit(false);
        if Item."BET FN Ident Nos Type Enum" <> Item."BET FN Ident Nos Type Enum"::Default then
            if Candidate."Variant Code" = '' then
                exit(false);
        if Candidate."Variant Code" <> '' then begin
            if not ItemVariant.Get(Item."No.", Candidate."Variant Code") then
                exit(false);
            if Item."BET FN Ident Nos Type Enum" <> Item."BET FN Ident Nos Type Enum"::Default then
                if (ItemVariant."BET FN Colour" = '') or (ItemVariant."BET FN Size Run" = '') or (ItemVariant."BET FN Size" = '') then
                    exit(false);
        end;
        Candidate.Colour := ItemVariant."BET FN Colour";
        Candidate."Size Run" := ItemVariant."BET FN Size Run";
        Candidate.Size := ItemVariant."BET FN Size";
        if Item."Item Tracking Code" <> '' then begin
            if not ItemTrackingCode.Get(Item."Item Tracking Code") then
                exit(false);
            SerialTracked := ItemTrackingCode."SN Specific Tracking" or ItemTrackingCode."SN Warehouse Tracking";
            LotTracked := ItemTrackingCode."Lot Specific Tracking" or ItemTrackingCode."Lot Warehouse Tracking";
        end;
        if SerialTracked then
            if Candidate."Serial No." = '' then begin
                ErrorText := StrSubstNo(SerialErr, ReceiptContext."Whse. Receipt No.", Item."No.");
                exit(false);
            end;
        if LotTracked then
            if Candidate."Lot No." = '' then begin
                ErrorText := StrSubstNo(LotErr, ReceiptContext."Whse. Receipt No.", Item."No.");
                exit(false);
            end;
        if Candidate."Serial No." <> '' then
            if not SerialTracked then
                exit(false);
        if Candidate."Lot No." <> '' then
            if not LotTracked then
                exit(false);
        if (StrLen(Candidate."Serial No.") > MaxStrLen(ScanCheckLine."Serial No.")) or (StrLen(Candidate."Lot No.") > MaxStrLen(ScanCheckLine."Lot No.")) then begin
            ErrorText := StrSubstNo(LengthErr, ReceiptContext."Whse. Receipt No.", Candidate."Serial No.", Candidate."Lot No.");
            exit(false);
        end;
        if Item."BET FN Ident Nos Type Enum" in [Item."BET FN Ident Nos Type Enum"::"Single Ident", Item."BET FN Ident Nos Type Enum"::"Group Ident"] then begin
            IdentityCode := Candidate."Serial No.";
            if IdentityCode = '' then
                IdentityCode := Candidate."Lot No.";
            if StrLen(IdentityCode) > MaxStrLen(IdentificationCard."No.") then
                exit(false);
            if not IdentificationCard.Get(CopyStr(IdentityCode, 1, MaxStrLen(IdentificationCard."No."))) then
                exit(false);
            if (IdentificationCard."Item No." <> Item."No.") or (IdentificationCard."Variant Code" <> Candidate."Variant Code") or
               (IdentificationCard."Ident Numbers Type Enum" <> Item."BET FN Ident Nos Type Enum") then
                exit(false);
            if SerialTracked then
                if LotTracked then
                    if Candidate."Lot No." <> IdentificationCard."Main Ident No." then
                        exit(false);
        end;
        if Candidate.GTIN <> '' then begin
            ItemReference.BETFNSetGTINReferenceTypeFilter();
            ItemReference.SetRange("Reference No.", Candidate.GTIN);
            ItemReference.SetRange("Item No.", Candidate."Item No.");
            ItemReference.SetRange("Variant Code", Candidate."Variant Code");
            if ItemReference.IsEmpty() then
                exit(false);
        end;
        Clear(ErrorText);
        exit(true);
    end;

    [IntegrationEvent(false, false)]
    local procedure OnAfterResolveReceiptItemScan(ScanValue: Text; ProcessContext: Text; ReceiptContext: Record "BET FN MDE Process"; var ScanResult: Record "BET FN MDE Process" temporary; var IsHandled: Boolean; var Success: Boolean; var ErrorText: Text)
    begin
    end;

    procedure ResolveInventoryItemScan(ScanValue: Text; InventoryContext: Record "BET FN MDE Process"; var ScanResult: Record "BET FN MDE Process" temporary; var ErrorText: Text): Boolean
    var
        WarehouseSetup: Record "BET FN BE Warehouse Setup";
        IdentificationCard: Record "BET FN Identification Card";
        ItemLedgerEntry: Record "Item Ledger Entry";
        ItemReference: Record "Item Reference";
        TempCandidate: Record "BET FN MDE Process" temporary;
        ScanCode: Code[50];
        IdentityFound: Boolean;
        IsHandled: Boolean;
        ProjectSuccess: Boolean;
        LengthErr: Label 'Inventory scan %1 for order %2, recording %3 in location %4 must contain 1 to 50 characters. Scan the complete identity or reference.', Comment = '%1 = scan, %2 = order, %3 = recording, %4 = location';
        LocationErr: Label 'Inventory order %1, recording %2 has invalid location %3. Select an existing location whose code contains at most 10 characters.', Comment = '%1 = order, %2 = recording, %3 = location';
        SetupErr: Label 'Inventory in location %1 requires Fashion warehouse setup. Complete Warehouse Setup before scanning.', Comment = '%1 = location';
        UnknownErr: Label 'Inventory scan %1 for order %2, recording %3 in location %4 is unknown. Check the existing identity or item reference.', Comment = '%1 = scan, %2 = order, %3 = recording, %4 = location';
    begin
        Clear(ScanResult);
        Clear(ErrorText);
        if (StrLen(ScanValue) = 0) or (StrLen(ScanValue) > MaxStrLen(ScanCode)) then begin
            ErrorText := StrSubstNo(LengthErr, ScanValue, InventoryContext."Phys. Inventory Order No.", InventoryContext."Phys. Inventory Recording No.", InventoryContext."Location Code");
            exit(false);
        end;
        if StrLen(InventoryContext."Location Code") > 10 then begin
            ErrorText := StrSubstNo(LocationErr, InventoryContext."Phys. Inventory Order No.", InventoryContext."Phys. Inventory Recording No.", InventoryContext."Location Code");
            exit(false);
        end;
        ScanCode := CopyStr(ScanValue, 1, MaxStrLen(ScanCode));
        if not WarehouseSetup.Get() then begin
            ErrorText := StrSubstNo(SetupErr, InventoryContext."Location Code");
            exit(false);
        end;
        if WarehouseSetup."Main ScanPage enable Ident No." then begin
            if StrLen(ScanCode) <= MaxStrLen(IdentificationCard."No.") then
                if IdentificationCard.Get(CopyStr(ScanCode, 1, MaxStrLen(IdentificationCard."No."))) then
                    if IdentificationCard."Ident Numbers Type Enum" in [IdentificationCard."Ident Numbers Type Enum"::"Single Ident", IdentificationCard."Ident Numbers Type Enum"::"Group Ident"] then begin
                        IdentityFound := true;
                        TempCandidate."Item No." := IdentificationCard."Item No.";
                        TempCandidate."Variant Code" := IdentificationCard."Variant Code";
                        if IdentificationCard."Ident Numbers Type Enum" = IdentificationCard."Ident Numbers Type Enum"::"Single Ident" then
                            TempCandidate."Serial No." := IdentificationCard."No."
                        else
                            TempCandidate."Lot No." := IdentificationCard."No.";
                    end;
            if not IdentityFound then begin
                ItemLedgerEntry.SetRange("Serial No.", ScanCode);
                IdentityFound := ItemLedgerEntry.FindFirst();
                if not IdentityFound then begin
                    ItemLedgerEntry.SetRange("Serial No.");
                    ItemLedgerEntry.SetRange("Lot No.", ScanCode);
                    IdentityFound := ItemLedgerEntry.FindFirst();
                end;
                if IdentityFound then begin
                    TempCandidate."Item No." := ItemLedgerEntry."Item No.";
                    TempCandidate."Variant Code" := ItemLedgerEntry."Variant Code";
                    if ItemLedgerEntry."Serial No." = ScanCode then
                        TempCandidate."Serial No." := ItemLedgerEntry."Serial No.";
                    TempCandidate."Lot No." := ItemLedgerEntry."Lot No.";
                end;
            end;
        end;
        if not IdentityFound then begin
            ItemReference.SetRange("Reference No.", ScanCode);
            if StrLen(ScanCode) in [8, 12, 13, 14] then begin
                ItemReference.BETFNSetGTINReferenceTypeFilter();
                IdentityFound := ItemReference.FindFirst();
                if IdentityFound then
                    TempCandidate.GTIN := ScanCode;
            end;
            if not IdentityFound then begin
                ItemReference.Reset();
                ItemReference.SetCurrentKey("Reference Type", "Reference No.");
                ItemReference.SetRange("Reference No.", ScanCode);
                IdentityFound := ItemReference.FindFirst();
            end;
            if IdentityFound then begin
                TempCandidate."Item No." := ItemReference."Item No.";
                TempCandidate."Variant Code" := ItemReference."Variant Code";
            end;
        end;
        if not IdentityFound then begin
            OnAfterResolveInventoryItemScan(ScanValue, 'MDE Inventory', InventoryContext, TempCandidate, IsHandled, ProjectSuccess, ErrorText);
            if IsHandled then
                IdentityFound := ProjectSuccess;
        end;
        if not IdentityFound then begin
            if ErrorText = '' then
                ErrorText := StrSubstNo(UnknownErr, ScanValue, InventoryContext."Phys. Inventory Order No.", InventoryContext."Phys. Inventory Recording No.", InventoryContext."Location Code");
            exit(false);
        end;
        if not CheckInventoryIdentity(ScanValue, InventoryContext, TempCandidate, ErrorText) then
            exit(false);
        TempCandidate."Location Code" := InventoryContext."Location Code";
        TempCandidate."Bin Code" := InventoryContext."Bin Code";
        TempCandidate."Phys. Inventory Order No." := InventoryContext."Phys. Inventory Order No.";
        TempCandidate."Phys. Inventory Recording No." := InventoryContext."Phys. Inventory Recording No.";
        TempCandidate.Quantity := 1;
        ScanResult := TempCandidate;
        Clear(ErrorText);
        exit(true);
    end;

    local procedure CheckInventoryIdentity(ScanValue: Text; InventoryContext: Record "BET FN MDE Process"; var Candidate: Record "BET FN MDE Process" temporary; var ErrorText: Text): Boolean
    var
        IdentificationCard: Record "BET FN Identification Card";
        Item: Record Item;
        ItemLedgerEntry: Record "Item Ledger Entry";
        ItemReference: Record "Item Reference";
        ItemTrackingCode: Record "Item Tracking Code";
        ItemVariant: Record "Item Variant";
        IdentityCode: Code[50];
        SerialTracked: Boolean;
        LotTracked: Boolean;
        InvalidErr: Label 'Inventory scan %1 for item %2, order %3, recording %4 in location %5 has an invalid item, variant or tracking assignment. Check the existing identification and item setup.', Comment = '%1 = scan, %2 = item, %3 = order, %4 = recording, %5 = location';
        SerialErr: Label 'Inventory for item %1, order %2, recording %3 in location %4 requires its serial number. Scan the existing serial identity instead of %5.', Comment = '%1 = item, %2 = order, %3 = recording, %4 = location, %5 = scan';
        LotErr: Label 'Inventory for item %1, order %2, recording %3 in location %4 requires its lot number. Scan the existing lot identity instead of %5.', Comment = '%1 = item, %2 = order, %3 = recording, %4 = location, %5 = scan';
    begin
        ErrorText := StrSubstNo(InvalidErr, ScanValue, Candidate."Item No.", InventoryContext."Phys. Inventory Order No.", InventoryContext."Phys. Inventory Recording No.", InventoryContext."Location Code");
        if not Item.Get(Candidate."Item No.") then
            exit(false);
        if Item."BET FN Ident Nos Type Enum" <> Item."BET FN Ident Nos Type Enum"::Default then begin
            if Candidate."Variant Code" = '' then
                exit(false);
            if not ItemVariant.Get(Item."No.", Candidate."Variant Code") then
                exit(false);
            if (ItemVariant."BET FN Colour" = '') or (ItemVariant."BET FN Size Run" = '') or (ItemVariant."BET FN Size" = '') then
                exit(false);
        end else
            if Candidate."Variant Code" <> '' then
                if not ItemVariant.Get(Item."No.", Candidate."Variant Code") then
                    exit(false);
        Candidate.Colour := ItemVariant."BET FN Colour";
        Candidate."Size Run" := ItemVariant."BET FN Size Run";
        Candidate.Size := ItemVariant."BET FN Size";
        if Item."Item Tracking Code" <> '' then begin
            if not ItemTrackingCode.Get(Item."Item Tracking Code") then
                exit(false);
            SerialTracked := ItemTrackingCode."SN Specific Tracking" or ItemTrackingCode."SN Warehouse Tracking";
            LotTracked := ItemTrackingCode."Lot Specific Tracking" or ItemTrackingCode."Lot Warehouse Tracking";
        end;
        if SerialTracked then
            if Candidate."Serial No." = '' then begin
                ErrorText := StrSubstNo(SerialErr, Item."No.", InventoryContext."Phys. Inventory Order No.", InventoryContext."Phys. Inventory Recording No.", InventoryContext."Location Code", ScanValue);
                exit(false);
            end;
        if not SerialTracked then
            if LotTracked then
                if Candidate."Lot No." = '' then begin
                    ErrorText := StrSubstNo(LotErr, Item."No.", InventoryContext."Phys. Inventory Order No.", InventoryContext."Phys. Inventory Recording No.", InventoryContext."Location Code", ScanValue);
                    exit(false);
                end;
        if Item."BET FN Ident Nos Type Enum" in [Item."BET FN Ident Nos Type Enum"::"Single Ident", Item."BET FN Ident Nos Type Enum"::"Group Ident"] then begin
            IdentityCode := Candidate."Serial No.";
            if IdentityCode = '' then
                IdentityCode := Candidate."Lot No.";
            if StrLen(IdentityCode) > MaxStrLen(IdentificationCard."No.") then
                exit(false);
            if not IdentificationCard.Get(CopyStr(IdentityCode, 1, MaxStrLen(IdentificationCard."No."))) then
                exit(false);
            if (IdentificationCard."Item No." <> Item."No.") or (IdentificationCard."Variant Code" <> Candidate."Variant Code") then
                exit(false);
            if IdentificationCard."Ident Numbers Type Enum" <> Item."BET FN Ident Nos Type Enum" then
                exit(false);
            if SerialTracked then begin
                if IdentificationCard."Ident Numbers Type Enum" <> IdentificationCard."Ident Numbers Type Enum"::"Single Ident" then
                    exit(false);
                if LotTracked then begin
                    if Candidate."Lot No." = '' then
                        Candidate."Lot No." := IdentificationCard."Main Ident No.";
                    if Candidate."Lot No." <> IdentificationCard."Main Ident No." then
                        exit(false);
                end;
            end else
                if IdentificationCard."Ident Numbers Type Enum" <> IdentificationCard."Ident Numbers Type Enum"::"Group Ident" then
                    exit(false);
        end;
        if LotTracked then
            if Candidate."Lot No." = '' then begin
                ErrorText := StrSubstNo(LotErr, Item."No.", InventoryContext."Phys. Inventory Order No.", InventoryContext."Phys. Inventory Recording No.", InventoryContext."Location Code", ScanValue);
                exit(false);
            end;
        if Candidate."Serial No." <> '' then
            if not SerialTracked then
                exit(false);
        if Candidate."Lot No." <> '' then
            if not LotTracked then
                exit(false);
        if Item."BET FN Ident Nos Type Enum" in [Item."BET FN Ident Nos Type Enum"::Default, Item."BET FN Ident Nos Type Enum"::GTIN] then
            if (Candidate."Serial No." <> '') or (Candidate."Lot No." <> '') then begin
                ItemLedgerEntry.SetRange("Item No.", Item."No.");
                ItemLedgerEntry.SetRange("Variant Code", Candidate."Variant Code");
                ItemLedgerEntry.SetRange("Serial No.", Candidate."Serial No.");
                ItemLedgerEntry.SetRange("Lot No.", Candidate."Lot No.");
                if ItemLedgerEntry.IsEmpty() then
                    exit(false);
            end;
        if Candidate.GTIN <> '' then begin
            ItemReference.BETFNSetGTINReferenceTypeFilter();
            ItemReference.SetRange("Reference No.", Candidate.GTIN);
            ItemReference.SetRange("Item No.", Item."No.");
            ItemReference.SetRange("Variant Code", Candidate."Variant Code");
            if ItemReference.IsEmpty() then
                exit(false);
        end;
        Clear(ErrorText);
        exit(true);
    end;

    [IntegrationEvent(false, false)]
    local procedure OnAfterResolveInventoryItemScan(ScanValue: Text; ProcessContext: Text; InventoryContext: Record "BET FN MDE Process"; var ScanResult: Record "BET FN MDE Process" temporary; var IsHandled: Boolean; var Success: Boolean; var ErrorText: Text)
    begin
    end;

    procedure ResolveCorrectionItemScan(ScanValue: Text; LocationCode: Code[10]; var ScanResult: Record "BET FN MDE Process"; var ErrorText: Text): Boolean
    var
        WarehouseSetup: Record "BET FN BE Warehouse Setup";
        IdentificationCard: Record "BET FN Identification Card";
        Item: Record Item;
        ItemReference: Record "Item Reference";
        ItemTrackingCode: Record "Item Tracking Code";
        ItemVariant: Record "Item Variant";
        UnknownScanErr: Label 'Scan %1 is not a known identification number, GTIN or barcode reference for warehouse correction in location %2.', Comment = '%1 = scan value, %2 = location';
        TrackingScanErr: Label 'Scan %1 for item %2 in correction location %3 requires its existing serial/lot identification card. Scan the known identification number instead of a GTIN or barcode reference.', Comment = '%1 = scan value, %2 = item, %3 = location';
        InvalidIdentityErr: Label 'Identification %1 for item %2 is incompatible with its tracking setup in correction location %3. Check the existing card and its serial/lot assignment.', Comment = '%1 = identity, %2 = item, %3 = location';
    begin
        Clear(ScanResult);
        Clear(ErrorText);
        WarehouseSetup.Get();
        if WarehouseSetup."Main ScanPage enable Ident No." then
            if StrLen(ScanValue) <= MaxStrLen(IdentificationCard."No.") then
                if IdentificationCard.Get(CopyStr(ScanValue, 1, MaxStrLen(IdentificationCard."No."))) then begin
                    Item.Get(IdentificationCard."Item No.");
                    if not ItemTrackingCode.Get(Item."Item Tracking Code") then begin
                        ErrorText := StrSubstNo(InvalidIdentityErr, ScanValue, Item."No.", LocationCode);
                        exit(false);
                    end;
                    case IdentificationCard."Ident Numbers Type Enum" of
                        IdentificationCard."Ident Numbers Type Enum"::"Single Ident":
                            begin
                                ScanResult."Serial No." := IdentificationCard."No.";
                                if ItemTrackingCode."Lot Specific Tracking" or ItemTrackingCode."Lot Warehouse Tracking" then
                                    ScanResult."Lot No." := IdentificationCard."Main Ident No.";
                            end;
                        IdentificationCard."Ident Numbers Type Enum"::"Group Ident":
                            ScanResult."Lot No." := IdentificationCard."No.";
                        else begin
                            ErrorText := StrSubstNo(InvalidIdentityErr, ScanValue, Item."No.", LocationCode);
                            exit(false);
                        end;
                    end;
                    if (ItemTrackingCode."SN Specific Tracking" or ItemTrackingCode."SN Warehouse Tracking") then
                        if ScanResult."Serial No." = '' then begin
                            ErrorText := StrSubstNo(InvalidIdentityErr, ScanValue, Item."No.", LocationCode);
                            exit(false);
                        end;
                    if (ItemTrackingCode."Lot Specific Tracking" or ItemTrackingCode."Lot Warehouse Tracking") then
                        if ScanResult."Lot No." = '' then begin
                            ErrorText := StrSubstNo(InvalidIdentityErr, ScanValue, Item."No.", LocationCode);
                            exit(false);
                        end;
                    if ScanResult."Serial No." <> '' then
                        if not (ItemTrackingCode."SN Specific Tracking" or ItemTrackingCode."SN Warehouse Tracking") then begin
                            ErrorText := StrSubstNo(InvalidIdentityErr, ScanValue, Item."No.", LocationCode);
                            exit(false);
                        end;
                    if Item."BET FN Ident Nos Type Enum" <> Item."BET FN Ident Nos Type Enum"::Default then
                        if IdentificationCard."Variant Code" = '' then begin
                            ErrorText := StrSubstNo(InvalidIdentityErr, ScanValue, Item."No.", LocationCode);
                            exit(false);
                        end;
                    if IdentificationCard."Variant Code" <> '' then
                        if not ItemVariant.Get(Item."No.", IdentificationCard."Variant Code") then begin
                            ErrorText := StrSubstNo(InvalidIdentityErr, ScanValue, Item."No.", LocationCode);
                            exit(false);
                        end;
                    ScanResult."Item No." := IdentificationCard."Item No.";
                    ScanResult."Variant Code" := IdentificationCard."Variant Code";
                    exit(true);
                end;

        ItemReference.SetRange("Reference No.", ScanValue);
        if StrLen(ScanValue) in [8, 12, 13, 14] then begin
            ItemReference.BETFNSetGTINReferenceTypeFilter();
            if ItemReference.FindFirst() then
                ScanResult.GTIN := CopyStr(ItemReference."Reference No.", 1, MaxStrLen(ScanResult.GTIN));
        end;
        if ScanResult.GTIN = '' then begin
            ItemReference.SetRange("Reference Type", ItemReference."Reference Type"::"Bar Code");
            if not ItemReference.FindSet() then begin
                ErrorText := StrSubstNo(UnknownScanErr, ScanValue, LocationCode);
                exit(false);
            end;
            if ItemReference.Next() <> 0 then begin
                ErrorText := StrSubstNo(UnknownScanErr, ScanValue, LocationCode);
                exit(false);
            end;
        end;
        Item.Get(ItemReference."Item No.");
        if ItemTrackingCode.Get(Item."Item Tracking Code") then
            if ItemTrackingCode."SN Specific Tracking" or ItemTrackingCode."SN Warehouse Tracking" or
               ItemTrackingCode."Lot Specific Tracking" or ItemTrackingCode."Lot Warehouse Tracking"
            then begin
                ErrorText := StrSubstNo(TrackingScanErr, ScanValue, Item."No.", LocationCode);
                exit(false);
            end;
        ScanResult."Item No." := ItemReference."Item No.";
        ScanResult."Variant Code" := ItemReference."Variant Code";
        exit(true);
    end;

    /// <summary>
    /// Resolves an information scan without creating or changing business records.
    /// </summary>
    /// <param name="ScanValue">Complete scanned identity or reference.</param>
    /// <param name="LocationCode">Current information location.</param>
    /// <param name="ScanResult">Temporary resolved identity.</param>
    /// <param name="InformationItem">Existing resolved item.</param>
    /// <param name="InformationVariant">Optional existing variant.</param>
    /// <param name="RecognizedItemInput">Distinguishes invalid identities from unknown input.</param>
    /// <param name="ErrorText">Actionable information error.</param>
    /// <returns>True for a complete valid identity.</returns>
    procedure ResolveInformationItemScan(ScanValue: Text; LocationCode: Code[10]; var ScanResult: Record "BET FN MDE Process" temporary; var InformationItem: Record Item; var InformationVariant: Record "Item Variant"; var RecognizedItemInput: Boolean; var ErrorText: Text): Boolean
    var
        WarehouseSetup: Record "BET FN BE Warehouse Setup";
        IdentificationCard: Record "BET FN Identification Card";
        ItemLedgerEntry: Record "Item Ledger Entry";
        ItemReference: Record "Item Reference";
        TempCandidate: Record "BET FN MDE Process" temporary;
        ScanCode: Code[50];
        CardFound: Boolean;
        IdentityFound: Boolean;
        IsHandled: Boolean;
        ProjectSuccess: Boolean;
        LengthErr: Label 'MDE information scan %1 in location %2 must contain between 1 and 50 characters. Scan the complete identity or reference.', Comment = '%1 = scan, %2 = location';
        SetupErr: Label 'MDE information in location %1 requires Fashion warehouse setup. Open Warehouse Setup and complete the scan settings.', Comment = '%1 = location';
        UnknownErr: Label 'MDE information scan %1 in location %2 is unknown. Check the existing identity or item reference.', Comment = '%1 = scan, %2 = location';
        CardTypeErr: Label 'MDE information identity %1 in location %2 has an unsupported identification type. Check its existing identification card.', Comment = '%1 = scan, %2 = location';
        CardAssignmentErr: Label 'MDE information identity %1 in location %2 has no consistent posted tracking assignment. Check the existing identification card and item tracking entries.', Comment = '%1 = scan, %2 = location';
    begin
        Clear(ScanResult);
        Clear(InformationItem);
        Clear(InformationVariant);
        Clear(ErrorText);
        RecognizedItemInput := false;
        if (StrLen(ScanValue) = 0) or (StrLen(ScanValue) > MaxStrLen(ScanCode)) then begin
            ErrorText := StrSubstNo(LengthErr, ScanValue, LocationCode);
            exit(false);
        end;
        ScanCode := CopyStr(ScanValue, 1, MaxStrLen(ScanCode));
        if not WarehouseSetup.Get() then begin
            ErrorText := StrSubstNo(SetupErr, LocationCode);
            exit(false);
        end;

        if WarehouseSetup."Main ScanPage enable Ident No." then begin
            if StrLen(ScanCode) <= MaxStrLen(IdentificationCard."No.") then
                CardFound := IdentificationCard.Get(CopyStr(ScanCode, 1, MaxStrLen(IdentificationCard."No.")));
            if CardFound then begin
                RecognizedItemInput := true;
                TempCandidate."Item No." := IdentificationCard."Item No.";
                TempCandidate."Variant Code" := IdentificationCard."Variant Code";
                case IdentificationCard."Ident Numbers Type Enum" of
                    IdentificationCard."Ident Numbers Type Enum"::"Single Ident":
                        TempCandidate."Serial No." := IdentificationCard."No.";
                    IdentificationCard."Ident Numbers Type Enum"::"Group Ident":
                        TempCandidate."Lot No." := IdentificationCard."No.";
                    IdentificationCard."Ident Numbers Type Enum"::Default,
                    IdentificationCard."Ident Numbers Type Enum"::GTIN:
                        begin
                            ItemLedgerEntry.SetRange("Item No.", IdentificationCard."Item No.");
                            ItemLedgerEntry.SetRange("Variant Code", IdentificationCard."Variant Code");
                            ItemLedgerEntry.SetRange("Serial No.", ScanCode);
                            IdentityFound := CollectInformationLedgerIdentity(ItemLedgerEntry, true, TempCandidate, RecognizedItemInput, ErrorText, ScanValue, LocationCode);
                            if not IdentityFound then
                                if ErrorText = '' then begin
                                    ItemLedgerEntry.SetRange("Serial No.");
                                    ItemLedgerEntry.SetRange("Lot No.", ScanCode);
                                    IdentityFound := CollectInformationLedgerIdentity(ItemLedgerEntry, false, TempCandidate, RecognizedItemInput, ErrorText, ScanValue, LocationCode);
                                end;
                            if not IdentityFound then begin
                                if ErrorText = '' then
                                    ErrorText := StrSubstNo(CardAssignmentErr, ScanValue, LocationCode);
                                exit(false);
                            end;
                        end;
                    else begin
                        ErrorText := StrSubstNo(CardTypeErr, ScanValue, LocationCode);
                        exit(false);
                    end;
                end;
                IdentityFound := true;
            end else begin
                ItemLedgerEntry.SetRange("Serial No.", ScanCode);
                IdentityFound := CollectInformationLedgerIdentity(ItemLedgerEntry, true, TempCandidate, RecognizedItemInput, ErrorText, ScanValue, LocationCode);
                if not RecognizedItemInput then begin
                    ItemLedgerEntry.Reset();
                    ItemLedgerEntry.SetRange("Lot No.", ScanCode);
                    IdentityFound := CollectInformationLedgerIdentity(ItemLedgerEntry, false, TempCandidate, RecognizedItemInput, ErrorText, ScanValue, LocationCode);
                end;
            end;
        end;

        if not RecognizedItemInput then begin
            ItemReference.SetRange("Reference No.", ScanCode);
            if StrLen(ScanCode) in [8, 12, 13, 14] then begin
                ItemReference.BETFNSetGTINReferenceTypeFilter();
                IdentityFound := CollectInformationReferenceIdentity(ItemReference, TempCandidate, RecognizedItemInput, ErrorText, ScanValue, LocationCode);
                if IdentityFound then
                    TempCandidate.GTIN := ScanCode;
            end;
            if not RecognizedItemInput then begin
                ItemReference.Reset();
                ItemReference.SetCurrentKey("Reference Type", "Reference No.");
                ItemReference.SetRange("Reference No.", ScanCode);
                IdentityFound := CollectInformationReferenceIdentity(ItemReference, TempCandidate, RecognizedItemInput, ErrorText, ScanValue, LocationCode);
            end;
        end;

        if not RecognizedItemInput then begin
            OnAfterResolveInformationItemScan(ScanValue, 'MDE Information', LocationCode, true, TempCandidate, IsHandled, ProjectSuccess, ErrorText);
            if IsHandled then begin
                RecognizedItemInput := true;
                IdentityFound := ProjectSuccess;
            end;
        end;
        if not IdentityFound then begin
            if ErrorText = '' then
                ErrorText := StrSubstNo(UnknownErr, ScanValue, LocationCode);
            exit(false);
        end;
        if not CheckInformationIdentity(ScanValue, LocationCode, TempCandidate, IdentificationCard, CardFound, InformationItem, InformationVariant, ErrorText) then begin
            Clear(InformationItem);
            Clear(InformationVariant);
            exit(false);
        end;
        TempCandidate."Location Code" := LocationCode;
        TempCandidate.Quantity := 0;
        ScanResult := TempCandidate;
        Clear(ErrorText);
        exit(true);
    end;

    local procedure CollectInformationReferenceIdentity(var ItemReference: Record "Item Reference"; var Candidate: Record "BET FN MDE Process" temporary; var RecognizedItemInput: Boolean; var ErrorText: Text; ScanValue: Text; LocationCode: Code[10]): Boolean
    var
        AmbiguousErr: Label 'MDE information reference %1 in location %2 refers to different items or variants. Correct the duplicate item references.', Comment = '%1 = reference, %2 = location';
    begin
        if not ItemReference.FindSet() then
            exit(false);
        RecognizedItemInput := true;
        Candidate."Item No." := ItemReference."Item No.";
        Candidate."Variant Code" := ItemReference."Variant Code";
        repeat
            if (ItemReference."Item No." <> Candidate."Item No.") or (ItemReference."Variant Code" <> Candidate."Variant Code") then begin
                ErrorText := StrSubstNo(AmbiguousErr, ScanValue, LocationCode);
                exit(false);
            end;
        until ItemReference.Next() = 0;
        exit(true);
    end;

    local procedure CollectInformationLedgerIdentity(var ItemLedgerEntry: Record "Item Ledger Entry"; SerialInput: Boolean; var Candidate: Record "BET FN MDE Process" temporary; var RecognizedItemInput: Boolean; var ErrorText: Text; ScanValue: Text; LocationCode: Code[10]): Boolean
    var
        AmbiguousErr: Label 'MDE information identity %1 in location %2 has different item, variant or tracking assignments. Check the existing tracking entries.', Comment = '%1 = identity, %2 = location';
    begin
        if not ItemLedgerEntry.FindSet() then
            exit(false);
        RecognizedItemInput := true;
        Candidate."Item No." := ItemLedgerEntry."Item No.";
        Candidate."Variant Code" := ItemLedgerEntry."Variant Code";
        Candidate."Lot No." := ItemLedgerEntry."Lot No.";
        if SerialInput then
            Candidate."Serial No." := ItemLedgerEntry."Serial No.";
        repeat
            if (ItemLedgerEntry."Item No." <> Candidate."Item No.") or (ItemLedgerEntry."Variant Code" <> Candidate."Variant Code") or
               (ItemLedgerEntry."Lot No." <> Candidate."Lot No.") then begin
                ErrorText := StrSubstNo(AmbiguousErr, ScanValue, LocationCode);
                exit(false);
            end;
            if SerialInput then
                if ItemLedgerEntry."Serial No." <> Candidate."Serial No." then begin
                    ErrorText := StrSubstNo(AmbiguousErr, ScanValue, LocationCode);
                    exit(false);
                end;
        until ItemLedgerEntry.Next() = 0;
        exit(true);
    end;

    local procedure CheckInformationIdentity(ScanValue: Text; LocationCode: Code[10]; var Candidate: Record "BET FN MDE Process" temporary; var IdentificationCard: Record "BET FN Identification Card"; CardFound: Boolean; var InformationItem: Record Item; var InformationVariant: Record "Item Variant"; var ErrorText: Text): Boolean
    var
        ItemTrackingCode: Record "Item Tracking Code";
        ItemLedgerEntry: Record "Item Ledger Entry";
        SerialTracked: Boolean;
        LotTracked: Boolean;
        InvalidErr: Label 'MDE information scan %1 for item %2 in location %3 has an invalid item, variant or tracking assignment. Check the item and existing identity.', Comment = '%1 = scan, %2 = item, %3 = location';
        SerialErr: Label 'MDE information for item %1 in location %2 requires its serial number. Scan the existing serial identity instead of %3.', Comment = '%1 = item, %2 = location, %3 = scan';
        LotErr: Label 'MDE information for item %1 in location %2 requires its lot number. Scan the existing lot identity instead of %3.', Comment = '%1 = item, %2 = location, %3 = scan';
        CardErr: Label 'MDE information identity %1 for item %2 in location %3 requires its valid existing Fashion identification card. Correct the card assignment in Identification Cards.', Comment = '%1 = scan, %2 = item, %3 = location';
    begin
        ErrorText := StrSubstNo(InvalidErr, ScanValue, Candidate."Item No.", LocationCode);
        if Candidate."Item No." = '' then
            exit(false);
        if not InformationItem.Get(Candidate."Item No.") then
            exit(false);
        if CardFound then
            if IdentificationCard."Ident Numbers Type Enum" in [IdentificationCard."Ident Numbers Type Enum"::Default, IdentificationCard."Ident Numbers Type Enum"::GTIN] then
                if IdentificationCard."Ident Numbers Type Enum" <> InformationItem."BET FN Ident Nos Type Enum" then
                    exit(false);
        if InformationItem."BET FN Ident Nos Type Enum" <> InformationItem."BET FN Ident Nos Type Enum"::Default then
            if Candidate."Variant Code" = '' then
                exit(false);
        if Candidate."Variant Code" <> '' then
            if not InformationVariant.Get(Candidate."Item No.", Candidate."Variant Code") then
                exit(false);
        if InformationItem."Item Tracking Code" <> '' then begin
            if not ItemTrackingCode.Get(InformationItem."Item Tracking Code") then
                exit(false);
            SerialTracked := ItemTrackingCode."SN Specific Tracking" or ItemTrackingCode."SN Warehouse Tracking";
            LotTracked := ItemTrackingCode."Lot Specific Tracking" or ItemTrackingCode."Lot Warehouse Tracking";
        end;
        if CardFound then
            if IdentificationCard."Ident Numbers Type Enum" = IdentificationCard."Ident Numbers Type Enum"::"Single Ident" then
                if LotTracked then
                    Candidate."Lot No." := IdentificationCard."Main Ident No.";
        if SerialTracked then
            if Candidate."Serial No." = '' then begin
                ErrorText := StrSubstNo(SerialErr, Candidate."Item No.", LocationCode, ScanValue);
                exit(false);
            end;
        if LotTracked then
            if Candidate."Lot No." = '' then begin
                ErrorText := StrSubstNo(LotErr, Candidate."Item No.", LocationCode, ScanValue);
                exit(false);
            end;
        if Candidate."Serial No." <> '' then
            if not SerialTracked then
                exit(false);
        if Candidate."Lot No." <> '' then
            if not LotTracked then
                exit(false);
        if not CardFound then
            if InformationItem."BET FN Ident Nos Type Enum" in [InformationItem."BET FN Ident Nos Type Enum"::Default, InformationItem."BET FN Ident Nos Type Enum"::GTIN] then
                if (Candidate."Serial No." <> '') or (Candidate."Lot No." <> '') then begin
                    ItemLedgerEntry.SetRange("Item No.", Candidate."Item No.");
                    ItemLedgerEntry.SetRange("Variant Code", Candidate."Variant Code");
                    ItemLedgerEntry.SetRange("Serial No.", Candidate."Serial No.");
                    ItemLedgerEntry.SetRange("Lot No.", Candidate."Lot No.");
                    if ItemLedgerEntry.IsEmpty() then
                        exit(false);
                end;
        if InformationItem."BET FN Ident Nos Type Enum" in [InformationItem."BET FN Ident Nos Type Enum"::"Single Ident", InformationItem."BET FN Ident Nos Type Enum"::"Group Ident"] then begin
            if not CardFound then
                if Candidate."Serial No." <> '' then begin
                    if StrLen(Candidate."Serial No.") <= MaxStrLen(IdentificationCard."No.") then
                        CardFound := IdentificationCard.Get(CopyStr(Candidate."Serial No.", 1, MaxStrLen(IdentificationCard."No.")));
                end else
                    if StrLen(Candidate."Lot No.") <= MaxStrLen(IdentificationCard."No.") then
                        CardFound := IdentificationCard.Get(CopyStr(Candidate."Lot No.", 1, MaxStrLen(IdentificationCard."No.")));
            ErrorText := StrSubstNo(CardErr, ScanValue, Candidate."Item No.", LocationCode);
            if not CardFound then
                exit(false);
            if (IdentificationCard."Item No." <> Candidate."Item No.") or (IdentificationCard."Variant Code" <> Candidate."Variant Code") then
                exit(false);
            if SerialTracked then begin
                if IdentificationCard."Ident Numbers Type Enum" <> IdentificationCard."Ident Numbers Type Enum"::"Single Ident" then
                    exit(false);
                if IdentificationCard."No." <> Candidate."Serial No." then
                    exit(false);
                if LotTracked then
                    if IdentificationCard."Main Ident No." <> Candidate."Lot No." then
                        exit(false);
            end else begin
                if IdentificationCard."Ident Numbers Type Enum" <> IdentificationCard."Ident Numbers Type Enum"::"Group Ident" then
                    exit(false);
                if IdentificationCard."No." <> Candidate."Lot No." then
                    exit(false);
            end;
        end;
        Clear(ErrorText);
        exit(true);
    end;

    [IntegrationEvent(false, false)]
    local procedure OnAfterResolveInformationItemScan(ScanValue: Text; ProcessContext: Text; LocationCode: Code[10]; ReadOnly: Boolean; var ScanResult: Record "BET FN MDE Process" temporary; var IsHandled: Boolean; var Success: Boolean; var ErrorText: Text)
    begin
    end;

    /// <summary>
    /// Get item varinat from item reference barcode
    /// </summary>
    /// <param name="Barcode"></param>
    /// <param name="ItemVariant2"></param>
    /// <returns>true, if Item Variant was found, false if no Item Variant was found</returns>
    procedure GetItemVariantFromItemReferenceBarcode(Barcode: Code[20]; var ItemVariant2: Record "Item Variant"): Boolean
    var
        ItemReference: Record "Item Reference";
        IsHandled: Boolean;
        Result: Boolean;
    begin
        ItemReference.Reset();
        ItemReference.BETFNSetGTINReferenceTypeFilter();
        ItemReference.SetRange("Reference No.", Barcode);

        if ItemReference.FindFirst() then begin
            ItemVariant2.Get(ItemReference."Item No.", ItemReference."Variant Code");
            exit(true);
        end;

        ItemReference.Reset();
        ItemReference.SetCurrentKey("Reference Type", "Reference No.");
        ItemReference.SetRange("Reference Type", ItemReference."Reference Type"::"Bar Code");
        ItemReference.SetRange("Reference No.", Barcode);
        if ItemReference.FindSet() and (ItemReference.Next() = 0) then begin //gescannter Barcode muss eindeutig sein
            ItemVariant2.Get(ItemReference."Item No.", ItemReference."Variant Code");
            exit(true);
        end;
        OnAfterGetItemVariantFromItemReferenceBarcode(Barcode, ItemVariant2, IsHandled, Result);
        if IsHandled then
            exit(Result);
        exit(false);
    end;

    /// <summary>
    /// Get barcode from item variant
    /// </summary>
    /// <param name="ItemVariant"></param>
    /// <param name="Barcode"></param>
    /// <param name="BarcodeType"></param>
    procedure GetBarcodeFromItemVariant2(var ItemVariant: Record "Item Variant"; var Barcode: Code[20]; var BarcodeType: Enum "BET FN Barcode Type")
    var
        ItemReference: Record "Item Reference";
    begin
        ItemReference.Reset();
        ItemReference.SetCurrentKey("Item No.", "Variant Code", "Unit of Measure");
        ItemReference.SetRange("Item No.", ItemVariant."Item No.");
        ItemReference.SetRange("Variant Code", ItemVariant.Code);
        ItemReference.BETFNSetGTINReferenceTypeFilter();

        if ItemReference.FindLast() then begin
            Barcode := CopyStr(ItemReference."Reference No.", 1, MaxStrLen(Barcode));
            BarcodeType := BarcodeType::EAN;
            exit;
        end else begin

            ItemReference.Reset();
            ItemReference.SetCurrentKey("Item No.", "Variant Code", "Unit of Measure", "Reference Type", "Reference No.");
            ItemReference.SetRange("Item No.", ItemVariant."Item No.");
            ItemReference.SetRange("Variant Code", ItemVariant.Code);
            ItemReference.SetRange("Reference Type", ItemReference."Reference Type"::"Bar Code");
            if ItemReference.FindLast() then begin
                Barcode := CopyStr(ItemReference."Reference No.", 1, MaxStrLen(Barcode));
                BarcodeType := BarcodeType::"Barcode Item Reference";
                exit;
            end;
        end;

        //wenn nichts gefunden wird dann Typ und Barcode zurücksetrzten
        Clear(Barcode);
        BarcodeType := BarcodeType::None;
    end;

    /// <summary>
    /// Check Scan Value Format.
    /// </summary>
    /// <param name="Value">Scanned Value</param>
    /// <param name="ErrorText">Error Text</param>
    /// <returns>true if string format ok, false if string format not ok.</returns>
    procedure CheckScanValueFormat(Value: Text; ErrorText: Text): Boolean
    var
        ScanValueTooLongErr: Label 'The scanned value "%1" is too long.', Comment = '%1: scanned value';
    begin
        if Value = '' then begin
            ErrorText := GetScanValueNotValid(Value);
            exit(false);
        end;

        if StrLen(Value) > 20 then begin
            ErrorText := StrSubstNo(ScanValueTooLongErr, Value);
            exit(false);
        end;

        exit(true);
    end;

    /// <summary>
    /// Check if field "Location Code" is set on MDE Buffer
    /// </summary>
    /// <param name="TempBETFNMDEProcess"></param>
    /// <param name="ErrorText"></param>
    /// <returns>true, if field "Location Code" is set, false if field "Location Code" is not set</returns>
    procedure CheckLocationMDEBuffer(TempBETFNMDEProcess: Record "BET FN MDE Process" temporary; var ErrorText: Text): Boolean
    var
        SelectALocationErr: Label 'Scan or select a location first';
    begin
        if TempBETFNMDEProcess."Location Code" = '' then begin
            ErrorText := SelectALocationErr;
            exit(false);
        end;

        exit(true);
    end;

    #region Labels & Messages

    /// <summary>
    /// Returns error message text for a non valid barcode.
    /// </summary>
    /// <param name="Value"></param>
    /// <returns>error message text for a non valid barcode.</returns>
    procedure GetScanValueNotValid(Value: Text): Text
    var
        ScanValueNotValidErr: Label 'The scanned value "%1" is no valid barcode.', Comment = '%1: scanned value';
    begin
        exit(StrSubstNo(ScanValueNotValidErr, Value));
    end;

    /// <summary>
    /// Returns scan EAN put box label for MDE.
    /// </summary>
    /// <returns>Scan EAN put box label for MDE</returns>
    procedure GetScanEANLabel(): Text
    var
        ScanGTINLbl: Label 'Scan GTIN';
    begin
        exit(ScanGTINLbl);
    end;

    /// <summary>
    /// Returns scan bin put box label for MDE.
    /// </summary>
    /// <returns>Scan Bin put box label for MDE.</returns>
    procedure GetScanBinLabel(): Text
    var
        ScanBinLbl: Label 'Scan Bin';
    begin
        exit(ScanBinLbl);
    end;

    /// <summary>
    /// Returns error message text scan EAN first.
    /// </summary>
    /// <returns>Error Message Text</returns>
    procedure GetScanEANFirstError(): Text
    var
        ScanGTINFirstErr: Label 'Please scan an GTIN code first';
    begin
        exit(ScanGTINFirstErr);
    end;

    /// <summary>
    /// Returns Error Message Text scan bin first.
    /// </summary>
    /// <returns>Error Message Text</returns>
    procedure GetScanBinFirst(): Text
    var
        ScanBinFirstErr: Label 'Wrong Input. Scan the GTIN again.';
    begin
        exit(ScanBinFirstErr);
    end;


    /// <summary>
    /// Returns Error Message no variant found for barcode
    /// </summary>
    /// <param name="Value"></param>
    /// <returns>Error Message Text</returns>
    procedure GetNoVariantForEANError(Value: Text): Text
    var
        NoVariantFoundErr: Label 'No item variant found for scanned barcode "%1".', Comment = '%1: scanned barcode';
    begin
        exit(StrSubstNo(NoVariantFoundErr, Value));
    end;

    /// <summary>
    /// Returns Label for Cancel Button
    /// </summary>
    /// <returns>Label for Cancel Button</returns>
    procedure GetCancelLabel(): Text
    var
        ActivateCancelLbl: Label 'Cancel';
    begin
        exit(ActivateCancelLbl);
    end;

    /// <summary>
    /// Returns Error Message no valid location selected
    /// </summary>
    /// <returns>Error Message Text</returns>

    procedure GetNoValidLocationError(): Text
    var
        NoLocationSelectedErr: Label 'No location selected';
    begin
        exit(NoLocationSelectedErr);
    end;

    /// <summary>
    /// Returns Scan Location Label
    /// </summary>
    /// <returns>Label Scan Location</returns>
    procedure GetScanLocationLabel(): Text
    var
        ScanLocationLbl: Label 'Scan Location';
    begin
        exit(ScanLocationLbl);
    end;

    /// <summary>
    /// Returns Scan Target Bin Put Box Label
    /// </summary>
    /// <returns>Label Scan Target Bin</returns>

    procedure GetScanTargetBinLabel(): Text
    var
        ScanTargetBinLbl: Label 'Scan Target Bin';
    begin
        exit(ScanTargetBinLbl);
    end;

    /// <summary>
    /// Returns Scan Source Bin Put Box Label
    /// </summary>
    /// <returns>Label Scan Source Bin</returns>
    procedure GetScanSourceBinLabel(): Text
    var
        ScanSourceBinLbl: Label 'Scan Source Bin';
    begin
        exit(ScanSourceBinLbl);
    end;

    /// <summary>
    /// Returns Error Message Text missing target bin
    /// </summary>
    /// <returns>Error Message Text missing target bin</returns>

    procedure GetMissingTargetBinErr(): Text
    var
        MissingTargetBinErr: Label 'Please scan target bin first.';
    begin
        exit(MissingTargetBinErr);
    end;

    /// <summary>
    /// Returns Error Message Text missing source bin
    /// </summary>
    /// <returns>Error Message Text missing source bin</returns>

    procedure GetMissingSourceBinErr(): Text
    var
        MissingSourceBinErr: Label 'Please scan source bin first.';
    begin
        exit(MissingSourceBinErr);
    end;

    /// <summary>
    /// Returns Error Message Text missing quantity
    /// </summary>
    /// <returns>Error Message Text missing quantity</returns>
    procedure GetMissingQuantityErr(): Text
    var
        MissingQtyErr: Label 'Please insert Quantity.';
    begin
        exit(MissingQtyErr);
    end;

    /// <summary>
    /// Get PutBoxLabel Register Container
    /// </summary>
    /// <returns>Text: "Record Container No."</returns>
    procedure GetPutBoxLabelRegisterContainer(): Text
    var
        RecordContainerLbl: Label 'Record Container No.';
    begin
        exit(RecordContainerLbl);
    end;

    /// <summary>
    /// Get Scan Picking Carriage Label
    /// </summary>
    /// <returns>Label "Scan Picking Carriage</returns>
    procedure GetScanPickingCarriageLabel(): Text
    var
        ScanRecordPickingCarriageLbl: Label 'Scan Picking Carriage';
    begin
        exit(ScanRecordPickingCarriageLbl);
    end;

    /// <summary>
    /// Get Message No Picking Carriage Selected
    /// </summary>
    /// <returns>Label "No Picking Carriage selected"</returns>
    procedure GetNoPickingCarriageSelectedMessage(): Text
    var
        NoPickingCarrSelectedMsg: Label 'No Picking Carriage selected';
    begin
        exit(NoPickingCarrSelectedMsg);
    end;

    #endregion

    #region Lookup

    /// <summary>
    /// Checks if a valid warehouse employee is selected or scanned
    /// </summary>
    /// <param name="WarehouseEmployee"></param>
    /// <param name="InputBarcode"></param>
    /// <returns>true, if selected warehouse employee is valid, false if selected warehouse employee is not valid</returns>

    [Obsolete('#49724 Pending removal - Use LookupWarehouseEmployee instead; spelling mistake in the procedure name (will be removed in 30.4)', '28.4')]
    procedure LookupWarehouseEmpoyee(var WarehouseEmployee: Record "Warehouse Employee"; InputBarcode: Text): Boolean
    begin
        if InputBarcode <> '' then begin
            if not WarehouseEmployee.Get(UserId(), CopyStr(InputBarcode, 1, 10)) then
                exit(false);

        end else begin
            Clear(WarehouseEmployee);
            WarehouseEmployee.SetRange("User ID", UserId());
            if not (Page.RunModal(0, WarehouseEmployee) = Action::LookupOK) then
                exit(false);
        end;
        exit(true);
    end;

    procedure LookupWarehouseEmployee(var WarehouseEmployee: Record "Warehouse Employee"; InputBarcode: Text): Boolean
    begin
        if InputBarcode <> '' then begin
            if not WarehouseEmployee.Get(UserId(), CopyStr(InputBarcode, 1, 10)) then
                exit(false);

        end else begin
            Clear(WarehouseEmployee);
            WarehouseEmployee.SetRange("User ID", UserId());
            if not (Page.RunModal(0, WarehouseEmployee) = Action::LookupOK) then
                exit(false);
        end;
        exit(true);
    end;

    /// <summary>
    /// Checks, if selected or scanned warehouse activity number is valid
    /// </summary>
    /// <param name="WarehouseActivityHeader"></param>
    /// <param name="BETFNMDEProcess"></param>
    /// <param name="InputBarcode"></param>
    /// <param name="BETFNPickingType"></param>
    /// <returns>true if scanned warehouse activity number is valid, false if its not valid</returns>
    procedure LookUpActivityHeader(var WarehouseActivityHeader: Record "Warehouse Activity Header"; BETFNMDEProcess: Record "BET FN MDE Process"; InputBarcode: Text; BETFNPickingType: Enum "BET FN Picking Type"): Boolean
    var
        BETFNBEWarehouseSetup: Record "BET FN BE Warehouse Setup";
        TempWarehouseActivityHeader: Record "Warehouse Activity Header" temporary;
        WarehouseActivityLine: Record "Warehouse Activity Line";
        WarehouseShipmentHeader: Record "Warehouse Shipment Header";
        EnoughDocs: Boolean;
        DiffPickDocuments: Integer;
        DocsCounter: Integer;
        NoOfDocumentsAllowed: Integer;
        IsHandled: Boolean;
        CurrentLocMsg: Label 'Current location is %1. Whse. Shipment %2 assigned to location %3.', Comment = '%1: location, %2: whse. shipment, %3: location';
    begin
        BETFNBEWarehouseSetup.Get();
        NoOfDocumentsAllowed := 0;
        case BETFNPickingType of
            BETFNPickingType::"Single Order":
                NoOfDocumentsAllowed := BETFNBEWarehouseSetup."No.of.Whse. Activity(Single)";
            BETFNPickingType::"Multi Order":
                NoOfDocumentsAllowed := BETFNBEWarehouseSetup."No.of.Whse. Activity(Multi)";
            BETFNPickingType::"One Item Order":
                NoOfDocumentsAllowed := BETFNBEWarehouseSetup."No.of.Whse. Activity(One Item)";
        end;

        if InputBarcode <> '' then begin
            if not WarehouseActivityHeader.Get(WarehouseActivityHeader.Type::Pick, CopyStr(InputBarcode, 1, 10)) then begin
                if not WarehouseShipmentHeader.Get(CopyStr(InputBarcode, 1, MaxStrLen(WarehouseShipmentHeader."No."))) then
                    exit(false);

                if BETFNMDEProcess."Location Code" <> '' then
                    if WarehouseShipmentHeader."Location Code" <> BETFNMDEProcess."Location Code" then begin
                        Message(CurrentLocMsg, WarehouseShipmentHeader."No.", WarehouseShipmentHeader."Location Code", BETFNMDEProcess."Location Code");
                        exit(false);
                    end;

                Clear(WarehouseActivityLine);
                WarehouseActivityLine.SetCurrentKey("Whse. Document No.", "Whse. Document Type", "Activity Type", "Whse. Document Line No.", "Action Type", "Unit of Measure Code", "Original Breakbulk", "Breakbulk No.", "Lot No.", "Serial No.", "Assemble to Order");
                WarehouseActivityLine.SetRange("Whse. Document Type", WarehouseActivityLine."Whse. Document Type"::Shipment);
                WarehouseActivityLine.SetRange("Whse. Document No.", InputBarcode);
                WarehouseActivityLine.SetRange("Activity Type", WarehouseActivityLine."Activity Type"::Pick);
                if WarehouseActivityLine.IsEmpty() then
                    exit(false);

                WarehouseActivityLine.FindSet();
                //prüfen, ob für einen WA vielleicht mehrer KommBelege existieren, dann auswählen!
                DiffPickDocuments := 0;
                repeat
                    if not TempWarehouseActivityHeader.Get(WarehouseActivityLine."Activity Type", WarehouseActivityLine."No.") then begin
                        TempWarehouseActivityHeader.Init();
                        TempWarehouseActivityHeader.Type := WarehouseActivityLine."Activity Type";
                        TempWarehouseActivityHeader."No." := WarehouseActivityLine."No.";
                        TempWarehouseActivityHeader.Insert();
                        WarehouseActivityHeader.Get(WarehouseActivityLine."Activity Type", WarehouseActivityLine."No.");
                        WarehouseActivityHeader.Mark(true);
                        DiffPickDocuments += 1;
                    end;
                until WarehouseActivityLine.Next() = 0;
                //Auswählen?
                if DiffPickDocuments > 1 then begin
                    WarehouseActivityHeader.MarkedOnly();
                    WarehouseActivityHeader.SetCurrentKey("Location Code", "Shipment Date");
                    WarehouseActivityHeader.SetFilter("Assigned User ID", '%1|%2', '', UserId());
                    WarehouseActivityHeader.SetRange(Type, WarehouseActivityHeader.Type::Pick);
                    case BETFNPickingType of
                        BETFNPickingType::"Multi Order":
                            WarehouseActivityHeader.SetRange("BET FN Picking Type", WarehouseActivityHeader."BET FN Picking Type"::"Multi Order");
                        BETFNPickingType::"Single Order":
                            WarehouseActivityHeader.SetRange("BET FN Picking Type", WarehouseActivityHeader."BET FN Picking Type"::"Single Order");
                        BETFNPickingType::"One Item Order":
                            WarehouseActivityHeader.SetRange("BET FN Picking Type", WarehouseActivityHeader."BET FN Picking Type"::"One Item Order");
                    end;
                    if not (Page.RunModal(Page::"BET FN MDE Warehouse Activ Lt", WarehouseActivityHeader) = Action::LookupOK) then begin
                        Clear(WarehouseActivityHeader);
                        exit(false);
                    end;
                end else begin
                    Clear(WarehouseActivityHeader);
                    WarehouseActivityHeader.Get(WarehouseActivityLine."Activity Type", WarehouseActivityLine."No.");
                end;
            end;
        end else begin
            if BETFNMDEProcess."Location Code" <> '' then
                WarehouseActivityHeader.SetRange("Location Code", BETFNMDEProcess."Location Code");

            WarehouseActivityHeader.SetCurrentKey("Location Code", "Shipment Date");
            WarehouseActivityHeader.SetRange(Type, WarehouseActivityHeader.Type::Pick);
            case BETFNPickingType of
                BETFNPickingType::"Multi Order":
                    WarehouseActivityHeader.SetRange("BET FN Picking Type", WarehouseActivityHeader."BET FN Picking Type"::"Multi Order");
                BETFNPickingType::"Single Order":
                    WarehouseActivityHeader.SetRange("BET FN Picking Type", WarehouseActivityHeader."BET FN Picking Type"::"Single Order");
                BETFNPickingType::"One Item Order":
                    WarehouseActivityHeader.SetRange("BET FN Picking Type", WarehouseActivityHeader."BET FN Picking Type"::"One Item Order");
            end;
            //Temp. Whs Activ Sammeln, bei maximaler Anzahl aufhören
            TempWarehouseActivityHeader.Reset();
            TempWarehouseActivityHeader.DeleteAll();
            Clear(DocsCounter);
            Clear(EnoughDocs);
            TempWarehouseActivityHeader.SetCurrentKey("BET FN MDE Sorting Sequence");
            //1. mir zugwiesen
            WarehouseActivityHeader.SetRange("Assigned User ID", UserId());
            OnLookUpActivityHeaderBeforeCollectWhseActivHdr(WarehouseActivityHeader, BETFNPickingType);
            CollectWhseActivityHeaders(TempWarehouseActivityHeader, WarehouseActivityHeader, DocsCounter, EnoughDocs, NoOfDocumentsAllowed);
            //2. Leer
            WarehouseActivityHeader.SetRange("Assigned User ID", '');

            CollectWhseActivityHeaders(TempWarehouseActivityHeader, WarehouseActivityHeader, DocsCounter, EnoughDocs, NoOfDocumentsAllowed);

            if not (Page.RunModal(Page::"BET FN MDE Warehouse Activ Lt", TempWarehouseActivityHeader) = Action::LookupOK) then begin
                Clear(WarehouseActivityHeader);
                exit(false);
            end;
            WarehouseActivityHeader.Get(TempWarehouseActivityHeader.Type, TempWarehouseActivityHeader."No.");
        end;

        IsHandled := false;
        OnLookUpActivityHeaderBeforeValidateAssUser(WarehouseActivityHeader, BETFNMDEProcess, IsHandled);
        if not IsHandled then
            if WarehouseActivityHeader."Assigned User ID" <> UserId() then begin
                WarehouseActivityHeader.Validate("Assigned User ID", CopyStr(UserId(), 1, 50));
                WarehouseActivityHeader.Modify();
            end;

        exit(true);
    end;

    /// <summary>
    /// 
    /// </summary>
    /// <param name="BETFNPickingType"></param>
    /// <param name="Location"></param>
    /// <param name="UserId"></param>
    /// <param name="TempWarehouseActivityHeader"></param>
    /// <returns></returns>
    procedure DrillDownActivityHeader(BETFNPickingType: Enum "BET FN Picking Type"; Location: Code[10]; UserId: Text; var TempWarehouseActivityHeader: Record "Warehouse Activity Header" temporary): Boolean
    var
        BETFNBEWarehouseSetup: Record "BET FN BE Warehouse Setup";
        WarehouseActivityHeader: Record "Warehouse Activity Header";
        EnoughDocs: Boolean;
        DocsCounter: Integer;
        NoOfDocumentsAllowed: Integer;
    begin
        BETFNBEWarehouseSetup.Get();
        NoOfDocumentsAllowed := 0;
        case BETFNPickingType of
            BETFNPickingType::"Single Order":
                NoOfDocumentsAllowed := BETFNBEWarehouseSetup."No.of.Whse. Activity(Single)";
            BETFNPickingType::"Multi Order":
                NoOfDocumentsAllowed := BETFNBEWarehouseSetup."No.of.Whse. Activity(Multi)";
            BETFNPickingType::"One Item Order":
                NoOfDocumentsAllowed := BETFNBEWarehouseSetup."No.of.Whse. Activity(One Item)";
        end;

        WarehouseActivityHeader.Reset();
        WarehouseActivityHeader.SetCurrentKey("Location Code", "Shipment Date");
        if Location <> '' then
            WarehouseActivityHeader.SetRange("Location Code", Location);

        WarehouseActivityHeader.SetRange(Type, WarehouseActivityHeader.Type::Pick);
        case BETFNPickingType of
            BETFNPickingType::"Multi Order":
                WarehouseActivityHeader.SetRange("BET FN Picking Type", WarehouseActivityHeader."BET FN Picking Type"::"Multi Order");
            BETFNPickingType::"Single Order":
                WarehouseActivityHeader.SetRange("BET FN Picking Type", WarehouseActivityHeader."BET FN Picking Type"::"Single Order");
            BETFNPickingType::"One Item Order":
                WarehouseActivityHeader.SetRange("BET FN Picking Type", WarehouseActivityHeader."BET FN Picking Type"::"One Item Order");
        end;
        //Temp. Whs Activ Sammeln, bei maximaler Anzahl aufhören
        TempWarehouseActivityHeader.Reset();
        TempWarehouseActivityHeader.DeleteAll();
        Clear(DocsCounter);
        Clear(EnoughDocs);

        WarehouseActivityHeader.SetRange("Assigned User ID", UserId);
        OnDrillDownActivityHeaderBeforeCollectWhseActHdr(WarehouseActivityHeader, DocsCounter, EnoughDocs, NoOfDocumentsAllowed, BETFNPickingType);
        CollectWhseActivityHeaders(TempWarehouseActivityHeader, WarehouseActivityHeader, DocsCounter, EnoughDocs, NoOfDocumentsAllowed);

        exit(true);
    end;

    /// <summary>
    /// 
    /// </summary>
    /// <param name="WarehouseReceiptHeader"></param>
    /// <param name="InputBarcode"></param>
    /// <param name="LocationCode_P"></param>
    /// <returns></returns>
    procedure LookUpWhseReceiptHeader(var WarehouseReceiptHeader: Record "Warehouse Receipt Header"; InputBarcode: Text; LocationCode_P: Code[10]): Boolean
    begin
        if InputBarcode <> '' then begin
            if not WarehouseReceiptHeader.Get(CopyStr(InputBarcode, 1, MaxStrLen(WarehouseReceiptHeader."No."))) then
                exit(false);

        end else begin
            Clear(WarehouseReceiptHeader);
            if LocationCode_P <> '' then
                WarehouseReceiptHeader.SetRange("Location Code", LocationCode_P);
            //  Clear(BETFNMDEWarehouseReceipts);
            //  BETFNMDEWarehouseReceipts.SetTableView(WarehouseReceiptHeader_PT);
            //  BETFNMDEWarehouseReceipts.Editable(false);
            //  if BETFNMDEWarehouseReceipts.RunModal() = Action::LookupOK then begin
            if not (Page.RunModal(Page::"BET FN MDE Warehouse Receipts", WarehouseReceiptHeader) = Action::LookupOK) then begin
                Clear(WarehouseReceiptHeader);
                exit(false);
            end;
        end;
        exit(true);
    end;

    /// <summary>
    /// 
    /// </summary>
    /// <param name="TempWarehouseActivityHeader"></param>
    /// <param name="WarehouseActivityHeader"></param>
    /// <param name="DocsCounter"></param>
    /// <param name="EnoughDocs"></param>
    /// <param name="NoOfDocumentsAllowed"></param>
    procedure CollectWhseActivityHeaders(var TempWarehouseActivityHeader: Record "Warehouse Activity Header" temporary; var WarehouseActivityHeader: Record "Warehouse Activity Header"; var DocsCounter: Integer; var EnoughDocs: Boolean; NoOfDocumentsAllowed: Integer)
    begin
        //Temp. Whs Activ Sammeln, bei maximaler Anzahl aufhören
        if EnoughDocs then
            exit;

        if WarehouseActivityHeader.FindSet() then
            repeat
                DocsCounter += 1;
                TempWarehouseActivityHeader.Init();
                TempWarehouseActivityHeader.TransferFields(WarehouseActivityHeader);
                TempWarehouseActivityHeader."BET FN MDE Sorting Sequence" := DocsCounter;
                TempWarehouseActivityHeader.Insert();

                EnoughDocs := DocsCounter = NoOfDocumentsAllowed;
            until (WarehouseActivityHeader.Next() = 0) or EnoughDocs;
    end;

    /// <summary>
    /// 
    /// </summary>
    /// <param name="LocationCode"></param>
    /// <param name="Bin"></param>
    /// <param name="InputBarcode"></param>
    /// <returns></returns>
#pragma warning disable AA0150
    procedure LookUpBin(var LocationCode: Code[10]; var Bin: Record Bin; InputBarcode: Text): Boolean
#pragma warning restore AA0150
    begin
        if InputBarcode <> '' then begin
            if LocationCode <> '' then begin
                if not Bin.Get(LocationCode, CopyStr(InputBarcode, 1, MaxStrLen(Bin.Code))) then
                    exit(false);
            end else begin
                Bin.Reset();
                Bin.SetRange(Code, InputBarcode);
                if not Bin.FindFirst() then
                    exit(false);
            end;
        end else begin
            if LocationCode <> '' then
                Bin.SetRange("Location Code", LocationCode);

            if not (Page.RunModal(0, Bin) = Action::LookupOK) then
                exit(false);

        end;
        exit(true);
    end;

    /// <summary>
    /// 
    /// </summary>
    /// <param name="BETFNPackageHeader"></param>
    /// <param name="InputBarcode"></param>
    /// <returns></returns>
    procedure LookUpPackage(var BETFNPackageHeader: Record "BET FN Package Header"; InputBarcode: Text): Boolean
    begin
        if InputBarcode <> '' then begin
            if not BETFNPackageHeader.Get(CopyStr(InputBarcode, 1, MaxStrLen(BETFNPackageHeader."No."))) then
                exit(false);
        end else
            if not (Page.RunModal(0, BETFNPackageHeader) = Action::LookupOK) then
                exit(false);

        exit(true);
    end;

    #endregion

    #region Helper

    /// <summary>
    /// 
    /// </summary>
    /// <param name="LocationCode"></param>
    procedure TestLocationPostingAllowed(LocationCode: Code[10])
    var
        Location: Record Location;
    begin
        if LocationCode = '' then
            exit;
        if not Location.Get(LocationCode) then
            exit;

        Location.TestField("Bin Mandatory", true);
        // if not Location_LT."Allow MDE Posting" then
        //  Error(StrSubstNo(Text001_L,Location_LT.Code));
    end;

    /// <summary>
    /// Shows a numpad to input a number on a touch screen
    /// </summary>
    /// <param name="Value"></param>
    /// <returns>the entered number</returns>
    procedure LookupNumpad(Value: Decimal): Decimal
    var
        BETFNMDENumpad: Page "BET FN MDE Numpad";
    begin
        Clear(BETFNMDENumpad);
        if Value <> 0 then
            BETFNMDENumpad.SetInitValue(Value);
        BETFNMDENumpad.LookupMode(true);
        if BETFNMDENumpad.RunModal() = Action::LookupOK then
            exit(BETFNMDENumpad.GetValue())
        else
            exit(Value);
    end;

    /// <summary>
    /// 
    /// </summary>
    /// <param name="Message"></param>
    /// <returns></returns>
    procedure ShowErrorText(Message: Text) ReturnValue: Boolean
    var
        BETFNBEWarehouseSetup: Record "BET FN BE Warehouse Setup";
        ConfirmManagement: Codeunit "Confirm Management";
        IsHandled: Boolean;
    //     MessageState: Option ,success,info,warning,danger,primary,default;
    begin
        OnBeforeShowErrorText(Message, ReturnValue, IsHandled);
        if IsHandled then
            exit(ReturnValue);

        // ggf. muss / kann hier eine eigene Maske anstatt der Fkt. Error ergänzt werden...
        //GetBEWarehouseSetup(false);
        //if BEWarehouseSetup_GT."Show Message or Error in Page" then
        //  exit(ShowMessageOrErrorInPage(Message_P,MessageState_L::warning))
        //else
        BETFNBEWarehouseSetup.Get();
        if BETFNBEWarehouseSetup."MDE Error as Confirm" then begin
            while not ConfirmManagement.GetResponse(Message, false) do;
            exit(true);
        end else
            Message(Message);   // HIER EXTRA FÜR PHONE CLIENT DIE MESSAGE VERWENDET, DA DIE VERARBEITUNG DENNOCH AN DIESER STELLE ANHÄLT!!!
        exit(true);
    end;

    /// <summary>
    /// 
    /// </summary>
    /// <returns></returns>
    [TryFunction]

    procedure ShowSessionInformation()
    var
        BETFNMDESessionInformation: Page "BET FN MDE Session Information";
    begin
        Clear(BETFNMDESessionInformation);
        BETFNMDESessionInformation.LookupMode(true);
        BETFNMDESessionInformation.RunModal();
    end;

    /// <summary>
    /// 
    /// </summary>
    /// <param name="ItemNo2">Code[20].</param>
    /// <param name="VariantCode">Code[10].</param>
    /// <returns></returns>
    [TryFunction]

    procedure SKUInformationShowBinsFromItemVariant(ItemNo2: Code[20]; VariantCode: Code[10])
    var
        BETFNMDEBinContents: Page "BET FN MDE Bin Contents";
    begin
        //GeneralMDE_LC.GetBarcode(Input_P,Barcode_L,ItemNo_L,ItemVariant_L,Colour_L,SizeRun_L,Size_L,SerialNo_L);
        Clear(BETFNMDEBinContents);
        BETFNMDEBinContents.SetFilterItemVariant(ItemNo2, VariantCode);
        BETFNMDEBinContents.RunModal();
    end;

    /// <summary>
    /// Show SKUs assigned to a bin
    /// </summary>
    /// <param name="Location"></param>
    /// <param name="Bin"></param>
    /// <returns></returns>
    [TryFunction]

    procedure BinInformationShowSkusFromBin(Location: Code[10]; Bin: Code[20])
    var
        BETFNMDEBinContentInfo: Page "BET FN MDE Bin Content Info";
    begin
        Clear(BETFNMDEBinContentInfo);
        BETFNMDEBinContentInfo.SetFilterLocation(Location);
        BETFNMDEBinContentInfo.SetFilterBin(Bin);
        BETFNMDEBinContentInfo.RunModal();
    end;

    /// <summary>
    /// Calculates Availability of a given bin content
    /// </summary>
    /// <param name="BinContent"></param>
    /// <returns>the available quantity of a bin content</returns>
    procedure GetAvailabilityBinContent(BinContent: Record "Bin Content"): Decimal
    var
        Location: Record Location;
    begin
        BinContent.CalcFields(Quantity);
        BinContent.CalcFields("Pick Qty.");
        if Location.Get(BinContent."Location Code") then
            if not Location."Use Put-away Worksheet" then
                BinContent."Pick Qty." := 0; // For locations without put-away worksheets, Pick Qty. must be treated as unavailable and cleared after CalcFields.
        exit(BinContent.Quantity - BinContent."Pick Qty.");
    end;

    /// <summary>
    /// Calculate availability of a specific variant on a specific bin
    /// </summary>
    /// <param name="LocationCode"></param>
    /// <param name="ItemNo"></param>
    /// <param name="VariantCode"></param>
    /// <param name="BinCode"></param>
    /// <returns>available variant quantity on a bin</returns>
    procedure GetVariantAvailabilityOnBin(LocationCode: Code[10]; ItemNo: Code[20]; VariantCode: Code[10]; BinCode: Code[20]): Decimal
    var
        BinContent: Record "Bin Content";
    begin
        BinContent.Reset();
        BinContent.SetRange("Location Code", LocationCode);
        BinContent.SetRange("Bin Code", BinCode);
        BinContent.SetRange("Item No.", ItemNo);
        BinContent.SetRange("Variant Code", VariantCode);
        if BinContent.FindLast() then
            exit(GetAvailabilityBinContent(BinContent))
        else
            exit(0);
    end;

    /// <summary>
    /// Get bins, where a item variant is available
    /// </summary>
    /// <param name="ItemNo"></param>
    /// <param name="VariantCode"></param>
    /// <param name="LocationCode"></param>
    /// <param name="TempBinContent"></param>
    procedure GetBinsWithAvailForVariant(ItemNo: Code[20]; VariantCode: Code[10]; LocationCode: Code[10]; var TempBinContent: Record "Bin Content" temporary)
    var
        BETFNZoneGroup: Record "BET FN Zone Group";
        BinContent: Record "Bin Content";
        Location: Record Location;
        ZoneFilter: Text;
    begin
        //alle Stellplätze mit Bestand für Variante und Lagerort in temp. Tabelle
        Clear(TempBinContent);
        TempBinContent.DeleteAll();

        Location.Get(LocationCode);

        if not Location."Bin Mandatory" then
            exit;

        Location.TestField("BET FN Allocation Zone Group");
        ZoneFilter := BETFNZoneGroup.GetZoneFilter(Location."BET FN Allocation Zone Group", '');

        BinContent.Reset();
        BinContent.SetCurrentKey("Location Code", "Item No.", "Variant Code", "Warehouse Class Code", Fixed, "Bin Ranking");
        BinContent.SetRange("Location Code", Location.Code);
        BinContent.SetFilter("Zone Code", ZoneFilter);
        BinContent.SetRange("Item No.", ItemNo);
        BinContent.SetRange("Variant Code", VariantCode);
        BinContent.SetFilter("Block Movement", '<>%1&<>%2', BinContent."Block Movement"::All, BinContent."Block Movement"::Outbound);
        BinContent.SetFilter("Bin Code", '<>%1', Location."Shipment Bin Code");
        if BinContent.FindSet(false) then
            repeat
                TempBinContent.Init();
                TempBinContent.TransferFields(BinContent);
                TempBinContent."Min. Qty." := GetAvailabilityBinContent(BinContent);
                if TempBinContent."Min. Qty." > 0 then
                    TempBinContent.Insert();
            until BinContent.Next() = 0;
    end;

    /// <summary>
    /// 
    /// </summary>
    /// <returns></returns>
    procedure GetUserLocation(): Code[10]
    var
        Location: Record Location;
        UserSetup: Record "User Setup";
        WarehouseEmployee: Record "Warehouse Employee";
        IsHandled: Boolean;
    begin
        OnBeforeGetUserLocation(UserId(), Location, IsHandled);
        if IsHandled then
            exit(Location.Code);

        UserSetup.Get(UserId());
        WarehouseEmployee.SetRange("User ID", UserSetup."User ID");
        WarehouseEmployee.SetRange(Default, true);
        if not WarehouseEmployee.FindFirst() then
            exit('');
        Location.Get(WarehouseEmployee."Location Code");
        Clear(IsHandled);
        OnBeforeMandatoryTestField(Location, UserSetup, IsHandled);
        if not IsHandled then
            Location.TestField("Bin Mandatory", true);
        exit(WarehouseEmployee."Location Code");
    end;

    /// <summary>
    /// Tries to retrieve the default warehouse location for the current user without raising errors.
    /// </summary>
    /// <param name="LocationCode">Receives the location code when the function returns true.</param>
    /// <returns>true if the default location was found and is valid, false otherwise.</returns>
    [TryFunction]
    procedure TryGetUserLocation(var LocationCode: Code[10])
    begin
        LocationCode := '';
        LocationCode := GetUserLocation();
    end;

    /// <summary>
    /// Sets the default location on an MDE process when one is available for the current user.
    /// </summary>
    /// <param name="TempBETFNMDEProcess">The temporary MDE process to update.</param>
    internal procedure SetMDEProcessLocation(var TempBETFNMDEProcess: Record "BET FN MDE Process" temporary)
    var
        LocationCode: Code[10];
    begin
        Clear(TempBETFNMDEProcess."Location Code");
        if TryGetUserLocation(LocationCode) and (LocationCode <> '') then
            TempBETFNMDEProcess."Location Code" := LocationCode;
    end;

    #endregion

    #region Picture

    // #todo muss für AL überarbeitet werden
    // procedure ConvertFashionDocImageToBase64BigText(FashionDocument_PT: Record "Fashion Document"; var BigText_P: BigText; var Width_P: Integer; var Height_P: Integer): Boolean
    // var
    //     FashionDocumentSourceTables_LT: Record "Fashion Document Source Tables";        
    //     TempBlob_LTT: Record TempBlob temporary;
    //     FileManagement_LC: Codeunit "File Management";
    //     DotNet_Image_LC: Codeunit DotNet_Image_FN;
    //     DotNet_Image2_LC: Codeunit DotNet_Image_FN;
    //     DotNet_ImageFormat_LC: Codeunit DotNet_ImageFormat_FN;
    //     DotNet_Graphics_FN_LC: Codeunit DotNet_Graphics_FN;
    //     DotNet_InterpolationMode_LC: Codeunit DotNet_InterpolationMode_FN;
    //     InStream_L: InStream;
    //     OutStream_L: OutStream;
    //     DiskFileName_L: Text;
    //     Width_L: Integer;
    //     Height_L: Integer;
    //     PercentWidth_L: Decimal;
    //     PercentHeight_L: Decimal;
    //     Percent_L: Decimal;
    // begin
    //     FashionDocumentSourceTables_LT.Get(FashionDocument_PT."Source Table");
    //     if (not (UpperCase(FashionDocument_PT."File Extension") in ['BMP', 'JPG', 'PNG', 'TIFF', 'ICON'])) then begin
    //         Clear(BigText_P);
    //         exit(false);
    //     end;

    //     case FashionDocument_PT."Storage Type" of
    //         FashionDocument_PT."Storage Type"::Embedded:
    //             begin
    //                 Clear(TempBlob_LTT);
    //                 TempBlob_LTT.Init();
    //                 FashionDocument_PT.CalcFields(Attachment);
    //                 TempBlob_LTT.Blob := FashionDocument_PT.Attachment;
    //             end;
    //         FashionDocument_PT."Storage Type"::"Disk File":
    //             begin
    //                 Clear(TempBlob_LTT);
    //                 TempBlob_LTT.Init();
    //                 if Format(FashionDocument_PT."Storage Pointer"[StrLen(FashionDocument_PT."Storage Pointer")]) = '\' then
    //                     DiskFileName_L := FashionDocument_PT."Storage Pointer" + FashionDocument_PT."File Name"
    //                 else
    //                     DiskFileName_L := FashionDocument_PT."Storage Pointer" + '\' + FashionDocument_PT."File Name";
    //                 if FILE.Exists(DiskFileName_L) then
    //                     FileManagement_LC.BLOBImportFromServerFile(TempBlob_LTT, DiskFileName_L)
    //                 else begin
    //                     Clear(BigText_P);
    //                     exit(false);
    //                 end;
    //             end;
    //         else begin
    //                 Clear(BigText_P);
    //                 exit(false);
    //             end;
    //     end;

    //     Clear(BigText_P);
    //     if TempBlob_LTT.Blob.HasValue then begin
    //         TempBlob_LTT.Blob.CreateInStream(InStream_L);
    //         DotNet_Image_LC.FromStream(InStream_L);
    //         DotNet_Image_LC.GetWidth(Width_L);
    //         DotNet_Image_LC.GetHeight(Height_L);
    //         DotNet_Image_LC.RawFormat(DotNet_ImageFormat_LC);

    //         if (Width_P <> 0) or (Height_P <> 0) then begin
    //             PercentWidth_L := Width_P / Width_L;
    //             PercentHeight_L := Height_P / Height_L;

    //             if PercentHeight_L < PercentWidth_L then
    //                 Percent_L := PercentHeight_L
    //             else
    //                 Percent_L := PercentWidth_L;

    //             Width_P := Round(Width_L * Percent_L, 1, '<');
    //             Height_P := Round(Height_L * Percent_L, 1, '<');

    //             DotNet_Image2_LC.FromBitmap(Width_P, Height_P);
    //             DotNet_Graphics_FN_LC.FromImage(DotNet_Image2_LC);
    //             DotNet_InterpolationMode_LC.SetInterpolationMode(DotNet_InterpolationMode_LC.HighQualityBicubic);
    //             DotNet_Graphics_FN_LC.SetInterpolationMode(DotNet_InterpolationMode_LC);
    //             DotNet_Graphics_FN_LC.DrawImage(DotNet_Image_LC, Width_P, Height_P);
    //             DotNet_Graphics_FN_LC.Dispose();

    //             TempBlob_LTT.Blob.CreateOutStream(OutStream_L);
    //             DotNet_Image2_LC.Save(OutStream_L, DotNet_ImageFormat_LC);
    //             BigText_P.AddText(TempBlob_LTT.ToBase64String());
    //             DotNet_Image_LC.Dispose;
    //             DotNet_Image2_LC.Dispose;

    //         end else begin
    //             BigText_P.AddText(TempBlob_LTT.ToBase64String());
    //             Width_P := Width_L;
    //             Height_P := Height_L;
    //         end;

    //         //  BeFashionEncoder_LDNET := BeFashionEncoder_LDNET.Encoder(); //Cons.
    //         //  MemoryStream_LDNET := MemoryStream_LDNET.MemoryStream(); //Cons.
    //         //
    //         //  TempBlob_LTT.Blob.CreateInStream(InStream_L);
    //         //  Stream_LDNET := InStream_L;
    //         //  Stream_LDNET.CopyTo(MemoryStream_LDNET);
    //         //  Stream2_LDNET := BeFashionEncoder_LDNET.ConvertImageToBase64(MemoryStream_LDNET,Width_L,Height_L);
    //         //  Width_P := Width_L;
    //         //  Height_P := Height_L;
    //         //
    //         //  BigText_P.Read(Stream2_LDNET);

    //         case UpperCase(FashionDocument_PT."File Extension") of
    //             'BMP':
    //                 BigText_P.AddText('data:image/bmp;base64,', 1);
    //             'JPG':
    //                 BigText_P.AddText('data:image/jpeg;base64,', 1);
    //             'PNG':
    //                 BigText_P.AddText('data:image/png;base64,', 1);
    //             'TIFF':
    //                 BigText_P.AddText('data:image/tiff;base64,', 1);
    //             'ICON':
    //                 BigText_P.AddText('data:image/icon;base64,', 1);
    //         end;

    //         exit(true);
    //     end;
    //     exit(false);
    // end;

    #endregion

    #region Checkl Scan

    /// <summary>
    /// Check MDE Buffer Table for cancel scan
    /// </summary>
    /// <param name="BETFNMDEProcess"></param>
    procedure CheckMDEProcessForCancel(var BETFNMDEProcess: Record "BET FN MDE Process" temporary)
    var
        CancelNotImplementedErr: Label 'Cancel is not implemented for this process.';
        CantCancelErr: Label 'Only the last scan can be canceled';
        InternalErr: Label 'internal error, "Is Cancel" Flag not set';
        QtyToCancelToHighErr: Label 'Quantity to cancel is more than original Quantity.';
    begin
        //Kennzeichen muss gesetzt sein
        if not BETFNMDEProcess."Is Cancel" then
            Error(InternalErr);

        //Menge für Storno darf nicht höher sein als original Menge
        if BETFNMDEProcess."Last Quantity Scanned" < BETFNMDEProcess.Quantity then
            Error(QtyToCancelToHighErr);

        //es darf nur die zuletzt gescannte EAN storniert werden
        if BETFNMDEProcess."Last Barcode Scanned" <> BETFNMDEProcess.Barcode then
            Error(CantCancelErr);

        if not (BETFNMDEProcess."Process Type" in [BETFNMDEProcess."Process Type"::"Free Put-away",
                                                    BETFNMDEProcess."Process Type"::"Free Take",
                                                    BETFNMDEProcess."Process Type"::"Put-away from Receipt",
                                                    BETFNMDEProcess."Process Type"::Picking,
                                                    BETFNMDEProcess."Process Type"::Removal])
        then
            Error(CancelNotImplementedErr);

        BETFNMDEProcess.TestField("Bin Code", BETFNMDEProcess."Last Bin Scanned")
    end;

    /// <summary>
    /// Check MDE Buffer Table for processing scan
    /// </summary>
    /// <param name="TempBETFNMDEProcess"></param>
    procedure CheckMDEProcessContainer(var TempBETFNMDEProcess: Record "BET FN MDE Process" temporary)
    var
        Bin: Record Bin;
        Item: Record Item;
        ItemVariant: Record "Item Variant";
        Location: Record Location;
        FreePutAwayContextErr: Label 'Free put-away in location %1 from bin %2 to bin %3 is incomplete for item %4. Select both bins, enter a positive quantity and scan the existing identity again.', Comment = '%1 = location, %2 = source bin, %3 = target bin, %4 = item';
        FreePutAwayVariantErr: Label 'Free put-away of item %1 in location %2 from bin %3 requires a valid Fashion variant. Check the existing identity and its variant.', Comment = '%1 = item, %2 = location, %3 = source bin';
        FreePutAwaySerialQtyErr: Label 'Free put-away of item %1, serial %2 in location %3 from bin %4 requires quantity 1. Correct the quantity before scanning the target bin.', Comment = '%1 = item, %2 = serial, %3 = location, %4 = source bin';
        FreeTakeContextErr: Label 'Free take in location %1 from bin %2 to bin %3 is incomplete for item %4. Select both bins, enter a positive quantity and scan the existing identity again.', Comment = '%1 = location, %2 = source bin, %3 = target bin, %4 = item';
        FreeTakeVariantErr: Label 'Free take of item %1 in location %2 from bin %3 requires a valid Fashion variant. Check the existing identity and its variant.', Comment = '%1 = item, %2 = location, %3 = source bin';
        FreeTakeSerialQtyErr: Label 'Free take of item %1, serial %2 in location %3 from bin %4 requires quantity 1. Scan the serial identity again.', Comment = '%1 = item, %2 = serial, %3 = location, %4 = source bin';
        PutAwayContextErr: Label 'Put-away %1 in location %2 is incomplete for item %3, target bin %4. Scan the item and target bin and enter a positive quantity.', Comment = '%1 = document, %2 = location, %3 = item, %4 = bin';
        PutAwayVariantErr: Label 'Put-away %1 in location %2 requires a valid variant for item %3. Check its Fashion variant and scan the existing identity again.', Comment = '%1 = document, %2 = location, %3 = item';
        PutAwaySerialQtyErr: Label 'Put-away %1 in location %2 requires quantity 1 for item %3, serial %4. Correct the quantity before scanning the target bin.', Comment = '%1 = document, %2 = location, %3 = item, %4 = serial';
        PickingContextErr: Label 'Picking %1 in location %2 is incomplete for item %3, bin %4. Select a package and bin, scan the existing identity and enter a positive quantity.', Comment = '%1 = pick, %2 = location, %3 = item, %4 = bin';
        PickingVariantErr: Label 'Picking %1 requires a valid variant for item %2. Check its Fashion variant and scan the existing identity again.', Comment = '%1 = pick, %2 = item';
    begin
        case TempBETFNMDEProcess."Process Type" of
            TempBETFNMDEProcess."Process Type"::Picking,
            TempBETFNMDEProcess."Process Type"::"Multi Picking",
            TempBETFNMDEProcess."Process Type"::"One Item Picking":
                begin
                    if (TempBETFNMDEProcess."Source Document No." = '') or (TempBETFNMDEProcess."Location Code" = '') or
                       (TempBETFNMDEProcess."Bin Code" = '') or (TempBETFNMDEProcess."Curr. Package to Pick in" = '') or
                       (TempBETFNMDEProcess."Item No." = '') or (TempBETFNMDEProcess.Quantity <= 0) then
                        Error(PickingContextErr, TempBETFNMDEProcess."Source Document No.", TempBETFNMDEProcess."Location Code", TempBETFNMDEProcess."Item No.", TempBETFNMDEProcess."Bin Code");
                    Item.Get(TempBETFNMDEProcess."Item No.");
                    if Item."BET FN Ident Nos Type Enum" <> Item."BET FN Ident Nos Type Enum"::Default then
                        if TempBETFNMDEProcess."Variant Code" = '' then
                            Error(PickingVariantErr, TempBETFNMDEProcess."Source Document No.", Item."No.");
                    if TempBETFNMDEProcess."Variant Code" <> '' then
                        if not ItemVariant.Get(Item."No.", TempBETFNMDEProcess."Variant Code") then
                            Error(PickingVariantErr, TempBETFNMDEProcess."Source Document No.", Item."No.");
                end;
            TempBETFNMDEProcess."Process Type"::"Put-away from Receipt":
                begin
                    if (TempBETFNMDEProcess."Location Code" = '') or (TempBETFNMDEProcess."Bin Code" = '') or
                       (TempBETFNMDEProcess."Item No." = '') or (TempBETFNMDEProcess.Quantity <= 0) then
                        Error(PutAwayContextErr, TempBETFNMDEProcess."Source Document No.", TempBETFNMDEProcess."Location Code", TempBETFNMDEProcess."Item No.", TempBETFNMDEProcess."Bin Code");
                    Item.Get(TempBETFNMDEProcess."Item No.");
                    if Item."BET FN Ident Nos Type Enum" <> Item."BET FN Ident Nos Type Enum"::Default then
                        if TempBETFNMDEProcess."Variant Code" = '' then
                            Error(PutAwayVariantErr, TempBETFNMDEProcess."Source Document No.", TempBETFNMDEProcess."Location Code", Item."No.");
                    if TempBETFNMDEProcess."Variant Code" <> '' then
                        if not ItemVariant.Get(Item."No.", TempBETFNMDEProcess."Variant Code") then
                            Error(PutAwayVariantErr, TempBETFNMDEProcess."Source Document No.", TempBETFNMDEProcess."Location Code", Item."No.");
                    if TempBETFNMDEProcess."Serial No." <> '' then
                        if TempBETFNMDEProcess.Quantity <> 1 then
                            Error(PutAwaySerialQtyErr, TempBETFNMDEProcess."Source Document No.", TempBETFNMDEProcess."Location Code", Item."No.", TempBETFNMDEProcess."Serial No.");
                end;
            TempBETFNMDEProcess."Process Type"::"Free Take":
                begin
                    if (TempBETFNMDEProcess."Location Code" = '') or (TempBETFNMDEProcess."Bin Code" = '') or
                       (TempBETFNMDEProcess."Transfer Bin Code" = '') or (TempBETFNMDEProcess."Item No." = '') or
                       (TempBETFNMDEProcess.Quantity <= 0) then
                        Error(FreeTakeContextErr, TempBETFNMDEProcess."Location Code", TempBETFNMDEProcess."Bin Code", TempBETFNMDEProcess."Transfer Bin Code", TempBETFNMDEProcess."Item No.");
                    Item.Get(TempBETFNMDEProcess."Item No.");
                    if Item."BET FN Ident Nos Type Enum" <> Item."BET FN Ident Nos Type Enum"::Default then
                        if TempBETFNMDEProcess."Variant Code" = '' then
                            Error(FreeTakeVariantErr, Item."No.", TempBETFNMDEProcess."Location Code", TempBETFNMDEProcess."Bin Code");
                    if TempBETFNMDEProcess."Variant Code" <> '' then
                        if not ItemVariant.Get(Item."No.", TempBETFNMDEProcess."Variant Code") then
                            Error(FreeTakeVariantErr, Item."No.", TempBETFNMDEProcess."Location Code", TempBETFNMDEProcess."Bin Code");
                    if TempBETFNMDEProcess."Serial No." <> '' then
                        if TempBETFNMDEProcess.Quantity <> 1 then
                            Error(FreeTakeSerialQtyErr, Item."No.", TempBETFNMDEProcess."Serial No.", TempBETFNMDEProcess."Location Code", TempBETFNMDEProcess."Bin Code");
                end;
            TempBETFNMDEProcess."Process Type"::"Free Put-away":
                begin
                    if (TempBETFNMDEProcess."Location Code" = '') or (TempBETFNMDEProcess."Transfer Bin Code" = '') or
                       (TempBETFNMDEProcess."Bin Code" = '') or (TempBETFNMDEProcess."Item No." = '') or
                       (TempBETFNMDEProcess.Quantity <= 0) then
                        Error(FreePutAwayContextErr, TempBETFNMDEProcess."Location Code", TempBETFNMDEProcess."Transfer Bin Code", TempBETFNMDEProcess."Bin Code", TempBETFNMDEProcess."Item No.");
                    Item.Get(TempBETFNMDEProcess."Item No.");
                    if Item."BET FN Ident Nos Type Enum" <> Item."BET FN Ident Nos Type Enum"::Default then
                        if TempBETFNMDEProcess."Variant Code" = '' then
                            Error(FreePutAwayVariantErr, Item."No.", TempBETFNMDEProcess."Location Code", TempBETFNMDEProcess."Transfer Bin Code");
                    if TempBETFNMDEProcess."Variant Code" <> '' then
                        if not ItemVariant.Get(Item."No.", TempBETFNMDEProcess."Variant Code") then
                            Error(FreePutAwayVariantErr, Item."No.", TempBETFNMDEProcess."Location Code", TempBETFNMDEProcess."Transfer Bin Code");
                    if TempBETFNMDEProcess."Serial No." <> '' then
                        if TempBETFNMDEProcess.Quantity <> 1 then
                            Error(FreePutAwaySerialQtyErr, Item."No.", TempBETFNMDEProcess."Serial No.", TempBETFNMDEProcess."Location Code", TempBETFNMDEProcess."Transfer Bin Code");
                end;
            else begin
                TempBETFNMDEProcess.TestField("Location Code");
                TempBETFNMDEProcess.TestField("Bin Code");
                TempBETFNMDEProcess.TestField(Quantity);
                TempBETFNMDEProcess.TestField("Item No.");
                TempBETFNMDEProcess.TestField("Variant Code");
                ItemVariant.Get(TempBETFNMDEProcess."Item No.", TempBETFNMDEProcess."Variant Code");
            end;
        end;
        Location.Get(CopyStr(TempBETFNMDEProcess."Location Code", 1, MaxStrLen(Location.Code)));
        if Location."Bin Mandatory" then
            Bin.Get(CopyStr(TempBETFNMDEProcess."Location Code", 1, MaxStrLen(Bin."Location Code")), CopyStr(TempBETFNMDEProcess."Bin Code", 1, MaxStrLen(Bin.Code)));
    end;

    /// <summary>
    /// PlaySound.
    /// </summary>
    /// <returns>Return value of type Boolean.</returns>
    procedure PlaySound(): Boolean
    var
        BETFNBEWarehouseSetup: Record "BET FN BE Warehouse Setup";
    begin
        BETFNBEWarehouseSetup.Get();
        exit(not BETFNBEWarehouseSetup."MDE Disable Sound Feedback");
    end;

    [IntegrationEvent(false, false)]
    local procedure OnBeforeWhatIsScanned(Value: Code[20]; var BETFNMDEScannedValue: Enum "BET FN MDE Scanned Value"; var IsHandled: Boolean)
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnBeforeShowErrorText(Message: Text; var ReturnValue: Boolean; var IsHandled: Boolean)
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnDrillDownActivityHeaderBeforeCollectWhseActHdr(var WarehouseActivityHeader: Record "Warehouse Activity Header"; var DocsCounter: Integer
    ; var EnoughDocs: Boolean; var NoOfDocumentsAllowed: Integer; BETFNPickingType: Enum "BET FN Picking Type")
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnLookUpActivityHeaderBeforeCollectWhseActivHdr(var WarehouseActivityHeader: Record "Warehouse Activity Header"; BETFNPickingType: Enum "BET FN Picking Type")
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnBeforeGetUserLocation(UserId: Text; var Location: Record Location; var IsHandled: Boolean)
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnBeforeMandatoryTestField(Location: Record Location; UserSetup: Record "User Setup"; var IsHandled: Boolean)
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnAfterCheckGTINValue(var Value: Code[50]; var ItemReference: Record "Item Reference"; var BETFNMDEScannedValue: Enum "BET FN MDE Scanned Value"; var IsHandled: Boolean)
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnAfterGetItemVariantFromItemReferenceBarcode(Barcode: Code[20]; var ItemVariant2: Record "Item Variant"; var IsHandled: Boolean; var Result: Boolean)
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnLookUpActivityHeaderBeforeValidateAssUser(var WarehouseActivityHeader: Record "Warehouse Activity Header"; BETFNMDEProcess: Record "BET FN MDE Process"; var IsHandled: Boolean)
    begin
    end;

    #endregion
}

