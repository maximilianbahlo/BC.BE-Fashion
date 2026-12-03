/// <summary>
/// 
/// Modules: [pmde]
/// </summary>
codeunit 5407670 "BET FN MDE Pick Whse Mgt"
{
    Access = Public;
    Permissions = tabledata "BET FN BE Warehouse Setup" = r,
        tabledata "BET FN Package Header" = rm,
        tabledata "BET FN Package Line" = ri,
        tabledata "BET FN Package Header Archive" = r,
        tabledata "BET FN Picking Carriage Header" = rm,
        tabledata "BET FN Picking Carriage Line" = r,
        tabledata "Bin" = r,
        tabledata "Bin Content" = r,
        tabledata "Item" = r,
        tabledata "Item Variant" = r,
        tabledata "Location" = rm,
        tabledata "Warehouse Activity Header" = rmd,
        tabledata "Warehouse Activity Line" = rim,
        tabledata "Warehouse Shipment Line" = r,
        tabledata "Warehouse Shipment Header" = r;

    var
        BETFNHelpersGeneral: Codeunit "BET FN Helpers General";
        BETFNMDEGeneralMgtGlobal: Codeunit "BET FN MDE General Mgt";
        BETFNMDEPostDocumentsGlobal: Codeunit "BET FN MDE Post Documents";

    trigger OnRun()
    var
        Location: Record Location;
    begin
        Location.Get('03');
        Location."Require Pick" := true;
        Location."Require Put-away" := true;
        Location."Use Put-away Worksheet" := true;
        Location.Modify();
    end;

    #region Init

    /// <summary>
    /// Initalize MDE Process Buffer Table for picking
    /// </summary>
    /// <param name="BETFNMDEProcess"></param>
    /// <param name="WarehouseActivityHeader"></param>
    /// <param name="WarehouseDocumentNo"></param>
    procedure InitMDEProcessFromPick(var BETFNMDEProcess: Record "BET FN MDE Process"; WarehouseActivityHeader: Record "Warehouse Activity Header"; WarehouseDocumentNo: Code[20])
    var
        BETFNPackageHeader: Record "BET FN Package Header";
        IsHandled: Boolean;
    begin
        IsHandled := false;
        OnBeforeInitMDEProcessFromPick(BETFNMDEProcess, WarehouseActivityHeader, WarehouseDocumentNo, IsHandled);
        if IsHandled then
            exit;

        //Steuerung TEMP extern
        BETFNMDEProcess."Source Table" := Database::"Warehouse Activity Header";
        BETFNMDEProcess."Source Document Type" := WarehouseActivityHeader.Type;
        BETFNMDEProcess."Source Document No." := WarehouseActivityHeader."No.";
        BETFNMDEProcess."Location Code" := WarehouseActivityHeader."Location Code";
        BETFNMDEProcess."Process Type" := BETFNMDEProcess."Process Type"::Picking;
        BETFNMDEProcess."Whse. Shipment No." := WarehouseActivityHeader."BET FN Whse Document No";
        FindOpenPackageForWhseShipment(WarehouseDocumentNo, BETFNPackageHeader);
        BETFNMDEProcess."Curr. Package to Pick in" := BETFNPackageHeader."No.";
        WriteNextItemToPickOnMDEProcessContainer(BETFNMDEProcess);
        OnAfterInitMDEProcessFromPick(BETFNPackageHeader, BETFNMDEProcess, WarehouseActivityHeader, WarehouseDocumentNo);
    end;

    /// <summary>
    /// Get caption text for picking
    /// </summary>
    /// <returns>label text "Picking"</returns>
    procedure GetWhseActPickCaption(): Text
    var
        PickingTxt: Label 'Picking';
    begin
        exit(PickingTxt);
    end;

    #endregion Init

    #region Scan

    /// <summary>
    /// Process scan input from MDE Pick Whse. Activity Page
    /// </summary>
    /// <param name="TempBETFNMDEProcess"></param>
    /// <param name="WarehouseActivityHeader"></param>
    /// <param name="WarehouseActivityLine"></param>
    /// <param name="Value"></param>
    /// <param name="ErrorText"></param>
    /// <returns>true, if scanned input was processed, false if not</returns>
    procedure HandleScanFieldValidatePickWhseActivity(var TempBETFNMDEProcess: Record "BET FN MDE Process" temporary
                                                    ; var WarehouseActivityHeader: Record "Warehouse Activity Header"
                                                    ; var WarehouseActivityLine: Record "Warehouse Activity Line"
                                                    ; var Value: Text[50]
                                                    ; var ErrorText: Text): Boolean
    var
        TempScanResult: Record "BET FN MDE Process" temporary;
        IsHandled: Boolean;
        KnownIdentity: Boolean;
        BETFNMDEScannedValue: Enum "BET FN MDE Scanned Value";
    begin
        OnBeforeHandleScanFieldValidatePickWhseActivity_v2(TempBETFNMDEProcess, WarehouseActivityHeader, WarehouseActivityLine, Value, ErrorText, IsHandled);
        if IsHandled then
            exit(ErrorText = '');

        BETFNMDEScannedValue := BETFNMDEGeneralMgtGlobal.WhatIsScanned(Value);

        if not (BETFNMDEScannedValue in [BETFNMDEScannedValue::WAH, BETFNMDEScannedValue::Bin, BETFNMDEScannedValue::Package]) then begin
            if BETFNMDEGeneralMgtGlobal.ResolvePickingItemScan(Value, TempBETFNMDEProcess, TempScanResult, KnownIdentity, ErrorText) then begin
                if not RunPickingScan(TempBETFNMDEProcess, TempScanResult, Value, ErrorText) then
                    exit(false);
                OnAfterHandleScanFieldValidatePickWhseActivity(TempBETFNMDEProcess, WarehouseActivityHeader, WarehouseActivityLine, Value, ErrorText);
                exit(true);
            end;
            ClearPickingIdentity(TempBETFNMDEProcess);
            if KnownIdentity then
                exit(false);
            if StrLen(Value) > MaxStrLen(TempBETFNMDEProcess."Curr. Package to Pick in") then
                exit(false);
        end;

        if not BETFNMDEGeneralMgtGlobal.CheckScanValueFormat(Value, ErrorText) then
            exit(false);
        Clear(ErrorText);

        case BETFNMDEScannedValue of
            BETFNMDEScannedValue::WAH:
                if not ScanWhseDocument(TempBETFNMDEProcess, WarehouseActivityHeader, Value, WarehouseActivityLine, ErrorText) then
                    exit(false);
            BETFNMDEScannedValue::Bin, BETFNMDEScannedValue::EAN:
                if not ScanEANandBIN(TempBETFNMDEProcess, Value, ErrorText) then
                    exit(false);
            BETFNMDEScannedValue::Package:
                if not ScanPackage(TempBETFNMDEProcess, WarehouseActivityHeader, WarehouseActivityLine, Value, ErrorText) then
                    exit(false);
            else
                //solange WhatIsScanned nicht über reguläre Ausdrück funktioniert, "kann alles andere nur ein Paket sein"
                if not ScanPackage(TempBETFNMDEProcess, WarehouseActivityHeader, WarehouseActivityLine, Value, ErrorText) then
                    exit(false);
        // ErrorText := BETFNMDEGeneralMgt.GetScanValueNotValid(Value);
        // exit(false);
        end;
        OnAfterHandleScanFieldValidatePickWhseActivity(TempBETFNMDEProcess, WarehouseActivityHeader, WarehouseActivityLine, Value, ErrorText);
        exit(true);
    end;

    /// <summary>
    /// Process barcode scan Whse. Activity Document No.
    /// </summary>
    /// <param name="TempBETFNMDEProcess"></param>
    /// <param name="WarehouseActivityHeader"></param>
    /// <param name="Value"></param>
    /// <param name="WarehouseActivityLine"></param>
    /// <param name="ErrorText"></param>
    /// <returns>true, if Warehouse Activity Header was found, false if not</returns>
    procedure ScanWhseDocument(var TempBETFNMDEProcess: Record "BET FN MDE Process" temporary
                                    ; var WarehouseActivityHeader: Record "Warehouse Activity Header"; Value: Text
                                    ; var WarehouseActivityLine: Record "Warehouse Activity Line"
                                    ; var ErrorText: Text) Result: Boolean
    var
        PreviousSrcDocNo: Code[20];
        UnknownScanErrorLbl: Label 'An unknown error occurred while scanning the warehouse document.';
    begin
        PreviousSrcDocNo := TempBETFNMDEProcess."Source Document No.";

        if not BETFNMDEGeneralMgtGlobal.LookUpActivityHeader(WarehouseActivityHeader, TempBETFNMDEProcess, Value, Enum::"BET FN Picking Type"::"Single Order") then begin
            ErrorText := GetNoWhseDocumentFoundErrorText(Value);
            exit(false);
        end;

        InitMDEProcessFromPick(TempBETFNMDEProcess, WarehouseActivityHeader, WarehouseActivityLine."Whse. Document No.");

        Result := true;
        OnAfterScanWhseDocumentInitializedProcess(TempBETFNMDEProcess, WarehouseActivityHeader, WarehouseActivityLine, Value, ErrorText, PreviousSrcDocNo, Result);

        if (not Result) and (ErrorText = '') then
            ErrorText := UnknownScanErrorLbl;

        exit(Result);
    end;

    /// <summary>
    /// Process scan input EAN or Bin Barcode
    /// </summary>
    /// <param name="TempBETFNMDEProcess"></param>
    /// <param name="Value"></param>
    /// <param name="ErrorText"></param>
    /// <returns>true, if scan input was processed, false if not</returns>
    procedure ScanEANandBIN(var TempBETFNMDEProcess: Record "BET FN MDE Process" temporary; Value: Text; var ErrorText: Text): Boolean
    var
        TempScanResult: Record "BET FN MDE Process" temporary;
        KnownIdentity: Boolean;
    begin
        if BETFNMDEGeneralMgtGlobal.WhatIsScanned(CopyStr(Value, 1, 50)) <> Enum::"BET FN MDE Scanned Value"::Bin then
            if not BETFNMDEGeneralMgtGlobal.ResolvePickingItemScan(Value, TempBETFNMDEProcess, TempScanResult, KnownIdentity, ErrorText) then begin
                ClearPickingIdentity(TempBETFNMDEProcess);
                exit(false);
            end;
        if not RunPickingScan(TempBETFNMDEProcess, TempScanResult, Value, ErrorText) then
            exit(false);
        exit(true);
    end;

    local procedure RunPickingScan(var TempBETFNMDEProcess: Record "BET FN MDE Process" temporary; TempScanResult: Record "BET FN MDE Process" temporary; Value: Text; var ErrorText: Text): Boolean
    var
        TempBeforeScan: Record "BET FN MDE Process" temporary;
        BETFNMDEPostDocuments: Codeunit "BET FN MDE Post Documents";
        IsHandled: Boolean;
    begin
        OnBeforeScanEANandBIN(TempBETFNMDEProcess, Value, ErrorText, IsHandled);
        if IsHandled then
            exit(ErrorText = '');
        if not CheckMDEBuffer4ScanEANandBin(TempBETFNMDEProcess, ErrorText) then
            exit(false);
        TempBeforeScan := TempBETFNMDEProcess;
        TempBETFNMDEProcess."Ready to Post" := false;
        TempBETFNMDEProcess."Scan Input" := '';
        if TempScanResult."Item No." = '' then
            TempBETFNMDEProcess."Scan Input" := CopyStr(Value, 1, MaxStrLen(TempBETFNMDEProcess."Scan Input"));
        BETFNMDEPostDocuments.SetPickingScanResult(TempScanResult);
        ClearLastError();
        if not BETFNMDEPostDocuments.Run(TempBETFNMDEProcess) then begin
            ErrorText := GetLastErrorText();
            TempBETFNMDEProcess := TempBeforeScan;
            ClearPickingIdentity(TempBETFNMDEProcess);
            exit(false);
        end;
        Clear(ErrorText);
        OnAfterScanEANandBIN(TempBETFNMDEProcess, Value, ErrorText);
        exit(true);
    end;

    internal procedure ClearPickingIdentity(var TempBETFNMDEProcess: Record "BET FN MDE Process" temporary)
    begin
        TempBETFNMDEProcess."Ready to Post" := false;
        TempBETFNMDEProcess."Scan Input" := '';
        TempBETFNMDEProcess."Item No." := '';
        TempBETFNMDEProcess."Variant Code" := '';
        TempBETFNMDEProcess.Colour := '';
        TempBETFNMDEProcess."Size Run" := '';
        TempBETFNMDEProcess.Size := '';
        TempBETFNMDEProcess."Item Descr." := '';
        TempBETFNMDEProcess."Colour Description" := '';
        TempBETFNMDEProcess."Serial No." := '';
        TempBETFNMDEProcess."Lot No." := '';
        TempBETFNMDEProcess.GTIN := '';
        TempBETFNMDEProcess.Barcode := '';
    end;

    local procedure CheckMDEBuffer4ScanEANandBin(var TempBETFNMDEProcess: Record "BET FN MDE Process"; var ErrorText: Text) HasNoError: Boolean
    var
        IsHandled: Boolean;
    begin
        OnBeforeCheckMDEBuffer4ScanEANandBin(TempBETFNMDEProcess, ErrorText, HasNoError, IsHandled);
        if IsHandled then
            exit(HasNoError);

        if TempBETFNMDEProcess."Curr. Package to Pick in" = '' then begin
            ErrorText := GetMissingPackageErrText();
            exit(false);
        end;

        HasNoError := true;

        OnAfterCheckMDEBuffer4ScanEANandBin(TempBETFNMDEProcess, ErrorText, HasNoError);
        exit(HasNoError);
    end;
    /// <summary>
    /// Process scan input of a package barcode in mde picking process
    /// </summary>
    /// <param name="TempBETFNMDEProcess"></param>
    /// <param name="WarehouseActivityHeader"></param>
    /// <param name="WarehouseActivityLine"></param>
    /// <param name="Value"></param>
    /// <param name="ErrorText"></param>
    /// <returns>true, if scan input was processed, false if not</returns>
    procedure ScanPackage(var TempBETFNMDEProcess: Record "BET FN MDE Process" temporary
                               ; var WarehouseActivityHeader: Record "Warehouse Activity Header"
                               ; var WarehouseActivityLine: Record "Warehouse Activity Line"
                               ; Value: Text
                               ; var ErrorText: Text): Boolean
    var
        BETFNPackageHeader: Record "BET FN Package Header";
        IsHandled: Boolean;
    begin
        OnBeforeScanPackage(TempBETFNMDEProcess, WarehouseActivityHeader, WarehouseActivityLine, Value, ErrorText, IsHandled);
        if IsHandled then
            exit(ErrorText = '');

        if BETFNPackageHeader.Get(CopyStr(Value, 1, 20)) then
            exit(ScanExistingPackage(TempBETFNMDEProcess
                               , WarehouseActivityHeader
                               , WarehouseActivityLine
                               , Value
                               , ErrorText))
        else
            exit(ScanNewPackage(TempBETFNMDEProcess
                               , WarehouseActivityHeader
                               , WarehouseActivityLine
                               , Value
                               , ErrorText));
    end;

    /// <summary>
    /// Process scan of an existing package barcode in mde picking process
    /// </summary>
    /// <param name="TempBETFNMDEProcess"></param>
    /// <param name="WarehouseActivityHeader"></param>
    /// <param name="WarehouseActivityLine"></param>
    /// <param name="Value"></param>
    /// <param name="ErrorText"></param>
    /// <returns>true if package is allowed in current mde picking process, false if not</returns>
    local procedure ScanExistingPackage(var TempBETFNMDEProcess: Record "BET FN MDE Process" temporary
                               ; var WarehouseActivityHeader: Record "Warehouse Activity Header"
                               ; var WarehouseActivityLine: Record "Warehouse Activity Line"
                               ; Value: Text
                               ; var ErrorText: Text): Boolean
    var
        PackageHeader: Record "BET FN Package Header";
        IsHandled: Boolean;
        PackageCannotBeUsedErr: Label 'Package assigned to Picking No. %1. This Package cannot be used for current picking.', Comment = '%1 is Warehouse Activity No.';
    begin
        OnBeforeScanExistingPackage(TempBETFNMDEProcess, WarehouseActivityHeader, WarehouseActivityLine, Value, ErrorText, IsHandled);
        if IsHandled then
            exit(ErrorText = '');
        //Package, Aufnahme des Paketes
        //1. Wenn noch kein Logistikbeleg gescannt, aber mit Paket gestartet wird (Einstieg über Paket)
        //2. Gehört dieses Paket zum richtigen WA
        //3. Wenn ja, WA und Kommissionierung aktivieren, das in diese Paket gescant wird
        PackageHeader.Get(CopyStr(Value, 1, 20));
        PackageHeader.TestField("Warehouse Activity No.");
        PackageHeader.TestField("Shipment No.");
        PackageHeader.TestField(Status, PackageHeader.Status::Open);
        TempBETFNMDEProcess."Curr. Package to Pick in" := '';

        //1.
        //wenn mit Paket start weiter gemacht werden soll, dann einfach  weiter..
        if WarehouseActivityHeader."No." = '' then begin
            WarehouseActivityHeader.Get(WarehouseActivityHeader.Type::Pick, PackageHeader."Warehouse Activity No.");

            if not GetWarehouseActivityLine(WarehouseActivityHeader, WarehouseActivityLine, ErrorText) then
                exit(false);

            BETFNMDEGeneralMgtGlobal.LookUpActivityHeader(WarehouseActivityHeader, TempBETFNMDEProcess, WarehouseActivityHeader."No.", Enum::"BET FN Picking Type"::"Single Order");
            InitMDEProcessFromPick(TempBETFNMDEProcess, WarehouseActivityHeader, WarehouseActivityLine."Whse. Document No.");
        end;

        //2.
        Clear(IsHandled);
        OnBeforeCheckWhsActivityNoOnPackage(WarehouseActivityHeader, PackageHeader, TempBETFNMDEProcess, Value, IsHandled);
        if not IsHandled then
            if (WarehouseActivityHeader."No." <> PackageHeader."Warehouse Activity No.") and (WarehouseActivityHeader."No." <> '') then begin
                ErrorText := StrSubstNo(PackageCannotBeUsedErr, PackageHeader."Warehouse Activity No.");
                exit(false);
            end;

        //3.
        TempBETFNMDEProcess."Curr. Package to Pick in" := PackageHeader."No.";
        exit(true);
    end;

    /// <summary>
    /// Process scan of a none existing package barcode in mde picking process
    /// </summary>
    /// <param name="TempBETFNMDEProcess"></param>
    /// <param name="WarehouseActivityHeader"></param>
    /// <param name="WarehouseActivityLine"></param>
    /// <param name="Value"></param>
    /// <param name="ErrorText"></param>
    /// <returns>true, if package was created for current mde pick process, false if not</returns>
    local procedure ScanNewPackage(var TempBETFNMDEProcess: Record "BET FN MDE Process" temporary
                               ; var WarehouseActivityHeader: Record "Warehouse Activity Header"
                               ; var WarehouseActivityLine: Record "Warehouse Activity Line"
                               ; Value: Text
                               ; var ErrorText: Text): Boolean
    var
        BETFNPackageHeader: Record "BET FN Package Header";
        BETFNPackageHeaderArchive: Record "BET FN Package Header Archive";
        IsHandled: Boolean;
        PackageNumberExistsAsArchiveMsg: Label 'Package Number exists as archive.';
        PackageNumberExistsMsg: Label 'Package Number exists.';
    begin
        OnBeforeScanNewPackage(TempBETFNMDEProcess, WarehouseActivityHeader, WarehouseActivityLine, Value, ErrorText, IsHandled);
        if IsHandled then
            exit(ErrorText = '');
        //kann dann nur noch ein neues Paket sein
        //Längen Prüfung einbauen?
        if TempBETFNMDEProcess."Curr. Package to Pick in" = '' then begin
            if BETFNPackageHeader.Get(CopyStr(Value, 1, 20)) then begin
                ErrorText := PackageNumberExistsMsg;
                exit(false);
            end;

            if BETFNPackageHeaderArchive.Get(CopyStr(Value, 1, 20)) then begin
                ErrorText := PackageNumberExistsAsArchiveMsg;
                exit(false);
            end;

            TempBETFNMDEProcess."Curr. Package to Pick in" := CreatePackageForWhseShipment(WarehouseActivityLine."Whse. Document No.", WarehouseActivityLine."No.", CopyStr(Value, 1, 20), '');
            exit(true);
        end else
            exit(false);
    end;

    /// <summary>
    /// Get Warehouse Activity Line of type "Take"
    /// </summary>
    /// <param name="WarehouseActivityHeader"></param>
    /// <param name="WarehouseActivityLine"></param>
    /// <param name="ErrorText"></param>
    /// <returns>true, if a warehouse activity line was found, false if not</returns>
    procedure GetWarehouseActivityLine(var WarehouseActivityHeader: Record "Warehouse Activity Header"
                                      ; var WarehouseActivityLine: Record "Warehouse Activity Line"
                                      ; var ErrorText: Text): Boolean
    var
        NoWhseActivityLineFoundErr: Label 'No %1 with %2 "Take" found for Warehouse Activity Document No. "%3"', Comment = '%1 is table caption whse. activity line, %2 is field caption "Action Type", %3 Warehouse Act. Doc. No.';
        WhseActivityNoIsEmptyErr: Label 'Warehouse Activity Doc. No. is empty';
        WhseDocNoErr: Label '%1 must be "%2" in %3 "%4", "%5"', Comment = '%1 is Whse. Document No. Fieldcaption, %2 is whse. doc. no. %3 is table caption of warehouse activity line, %4 is document no. and %5 line no of whse. activity line';
    begin
        if WarehouseActivityHeader."No." = '' then begin
            ErrorText := WhseActivityNoIsEmptyErr;
            exit(false);
        end;
        if not CheckOnlyOneWhseDocumentInWhseActHeader(WarehouseActivityHeader) then begin
            ErrorText := GetMoreThanOneWhseDocErr(WarehouseActivityHeader."No.");
            exit(false);
        end;

        WarehouseActivityLine.Reset();
        WarehouseActivityLine.SetRange("Activity Type", WarehouseActivityHeader.Type);
        WarehouseActivityLine.SetRange("No.", WarehouseActivityHeader."No.");
        WarehouseActivityLine.SetFilter("Action Type", '%1|%2', WarehouseActivityLine."Action Type"::Take, WarehouseActivityLine."Action Type"::" ");
        if not WarehouseActivityLine.FindFirst() then begin
            ErrorText := StrSubstNo(NoWhseActivityLineFoundErr, WarehouseActivityLine.TableCaption(), WarehouseActivityLine.FieldCaption("Action Type"), WarehouseActivityHeader."No.");
            exit(false);
        end;

        if WarehouseActivityHeader."BET FN Whse Document No" <> WarehouseActivityLine."Whse. Document No." then begin
            ErrorText := StrSubstNo(WhseDocNoErr
                                   , WarehouseActivityLine.FieldCaption("Whse. Document No.")
                                   , WarehouseActivityHeader."BET FN Whse Document No"
                                   , WarehouseActivityLine.TableCaption()
                                   , WarehouseActivityLine."No."
                                   , WarehouseActivityLine."Line No.");
            exit(false);
        end;
        exit(true);
    end;

    /// <summary>
    /// Write next item to pick information on mde process buffer table
    /// </summary>
    /// <param name="TempBETFNMDEProcess"></param>
    procedure WriteNextItemToPickOnMDEProcessContainer(var TempBETFNMDEProcess: Record "BET FN MDE Process" temporary)
    var
        WarehouseActivityHeader: Record "Warehouse Activity Header";
        TempWarehouseActivityLine: Record "Warehouse Activity Line" temporary;
    begin
        //Artikel/Stellplatzinformation der aktuellen Lageraktivitätszeile auf MDE Container
        if TempBETFNMDEProcess."Source Table" <> Database::"Warehouse Activity Header" then
            exit;

        ClearNextForPickFieldsOnMDEProcessContainer(TempBETFNMDEProcess);

        if WarehouseActivityHeader.Get(TempBETFNMDEProcess."Source Document Type", TempBETFNMDEProcess."Source Document No.") then begin

            if WarehouseActivityHeader.Type <> WarehouseActivityHeader.Type::Pick then
                exit;

            if GetNextWhseActivityLineForPicking(TempBETFNMDEProcess, TempWarehouseActivityLine) then
                FillNextForPickFieldsMDEProcessFromWhseActivityLine(TempBETFNMDEProcess, TempWarehouseActivityLine);
        end;
    end;

    /// <summary>
    /// Write bin proposal on warehouse activity document.
    /// </summary>
    /// <param name="TempBETFNMDEProcess">Temporary MDE process buffer.</param>
    /// <param name="TempWarehouseActivityLine">Temporary warehouse activity lines to update with the proposal.</param>
    /// <param name="Location">Location used to derive the bin proposal.</param>
    local procedure WriteBinProposalToWarehouseActivityLine(var TempBETFNMDEProcess: Record "BET FN MDE Process" temporary; var TempWarehouseActivityLine: Record "Warehouse Activity Line" temporary; Location: Record Location)
    var
        TempBinContent: Record "Bin Content" temporary;
        ItemVariant: Record "Item Variant";
        WarehouseActivityHeader: Record "Warehouse Activity Header";
        WarehouseActivityLine: Record "Warehouse Activity Line";
        WarehouseActivityLineToModify: Record "Warehouse Activity Line";
        BETFNMDEGeneralMgt: Codeunit "BET FN MDE General Mgt";
        IsHandled: Boolean;
        OutstandingQty: Decimal;
        NextLineNo: Integer;
    begin
        OnBeforeWriteBinProposalToWhseActivityLine(TempBETFNMDEProcess, TempWarehouseActivityLine, Location, IsHandled);
        if IsHandled then
            exit;

        ItemVariant.Get(TempWarehouseActivityLine."Item No.", TempWarehouseActivityLine."Variant Code");

        BETFNMDEGeneralMgt.GetBinsWithAvailForVariant(ItemVariant."Item No.", ItemVariant.Code, Location.Code, TempBinContent);  //Stellplätze mit (verfügbaren?) Bestand Variante holen

        //tmp Tabelle kommt rein, je SKU wird zusammengefasst
        //1 Einzelauftrag N KOmZeilen = eine Komzeile (Da SKU Zusammengefasst wird)
        //2 Multi Order eine KOmZeile = eine Komzeile
        //3 Ein Artikel Aufträge N KommZeilen = eine KomZeile (Da SKU Zusammengefasst wird)

        SetWarehouseActitvityLineFilter(TempBETFNMDEProcess, TempWarehouseActivityLine, WarehouseActivityLine);

        WarehouseActivityLine.ModifyAll("Zone Code", '');
        WarehouseActivityLine.ModifyAll("Bin Code", '');
        WarehouseActivityLine.SetRange("Bin Code", '');

        TempBinContent.Reset();
        TempBinContent.SetCurrentKey("Location Code", "Item No.", "Variant Code", "Warehouse Class Code", Fixed, "Bin Ranking");
        TempBinContent.SetRange("Item No.", TempWarehouseActivityLine."Item No.");
        TempBinContent.SetRange("Variant Code", TempWarehouseActivityLine."Variant Code");
        TempBinContent.SetRange("Location Code", TempWarehouseActivityLine."Location Code");
        TempBinContent.SetAscending("Bin Ranking", false); //Laut Definition am Lagerplatz muss die mit der höchsten Prio angezeigt werden

        IsHandled := false;
        OnBeforeTempBinContentFind_WriteBinPropToWhseActLine(TempBinContent, TempWarehouseActivityLine, TempBETFNMDEProcess, IsHandled);
        if IsHandled then
            exit;

        if TempBinContent.Find('-') then
            if TempBinContent."Min. Qty." > 0 then begin
                WarehouseActivityLine.FindSet();
                repeat
                    // Abbruchbedingung, wenn kein Bestand mehr auf den Stellplätzen ist, um Endlosschleife zu vermeiden
                    if TempBinContent."Min. Qty." <= 0 then
                        break;

                    WarehouseActivityLineToModify.Get(WarehouseActivityLine."Activity Type", WarehouseActivityLine."No.",
                                                    WarehouseActivityLine."Line No.");

                    WarehouseActivityLineToModify.Validate("Zone Code", TempBinContent."Zone Code");
                    WarehouseActivityLineToModify.Validate("Bin Code", TempBinContent."Bin Code");

                    //Menge auf Stellplatz reicht aus:
                    if TempBinContent."Min. Qty." >= WarehouseActivityLine."Qty. Outstanding" then begin

                        TempBinContent."Min. Qty." := TempBinContent."Min. Qty." -
                                                           WarehouseActivityLine."Qty. Outstanding"; //Inventory ist hier
                                                                                                     //Verfügbarkeit
                        TempBinContent.Modify();

                        WarehouseActivityLineToModify.Modify();
                    end else begin
                        //Menge auf Stellplatz reicht nicht aus
                        OutstandingQty := WarehouseActivityLine."Qty. Outstanding" - TempBinContent."Min. Qty.";

                        WarehouseActivityLineToModify.Validate(Quantity, TempBinContent."Min. Qty.");
                        WarehouseActivityLineToModify.Modify();

                        NextLineNo := WarehouseActivityLine."Line No." + 1;

                        TempBinContent."Min. Qty." := 0;
                        TempBinContent.Modify();
                        //Neue Zeile erstellen, wird dann im nächsten Schleifendurchlauf bearbeitet
                        WriteSplitPickingLine(WarehouseActivityLine, OutstandingQty, NextLineNo);
                    end;
                until WarehouseActivityLine.Next() = 0;

                WarehouseActivityHeader.Get(WarehouseActivityLine."Activity Type", WarehouseActivityLine."No.");
                WarehouseActivityHeader.SortWhseDoc(); //to ensure the correct sequence after inserting or modifying a line
                SetSortingSequenceForSkippedLines(WarehouseActivityHeader); //to set the sorting sequence for the lines that are skipped in the picking process, so they will be at the end of the picking list
            end;
    end;

    /// <summary>
    /// Set the sorting sequence for the skipped lines at the end of the picking process after resorting
    /// </summary>
    /// <param name="WarehouseActivityHeader"></param>
    local procedure SetSortingSequenceForSkippedLines(WarehouseActivityHeader: Record "Warehouse Activity Header")
    var
        WarehouseActivityLine: Record "Warehouse Activity Line";
    begin
        WarehouseActivityLine.Reset();
        WarehouseActivityLine.SetRange("Activity Type", WarehouseActivityHeader.Type);
        WarehouseActivityLine.SetRange("No.", WarehouseActivityHeader."No.");
        WarehouseActivityLine.SetRange("BET FN Skipped", true);
        WarehouseActivityLine.ModifyAll("Sorting Sequence No.", 1);
    end;

    /// <summary>
    /// Split a warehouse activity line, if not enough available quantity on proposed bin
    /// </summary>
    /// <param name="SourceWarehouseActivityLine"></param>
    /// <param name="QuantityToPick"></param>
    /// <param name="NextLineNo"></param>
    procedure WriteSplitPickingLine(SourceWarehouseActivityLine: Record "Warehouse Activity Line"; QuantityToPick: Decimal; NextLineNo: Integer)
    var
        NewWarehouseActivityLine: Record "Warehouse Activity Line";
    begin
        //bei Leermeldung
        //Reicht der Bestand eines einzelnen Stellplatzes nicht aus muss die Kommissionierzeile gesplittet werden, damit die Variante aus
        //mehreren Stellplätzen gepickt werden kann
        //Aufruf in Fkt. WriteBinProposalToPickingDoc
        if QuantityToPick <= 0 then
            exit;

        NewWarehouseActivityLine.Init();
        NewWarehouseActivityLine.TransferFields(SourceWarehouseActivityLine);

        NewWarehouseActivityLine."Zone Code" := '';
        NewWarehouseActivityLine."Bin Code" := '';

        NewWarehouseActivityLine."Line No." := NextLineNo;
        NewWarehouseActivityLine.Insert(true);

        NewWarehouseActivityLine.Validate(Quantity, QuantityToPick);
        NewWarehouseActivityLine.Modify();
    end;

    #endregion Scan

    #region Package

    /// <summary>
    /// Find a package for warehouse shipment document
    /// </summary>
    /// <param name="WarehouseShipmentNo"></param>
    /// <param name="BETFNPackageHeader"></param>
    /// <returns>true, if package exists, false if not</returns>
    procedure FindOpenPackageForWhseShipment(WarehouseShipmentNo: Code[20]; var BETFNPackageHeader: Record "BET FN Package Header"): Boolean
    begin
        Clear(BETFNPackageHeader);
        if WarehouseShipmentNo = '' then
            exit(false);

        BETFNPackageHeader.Reset();
        BETFNPackageHeader.SetCurrentKey("Shipment No.");
        BETFNPackageHeader.SetRange("Shipment No.", WarehouseShipmentNo);
        BETFNPackageHeader.SetRange(Status, BETFNPackageHeader.Status::Open);
        if BETFNPackageHeader.FindFirst() then
            exit(true);

        exit(false);
    end;

    /// <summary>
    /// Create Package for warehouse shipment
    /// </summary>
    /// <param name="WarehouseShipmentNo"></param>
    /// <param name="WarehouseActivityNo"></param>
    /// <param name="PackageNo"></param>
    /// <param name="ShippingUnit"></param>
    /// <returns>true, if package was created, false if not</returns>
    procedure CreatePackageForWhseShipment(WarehouseShipmentNo: Code[20]; WarehouseActivityNo: Code[20]; PackageNo: Code[20]; ShippingUnit: Code[10]): Code[20]
    var
        BETFNBEWarehouseSetup: Record "BET FN BE Warehouse Setup";
        WarehouseShipmentHeader: Record "Warehouse Shipment Header";
        BETFNGeneralScanMgt: Codeunit "BET FN General Scan Mgt";
    begin
        //Aktuell ist ShippingUnit am MDE nicht gefüllt, da nicht klar ist, wie es passieren kann (bzw. viele Wege dort hin führen können)
        WarehouseShipmentHeader.Get(WarehouseShipmentNo);
        if ShippingUnit = '' then begin
            BETFNBEWarehouseSetup.Get();
            BETFNBEWarehouseSetup.TestField("MDE Default Shipping Unit");
            ShippingUnit := BETFNBEWarehouseSetup."MDE Default Shipping Unit";
        end;

        BETFNGeneralScanMgt.SetShippingUnit(ShippingUnit); //Einrichtung und später umpacken, beim Umpacken kann es nochmal geändert werden
        BETFNGeneralScanMgt.SetPickingDocument(WarehouseActivityNo);

        OnBeforeExitCreatePackageForWhseShipment(WarehouseShipmentHeader, WarehouseActivityNo, ShippingUnit, PackageNo);

        exit(BETFNGeneralScanMgt.CreatePackageHeader(WarehouseShipmentHeader, PackageNo));
    end;

    /// <summary>
    /// Close Package by setting Package Header Status to released
    /// </summary>
    /// <param name="TempBETFNMDEProcess"></param>
    procedure ClosePackage(var TempBETFNMDEProcess: Record "BET FN MDE Process" temporary)
    var
        BETFNPackageHeader: Record "BET FN Package Header";
    begin
        if TempBETFNMDEProcess."Curr. Package to Pick in" = '' then
            exit;

        BETFNPackageHeader.Get(TempBETFNMDEProcess."Curr. Package to Pick in");
        BETFNPackageHeader.Status := BETFNPackageHeader.Status::Released;
        BETFNPackageHeader.Modify();
        TempBETFNMDEProcess."Curr. Package to Pick in" := '';
    end;

    #endregion Package

    #region Fehlmengenbehandlung

    /// <summary>
    /// Handle stock out of a bin
    /// </summary>
    /// <param name="TempBETFNMDEProcess"></param>
    procedure HandleStockOut(var TempBETFNMDEProcess: Record "BET FN MDE Process" temporary)
    var
        BinContent: Record "Bin Content";
        Location: Record Location;
        WarehouseActivityHeader: Record "Warehouse Activity Header";
        TempWarehouseActivityLine: Record "Warehouse Activity Line" temporary;
        ConfirmManagement: Codeunit "Confirm Management";
        IsHandled: Boolean;
        NextBinNotScannedErr: Label 'Scan Bin for "Stock-Out" process';
        ProcessStockOutQst: Label 'Do you want to process stock out for Item %1, Colour %2, Size %3 on Bin %4. %5 items will be transfered to the adjustment bin ? ', Comment = '%1 Item No., %2 Colour, %3 Size, %4 Bin %5 Quantity';
        TypeNotValidErr: Label 'Stock-out handling is only allowed in picking process.';
    begin
        OnBeforeHandleStockOutFct(TempBETFNMDEProcess, IsHandled);
        if IsHandled then
            exit;

        if not (TempBETFNMDEProcess."Process Type" in [TempBETFNMDEProcess."Process Type"::Picking, TempBETFNMDEProcess."Process Type"::"One Item Picking", TempBETFNMDEProcess."Process Type"::"Multi Picking"]) then
            Error(TypeNotValidErr);

        WarehouseActivityHeader.Get(TempBETFNMDEProcess."Source Document Type", TempBETFNMDEProcess."Source Document No.");
        if WarehouseActivityHeader.Type <> WarehouseActivityHeader.Type::Pick then
            Error(TypeNotValidErr);

        Location.Get(CopyStr(TempBETFNMDEProcess."Location Code", 1, MaxStrLen(Location.Code)));

        if TempBETFNMDEProcess."Next Bin Code For Pick" <> TempBETFNMDEProcess."Bin Code" then
            Error(NextBinNotScannedErr);

        //Bestand der Artikelvariante auf dem Stellplatz ausbuchen
        BinContent.Reset();
        BinContent.SetRange("Location Code", TempBETFNMDEProcess."Location Code");
        BinContent.SetRange("Item No.", TempBETFNMDEProcess."Next Item No For Pick");
        BinContent.SetRange("Variant Code", TempBETFNMDEProcess."Next Variant For Pick");
        BinContent.SetRange("Bin Code", TempBETFNMDEProcess."Next Bin Code For Pick");
        if BinContent.FindSet() then begin
            BinContent.CalcFields(Quantity);
            if not ConfirmManagement.GetResponse(StrSubstNo(ProcessStockOutQst, BinContent."Item No.", BinContent."BET FN Colour", BinContent."BET FN Size", BinContent."Bin Code", BinContent.Quantity), false) then
                exit;
            //Buchen
            MoveBinContentToAdjustmentBin(BinContent);
        end;

        //Aktuelle Kommi. Zeile holen
        GetNextWhseActivityLineForPicking(TempBETFNMDEProcess, TempWarehouseActivityLine);

        //neuen Stellplatz mit Bestand zuweisen / ermitteln
        WriteBinProposalToWarehouseActivityLine(TempBETFNMDEProcess, TempWarehouseActivityLine, Location);

        //MDE Prozess Container mit dem nächsten zu scannenden Artikel/Stellplatz f. Anzeige MDE füllen
        WriteNextItemToPickOnMDEProcessContainer(TempBETFNMDEProcess);
        TempBETFNMDEProcess."Is Stock Out" := false;
        //nach EAN Scan soll gescanner Stellplatz stehen bleiben, wenn der NEXT aber neu ist, muss der Lagerplatz auch raus
        if (TempBETFNMDEProcess."Bin Code" <> '') and (TempBETFNMDEProcess."Bin Code" <> TempBETFNMDEProcess."Next Bin Code For Pick") then begin
            TempBETFNMDEProcess."Bin Code" := '';
            TempBETFNMDEProcess."Bin Scanned Descr." := '';
            TempBETFNMDEProcess.Barcode := '';
        end;

        OnAfterHandleStockOut(TempBETFNMDEProcess, WarehouseActivityHeader);
    end;

    /// <summary>
    /// Move complete bin content to adjustment bin
    /// </summary>
    /// <param name="BinContent"></param>
    procedure MoveBinContentToAdjustmentBin(var BinContent: Record "Bin Content")
    var
        Location: Record Location;
        WarehouseJournalLine: Record "Warehouse Journal Line";
        BETFNMDEPostDocuments: Codeunit "BET FN MDE Post Documents";
        WhseJnlRegisterLine: Codeunit "Whse. Jnl.-Register Line";
    begin
        //Artikelvariante von Stellplatz auf Ausgleich Stellplatz buchen
        Clear(WarehouseJournalLine);

        Location.Get(BinContent."Location Code");
        Location.TestField("Adjustment Bin Code");

        BETFNMDEPostDocuments.FillWarehouseJournalLineFromBinContent(BinContent, WarehouseJournalLine, BinContent."Bin Code", Location."Adjustment Bin Code");
        WarehouseJournalLine.Validate("Entry Type", WarehouseJournalLine."Entry Type"::Movement);
        WarehouseJournalLine."Whse. Document No." := 'Stock-Out';
        WarehouseJournalLine."User ID" := BETFNHelpersGeneral.ReturnUserId();
        WhseJnlRegisterLine.Run(WarehouseJournalLine);
    end;

    procedure ProcessPutAwayShortfall(var WarehouseActivityLine: Record "Warehouse Activity Line")
    var
        TempSelectedWarehouseActivityLine: Record "Warehouse Activity Line" temporary;
        ConfirmManagement: Codeunit "Confirm Management";
        TotalQuantity: Decimal;
        SelectedLineCount: Integer;
        ConfirmPutAwayShortfallQst: Label 'Do you want to cancel outstanding quantity %1 on %2 selected put-away line(s)?', Comment = '%1 = total quantity, %2 = selected line count';
        NoSelectedLinesErr: Label 'Select at least one put-away line.';
        PlaceLineOnlyErr: Label 'Only put-away place lines can be selected.';
        NoOutstandingQtyErr: Label 'The selected put-away line has no outstanding quantity.';
    begin
        if not WarehouseActivityLine.FindSet() then
            Error(NoSelectedLinesErr);

        repeat
            if WarehouseActivityLine."Activity Type" <> WarehouseActivityLine."Activity Type"::"Put-away" then
                Error(PlaceLineOnlyErr);
            if WarehouseActivityLine."Action Type" <> WarehouseActivityLine."Action Type"::Place then
                Error(PlaceLineOnlyErr);
            if WarehouseActivityLine."Qty. Outstanding" <= 0 then
                Error(NoOutstandingQtyErr);

            TempSelectedWarehouseActivityLine := WarehouseActivityLine;
            TempSelectedWarehouseActivityLine.Insert();
            SelectedLineCount += 1;
            TotalQuantity += WarehouseActivityLine."Qty. Outstanding";
        until WarehouseActivityLine.Next() = 0;

        if not ConfirmManagement.GetResponse(StrSubstNo(ConfirmPutAwayShortfallQst, TotalQuantity, SelectedLineCount), false) then
            exit;

        if TempSelectedWarehouseActivityLine.FindSet() then
            repeat
                WarehouseActivityLine.Get(TempSelectedWarehouseActivityLine."Activity Type", TempSelectedWarehouseActivityLine."No.", TempSelectedWarehouseActivityLine."Line No.");
                ProcessPutAwayShortfallLine(WarehouseActivityLine);
            until TempSelectedWarehouseActivityLine.Next() = 0;
    end;

    procedure ProcessPutAwayShortfallForMDE(var TempBETFNMDEProcess: Record "BET FN MDE Process" temporary)
    var
        WarehouseActivityHeader: Record "Warehouse Activity Header";
        WarehouseActivityLine: Record "Warehouse Activity Line";
        ConfirmManagement: Codeunit "Confirm Management";
        ConfirmPutAwayShortfallQst: Label 'Do you want to cancel outstanding quantity %1 for item %2 on bin %3?', Comment = '%1 = quantity, %2 = item no., %3 = bin code';
        NoPutAwayDocumentErr: Label 'A put-away document must be selected before the remaining quantity can be cancelled.';
        NoPutAwayLineErr: Label 'No outstanding put-away line found for item %1, variant %2.', Comment = '%1 = item no., %2 = variant code';
        NoTargetBinErr: Label 'No proposed target bin is available for the scanned item.';
        MissingQuantityErr: Label 'Enter a quantity before cancelling the remaining quantity.';
        TargetBinCode: Code[20];
        LocationCode: Code[10];
        RemainingQuantity: Decimal;
    begin
        if TempBETFNMDEProcess."Source Document No." <> '' then begin
            WarehouseActivityHeader.Get(WarehouseActivityHeader.Type::"Put-away", TempBETFNMDEProcess."Source Document No.");
            WarehouseActivityLine.SetRange("Activity Type", WarehouseActivityHeader.Type);
            WarehouseActivityLine.SetRange("No.", WarehouseActivityHeader."No.");
            WarehouseActivityLine.SetRange("Action Type", WarehouseActivityLine."Action Type"::Place);
            WarehouseActivityLine.SetRange("Item No.", TempBETFNMDEProcess."Item No.");
            WarehouseActivityLine.SetRange("Variant Code", TempBETFNMDEProcess."Variant Code");
            WarehouseActivityLine.SetFilter("Qty. Outstanding", '>%1', 0);

            if TempBETFNMDEProcess."Next Source Document Line No." <> 0 then
                WarehouseActivityLine.SetRange("Line No.", TempBETFNMDEProcess."Next Source Document Line No.");
            if not WarehouseActivityLine.FindFirst() then begin
                WarehouseActivityLine.SetRange("Line No.");
                if not WarehouseActivityLine.FindFirst() then
                    Error(NoPutAwayLineErr, TempBETFNMDEProcess."Item No.", TempBETFNMDEProcess."Variant Code");
            end;

            RemainingQuantity := WarehouseActivityLine."Qty. Outstanding";
            if not ConfirmManagement.GetResponse(StrSubstNo(ConfirmPutAwayShortfallQst, RemainingQuantity, WarehouseActivityLine."Item No.", WarehouseActivityLine."Bin Code"), false) then
                exit;

            ProcessPutAwayShortfallLine(WarehouseActivityLine);
            TempBETFNMDEProcess."Scan State" := 0;
            TempBETFNMDEProcess.Barcode := '';
            TempBETFNMDEProcess."Bin Code" := '';
            TempBETFNMDEProcess.Quantity := 1;
            if not WarehouseActivityHeader.Get(WarehouseActivityHeader.Type::"Put-away", TempBETFNMDEProcess."Source Document No.") then
                TempBETFNMDEProcess."Source Document No." := '';
            BETFNMDEPostDocumentsGlobal.WriteNextItemToPutAwayOnMDEProcessContainer(TempBETFNMDEProcess);
            exit;
        end;

        if TempBETFNMDEProcess."Item No." = '' then
            Error(NoPutAwayDocumentErr);
        if TempBETFNMDEProcess.Quantity <= 0 then
            Error(MissingQuantityErr);

        TargetBinCode := TempBETFNMDEProcess."First Bin allready ass.";
        if TargetBinCode = '' then
            Error(NoTargetBinErr);

        if not ConfirmManagement.GetResponse(StrSubstNo(ConfirmPutAwayShortfallQst, TempBETFNMDEProcess.Quantity, TempBETFNMDEProcess."Item No.", TargetBinCode), false) then
            exit;

        RemainingQuantity := TempBETFNMDEProcess.Quantity;
        TempBETFNMDEProcess."Bin Code" := TargetBinCode;
        BETFNMDEPostDocumentsGlobal.RegisterBinMovement(TempBETFNMDEProcess);
        LocationCode := CopyStr(TempBETFNMDEProcess."Location Code", 1, MaxStrLen(LocationCode));
        MoveQuantityToAdjustmentBin(LocationCode, TargetBinCode, TempBETFNMDEProcess."Item No.", TempBETFNMDEProcess."Variant Code", RemainingQuantity);
        TempBETFNMDEProcess."Scan State" := 0;
        TempBETFNMDEProcess.Barcode := '';
        TempBETFNMDEProcess."Bin Code" := '';
        TempBETFNMDEProcess.Quantity := 1;
    end;

    local procedure ProcessPutAwayShortfallLine(var WarehouseActivityLine: Record "Warehouse Activity Line")
    var
        WarehouseActivityHeader: Record "Warehouse Activity Header";
        TakeLine: Record "Warehouse Activity Line";
        RegistrationLine: Record "Warehouse Activity Line";
        RemainingQuantity: Decimal;
        QuantityToHandle: Decimal;
        RegisterErr: Label 'The put-away line could not be registered: %1.', Comment = '%1 = registration error';
        SelectedPlaceLineNotExistsErr: Label 'The selected place line no longer exists.';
        NoMatchingOpenTakeLineErr: Label 'No matching open take line was found.';
        OpenTakeQuantityNotCoverPlaceErr: Label 'The open take quantity does not cover the place quantity.';
        NoMatchingPlaceLineErr: Label 'No matching place line was found.';
    begin
        if not WarehouseActivityLine.Get(WarehouseActivityLine."Activity Type", WarehouseActivityLine."No.", WarehouseActivityLine."Line No.") then
            Error(RegisterErr, SelectedPlaceLineNotExistsErr);
        if not WarehouseActivityHeader.Get(WarehouseActivityLine."Activity Type", WarehouseActivityLine."No.") then
            Error(RegisterErr, SelectedPlaceLineNotExistsErr);
        ResetQuantityToHandleInPickingDocument(WarehouseActivityHeader);
        if not WarehouseActivityLine.Get(WarehouseActivityLine."Activity Type", WarehouseActivityLine."No.", WarehouseActivityLine."Line No.") then
            Error(RegisterErr, SelectedPlaceLineNotExistsErr);
        RemainingQuantity := WarehouseActivityLine."Qty. Outstanding";

        TakeLine.SetRange("Activity Type", WarehouseActivityLine."Activity Type");
        TakeLine.SetRange("No.", WarehouseActivityLine."No.");
        TakeLine.SetRange("Action Type", TakeLine."Action Type"::Take);
        TakeLine.SetRange("Whse. Document Line No.", WarehouseActivityLine."Whse. Document Line No.");
        TakeLine.SetRange("Item No.", WarehouseActivityLine."Item No.");
        TakeLine.SetRange("Variant Code", WarehouseActivityLine."Variant Code");
        TakeLine.SetFilter("Qty. Outstanding", '>%1', 0);
        if not TakeLine.FindSet(true) then
            Error(RegisterErr, NoMatchingOpenTakeLineErr);

        repeat
            QuantityToHandle := TakeLine."Qty. Outstanding";
            if QuantityToHandle > RemainingQuantity then
                QuantityToHandle := RemainingQuantity;
            TakeLine.Validate("Qty. to Handle", QuantityToHandle);
            TakeLine.Modify(true);
            RemainingQuantity -= QuantityToHandle;
        until (TakeLine.Next() = 0) or (RemainingQuantity = 0);

        if RemainingQuantity <> 0 then
            Error(RegisterErr, OpenTakeQuantityNotCoverPlaceErr);

        WarehouseActivityLine.Validate("Qty. to Handle", WarehouseActivityLine."Qty. Outstanding");
        WarehouseActivityLine.Modify(true);

        RegistrationLine.SetRange("Activity Type", WarehouseActivityLine."Activity Type");
        RegistrationLine.SetRange("No.", WarehouseActivityLine."No.");
        RegistrationLine.SetRange("Whse. Document Line No.", WarehouseActivityLine."Whse. Document Line No.");
        RegistrationLine.SetRange("Item No.", WarehouseActivityLine."Item No.");
        RegistrationLine.SetRange("Variant Code", WarehouseActivityLine."Variant Code");
        RegistrationLine.SetRange("Action Type", RegistrationLine."Action Type"::Place);
        if not RegistrationLine.FindFirst() then
            Error(RegisterErr, NoMatchingPlaceLineErr);
        RegistrationLine.SetRange("Action Type");
        BETFNMDEPostDocumentsGlobal.RegisterPutAwayDocumentLine(RegistrationLine, false);

        MoveQuantityToAdjustmentBin(WarehouseActivityLine."Location Code", WarehouseActivityLine."Bin Code", WarehouseActivityLine."Item No.", WarehouseActivityLine."Variant Code", WarehouseActivityLine."Qty. Outstanding");
    end;

    procedure MoveQuantityToAdjustmentBin(LocationCode: Code[10]; FromBinCode: Code[20]; ItemNo: Code[20]; VariantCode: Code[10]; Quantity: Decimal)
    var
        BinContent: Record "Bin Content";
        Location: Record Location;
        WarehouseJournalLine: Record "Warehouse Journal Line";
        TempBETFNMDEProcess: Record "BET FN MDE Process" temporary;
        BETFNMDEPostDocuments: Codeunit "BET FN MDE Post Documents";
        WhseJnlRegisterLine: Codeunit "Whse. Jnl.-Register Line";
        InsufficientQuantityErr: Label 'Insufficient quantity on bin %1 for item %2, variant %3.', Comment = '%1 = bin, %2 = item, %3 = variant';
        PutAwayShortfallTxt: Label 'Put-away shortfall';
    begin
        if Quantity <= 0 then
            exit;

        BinContent.SetRange("Location Code", LocationCode);
        BinContent.SetRange("Bin Code", FromBinCode);
        BinContent.SetRange("Item No.", ItemNo);
        BinContent.SetRange("Variant Code", VariantCode);
        if not BinContent.FindFirst() then
            Error(InsufficientQuantityErr, FromBinCode, ItemNo, VariantCode);
        BinContent.CalcFields(Quantity);
        if BinContent.Quantity < Quantity then
            Error(InsufficientQuantityErr, FromBinCode, ItemNo, VariantCode);

        Location.Get(LocationCode);
        Location.TestField("Adjustment Bin Code");

        TempBETFNMDEProcess.Init();
        TempBETFNMDEProcess."Process Type" := TempBETFNMDEProcess."Process Type"::"Put-away from Receipt";
        TempBETFNMDEProcess."Location Code" := LocationCode;
        TempBETFNMDEProcess."Item No." := ItemNo;
        TempBETFNMDEProcess."Variant Code" := VariantCode;
        TempBETFNMDEProcess.Quantity := Quantity;
        BETFNMDEPostDocuments.FillWarehouseJournalLineFromMDEProcess(WarehouseJournalLine, TempBETFNMDEProcess, FromBinCode, Location."Adjustment Bin Code");
        WarehouseJournalLine.Validate("Entry Type", WarehouseJournalLine."Entry Type"::Movement);
        WarehouseJournalLine."Whse. Document No." :=
            CopyStr(Format(PutAwayShortfallTxt), 1, MaxStrLen(WarehouseJournalLine."Whse. Document No."));
        WarehouseJournalLine."User ID" := BETFNHelpersGeneral.ReturnUserId();
        WhseJnlRegisterLine.Run(WarehouseJournalLine);
    end;

    #endregion Fehlmengenbehandlung

    #region Fill MDE

    procedure CallResetQuantityToHandleInPickingDocument(WarehouseActivityHeader: Record "Warehouse Activity Header")
    begin
        ResetQuantityToHandleInPickingDocument(WarehouseActivityHeader);
    end;

    /// <summary>
    /// Sets quantity to handle to zero 
    /// </summary>
    /// <param name="WarehouseActivityHeader"></param>    
    local procedure ResetQuantityToHandleInPickingDocument(WarehouseActivityHeader: Record "Warehouse Activity Header")
    var
        WarehouseActivityLine: Record "Warehouse Activity Line";
    begin
        WarehouseActivityLine.Reset();
        WarehouseActivityLine.SetCurrentKey("Item No.", "Bin Code", "Location Code", "Action Type", "Variant Code", "Unit of Measure Code", "Breakbulk No.", "Activity Type", "Lot No.", "Serial No.", "Original Breakbulk", "Assemble to Order", "ATO Component");
        WarehouseActivityLine.SetRange("Activity Type", WarehouseActivityHeader.Type);
        WarehouseActivityLine.SetRange("No.", WarehouseActivityHeader."No.");

        if WarehouseActivityLine.FindSet(true) then
            repeat
                if WarehouseActivityLine."Qty. to Handle" <> 0 then begin
                    WarehouseActivityLine.Validate("Qty. to Handle", 0);
                    WarehouseActivityLine.Modify(true);
                end;
            until WarehouseActivityLine.Next() = 0;
    end;

    /// <summary>
    /// Fill quantity to handle in a warehouse activity document
    /// </summary>
    /// <param name="WarehouseActivityHeader"></param>
    /// <param name="TempBETFNMDEProcess">Temporary VAR Record "BET FN MDE Process".</param>
    /// <param name="CheckMDEProcess"></param>
    procedure FillQuantityToHandleOnWhseActivityDoc(WarehouseActivityHeader: Record "Warehouse Activity Header"; var TempBETFNMDEProcess: Record "BET FN MDE Process" temporary; CheckMDEProcess: Boolean)
    var
        BETFNMDEGeneralMgt: Codeunit "BET FN MDE General Mgt";
        WarehouseActionType: Enum "Warehouse Action Type";
    begin
        if CheckMDEProcess then
            BETFNMDEGeneralMgt.CheckMDEProcessContainer(TempBETFNMDEProcess);

        ResetQuantityToHandleInPickingDocument(WarehouseActivityHeader);

        //Menge zu verarbeiten f. Entnahme setzen
        SetQuantityToHandle(WarehouseActivityHeader, TempBETFNMDEProcess, WarehouseActionType::Take);

        //Menge zu verarbeiten für zugang setzen
        SetQuantityToHandle(WarehouseActivityHeader, TempBETFNMDEProcess, WarehouseActionType::Place);
    end;

    procedure CallSetQuantityToHandle(WarehouseActivityHeader: Record "Warehouse Activity Header"; TempBETFNMDEProcess: Record "BET FN MDE Process" temporary; WarehouseActionType: Enum "Warehouse Action Type")
    begin
        SetQuantityToHandle(WarehouseActivityHeader, TempBETFNMDEProcess, WarehouseActionType);
    end;

    /// <summary>
    /// Set Qty. to handle on warehouse activity line
    /// </summary>
    /// <param name="WarehouseActivityHeader">Warehouse activity header whose lines are updated.</param>
    /// <param name="TempBETFNMDEProcess">Temporary MDE process buffer that contains the scanned quantities.</param>
    /// <param name="WarehouseActionType">Warehouse action type to update.</param>
    local procedure SetQuantityToHandle(WarehouseActivityHeader: Record "Warehouse Activity Header"; TempBETFNMDEProcess: Record "BET FN MDE Process" temporary; WarehouseActionType: Enum "Warehouse Action Type")
    var
        TakeWarehouseActivityLine: Record "Warehouse Activity Line";
        WarehouseActivityLine: Record "Warehouse Activity Line";
        OpenQtyToHandle: Decimal;
        SkipUpdateQtyToHandle: Boolean;
        InternalProgrammingErr: Label 'Internal programming error';
        MissingQtyOutstandingErr: Label 'Insuffient Oustanding Qty. in Warehouse Activity Document"%1" for Item No. "%2", Variantcode "%3"', Comment = '%1 %2 %3';
    begin
        OpenQtyToHandle := TempBETFNMDEProcess.Quantity;

        WarehouseActivityLine.Reset();
        WarehouseActivityLine.SetCurrentKey("Item No.", "Bin Code", "Location Code", "Action Type", "Variant Code", "Unit of Measure Code", "Breakbulk No.", "Activity Type", "Lot No.", "Serial No.", "Original Breakbulk", "Assemble to Order", "ATO Component");
        WarehouseActivityLine.SetRange("Activity Type", WarehouseActivityHeader.Type);
        WarehouseActivityLine.SetRange("No.", WarehouseActivityHeader."No.");

        case WarehouseActionType of
            WarehouseActionType::" ":
                Error(InternalProgrammingErr);
            WarehouseActionType::Take:
                begin
                    if TempBETFNMDEProcess."Next Source Document Line No." <> 0 then begin
                        TempBETFNMDEProcess.TestField("Process Type", TempBETFNMDEProcess."Process Type"::"Multi Picking"); // im Multi Bereich muss je Zeile unterschiede werden
                        WarehouseActivityLine.SetRange("Line No.", TempBETFNMDEProcess."Next Source Document Line No.");
                    end;

                    WarehouseActivityLine.SetRange("Bin Code", TempBETFNMDEProcess."Bin Code");
                    WarehouseActivityLine.SetFilter("Action Type", '%1|%2', WarehouseActivityLine."Action Type"::Take, WarehouseActivityLine."Action Type"::" ");
                end;
            WarehouseActionType::Place:
                begin
                    if TempBETFNMDEProcess."Next Source Document Line No." <> 0 then begin
                        TempBETFNMDEProcess.TestField("Process Type", TempBETFNMDEProcess."Process Type"::"Multi Picking"); // im Multi Bereich muss je Zeile unterschiede werden
                        TakeWarehouseActivityLine.Get(TempBETFNMDEProcess."Source Document Type", TempBETFNMDEProcess."Source Document No.", TempBETFNMDEProcess."Next Source Document Line No.");
                        // die richtige Place Zeile zum richtigen Beleg holen (Bei Multi wichtig)
                        WarehouseActivityLine.SetRange("Whse. Document Type", TakeWarehouseActivityLine."Whse. Document Type");
                        WarehouseActivityLine.SetRange("Whse. Document No.", TakeWarehouseActivityLine."Whse. Document No.");
                        WarehouseActivityLine.SetRange("Whse. Document Line No.", TakeWarehouseActivityLine."Whse. Document Line No.");
                    end;

                    WarehouseActivityLine.SetFilter("Action Type", '%1|%2', WarehouseActivityLine."Action Type"::Place, WarehouseActivityLine."Action Type"::" ");
                end;
        end;

        WarehouseActivityLine.SetRange("Item No.", TempBETFNMDEProcess."Item No.");
        WarehouseActivityLine.SetRange("Variant Code", TempBETFNMDEProcess."Variant Code");

        WarehouseActivityLine.FindSet(true); // !!muss        
        repeat

            SkipUpdateQtyToHandle := (WarehouseActionType = WarehouseActionType::Place) and (WarehouseActivityLine."Action Type" = WarehouseActivityLine."Action Type"::" ");
            if SkipUpdateQtyToHandle then
                OpenQtyToHandle := 0
            else begin
                if WarehouseActivityLine."Qty. Outstanding" >= OpenQtyToHandle then begin
                    WarehouseActivityLine.Validate("Qty. to Handle", OpenQtyToHandle);
                    OpenQtyToHandle := 0;
                end else begin
                    WarehouseActivityLine.Validate("Qty. to Handle", WarehouseActivityLine."Qty. Outstanding");
                    OpenQtyToHandle := OpenQtyToHandle - WarehouseActivityLine."Qty. Outstanding";
                end;
                CreatePackageLineForMDEPickScan(TempBETFNMDEProcess, WarehouseActivityLine, WarehouseActivityHeader, false);

                WarehouseActivityLine.Modify();
            end;
        until (WarehouseActivityLine.Next() = 0) or (OpenQtyToHandle = 0);

        if OpenQtyToHandle <> 0 then
            Error(MissingQtyOutstandingErr, WarehouseActivityHeader."No.", TempBETFNMDEProcess."Item No.", TempBETFNMDEProcess."Variant Code");
    end;

    internal procedure PrepareResolvedPickingLines(var WarehouseActivityHeader: Record "Warehouse Activity Header"; var TempBETFNMDEProcess: Record "BET FN MDE Process" temporary)
    var
        TakeLine: Record "Warehouse Activity Line";
        PlaceLine: Record "Warehouse Activity Line";
        TempTakeLines: Record "Warehouse Activity Line" temporary;
        TempPlaceLines: Record "Warehouse Activity Line" temporary;
        RemainingQuantity: Decimal;
        TakeQuantity: Decimal;
        RemainingBaseQuantity: Decimal;
        PlaceBaseQuantity: Decimal;
        TotalQuantity: Decimal;
        MissingQuantityErr: Label 'Picking %1 cannot allocate quantity %2 of item %3, variant %4, serial %5, lot %6 in bin %7. Check the open pick lines and their tracking.', Comment = '%1 = pick, %2 = quantity, %3 = item, %4 = variant, %5 = serial, %6 = lot, %7 = bin';
        MissingPlaceErr: Label 'Picking %1 has no matching Place quantity for shipment %2, line %3. Check the Take and Place origin and tracking before scanning again.', Comment = '%1 = pick, %2 = shipment, %3 = shipment line';
    begin
        ResetQuantityToHandleInPickingDocument(WarehouseActivityHeader);
        TakeLine.ReadIsolation(IsolationLevel::UpdLock);
        TakeLine.SetRange("Activity Type", WarehouseActivityHeader.Type);
        TakeLine.SetRange("No.", WarehouseActivityHeader."No.");
        TakeLine.SetRange("Location Code", TempBETFNMDEProcess."Location Code");
        TakeLine.SetRange("Bin Code", TempBETFNMDEProcess."Bin Code");
        TakeLine.SetRange("Item No.", TempBETFNMDEProcess."Item No.");
        TakeLine.SetRange("Variant Code", TempBETFNMDEProcess."Variant Code");
        TakeLine.SetFilter("Action Type", '%1|%2', TakeLine."Action Type"::Take, TakeLine."Action Type"::" ");
        TakeLine.SetFilter("Qty. Outstanding (Base)", '>0');
        TakeLine.SetFilter("Serial No.", '%1|%2', '', TempBETFNMDEProcess."Serial No.");
        TakeLine.SetFilter("Lot No.", '%1|%2', '', TempBETFNMDEProcess."Lot No.");
        if TempBETFNMDEProcess."Process Type" = TempBETFNMDEProcess."Process Type"::"Multi Picking" then
            TakeLine.SetRange("Line No.", TempBETFNMDEProcess."Next Source Document Line No.");
        if TakeLine.FindSet() then
            repeat
                TempTakeLines := TakeLine;
                TempTakeLines.Insert(false, true);
            until TakeLine.Next() = 0;
        RemainingQuantity := TempBETFNMDEProcess.Quantity;
        if TempTakeLines.FindSet() then
            repeat
                TakeLine.GetBySystemId(TempTakeLines.SystemId);
                TakeQuantity := RemainingQuantity;
                if TempBETFNMDEProcess."Serial No." <> '' then
                    TakeQuantity := 1 / TakeLine."Qty. per Unit of Measure";
                if TakeQuantity > TakeLine."Qty. Outstanding" then
                    TakeQuantity := TakeLine."Qty. Outstanding";
                PreparePickingPortion(TakeLine, TempBETFNMDEProcess, TakeQuantity);
                RemainingBaseQuantity := TakeLine."Qty. to Handle (Base)";
                if TakeLine."Action Type" = TakeLine."Action Type"::Take then begin
                    TempPlaceLines.Reset();
                    TempPlaceLines.DeleteAll();
                    PlaceLine.Reset();
                    PlaceLine.ReadIsolation(IsolationLevel::UpdLock);
                    PlaceLine.SetRange("Activity Type", TakeLine."Activity Type");
                    PlaceLine.SetRange("No.", TakeLine."No.");
                    PlaceLine.SetRange("Action Type", PlaceLine."Action Type"::Place);
                    PlaceLine.SetRange("Location Code", TakeLine."Location Code");
                    PlaceLine.SetRange("Item No.", TakeLine."Item No.");
                    PlaceLine.SetRange("Variant Code", TakeLine."Variant Code");
                    PlaceLine.SetRange("Whse. Document Type", TakeLine."Whse. Document Type");
                    PlaceLine.SetRange("Whse. Document No.", TakeLine."Whse. Document No.");
                    PlaceLine.SetRange("Whse. Document Line No.", TakeLine."Whse. Document Line No.");
                    PlaceLine.SetSourceFilter(TakeLine."Source Type", TakeLine."Source Subtype", TakeLine."Source No.", TakeLine."Source Line No.", TakeLine."Source Subline No.", false);
                    PlaceLine.SetRange("Assemble to Order", TakeLine."Assemble to Order");
                    PlaceLine.SetRange("Breakbulk No.", TakeLine."Breakbulk No.");
                    PlaceLine.SetFilter("Qty. Outstanding (Base)", '>0');
                    PlaceLine.SetRange("Qty. to Handle (Base)", 0);
                    PlaceLine.SetFilter("Serial No.", '%1|%2', '', TempBETFNMDEProcess."Serial No.");
                    PlaceLine.SetFilter("Lot No.", '%1|%2', '', TempBETFNMDEProcess."Lot No.");
                    if PlaceLine.FindSet() then
                        repeat
                            TempPlaceLines := PlaceLine;
                            TempPlaceLines.Insert(false, true);
                        until PlaceLine.Next() = 0;
                    if TempPlaceLines.FindSet() then
                        repeat
                            PlaceLine.GetBySystemId(TempPlaceLines.SystemId);
                            PlaceBaseQuantity := RemainingBaseQuantity;
                            if PlaceBaseQuantity > PlaceLine."Qty. Outstanding (Base)" then
                                PlaceBaseQuantity := PlaceLine."Qty. Outstanding (Base)";
                            PreparePickingPortion(PlaceLine, TempBETFNMDEProcess, PlaceBaseQuantity / PlaceLine."Qty. per Unit of Measure");
                            RemainingBaseQuantity -= PlaceLine."Qty. to Handle (Base)";
                        until (TempPlaceLines.Next() = 0) or (RemainingBaseQuantity = 0);
                    if RemainingBaseQuantity <> 0 then
                        Error(MissingPlaceErr, WarehouseActivityHeader."No.", TakeLine."Whse. Document No.", TakeLine."Whse. Document Line No.");
                end;
                CreatePackageLineForMDEPickScan(TempBETFNMDEProcess, TakeLine, WarehouseActivityHeader, true);
                TotalQuantity += TakeLine."Qty. to Handle";
                if TempBETFNMDEProcess."Serial No." <> '' then
                    RemainingQuantity := 0
                else
                    RemainingQuantity -= TakeLine."Qty. to Handle";
            until (TempTakeLines.Next() = 0) or (RemainingQuantity = 0);
        if RemainingQuantity <> 0 then
            Error(MissingQuantityErr, WarehouseActivityHeader."No.", TempBETFNMDEProcess.Quantity, TempBETFNMDEProcess."Item No.", TempBETFNMDEProcess."Variant Code", TempBETFNMDEProcess."Serial No.", TempBETFNMDEProcess."Lot No.", TempBETFNMDEProcess."Bin Code");
        TempBETFNMDEProcess.Quantity := TotalQuantity;
    end;

    local procedure PreparePickingPortion(var ActivityLine: Record "Warehouse Activity Line"; ScanResult: Record "BET FN MDE Process" temporary; QuantityToHandle: Decimal)
    var
        RemainderLine: Record "Warehouse Activity Line";
        OriginalBinCode: Code[20];
        TrackingErr: Label 'Picking %1, line %2 cannot use serial %3, lot %4. Check its existing tracking and handled quantity before scanning again.', Comment = '%1 = pick, %2 = line, %3 = serial, %4 = lot';
    begin
        if QuantityToHandle <= 0 then
            Error(TrackingErr, ActivityLine."No.", ActivityLine."Line No.", ScanResult."Serial No.", ScanResult."Lot No.");
        if ActivityLine."Serial No." <> '' then
            if ActivityLine."Serial No." <> ScanResult."Serial No." then
                Error(TrackingErr, ActivityLine."No.", ActivityLine."Line No.", ScanResult."Serial No.", ScanResult."Lot No.");
        if ActivityLine."Lot No." <> '' then
            if ActivityLine."Lot No." <> ScanResult."Lot No." then
                Error(TrackingErr, ActivityLine."No.", ActivityLine."Line No.", ScanResult."Serial No.", ScanResult."Lot No.");
        OriginalBinCode := ActivityLine."Bin Code";
        ActivityLine.Validate("Qty. to Handle", QuantityToHandle);
        if ActivityLine."Qty. to Handle (Base)" <> ActivityLine."Qty. Outstanding (Base)" then begin
            ActivityLine.SplitLine(ActivityLine, RemainderLine);
            RemainderLine.Validate("Qty. to Handle", 0);
            if RemainderLine."Bin Code" = '' then
                if OriginalBinCode <> '' then
                    RemainderLine.Validate("Bin Code", OriginalBinCode);
            RemainderLine.Modify(true);
        end;
        if ScanResult."Serial No." <> '' then begin
            if ActivityLine."Qty. (Base)" <> 1 then
                Error(TrackingErr, ActivityLine."No.", ActivityLine."Line No.", ScanResult."Serial No.", ScanResult."Lot No.");
            ActivityLine.Validate("Serial No.", ScanResult."Serial No.");
        end;
        if ActivityLine."Lot No." <> '' then
            if ActivityLine."Lot No." <> ScanResult."Lot No." then
                Error(TrackingErr, ActivityLine."No.", ActivityLine."Line No.", ScanResult."Serial No.", ScanResult."Lot No.");
        if ScanResult."Lot No." <> '' then
            ActivityLine.Validate("Lot No.", ScanResult."Lot No.");
        ActivityLine.Modify(true);
    end;

    local procedure CreatePackageLineForMDEPickScan(var TempBETFNMDEProcess: Record "BET FN MDE Process" temporary; var WarehouseActivityLine: Record "Warehouse Activity Line"; var WarehouseActivityHeader: Record "Warehouse Activity Header"; UseResolvedIdentity: Boolean)
    var
        BETFNPackageHeader: Record "BET FN Package Header";
        PackageLine: Record "BET FN Package Line";
        WarehouseSetup: Record "BET FN BE Warehouse Setup";
        Item: Record Item;
        WarehouseShipmentLine: Record "Warehouse Shipment Line";
        BETFNGeneralScanMgt: Codeunit "BET FN General Scan Mgt";
        IsHandled: Boolean;
        SequenceNameTok: Label 'BET FN MDE Picking Package Line', Locked = true;
    begin
        OnBeforeCreatePackageLineForMDEPickScan(TempBETFNMDEProcess, WarehouseActivityLine, WarehouseActivityHeader, IsHandled);
        if IsHandled then
            exit;

        case WarehouseActivityLine."Action Type" of
            WarehouseActivityLine."Action Type"::Take, WarehouseActivityLine."Action Type"::" ":
                begin
                    // Paketzeile erstellen (genauer!!)...
                    BETFNPackageHeader.Get(TempBETFNMDEProcess."Curr. Package to Pick in");
                    Clear(IsHandled);
                    OnBeforeTestWarehouseActivityNo(WarehouseActivityHeader, TempBETFNMDEProcess, BETFNPackageHeader, WarehouseActivityLine, IsHandled);
                    if not IsHandled then
                        BETFNPackageHeader.TestField("Warehouse Activity No.", WarehouseActivityHeader."No.");
                    case WarehouseActivityHeader."BET FN Picking Type" of
                        WarehouseActivityHeader."BET FN Picking Type"::"One Item Order":
                            // Da in ein Container (=Paket) gescannt wird, muss der Wechsel stattfinden
                            if BETFNPackageHeader."Shipment No." <> WarehouseActivityLine."Whse. Document No." then begin
                                BETFNPackageHeader.ReadIsolation(IsolationLevel::UpdLock);
                                BETFNPackageHeader.Get(TempBETFNMDEProcess."Curr. Package to Pick in");
                                BETFNPackageHeader."Shipment No." := WarehouseActivityLine."Whse. Document No.";
                                BETFNPackageHeader.Modify();
                            end;
                        else begin
                            Clear(IsHandled);
                            OnBeforeTestWarehouseShipmentNo(WarehouseActivityHeader, TempBETFNMDEProcess, BETFNPackageHeader, WarehouseActivityLine, IsHandled);
                            if not IsHandled then
                                BETFNPackageHeader.TestField("Shipment No.", WarehouseActivityLine."Whse. Document No.");
                        end;
                    end;

                    //Paket erstellen
                    IsHandled := false;
                    OnCreatePackageLineForMDEPickScanOnBeforeScannEANToPackage(TempBETFNMDEProcess, WarehouseActivityLine, BETFNPackageHeader, IsHandled);
                    if IsHandled then
                        exit;

                    if UseResolvedIdentity then begin
                        WarehouseShipmentLine.Get(WarehouseActivityLine."Whse. Document No.", WarehouseActivityLine."Whse. Document Line No.");
                        Item.Get(WarehouseActivityLine."Item No.");
                        if not NumberSequence.Exists(SequenceNameTok, true) then begin
                            WarehouseSetup.ReadIsolation(IsolationLevel::UpdLock);
                            WarehouseSetup.Get();
                            if not NumberSequence.Exists(SequenceNameTok, true) then
                                NumberSequence.Insert(SequenceNameTok, 1, 1, true);
                        end;
                        repeat
                            PackageLine."Line No." := NumberSequence.Next(SequenceNameTok, true);
                        until not PackageLine.Get(BETFNPackageHeader."No.", PackageLine."Line No.");
                        PackageLine.Init();
                        PackageLine."Document No." := BETFNPackageHeader."No.";
                        PackageLine."Shipment No." := WarehouseShipmentLine."No.";
                        PackageLine."Shipment Line No." := WarehouseShipmentLine."Line No.";
                        PackageLine."Item No." := WarehouseActivityLine."Item No.";
                        PackageLine."Variant Code" := WarehouseActivityLine."Variant Code";
                        PackageLine."Item No. 2" := WarehouseShipmentLine."BET FN Item No 2";
                        PackageLine.Colour := TempBETFNMDEProcess.Colour;
                        PackageLine."Size Run" := TempBETFNMDEProcess."Size Run";
                        PackageLine.Size := TempBETFNMDEProcess.Size;
                        PackageLine."Sequence Size" := WarehouseShipmentLine."BET FN Size Sequence";
                        PackageLine."Identification Nos Type Enum" := Item."BET FN Ident Nos Type Enum";
                        if TempBETFNMDEProcess.GTIN <> '' then
                            PackageLine."Identification Nos Type Enum" := PackageLine."Identification Nos Type Enum"::GTIN;
                        PackageLine."GTIN Code" := TempBETFNMDEProcess.GTIN;
                        PackageLine."Serial No." := TempBETFNMDEProcess."Serial No.";
                        PackageLine."Lot No." := TempBETFNMDEProcess."Lot No.";
                        PackageLine.Quantity := WarehouseActivityLine."Qty. to Handle (Base)" / WarehouseShipmentLine."Qty. per Unit of Measure";
                        PackageLine."Location Code" := WarehouseActivityLine."Location Code";
                        PackageLine."Source Type" := WarehouseActivityLine."Source Type";
                        PackageLine."Source Subtype" := WarehouseActivityLine."Source Subtype";
                        PackageLine."Source No." := WarehouseActivityLine."Source No.";
                        PackageLine."Source Line No." := WarehouseActivityLine."Source Line No.";
                        PackageLine."Source Document" := WarehouseActivityLine."Source Document";
                        PackageLine.Insert(true);
                    end else
                        BETFNGeneralScanMgt.ScannEANToPackage(BETFNPackageHeader, TempBETFNMDEProcess.Barcode, WarehouseActivityLine."Qty. to Handle");
                end;
        end;
    end;

    /// <summary>
    /// Clear Next Picking Fields
    /// </summary>
    /// <param name="BETFNMDEProcess"></param>
    procedure ClearNextForPickFieldsOnMDEProcessContainer(var BETFNMDEProcess: Record "BET FN MDE Process" temporary)
    begin
        BETFNMDEProcess."Next Item No For Pick" := '';
        BETFNMDEProcess."Next Variant For Pick" := '';
        BETFNMDEProcess."Next EAN For Pick" := '';
        BETFNMDEProcess."Next Item Descr. For Pick" := '';
        BETFNMDEProcess."Next Bin Code For Pick" := '';
        BETFNMDEProcess."Next Quantity For Pick" := 0;

        BETFNMDEProcess."Next Scan Information 1" := '';
        BETFNMDEProcess."Next Scan Information 2" := '';
        BETFNMDEProcess."Next Scan Information 3" := '';
        BETFNMDEProcess."Next Scan Information 4" := '';
        BETFNMDEProcess."Next Scan Information 5" := '';
    end;

    /// <summary>
    /// Fill Next Picking Fields from currenty warehouse activity line
    /// </summary>
    /// <param name="TempBETFNMDEProcess"></param>
    /// <param name="TempWarehouseActivityLine">Temporary Record "Warehouse Activity Line".</param>
    procedure FillNextForPickFieldsMDEProcessFromWhseActivityLine(var TempBETFNMDEProcess: Record "BET FN MDE Process" temporary; TempWarehouseActivityLine: Record "Warehouse Activity Line" temporary)
    var
        Bin: Record Bin;
        Item: Record Item;
        ItemVariant: Record "Item Variant";
        BETFNMDEGeneralMgt: Codeunit "BET FN MDE General Mgt";
        Barcode: Code[20];
        BarcodeType: Enum "BET FN Barcode Type";
        FourPlaceHolderTextLbl: Label '%1 | %2 | %3 | %4', Comment = '%1 %2 %3 %4';
        OnePlaceHolderTextLbl: Label '%1', Comment = '%1';
        FillNextTextArray1: array[5] of Text;
        FillNextTextArray2: array[5] of Text;
        NextText1: Text;
        NextText2: Text;
    begin
        TempBETFNMDEProcess."Location Code" := TempWarehouseActivityLine."Location Code";
        TempBETFNMDEProcess."Next Item No For Pick" := TempWarehouseActivityLine."Item No.";
        TempBETFNMDEProcess."Next Variant For Pick" := TempWarehouseActivityLine."Variant Code";
        Item.Get(TempBETFNMDEProcess."Next Item No For Pick");
        if TempBETFNMDEProcess."Next Variant For Pick" <> '' then begin
            ItemVariant.Get(TempBETFNMDEProcess."Next Item No For Pick", TempBETFNMDEProcess."Next Variant For Pick");
            ItemVariant.CalcFields("BET FN Colour Description");
            BETFNMDEGeneralMgt.GetBarcodeFromItemVariant2(ItemVariant, Barcode, BarcodeType);
        end;
        TempBETFNMDEProcess."Next EAN For Pick" := Barcode;
        TempBETFNMDEProcess."Next Item Descr. For Pick" := CopyStr(Item.Description
                                                    + ' ' + ItemVariant."BET FN Colour"
                                                    + ' ' + ItemVariant."BET FN Colour Description"
                                                    + ' ' + ItemVariant."BET FN Size Run"
                                                    + ' ' + ItemVariant."BET FN Size", 1, MaxStrLen(TempBETFNMDEProcess."Next Item Descr. For Pick"));
        TempBETFNMDEProcess."Next Bin Code For Pick" := TempWarehouseActivityLine."Bin Code";

        if not Bin.Get(CopyStr(TempBETFNMDEProcess."Location Code", 1, MaxStrLen(Bin."Location Code")), TempBETFNMDEProcess."Next Bin Code For Pick") then
            Clear(Bin);
        if Bin.Description <> '' then
            TempBETFNMDEProcess."Next Bin Description For Pick" := Bin.Description
        else
            TempBETFNMDEProcess."Next Bin Description For Pick" := TempBETFNMDEProcess."Next Bin Code For Pick";
        TempBETFNMDEProcess."Next Quantity For Pick" := TempWarehouseActivityLine."Qty. Outstanding";

        Clear(NextText1);
        Clear(NextText2);

        Clear(FillNextTextArray1);
        Clear(FillNextTextArray2);
        Clear(FillNextTextArray2);

        TempWarehouseActivityLine.CalcFields("BET FN Colour Description");

        // next Scan Info 1
        // Standard, Abweichungen können je Prozess definiert werden
        // Konstanten %1, %2, %3, %4 mit Werten befüllen
        NextText1 := FourPlaceHolderTextLbl;
        FillNextTextArray1[1] := TempWarehouseActivityLine."Bin Code";
        FillNextTextArray1[2] := TempWarehouseActivityLine."BET FN GTIN Code";
        FillNextTextArray1[3] := TempWarehouseActivityLine."BET FN Picking Container No";
        FillNextTextArray1[4] := Format(TempWarehouseActivityLine."Qty. Outstanding") + 'x';
        FillNextTextArray1[5] := '';

        // Next Scan Info 2
        // Standard, Abweichungen können je Prozess definiert werden
        // Konstanten %1, %2, %3, %4 mit Werten befüllen
        NextText2 := FourPlaceHolderTextLbl;
        FillNextTextArray2[1] := TempWarehouseActivityLine."Item No.";
        FillNextTextArray2[2] := TempWarehouseActivityLine."BET FN Colour" + '(' + TempWarehouseActivityLine."BET FN Colour Description" + ')';
        FillNextTextArray2[3] := TempWarehouseActivityLine."BET FN Size Run";
        FillNextTextArray2[4] := TempWarehouseActivityLine."BET FN Size";
        FillNextTextArray2[5] := '';

        // Abweichgungen im Prozess...
        case TempBETFNMDEProcess."Process Type" of
            TempBETFNMDEProcess."Process Type"::"One Item Picking":
                begin
                    NextText1 := FourPlaceHolderTextLbl;
                    FillNextTextArray1[1] := TempWarehouseActivityLine."BET FN Picking Container No";
                    FillNextTextArray1[2] := TempWarehouseActivityLine."Bin Code";
                    FillNextTextArray1[3] := TempWarehouseActivityLine."BET FN GTIN Code";
                    FillNextTextArray1[4] := Format(TempWarehouseActivityLine."Qty. Outstanding") + 'x';
                    FillNextTextArray1[5] := '';
                end;
        end;

        OnFillNextForPickFieldsMDEProcFromWhseActivLineAfterFillArrays(TempBETFNMDEProcess, TempWarehouseActivityLine, Item, ItemVariant, Bin, FillNextTextArray1, FillNextTextArray2);

        TempBETFNMDEProcess."Next Scan Information 1" := StrSubstNo(NextText1,
                                                              FillNextTextArray1[1],
                                                              FillNextTextArray1[2],
                                                              FillNextTextArray1[3],
                                                              FillNextTextArray1[4],
                                                              FillNextTextArray1[5]
                                                              );

        TempBETFNMDEProcess."Next Scan Information 2" := StrSubstNo(NextText2,
                                                              FillNextTextArray2[1],
                                                              FillNextTextArray2[2],
                                                              FillNextTextArray2[3],
                                                              FillNextTextArray2[4],
                                                              FillNextTextArray2[5]
                                                              );


        TempBETFNMDEProcess."Next Scan Information 3" := StrSubstNo(OnePlaceHolderTextLbl
                                                              , TempWarehouseActivityLine.Description);
        TempBETFNMDEProcess."Next Scan Information 4" := TempWarehouseActivityLine."BET FN GTIN Code";
        TempBETFNMDEProcess."Next Scan Information 5" := CopyStr(TempWarehouseActivityLine."Serial No." + ' | ' + TempWarehouseActivityLine."Lot No.", 1, MaxStrLen(TempBETFNMDEProcess."Next Scan Information 5"));

        if TempBETFNMDEProcess."Process Type" in [TempBETFNMDEProcess."Process Type"::"Multi Picking"] then begin
            TempBETFNMDEProcess."Next Source Document Line No." := TempWarehouseActivityLine."Line No.";
            TempBETFNMDEProcess."Curr. Package to Pick in" := TempWarehouseActivityLine."BET FN Picking Container No"; // wird Paket erstellt, um später umpacken im Versand zu vereinfachen
            TempBETFNMDEProcess."Whse. Shipment No." := TempWarehouseActivityLine."Whse. Document No."; // für Multi wichtig
            TempBETFNMDEProcess."Next Container No. For Pick" := TempWarehouseActivityLine."BET FN Picking Container No";
            GetContainerPicture(TempBETFNMDEProcess);
        end;

        if TempBETFNMDEProcess."Process Type" in [TempBETFNMDEProcess."Process Type"::"One Item Picking"] then begin
            TempBETFNMDEProcess."Curr. Package to Pick in" := TempWarehouseActivityLine."BET FN Picking Container No"; // wird Paket erstellt, um später umpacken im Versand zu vereinfachen
            TempBETFNMDEProcess."Next Container No. For Pick" := TempWarehouseActivityLine."BET FN Picking Container No";
            GetContainerPicture(TempBETFNMDEProcess);
        end;

        OnAfterFillNextForPickFieldsMDEProcessFromWhseActivityLine(TempBETFNMDEProcess, TempWarehouseActivityLine, Item, ItemVariant, Bin);
    end;

    /// <summary>
    /// Get next warehouse activity line to pick
    /// </summary>
    /// <param name="TempBETFNMDEProcess"></param>
    /// <param name="TempWarehouseActivityLine"></param>
    /// <returns>true, if next picking line was found, false if not</returns>
    procedure GetNextWhseActivityLineForPicking(var TempBETFNMDEProcess: Record "BET FN MDE Process" temporary; var TempWarehouseActivityLine: Record "Warehouse Activity Line" temporary): Boolean
    var
        WarehouseActivityHeader: Record "Warehouse Activity Header";
        WarehouseActivityLine: Record "Warehouse Activity Line";
        Location: Record Location;
        IsHandled: Boolean;
    begin
        OnBeforeGetNextWhseActLineForPicking(TempBETFNMDEProcess, TempWarehouseActivityLine, IsHandled);
        if IsHandled then
            exit;
        if not (TempBETFNMDEProcess."Process Type" in [TempBETFNMDEProcess."Process Type"::Picking, TempBETFNMDEProcess."Process Type"::"Multi Picking", TempBETFNMDEProcess."Process Type"::"One Item Picking"]) then
            exit(false);

        if TempBETFNMDEProcess."Source Table" <> Database::"Warehouse Activity Header" then
            exit(false);

        WarehouseActivityHeader.Get(TempBETFNMDEProcess."Source Document Type", TempBETFNMDEProcess."Source Document No.");
        if WarehouseActivityHeader.Type <> WarehouseActivityHeader.Type::Pick then
            exit(false);

        if not Location.Get(WarehouseActivityHeader."Location Code") then
            Clear(Location);
        // Bei EInzel Kommissionierung / und Ein Artikel die EANs je Stellplatz
        Clear(TempWarehouseActivityLine);
        TempWarehouseActivityLine.Reset();
        TempWarehouseActivityLine.DeleteAll();
        WarehouseActivityLine.Reset();

        IsHandled := false;
        OnGetNextWhseActivityLineForPickingBeforeSetCurrKey(WarehouseActivityHeader, WarehouseActivityLine, TempBETFNMDEProcess, Location, IsHandled);
        if not IsHandled then begin
            WarehouseActivityLine.SetCurrentKey("Activity Type", "No.", "Sorting Sequence No."); // Wird im Kommbeleg bereits bestimmt!
            WarehouseActivityLine.SetAscending("Sorting Sequence No.", false); // Laut Definition am Lagerplatz muss die mit der höchsten Prio angezeigt werden
        end;
        WarehouseActivityLine.SetRange("Activity Type", WarehouseActivityHeader.Type);
        WarehouseActivityLine.SetRange("No.", WarehouseActivityHeader."No.");
        WarehouseActivityLine.SetFilter("Action Type", '%1|%2', WarehouseActivityLine."Action Type"::Take, WarehouseActivityLine."Action Type"::" ");
        if TempBETFNMDEProcess."Process Type" in [TempBETFNMDEProcess."Process Type"::Picking, TempBETFNMDEProcess."Process Type"::"Multi Picking", TempBETFNMDEProcess."Process Type"::"One Item Picking"] then
            WarehouseActivityLine.SetFilter("Qty. Outstanding (Base)", '>0');
        if Location."Bin Mandatory" then
            WarehouseActivityLine.SetFilter("Bin Code", '<>%1', '');
        if WarehouseActivityLine.FindFirst() then begin

            IsHandled := false;
            OnBeforeWhseActivLineFind_GetNextWhseActLine(WarehouseActivityLine, TempBETFNMDEProcess, IsHandled);
            if IsHandled then
                exit;

            if WarehouseActivityHeader."BET FN Picking Type" = WarehouseActivityHeader."BET FN Picking Type"::"Multi Order" then begin
                TempWarehouseActivityLine := WarehouseActivityLine;
                exit(true);
            end;

            // SKU auf einem Stellplatz sammeln, damit alle Mengen angezeigt werden können!
            WarehouseActivityLine.SetRange("Item No.", WarehouseActivityLine."Item No.");
            WarehouseActivityLine.SetRange("Variant Code", WarehouseActivityLine."Variant Code");
            WarehouseActivityLine.SetRange("Bin Code", WarehouseActivityLine."Bin Code");
            if TempBETFNMDEProcess."Process Type" in [TempBETFNMDEProcess."Process Type"::Picking, TempBETFNMDEProcess."Process Type"::"One Item Picking"] then begin
                WarehouseActivityLine.SetRange("Serial No.", WarehouseActivityLine."Serial No.");
                WarehouseActivityLine.SetRange("Lot No.", WarehouseActivityLine."Lot No.");
                WarehouseActivityLine.SetRange("Unit of Measure Code", WarehouseActivityLine."Unit of Measure Code");
            end;
            WarehouseActivityLine.CalcSums(Quantity, "Qty. Outstanding");
            TempWarehouseActivityLine := WarehouseActivityLine;
            exit(true);
        end else
            exit(false);
    end;

    /// <summary>
    /// Check scanned barcode is in currenty warehouse activity line
    /// </summary>
    /// <param name="BETFNMDEProcess"></param>
    /// <param name="ShowError"></param>
    /// <param name="ErrorText"></param>
    /// <returns>true, if barcode matches with warehouse activity line, false if not</returns>
    procedure CheckBarcodeInWhsActLine(BETFNMDEProcess: Record "BET FN MDE Process"; ShowError: Boolean; var ErrorText: Text): Boolean
    var
        WarehouseActivityLine: Record "Warehouse Activity Line";
        IsHandled: Boolean;
        BarcodeNotInStorageErr: Label 'The Barcode %1 is not in the storage bin %2.', Comment = '%1 %2';
        BarcodeNotInStorageTxt: Label 'The Barcode %1 is not in the storage bin %2.', Comment = '%1 %2';
        WrongBarcodeErr: Label 'The Barcode %1 isn''t assigned to the current Picking Document.', Comment = '%1';
        WrongBarcodeTxt: Label 'The Barcode %1 isn''t assigned to the current Picking Document.', Comment = '%1';
    begin
        //Prüfung ob gescannter Barcode in Whse. Act. Line vorhanden ist,
        //da ansonsten "eine kryptische Fehlermeldung erscheint
        WarehouseActivityLine.Reset();
        IsHandled := false;
        OnCheckBarcodeInWhsActLineBeforeSetCurrKey(BETFNMDEProcess, WarehouseActivityLine, IsHandled);
        if not IsHandled then begin
            WarehouseActivityLine.SetCurrentKey("Activity Type", "No.", "Sorting Sequence No."); // Wird im Kommbeleg bereits bestimmt!!
            WarehouseActivityLine.SetAscending("Sorting Sequence No.", false); // Laut Definition am Lagerplatz muss die mit der höchsten Prio angezeigt werden
        end;
        WarehouseActivityLine.SetRange("Activity Type", BETFNMDEProcess."Source Document Type");
        WarehouseActivityLine.SetRange("No.", BETFNMDEProcess."Source Document No.");
        WarehouseActivityLine.SetFilter("Action Type", '%1|%2', WarehouseActivityLine."Action Type"::Take, WarehouseActivityLine."Action Type"::" ");
        WarehouseActivityLine.SetRange("Item No.", BETFNMDEProcess."Item No.");
        WarehouseActivityLine.SetRange("Variant Code", BETFNMDEProcess."Variant Code");
        if WarehouseActivityLine.IsEmpty() then begin
            if ShowError then
                Error(WrongBarcodeErr, BETFNMDEProcess.Barcode);
            ErrorText := StrSubstNo(WrongBarcodeTxt, BETFNMDEProcess.Barcode);
            exit(false);
        end;

        WarehouseActivityLine.SetFilter("Bin Code", BETFNMDEProcess."Bin Code");
        if WarehouseActivityLine.IsEmpty() then begin
            if ShowError then
                Error(BarcodeNotInStorageErr, BETFNMDEProcess.Barcode, BETFNMDEProcess."Bin Code");
            ErrorText := StrSubstNo(BarcodeNotInStorageTxt, BETFNMDEProcess.Barcode, BETFNMDEProcess."Bin Code");
            exit(false);
        end;

        exit(true);
    end;

    /// <summary>
    /// Calculates total quantity and scanned quantity of warehouse activity document
    /// </summary>
    /// <param name="WarehouseActivityHeader"></param>
    /// <param name="TotalQty"></param>
    /// <param name="ScanQty"></param>
    procedure GetScanQuantitiesFromWarehouseActivity(WarehouseActivityHeader: Record "Warehouse Activity Header"; var TotalQty: Decimal; var ScanQty: Decimal)
    var
        BETFNGetQtyFromRegWhseActivLn: Query "BET FN GetQtyFrmRegWhseActivLn";
    begin
        if WarehouseActivityHeader."No." = '' then
            exit; // MDE ruft initial mit leer auf oder wenn nix ausgewählt wurde

        WarehouseActivityHeader.TestField("No.");
        WarehouseActivityHeader.CalcFields("BET FN Total Qty Outstd Take");

        Clear(BETFNGetQtyFromRegWhseActivLn);
        BETFNGetQtyFromRegWhseActivLn.SetRange(Whse_Activity_No, WarehouseActivityHeader."No.");
        BETFNGetQtyFromRegWhseActivLn.SetRange(Type, WarehouseActivityHeader.Type);
        if BETFNGetQtyFromRegWhseActivLn.Open() then
            BETFNGetQtyFromRegWhseActivLn.Read();

        TotalQty := WarehouseActivityHeader."BET FN Total Qty Outstd Take" + BETFNGetQtyFromRegWhseActivLn.Sum_Quantity;
        ScanQty := BETFNGetQtyFromRegWhseActivLn.Sum_Quantity;
    end;

    /// <summary>
    /// Get next warehouse activity line to pick
    /// </summary>
    /// <param name="TempBETFNMDEProcess"></param>
    procedure GetNextWarehouseActitvityLine(var TempBETFNMDEProcess: Record "BET FN MDE Process" temporary)
    var
        ModifyWarehouseActivityLine: Record "Warehouse Activity Line";
        TempWarehouseActivityLine: Record "Warehouse Activity Line" temporary;
        WarehouseActivityLine: Record "Warehouse Activity Line";
        NextSortNo: Integer;
        IsHandled: Boolean;
    begin
        IsHandled := false;
        OnBeforeGetNextWarehouseActitvityLine(TempBETFNMDEProcess, IsHandled);
        if IsHandled then
            exit;
        //aktuelle Zeile soll übersprungen werden
        //1. Schritt aktuelle Zeile holen

        //1.1 letzte Sortierung holen
        WarehouseActivityLine.Reset();
        WarehouseActivityLine.SetCurrentKey("Activity Type", "No.", "Sorting Sequence No.");
        WarehouseActivityLine.SetRange("Activity Type", TempBETFNMDEProcess."Source Document Type");
        WarehouseActivityLine.SetRange("No.", TempBETFNMDEProcess."Source Document No.");
        WarehouseActivityLine.FindFirst();

        //Da die höchste Sortierung die erste Komm Zeile ist, musst die Sequence verkleinert werden
        NextSortNo := WarehouseActivityLine."Sorting Sequence No." - 1;

        //1.2. aktuelle Zeile holen
        GetNextWhseActivityLineForPicking(TempBETFNMDEProcess, TempWarehouseActivityLine);

        //1.3 es könnten je nach Typ n Zeilen dahinter sein (wenn die SKUs zusammengefasst wurden)
        WarehouseActivityLine.Reset();
        Clear(WarehouseActivityLine);
        SetWarehouseActitvityLineFilter(TempBETFNMDEProcess, TempWarehouseActivityLine, WarehouseActivityLine);

        //2. Schritt : Sortierung an letzte Position
        WarehouseActivityLine.SetCurrentKey("Activity Type", "No.", "Line No.");
        WarehouseActivityLine.FindSet();
        repeat
            ModifyWarehouseActivityLine.Get(WarehouseActivityLine."Activity Type", WarehouseActivityLine."No.", WarehouseActivityLine."Line No.");
            ModifyWarehouseActivityLine.Validate("Sorting Sequence No.", NextSortNo);
            ModifyWarehouseActivityLine."BET FN Skipped" := true;  // Mark the skipped lines, to be able to set the sorting sequence back if it will be resorted later
            ModifyWarehouseActivityLine.Modify();
            NextSortNo -= 1;
        until WarehouseActivityLine.Next() = 0;

        //3. Schritt: für MDE die neue Zeile mit Standardfunktion holen
        //MDE Prozess Container mit dem nächsten zu scannenden Artikel/Stellplatz f. Anzeige MDE füllen
        WriteNextItemToPickOnMDEProcessContainer(TempBETFNMDEProcess);
    end;

    procedure CallSetWarehouseActitvityLineFilter(TempBETFNMDEProcess: Record "BET FN MDE Process" temporary; var TempWarehouseActivityLine: Record "Warehouse Activity Line" temporary; var WarehouseActivityLine: Record "Warehouse Activity Line")
    begin
        SetWarehouseActitvityLineFilter(TempBETFNMDEProcess, TempWarehouseActivityLine, WarehouseActivityLine);
    end;

    /// <summary>
    /// Set Filters to Warehouse Activity Line
    /// </summary>
    /// <param name="TempBETFNMDEProcess"></param>
    /// <param name="TempWarehouseActivityLine"></param>
    /// <param name="WarehouseActivityLine"></param>
    local procedure SetWarehouseActitvityLineFilter(TempBETFNMDEProcess: Record "BET FN MDE Process" temporary; var TempWarehouseActivityLine: Record "Warehouse Activity Line" temporary; var WarehouseActivityLine: Record "Warehouse Activity Line")
    var
        IsHandled: Boolean;
    begin
        case TempBETFNMDEProcess."Process Type" of
            TempBETFNMDEProcess."Process Type"::Picking, TempBETFNMDEProcess."Process Type"::"One Item Picking":
                begin
                    WarehouseActivityLine.Reset();
                    IsHandled := false;
                    OnSetWarehouseActivityLineFilterBeforeSetCurrKey(WarehouseActivityLine, TempBETFNMDEProcess, TempWarehouseActivityLine, IsHandled);
                    if not IsHandled then begin
                        WarehouseActivityLine.SetCurrentKey("Activity Type", "No.", "Sorting Sequence No."); // Wird im Kommbeleg bereits bestimtm!!
                        WarehouseActivityLine.SetAscending("Sorting Sequence No.", false); // Laut Definition am Lagerplatz muss die mit der höchsten Prio angezeigt werden
                    end;
                    WarehouseActivityLine.SetRange("Activity Type", TempWarehouseActivityLine."Activity Type");
                    WarehouseActivityLine.SetRange("No.", TempWarehouseActivityLine."No.");
                    WarehouseActivityLine.SetFilter("Action Type", '%1|%2', WarehouseActivityLine."Action Type"::Take, WarehouseActivityLine."Action Type"::" ");
                    WarehouseActivityLine.SetRange("Item No.", TempWarehouseActivityLine."Item No.");
                    WarehouseActivityLine.SetRange("Variant Code", TempWarehouseActivityLine."Variant Code");
                    WarehouseActivityLine.SetRange("Bin Code", TempWarehouseActivityLine."Bin Code");
                end;
            TempBETFNMDEProcess."Process Type"::"Multi Picking":
                begin
                    //wird genau die Kommissionierzeile kommissioniert!!
                    WarehouseActivityLine.Get(TempWarehouseActivityLine."Activity Type", TempWarehouseActivityLine."No.", TempWarehouseActivityLine."Line No.");
                    WarehouseActivityLine.SetRecFilter();
                end;
        end;
    end;

    #endregion Fill MDE

    #region Picking Complete

    /// <summary>
    /// Check if picking complete for currenty mde picking process
    /// </summary>
    /// <param name="WarehouseActivityHeader"></param>
    /// <returns></returns>
    procedure CheckPickingComplete(var WarehouseActivityHeader: Record "Warehouse Activity Header"): Boolean
    var
        WarehouseActivityLine: Record "Warehouse Activity Line";
    begin
        if WarehouseActivityHeader.Type <> WarehouseActivityHeader.Type::Pick then
            exit(false);

        WarehouseActivityLine.Reset();
        WarehouseActivityLine.SetRange("Activity Type", WarehouseActivityHeader.Type);
        WarehouseActivityLine.SetRange("No.", WarehouseActivityHeader."No.");
        exit(WarehouseActivityLine.IsEmpty());
    end;

    /// <summary>
    /// Complete Picking 
    /// </summary>
    /// <param name="WarehouseActivityHeader"></param>
    procedure CompletePicking(var WarehouseActivityHeader: Record "Warehouse Activity Header")
    var
        Location: Record Location;
        PickFinishedMsg: Label 'Picking finished';
    begin
        //Folge Prozesse Starten
        // WA Buchen?
        Message(PickFinishedMsg);
        Location.Get(WarehouseActivityHeader."Location Code");
        SetPickingCompletePickingCarriage(WarehouseActivityHeader);

        OnAfterCompletePicking(Location, WarehouseActivityHeader);
    end;

    /// <summary>
    /// set picking to complete manually
    /// </summary>
    /// <param name="BETFNMDEProcess"></param>
    procedure ManuallyCompletePicking(var BETFNMDEProcess: Record "BET FN MDE Process")
    var
        WarehouseActivityHeader: Record "Warehouse Activity Header";
        ConfirmManagement: Codeunit "Confirm Management";
        IsHandled: Boolean;
        OpenPosExistingQst: Label 'Open positions exist. Do you really want to close picking?';
    begin
        OnBeforeManuallyCompletePicking(BETFNMDEProcess, IsHandled);
        if IsHandled then
            exit;

        // Wenn diese Funktion aufgerufen wird müssen noch offene Positionen existieren, sonst wäre der Abschluss automatisch geschehen.
        if not (BETFNMDEProcess."Process Type" in [BETFNMDEProcess."Process Type"::"Multi Picking", BETFNMDEProcess."Process Type"::"One Item Picking"]) then
            exit;

        if not ConfirmManagement.GetResponse(OpenPosExistingQst, false) then
            exit;

        WarehouseActivityHeader.Get(BETFNMDEProcess."Source Document Type", BETFNMDEProcess."Source Document No.");
        CompletePicking(WarehouseActivityHeader);
    end;

    /// <summary>
    /// Set Picking Carriage Header Status to complete
    /// </summary>
    /// <param name="WarehouseActivityHeader"></param>
    local procedure SetPickingCompletePickingCarriage(WarehouseActivityHeader: Record "Warehouse Activity Header")
    var
        BETFNPickingCarriageHeader: Record "BET FN Picking Carriage Header";
    begin
        if WarehouseActivityHeader."BET FN Picking Carriage No" = '' then
            exit;

        BETFNPickingCarriageHeader.Get(CopyStr(WarehouseActivityHeader."BET FN Picking Carriage No", 1, MaxStrLen(BETFNPickingCarriageHeader."No.")));
        BETFNPickingCarriageHeader.Status := BETFNPickingCarriageHeader.Status::"Picking Complete";
        BETFNPickingCarriageHeader.Modify();
    end;

    #endregion Picking Complete

    /// <summary>
    /// Show warehouse documents for picking
    /// </summary>
    /// <param name="LocationCode"></param>
    /// <param name="UserId"></param>
    /// <param name="Assign"></param>
    /// <param name="BETFNPickingType"></param>
    procedure ShowWarehousePicks(LocationCode: Code[10]; UserId: Code[50]; Assign: Boolean; BETFNPickingType: Enum "BET FN Picking Type")
    var
        TempWarehouseActivityHeader: Record "Warehouse Activity Header" temporary;
        BETFNMDEGeneralMgt: Codeunit "BET FN MDE General Mgt";
        BETFNMDEWarehousePicks: Page "BET FN MDE Warehouse Picks";
    begin
        Clear(BETFNMDEWarehousePicks);
        BETFNMDEGeneralMgt.DrillDownActivityHeader(BETFNPickingType, LocationCode, UserId, TempWarehouseActivityHeader);
        TempWarehouseActivityHeader.SetCurrentKey("BET FN MDE Sorting Sequence");
        BETFNMDEWarehousePicks.SetParameters(Assign);
        BETFNMDEWarehousePicks.SetRecords(TempWarehouseActivityHeader);
        //MDEWarehousePicks_LP.SetTableView(WarehouseActivityHeader_LTT);
        BETFNMDEWarehousePicks.RunModal();
    end;

    /// <summary>
    /// Assign warehouse document to current user
    /// </summary>
    /// <param name="WarehouseActivityHeader"></param>
    /// <param name="UserId"></param>
    procedure AssignWarehousePick(var WarehouseActivityHeader: Record "Warehouse Activity Header"; UserId: Code[50])
    var
        WarehouseActivityHeader2: Record "Warehouse Activity Header";
    begin
        WarehouseActivityHeader2.ReadIsolation(WarehouseActivityHeader2.ReadIsolation::UpdLock);

        if WarehouseActivityHeader2.Get(WarehouseActivityHeader.Type, WarehouseActivityHeader."No.") and (WarehouseActivityHeader2."Assigned User ID" = '') then begin
            WarehouseActivityHeader2.Validate("Assigned User ID", UserId);
            WarehouseActivityHeader2.Modify();
        end;

        // nach einer aktion löschen
        if WarehouseActivityHeader.IsTemporary() then
            WarehouseActivityHeader.Delete();
    end;

    /// <summary>
    /// Unsign warehouse documents from current user
    /// </summary>
    /// <param name="WarehouseActivityHeader"></param>
    /// <param name="UserId"></param>
    procedure UnsignWarehousePick(var WarehouseActivityHeader: Record "Warehouse Activity Header"; UserId: Code[50])
    var
        WarehouseActivityHeader2: Record "Warehouse Activity Header";
    begin
        WarehouseActivityHeader2.ReadIsolation(WarehouseActivityHeader2.ReadIsolation::UpdLock);

        if WarehouseActivityHeader2.Get(WarehouseActivityHeader.Type, WarehouseActivityHeader."No.") and (WarehouseActivityHeader2."Assigned User ID" = UserId) then begin
            WarehouseActivityHeader2.Validate("Assigned User ID", '');
            WarehouseActivityHeader2.Modify();
        end;

        // nach einer aktion löschen
        if WarehouseActivityHeader.IsTemporary() then
            WarehouseActivityHeader.Delete();
    end;

    /// <summary>
    /// Open MDE Picking Page, depending on Warehouse Activity Picking Type
    /// </summary>
    /// <param name="LocationCode"></param>
    /// <param name="UserId"></param>
    /// <param name="WhseActivityNo"></param>
    procedure OpenMDEWarehousePick(LocationCode: Code[10]; UserId: Code[50]; WhseActivityNo: Code[20])
    var
        WarehouseActivityHeader: Record "Warehouse Activity Header";
        BETFNMDEMultiOrdWhseActiv: Page "BET FN MDE Multi Ord WhseActiv";
        BETFNMDEOneItemWhseActivs: Page "BET FN MDE One Item WhseActivs";
        BETFNMDEPickWhseActivity: Page "BET FN MDE Pick Whse Activity";
    begin
        WarehouseActivityHeader.Get(WarehouseActivityHeader.Type::Pick, WhseActivityNo);
        case WarehouseActivityHeader."BET FN Picking Type" of
            WarehouseActivityHeader."BET FN Picking Type"::"Single Order":
                begin
                    Clear(BETFNMDEPickWhseActivity);
                    BETFNMDEPickWhseActivity.SetParameters(LocationCode, UserId, WhseActivityNo, true);
                    BETFNMDEPickWhseActivity.RunModal();
                end;

            WarehouseActivityHeader."BET FN Picking Type"::"Multi Order":
                begin
                    Clear(BETFNMDEMultiOrdWhseActiv);
                    BETFNMDEMultiOrdWhseActiv.SetParameters(LocationCode, UserId, WhseActivityNo, true);
                    BETFNMDEMultiOrdWhseActiv.RunModal();
                end;

            WarehouseActivityHeader."BET FN Picking Type"::"One Item Order":
                begin
                    Clear(BETFNMDEOneItemWhseActivs);
                    BETFNMDEOneItemWhseActivs.SetParameters(LocationCode, UserId, WhseActivityNo, true);
                    BETFNMDEOneItemWhseActivs.RunModal();
                end;

        end;
    end;

    /// <summary>
    /// Checks, that only one warehouse shipment is assigned to warehouse activity document
    /// </summary>
    /// <param name="WarehouseActivityHeader"></param>
    /// <returns></returns>
    procedure CheckOnlyOneWhseDocumentInWhseActHeader(WarehouseActivityHeader: Record "Warehouse Activity Header"): Boolean
    var
        WarehouseActivityLine: Record "Warehouse Activity Line";
    begin
        // !!!
        // Prüfung das nur ein Logistikbeleg IN Kommissionierung ist, damit die Pakete sauber geprüft werden können
        // Sammelkommierionierung weißt die "Pakete" davor schon den WA's zu!
        WarehouseActivityLine.Reset();
        WarehouseActivityLine.SetRange("Activity Type", WarehouseActivityHeader.Type);
        WarehouseActivityLine.SetRange("No.", WarehouseActivityHeader."No.");
        WarehouseActivityLine.SetFilter("Action Type", '%1|%2', WarehouseActivityLine."Action Type"::Take, WarehouseActivityLine."Action Type"::" ");
        WarehouseActivityLine.FindFirst();
        WarehouseActivityLine.SetFilter("Whse. Document No.", '<>%1', WarehouseActivityLine."Whse. Document No.");
        exit(WarehouseActivityLine.IsEmpty());
    end;

    /// <summary>
    /// Show open Whse. Activ. Lines for current bin
    /// </summary>
    /// <param name="TempBETFNMDEProcess"></param>
    [Obsolete('#49537 Pending removal - replaced by ShowWhsePicksPerBin() (will be removed in 30.3)', '28.3')]
    procedure ShowWhsePickperBin(var TempBETFNMDEProcess: Record "BET FN MDE Process" temporary)
    var
        WarehouseActivityLine: Record "Warehouse Activity Line";
    begin
        WarehouseActivityLine.Reset();
        WarehouseActivityLine.SetCurrentKey("Activity Type", "No.", "Sorting Sequence No.");
        WarehouseActivityLine.SetRange("No.", TempBETFNMDEProcess."Source Document No.");
        WarehouseActivityLine.SetRange("Activity Type", WarehouseActivityLine."Activity Type"::Pick);
        if TempBETFNMDEProcess."Bin Code" <> '' then
            WarehouseActivityLine.SetRange("Bin Code", TempBETFNMDEProcess."Bin Code")
        else
            if TempBETFNMDEProcess."Next Bin Code For Pick" <> '' then
                WarehouseActivityLine.SetRange("Bin Code", TempBETFNMDEProcess."Next Bin Code For Pick")
            else
                WarehouseActivityLine.SetRange("Bin Code", '');
        WarehouseActivityLine.SetFilter("Qty. Outstanding", '<>%1', 0);
        Page.RunModal(Page::"BET FN MDE Whse Pick per Bin", WarehouseActivityLine);
    end;

    /// <summary>
    /// Show open Whse. Activ. Lines for current bin
    /// </summary>
    /// <param name="TempBETFNMDEProcess"></param>
    procedure ShowWhsePicksPerBin(var TempBETFNMDEProcess: Record "BET FN MDE Process" temporary)
    var
        WarehouseActivityLine: Record "Warehouse Activity Line";
    begin
        WarehouseActivityLine.Reset();
        WarehouseActivityLine.SetCurrentKey("Activity Type", "No.", "Sorting Sequence No.");
        WarehouseActivityLine.SetRange("No.", TempBETFNMDEProcess."Source Document No.");
        WarehouseActivityLine.SetRange("Activity Type", WarehouseActivityLine."Activity Type"::Pick);
        if TempBETFNMDEProcess."Bin Code" <> '' then
            WarehouseActivityLine.SetRange("Bin Code", TempBETFNMDEProcess."Bin Code")
        else
            if TempBETFNMDEProcess."Next Bin Code For Pick" <> '' then
                WarehouseActivityLine.SetRange("Bin Code", TempBETFNMDEProcess."Next Bin Code For Pick")
            else
                WarehouseActivityLine.SetRange("Bin Code", '');
        WarehouseActivityLine.SetFilter("Qty. Outstanding", '<>%1', 0);
        Page.RunModal(Page::"BET FN MDE Whse. Picks per Bin", WarehouseActivityLine);
    end;

    /// <summary>
    /// 
    /// </summary>
    /// <param name="TempBETFNMDEProcess"></param>
    local procedure GetContainerPicture(var TempBETFNMDEProcess: Record "BET FN MDE Process" temporary)
    var
        BETFNPickingCarriageLine: Record "BET FN Picking Carriage Line";
    begin
        if TempBETFNMDEProcess."Next Container No. For Pick" = '' then //bei Einzelauftrag
            exit;

        BETFNPickingCarriageLine.Reset();
        BETFNPickingCarriageLine.SetRange("Document No.", TempBETFNMDEProcess."Picking Carriage No.");
        BETFNPickingCarriageLine.SetRange(Barcode, TempBETFNMDEProcess."Next Container No. For Pick");
        BETFNPickingCarriageLine.FindFirst();
        BETFNPickingCarriageLine.CalcFields(Picture);
        Clear(TempBETFNMDEProcess."Container Picture");
        if BETFNPickingCarriageLine.Picture.HasValue() then
            TempBETFNMDEProcess."Next Container Pic. For Pick" := BETFNPickingCarriageLine.Picture; // reicht das?
                                                                                                    //  if not MDEProcess_GTT.Insert then
                                                                                                    //    MDEProcess_GTT.Modify();
                                                                                                    //MDEProcess_PTT.CalcFields("Next Container Pic. For Pick");
    end;

    #region Statistic

    /// <summary>
    /// Show package details
    /// </summary>
    /// <param name="PackageNo"></param>
    procedure ShowPackageDetails(PackageNo: Code[20])
    var
        BETFNPackageHeader: Record "BET FN Package Header";
        BETFNMDEPackageStatDet: Page "BET FN MDE Package Stat. Det.";
    begin
        if PackageNo = '' then
            exit;

        BETFNPackageHeader.Get(PackageNo);
        Clear(BETFNMDEPackageStatDet);
        BETFNMDEPackageStatDet.CreateLines(BETFNPackageHeader);
        BETFNMDEPackageStatDet.RunModal();
    end;

    /// <summary>
    /// Show Package
    /// </summary>
    /// <param name="PackageNo"></param>
    procedure ShowPackage(PackageNo: Code[20])
    var
        BETFNMDEPackageStatistic: Page "BET FN MDE Package Statistic";
    begin
        Clear(BETFNMDEPackageStatistic);
        BETFNMDEPackageStatistic.SetPackage(PackageNo);
        BETFNMDEPackageStatistic.CalculateValues();
        BETFNMDEPackageStatistic.Run();
    end;

    /// <summary>
    /// Show packages assigned to warehouse activity document
    /// </summary>
    /// <param name="WarehouseShipmentNo"></param>
    /// <param name="WarehouseActivityNo"></param>
    procedure ShowPackages(WarehouseShipmentNo: Code[20]; WarehouseActivityNo: Code[20])
    var
        BETFNPackageHeader: Record "BET FN Package Header";
        BETFNMDEPackages: Page "BET FN MDE Packages";
    begin
        if (WarehouseActivityNo = '') and (WarehouseShipmentNo = '') then
            exit;

        BETFNPackageHeader.Reset();
        if WarehouseActivityNo <> '' then
            BETFNPackageHeader.SetRange("Warehouse Activity No.", WarehouseActivityNo);

        if WarehouseShipmentNo <> '' then
            BETFNPackageHeader.SetRange("Shipment No.", WarehouseShipmentNo);

        Clear(BETFNMDEPackages);
        BETFNMDEPackages.SetTableView(BETFNPackageHeader);
        BETFNMDEPackages.RunModal();
    end;

    /// <summary>
    /// Show Warehouse Shipment Statistic Page
    /// </summary>
    /// <param name="WarehouseShipmentNo"></param>
    procedure ShowWarehouseShipmentStatistic(WarehouseShipmentNo: Code[20])
    var
        WarehouseShipmentHeader: Record "Warehouse Shipment Header";
        BETFNMDEWarehouseStatistic: Page "BET FN MDE Warehouse Statistic";
    begin
        Clear(BETFNMDEWarehouseStatistic);
        if WarehouseShipmentNo = '' then
            exit;

        WarehouseShipmentHeader.Get(WarehouseShipmentNo);
        BETFNMDEWarehouseStatistic.SetWhsShipNo(WarehouseShipmentHeader);
        BETFNMDEWarehouseStatistic.CalculateValues();
        BETFNMDEWarehouseStatistic.Run();
    end;

    /// <summary>
    /// Show Warehouse Shipment Statistic Detail Page
    /// </summary>
    /// <param name="WarehouseShipmentNo"></param>
    procedure ShowWarehouseShipmentStatisticDetails(WarehouseShipmentNo: Code[20])
    var
        WarehouseShipmentHeader: Record "Warehouse Shipment Header";
        BETFNMDEWarehouseStatsDtl: Page "BET FN MDE Warehouse Stats Dtl";
    begin
        Clear(BETFNMDEWarehouseStatsDtl);
        if WarehouseShipmentNo = '' then
            exit;

        WarehouseShipmentHeader.Get(WarehouseShipmentNo);
        BETFNMDEWarehouseStatsDtl.SetWhseShipmentHeader(WarehouseShipmentHeader);
        BETFNMDEWarehouseStatsDtl.RunModal();
    end;

    #endregion Statistic

    #region Label & Messages

    /// <summary>
    /// Get Put Box Label MDE Picking Page depending on scan state
    /// </summary>
    /// <param name="TempBETFNMDEProcess"></param>
    /// <returns>PutBoxLabel Text depending on scan state</returns>
    procedure GetPutBoxLabelPickSingleOrder(var TempBETFNMDEProcess: Record "BET FN MDE Process" temporary) ReturnLabelText: Text
    var
        IsHandled: Boolean;
    begin
        OnBeforeGetPutBoxLabelPickSingleOrder(TempBETFNMDEProcess, ReturnLabelText, IsHandled);
        if IsHandled then
            exit(ReturnLabelText);

        case true of
            TempBETFNMDEProcess."Source Document No." = '':
                exit(GetScanPickingDocumentLabel());
            TempBETFNMDEProcess."Curr. Package to Pick in" = '':
                exit(GetRegisterPackageLabel());
            TempBETFNMDEProcess."Bin Code" = '':
                exit(BETFNMDEGeneralMgtGlobal.GetScanBinLabel());
            else
                exit(BETFNMDEGeneralMgtGlobal.GetScanEANLabel());
        end;
    end;

    /// <summary>
    /// Get PutBox Label Register Package
    /// </summary>
    /// <returns>Put Box Label Text "Register Package"</returns>
    procedure GetRegisterPackageLabel(): Text
    var
        RegisterPackageLbl: Label 'Register Package';
    begin
        exit(RegisterPackageLbl);
    end;

    /// <summary>
    /// Get PutBox Label Scan Picking Document
    /// </summary>
    /// <returns>PutBox Label Text "Scan Picking Document"</returns>
    procedure GetScanPickingDocumentLabel(): Text
    var
        ScanPickingDocLbl: Label 'Scan Picking Document';
    begin
        exit(ScanPickingDocLbl);
    end;

    /// <summary>
    /// Returns Error Text No Whse. Document Found Error 
    /// </summary>
    /// <param name="Value"></param>
    /// <returns>Text "No whse. activity of type "Single Order" found for scanned value "</returns>
    procedure GetNoWhseDocumentFoundErrorText(Value: Text): Text
    var
        NoWhseDocFoundErr: Label 'No warehouse activity of type "Single Order" found for scanned value "%1"', Comment = '%1 is scanned value text';
    begin
        exit(StrSubstNo(NoWhseDocFoundErr, Value));
    end;

    /// <summary>
    /// Returns label "Scan a package first"
    /// </summary>
    /// <returns>label text "Scan a package first"</returns>
    procedure GetMissingPackageErrText(): Text
    var
        MissingPackageErr: Label 'Scan a package first';
    begin
        exit(MissingPackageErr);
    end;

    /// <summary>
    /// Returns label 'Picking Doc. contains more than one whse. doc.'
    /// </summary>
    /// <param name="WhseDocNo"></param>
    /// <returns>label text more than one Whse Doc. in Picking Doc.</returns>
    procedure GetMoreThanOneWhseDocErr(WhseDocNo: Code[20]): Text
    var
        MoreThanOneWhseDocMsg: Label 'Picking Document %1 contains more than one Whse. Document.\Please start the process with multi picking.', Comment = '%1 is Warehouse Activity No. of picking document';
    begin
        exit(StrSubstNo(MoreThanOneWhseDocMsg, WhseDocNo));
    end;

    /// <summary>
    /// Sets Qty. to Handle on put-away activity lines for the scanned item/variant.
    /// Place lines get the scanned target bin; Take lines are matched by item/variant.
    /// Call RegisterPickingDocumentLines afterwards to register the activity.
    /// </summary>
    /// <param name="WarehouseActivityHeader">The put-away activity header.</param>
    /// <param name="TempBETFNMDEProcess">MDE buffer: Item No., Variant Code, Bin Code (target), Quantity.</param>
    procedure FillPutAwayQtyToHandle(WarehouseActivityHeader: Record "Warehouse Activity Header"; var TempBETFNMDEProcess: Record "BET FN MDE Process" temporary)
    begin
        FillPutAwayQtyToHandleInternal(WarehouseActivityHeader, TempBETFNMDEProcess, false);
    end;

    /// <summary>
    /// Sets Qty. to Handle on put-away activity lines for the selected warehouse document line.
    /// </summary>
    /// <param name="WarehouseActivityHeader">The put-away activity header.</param>
    /// <param name="TempBETFNMDEProcess">MDE buffer: Item No., Variant Code, Bin Code (target), Quantity.</param>
    internal procedure FillPutAwayQtyToHandleForDocumentLine(WarehouseActivityHeader: Record "Warehouse Activity Header"; var TempBETFNMDEProcess: Record "BET FN MDE Process" temporary)
    begin
        FillPutAwayQtyToHandleInternal(WarehouseActivityHeader, TempBETFNMDEProcess, true);
    end;

    local procedure FillPutAwayQtyToHandleInternal(WarehouseActivityHeader: Record "Warehouse Activity Header"; var TempBETFNMDEProcess: Record "BET FN MDE Process" temporary; RestrictToSourceDocumentLine: Boolean)
    var
        Bin: Record Bin;
        PutAwayPlaceLine: Record "Warehouse Activity Line";
        WarehouseActivityLine: Record "Warehouse Activity Line";
        OpenQtyToHandle: Decimal;
        BinNotFoundErr: Label 'Bin "%1" does not exist for location "%2".', Comment = '%1 = Bin Code, %2 = Location Code';
        MissingQtyErr: Label 'Insufficient outstanding quantity in put-away document "%1" for Item No. "%2", Variant Code "%3".', Comment = '%1 %2 %3';
    begin
        ResetQuantityToHandleInPickingDocument(WarehouseActivityHeader);

        // Validate the scanned bin exists at the document's location.
        // Use direct assignment instead of Validate("Bin Code") to avoid BC's zone/bin-type
        // restrictions that would reject any bin not pre-defined on the activity line.
        if not Bin.Get(WarehouseActivityHeader."Location Code", TempBETFNMDEProcess."Bin Code") then
            Error(BinNotFoundErr, TempBETFNMDEProcess."Bin Code", WarehouseActivityHeader."Location Code");

        if RestrictToSourceDocumentLine then begin
            PutAwayPlaceLine.SetLoadFields("Activity Type", "No.", "Line No.", "Action Type", "Qty. Outstanding", "Item No.", "Variant Code", "Whse. Document Type", "Whse. Document No.", "Whse. Document Line No.");
            Clear(PutAwayPlaceLine);
            if (TempBETFNMDEProcess."Next Source Document Line No." <> 0) and
               (not PutAwayPlaceLine.Get(WarehouseActivityHeader.Type, WarehouseActivityHeader."No.", TempBETFNMDEProcess."Next Source Document Line No.")) then
                Clear(PutAwayPlaceLine);

            if (PutAwayPlaceLine."Line No." = 0) or
               (PutAwayPlaceLine."Action Type" <> PutAwayPlaceLine."Action Type"::Place) or
               (PutAwayPlaceLine."Qty. Outstanding" <= 0) or
               (PutAwayPlaceLine."Item No." <> TempBETFNMDEProcess."Item No.") or
               (PutAwayPlaceLine."Variant Code" <> TempBETFNMDEProcess."Variant Code") or
               (PutAwayPlaceLine."Serial No." <> TempBETFNMDEProcess."Serial No.") or
               (PutAwayPlaceLine."Lot No." <> TempBETFNMDEProcess."Lot No.") then begin
                PutAwayPlaceLine.Reset();
                PutAwayPlaceLine.SetLoadFields("Activity Type", "No.", "Line No.", "Action Type", "Qty. Outstanding", "Item No.", "Variant Code", "Whse. Document Type", "Whse. Document No.", "Whse. Document Line No.");
                PutAwayPlaceLine.SetRange("Activity Type", WarehouseActivityHeader.Type);
                PutAwayPlaceLine.SetRange("No.", WarehouseActivityHeader."No.");
                PutAwayPlaceLine.SetFilter("Action Type", '%1|%2', PutAwayPlaceLine."Action Type"::Place, PutAwayPlaceLine."Action Type"::" ");
                PutAwayPlaceLine.SetRange("Item No.", TempBETFNMDEProcess."Item No.");
                PutAwayPlaceLine.SetRange("Variant Code", TempBETFNMDEProcess."Variant Code");
                PutAwayPlaceLine.SetRange("Serial No.", TempBETFNMDEProcess."Serial No.");
                PutAwayPlaceLine.SetRange("Lot No.", TempBETFNMDEProcess."Lot No.");
                PutAwayPlaceLine.SetFilter("Qty. Outstanding", '>%1', 0);
                if not PutAwayPlaceLine.FindFirst() then
                    Error(MissingQtyErr, WarehouseActivityHeader."No.", TempBETFNMDEProcess."Item No.", TempBETFNMDEProcess."Variant Code");
                TempBETFNMDEProcess."Next Source Document Line No." := PutAwayPlaceLine."Line No.";
            end;
        end;

        // Update the projected Place lines with the scanned target bin and quantity.
        OpenQtyToHandle := TempBETFNMDEProcess.Quantity;
        WarehouseActivityLine.Reset();
        WarehouseActivityLine.SetRange("Activity Type", WarehouseActivityHeader.Type);
        WarehouseActivityLine.SetRange("No.", WarehouseActivityHeader."No.");
        if RestrictToSourceDocumentLine then begin
            WarehouseActivityLine.SetRange("Whse. Document Type", PutAwayPlaceLine."Whse. Document Type");
            WarehouseActivityLine.SetRange("Whse. Document No.", PutAwayPlaceLine."Whse. Document No.");
            WarehouseActivityLine.SetRange("Whse. Document Line No.", PutAwayPlaceLine."Whse. Document Line No.");
            WarehouseActivityLine.SetRange("Serial No.", TempBETFNMDEProcess."Serial No.");
            WarehouseActivityLine.SetRange("Lot No.", TempBETFNMDEProcess."Lot No.");
        end;
        WarehouseActivityLine.SetFilter("Action Type", '%1|%2', WarehouseActivityLine."Action Type"::Place, WarehouseActivityLine."Action Type"::" ");
        WarehouseActivityLine.SetRange("Item No.", TempBETFNMDEProcess."Item No.");
        WarehouseActivityLine.SetRange("Variant Code", TempBETFNMDEProcess."Variant Code");
        if RestrictToSourceDocumentLine then
            WarehouseActivityLine.SetFilter("Qty. Outstanding", '>%1', 0);
        if not WarehouseActivityLine.FindSet(true) then
            Error(MissingQtyErr, WarehouseActivityHeader."No.", TempBETFNMDEProcess."Item No.", TempBETFNMDEProcess."Variant Code");
        repeat
            // Assign bin directly so any valid bin at the location is accepted.
            WarehouseActivityLine."Bin Code" := Bin.Code;
            WarehouseActivityLine."Zone Code" := Bin."Zone Code";
            if WarehouseActivityLine."Qty. Outstanding" >= OpenQtyToHandle then begin
                WarehouseActivityLine.Validate("Qty. to Handle", OpenQtyToHandle);
                OpenQtyToHandle := 0;
            end else begin
                WarehouseActivityLine.Validate("Qty. to Handle", WarehouseActivityLine."Qty. Outstanding");
                OpenQtyToHandle -= WarehouseActivityLine."Qty. Outstanding";
            end;
            WarehouseActivityLine.Modify();
        until (WarehouseActivityLine.Next() = 0) or (OpenQtyToHandle = 0);
        if OpenQtyToHandle <> 0 then
            Error(MissingQtyErr, WarehouseActivityHeader."No.", TempBETFNMDEProcess."Item No.", TempBETFNMDEProcess."Variant Code");

        // Take lines: set Qty. to Handle (source = receipt bin, no bin override)
        OpenQtyToHandle := TempBETFNMDEProcess.Quantity;
        WarehouseActivityLine.Reset();
        WarehouseActivityLine.SetRange("Activity Type", WarehouseActivityHeader.Type);
        WarehouseActivityLine.SetRange("No.", WarehouseActivityHeader."No.");
        if RestrictToSourceDocumentLine then begin
            WarehouseActivityLine.SetRange("Whse. Document Type", PutAwayPlaceLine."Whse. Document Type");
            WarehouseActivityLine.SetRange("Whse. Document No.", PutAwayPlaceLine."Whse. Document No.");
            WarehouseActivityLine.SetRange("Whse. Document Line No.", PutAwayPlaceLine."Whse. Document Line No.");
            WarehouseActivityLine.SetRange("Serial No.", TempBETFNMDEProcess."Serial No.");
            WarehouseActivityLine.SetRange("Lot No.", TempBETFNMDEProcess."Lot No.");
        end;
        WarehouseActivityLine.SetRange("Action Type", WarehouseActivityLine."Action Type"::Take);
        WarehouseActivityLine.SetRange("Item No.", TempBETFNMDEProcess."Item No.");
        WarehouseActivityLine.SetRange("Variant Code", TempBETFNMDEProcess."Variant Code");
        if RestrictToSourceDocumentLine then
            WarehouseActivityLine.SetFilter("Qty. Outstanding", '>%1', 0);
        if not WarehouseActivityLine.FindSet(true) then
            Error(MissingQtyErr, WarehouseActivityHeader."No.", TempBETFNMDEProcess."Item No.", TempBETFNMDEProcess."Variant Code");
        repeat
            if WarehouseActivityLine."Qty. Outstanding" >= OpenQtyToHandle then begin
                WarehouseActivityLine.Validate("Qty. to Handle", OpenQtyToHandle);
                OpenQtyToHandle := 0;
            end else begin
                WarehouseActivityLine.Validate("Qty. to Handle", WarehouseActivityLine."Qty. Outstanding");
                OpenQtyToHandle -= WarehouseActivityLine."Qty. Outstanding";
            end;
            WarehouseActivityLine.Modify();
        until (WarehouseActivityLine.Next() = 0) or (OpenQtyToHandle = 0);
        if OpenQtyToHandle <> 0 then
            Error(MissingQtyErr, WarehouseActivityHeader."No.", TempBETFNMDEProcess."Item No.", TempBETFNMDEProcess."Variant Code");
    end;

    #endregion Label & Messages

    #region Eventpublisher
    [IntegrationEvent(false, false)]
    local procedure OnBeforeHandleStockOutFct(var TempBETFNMDEProcess: Record "BET FN MDE Process" temporary; var IsHandled: Boolean)
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnBeforeGetNextWhseActLineForPicking(var TempBETFNMDEProcess: Record "BET FN MDE Process" temporary; var TempWarehouseActivityLine: Record "Warehouse Activity Line" temporary; var IsHandled: Boolean)
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnBeforeWhseActivLineFind_GetNextWhseActLine(var WarehouseActivityLine: Record "Warehouse Activity Line"; var TempBETFNMDEProcess: Record "BET FN MDE Process" temporary; var IsHandled: Boolean)
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnBeforeWriteBinProposalToWhseActivityLine(var TempBETFNMDEProcess: Record "BET FN MDE Process" temporary; var TempWarehouseActivityLine: Record "Warehouse Activity Line" temporary; Location: Record Location; var IsHandled: Boolean)
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnBeforeTempBinContentFind_WriteBinPropToWhseActLine(var TempBinContent: Record "Bin Content" temporary; var TempWarehouseActivityLine: Record "Warehouse Activity Line" temporary; var TempBETFNMDEProcess: Record "BET FN MDE Process" temporary; var IsHandled: Boolean)
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnAfterInitMDEProcessFromPick(BETFNPackageHeader: Record "BET FN Package Header"; var BETFNMDEProcess: Record "BET FN MDE Process"; WarehouseActivityHeader: Record "Warehouse Activity Header"; WarehouseDocumentNo: Code[20])
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnBeforeHandleScanFieldValidatePickWhseActivity_v2(var TempBETFNMDEProcess: Record "BET FN MDE Process" temporary; var WarehouseActivityHeader: Record "Warehouse Activity Header"; var WarehouseActivityLine: Record "Warehouse Activity Line"; var Value: Text[50]; var ErrorText: Text; var IsHandled: Boolean)
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnAfterHandleScanFieldValidatePickWhseActivity(var TempBETFNMDEProcess: Record "BET FN MDE Process" temporary; var WarehouseActivityHeader: Record "Warehouse Activity Header"; var WarehouseActivityLine: Record "Warehouse Activity Line"; var Value: Text[50]; var ErrorText: Text)
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnBeforeScanEANandBIN(var TempBETFNMDEProcess: Record "BET FN MDE Process" temporary; Value: Text; var ErrorText: Text; var IsHandled: Boolean)
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnAfterScanEANandBIN(var TempBETFNMDEProcess: Record "BET FN MDE Process" temporary; Value: Text; var ErrorText: Text)
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnBeforeScanPackage(var TempBETFNMDEProcess: Record "BET FN MDE Process" temporary; var WarehouseActivityHeader: Record "Warehouse Activity Header"; var WarehouseActivityLine: Record "Warehouse Activity Line"; Value: Text; var ErrorText: Text; var IsHandled: Boolean)
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnBeforeScanExistingPackage(var TempBETFNMDEProcess: Record "BET FN MDE Process" temporary; var WarehouseActivityHeader: Record "Warehouse Activity Header"; var WarehouseActivityLine: Record "Warehouse Activity Line"; Value: Text; var ErrorText: Text; var IsHandled: Boolean)
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnBeforeScanNewPackage(var TempBETFNMDEProcess: Record "BET FN MDE Process" temporary; var WarehouseActivityHeader: Record "Warehouse Activity Header"; var WarehouseActivityLine: Record "Warehouse Activity Line"; Value: Text; var ErrorText: Text; var IsHandled: Boolean)
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnBeforeCheckMDEBuffer4ScanEANandBin(var TempBETFNMDEProcess: Record "BET FN MDE Process"; var ErrorText: Text; var HasNoError: Boolean; var IsHandled: Boolean)
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnAfterCheckMDEBuffer4ScanEANandBin(var TempBETFNMDEProcess: Record "BET FN MDE Process"; var ErrorText: Text; var HasNoError: Boolean)
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnBeforeCreatePackageLineForMDEPickScan(var TempBETFNMDEProcess: Record "BET FN MDE Process" temporary; var WarehouseActivityLine: Record "Warehouse Activity Line"; var WarehouseActivityHeader: Record "Warehouse Activity Header"; var IsHandled: Boolean)
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnBeforeGetPutBoxLabelPickSingleOrder(var TempBETFNMDEProcess: Record "BET FN MDE Process" temporary; var ReturnLabelText: Text; var IsHandled: Boolean)
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnCreatePackageLineForMDEPickScanOnBeforeScannEANToPackage(var TempBETFNMDEProcess: Record "BET FN MDE Process" temporary; var WarehouseActivityLine: Record "Warehouse Activity Line"; var BETFNPackageHeader: Record "BET FN Package Header"; var IsHandled: Boolean)
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnAfterCompletePicking(Location: Record Location; var WarehouseActivityHeader: Record "Warehouse Activity Header")
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnBeforeManuallyCompletePicking(var BETFNMDEProcess: Record "BET FN MDE Process"; var IsHandled: Boolean)
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnBeforeCheckWhsActivityNoOnPackage(var WarehouseActivityHeader: Record "Warehouse Activity Header"; var PackageHeader: Record "BET FN Package Header"; var TempBETFNMDEProcess: Record "BET FN MDE Process" temporary; Value: Text; var IsHandled: Boolean)
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnBeforeTestWarehouseActivityNo(var WarehouseActivityHeader: Record "Warehouse Activity Header"; var TempBETFNMDEProcess: Record "BET FN MDE Process" temporary; var BETFNPackageHeader: Record "BET FN Package Header"; var WarehouseActivityLine: Record "Warehouse Activity Line"; var IsHandled: Boolean)
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnBeforeTestWarehouseShipmentNo(var WarehouseActivityHeader: Record "Warehouse Activity Header"; var TempBETFNMDEProcess: Record "BET FN MDE Process" temporary; BETFNPackageHeader: Record "BET FN Package Header"; var WarehouseActivityLine: Record "Warehouse Activity Line"; var IsHandled: Boolean)
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnAfterFillNextForPickFieldsMDEProcessFromWhseActivityLine(var TempBETFNMDEProcess: Record "BET FN MDE Process" temporary; var TempWarehouseActivityLine: Record "Warehouse Activity Line" temporary; Item: Record Item; ItemVariant: Record "Item Variant"; Bin: Record Bin)
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnBeforeExitCreatePackageForWhseShipment(var WarehouseShipmentHeader: Record "Warehouse Shipment Header"; WarehouseActivityNo: Code[20]; ShippingUnit: Code[10]; PackageNo: Code[20])
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnAfterHandleStockOut(var TempBETFNMDEProcess: Record "BET FN MDE Process" temporary; var WarehouseActivityHeader: Record "Warehouse Activity Header")
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnFillNextForPickFieldsMDEProcFromWhseActivLineAfterFillArrays(var TempBETFNMDEProcess: Record "BET FN MDE Process" temporary; var TempWarehouseActivityLine: Record "Warehouse Activity Line" temporary; Item: Record Item; ItemVariant: Record "Item Variant"; Bin: Record Bin; var FillNextTextArray1: array[5] of Text; var FillNextTextArray2: array[5] of Text)
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnGetNextWhseActivityLineForPickingBeforeSetCurrKey(WarehouseActivityHeader: Record "Warehouse Activity Header"; var WarehouseActivityLine: Record "Warehouse Activity Line"; var TempBETFNMDEProcess: Record "BET FN MDE Process" temporary; Location: Record Location; var IsHandled: Boolean)
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnCheckBarcodeInWhsActLineBeforeSetCurrKey(BETFNMDEProcess: Record "BET FN MDE Process"; var WarehouseActivityLine: Record "Warehouse Activity Line"; var IsHandled: Boolean)
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnBeforeGetNextWarehouseActitvityLine(var TempBETFNMDEProcess: Record "BET FN MDE Process" temporary; var IsHandled: Boolean)
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnSetWarehouseActivityLineFilterBeforeSetCurrKey(var WarehouseActivityLine: Record "Warehouse Activity Line"; TempBETFNMDEProcess: Record "BET FN MDE Process" temporary; var TempWarehouseActivityLine: Record "Warehouse Activity Line" temporary; var IsHandled: Boolean)
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnBeforeInitMDEProcessFromPick(var BETFNMDEProcess: Record "BET FN MDE Process"; WarehouseActivityHeader: Record "Warehouse Activity Header"; WarehouseDocumentNo: Code[20]; var IsHandled: Boolean)
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnAfterScanWhseDocumentInitializedProcess(var TempBETFNMDEProcess: Record "BET FN MDE Process" temporary; var WarehouseActivityHeader: Record "Warehouse Activity Header"; var WarehouseActivityLine: Record "Warehouse Activity Line"; Value: Text; var ErrorText: Text; PreviousSrcDocNo: Code[20]; var Result: Boolean)
    begin
    end;

    #endregion Eventpublisher
}
