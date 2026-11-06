/// <summary>
/// 
/// 
/// Modules: [pmde]
/// </summary>
codeunit 5407671 "BET FN MDE Post Documents"
{
    TableNo = "BET FN MDE Process";
    Access = Public;
    Permissions = tabledata "BET FN BE Warehouse Setup" = r,
        tabledata "BET FN MDE Process" = m,
        tabledata "BET FN Scan Check Header" = r,
        tabledata "BET FN Scan Check Line" = r,
        tabledata "Bin" = r,
        tabledata "Bin Content" = r,
        tabledata "Item" = r,
        tabledata "Item Variant" = r,
        tabledata "Location" = r,
        tabledata "Warehouse Activity Header" = r,
        tabledata "Warehouse Activity Line" = r,
        tabledata "Warehouse Journal Batch" = r,
        tabledata "Warehouse Journal Template" = r,
        tabledata "Warehouse Receipt Header" = r;

    var
        TempFreePutAwayLastScanResult: Record "BET FN MDE Process" temporary;
        TempFreePutAwayScanResult: Record "BET FN MDE Process" temporary;
        TempFreeTakeLastScanResult: Record "BET FN MDE Process" temporary;
        TempFreeTakeScanResult: Record "BET FN MDE Process" temporary;
        TempPickingScanResult: Record "BET FN MDE Process" temporary;
        TempPutAwayScanResult: Record "BET FN MDE Process" temporary;
        TempReceiptScanResult: Record "BET FN MDE Process" temporary;
        BinNotFoundErr: Label 'The scanned bin does not exist in the selected location.';
        BinNotFoundDetailedErr: Label 'Bin %1 does not exist in location %2.', Comment = '%1 = scanned bin, %2 = location code';

    trigger OnRun()
    begin
        ProcessInput(Rec);
    end;

    #region Process

    /// <summary>
    /// 
    /// </summary>
    /// <param name="BETFNMDEProcess"></param>
    /// <returns></returns>
    procedure ProcessInput(var BETFNMDEProcess: Record "BET FN MDE Process"): Boolean
    var
        IsHandled: Boolean;
        ReturnParamEventPub: Boolean;
        TypeInProgressErr: Label 'Type %1 in progress.', Comment = '%1: MDE process type';
    begin
        OnBeforeProcessInput(BETFNMDEProcess, ReturnParamEventPub, IsHandled);
        if IsHandled then
            exit(ReturnParamEventPub);

        //Fall Unterscheidungen
        //0 Wareneingang erfassen
        //1. Einlagerung WE
        //1.1 Einlagerung WE mit Einlagerung (NAV Standard) --> OFFEN!
        //1.2 Einlagerung WE ohne Einlagerung (nicht Nav Standard)

        //2. Freie Entnahme
        //3. Freie Einlagerung
        //4. Kommissionierung
        //5. Multi Kommissionierung
        //6. Ein Artikel Komissionierung (Copy von Multi Komm, da aber nur mit einem Behälter gescannt wird, kann somit dann die Scan Reihenfolge geändert werden (ohne Behälter vielleicht)
        //7. Inventur --> offen
        //8. Korrekturbeleg --> offen
        case BETFNMDEProcess."Process Type" of
            //0. WE Erfassen
            BETFNMDEProcess."Process Type"::"Scan Whse. Receipt":
                ProcessInputWhseReceipt(BETFNMDEProcess);
            //1. Einlagerung
            BETFNMDEProcess."Process Type"::"Put-away from Receipt":
                if not ProcessInputPutAwayWhseReceipt(BETFNMDEProcess) then
                    exit(false);
            //2. Freie Entnahme
            BETFNMDEProcess."Process Type"::"Free Take":
                if not ProcessInputFreeTake(BETFNMDEProcess) then
                    exit(false);
            //3. Freie Einlagerung
            BETFNMDEProcess."Process Type"::"Free Put-away":
                if not ProcessInputFreePutAway(BETFNMDEProcess) then
                    exit(false);
            //4. Kommissionierung
            BETFNMDEProcess."Process Type"::Picking:
                if not ProcessInputPicking(BETFNMDEProcess) then
                    exit(false);
            //5. Multi Kommissionierung
            BETFNMDEProcess."Process Type"::"Multi Picking":
                ProcessInputMultiPicking(BETFNMDEProcess);
            //6. Ein Artikel Kommissionierung
            BETFNMDEProcess."Process Type"::"One Item Picking":
                exit(ProcessInputOneItemPicking(BETFNMDEProcess));
            else
                Error(TypeInProgressErr, Format(BETFNMDEProcess."Process Type"));
        end;
        exit(true);
    end;

    /// <summary>
    /// 
    /// </summary>
    /// <param name="BETFNMDEProcess"></param>
    /// <returns></returns>
    procedure ProcessInputWhseReceipt(var BETFNMDEProcess: Record "BET FN MDE Process"): Boolean
    var
        BETFNScanCheckHeader: Record "BET FN Scan Check Header";
        WarehouseReceiptHeader: Record "Warehouse Receipt Header";
        TempScanResult: Record "BET FN MDE Process" temporary;
        BETFNMDEGeneralMgt: Codeunit "BET FN MDE General Mgt";
        BETFNScanCheckMgt: Codeunit "BET FN Scan Check Mgt";
        ErrorText: Text;
        KnownIdentity: Boolean;
        ContextErr: Label 'Receipt %1 in location %2 is not ready for an item scan. Select its location and receipt and enter a positive quantity.', Comment = '%1 = receipt, %2 = location';
        ResultContextErr: Label 'Receipt %1 in location %2 does not match the prepared item scan. Scan the identity again in the selected receipt.', Comment = '%1 = receipt, %2 = location';
    begin
        TempScanResult := TempReceiptScanResult;
        Clear(TempReceiptScanResult);
        if (BETFNMDEProcess."Location Code" = '') or (BETFNMDEProcess."Whse. Receipt No." = '') then
            Error(ContextErr, BETFNMDEProcess."Whse. Receipt No.", BETFNMDEProcess."Location Code");
        if TempScanResult."Item No." = '' then
            if not BETFNMDEGeneralMgt.ResolveReceiptItemScan(BETFNMDEProcess."Scan Input", BETFNMDEProcess, TempScanResult, KnownIdentity, ErrorText) then
                RaiseTextError(ErrorText);
        if TempScanResult."Serial No." <> '' then
            BETFNMDEProcess.Quantity := 1;
        if BETFNMDEProcess.Quantity <= 0 then
            Error(ContextErr, BETFNMDEProcess."Whse. Receipt No.", BETFNMDEProcess."Location Code");
        if (TempScanResult."Location Code" <> BETFNMDEProcess."Location Code") or
           (TempScanResult."Whse. Receipt No." <> BETFNMDEProcess."Whse. Receipt No.") then
            Error(ResultContextErr, BETFNMDEProcess."Whse. Receipt No.", BETFNMDEProcess."Location Code");
        WarehouseReceiptHeader.Get(BETFNMDEProcess."Whse. Receipt No.");
        if WarehouseReceiptHeader."Location Code" <> BETFNMDEProcess."Location Code" then
            Error(ResultContextErr, BETFNMDEProcess."Whse. Receipt No.", BETFNMDEProcess."Location Code");
        BETFNScanCheckHeader.Get(BETFNScanCheckMgt.CreateScanDocument(WarehouseReceiptHeader, false));
        BETFNMDEProcess."Item No." := TempScanResult."Item No.";
        BETFNMDEProcess."Variant Code" := TempScanResult."Variant Code";
        BETFNMDEProcess.Colour := TempScanResult.Colour;
        BETFNMDEProcess."Size Run" := TempScanResult."Size Run";
        BETFNMDEProcess.Size := TempScanResult.Size;
        BETFNMDEProcess.GTIN := TempScanResult.GTIN;
        BETFNMDEProcess."Serial No." := TempScanResult."Serial No.";
        BETFNMDEProcess."Lot No." := TempScanResult."Lot No.";
        BETFNMDEProcess.Barcode := '';
        if StrLen(TempScanResult.GTIN) <= MaxStrLen(BETFNMDEProcess.Barcode) then
            BETFNMDEProcess.Barcode := CopyStr(TempScanResult.GTIN, 1, MaxStrLen(BETFNMDEProcess.Barcode));
        if TempScanResult."Serial No." <> '' then
            BETFNMDEProcess.Barcode := CopyStr(TempScanResult."Serial No.", 1, MaxStrLen(BETFNMDEProcess.Barcode))
        else
            if TempScanResult."Lot No." <> '' then
                BETFNMDEProcess.Barcode := CopyStr(TempScanResult."Lot No.", 1, MaxStrLen(BETFNMDEProcess.Barcode));
        BETFNScanCheckMgt.ControlReceiptScan(BETFNScanCheckHeader, TempScanResult, BETFNMDEProcess.Quantity, BETFNMDEProcess."Is Cancel");
        FillLastScannedFields(BETFNMDEProcess);
        BETFNMDEProcess.Quantity := GetInitQuantity();
        BETFNMDEProcess."Ready to Post" := false;
        BETFNMDEProcess."Scan Input" := '';
        BETFNMDEProcess.Barcode := '';
        BETFNMDEProcess."Is Cancel" := false;
        ClearItemFields(BETFNMDEProcess);
        BETFNMDEProcess."Serial No." := '';
        BETFNMDEProcess."Lot No." := '';
        BETFNMDEProcess.GTIN := '';
        exit(true);
    end;

    procedure SetReceiptScanResult(ScanResult: Record "BET FN MDE Process" temporary)
    begin
        TempReceiptScanResult := ScanResult;
    end;

    procedure SetPickingScanResult(ScanResult: Record "BET FN MDE Process" temporary)
    begin
        TempPickingScanResult := ScanResult;
    end;

    procedure SetPutAwayScanResult(ScanResult: Record "BET FN MDE Process" temporary)
    begin
        TempPutAwayScanResult := ScanResult;
    end;

    procedure SetFreeTakeScanResult(ScanResult: Record "BET FN MDE Process" temporary; LastScanResult: Record "BET FN MDE Process" temporary)
    begin
        TempFreeTakeScanResult := ScanResult;
        TempFreeTakeLastScanResult := LastScanResult;
    end;

    procedure SetFreePutAwayScanResult(ScanResult: Record "BET FN MDE Process" temporary; LastScanResult: Record "BET FN MDE Process" temporary)
    begin
        TempFreePutAwayScanResult := ScanResult;
        TempFreePutAwayLastScanResult := LastScanResult;
    end;

    /// <summary>
    /// Process scanned input from mde put away from receipt.                                                                                                                
    /// </summary>
    /// <param name="BETFNMDEProcess">MDE Buffer Table</param>
    /// <returns>true if scanned input could be processed, false if scanned input could not be processed</returns>
    procedure ProcessInputPutAwayWhseReceipt(var BETFNMDEProcess: Record "BET FN MDE Process"): Boolean
    var
        Bin: Record Bin;
        TempScanResult: Record "BET FN MDE Process" temporary;
        BETFNMDEGeneralMgt: Codeunit "BET FN MDE General Mgt";
        ErrorText: Text;
        HasError: Boolean;
        IsHandled: Boolean;
        KnownIdentity: Boolean;
        BETFNMDEScannedValue: Enum "BET FN MDE Scanned Value";
        ScanContextErr: Label 'Put-away %1 in location %2 does not match the prepared item scan. Scan the identity again in the selected process.', Comment = '%1 = document, %2 = location';

    begin
        HasError := false;
        IsHandled := false;
        OnBeforeProcessInputPutAwayWhseReceipt(BETFNMDEProcess, HasError, IsHandled);
        if IsHandled then
            exit(not HasError);
        // Reihenfolge immer
        // 1. Barcode
        // 2. Stellplatz
        if BETFNMDEProcess."Scan State" = 0 then begin
            TempScanResult := TempPutAwayScanResult;
            Clear(TempPutAwayScanResult);
            BETFNMDEScannedValue := BETFNMDEScannedValue::EAN;
        end else
            BETFNMDEScannedValue := BETFNMDEGeneralMgt.WhatIsScanned(BETFNMDEProcess."Scan Input");

        case BETFNMDEProcess."Scan State" of
            0:
                begin
                    HasError := false;
                    IsHandled := false;
                    OnProcessInputPutAwayWhseReceiptOnBeforeProcessScanState0(BETFNMDEProcess, BETFNMDEScannedValue, HasError, IsHandled);
                    if IsHandled then begin
                        OnProcessInputPutAwayWhseReceiptOnAfterProcessScanState0(BETFNMDEProcess, BETFNMDEScannedValue);
                        exit(not HasError);
                    end;
                    if TempScanResult."Item No." = '' then
                        if not BETFNMDEGeneralMgt.ResolvePutAwayItemScan(BETFNMDEProcess."Scan Input", BETFNMDEProcess, TempScanResult, KnownIdentity, ErrorText) then begin
                            if not KnownIdentity then
                                if BETFNMDEGeneralMgt.WhatIsScanned(BETFNMDEProcess."Scan Input") = BETFNMDEScannedValue::Bin then
                                    ErrorText := BETFNMDEGeneralMgt.GetScanEANFirstError();
                            RaiseTextError(ErrorText);
                        end;
                    if (TempScanResult."Location Code" <> BETFNMDEProcess."Location Code") or
                       (TempScanResult."Source Document No." <> BETFNMDEProcess."Source Document No.") then
                        Error(ScanContextErr, BETFNMDEProcess."Source Document No.", BETFNMDEProcess."Location Code");

                    BETFNMDEProcess.Barcode := TempScanResult.Barcode;
                    BETFNMDEProcess."Item No." := TempScanResult."Item No.";
                    BETFNMDEProcess."Variant Code" := TempScanResult."Variant Code";
                    BETFNMDEProcess."Item Descr." := TempScanResult."Item Descr.";
                    BETFNMDEProcess.Colour := TempScanResult.Colour;
                    BETFNMDEProcess."Colour Description" := TempScanResult."Colour Description";
                    BETFNMDEProcess."Size Run" := TempScanResult."Size Run";
                    BETFNMDEProcess.Size := TempScanResult.Size;
                    BETFNMDEProcess.GTIN := TempScanResult.GTIN;
                    BETFNMDEProcess."Serial No." := TempScanResult."Serial No.";
                    BETFNMDEProcess."Lot No." := TempScanResult."Lot No.";
                    BETFNMDEProcess."First Bin allready ass." := '';
                    BETFNMDEProcess."First Bin allready ass. Desc." := '';
                    BETFNMDEProcess."First Bin allready ass. Qty" := 0;
                    // When a put-away document is selected, suggest the bin from the document
                    // (Place line). Fall back to SetFirstCurrentBin (zone-group based) only
                    // when no document is active.
                    if BETFNMDEProcess."Source Document No." <> '' then
                        SetBinSuggestionFromPutAwayDoc(BETFNMDEProcess)
                    else
                        SetFirstCurrentBin(BETFNMDEProcess);
                    if TempScanResult."Serial No." <> '' then
                        BETFNMDEProcess.Quantity := 1
                    else
                        if BETFNMDEProcess.Quantity <= 0 then
                            BETFNMDEProcess.Quantity := GetInitQuantity();
                    BETFNMDEProcess."Ready to Post" := false;
                    BETFNMDEProcess."Scan Input" := '';
                    BETFNMDEProcess."Bin Code" := '';
                    BETFNMDEProcess."Scan State" := 1;
                    if not BETFNMDEProcess.IsTemporary() then
                        BETFNMDEProcess.Modify();
                    OnProcessInputPutAwayWhseReceiptOnAfterProcessScanState0(BETFNMDEProcess, BETFNMDEScannedValue);

                    exit(true);
                end;
            1:
                begin
                    HasError := false;
                    IsHandled := false;
                    OnProcessInputPutAwayWhseReceiptOnBeforeProcessScanState1(BETFNMDEProcess, BETFNMDEScannedValue, HasError, IsHandled);
                    if IsHandled then begin
                        OnProcessInputPutAwayWhseReceiptOnAfterProcessScanState1(BETFNMDEProcess, BETFNMDEScannedValue, HasError, IsHandled);
                        exit(not HasError);
                    end;
                    //2. Stellplatz

                    if BETFNMDEScannedValue <> BETFNMDEScannedValue::Bin then
                        RaiseTextError(BETFNMDEGeneralMgt.GetScanBinFirst());
                    if Bin.Get(CopyStr(BETFNMDEProcess."Location Code", 1, MaxStrLen(Bin."Location Code")), BETFNMDEProcess."Scan Input") then begin
                        if BETFNMDEProcess."Item No." = '' then
                            RaiseTextError(BETFNMDEGeneralMgt.GetScanEANFirstError());
                        if BETFNMDEProcess.Quantity = 0 then
                            RaiseTextError(BETFNMDEGeneralMgt.GetMissingQuantityErr());

                        BETFNMDEProcess."Bin Code" := Bin.Code;
                        BETFNMDEProcess."Ready to Post" := false;
                        BETFNMDEProcess."Scan Input" := '';

                        //Sperrkennzeichen prüfen
                        CheckBlockValues(BETFNMDEProcess, Bin);

                        BETFNMDEProcess."Ready to Post" := true;

                        BETFNMDEProcess."Scan State" := 0;
                        if not BETFNMDEProcess.IsTemporary() then
                            BETFNMDEProcess.Modify();
                        OnProcessInputPutAwayWhseReceiptOnAfterProcessScanState1(BETFNMDEProcess, BETFNMDEScannedValue, HasError, IsHandled);
                        if IsHandled then
                            exit(not HasError);

                    end else
                        RaiseBinNotFoundError(BETFNMDEProcess."Scan Input", BETFNMDEProcess."Location Code");
                end;
        end;

        if BETFNMDEProcess."Ready to Post" then begin
            if BETFNMDEProcess."Is Cancel" then
                BETFNMDEGeneralMgt.CheckMDEProcessForCancel(BETFNMDEProcess);
            if BETFNMDEProcess."Source Document No." <> '' then
                RegisterPutAwayDocument(BETFNMDEProcess)
            else
                RegisterBinMovement(BETFNMDEProcess);
            OnProcessInputPutAwayWhseReceiptOnAfterRegisterBinMovement(BETFNMDEProcess);
            BETFNMDEProcess."Is Cancel" := false;
            BETFNMDEProcess."Bin Code" := '';
            BETFNMDEProcess.Barcode := '';
            BETFNMDEProcess.Quantity := GetInitQuantity();
            ClearItemFields(BETFNMDEProcess);
            exit(true);
        end;

        exit(false);
    end;

    /// <summary>
    /// Process scanned input from MDE Free Take page.
    /// </summary>
    /// <param name="TempBETFNMDEProcess">MDE Buffer Table</param>
    /// <returns>true if scanned input could be processed, false if scanned input could not be processed</returns>
    procedure ProcessInputFreeTake(var TempBETFNMDEProcess: Record "BET FN MDE Process" temporary): Boolean
    var
        Bin: Record Bin;
        ItemVariant: Record "Item Variant";
        TempLastScanResult: Record "BET FN MDE Process" temporary;
        TempScanResult: Record "BET FN MDE Process" temporary;
        BETFNMDEGeneralMgt: Codeunit "BET FN MDE General Mgt";
        HasError: Boolean;
        IsHandled: Boolean;
        KnownIdentity: Boolean;
        BETFNMDEScannedValue: Enum "BET FN MDE Scanned Value";
        ErrorText: Text;
        CancelIdentityErr: Label 'Free take of item %1 in location %2 from bin %3 to bin %4 can cancel only the last successful scan with the same item, variant, serial and lot. Check the last scan and its remaining quantity.', Comment = '%1 = item, %2 = location, %3 = source bin, %4 = target bin';
    begin
        TempScanResult := TempFreeTakeScanResult;
        Clear(TempFreeTakeScanResult);
        TempLastScanResult := TempFreeTakeLastScanResult;
        Clear(TempFreeTakeLastScanResult);
        OnBeforeProcessInputFreeTake(TempBETFNMDEProcess, HasError, IsHandled);
        if IsHandled then
            exit(not HasError);
        // Reihenfolge freie Entnahme

        // 1. Zielstellplatz (Transport)
        // 2. Quellstellplatz
        // 3. EAN (Barcode, Menge kann vorher mit gegeben werden)
        if not BETFNMDEGeneralMgt.CheckLocationMDEBuffer(TempBETFNMDEProcess, ErrorText) then
            RaiseTextError(ErrorText);

        if TempScanResult."Item No." <> '' then
            BETFNMDEScannedValue := BETFNMDEScannedValue::EAN
        else begin
            BETFNMDEScannedValue := BETFNMDEGeneralMgt.WhatIsScanned(TempBETFNMDEProcess."Scan Input");
            if (TempBETFNMDEProcess."Scan State" in [1, 2]) and (TempBETFNMDEProcess."Bin Code" = '') then
                if not (BETFNMDEScannedValue in [BETFNMDEScannedValue::Bin, BETFNMDEScannedValue::Location]) then
                    RaiseTextError(BETFNMDEGeneralMgt.GetMissingSourceBinErr());
            if TempBETFNMDEProcess."Scan State" in [1, 2] then
                if BETFNMDEScannedValue <> BETFNMDEScannedValue::Bin then begin
                    if not BETFNMDEGeneralMgt.ResolveFreeTakeItemScan(TempBETFNMDEProcess."Scan Input", TempBETFNMDEProcess, TempScanResult, KnownIdentity, ErrorText) then
                        RaiseTextError(ErrorText);
                    BETFNMDEScannedValue := BETFNMDEScannedValue::EAN;
                end;
        end;

        case TempBETFNMDEProcess."Scan State" of
            0:
                begin
#pragma warning disable AL0432
                    OnProcessInputFreeTakeOnBeforeProcScanState0(TempBETFNMDEProcess, BETFNMDEScannedValue, HasError, IsHandled);
#pragma warning restore AL0432
                    OnProcessInputFreeTakeOnBeforeProcScanSt0(TempBETFNMDEProcess, BETFNMDEScannedValue, HasError, IsHandled);

                    if IsHandled then
                        exit(not HasError);
                    //1. Ziel
                    if BETFNMDEScannedValue <> BETFNMDEScannedValue::Bin then
                        RaiseTextError(BETFNMDEGeneralMgt.GetMissingTargetBinErr());

                    Bin.Get(CopyStr(TempBETFNMDEProcess."Location Code", 1, MaxStrLen(Bin."Location Code")), TempBETFNMDEProcess."Scan Input");

                    TempBETFNMDEProcess."Transfer Bin Code" := Bin.Code;
                    TempBETFNMDEProcess."Transfer Bin Scanned Descr." := Bin.Description;
                    TempBETFNMDEProcess."Bin Code" := '';
                    TempBETFNMDEProcess."Bin Scanned Descr." := '';
                    CheckBlockValues(TempBETFNMDEProcess, Bin);
                    TempBETFNMDEProcess."Scan State" := 1;
                    ClearMDEProcessFieldsAfterBinScan(TempBETFNMDEProcess);

#pragma warning disable AL0432
                    OnProcessInputFreeTakeOnAfterProcScanState0(TempBETFNMDEProcess, BETFNMDEScannedValue, HasError, IsHandled);
#pragma warning restore AL0432
                    OnProcessInputFreeTakeOnAfterProcScanSt0(TempBETFNMDEProcess, BETFNMDEScannedValue, HasError, IsHandled);

                    if IsHandled then
                        exit(not HasError);

                    exit(true);
                end;
            1:
                begin
#pragma warning disable AL0432
                    OnProcessInputFreeTakeOnBeforeProcScanState1(TempBETFNMDEProcess, BETFNMDEScannedValue, HasError, IsHandled);
#pragma warning restore AL0432
                    OnProcessInputFreeTakeOnBeforeProcessScanSt1(TempBETFNMDEProcess, BETFNMDEScannedValue, HasError, IsHandled);

                    if IsHandled then
                        exit(not HasError);
                    //2. Quelle oder EAN

                    case BETFNMDEScannedValue of
                        BETFNMDEScannedValue::Bin:
                            begin
                                ProcessSourceBinScanFreeTake(TempBETFNMDEProcess, BETFNMDEScannedValue, Bin);
                                exit(true);
                            end;
                        BETFNMDEScannedValue::EAN:
                            ProcessEANScanFreeTake(TempBETFNMDEProcess, BETFNMDEScannedValue, ItemVariant, TempScanResult);
                        else
                            RaiseTextError(BETFNMDEGeneralMgt.GetMissingSourceBinErr());
                    end;

#pragma warning disable AL0432
                    OnProcessInputFreeTakeOnAfterProcScanState1(TempBETFNMDEProcess, BETFNMDEScannedValue, HasError, IsHandled);
#pragma warning restore AL0432
                    OnProcessInputFreeTakeOnAfterProcScanSt1(TempBETFNMDEProcess, BETFNMDEScannedValue, HasError, IsHandled);

                    if IsHandled then
                        exit(not HasError);
                end;

            2:
                begin
#pragma warning disable AL0432
                    OnProcessInputFreeTakeOnBeforeProcScanState2(TempBETFNMDEProcess, BETFNMDEScannedValue, HasError, IsHandled);
#pragma warning restore AL0432
                    OnProcessInputFreeTakeOnBeforeProcScanSt2(TempBETFNMDEProcess, BETFNMDEScannedValue, HasError, IsHandled);

                    if IsHandled then
                        exit(not HasError);

                    // EAN oder Quellstellplatz
                    case BETFNMDEScannedValue of
                        BETFNMDEScannedValue::Bin:
                            begin
                                ProcessSourceBinScanFreeTake(TempBETFNMDEProcess, BETFNMDEScannedValue, Bin);
                                exit(true);
                            end;
                        BETFNMDEScannedValue::EAN:
                            ProcessEANScanFreeTake(TempBETFNMDEProcess, BETFNMDEScannedValue, ItemVariant, TempScanResult);
                        else
                            RaiseTextError(BETFNMDEGeneralMgt.GetMissingSourceBinErr());
                    end;

#pragma warning disable AL0432
                    OnProcessInputFreeTakeOnAfterProcScanState2(TempBETFNMDEProcess, BETFNMDEScannedValue, HasError, IsHandled);
#pragma warning restore AL0432
                    OnProcessInputFreeTakeOnAfterProcScanSt2(TempBETFNMDEProcess, BETFNMDEScannedValue, HasError, IsHandled);

                    if IsHandled then
                        exit(not HasError);
                end;
        end;

        if TempBETFNMDEProcess."Ready to Post" then begin
            if TempBETFNMDEProcess."Is Cancel" then begin
                if TempLastScanResult."Item No." <> '' then begin
                    if (TempLastScanResult."Item No." <> TempBETFNMDEProcess."Item No.") or
                       (TempLastScanResult."Variant Code" <> TempBETFNMDEProcess."Variant Code") or
                       (TempLastScanResult."Serial No." <> TempBETFNMDEProcess."Serial No.") or
                       (TempLastScanResult."Lot No." <> TempBETFNMDEProcess."Lot No.") or
                       (TempLastScanResult."Location Code" <> TempBETFNMDEProcess."Location Code") or
                       (TempLastScanResult."Bin Code" <> TempBETFNMDEProcess."Bin Code") or
                       (TempLastScanResult."Transfer Bin Code" <> TempBETFNMDEProcess."Transfer Bin Code") or
                       (TempLastScanResult.Quantity < TempBETFNMDEProcess.Quantity) then
                        Error(CancelIdentityErr, TempBETFNMDEProcess."Item No.", TempBETFNMDEProcess."Location Code", TempBETFNMDEProcess."Bin Code", TempBETFNMDEProcess."Transfer Bin Code");
                end else
                    if (TempBETFNMDEProcess.Barcode = '') or (TempBETFNMDEProcess."Serial No." <> '') or (TempBETFNMDEProcess."Lot No." <> '') or
                       (TempBETFNMDEProcess."Last Item No. Scanned" <> TempBETFNMDEProcess."Item No.") or
                       (TempBETFNMDEProcess."Last Item Variant Scanned" <> TempBETFNMDEProcess."Variant Code") then
                        Error(CancelIdentityErr, TempBETFNMDEProcess."Item No.", TempBETFNMDEProcess."Location Code", TempBETFNMDEProcess."Bin Code", TempBETFNMDEProcess."Transfer Bin Code");
                BETFNMDEGeneralMgt.CheckMDEProcessForCancel(TempBETFNMDEProcess);
            end;
            RegisterBinMovement(TempBETFNMDEProcess);
            TempBETFNMDEProcess."Is Cancel" := false;
            TempBETFNMDEProcess.Barcode := '';
            //nach Buchung sollen Stellplätze stehen bleiben!
            //  BETFNMDEProcess."Bin Code" := '';
            //  BETFNMDEProcess."Bin Scanned Descr." := '';
            //  BETFNMDEProcess."Transfer Bin Code" := ;
            //  BETFNMDEProcess."Transfer Bin Scanned Descr." := '';
            TempBETFNMDEProcess.Quantity := GetInitQuantity();
            TempBETFNMDEProcess."Ready to Post" := false;
            TempBETFNMDEProcess."Scan Input" := '';
            ClearItemFields(TempBETFNMDEProcess);
            exit(true);
        end;
        exit(false);
    end;

    /// <summary>
    /// Process Scan Source Bin for MDE Page Free Take.
    /// </summary>
    /// <param name="TempBETFNMDEProcess">MDE Buffer Table</param>
    /// <param name="BETFNMDEScannedValue">Enum MDE Scanned Value</param>
    /// <param name="Bin">Bin</param>
    local procedure ProcessSourceBinScanFreeTake(var TempBETFNMDEProcess: Record "BET FN MDE Process" temporary; BETFNMDEScannedValue: Enum "BET FN MDE Scanned Value"; var Bin: Record Bin)
    var
        BETFNMDEGeneralMgt: Codeunit "BET FN MDE General Mgt";
        IsHandled: Boolean;
    begin
        OnBeforeProcessSourceBinScanFreeTake(TempBETFNMDEProcess, BETFNMDEScannedValue, Bin, IsHandled);
        if IsHandled then
            exit;

        if BETFNMDEScannedValue <> BETFNMDEScannedValue::Bin then
            RaiseTextError(BETFNMDEGeneralMgt.GetMissingSourceBinErr());

        Bin.Get(CopyStr(TempBETFNMDEProcess."Location Code", 1, MaxStrLen(Bin."Location Code")), TempBETFNMDEProcess."Scan Input");

        TempBETFNMDEProcess."Bin Code" := Bin.Code;
        TempBETFNMDEProcess."Bin Scanned Descr." := Bin.Description;
        CheckBlockValues(TempBETFNMDEProcess, Bin);
        TempBETFNMDEProcess."Scan State" := 2;
        ClearMDEProcessFieldsAfterBinScan(TempBETFNMDEProcess);
        OnAfterProcessSourceBinScanFreeTake(TempBETFNMDEProcess, BETFNMDEScannedValue, Bin);
    end;

    /// <summary>
    /// Process Scan EAN for MDE Page Free Take.
    /// </summary>
    /// <param name="TempBETFNMDEProcess">MDE Buffer Table</param>
    /// <param name="BETFNMDEScannedValue">Enum MDE Scanned Value</param>
    /// <param name="ItemVariant">Item Variant Table</param>
    /// <param name="ScanResult">Resolved item, variant and tracking identity.</param>
    local procedure ProcessEANScanFreeTake(var TempBETFNMDEProcess: Record "BET FN MDE Process" temporary; BETFNMDEScannedValue: Enum "BET FN MDE Scanned Value"; var ItemVariant: Record "Item Variant"; ScanResult: Record "BET FN MDE Process" temporary)
    var
        BETFNMDEGeneralMgt: Codeunit "BET FN MDE General Mgt";
        IsHandled: Boolean;
        ContextErr: Label 'Free take in location %1 from bin %2 to bin %3 does not match the prepared item scan. Scan the identity again after selecting both bins.', Comment = '%1 = location, %2 = source bin, %3 = target bin';
        QuantityErr: Label 'Free take of item %1 in location %2 from bin %3 requires a positive quantity. Enter the quantity and scan the identity again.', Comment = '%1 = item, %2 = location, %3 = source bin';
    begin
        OnBeforeProcessEANScanFreeTake(TempBETFNMDEProcess, BETFNMDEScannedValue, ItemVariant, IsHandled);
        if IsHandled then
            exit;

        if BETFNMDEScannedValue <> BETFNMDEScannedValue::EAN then
            RaiseTextError(BETFNMDEGeneralMgt.GetScanEANFirstError());

        if TempBETFNMDEProcess."Transfer Bin Code" = '' then
            RaiseTextError(BETFNMDEGeneralMgt.GetMissingTargetBinErr());
        if TempBETFNMDEProcess."Bin Code" = '' then
            RaiseTextError(BETFNMDEGeneralMgt.GetMissingSourceBinErr());
        if (ScanResult."Item No." = '') or
           (ScanResult."Location Code" <> TempBETFNMDEProcess."Location Code") or
           (ScanResult."Bin Code" <> TempBETFNMDEProcess."Bin Code") or
           (ScanResult."Transfer Bin Code" <> TempBETFNMDEProcess."Transfer Bin Code") then
            Error(ContextErr, TempBETFNMDEProcess."Location Code", TempBETFNMDEProcess."Bin Code", TempBETFNMDEProcess."Transfer Bin Code");
        if ScanResult."Serial No." <> '' then
            TempBETFNMDEProcess.Quantity := 1;
        if TempBETFNMDEProcess.Quantity <= 0 then
            Error(QuantityErr, ScanResult."Item No.", TempBETFNMDEProcess."Location Code", TempBETFNMDEProcess."Bin Code");

        TempBETFNMDEProcess.Barcode := ScanResult.Barcode;
        TempBETFNMDEProcess."Item No." := ScanResult."Item No.";
        TempBETFNMDEProcess."Variant Code" := ScanResult."Variant Code";
        TempBETFNMDEProcess."Item Descr." := ScanResult."Item Descr.";
        TempBETFNMDEProcess.Colour := ScanResult.Colour;
        TempBETFNMDEProcess."Colour Description" := ScanResult."Colour Description";
        TempBETFNMDEProcess."Size Run" := ScanResult."Size Run";
        TempBETFNMDEProcess.Size := ScanResult.Size;
        TempBETFNMDEProcess.GTIN := ScanResult.GTIN;
        TempBETFNMDEProcess."Serial No." := ScanResult."Serial No.";
        TempBETFNMDEProcess."Lot No." := ScanResult."Lot No.";
        Clear(ItemVariant);
        if ScanResult."Variant Code" <> '' then
            ItemVariant.Get(ScanResult."Item No.", ScanResult."Variant Code");
        TempBETFNMDEProcess."Ready to Post" := true;
        TempBETFNMDEProcess."Scan State" := 1;
        OnAfterProcessEANScanFreeTake(TempBETFNMDEProcess, BETFNMDEScannedValue, ItemVariant);
    end;

    /// <summary>
    /// Clear MDE Process Fields.
    /// </summary>
    /// <param name="TempBETFNMDEProcess">MDE Buffer Table</param>
    local procedure ClearMDEProcessFieldsAfterBinScan(var TempBETFNMDEProcess: Record "BET FN MDE Process" temporary)
    begin
        TempBETFNMDEProcess.Barcode := '';
        TempBETFNMDEProcess.Quantity := GetInitQuantity();
        TempBETFNMDEProcess."Ready to Post" := false;
        TempBETFNMDEProcess."Scan Input" := '';
        if TempBETFNMDEProcess."Process Type" = TempBETFNMDEProcess."Process Type"::"Free Take" then
            ClearItemFields(TempBETFNMDEProcess);
        OnAfterClearMDEProcessFieldsAfterBinScan(TempBETFNMDEProcess);
    end;

    /// <summary>
    /// Process scan input MDE FreePutAway.
    /// </summary>
    /// <param name="TempBETFNMDEProcess">MDE Buffer Table</param>
    /// <returns>true, if scan input could be processed, otherwise false.</returns>
    procedure ProcessInputFreePutAway(var TempBETFNMDEProcess: Record "BET FN MDE Process" temporary): Boolean
    var
        TempLastScanResult: Record "BET FN MDE Process" temporary;
        BETFNMDEGeneralMgt: Codeunit "BET FN MDE General Mgt";
        HasError: Boolean;
        IsHandled: Boolean;
        KnownIdentity: Boolean;
        BETFNMDEScannedValue: Enum "BET FN MDE Scanned Value";
        ErrorText: Text;
        CancelIdentityErr: Label 'Free put-away of item %1 in location %2 from bin %3 to bin %4 can cancel only the last successful scan with the same item, variant, serial and lot. Check the last scan and its remaining quantity.', Comment = '%1 = item, %2 = location, %3 = source bin, %4 = target bin';
    begin
        TempLastScanResult := TempFreePutAwayLastScanResult;
        Clear(TempFreePutAwayLastScanResult);
        // Reihenfolge freie Einlagerung
        // 1. Quellstellplatz (Transport)
        // 2. EAN
        // 3. Zielstellplatz
        OnBeforeProcessInputFreePutAway(TempBETFNMDEProcess, HasError, IsHandled);
        if IsHandled then begin
            Clear(TempFreePutAwayScanResult);
            exit(not HasError);
        end;

        if not BETFNMDEGeneralMgt.CheckLocationMDEBuffer(TempBETFNMDEProcess, ErrorText) then
            RaiseTextError(ErrorText);

        if not (TempBETFNMDEProcess."Scan State" in [1, 2]) then
            Clear(TempFreePutAwayScanResult);
        if TempFreePutAwayScanResult."Item No." <> '' then
            BETFNMDEScannedValue := BETFNMDEScannedValue::EAN
        else begin
            BETFNMDEScannedValue := BETFNMDEGeneralMgt.WhatIsScanned(TempBETFNMDEProcess."Scan Input");
            if TempBETFNMDEProcess."Scan State" in [1, 2] then
                if BETFNMDEScannedValue <> BETFNMDEScannedValue::Bin then begin
                    if not BETFNMDEGeneralMgt.ResolveFreePutAwayItemScan(TempBETFNMDEProcess."Scan Input", TempBETFNMDEProcess, TempFreePutAwayScanResult, KnownIdentity, ErrorText) then
                        RaiseTextError(ErrorText);
                    BETFNMDEScannedValue := BETFNMDEScannedValue::EAN;
                end;
        end;

        case TempBETFNMDEProcess."Scan State" of
            //Quellstellplatz
            0:
                begin
#pragma warning disable AL0432
                    OnProcessInputFreePutAwayOnBeforeProcScanState0(TempBETFNMDEProcess, BETFNMDEScannedValue, HasError, IsHandled);
#pragma warning restore AL0432
                    OnProcessInputFreePutAwayOnBeforeProcScanSt0(TempBETFNMDEProcess, BETFNMDEScannedValue, HasError, IsHandled);

                    if IsHandled then begin
                        Clear(TempFreePutAwayScanResult);
                        exit(not HasError);
                    end;

                    ProcessSourceBinScanFreePutAway(TempBETFNMDEProcess, BETFNMDEScannedValue);
                    TempBETFNMDEProcess."Scan State" := 1;

#pragma warning disable AL0432
                    OnProcessInputFreePutAwayOnAfterProcScanState0(TempBETFNMDEProcess, BETFNMDEScannedValue, HasError, IsHandled);
#pragma warning restore AL0432
                    OnProcessInputFreePutAwayOnAfterProcScanSt0(TempBETFNMDEProcess, BETFNMDEScannedValue, HasError, IsHandled);

                    if IsHandled then
                        exit(not HasError);
                    exit(true);
                end;

            //EAN
            1:
                begin
#pragma warning disable AL0432
                    OnProcessInputFreePutAwayOnBeforeProcScanState1(TempBETFNMDEProcess, BETFNMDEScannedValue, HasError, IsHandled);
#pragma warning restore AL0432
                    OnProcessInputFreePutAwayOnBeforeProcScanSt1(TempBETFNMDEProcess, BETFNMDEScannedValue, HasError, IsHandled);

                    if IsHandled then begin
                        Clear(TempFreePutAwayScanResult);
                        exit(not HasError);
                    end;

                    ProcessEANScanFreePutAway(TempBETFNMDEProcess, BETFNMDEScannedValue);
                    TempBETFNMDEProcess."Scan State" := 2;

#pragma warning disable AL0432
                    OnProcessInputFreePutAwayOnAfterProcScanState1(TempBETFNMDEProcess, BETFNMDEScannedValue, HasError, IsHandled);
#pragma warning restore AL0432
                    OnProcessInputFreePutAwayOnAfterProcScanSt1(TempBETFNMDEProcess, BETFNMDEScannedValue, HasError, IsHandled);

                    if IsHandled then
                        exit(not HasError);
                    exit(true);
                end;

            //Zielstellplatz
            2:
                begin
#pragma warning disable AL0432
                    OnProcessInputFreePutAwayOnBeforeProcScanState2(TempBETFNMDEProcess, BETFNMDEScannedValue, HasError, IsHandled);
#pragma warning restore AL0432
                    OnProcessInputFreePutAwayOnBeforeProcessScanSt2(TempBETFNMDEProcess, BETFNMDEScannedValue, HasError, IsHandled);
                    if IsHandled then begin
                        Clear(TempFreePutAwayScanResult);
                        exit(not HasError);
                    end;

                    case BETFNMDEScannedValue of
                        "BET FN MDE Scanned Value"::Bin:
                            begin
                                ProcessTargetBinScanFreePutAway(TempBETFNMDEProcess, BETFNMDEScannedValue);
                                TempBETFNMDEProcess."Scan State" := 1;
                            end;
                        BETFNMDEScannedValue::EAN:
                            begin
                                ProcessEANScanFreePutAway(TempBETFNMDEProcess, BETFNMDEScannedValue);
                                TempBETFNMDEProcess."Scan State" := 2;
                                exit(true);
                            end;
                        else
                            RaiseTextError(BETFNMDEGeneralMgt.GetMissingTargetBinErr());
                    end;

#pragma warning disable AL0432
                    OnProcessInputFreePutAwayOnAfterProcScanState2(TempBETFNMDEProcess, BETFNMDEScannedValue, HasError, IsHandled);
#pragma warning restore AL0432
                    OnProcessInputFreePutAwayOnAfterProcScanSt2(TempBETFNMDEProcess, BETFNMDEScannedValue, HasError, IsHandled);

                    if IsHandled then
                        exit(not HasError);
                end;
        end;

        if TempBETFNMDEProcess."Ready to Post" then begin
            if TempBETFNMDEProcess."Is Cancel" then begin
                if TempLastScanResult."Item No." <> '' then begin
                    if (TempLastScanResult."Item No." <> TempBETFNMDEProcess."Item No.") or
                       (TempLastScanResult."Variant Code" <> TempBETFNMDEProcess."Variant Code") or
                       (TempLastScanResult."Serial No." <> TempBETFNMDEProcess."Serial No.") or
                       (TempLastScanResult."Lot No." <> TempBETFNMDEProcess."Lot No.") or
                       (TempLastScanResult."Location Code" <> TempBETFNMDEProcess."Location Code") or
                       (TempLastScanResult."Transfer Bin Code" <> TempBETFNMDEProcess."Transfer Bin Code") or
                       (TempLastScanResult."Bin Code" <> TempBETFNMDEProcess."Bin Code") or
                       (TempLastScanResult.Quantity < TempBETFNMDEProcess.Quantity) then
                        Error(CancelIdentityErr, TempBETFNMDEProcess."Item No.", TempBETFNMDEProcess."Location Code", TempBETFNMDEProcess."Transfer Bin Code", TempBETFNMDEProcess."Bin Code");
                end else
                    if (TempBETFNMDEProcess.Barcode = '') or (TempBETFNMDEProcess."Serial No." <> '') or (TempBETFNMDEProcess."Lot No." <> '') or
                       (TempBETFNMDEProcess."Last Item No. Scanned" <> TempBETFNMDEProcess."Item No.") or
                       (TempBETFNMDEProcess."Last Item Variant Scanned" <> TempBETFNMDEProcess."Variant Code") then
                        Error(CancelIdentityErr, TempBETFNMDEProcess."Item No.", TempBETFNMDEProcess."Location Code", TempBETFNMDEProcess."Transfer Bin Code", TempBETFNMDEProcess."Bin Code");
                BETFNMDEGeneralMgt.CheckMDEProcessForCancel(TempBETFNMDEProcess);
            end;

            RegisterBinMovement(TempBETFNMDEProcess);
            TempBETFNMDEProcess."Is Cancel" := false;
            TempBETFNMDEProcess.Barcode := '';
            //nach Buchung soll nur die Quelle stehen bleiben!
            TempBETFNMDEProcess."Bin Code" := '';
            TempBETFNMDEProcess."Bin Scanned Descr." := '';
            TempBETFNMDEProcess."Scan Input" := '';
            TempBETFNMDEProcess.Quantity := GetInitQuantity();
            TempBETFNMDEProcess."Ready to Post" := false;
            ClearItemFields(TempBETFNMDEProcess);
            exit(true);
        end;

        exit(false);
    end;

    /// <summary>
    /// Process and check source bin scan MDE Free PutAway.
    /// </summary>
    /// <param name="TempBETFNMDEProcess">MDE Buffer Table</param>
    /// <param name="BETFNMDEScannedValue">The scanned value.</param>
    procedure ProcessSourceBinScanFreePutAway(var TempBETFNMDEProcess: Record "BET FN MDE Process" temporary; BETFNMDEScannedValue: Enum "BET FN MDE Scanned Value")
    var
        Bin: Record Bin;
        BETFNMDEGeneralMgt: Codeunit "BET FN MDE General Mgt";
        IsHandled: Boolean;
    begin
        OnBeforeProcessSourceBinScanFreePutAway(TempBETFNMDEProcess, BETFNMDEScannedValue, IsHandled);
        if IsHandled then
            exit;
        if BETFNMDEScannedValue <> BETFNMDEScannedValue::Bin then
            RaiseTextError(BETFNMDEGeneralMgt.GetMissingSourceBinErr());

        Bin.Get(CopyStr(TempBETFNMDEProcess."Location Code", 1, MaxStrLen(Bin."Location Code")), TempBETFNMDEProcess."Scan Input");

        TempBETFNMDEProcess."Transfer Bin Code" := Bin.Code;
        TempBETFNMDEProcess."Transfer Bin Scanned Descr." := Bin.Description;
        TempBETFNMDEProcess."Bin Code" := '';
        TempBETFNMDEProcess."Bin Scanned Descr." := '';
        TempBETFNMDEProcess.Quantity := GetInitQuantity();
        TempBETFNMDEProcess."Ready to Post" := false;
        TempBETFNMDEProcess."Scan Input" := '';

        ClearItemFields(TempBETFNMDEProcess);
        //Sperrkennzeichen prüfen
        CheckBlockValues(TempBETFNMDEProcess, Bin);
        OnAfterProcessSourceBinScanFreePutAway(Bin, TempBETFNMDEProcess, BETFNMDEScannedValue);
    end;

    /// <summary>
    /// Process and check EAN scan MDE Free PutAway.
    /// </summary>
    /// <param name="TempBETFNMDEProcess">MDE Buffer Table</param>
    /// <param name="BETFNMDEScannedValue">The scanned value.</param>
    procedure ProcessEANScanFreePutAway(var TempBETFNMDEProcess: Record "BET FN MDE Process" temporary; BETFNMDEScannedValue: Enum "BET FN MDE Scanned Value")
    var
        ItemVariant: Record "Item Variant";
        TempScanResult: Record "BET FN MDE Process" temporary;
        BETFNMDEGeneralMgt: Codeunit "BET FN MDE General Mgt";
        IsHandled: Boolean;
        KnownIdentity: Boolean;
        ErrorText: Text;
        ContextErr: Label 'Free put-away in location %1 from bin %2 does not match the prepared item scan. Select the source bin and scan the existing identity again.', Comment = '%1 = location, %2 = source bin';
        QuantityErr: Label 'Free put-away of item %1 in location %2 from bin %3 requires a positive quantity. Enter the quantity and scan the identity again.', Comment = '%1 = item, %2 = location, %3 = source bin';
    begin
        TempScanResult := TempFreePutAwayScanResult;
        Clear(TempFreePutAwayScanResult);
        OnBeforeProcessEANScanFreePutAway(TempBETFNMDEProcess, BETFNMDEScannedValue, IsHandled);
        if IsHandled then
            exit;
        if BETFNMDEScannedValue <> BETFNMDEScannedValue::EAN then
            RaiseTextError(BETFNMDEGeneralMgt.GetScanEANFirstError());

        if TempBETFNMDEProcess."Transfer Bin Code" = '' then
            RaiseTextError(BETFNMDEGeneralMgt.GetMissingSourceBinErr());

        if TempScanResult."Item No." = '' then
            if not BETFNMDEGeneralMgt.ResolveFreePutAwayItemScan(TempBETFNMDEProcess."Scan Input", TempBETFNMDEProcess, TempScanResult, KnownIdentity, ErrorText) then
                RaiseTextError(ErrorText);
        if (TempScanResult."Location Code" <> TempBETFNMDEProcess."Location Code") or
           (TempScanResult."Transfer Bin Code" <> TempBETFNMDEProcess."Transfer Bin Code") then
            Error(ContextErr, TempBETFNMDEProcess."Location Code", TempBETFNMDEProcess."Transfer Bin Code");
        if TempScanResult."Serial No." <> '' then
            TempBETFNMDEProcess.Quantity := 1;
        if TempBETFNMDEProcess.Quantity <= 0 then
            Error(QuantityErr, TempScanResult."Item No.", TempBETFNMDEProcess."Location Code", TempBETFNMDEProcess."Transfer Bin Code");
        TempBETFNMDEProcess.Barcode := TempScanResult.Barcode;
        TempBETFNMDEProcess."Item No." := TempScanResult."Item No.";
        TempBETFNMDEProcess."Variant Code" := TempScanResult."Variant Code";
        TempBETFNMDEProcess."Item Descr." := TempScanResult."Item Descr.";
        TempBETFNMDEProcess.Colour := TempScanResult.Colour;
        TempBETFNMDEProcess."Colour Description" := TempScanResult."Colour Description";
        TempBETFNMDEProcess."Size Run" := TempScanResult."Size Run";
        TempBETFNMDEProcess.Size := TempScanResult.Size;
        TempBETFNMDEProcess.GTIN := TempScanResult.GTIN;
        TempBETFNMDEProcess."Serial No." := TempScanResult."Serial No.";
        TempBETFNMDEProcess."Lot No." := TempScanResult."Lot No.";
        TempBETFNMDEProcess."Bin Code" := '';
        TempBETFNMDEProcess."Bin Scanned Descr." := '';
        TempBETFNMDEProcess."First Bin allready ass." := '';
        TempBETFNMDEProcess."First Bin allready ass. Desc." := '';
        TempBETFNMDEProcess."First Bin allready ass. Qty" := 0;
        if TempScanResult."Variant Code" <> '' then
            ItemVariant.Get(TempScanResult."Item No.", TempScanResult."Variant Code");
        SetFirstCurrentBin(TempBETFNMDEProcess);
        TempBETFNMDEProcess."Ready to Post" := false;
        OnAfterProcessEANScanFreePutAway(ItemVariant, TempBETFNMDEProcess, BETFNMDEScannedValue);
    end;

    /// <summary>
    /// Process and check target bin scan MDE Free PutAway.
    /// </summary>
    /// <param name="TempBETFNMDEProcess">MDE Buffer Table</param>
    /// <param name="BETFNMDEScannedValue">The scanned value.</param>
    procedure ProcessTargetBinScanFreePutAway(var TempBETFNMDEProcess: Record "BET FN MDE Process" temporary; BETFNMDEScannedValue: Enum "BET FN MDE Scanned Value")
    var
        Bin: Record Bin;
        BETFNMDEGeneralMgt: Codeunit "BET FN MDE General Mgt";
        IsHandled: Boolean;
    begin
        OnBeforeProcessTargetBinScanFreePutAway(TempBETFNMDEProcess, BETFNMDEScannedValue, IsHandled);
        if IsHandled then
            exit;
        if TempBETFNMDEProcess."Item No." = '' then
            RaiseTextError(BETFNMDEGeneralMgt.GetScanEANFirstError());

        if BETFNMDEScannedValue <> BETFNMDEScannedValue::Bin then
            RaiseTextError(BETFNMDEGeneralMgt.GetMissingTargetBinErr());

        Bin.Get(CopyStr(TempBETFNMDEProcess."Location Code", 1, MaxStrLen(Bin."Location Code")), TempBETFNMDEProcess."Scan Input");

        TempBETFNMDEProcess."Bin Code" := Bin.Code;
        TempBETFNMDEProcess."Bin Scanned Descr." := Bin.Description;
        TempBETFNMDEProcess."Ready to Post" := true;

        //Sperrkennzeichen prüfen
        CheckBlockValues(TempBETFNMDEProcess, Bin);

        //letzter Schritt, kein Modify notwendig
        OnAfterProcessTargetBinScanFreePutAway(Bin, TempBETFNMDEProcess, BETFNMDEScannedValue);
    end;

    /// <summary>
    /// Process scan input MDE Pick Whse. Activity Page
    /// </summary>
    /// <param name="BETFNMDEProcess"></param>
    /// <returns>true, if scanned input was processed, false if not</returns>
    procedure ProcessInputPicking(var BETFNMDEProcess: Record "BET FN MDE Process"): Boolean
    var
        Bin: Record Bin;
        ItemVariant: Record "Item Variant";
        Item: Record Item;
        TempScanResult: Record "BET FN MDE Process" temporary;
        BETFNMDEGeneralMgt: Codeunit "BET FN MDE General Mgt";
        BETFNMDEPickWhseMgt: Codeunit "BET FN MDE Pick Whse Mgt";
        IsHandled: Boolean;
        KnownIdentity: Boolean;
        BETFNMDEScannedValue: Enum "BET FN MDE Scanned Value";
        WrongBinErr: Label 'Scanned bin %1 is not the expected bin for picking. Please scan the correct bin %2.', Comment = '%1: Scanned bin (Input), %2: Expected bin (Field ''Next Bin Code For Pick'')';
        ScanContextErr: Label 'Picking %1 in location %2, bin %3 does not match the prepared item scan. Scan the identity again in the selected pick and bin.', Comment = '%1 = pick, %2 = location, %3 = bin';
        ErrorText: Text;
    begin
        TempScanResult := TempPickingScanResult;
        Clear(TempPickingScanResult);
        IsHandled := false;
        OnBeforeProcessInputPicking(BETFNMDEProcess, IsHandled);
        if IsHandled then
            exit(false);

        // Reihenfolge immer
        // 1. Stellplatz
        // 1.1 Leermeldung
        // 2. Barcode

        if BETFNMDEProcess."Is Stock Out" then begin
            BETFNMDEPickWhseMgt.HandleStockOut(BETFNMDEProcess);
            exit(true);
        end;

        if TempScanResult."Item No." <> '' then
            BETFNMDEScannedValue := BETFNMDEScannedValue::EAN
        else begin
            BETFNMDEScannedValue := BETFNMDEGeneralMgt.WhatIsScanned(BETFNMDEProcess."Scan Input");
            if BETFNMDEScannedValue <> BETFNMDEScannedValue::Bin then begin
                if not BETFNMDEGeneralMgt.ResolvePickingItemScan(BETFNMDEProcess."Scan Input", BETFNMDEProcess, TempScanResult, KnownIdentity, ErrorText) then
                    RaiseTextError(ErrorText);
                BETFNMDEScannedValue := BETFNMDEScannedValue::EAN;
            end;
        end;

        case BETFNMDEScannedValue of
            BETFNMDEScannedValue::Bin:
                begin
                    if (BETFNMDEProcess."Scan Input" <> BETFNMDEProcess."Next Bin Code For Pick") then
                        Error(WrongBinErr, BETFNMDEProcess."Scan Input", BETFNMDEProcess."Next Bin Code For Pick");
                    if not Bin.Get(CopyStr(BETFNMDEProcess."Location Code", 1, MaxStrLen(Bin."Location Code")), BETFNMDEProcess."Scan Input") then begin
                        //Regalnr.
                        Clear(Item);
                        Item.SetCurrentKey("Shelf No.");
                        Item.SetRange("Shelf No.", BETFNMDEProcess."Scan Input");
                        if not Item.IsEmpty() then
                            Bin.Code := BETFNMDEProcess."Scan Input";
                    end;
                    BETFNMDEProcess."Bin Code" := Bin.Code;
                    BETFNMDEProcess.Barcode := '';
                    ClearItemFields(BETFNMDEProcess);
                    BETFNMDEProcess."Serial No." := '';
                    BETFNMDEProcess."Lot No." := '';
                    BETFNMDEProcess.GTIN := '';
                    BETFNMDEProcess.Quantity := GetInitQuantity();
                    BETFNMDEProcess."Ready to Post" := false;
                    BETFNMDEProcess."Scan Input" := '';

                    //Sperrkennzeichen
                    CheckBlockValues(BETFNMDEProcess, Bin);
                    if not BETFNMDEProcess.IsTemporary() then
                        BETFNMDEProcess.Modify();
                    exit(true);
                end;
            BETFNMDEScannedValue::EAN:
                begin
                    if (TempScanResult."Process Type" <> BETFNMDEProcess."Process Type") or
                              (TempScanResult."Source Table" <> BETFNMDEProcess."Source Table") or
                              (TempScanResult."Source Document Type" <> BETFNMDEProcess."Source Document Type") or
                       (TempScanResult."Source Document No." <> BETFNMDEProcess."Source Document No.") or
                              (TempScanResult."Curr. Package to Pick in" <> BETFNMDEProcess."Curr. Package to Pick in") or
                              (TempScanResult.Quantity <> BETFNMDEProcess.Quantity) or
                       (TempScanResult."Location Code" <> BETFNMDEProcess."Location Code") or
                       (TempScanResult."Bin Code" <> BETFNMDEProcess."Bin Code") then
                        Error(ScanContextErr, BETFNMDEProcess."Source Document No.", BETFNMDEProcess."Location Code", BETFNMDEProcess."Bin Code");
                    if BETFNMDEProcess."Bin Code" = '' then
                        RaiseTextError(BETFNMDEGeneralMgt.GetMissingSourceBinErr());
                    if TempScanResult."Serial No." <> '' then
                        BETFNMDEProcess.Quantity := 1;
                    if BETFNMDEProcess.Quantity <= 0 then
                        RaiseTextError(BETFNMDEGeneralMgt.GetMissingQuantityErr());
                    ApplyPickingScanIdentity(BETFNMDEProcess, TempScanResult);
                    if not BETFNMDEPickWhseMgt.CheckBarcodeInWhsActLine(BETFNMDEProcess, true, ErrorText) then
                        RaiseTextError(ErrorText);
                    BETFNMDEProcess."Ready to Post" := true;
                end;
            else
                RaiseTextError(BETFNMDEGeneralMgt.GetScanValueNotValid(BETFNMDEProcess."Scan Input"));
        end;

        if BETFNMDEProcess."Ready to Post" then begin
            if BETFNMDEProcess."Is Cancel" then
                RegisterCancelScanForPicking()
            else
                PrepareAndRegisterBinMovementForPicking(BETFNMDEProcess);
            BETFNMDEProcess.Quantity := GetInitQuantity();
            BETFNMDEProcess."Ready to Post" := false;
            BETFNMDEProcess."Scan Input" := '';
            //nach EAN Scan soll gescanner Stellplatz stehen bleiben, wenn der NEXT aber neu ist, muss der Lagerplatz auch raus
            if (BETFNMDEProcess."Bin Code" <> '') and (BETFNMDEProcess."Bin Code" <> BETFNMDEProcess."Next Bin Code For Pick") then begin
                BETFNMDEProcess."Bin Code" := '';
                BETFNMDEProcess."Bin Scanned Descr." := '';
            end;

            BETFNMDEProcess.Barcode := '';
            if BETFNMDEProcess."Picking Complete" then begin
                BETFNMDEProcess."Source Document No." := '';
                BETFNMDEProcess."Source Document Type" := Enum::"Warehouse Activity Type"::" ";
                BETFNMDEProcess."Source Table" := 0;
                BETFNMDEProcess."Curr. Package to Pick in" := '';
                BETFNMDEProcess."Location Code" := '';
                BETFNMDEProcess."Whse. Shipment No." := '';
                ClearItemFields(BETFNMDEProcess);
            end;
            ClearItemFields(BETFNMDEProcess);
            BETFNMDEProcess."Serial No." := '';
            BETFNMDEProcess."Lot No." := '';
            BETFNMDEProcess.GTIN := '';
            exit(true);
        end;

        OnAfterProcessInputPicking(Bin, ItemVariant, ErrorText, IsHandled, BETFNMDEProcess);
        if IsHandled then
            exit(ErrorText = '');

        exit(false);
    end;

    /// <summary>
    /// 
    /// </summary>
    /// <param name="BETFNMDEProcess"></param>
    /// <returns></returns>
    procedure ProcessInputMultiPicking(var BETFNMDEProcess: Record "BET FN MDE Process"): Boolean
    var
        BETFNPickingCarriageLine: Record "BET FN Picking Carriage Line";
        Bin: Record Bin;
        CurrentWarehouseActivityLine: Record "Warehouse Activity Line";
        TempScanResult: Record "BET FN MDE Process" temporary;
        BETFNMDEMultiPickWhseMgt: Codeunit "BET FN MDE Multi Pick Whse Mgt";
        BETFNMDEPickWhseMgt: Codeunit "BET FN MDE Pick Whse Mgt";
        IsHandled, ExitValue : Boolean;
        ScanContextErr: Label 'Picking %1, line %2 does not match the prepared item, bin or container context. Scan the current bin and item again.', Comment = '%1 = pick, %2 = activity line';
        MissingBinErr: Label 'Scan bin %1 before the item for picking %2, line %3.', Comment = '%1 = expected bin, %2 = pick, %3 = activity line';
        MissingItemErr: Label 'Scan the item identity before container %1 for picking %2, line %3.', Comment = '%1 = expected container, %2 = pick, %3 = activity line';
        MissingQtyErr: Label 'Enter a positive quantity not exceeding the open quantity for picking %1, line %2.', Comment = '%1 = pick, %2 = activity line';
        WrongItemErr: Label 'Scanned item %1, variant %2 does not match picking %3, line %4. Scan item %5, variant %6.', Comment = '%1 = scanned item, %2 = scanned variant, %3 = pick, %4 = activity line, %5 = expected item, %6 = expected variant';
        WrongContErr: Label 'Container %1 does not match picking %2, line %3. Scan container %4 assigned to the current trolley.', Comment = '%1 = scanned container, %2 = pick, %3 = activity line, %4 = expected container';
        WrongBinErr: Label 'Scanned bin %1 is not the expected bin for picking. Please scan the correct bin %2.', Comment = '%1: Scanned bin (Input), %2: Expected bin (Field ''Next Bin Code For Pick'')';
    begin
        TempScanResult := TempPickingScanResult;
        Clear(TempPickingScanResult);
        IsHandled := false;
        OnBeforeProcessInputMultiPicking(BETFNMDEProcess, IsHandled, ExitValue);
        if IsHandled then
            exit(ExitValue);

        if BETFNMDEProcess."Is Stock Out" then begin
            BETFNMDEPickWhseMgt.HandleStockOut(BETFNMDEProcess);
            exit(true);
        end;

        if Bin.Get(CopyStr(BETFNMDEProcess."Location Code", 1, MaxStrLen(Bin."Location Code")), BETFNMDEProcess."Scan Input") then begin
            if (BETFNMDEProcess."Scan Input" <> BETFNMDEProcess."Next Bin Code For Pick") then
                Error(WrongBinErr, BETFNMDEProcess."Scan Input", BETFNMDEProcess."Next Bin Code For Pick");
            BETFNMDEProcess."Bin Code" := Bin.Code;
            BETFNMDEProcess."Container No." := '';
            BETFNMDEProcess.Barcode := '';
            ClearItemFields(BETFNMDEProcess);
            BETFNMDEProcess."Serial No." := '';
            BETFNMDEProcess."Lot No." := '';
            BETFNMDEProcess.GTIN := '';
            if BETFNMDEProcess.Quantity = 0 then
                BETFNMDEProcess.Quantity := GetInitQuantity();
            BETFNMDEProcess."Ready to Post" := false;
            BETFNMDEProcess."Scan Input" := '';
            CheckBlockValues(BETFNMDEProcess, Bin);
            if not BETFNMDEProcess.IsTemporary() then
                BETFNMDEProcess.Modify();
            exit(true);
        end;

        if BETFNMDEProcess."Bin Code" = '' then
            Error(MissingBinErr, BETFNMDEProcess."Next Bin Code For Pick", BETFNMDEProcess."Source Document No.", BETFNMDEProcess."Next Source Document Line No.");
        if TempScanResult."Item No." = '' then
            Error(MissingItemErr, BETFNMDEProcess."Next Container No. For Pick", BETFNMDEProcess."Source Document No.", BETFNMDEProcess."Next Source Document Line No.");
        if (BETFNMDEProcess."Process Type" <> BETFNMDEProcess."Process Type"::"Multi Picking") or
           (TempScanResult."Process Type" <> BETFNMDEProcess."Process Type") or
           (TempScanResult."Source Table" <> BETFNMDEProcess."Source Table") or
           (TempScanResult."Source Document Type" <> BETFNMDEProcess."Source Document Type") or
           (TempScanResult."Source Document No." <> BETFNMDEProcess."Source Document No.") or
           (TempScanResult."Next Source Document Line No." <> BETFNMDEProcess."Next Source Document Line No.") or
           (TempScanResult."Picking Carriage No." <> BETFNMDEProcess."Picking Carriage No.") or
           (TempScanResult."Location Code" <> BETFNMDEProcess."Location Code") or
           (TempScanResult."Bin Code" <> BETFNMDEProcess."Bin Code") or
           (TempScanResult."Next Bin Code For Pick" <> BETFNMDEProcess."Next Bin Code For Pick") or
           (TempScanResult."Next Container No. For Pick" <> BETFNMDEProcess."Next Container No. For Pick") or
           (TempScanResult."Curr. Package to Pick in" <> BETFNMDEProcess."Curr. Package to Pick in") or
           (TempScanResult."Whse. Shipment No." <> BETFNMDEProcess."Whse. Shipment No.") or
           (TempScanResult.Quantity <> BETFNMDEProcess.Quantity) then
            Error(ScanContextErr, BETFNMDEProcess."Source Document No.", BETFNMDEProcess."Next Source Document Line No.");
        if BETFNMDEProcess."Scan Input" <> '' then
            CurrentWarehouseActivityLine.ReadIsolation(IsolationLevel::UpdLock);
        if not BETFNMDEMultiPickWhseMgt.FindCurrentActivityLine(BETFNMDEProcess, CurrentWarehouseActivityLine) then
            Error(ScanContextErr, BETFNMDEProcess."Source Document No.", BETFNMDEProcess."Next Source Document Line No.");
        if (CurrentWarehouseActivityLine."Item No." <> TempScanResult."Item No.") or
           (CurrentWarehouseActivityLine."Variant Code" <> TempScanResult."Variant Code") then
            Error(WrongItemErr, TempScanResult."Item No.", TempScanResult."Variant Code", CurrentWarehouseActivityLine."No.", CurrentWarehouseActivityLine."Line No.", CurrentWarehouseActivityLine."Item No.", CurrentWarehouseActivityLine."Variant Code");
        if (CurrentWarehouseActivityLine."Location Code" <> BETFNMDEProcess."Location Code") or
              not (CurrentWarehouseActivityLine."Action Type" in [CurrentWarehouseActivityLine."Action Type"::Take, CurrentWarehouseActivityLine."Action Type"::" "]) or
           (CurrentWarehouseActivityLine."Bin Code" <> BETFNMDEProcess."Bin Code") or
           (CurrentWarehouseActivityLine."Bin Code" <> BETFNMDEProcess."Next Bin Code For Pick") or
           (CurrentWarehouseActivityLine."BET FN Picking Container No" <> BETFNMDEProcess."Next Container No. For Pick") or
           (CurrentWarehouseActivityLine."BET FN Picking Container No" <> BETFNMDEProcess."Curr. Package to Pick in") or
           (CurrentWarehouseActivityLine."Whse. Document No." <> BETFNMDEProcess."Whse. Shipment No.") then
            Error(ScanContextErr, BETFNMDEProcess."Source Document No.", BETFNMDEProcess."Next Source Document Line No.");
        if (BETFNMDEProcess.Quantity <= 0) or (BETFNMDEProcess.Quantity > CurrentWarehouseActivityLine."Qty. Outstanding") then
            Error(MissingQtyErr, BETFNMDEProcess."Source Document No.", BETFNMDEProcess."Next Source Document Line No.");
        ApplyPickingScanIdentity(BETFNMDEProcess, TempScanResult);
        BETFNMDEProcess."Ready to Post" := false;
        if BETFNMDEProcess."Scan Input" = '' then begin
            BETFNMDEProcess."Container No." := '';
            if not BETFNMDEProcess.IsTemporary() then
                BETFNMDEProcess.Modify();
            exit(true);
        end;

        if not BETFNMDEMultiPickWhseMgt.FindContainerNoFromBarCode(BETFNPickingCarriageLine, BETFNMDEProcess."Scan Input") then
            Error(WrongContErr, BETFNMDEProcess."Scan Input", CurrentWarehouseActivityLine."No.", CurrentWarehouseActivityLine."Line No.", CurrentWarehouseActivityLine."BET FN Picking Container No");
        if (CurrentWarehouseActivityLine."BET FN Picking Container No" <> BETFNPickingCarriageLine.Barcode) or
           (BETFNPickingCarriageLine."Document No." <> BETFNMDEProcess."Picking Carriage No.") then
            Error(WrongContErr, BETFNMDEProcess."Scan Input", CurrentWarehouseActivityLine."No.", CurrentWarehouseActivityLine."Line No.", CurrentWarehouseActivityLine."BET FN Picking Container No");
        BETFNMDEProcess."Container No." := CopyStr(BETFNPickingCarriageLine.Barcode, 1, MaxStrLen(BETFNMDEProcess."Container No."));
        BETFNMDEProcess."Ready to Post" := true;
        if not BETFNMDEProcess.IsTemporary() then
            BETFNMDEProcess.Modify();

        if BETFNMDEProcess."Ready to Post" then begin
            if BETFNMDEProcess."Is Cancel" then
                RegisterCancelScanForPicking()
            else
                PrepareAndRegisterBinMovementForPicking(BETFNMDEProcess);
            BETFNMDEProcess.Quantity := GetInitQuantity();
            BETFNMDEProcess."Ready to Post" := false;
            BETFNMDEProcess."Scan Input" := '';
            //nach EAN Scan soll gescanner Stellplatz stehen bleiben, wenn der NEXT aber neu ist, muss der Lagerplatz auch raus
            if (BETFNMDEProcess."Bin Code" <> '') and (BETFNMDEProcess."Bin Code" <> BETFNMDEProcess."Next Bin Code For Pick") then begin
                BETFNMDEProcess."Bin Code" := '';
                BETFNMDEProcess."Bin Scanned Descr." := '';
            end;
            BETFNMDEProcess.Barcode := '';
            BETFNMDEProcess."Container No." := '';
            if BETFNMDEProcess."Picking Complete" then begin
                BETFNMDEProcess."Source Document No." := '';
                BETFNMDEProcess."Source Document Type" := Enum::"Warehouse Activity Type"::" ";
                BETFNMDEProcess."Source Table" := 0;
                BETFNMDEProcess."Location Code" := '';
                BETFNMDEProcess."Whse. Shipment No." := '';
            end;
            ClearItemFields(BETFNMDEProcess);
            BETFNMDEProcess."Serial No." := '';
            BETFNMDEProcess."Lot No." := '';
            BETFNMDEProcess.GTIN := '';
            exit(true);
        end;

        exit(false);
    end;

    /// <summary>
    /// 
    /// </summary>
    /// <param name="BETFNMDEProcess"></param>
    /// <returns></returns>
    procedure ProcessInputOneItemPicking(var BETFNMDEProcess: Record "BET FN MDE Process"): Boolean
    var
        BETFNPickingCarriageLine: Record "BET FN Picking Carriage Line";
        Bin: Record Bin;
        TempScanResult: Record "BET FN MDE Process" temporary;
        BETFNMDEGeneralMgt: Codeunit "BET FN MDE General Mgt";
        BETFNMDEMultiPickWhseMgt: Codeunit "BET FN MDE Multi Pick Whse Mgt";
        BETFNMDEPickWhseMgt: Codeunit "BET FN MDE Pick Whse Mgt";
        IsHandled, ExitValue : Boolean;
        KnownIdentity: Boolean;
        ContNotExistingErr: Label 'Container %1 is not assigned to trolley %2 for picking %3. Scan the expected container %4.', Comment = '%1 = container, %2 = trolley, %3 = pick, %4 = expected container';
        MissingBinErr: Label 'Scan bin %1 before the item for picking %2.', Comment = '%1 = expected bin, %2 = pick';
        MissingContNoErr: Label 'Scan container %1 on trolley %2 before picking %3.', Comment = '%1 = expected container, %2 = trolley, %3 = pick';
        MissingQtyErr: Label 'Enter a positive quantity for item %1 in picking %2, bin %3.', Comment = '%1 = item, %2 = pick, %3 = bin';
        ScanContextErr: Label 'Picking %1 in location %2, bin %3 does not match the prepared item or confirmed container. Select the current trolley, confirm its container and scan the bin and item again.', Comment = '%1 = pick, %2 = location, %3 = bin';
        WrongBinErr: Label 'Scanned bin %1 is not the expected bin for picking. Please scan the correct bin %2.', Comment = '%1: Scanned bin (Input), %2: Expected bin (Field ''Next Bin Code For Pick'')';
        ErrorText: Text;
    begin
        TempScanResult := TempPickingScanResult;
        Clear(TempPickingScanResult);
        IsHandled := false;
        OnBeforeProcessInputOneItemPicking(BETFNMDEProcess, IsHandled, ExitValue);
        if IsHandled then
            exit(ExitValue);

        if BETFNMDEProcess."Is Stock Out" then begin
            BETFNMDEPickWhseMgt.HandleStockOut(BETFNMDEProcess);
            exit(true);
        end;

        if BETFNMDEMultiPickWhseMgt.FindContainerNoFromBarCode(BETFNPickingCarriageLine, BETFNMDEProcess."Scan Input") then begin
            if (BETFNPickingCarriageLine.Barcode <> BETFNMDEProcess."Next Container No. For Pick") or
               (BETFNPickingCarriageLine."Document No." <> BETFNMDEProcess."Picking Carriage No.") then
                Error(ContNotExistingErr, BETFNPickingCarriageLine.Barcode, BETFNMDEProcess."Picking Carriage No.", BETFNMDEProcess."Source Document No.", BETFNMDEProcess."Next Container No. For Pick");
            if BETFNMDEProcess.Quantity = 0 then
                BETFNMDEProcess.Quantity := GetInitQuantity();
            BETFNMDEProcess."Container No." := CopyStr(BETFNPickingCarriageLine.Barcode, 1, MaxStrLen(BETFNMDEProcess."Container No."));
            BETFNMDEPickWhseMgt.ClearPickingIdentity(BETFNMDEProcess);
            if not BETFNMDEProcess.IsTemporary() then
                BETFNMDEProcess.Modify();
            exit(true);
        end;

        //2. BIn
        if Bin.Get(CopyStr(BETFNMDEProcess."Location Code", 1, MaxStrLen(Bin."Location Code")), BETFNMDEProcess."Scan Input") then begin
            if (BETFNMDEProcess."Scan Input" <> BETFNMDEProcess."Next Bin Code For Pick") then
                Error(WrongBinErr, BETFNMDEProcess."Scan Input", BETFNMDEProcess."Next Bin Code For Pick");
            if BETFNMDEProcess."Container No." = '' then
                Error(MissingContNoErr, BETFNMDEProcess."Next Container No. For Pick", BETFNMDEProcess."Picking Carriage No.", BETFNMDEProcess."Source Document No.");
            BETFNMDEProcess."Bin Code" := Bin.Code;
            BETFNMDEPickWhseMgt.ClearPickingIdentity(BETFNMDEProcess);
            if BETFNMDEProcess.Quantity = 0 then
                BETFNMDEProcess.Quantity := GetInitQuantity();
            BETFNMDEProcess."Ready to Post" := false;
            CheckBlockValues(BETFNMDEProcess, Bin);
            if not BETFNMDEProcess.IsTemporary() then
                BETFNMDEProcess.Modify();
            exit(true);
        end;

        if TempScanResult."Item No." = '' then begin
            if not BETFNMDEGeneralMgt.ResolvePickingItemScan(BETFNMDEProcess."Scan Input", BETFNMDEProcess, TempScanResult, KnownIdentity, ErrorText) then
                RaiseTextError(ErrorText);
            TempScanResult."Next Container No. For Pick" := BETFNMDEProcess."Next Container No. For Pick";
        end;
        if BETFNMDEProcess."Container No." = '' then
            Error(MissingContNoErr, BETFNMDEProcess."Next Container No. For Pick", BETFNMDEProcess."Picking Carriage No.", BETFNMDEProcess."Source Document No.");
        if BETFNMDEProcess."Bin Code" = '' then
            Error(MissingBinErr, BETFNMDEProcess."Next Bin Code For Pick", BETFNMDEProcess."Source Document No.");
        if (BETFNMDEProcess."Process Type" <> BETFNMDEProcess."Process Type"::"One Item Picking") or
           (TempScanResult."Process Type" <> BETFNMDEProcess."Process Type") or
           (TempScanResult."Source Table" <> BETFNMDEProcess."Source Table") or
           (TempScanResult."Source Document Type" <> BETFNMDEProcess."Source Document Type") or
           (TempScanResult."Source Document No." <> BETFNMDEProcess."Source Document No.") or
           (TempScanResult."Location Code" <> BETFNMDEProcess."Location Code") or
           (TempScanResult."Bin Code" <> BETFNMDEProcess."Bin Code") or
           (TempScanResult."Curr. Package to Pick in" <> BETFNMDEProcess."Curr. Package to Pick in") or
           (TempScanResult."Picking Carriage No." <> BETFNMDEProcess."Picking Carriage No.") or
           (TempScanResult."Container No." <> BETFNMDEProcess."Container No.") or
           (TempScanResult."Next Container No. For Pick" <> BETFNMDEProcess."Next Container No. For Pick") or
           (TempScanResult.Quantity <> BETFNMDEProcess.Quantity) or
           (BETFNMDEProcess."Container No." <> BETFNMDEProcess."Next Container No. For Pick") or
           (BETFNMDEProcess."Container No." <> BETFNMDEProcess."Curr. Package to Pick in") or
           (BETFNMDEProcess."Bin Code" <> BETFNMDEProcess."Next Bin Code For Pick") then
            Error(ScanContextErr, BETFNMDEProcess."Source Document No.", BETFNMDEProcess."Location Code", BETFNMDEProcess."Bin Code");
        if not BETFNMDEMultiPickWhseMgt.FindContainerNoFromBarCode(BETFNPickingCarriageLine, BETFNMDEProcess."Container No.") then
            Error(ContNotExistingErr, BETFNMDEProcess."Container No.", BETFNMDEProcess."Picking Carriage No.", BETFNMDEProcess."Source Document No.", BETFNMDEProcess."Next Container No. For Pick");
        if BETFNPickingCarriageLine."Document No." <> BETFNMDEProcess."Picking Carriage No." then
            Error(ContNotExistingErr, BETFNMDEProcess."Container No.", BETFNMDEProcess."Picking Carriage No.", BETFNMDEProcess."Source Document No.", BETFNMDEProcess."Next Container No. For Pick");
        if TempScanResult."Serial No." <> '' then
            BETFNMDEProcess.Quantity := 1;
        if BETFNMDEProcess.Quantity <= 0 then
            Error(MissingQtyErr, TempScanResult."Item No.", BETFNMDEProcess."Source Document No.", BETFNMDEProcess."Bin Code");
        ApplyPickingScanIdentity(BETFNMDEProcess, TempScanResult);
        if not BETFNMDEPickWhseMgt.CheckBarcodeInWhsActLine(BETFNMDEProcess, true, ErrorText) then
            RaiseTextError(ErrorText);
        BETFNMDEProcess."Ready to Post" := true;
        OnBeforeErrorsComes(BETFNMDEProcess);

        if BETFNMDEProcess."Ready to Post" then begin
            if BETFNMDEProcess."Is Cancel" then
                RegisterCancelScanForPicking()
            else
                PrepareAndRegisterBinMovementForPicking(BETFNMDEProcess);
            BETFNMDEProcess.Quantity := GetInitQuantity();
            BETFNMDEProcess."Ready to Post" := false;
            BETFNMDEProcess."Scan Input" := '';
            //nach EAN Scan soll gescanner Stellplatz stehen bleiben, wenn der NEXT aber neu ist, muss der Lagerplatz auch raus
            if (BETFNMDEProcess."Bin Code" <> '') and (BETFNMDEProcess."Bin Code" <> BETFNMDEProcess."Next Bin Code For Pick") then begin
                BETFNMDEProcess."Bin Code" := '';
                BETFNMDEProcess."Bin Scanned Descr." := '';
            end;
            if BETFNMDEProcess."Picking Complete" then begin
                BETFNMDEProcess."Source Document No." := '';
                BETFNMDEProcess."Source Document Type" := Enum::"Warehouse Activity Type"::" ";
                BETFNMDEProcess."Source Table" := 0;
                BETFNMDEProcess."Location Code" := '';
                BETFNMDEProcess."Whse. Shipment No." := '';
            end;
            ClearItemFields(BETFNMDEProcess);
            BETFNMDEPickWhseMgt.ClearPickingIdentity(BETFNMDEProcess);
            exit(true);
        end;

        exit(false);
    end;

    local procedure ApplyPickingScanIdentity(var MDEProcess: Record "BET FN MDE Process"; ScanResult: Record "BET FN MDE Process" temporary)
    begin
        MDEProcess.Barcode := ScanResult.Barcode;
        MDEProcess."Item No." := ScanResult."Item No.";
        MDEProcess."Variant Code" := ScanResult."Variant Code";
        MDEProcess.Colour := ScanResult.Colour;
        MDEProcess."Size Run" := ScanResult."Size Run";
        MDEProcess.Size := ScanResult.Size;
        MDEProcess."Colour Description" := ScanResult."Colour Description";
        MDEProcess."Item Descr." := ScanResult."Item Descr.";
        MDEProcess.GTIN := ScanResult.GTIN;
        MDEProcess."Serial No." := ScanResult."Serial No.";
        MDEProcess."Lot No." := ScanResult."Lot No.";
    end;

    #endregion Process

    #region Register

    /// <summary>
    /// 
    /// </summary>
    /// <param name="BETFNMDEProcess"></param>
    procedure RegisterBinMovement(var BETFNMDEProcess: Record "BET FN MDE Process" temporary)
    var
        FromBin: Record Bin;
        ToBin: Record Bin;
        BinContent: Record "Bin Content";
        Location: Record Location;
        WarehouseJournalLine: Record "Warehouse Journal Line";
        BETFNMDEGeneralMgt: Codeunit "BET FN MDE General Mgt";
        WhseJnlRegister: Codeunit "Whse. Jnl.-Register Line";
        IsHandled: Boolean;
        InventoryBuffer: Decimal;

        InternalErr: Label 'Internal error';
        MissingInvBinContErr: Label 'Insufficient inventory on bin "%1", location code "%2" for item no. "%3", variant code "%4"', Comment = '%1: bin, %2: location code, %3: item no., %4: variant code';
        MissingInvErr: Label 'Insufficient inventory on bin "%1", location code "%2" for item no. "%3", variant code "%4" with inventory "%5"', Comment = '%1: bin, %2: location code, %3: item no., %4: variant code, %5: inventory buffer';
        PickingHandledSeparatelyErr: Label 'Process Type Picking in this context not allowed.';
        RemovalNotImplementedErr: Label 'Not implemented yet!';
    begin
        BETFNMDEGeneralMgt.CheckMDEProcessContainer(BETFNMDEProcess);

        Location.Get(CopyStr(BETFNMDEProcess."Location Code", 1, MaxStrLen(Location.Code)));
        Location.TestField("Bin Mandatory");

        case BETFNMDEProcess."Process Type" of
            BETFNMDEProcess."Process Type"::"Free Put-away":
                begin
                    BETFNMDEProcess.TestField("Transfer Bin Code");
                    if BETFNMDEProcess."Is Cancel" then begin
                        FromBin.Get(Location.Code, BETFNMDEProcess."Bin Code");
                        ToBin.Get(Location.Code, BETFNMDEProcess."Transfer Bin Code");
                    end else begin
                        FromBin.Get(Location.Code, BETFNMDEProcess."Transfer Bin Code");
                        ToBin.Get(Location.Code, BETFNMDEProcess."Bin Code");
                    end;
                end;
            BETFNMDEProcess."Process Type"::"Free Take":
                begin
                    BETFNMDEProcess.TestField("Transfer Bin Code");
                    if BETFNMDEProcess."Is Cancel" then begin
                        FromBin.Get(Location.Code, BETFNMDEProcess."Transfer Bin Code");
                        ToBin.Get(Location.Code, BETFNMDEProcess."Bin Code");
                    end else begin
                        FromBin.Get(Location.Code, BETFNMDEProcess."Bin Code");
                        ToBin.Get(Location.Code, BETFNMDEProcess."Transfer Bin Code");
                    end;
                end;
            BETFNMDEProcess."Process Type"::"Put-away from Receipt":
                begin
                    Location.TestField("Receipt Bin Code");
                    if BETFNMDEProcess."Is Cancel" then begin
                        FromBin.Get(Location.Code, BETFNMDEProcess."Bin Code");
                        ToBin.Get(Location.Code, Location."Receipt Bin Code");
                    end else begin
                        FromBin.Get(Location.Code, Location."Receipt Bin Code");
                        ToBin.Get(Location.Code, BETFNMDEProcess."Bin Code");
                    end;
                end;
            BETFNMDEProcess."Process Type"::Picking:
                Error(PickingHandledSeparatelyErr);
            BETFNMDEProcess."Process Type"::Removal:
                Error(RemovalNotImplementedErr);
            //      Location.TestField("Removal Bin Code");
            //      if BETFNMDEProcess."Is Cancel" then begin
            //        FromBin.Get(Location.Code,Location."Removal Bin Code");
            //        ToBin.Get(Location.Code,BETFNMDEProcess."Bin Code");
            //      end else begin
            //        FromBin.Get(Location.Code,BETFNMDEProcess."Bin Code");
            //        ToBin.Get(Location.Code,Location."Removal Bin Code");
            //      end;
            else
                Error(InternalErr);
        end;

        OnRegisterBinMovementBeforeGetAvailBinContent(BETFNMDEProcess, Location, FromBin, ToBin, IsHandled);
        if IsHandled then
            exit;

        BinContent.Reset();
        BinContent.SetRange("Location Code", Location.Code);
        BinContent.SetRange("Bin Code", FromBin.Code);
        BinContent.SetRange("Item No.", BETFNMDEProcess."Item No.");
        BinContent.SetRange("Variant Code", BETFNMDEProcess."Variant Code");

        if not BinContent.FindFirst() then
            Error(MissingInvBinContErr, FromBin.Code, Location.Code, BETFNMDEProcess."Item No.", BETFNMDEProcess."Variant Code");

        InventoryBuffer := BETFNMDEGeneralMgt.GetAvailabilityBinContent(BinContent);

        OnRegisterBinMovementAfterGetAvailBinContent(InventoryBuffer, BETFNMDEProcess, BinContent, IsHandled);
        if IsHandled then
            exit;

        if InventoryBuffer < BETFNMDEProcess.Quantity then
            Error(MissingInvErr, FromBin.Code, Location.Code, BETFNMDEProcess."Item No.", BETFNMDEProcess."Variant Code", InventoryBuffer);

        //Warehouse Journal Line füllen
        FillWarehouseJournalLineFromMDEProcess(WarehouseJournalLine, BETFNMDEProcess, FromBin.Code, ToBin.Code);

        WarehouseJournalLine.Validate("Entry Type", WarehouseJournalLine."Entry Type"::Movement);

        WhseJnlRegister.Run(WarehouseJournalLine);
        FillLastScannedFields(BETFNMDEProcess);
    end;

    procedure CallRegisterBinMovementForPicking(WarehouseActivityHeader: Record "Warehouse Activity Header"; var BETFNMDEProcess: Record "BET FN MDE Process" temporary)
    begin
        RegisterBinMovementForPicking(WarehouseActivityHeader, BETFNMDEProcess);
    end;

    /// <summary>
    /// Registers a put-away activity document for the scanned item/variant/bin.
    /// Sets Qty. to Handle on the activity lines and runs Whse.-Activity-Register.
    /// Used when Source Document No. is set (document-based put-away, not worksheet mode).
    /// </summary>
    /// <param name="BETFNMDEProcess">MDE buffer with Item No., Variant Code, Bin Code, Quantity and Source Document No.</param>
    local procedure RegisterPutAwayDocument(var BETFNMDEProcess: Record "BET FN MDE Process")
    var
        WarehouseActivityHeader: Record "Warehouse Activity Header";
        WarehouseActivityLine: Record "Warehouse Activity Line";
        BETFNMDEGeneralMgt: Codeunit "BET FN MDE General Mgt";
        BETFNMDEPickWhseMgt: Codeunit "BET FN MDE Pick Whse Mgt";
        PutAwayFinishedMsg: Label 'Put-away finished.';
        NoPutAwayLinesErr: Label 'No put-away lines found in document "%1" for Item No. "%2", Variant Code "%3".', Comment = '%1 = document no., %2 = item no., %3 = variant code';
        PutAwayLocationErr: Label 'Put-away document %1 belongs to location %2, not selected location %3. Select the matching location and document before scanning.', Comment = '%1 = document, %2 = document location, %3 = selected location';
    begin
        BETFNMDEGeneralMgt.CheckMDEProcessContainer(BETFNMDEProcess);
        WarehouseActivityHeader.Get(WarehouseActivityHeader.Type::"Put-away", BETFNMDEProcess."Source Document No.");
        if WarehouseActivityHeader."Location Code" <> BETFNMDEProcess."Location Code" then
            Error(PutAwayLocationErr, WarehouseActivityHeader."No.", WarehouseActivityHeader."Location Code", BETFNMDEProcess."Location Code");
        BETFNMDEPickWhseMgt.FillPutAwayQtyToHandleForDocumentLine(WarehouseActivityHeader, BETFNMDEProcess);

        WarehouseActivityLine.SetRange("Activity Type", WarehouseActivityHeader.Type);
        WarehouseActivityLine.SetRange("No.", WarehouseActivityHeader."No.");
        WarehouseActivityLine.SetRange("Item No.", BETFNMDEProcess."Item No.");
        WarehouseActivityLine.SetRange("Variant Code", BETFNMDEProcess."Variant Code");
        WarehouseActivityLine.SetRange("Serial No.", BETFNMDEProcess."Serial No.");
        WarehouseActivityLine.SetRange("Lot No.", BETFNMDEProcess."Lot No.");
        if not WarehouseActivityLine.FindFirst() then
            Error(NoPutAwayLinesErr, WarehouseActivityHeader."No.", BETFNMDEProcess."Item No.", BETFNMDEProcess."Variant Code");
        RegisterPickingDocumentLines(WarehouseActivityLine, false);

        FillLastScannedFields(BETFNMDEProcess);

        BETFNMDEProcess."Picking Complete" :=
            not WarehouseActivityHeader.Get(WarehouseActivityHeader.Type::"Put-away", BETFNMDEProcess."Source Document No.");
        if BETFNMDEProcess."Picking Complete" then begin
            Message(PutAwayFinishedMsg);
            BETFNMDEProcess."Source Document No." := '';
            ClearNextItemToPutAwayOnMDEProcessContainer(BETFNMDEProcess);
        end else
            WriteNextItemToPutAwayOnMDEProcessContainer(BETFNMDEProcess);
    end;

    /// <summary>
    /// Writes the next open put-away line to the MDE process buffer.
    /// </summary>
    /// <param name="TempBETFNMDEProcess">MDE buffer for the selected put-away document.</param>
    internal procedure WriteNextItemToPutAwayOnMDEProcessContainer(var TempBETFNMDEProcess: Record "BET FN MDE Process" temporary)
    var
        WarehouseActivityHeader: Record "Warehouse Activity Header";
        WarehouseActivityLine: Record "Warehouse Activity Line";
        Bin: Record Bin;
        Item: Record Item;
        ItemVariant: Record "Item Variant";
        BETFNMDEGeneralMgt: Codeunit "BET FN MDE General Mgt";
        Barcode: Code[20];
        BarcodeType: Enum "BET FN Barcode Type";
    begin
        ClearNextItemToPutAwayOnMDEProcessContainer(TempBETFNMDEProcess);
        if TempBETFNMDEProcess."Source Document No." = '' then
            exit;
        WarehouseActivityHeader.SetLoadFields("Location Code");
        if not WarehouseActivityHeader.Get(WarehouseActivityHeader.Type::"Put-away", TempBETFNMDEProcess."Source Document No.") then
            exit;

        WarehouseActivityLine.SetLoadFields("Activity Type", "No.", "Line No.", "Sorting Sequence No.", "Action Type", "Qty. Outstanding", "Location Code", "Item No.", "Variant Code", "Bin Code");
        WarehouseActivityLine.SetCurrentKey("Activity Type", "No.", "Sorting Sequence No.");
        WarehouseActivityLine.SetAscending("Sorting Sequence No.", false);
        WarehouseActivityLine.SetRange("Activity Type", WarehouseActivityHeader.Type);
        WarehouseActivityLine.SetRange("No.", WarehouseActivityHeader."No.");
        WarehouseActivityLine.SetFilter("Action Type", '%1|%2', WarehouseActivityLine."Action Type"::Place, WarehouseActivityLine."Action Type"::" ");
        WarehouseActivityLine.SetFilter("Qty. Outstanding", '>%1', 0);
        if not WarehouseActivityLine.FindFirst() then
            exit;

        TempBETFNMDEProcess."Location Code" := WarehouseActivityLine."Location Code";
        TempBETFNMDEProcess."Next Item No For Pick" := WarehouseActivityLine."Item No.";
        TempBETFNMDEProcess."Next Variant For Pick" := WarehouseActivityLine."Variant Code";
        TempBETFNMDEProcess."Next Bin Code For Pick" := WarehouseActivityLine."Bin Code";
        TempBETFNMDEProcess."Next Quantity For Pick" := WarehouseActivityLine."Qty. Outstanding";
        TempBETFNMDEProcess."Next Source Document Line No." := WarehouseActivityLine."Line No.";

        Item.SetLoadFields(Description);
        if Item.Get(WarehouseActivityLine."Item No.") then
            TempBETFNMDEProcess."Next Item Descr. For Pick" := Item.Description;
        ItemVariant.SetLoadFields("BET FN Colour", "BET FN Size Run", "BET FN Size");
        if ItemVariant.Get(WarehouseActivityLine."Item No.", WarehouseActivityLine."Variant Code") then begin
            ItemVariant.CalcFields("BET FN Colour Description");
            TempBETFNMDEProcess."Next Item Descr. For Pick" := CopyStr(Item.Description
                + ' ' + ItemVariant."BET FN Colour"
                + ' ' + ItemVariant."BET FN Colour Description"
                + ' ' + ItemVariant."BET FN Size Run"
                + ' ' + ItemVariant."BET FN Size", 1, MaxStrLen(TempBETFNMDEProcess."Next Item Descr. For Pick"));
            BETFNMDEGeneralMgt.GetBarcodeFromItemVariant2(ItemVariant, Barcode, BarcodeType);
            TempBETFNMDEProcess."Next EAN For Pick" := Barcode;
        end;

        Bin.SetLoadFields(Description);
        if Bin.Get(WarehouseActivityLine."Location Code", WarehouseActivityLine."Bin Code") then
            if Bin.Description <> '' then
                TempBETFNMDEProcess."Next Bin Description For Pick" := Bin.Description
            else
                TempBETFNMDEProcess."Next Bin Description For Pick" := WarehouseActivityLine."Bin Code"
        else
            TempBETFNMDEProcess."Next Bin Description For Pick" := WarehouseActivityLine."Bin Code";
    end;

    local procedure ClearNextItemToPutAwayOnMDEProcessContainer(var TempBETFNMDEProcess: Record "BET FN MDE Process" temporary)
    begin
        TempBETFNMDEProcess."Next Item No For Pick" := '';
        TempBETFNMDEProcess."Next Variant For Pick" := '';
        TempBETFNMDEProcess."Next EAN For Pick" := '';
        TempBETFNMDEProcess."Next Item Descr. For Pick" := '';
        TempBETFNMDEProcess."Next Bin Code For Pick" := '';
        TempBETFNMDEProcess."Next Bin Description For Pick" := '';
        TempBETFNMDEProcess."Next Quantity For Pick" := 0;
        TempBETFNMDEProcess."Next Source Document Line No." := 0;
    end;

    /// <summary>
    /// 
    /// </summary>
    /// <param name="WarehouseActivityHeader"></param>    
    /// <param name="BETFNMDEProcess"></param>
    [CommitBehavior(CommitBehavior::Ignore)]
    local procedure RegisterBinMovementForPicking(WarehouseActivityHeader: Record "Warehouse Activity Header"; var BETFNMDEProcess: Record "BET FN MDE Process" temporary)
    var
        WarehouseActivityLine: Record "Warehouse Activity Line";
        WMSManagement: Codeunit "WMS Management";
    begin
        WarehouseActivityLine.Reset();
        WarehouseActivityLine.SetRange("Activity Type", WarehouseActivityHeader.Type);
        WarehouseActivityLine.SetRange("No.", WarehouseActivityHeader."No.");
        //nur die Zeilen anfassen, die gescannt wurden?
        WarehouseActivityLine.SetRange("Item No.", BETFNMDEProcess."Item No.");
        WarehouseActivityLine.SetRange("Variant Code", BETFNMDEProcess."Variant Code");

        //Es benötigt immer die Take und Place Zeile die nicht mit einander verbunden sind / wird vorher im Prepare abgehandelt
        // if BETFNMDEProcess."Next Source Document Line No." <> 0 then begin
        //  BETFNMDEProcess.TestField(Type,BETFNMDEProcess."Process Type"::"Multi Picking");
        //  WarehouseActivityLine.SetRange("Line No.",BETFNMDEProcess."Next Source Document Line No.");
        // end;

        WarehouseActivityLine.FindSet(true);
        WarehouseActivityLine.FilterGroup(3);
        WarehouseActivityLine.SetRange(Breakbulk);
        WarehouseActivityLine.FilterGroup(0);

        WMSManagement.CheckBalanceQtyToHandle(WarehouseActivityLine);
        RegisterPickingDocumentLines(WarehouseActivityLine, true);
    end;

    /// <summary>
    /// 
    /// </summary>
    /// <param name="BETFNMDEProcess"></param>
    procedure PrepareAndRegisterBinMovementForPicking(var BETFNMDEProcess: Record "BET FN MDE Process" temporary)
    var
        WarehouseActivityHeader: Record "Warehouse Activity Header";
        BETFNMDEGeneralMgt: Codeunit "BET FN MDE General Mgt";
        BETFNMDEPickWhseMgt: Codeunit "BET FN MDE Pick Whse Mgt";
        WrongLocCodeErr: Label 'Location code %1 from the picking document %2 must be the same as in scan process.', Comment = '%1: location code, %2: picking document';
        WrongCarriageErr: Label 'Picking %1 is no longer assigned to trolley %2. Select the current trolley and scan the bin and item again.', Comment = '%1 = pick, %2 = trolley';
    begin
        BETFNMDEGeneralMgt.CheckMDEProcessContainer(BETFNMDEProcess);

        WarehouseActivityHeader.Get(BETFNMDEProcess."Source Document Type", BETFNMDEProcess."Source Document No.");
        if WarehouseActivityHeader."Location Code" <> BETFNMDEProcess."Location Code" then
            Error(WrongLocCodeErr, WarehouseActivityHeader."No.", WarehouseActivityHeader."Location Code");
        if BETFNMDEProcess."Process Type" in [BETFNMDEProcess."Process Type"::"Multi Picking", BETFNMDEProcess."Process Type"::"One Item Picking"] then
            if WarehouseActivityHeader."BET FN Picking Carriage No" <> BETFNMDEProcess."Picking Carriage No." then
                Error(WrongCarriageErr, WarehouseActivityHeader."No.", BETFNMDEProcess."Picking Carriage No.");

        //Bewegungsmengen setzen
        BETFNMDEPickWhseMgt.PrepareResolvedPickingLines(WarehouseActivityHeader, BETFNMDEProcess);

        // Paketzeile erstellen
        //Wird in FillQuantityToHandle gemacht, da dort genau klar ist, für welchen WA gepackt wird (Bei Ein Artikel Aufträgen mit einer Wanne Wichtig!!!)
        // PackageHeader.Get(BETFNMDEProcess."Curr. Package to Pick in");
        // BETFNMDEGeneralScanMgt.ScannEANToPackage(PackageHeader,BETFNMDEProcess.Barcode,BETFNMDEProcess.Quantity);

        //Registrieren
        RegisterBinMovementForPicking(WarehouseActivityHeader, BETFNMDEProcess);

        //nächsten Stellplatz/Artikel
        BETFNMDEPickWhseMgt.WriteNextItemToPickOnMDEProcessContainer(BETFNMDEProcess);

        //letzte gescannt Zeilen schreiben
        FillLastScannedFields(BETFNMDEProcess);

        //Prüfen, ob Komm. beleg vollständig abgearbeitet
        BETFNMDEProcess."Picking Complete" := BETFNMDEPickWhseMgt.CheckPickingComplete(WarehouseActivityHeader);

        //ggf. Mengen von Kommi. Zone auf WA Zone umbuchen
        if BETFNMDEProcess."Picking Complete" then
            BETFNMDEPickWhseMgt.CompletePicking(WarehouseActivityHeader);
    end;

    /// <summary>
    /// 
    /// </summary>
    /// <param name="WarehouseActivityLine"></param>
    /// <param name="ShowHideDialog"></param>
    /// <returns></returns>
    procedure RegisterPickingDocumentLines(var WarehouseActivityLine: Record "Warehouse Activity Line"; ShowHideDialog: Boolean): Boolean
    var
        WhseActivityRegister: Codeunit "Whse.-Activity-Register";
    begin
        WhseActivityRegister.ShowHideDialog(ShowHideDialog);
        WhseActivityRegister.SetSuppressCommit(true);
        WhseActivityRegister.Run(WarehouseActivityLine);

        if GetLastErrorText() <> '' then
            exit(false);

        exit(true);
    end;

    #endregion Register

    #region Cancel Register Picking (Nicht umgesetzt)

    local procedure RegisterCancelScanForPicking()
    var
        NotCurrentlyImplementedErr: Label 'Currently not developed.';
    begin
        Error(NotCurrentlyImplementedErr);
        // BETFNMDEGeneralMgt.CheckMDEProcessForCancel(BETFNMDEProcess);
        //
        // WarehouseActivityHeader.Get(BETFNMDEProcess."Source Document Type",BETFNMDEProcess."Source Document No.");
        // if WarehouseActivityHeader."Location Code" <> BETFNMDEProcess."Location Code" then
        //  Error(WrongLocCodeErr,WarehouseActivityHeader."No.",WarehouseActivityHeader."Location Code");
        //
        // //Stellplatzbuchung
        // RegisterBinMovementForCancelScan(BETFNMDEProcess);
        //
        // //Kommissionierbeleg neue Zeile
        // BETFNMDEGeneralMgt.GetItemVariantFromBarcode(BETFNMDEProcess.Barcode,ItemVariant);
        // //BETFNEAN.Get(BETFNMDEProcess.Barcode);
        // GetShipmentLineForStornoScan(BETFNMDEProcess,WarehouseShipmentLine);  //WA Zeile aus Reg. Beleg finden für Variante/Stellplatz
        //
        // CreatePick_Line(WarehouseActivityHeader,WarehouseShipmentLine,ItemVariant,BETFNMDEProcess.Quantity,BETFNMDEProcess."Location Code"); //neue Kommi.zeile erstellen
        // BinProposalAfterCancelScan(WarehouseActivityHeader,WarehouseShipmentLine,BETFNMDEProcess); //Stellplatz für neue Zeile ermitteln
        //
        // ClearNextForPickFieldsOnMDEProcessContainer(BETFNMDEProcess);
        // WriteNextItemToPickOnMDEProcessContainer(BETFNMDEProcess);
        // BETFNMDEProcess."Is Cancel" := false;
    end;
    #endregion Cancel Register Picking (Nicht umgesetzt)

    #region Fill

    /// <summary>
    /// 
    /// </summary>
    /// <param name="WarehouseJournalLine"></param>
    /// <param name="TempBETFNMDEProcess"></param>
    /// <param name="FromBinCode"></param>
    /// <param name="ToBinCode"></param>
    procedure FillWarehouseJournalLineFromMDEProcess(var WarehouseJournalLine: Record "Warehouse Journal Line"; var TempBETFNMDEProcess: Record "BET FN MDE Process" temporary; FromBinCode: Code[20]; ToBinCode: Code[20])
    var
        BETFNBEWarehouseSetup: Record "BET FN BE Warehouse Setup";
        FromBin: Record Bin;
        ToBin: Record Bin;
        ItemVariant: Record "Item Variant";
        Location: Record Location;
        WarehouseJournalBatch: Record "Warehouse Journal Batch";
        WarehouseJournalTemplate: Record "Warehouse Journal Template";
        WarehouseJnlLnFuncs: Codeunit "BET FN Warehouse Jnl Ln Funcs";
        BETFNHelpersSetup: Codeunit "BET FN Helpers - Setup";
    begin
        //Warehouse Journal Line aus MDE Process Container füllen. Entry Type muss außerhalb gefüllt werden
        BETFNBEWarehouseSetup.Get();
        if BETFNBEWarehouseSetup."MDE Whse. J. Template" = '' then
            BETFNHelpersSetup.TestSetupFields(Database::"BET FN BE Warehouse Setup", BETFNBEWarehouseSetup.FieldNo("MDE Whse. J. Template"));
        if BETFNBEWarehouseSetup."MDE Whse. J. Batch Name" = '' then
            BETFNHelpersSetup.TestSetupFields(Database::"BET FN BE Warehouse Setup", BETFNBEWarehouseSetup.FieldNo("MDE Whse. J. Batch Name"));

        Location.Get(CopyStr(TempBETFNMDEProcess."Location Code", 1, MaxStrLen(Location.Code)));

        if FromBinCode <> '' then
            FromBin.Get(Location.Code, FromBinCode);

        if ToBinCode <> '' then
            ToBin.Get(Location.Code, ToBinCode);

        WarehouseJournalTemplate.Get(BETFNBEWarehouseSetup."MDE Whse. J. Template");
        WarehouseJournalBatch.Get(BETFNBEWarehouseSetup."MDE Whse. J. Template", BETFNBEWarehouseSetup."MDE Whse. J. Batch Name", Location.Code);

        WarehouseJournalLine.Init();
        WarehouseJournalLine."Line No." := 10000;
        WarehouseJournalLine.Validate("Journal Template Name", BETFNBEWarehouseSetup."MDE Whse. J. Template");
        WarehouseJournalLine.Validate("Location Code", Location.Code);
        WarehouseJournalLine.Validate("Journal Batch Name", BETFNBEWarehouseSetup."MDE Whse. J. Batch Name");
        WarehouseJournalLine."Source Code" := WarehouseJournalTemplate."Source Code";
        WarehouseJournalLine."Registering No. Series" := WarehouseJournalBatch."Registering No. Series";
        WarehouseJournalLine."Registering Date" := WorkDate();
        WarehouseJournalLine.Validate("Item No.", TempBETFNMDEProcess."Item No.");
        WarehouseJournalLine.Validate("Variant Code", TempBETFNMDEProcess."Variant Code");
        if TempBETFNMDEProcess."Process Type" in [TempBETFNMDEProcess."Process Type"::"Put-away from Receipt", TempBETFNMDEProcess."Process Type"::"Free Take", TempBETFNMDEProcess."Process Type"::"Free Put-away"] then begin
            if TempBETFNMDEProcess."Variant Code" <> '' then
                WarehouseJnlLnFuncs.FillVariantFieldsOnWhseJnlLine(WarehouseJournalLine, ItemVariant);
        end else
            WarehouseJnlLnFuncs.FillVariantFieldsOnWhseJnlLine(WarehouseJournalLine, ItemVariant);

        if FromBin.Code <> '' then begin
            WarehouseJournalLine.Validate("From Zone Code", FromBin."Zone Code");
            WarehouseJournalLine.Validate("From Bin Code", FromBin.Code);
        end;

        if ToBin.Code <> '' then begin
            WarehouseJournalLine.Validate("To Zone Code", ToBin."Zone Code");
            WarehouseJournalLine.Validate("To Bin Code", ToBin.Code);
        end;

        if TempBETFNMDEProcess."Process Type" in [TempBETFNMDEProcess."Process Type"::"Put-away from Receipt", TempBETFNMDEProcess."Process Type"::"Free Take", TempBETFNMDEProcess."Process Type"::"Free Put-away"] then begin
            WarehouseJournalLine.Validate("Serial No.", TempBETFNMDEProcess."Serial No.");
            WarehouseJournalLine.Validate("Lot No.", TempBETFNMDEProcess."Lot No.");
        end;
        WarehouseJournalLine.Validate(Quantity, TempBETFNMDEProcess.Quantity);
    end;

    /// <summary>
    /// 
    /// </summary>
    /// <param name="BinContent"></param>
    /// <param name="WarehouseJournalLine"></param>
    /// <param name="FromBinCode"></param>
    /// <param name="ToBinCode"></param>
    procedure FillWarehouseJournalLineFromBinContent(BinContent: Record "Bin Content"; var WarehouseJournalLine: Record "Warehouse Journal Line"; FromBinCode: Code[20]; ToBinCode: Code[20])
    var
        BETFNBEWarehouseSetup: Record "BET FN BE Warehouse Setup";
        FromBin: Record Bin;
        ToBin: Record Bin;
        Location: Record Location;
        BETFNHelpersSetup: Codeunit "BET FN Helpers - Setup";
    begin
        //Warehouse Journal Line aus Bin Content füllen. Entry Type muss außerhalb gefüllt werden
        BETFNBEWarehouseSetup.Get();
        if BETFNBEWarehouseSetup."MDE Whse. J. Template" = '' then
            BETFNHelpersSetup.TestSetupFields(Database::"BET FN BE Warehouse Setup", BETFNBEWarehouseSetup.FieldNo("MDE Whse. J. Template"));
        if BETFNBEWarehouseSetup."MDE Whse. J. Batch Name" = '' then
            BETFNHelpersSetup.TestSetupFields(Database::"BET FN BE Warehouse Setup", BETFNBEWarehouseSetup.FieldNo("MDE Whse. J. Batch Name"));

        Location.Get(BinContent."Location Code");

        if FromBinCode <> '' then
            FromBin.Get(Location.Code, FromBinCode);

        if ToBinCode <> '' then
            ToBin.Get(Location.Code, ToBinCode);

        WarehouseJournalLine.Init();
        WarehouseJournalLine.Validate("Journal Template Name", BETFNBEWarehouseSetup."MDE Whse. J. Template");
        WarehouseJournalLine.Validate("Journal Batch Name", BETFNBEWarehouseSetup."MDE Whse. J. Batch Name");
        WarehouseJournalLine.Validate("Location Code", Location.Code);
        WarehouseJournalLine.Validate("Item No.", BinContent."Item No.");
        WarehouseJournalLine.Validate("Variant Code", BinContent."Variant Code");


        if FromBin.Code <> '' then begin
            WarehouseJournalLine.Validate("From Zone Code", FromBin."Zone Code");
            WarehouseJournalLine.Validate("From Bin Code", FromBin.Code);
        end;

        if ToBin.Code <> '' then begin
            WarehouseJournalLine.Validate("To Zone Code", ToBin."Zone Code");
            WarehouseJournalLine.Validate("To Bin Code", ToBin.Code);
        end;
        BinContent.CalcFields(Quantity);
        WarehouseJournalLine.Validate(Quantity, BinContent.Quantity);
    end;

    /// <summary>
    /// 
    /// </summary>
    /// <param name="BETFNMDEProcess"></param>
    /// <param name="ItemVariant"></param>
    procedure FillFieldsFromItemVariant(var BETFNMDEProcess: Record "BET FN MDE Process"; ItemVariant: Record "Item Variant")
    var
        Item: Record Item;
    begin
        Item.Get(ItemVariant."Item No.");
        BETFNMDEProcess."Item Descr." := Item.Description;
        BETFNMDEProcess.Colour := ItemVariant."BET FN Colour";
        ItemVariant.CalcFields("BET FN Colour Description");
        BETFNMDEProcess."Colour Description" := ItemVariant."BET FN Colour Description";
        BETFNMDEProcess."Size Run" := ItemVariant."BET FN Size Run";
        BETFNMDEProcess.Size := ItemVariant."BET FN Size";
        BETFNMDEProcess."Item No. 2" := Item."No. 2";

        OnAfterFillFieldsFromItemVariant(Item, BETFNMDEProcess, ItemVariant);
    end;

    /// <summary>
    /// 
    /// </summary>
    /// <param name="TempBETFNMDEProcess"></param>
    procedure FillLastScannedFields(var TempBETFNMDEProcess: Record "BET FN MDE Process" temporary)
    var
        BETFNScanCheckHeader: Record "BET FN Scan Check Header";
        BETFNScanCheckLine: Record "BET FN Scan Check Line";
        Bin: Record Bin;
        Item: Record Item;
        ItemVariant: Record "Item Variant";
        Location: Record Location;
        WarehouseReceiptHeader: Record "Warehouse Receipt Header";
        BETFNMDEGeneralMgt: Codeunit "BET FN MDE General Mgt";
        BETFNScanCheckMgt: Codeunit "BET FN Scan Check Mgt";
        FreeTakeLastTextLbl: Label '%1 | %2 | %3', Comment = '%1 %2 %3';
        LastText2Lbl: Label '%1 | %2 | %3 | %4 | %5 | %6', Comment = '%1 %2 %3 %4 %5 %6';
        LastText3Lbl: Label '%1 | %2 | %3 | %4 | %5 | %6', Comment = '%1 %2 %3 %4 %5 %6';
        LastTextLbl: Label '%1 | %2 | %3', Comment = '%1 %2 %3';
        MultiLastTextLbl: Label '%1 | %2 | %3 | %4', Comment = '%1 %2 %3 %4';
        OneItemLastTextLbl: Label '%1 | %2 | %3 | %4', Comment = '%1 %2 %3 %4';
        PickLastTextLbl: Label '%1 | %2 | %3', Comment = '%1 %2 %3';
        ScanWhsReceiptLastText3Lbl: Label '%1 | %2 (Outst.: %3)', Comment = '%1 %2 %3';
        ScanWhsReceiptLastTextCancelLbl: Label '%1 Quantity -%2', Comment = '%1 %2';
        ScanWhsReceiptLastTextLbl: Label '%1 Quantity %2', Comment = '%1 %2';
        FillLastText2Array: array[6] of Text;
        FillLastText3Array: array[6] of Text;
        FillLastTextArray: array[6] of Text;
        LastText: Text;
        LastText2: Text;
        LastText3: Text;
    begin
        Item.Get(TempBETFNMDEProcess."Item No.");
        Location.Get(CopyStr(TempBETFNMDEProcess."Location Code", 1, MaxStrLen(Location.Code)));
        if not ((TempBETFNMDEProcess."Process Type" in [TempBETFNMDEProcess."Process Type"::"Scan Whse. Receipt", TempBETFNMDEProcess."Process Type"::"Put-away from Receipt", TempBETFNMDEProcess."Process Type"::"Free Take", TempBETFNMDEProcess."Process Type"::"Free Put-away", TempBETFNMDEProcess."Process Type"::Picking, TempBETFNMDEProcess."Process Type"::"Multi Picking", TempBETFNMDEProcess."Process Type"::"One Item Picking"]) and (TempBETFNMDEProcess."Variant Code" = '')) then begin
            ItemVariant.Get(TempBETFNMDEProcess."Item No.", TempBETFNMDEProcess."Variant Code");
            ItemVariant.CalcFields("BET FN Colour Description");
        end;
        TempBETFNMDEProcess."Last Item No. Scanned" := TempBETFNMDEProcess."Item No.";
        TempBETFNMDEProcess."Last Item Variant Scanned" := TempBETFNMDEProcess."Variant Code";
        TempBETFNMDEProcess."Last Item Description Scanned" := Item.Description;
        if TempBETFNMDEProcess."Process Type" = TempBETFNMDEProcess."Process Type"::"Put-away from Receipt" then
            TempBETFNMDEProcess."Last Item Description Scanned" := CopyStr(Item.Description
                + ' ' + ItemVariant."BET FN Colour"
                + ' ' + ItemVariant."BET FN Colour Description"
                + ' ' + ItemVariant."BET FN Size Run"
                + ' ' + ItemVariant."BET FN Size", 1, MaxStrLen(TempBETFNMDEProcess."Last Item Description Scanned"));
        TempBETFNMDEProcess."Last Barcode Scanned" := TempBETFNMDEProcess.Barcode;
        TempBETFNMDEProcess."Last Bin Scanned" := TempBETFNMDEProcess."Bin Code";
        TempBETFNMDEProcess."Las Container No. For Pick" := TempBETFNMDEProcess."Container No.";

        Location.Get(CopyStr(TempBETFNMDEProcess."Location Code", 1, MaxStrLen(Location.Code)));
        if (Location."Directed Put-away and Pick") and (TempBETFNMDEProcess."Process Type" <> "BET FN MDE Process Type"::"Scan Whse. Receipt") then
            Bin.Get(CopyStr(TempBETFNMDEProcess."Location Code", 1, MaxStrLen(Bin."Location Code")), TempBETFNMDEProcess."Last Bin Scanned");

        if (TempBETFNMDEProcess."Process Type" = "BET FN MDE Process Type"::"Put-away from Receipt") and
           (TempBETFNMDEProcess."Last Bin Scanned" <> '') and
           (Bin.Code = '')
        then
            Bin.Get(CopyStr(TempBETFNMDEProcess."Location Code", 1, MaxStrLen(Bin."Location Code")), TempBETFNMDEProcess."Last Bin Scanned");

        TempBETFNMDEProcess."Last Bin Scanned Descr." := Bin.Description;

        TempBETFNMDEProcess."Last Quantity Scanned" := TempBETFNMDEProcess.Quantity;

        OnAfterSetFieldsOnTempBETFNMDEProcess(TempBETFNMDEProcess, Location, Bin, Item, ItemVariant);

        Clear(LastText);
        Clear(LastText2);
        Clear(LastText3);

        Clear(FillLastTextArray);
        Clear(FillLastText2Array);
        Clear(FillLastText3Array);

        //Standard, Abweichungen können je Prozess definiert werden
        //Konstanten %1, %2, %3, %4 mit Werten befüllen
        FillLastTextArray[1] := TempBETFNMDEProcess."Last Barcode Scanned";
        FillLastTextArray[2] := Format(TempBETFNMDEProcess."Last Quantity Scanned");
        FillLastTextArray[3] := TempBETFNMDEProcess."Last Bin Scanned Descr.";
        FillLastTextArray[4] := '';

        case TempBETFNMDEProcess."Process Type" of
            TempBETFNMDEProcess."Process Type"::"Free Take":
                begin
                    LastText := FreeTakeLastTextLbl;
                    FillLastTextArray[1] := TempBETFNMDEProcess."Last Bin Scanned Descr.";
                    if TempBETFNMDEProcess."Is Cancel" then
                        FillLastTextArray[2] := Format(-TempBETFNMDEProcess."Last Quantity Scanned")
                    else
                        FillLastTextArray[2] := Format(TempBETFNMDEProcess."Last Quantity Scanned");
                    FillLastTextArray[3] := TempBETFNMDEProcess."Last Barcode Scanned";
                    FillLastTextArray[4] := '';
                end;
            TempBETFNMDEProcess."Process Type"::Picking:
                begin
                    LastText := PickLastTextLbl;
                    FillLastTextArray[1] := TempBETFNMDEProcess."Last Bin Scanned Descr.";
                    FillLastTextArray[2] := Format(TempBETFNMDEProcess."Last Quantity Scanned");
                    FillLastTextArray[3] := TempBETFNMDEProcess."Last Barcode Scanned";
                    FillLastTextArray[4] := '';
                    if TempBETFNMDEProcess."Serial No." <> '' then
                        FillLastTextArray[3] := TempBETFNMDEProcess."Serial No."
                    else
                        if TempBETFNMDEProcess."Lot No." <> '' then
                            FillLastTextArray[3] := TempBETFNMDEProcess."Lot No.";
                    TempBETFNMDEProcess."Last Scan Text 2" := CopyStr(TempBETFNMDEProcess."Serial No." + ' | ' + TempBETFNMDEProcess."Lot No.", 1, MaxStrLen(TempBETFNMDEProcess."Last Scan Text 2"));
                    TempBETFNMDEProcess."Last Scan Text 3" := TempBETFNMDEProcess."Last Item Description Scanned";
                end;
            TempBETFNMDEProcess."Process Type"::"One Item Picking":
                begin
                    LastText := OneItemLastTextLbl;
                    FillLastTextArray[1] := TempBETFNMDEProcess."Las Container No. For Pick";
                    FillLastTextArray[2] := TempBETFNMDEProcess."Last Bin Scanned Descr.";
                    FillLastTextArray[3] := TempBETFNMDEProcess."Last Barcode Scanned";
                    FillLastTextArray[4] := Format(TempBETFNMDEProcess."Last Quantity Scanned");
                    if TempBETFNMDEProcess."Serial No." <> '' then
                        FillLastTextArray[3] := TempBETFNMDEProcess."Serial No."
                    else
                        if TempBETFNMDEProcess."Lot No." <> '' then
                            FillLastTextArray[3] := TempBETFNMDEProcess."Lot No.";
                    TempBETFNMDEProcess."Last Scan Text 2" := CopyStr(TempBETFNMDEProcess."Serial No." + ' | ' + TempBETFNMDEProcess."Lot No.", 1, MaxStrLen(TempBETFNMDEProcess."Last Scan Text 2"));
                    TempBETFNMDEProcess."Last Scan Text 3" := TempBETFNMDEProcess."Last Item Description Scanned";
                end;
            TempBETFNMDEProcess."Process Type"::"Multi Picking":
                begin
                    LastText := MultiLastTextLbl;
                    FillLastTextArray[1] := TempBETFNMDEProcess."Last Bin Scanned Descr.";
                    FillLastTextArray[2] := TempBETFNMDEProcess."Last Barcode Scanned";
                    FillLastTextArray[3] := TempBETFNMDEProcess."Las Container No. For Pick";
                    FillLastTextArray[4] := Format(TempBETFNMDEProcess."Last Quantity Scanned");
                    if TempBETFNMDEProcess."Serial No." <> '' then
                        FillLastTextArray[2] := TempBETFNMDEProcess."Serial No."
                    else
                        if TempBETFNMDEProcess."Lot No." <> '' then
                            FillLastTextArray[2] := TempBETFNMDEProcess."Lot No.";
                    TempBETFNMDEProcess."Last Scan Text 2" := CopyStr(TempBETFNMDEProcess."Serial No." + ' | ' + TempBETFNMDEProcess."Lot No.", 1, MaxStrLen(TempBETFNMDEProcess."Last Scan Text 2"));
                    TempBETFNMDEProcess."Last Scan Text 3" := TempBETFNMDEProcess."Last Item Description Scanned";
                end;
            TempBETFNMDEProcess."Process Type"::"Scan Whse. Receipt":
                begin
                    //Scan Last 1
                    if TempBETFNMDEProcess."Is Cancel" then
                        LastText := ScanWhsReceiptLastTextCancelLbl
                    else
                        LastText := ScanWhsReceiptLastTextLbl;

                    FillLastTextArray[1] := TempBETFNMDEProcess."Last Barcode Scanned";
                    FillLastTextArray[2] := Format(TempBETFNMDEProcess."Last Quantity Scanned");
                    FillLastTextArray[3] := '';
                    FillLastTextArray[4] := '';

                    //Scan Last 2
                    LastText2 := LastText2Lbl;
                    FillLastText2Array[1] := TempBETFNMDEProcess."Last Item Description Scanned";
                    FillLastText2Array[2] := Format(TempBETFNMDEProcess."Last Quantity Scanned");
                    FillLastText2Array[3] := ItemVariant."BET FN Colour";
                    FillLastText2Array[4] := ItemVariant."BET FN Colour Description";
                    FillLastText2Array[5] := ItemVariant."BET FN Size Run";
                    FillLastText2Array[6] := ItemVariant."BET FN Size";

                    //Scan Last 3
                    WarehouseReceiptHeader.Get(TempBETFNMDEProcess."Whse. Receipt No.");
                    BETFNScanCheckHeader.Get(BETFNScanCheckMgt.CreateScanDocument(WarehouseReceiptHeader, false));

                    Clear(BETFNScanCheckLine);
                    BETFNScanCheckLine.SetRange("Document No.", BETFNScanCheckHeader."Document No.");
                    BETFNScanCheckLine.SetRange("Item No.", TempBETFNMDEProcess."Last Item No. Scanned");
                    BETFNScanCheckLine.SetRange("Variant Code", TempBETFNMDEProcess."Last Item Variant Scanned");
                    if BETFNScanCheckLine.FindFirst() then begin
                        LastText3 := ScanWhsReceiptLastText3Lbl;
                        FillLastText3Array[1] := Format(BETFNScanCheckLine."Qty. Recorded");
                        FillLastText3Array[2] := Format(BETFNScanCheckLine."Qty. Expected");
                        FillLastText3Array[3] := Format(BETFNScanCheckLine."Qty. Expected" - BETFNScanCheckLine."Qty. Recorded");
                        FillLastText3Array[4] := '';
                        FillLastText3Array[5] := '';
                        FillLastText3Array[6] := '';
                    end;
                end;
            TempBETFNMDEProcess."Process Type"::"Put-away from Receipt":
                begin
                    LastText := LastTextLbl;
                    FillLastTextArray[1] := TempBETFNMDEProcess."Last Barcode Scanned";
                    FillLastTextArray[2] := Format(TempBETFNMDEProcess."Last Quantity Scanned");
                    FillLastTextArray[3] := TempBETFNMDEProcess."Last Bin Scanned";
                    FillLastTextArray[4] := '';
                end;
            else begin
                LastText := LastTextLbl;
                LastText2 := LastText2Lbl;
                LastText3 := LastText3Lbl;
            end;
        end;

        //Last Scan Text 1
        TempBETFNMDEProcess."Last Scan Text" := StrSubstNo(LastText,
                                                      FillLastTextArray[1],
                                                      FillLastTextArray[2],
                                                      FillLastTextArray[3],
                                                      FillLastTextArray[4]
                                                      );
        if LastText2 <> '' then
            TempBETFNMDEProcess."Last Scan Text 2" := StrSubstNo(LastText2,
                                                          FillLastText2Array[1],
                                                          FillLastText2Array[2],
                                                          FillLastText2Array[3],
                                                          FillLastText2Array[4],
                                                          FillLastText2Array[5],
                                                          FillLastText2Array[6]
                                                          );

        if LastText3 <> '' then
            //Aktuell nicht verwendet
            TempBETFNMDEProcess."Last Scan Text 3" := StrSubstNo(LastText3,
                                                          FillLastText3Array[1],
                                                          FillLastText3Array[2],
                                                          FillLastText3Array[3],
                                                          FillLastText3Array[4],
                                                          FillLastText3Array[5],
                                                          FillLastText3Array[6]
                                                          );

        case TempBETFNMDEProcess."Process Type" of
            TempBETFNMDEProcess."Process Type"::"Free Take", TempBETFNMDEProcess."Process Type"::Picking, TempBETFNMDEProcess."Process Type"::"Multi Picking":
                begin
                    TempBETFNMDEProcess."Inventory From Bin" := BETFNMDEGeneralMgt.GetVariantAvailabilityOnBin(Location.Code,
                                                                                        TempBETFNMDEProcess."Last Item No. Scanned",
                                                                                        TempBETFNMDEProcess."Last Item Variant Scanned",

                                                                                        TempBETFNMDEProcess."Last Bin Scanned");

                    TempBETFNMDEProcess."Inventory To Bin" := BETFNMDEGeneralMgt.GetVariantAvailabilityOnBin(Location.Code,
                                                                                      TempBETFNMDEProcess."Last Item No. Scanned",
                                                                                      TempBETFNMDEProcess."Last Item Variant Scanned",
                                                                                      TempBETFNMDEProcess."Transfer Bin Code");


                end;
            TempBETFNMDEProcess."Process Type"::"Put-away from Receipt":
                begin
                    TempBETFNMDEProcess."Inventory From Bin" := BETFNMDEGeneralMgt.GetVariantAvailabilityOnBin(Location.Code,
                                                                                        TempBETFNMDEProcess."Last Item No. Scanned",
                                                                                        TempBETFNMDEProcess."Last Item Variant Scanned",
                                                                                        Location."Receipt Bin Code");

                    TempBETFNMDEProcess."Inventory To Bin" := BETFNMDEGeneralMgt.GetVariantAvailabilityOnBin(Location.Code,
                                                                                        TempBETFNMDEProcess."Last Item No. Scanned",
                                                                                        TempBETFNMDEProcess."Last Item Variant Scanned",
                                                                                        TempBETFNMDEProcess."Last Bin Scanned");

                end;
            TempBETFNMDEProcess."Process Type"::"Free Put-away":
                begin
                    TempBETFNMDEProcess."Inventory From Bin" := BETFNMDEGeneralMgt.GetVariantAvailabilityOnBin(Location.Code,
                                                                                        TempBETFNMDEProcess."Last Item No. Scanned",
                                                                                        TempBETFNMDEProcess."Last Item Variant Scanned",
                                                                                        TempBETFNMDEProcess."Transfer Bin Code");

                    TempBETFNMDEProcess."Inventory To Bin" := BETFNMDEGeneralMgt.GetVariantAvailabilityOnBin(Location.Code,
                                                                                        TempBETFNMDEProcess."Last Item No. Scanned",
                                                                                        TempBETFNMDEProcess."Last Item Variant Scanned",
                                                                                        TempBETFNMDEProcess."Last Bin Scanned");
                end;
        end;
    end;

    #endregion Fill

    #region Helper

    /// <summary>
    /// 
    /// </summary>
    /// <returns></returns>
    local procedure GetInitQuantity(): Decimal
    begin
        exit(1);
        //Durch Einrichtung Steuerbar?
        /*
        if not KeyDataMgtDS_LC.IsBeternaUser then begin
          exit(0);
        end else begin
          exit(1);
        end;
        */

    end;

    local procedure SetBinSuggestionFromPutAwayDoc(var BETFNMDEProcess: Record "BET FN MDE Process")
    var
        Bin: Record Bin;
        BinContent: Record "Bin Content";
        WarehouseActivityLine: Record "Warehouse Activity Line";
        ItemNotInDocumentErr: Label 'Item No. "%1", Variant Code "%2" has no lines in put-away document "%3".', Comment = '%1 = item no., %2 = variant code, %3 = document no.';
    begin
        // Primary: suggest the bin from the Place lines of the selected put-away document.
        // This reflects the bin the warehouse engine calculated – even for items with no existing stock.
        if BETFNMDEProcess."Source Document No." <> '' then begin
            WarehouseActivityLine.SetLoadFields("Line No.", "Location Code", "Bin Code");
            WarehouseActivityLine.SetRange("Activity Type", WarehouseActivityLine."Activity Type"::"Put-away");
            WarehouseActivityLine.SetRange("No.", BETFNMDEProcess."Source Document No.");
            WarehouseActivityLine.SetRange("Action Type", WarehouseActivityLine."Action Type"::Place);
            WarehouseActivityLine.SetRange("Item No.", BETFNMDEProcess."Item No.");
            WarehouseActivityLine.SetRange("Variant Code", BETFNMDEProcess."Variant Code");
            WarehouseActivityLine.SetRange("Serial No.", BETFNMDEProcess."Serial No.");
            WarehouseActivityLine.SetRange("Lot No.", BETFNMDEProcess."Lot No.");
            WarehouseActivityLine.SetFilter("Qty. Outstanding", '>%1', 0);
            if WarehouseActivityLine.FindFirst() then begin
                BETFNMDEProcess."Next Source Document Line No." := WarehouseActivityLine."Line No.";
                BETFNMDEProcess."First Bin allready ass." := WarehouseActivityLine."Bin Code";
                Bin.SetLoadFields(Description);
                if Bin.Get(WarehouseActivityLine."Location Code", WarehouseActivityLine."Bin Code") then
                    BETFNMDEProcess."First Bin allready ass. Desc." := Bin.Description;
                BETFNMDEProcess."First Bin allready ass. Qty" := 0;
                BETFNMDEProcess."First Bin Text" := WarehouseActivityLine."Bin Code";
                exit;
            end else
                // Item is not (or no longer) in the put-away document – fail immediately so
                // the user gets feedback right after the GTIN scan (state 0), not after bin scan.
                Error(ItemNotInDocumentErr, BETFNMDEProcess."Item No.", BETFNMDEProcess."Variant Code", BETFNMDEProcess."Source Document No.");
        end;

        // Fallback: suggest from existing bin content (no zone group required, only when no document selected)
        BinContent.Reset();
        BinContent.SetCurrentKey("Location Code", "Item No.", "Variant Code", "Warehouse Class Code", Fixed, "Bin Ranking");
        BinContent.SetRange("Location Code", CopyStr(BETFNMDEProcess."Location Code", 1, MaxStrLen(BinContent."Location Code")));
        BinContent.SetRange("Item No.", BETFNMDEProcess."Item No.");
        BinContent.SetRange("Variant Code", BETFNMDEProcess."Variant Code");
        BinContent.SetFilter("Block Movement", '<>%1&<>%2', BinContent."Block Movement"::All, BinContent."Block Movement"::Outbound);
        if BinContent.FindFirst() then begin
            BETFNMDEProcess."First Bin allready ass." := BinContent."Bin Code";
            BinContent.CalcFields("BET FN Bin Description", Quantity);
            BETFNMDEProcess."First Bin allready ass. Desc." := BinContent."BET FN Bin Description";
            BETFNMDEProcess."First Bin allready ass. Qty" := BinContent.Quantity;
            BETFNMDEProcess."First Bin Text" := BinContent."BET FN Bin Description";
        end;
    end;

    /// <summary>
    /// 
    /// </summary>
    /// <param name="BETFNMDEProcess"></param>
    procedure SetFirstCurrentBin(var BETFNMDEProcess: Record "BET FN MDE Process")
    var
        BETFNZoneGroup: Record "BET FN Zone Group";
        BinContent: Record "Bin Content";
        Location: Record Location;
        ZoneFilter: Text;
    begin
        if BETFNMDEProcess."Item No." = '' then
            exit;
        if BETFNMDEProcess."Variant Code" = '' then
            if not (BETFNMDEProcess."Process Type" in [BETFNMDEProcess."Process Type"::"Put-away from Receipt", BETFNMDEProcess."Process Type"::"Free Put-away"]) then
                exit;
        if not Location.Get(CopyStr(BETFNMDEProcess."Location Code", 1, MaxStrLen(Location.Code))) then
            exit;

        if Location."BET FN Allocation Zone Group" = '' then
            exit;
        ZoneFilter := BETFNZoneGroup.GetZoneFilter(Location."BET FN Allocation Zone Group", '');

        BinContent.Reset();
        BinContent.SetCurrentKey("Location Code", "Item No.", "Variant Code", "Warehouse Class Code", Fixed, "Bin Ranking");
        BinContent.SetRange("Location Code", Location.Code);
        BinContent.SetFilter("Zone Code", ZoneFilter);
        BinContent.SetRange("Item No.", BETFNMDEProcess."Item No.");
        BinContent.SetRange("Variant Code", BETFNMDEProcess."Variant Code");
        BinContent.SetFilter("Block Movement", '<>%1&<>%2', BinContent."Block Movement"::All, BinContent."Block Movement"::Outbound);
        BinContent.SetFilter("Bin Code", '<>%1', Location."Shipment Bin Code");
        OnBeforeBinContentFindOnSetFirstCurBin(BETFNMDEProcess, BinContent);
        if BinContent.FindSet() then begin
            BETFNMDEProcess."First Bin allready ass." := BinContent."Bin Code";
            BinContent.CalcFields("BET FN Bin Description");
            BETFNMDEProcess."First Bin allready ass. Desc." := BinContent."BET FN Bin Description";
            BinContent.CalcFields(Quantity);
            BETFNMDEProcess."First Bin allready ass. Qty" := BinContent.Quantity;
            BETFNMDEProcess."First Bin Text" := BinContent."BET FN Bin Description";

            OnAfterSetFieldsOnBETFNMDEProcess(BETFNMDEProcess, Location, BinContent);

        end else begin
            BETFNMDEProcess."First Bin allready ass." := '';
            BETFNMDEProcess."First Bin allready ass. Desc." := '';
            BETFNMDEProcess."First Bin allready ass. Qty" := 0;
            BETFNMDEProcess."First Bin Text" := '';
        end;
    end;

    /// <summary>
    /// 
    /// </summary>
    /// <param name="BETFNMDEProcess"></param>
    local procedure ClearItemFields(var BETFNMDEProcess: Record "BET FN MDE Process")
    begin
        BETFNMDEProcess."Item No." := '';
        BETFNMDEProcess."Variant Code" := '';
        BETFNMDEProcess."Item Descr." := '';
        BETFNMDEProcess.Colour := '';
        BETFNMDEProcess."Colour Description" := '';
        BETFNMDEProcess."Size Run" := '';
        BETFNMDEProcess.Size := '';
        BETFNMDEProcess."First Bin Text" := '';
        BETFNMDEProcess."Item No. 2" := '';
        if BETFNMDEProcess."Process Type" in [BETFNMDEProcess."Process Type"::"Put-away from Receipt", BETFNMDEProcess."Process Type"::"Free Take", BETFNMDEProcess."Process Type"::"Free Put-away"] then begin
            BETFNMDEProcess."Serial No." := '';
            BETFNMDEProcess."Lot No." := '';
            BETFNMDEProcess.GTIN := '';
            BETFNMDEProcess."First Bin allready ass." := '';
            BETFNMDEProcess."First Bin allready ass. Desc." := '';
            BETFNMDEProcess."First Bin allready ass. Qty" := 0;
        end;
    end;

    /// <summary>
    /// 
    /// </summary>
    /// <param name="BETFNMDEProcess"></param>
    /// <param name="Bin"></param>
    local procedure CheckBlockValues(BETFNMDEProcess: Record "BET FN MDE Process"; Bin: Record Bin)
    var
        BinBlockedPickingErr: Label 'Bin %1 is block for picking.', Comment = '%1: bin';
        BinBlockedTakingErr: Label 'Bin %1 blocked for taking.', Comment = '%1: bin';
        BinBlockedTransferErr: Label 'Bin %1 blocked for to-bin transfer.', Comment = '%1: bin';
    begin
        //Sperrkennzeichen prüfen
        case BETFNMDEProcess."Process Type" of
            //Einlagerung
            BETFNMDEProcess."Process Type"::"Free Put-away", BETFNMDEProcess."Process Type"::"Put-away from Receipt":
                if (Bin."Block Movement" in [Bin."Block Movement"::All, Bin."Block Movement"::Inbound]) then
                    Error(BinBlockedTransferErr, Bin.Code);

            //Entnahme
            BETFNMDEProcess."Process Type"::"Free Take", BETFNMDEProcess."Process Type"::Removal:
                if (Bin."Block Movement" in [Bin."Block Movement"::All, Bin."Block Movement"::Outbound]) then
                    Error(BinBlockedTakingErr, Bin.Code);

            //Kommissionieren
            BETFNMDEProcess."Process Type"::Picking, BETFNMDEProcess."Process Type"::"Multi Picking":

                if (Bin."Block Movement" in [Bin."Block Movement"::All, Bin."Block Movement"::Outbound]) then
                    Error(BinBlockedPickingErr, Bin.Code);
        end;
    end;

    #endregion Helper

    #region Events

    [IntegrationEvent(false, false)]
    local procedure OnBeforeProcessInputPutAwayWhseReceipt(var TempBETFNMDEProcess: Record "BET FN MDE Process"; var HasError: Boolean; var IsHandled: Boolean)
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnProcessInputPutAwayWhseReceiptOnBeforeProcessScanState0(var BETFNMDEProcess: Record "BET FN MDE Process"; BETFNMDEScannedValue: Enum "BET FN MDE Scanned Value"; var HasError: Boolean; var IsHandled: Boolean)
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnProcessInputPutAwayWhseReceiptOnAfterProcessScanState0(var BETFNMDEProcess: Record "BET FN MDE Process"; BETFNMDEScannedValue: Enum "BET FN MDE Scanned Value")
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnProcessInputPutAwayWhseReceiptOnBeforeProcessScanState1(var BETFNMDEProcess: Record "BET FN MDE Process"; BETFNMDEScannedValue: Enum "BET FN MDE Scanned Value"; var HasError: Boolean; var IsHandled: Boolean)
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnProcessInputPutAwayWhseReceiptOnAfterProcessScanState1(var BETFNMDEProcess: Record "BET FN MDE Process"; BETFNMDEScannedValue: Enum "BET FN MDE Scanned Value"; var HasError: Boolean; var IsHandled: Boolean)
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnBeforeProcessInputFreeTake(var TempBETFNMDEProcess: Record "BET FN MDE Process" temporary; var HasError: Boolean; var IsHandled: Boolean)
    begin
    end;

    [Obsolete('48588 - Replaced by OnProcessInputFreeTakeOnBeforeProcScanSt0 - Parameter var is missing', '27.5')]
    [IntegrationEvent(false, false)]
    local procedure OnProcessInputFreeTakeOnBeforeProcScanState0(var TempBETFNMDEProcess: Record "BET FN MDE Process" temporary; BETFNMDEScannedValue: Enum "BET FN MDE Scanned Value"; HasError: Boolean; var IsHandled: Boolean)
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnProcessInputFreeTakeOnBeforeProcScanSt0(var TempBETFNMDEProcess: Record "BET FN MDE Process" temporary; BETFNMDEScannedValue: Enum "BET FN MDE Scanned Value"; var HasError: Boolean; var IsHandled: Boolean)
    begin
    end;

    [Obsolete('48588 - Replaced by OnProcessInputFreeTakeOnAfterProcScanSt0 - Parameter var is missing', '27.5')]

    [IntegrationEvent(false, false)]
    local procedure OnProcessInputFreeTakeOnAfterProcScanState0(var TempBETFNMDEProcess: Record "BET FN MDE Process" temporary; BETFNMDEScannedValue: Enum "BET FN MDE Scanned Value"; HasError: Boolean; var IsHandled: Boolean)
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnProcessInputFreeTakeOnAfterProcScanSt0(var TempBETFNMDEProcess: Record "BET FN MDE Process" temporary; BETFNMDEScannedValue: Enum "BET FN MDE Scanned Value"; var HasError: Boolean; var IsHandled: Boolean)
    begin
    end;

    [Obsolete('48588 - Replaced by OnProcessInputFreeTakeOnBeforeProcessScanSt1 - Parameter var is missing', '27.5')]

    [IntegrationEvent(false, false)]
    local procedure OnProcessInputFreeTakeOnBeforeProcScanState1(var TempBETFNMDEProcess: Record "BET FN MDE Process" temporary; BETFNMDEScannedValue: Enum "BET FN MDE Scanned Value"; HasError: Boolean; var IsHandled: Boolean)
    begin
    end;

    [IntegrationEvent(false, false)]  //check the naming
    local procedure OnProcessInputFreeTakeOnBeforeProcessScanSt1(var TempBETFNMDEProcess: Record "BET FN MDE Process" temporary; BETFNMDEScannedValue: Enum "BET FN MDE Scanned Value"; var HasError: Boolean; var IsHandled: Boolean)
    begin
    end;

    [Obsolete('48588 - Replaced by OnProcessInputFreeTakeOnAfterProcScanSt1 - Parameter var is missing', '27.5')]

    [IntegrationEvent(false, false)]
    local procedure OnProcessInputFreeTakeOnAfterProcScanState1(var TempBETFNMDEProcess: Record "BET FN MDE Process" temporary; BETFNMDEScannedValue: Enum "BET FN MDE Scanned Value"; HasError: Boolean; var IsHandled: Boolean)
    begin
    end;


    [IntegrationEvent(false, false)]
    local procedure OnProcessInputFreeTakeOnAfterProcScanSt1(var TempBETFNMDEProcess: Record "BET FN MDE Process" temporary; BETFNMDEScannedValue: Enum "BET FN MDE Scanned Value"; var HasError: Boolean; var IsHandled: Boolean)
    begin
    end;

    [Obsolete('48588 - Replaced by OnProcessInputFreeTakeOnBeforeProcScanSt2 - Parameter var is missing', '27.5')]

    [IntegrationEvent(false, false)]
    local procedure OnProcessInputFreeTakeOnBeforeProcScanState2(var TempBETFNMDEProcess: Record "BET FN MDE Process" temporary; BETFNMDEScannedValue: Enum "BET FN MDE Scanned Value"; HasError: Boolean; var IsHandled: Boolean)
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnProcessInputFreeTakeOnBeforeProcScanSt2(var TempBETFNMDEProcess: Record "BET FN MDE Process" temporary; BETFNMDEScannedValue: Enum "BET FN MDE Scanned Value"; var HasError: Boolean; var IsHandled: Boolean)
    begin
    end;

    [Obsolete('48588 - Replaced by OnProcessInputFreeTakeOnAfterProcScanSt2 - Parameter var is missing', '27.5')]

    [IntegrationEvent(false, false)]
    local procedure OnProcessInputFreeTakeOnAfterProcScanState2(var TempBETFNMDEProcess: Record "BET FN MDE Process" temporary; BETFNMDEScannedValue: Enum "BET FN MDE Scanned Value"; HasError: Boolean; var IsHandled: Boolean)
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnProcessInputFreeTakeOnAfterProcScanSt2(var TempBETFNMDEProcess: Record "BET FN MDE Process" temporary; BETFNMDEScannedValue: Enum "BET FN MDE Scanned Value"; var HasError: Boolean; var IsHandled: Boolean)
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnBeforeProcessInputFreePutAway(var TempBETFNMDEProcess: Record "BET FN MDE Process" temporary; var HasError: Boolean; var IsHandled: Boolean)
    begin
    end;

    [Obsolete('48588 - Replaced by OnProcessInputFreePutAwayOnBeforeProcScanSt0 - Parameter var is missing', '27.5')]
    [IntegrationEvent(false, false)]
    local procedure OnProcessInputFreePutAwayOnBeforeProcScanState0(var TempBETFNMDEProcess: Record "BET FN MDE Process" temporary; BETFNMDEScannedValue: Enum "BET FN MDE Scanned Value"; HasError: Boolean; var IsHandled: Boolean)
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnProcessInputFreePutAwayOnBeforeProcScanSt0(var TempBETFNMDEProcess: Record "BET FN MDE Process" temporary; BETFNMDEScannedValue: Enum "BET FN MDE Scanned Value"; var HasError: Boolean; var IsHandled: Boolean)
    begin
    end;

    [Obsolete('48588 - Replaced by OnProcessInputFreePutAwayOnAfterProcScanSt0 - Parameter var is missing', '27.5')]
    [IntegrationEvent(false, false)]
    local procedure OnProcessInputFreePutAwayOnAfterProcScanState0(var TempBETFNMDEProcess: Record "BET FN MDE Process" temporary; BETFNMDEScannedValue: Enum "BET FN MDE Scanned Value"; HasError: Boolean; var IsHandled: Boolean)
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnProcessInputFreePutAwayOnAfterProcScanSt0(var TempBETFNMDEProcess: Record "BET FN MDE Process" temporary; BETFNMDEScannedValue: Enum "BET FN MDE Scanned Value"; var HasError: Boolean; var IsHandled: Boolean)
    begin
    end;

    [Obsolete('48588 - Replaced by OnProcessInputFreePutAwayOnBeforeProcScanSt1 - Parameter var is missing', '27.5')]
    [IntegrationEvent(false, false)]
    local procedure OnProcessInputFreePutAwayOnBeforeProcScanState1(var TempBETFNMDEProcess: Record "BET FN MDE Process" temporary; BETFNMDEScannedValue: Enum "BET FN MDE Scanned Value"; HasError: Boolean; var IsHandled: Boolean)
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnProcessInputFreePutAwayOnBeforeProcScanSt1(var TempBETFNMDEProcess: Record "BET FN MDE Process" temporary; BETFNMDEScannedValue: Enum "BET FN MDE Scanned Value"; var HasError: Boolean; var IsHandled: Boolean)
    begin
    end;

    [Obsolete('48588 - Replaced by OnProcessInputFreePutAwayOnAfterProcScanSt1 - Parameter var is missing', '27.5')]
    [IntegrationEvent(false, false)]
    local procedure OnProcessInputFreePutAwayOnAfterProcScanState1(var TempBETFNMDEProcess: Record "BET FN MDE Process" temporary; BETFNMDEScannedValue: Enum "BET FN MDE Scanned Value"; HasError: Boolean; var IsHandled: Boolean)
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnProcessInputFreePutAwayOnAfterProcScanSt1(var TempBETFNMDEProcess: Record "BET FN MDE Process" temporary; BETFNMDEScannedValue: Enum "BET FN MDE Scanned Value"; var HasError: Boolean; var IsHandled: Boolean)
    begin
    end;

    [Obsolete('48588 - Replaced by OnProcessInputFreePutAwayOnBeforeProcessScanSt2 - Parameter var is missing', '27.5')]
    [IntegrationEvent(false, false)]
    local procedure OnProcessInputFreePutAwayOnBeforeProcScanState2(var TempBETFNMDEProcess: Record "BET FN MDE Process" temporary; BETFNMDEScannedValue: Enum "BET FN MDE Scanned Value"; HasError: Boolean; var IsHandled: Boolean)
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnProcessInputFreePutAwayOnBeforeProcessScanSt2(var TempBETFNMDEProcess: Record "BET FN MDE Process" temporary; BETFNMDEScannedValue: Enum "BET FN MDE Scanned Value"; var HasError: Boolean; var IsHandled: Boolean)
    begin
    end;

    [Obsolete('48588 - Replaced by OnProcessInputFreePutAwayOnAfterProcScanSt2 - Parameter var is missing', '27.5')]

    [IntegrationEvent(false, false)]
    local procedure OnProcessInputFreePutAwayOnAfterProcScanState2(var TempBETFNMDEProcess: Record "BET FN MDE Process" temporary; BETFNMDEScannedValue: Enum "BET FN MDE Scanned Value"; HasError: Boolean; var IsHandled: Boolean)
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnProcessInputFreePutAwayOnAfterProcScanSt2(var TempBETFNMDEProcess: Record "BET FN MDE Process" temporary; BETFNMDEScannedValue: Enum "BET FN MDE Scanned Value"; var HasError: Boolean; var IsHandled: Boolean)
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnBeforeProcessInputPicking(var BETFNMDEProcess: Record "BET FN MDE Process"; var IsHandled: Boolean)
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnAfterProcessInputPicking(Bin: Record Bin; ItemVariant: Record "Item Variant"; var ErrorText: Text; var IsHandled: Boolean; var BETFNMDEProcess: Record "BET FN MDE Process")
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnBeforeProcessSourceBinScanFreeTake(var TempBETFNMDEProcess: Record "BET FN MDE Process" temporary; BETFNMDEScannedValue: Enum "BET FN MDE Scanned Value"; var Bin: Record Bin; var IsHandled: Boolean)
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnAfterProcessSourceBinScanFreeTake(var TempBETFNMDEProcess: Record "BET FN MDE Process" temporary; BETFNMDEScannedValue: Enum "BET FN MDE Scanned Value"; var Bin: Record Bin)
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnBeforeProcessEANScanFreeTake(var TempBETFNMDEProcess: Record "BET FN MDE Process" temporary; BETFNMDEScannedValue: Enum "BET FN MDE Scanned Value"; var ItemVariant: Record "Item Variant"; var IsHandled: Boolean)
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnAfterProcessEANScanFreeTake(var TempBETFNMDEProcess: Record "BET FN MDE Process" temporary; BETFNMDEScannedValue: Enum "BET FN MDE Scanned Value"; var ItemVariant: Record "Item Variant")
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnAfterClearMDEProcessFieldsAfterBinScan(var TempBETFNMDEProcess: Record "BET FN MDE Process" temporary)
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnBeforeProcessSourceBinScanFreePutAway(var TempBETFNMDEProcess: Record "BET FN MDE Process" temporary; BETFNMDEScannedValue: Enum "BET FN MDE Scanned Value"; var IsHandled: Boolean)
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnAfterProcessSourceBinScanFreePutAway(Bin: Record Bin; var TempBETFNMDEProcess: Record "BET FN MDE Process" temporary; BETFNMDEScannedValue: Enum "BET FN MDE Scanned Value")
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnBeforeProcessEANScanFreePutAway(var TempBETFNMDEProcess: Record "BET FN MDE Process" temporary; BETFNMDEScannedValue: Enum "BET FN MDE Scanned Value"; var IsHandled: Boolean)
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnAfterProcessEANScanFreePutAway(ItemVariant: Record "Item Variant"; var TempBETFNMDEProcess: Record "BET FN MDE Process" temporary; BETFNMDEScannedValue: Enum "BET FN MDE Scanned Value")
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnBeforeProcessTargetBinScanFreePutAway(var TempBETFNMDEProcess: Record "BET FN MDE Process" temporary; BETFNMDEScannedValue: Enum "BET FN MDE Scanned Value"; var IsHandled: Boolean)
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnAfterProcessTargetBinScanFreePutAway(Bin: Record Bin; var TempBETFNMDEProcess: Record "BET FN MDE Process" temporary; BETFNMDEScannedValue: Enum "BET FN MDE Scanned Value")
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnProcessInputPutAwayWhseReceiptOnAfterRegisterBinMovement(var BETFNMDEProcess: Record "BET FN MDE Process")
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnAfterFillFieldsFromItemVariant(Item: Record Item; var BETFNMDEProcess: Record "BET FN MDE Process"; ItemVariant: Record "Item Variant")
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnBeforeProcessInput(var BETFNMDEProcess: Record "BET FN MDE Process"; var ReturnParamEventPub: Boolean; var IsHandled: Boolean)
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnBeforeBinContentFindOnSetFirstCurBin(var TempBETFNMDEProcess: Record "BET FN MDE Process" temporary; var BinContent: Record "Bin Content")
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnRegisterBinMovementAfterGetAvailBinContent(InventoryBuffer: Decimal; MDEProcess: Record "BET FN MDE Process"; BinContent: Record "Bin Content"; var IsHandled: Boolean)
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnRegisterBinMovementBeforeGetAvailBinContent(var BETFNMDEProcess: Record "BET FN MDE Process"; var Location: Record Location; var FromBin: Record Bin; var ToBin: Record Bin; var IsHandled: Boolean)
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnBeforeErrorsComes(var BETFNMDEProcess: Record "BET FN MDE Process")
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnBeforeProcessInputMultiPicking(var BETFNMDEProcess: Record "BET FN MDE Process"; var IsHandled: Boolean; var ExitValue: Boolean)
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnBeforeProcessInputOneItemPicking(var BETFNMDEProcess: Record "BET FN MDE Process"; var IsHandled: Boolean; var ExitValue: Boolean)
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnAfterSetFieldsOnTempBETFNMDEProcess(var TempBETFNMDEProcess: Record "BET FN MDE Process" temporary; Location: Record Location; Bin: Record Bin; Item: Record Item; ItemVariant: Record "Item Variant")
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnAfterSetFieldsOnBETFNMDEProcess(var BETFNMDEProcess: Record "BET FN MDE Process"; Location: Record Location; BinContent: Record "Bin Content")
    begin
    end;

    #endregion Events
    local procedure RaiseTextError(ErrorMessage: Text)
    var
        ErrorInfo: ErrorInfo;
    begin
        ErrorInfo.Message(ErrorMessage);
        Error(ErrorInfo);
    end;

    local procedure RaiseBinNotFoundError(ScannedBin: Text; LocationCode: Text)
    var
        ErrorInfo: ErrorInfo;
    begin
        ErrorInfo.Message(BinNotFoundErr);
        ErrorInfo.DetailedMessage(StrSubstNo(BinNotFoundDetailedErr, ScannedBin, LocationCode));
        ErrorInfo.DataClassification(DataClassification::SystemMetadata);
        ErrorInfo.ErrorType(ErrorType::Client);
        Error(ErrorInfo);
    end;
}