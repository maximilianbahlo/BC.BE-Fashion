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
                      tabledata "BET FN Zone Group" = r,
                      tabledata "Bin" = r,
                      tabledata "Bin Content" = r,
                      tabledata "Item" = r,
                      tabledata "Item Reference" = r,
                      tabledata "Item Variant" = r,
                      tabledata "Location" = r,
                      tabledata "User Setup" = r,
                      tabledata "Warehouse Activity Header" = rmid,
                      tabledata "Warehouse Activity Line" = r,
                      tabledata "Warehouse Employee" = r,
                      tabledata "Warehouse Receipt Header" = r,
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

        Clear(WarehouseActivityLine);
        WarehouseActivityLine.SetCurrentKey("Whse. Document No.", "Whse. Document Type", "Activity Type", "Whse. Document Line No.", "Action Type", "Unit of Measure Code", "Original Breakbulk", "Breakbulk No.", "Lot No.", "Serial No.", "Assemble to Order");
        WarehouseActivityLine.SetRange("Whse. Document Type", WarehouseActivityLine."Whse. Document Type"::Shipment);
        WarehouseActivityLine.SetRange("Whse. Document No.", Value);
        if not WarehouseActivityLine.IsEmpty() then
            exit(Enum::"BET FN MDE Scanned Value"::WAH);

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
        if StrLen(Value) <= MaxStrLen(WarehouseEmployee."Location Code") then
            if WarehouseEmployee.Get(UserId(), CopyStr(Value, 1, MaxStrLen(WarehouseEmployee."Location Code"))) then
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
    /// GetBarcodeFromItemVariant.
    /// </summary>
    /// <param name="ItemVariant">VAR Record "Item Variant".</param>
    /// <param name="Barcode">VAR Code[20].</param>
    /// <param name="BarcodeType">VAR Option " ",EAN,"Barcode Cross Reference".</param>
    [Obsolete('Replaced by GetBarcodeFromItemVariant2().', '17.0')]
    procedure GetBarcodeFromItemVariant(var ItemVariant: Record "Item Variant"; var Barcode: Code[20]; var BarcodeType: Option " ",EAN,"Barcode Cross Reference")
    var
#pragma warning disable AL0432    
        BETFNEAN: Record "BET FN EAN";
#pragma warning restore AL0432        
        ItemReference: Record "Item Reference";
    begin
        BETFNEAN.Reset();
        BETFNEAN.SetCurrentKey("Item No.", "Variant Code", "Unit of Measure Code");
        BETFNEAN.SetRange("Item No.", ItemVariant."Item No.");
        BETFNEAN.SetRange("Variant Code", ItemVariant.Code);
        if BETFNEAN.FindLast() then begin
            Barcode := BETFNEAN.Code;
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
                BarcodeType := BarcodeType::"Barcode Cross Reference";
                exit;
            end;
        end;

        //wenn nichts gefunden wird dann Typ und Barcode zurücksetrzten
        Clear(Barcode);
        BarcodeType := BarcodeType::" ";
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
        ScanBinFirstErr: Label 'Please scan a bin code first';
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
                NoOfDocumentsAllowed := BETFNBEWarehouseSetup."No.of.Whse. Activity(Single)";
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
                        WarehouseActivityHeader.Mark := true;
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
                WarehouseActivityHeader.Validate("Assigned User ID", UserId());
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
                NoOfDocumentsAllowed := BETFNBEWarehouseSetup."No.of.Whse. Activity(Single)";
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
        // Text001_L: Label 'Location %1 is not released for the Live System.';
        BinsNotMandatoryErr: Label '%1 has activate on location %2.', Comment = '%1 %2: location';
    begin
        if LocationCode = '' then
            exit;
        if not Location.Get(LocationCode) then
            exit;

        if not Location."Bin Mandatory" then
            Error(BinsNotMandatoryErr, Location.FieldCaption("Bin Mandatory"), Location.Code);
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
                BinContent."Pick Qty." := 0;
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
        OnBeforeGetUserLocation(UserId, Location, IsHandled);
        if IsHandled then
            exit(Location.Code);

        UserSetup.Get(UserId);
        WarehouseEmployee.SetRange("User ID", UserSetup."User ID");
        WarehouseEmployee.SetRange(Default, true);
        WarehouseEmployee.FindFirst();
        Location.Get(WarehouseEmployee."Location Code");
        Clear(IsHandled);
        OnBeforeMandatoryTestField(Location, UserSetup, IsHandled);
        if not IsHandled then
            Location.TestField("Bin Mandatory", true);
        exit(WarehouseEmployee."Location Code");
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
        ItemVariant: Record "Item Variant";
        Location: Record Location;
    begin
        TempBETFNMDEProcess.TestField("Location Code");
        TempBETFNMDEProcess.TestField("Bin Code");
        TempBETFNMDEProcess.TestField(Quantity);
        TempBETFNMDEProcess.TestField("Item No.");
        TempBETFNMDEProcess.TestField("Variant Code");

        ItemVariant.Get(TempBETFNMDEProcess."Item No.", TempBETFNMDEProcess."Variant Code");
        Location.Get(CopyStr(TempBETFNMDEProcess."Location Code", 1, MaxStrLen(Location.Code)));
        if Location."Bin Mandatory" then
            Bin.Get(CopyStr(TempBETFNMDEProcess."Location Code", 1, MaxStrLen(Bin."Location Code")), CopyStr(TempBETFNMDEProcess."Bin Code", 1, MaxStrLen(Bin.Code)));
    end;

    /// <summary>
    /// PlaySound.
    /// </summary>
    /// <returns>Return value of type Boolean.</returns>
    procedure PlaySound(): Boolean;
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
    ; var EnoughDocs: Boolean; var NoOfDocumentsAllowed: Integer; BETFNPickingType: Enum "BET FN Picking Type");
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnLookUpActivityHeaderBeforeCollectWhseActivHdr(var WarehouseActivityHeader: Record "Warehouse Activity Header"; BETFNPickingType: Enum "BET FN Picking Type");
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

    [Obsolete('#38558: replaced by OnAfterCheckGTINValue. Switch to the new event immediately.')]
    [IntegrationEvent(false, false)]
#pragma warning disable AL0432    
    local procedure OnAfterCheckEANValue(var Value: Code[50]; var BETFNEAN: Record "BET FN EAN"; var BETFNMDEScannedValue: Enum "BET FN MDE Scanned Value"; var IsHandled: Boolean)
#pragma warning restore AL0432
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

