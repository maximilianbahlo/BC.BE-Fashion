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
        Item: Record Item;
        ItemVariant: Record "Item Variant";
        WarehouseReceiptHeader: Record "Warehouse Receipt Header";
        BETFNMDEGeneralMgt: Codeunit "BET FN MDE General Mgt";
        BETFNScanCheckMgt: Codeunit "BET FN Scan Check Mgt";
        MissingLocationErr: Label 'Bitte Lagerort angeben.';
        MissingQtyErr: Label 'Please insert Quantity.';
        MissingScanCheckHeaderErr: Label 'Scan header not found.';
        MissingWhseRecNoErr: Label 'Bitte Wareneingang angeben.';
    begin
        // Reihenfolge immer
        // 1. Barcode

        if BETFNMDEGeneralMgt.GetItemVariantFromItemReferenceBarcode(BETFNMDEProcess."Scan Input", ItemVariant) then begin
            if BETFNMDEProcess."Location Code" = '' then
                Error(MissingLocationErr);
            if BETFNMDEProcess.Quantity = 0 then
                Error(MissingQtyErr);

            if BETFNMDEProcess."Whse. Receipt No." = '' then
                Error(MissingWhseRecNoErr);

            WarehouseReceiptHeader.Get(BETFNMDEProcess."Whse. Receipt No.");

            if not BETFNScanCheckHeader.Get(BETFNScanCheckMgt.CreateScanDocument(WarehouseReceiptHeader, false)) then
                Error(MissingScanCheckHeaderErr);

            Item.Get(ItemVariant."Item No.");
            BETFNMDEProcess.Barcode := BETFNMDEProcess."Scan Input";
            BETFNMDEProcess."Item No." := ItemVariant."Item No.";
            BETFNMDEProcess."Variant Code" := ItemVariant.Code;
            FillFieldsFromItemVariant(BETFNMDEProcess, ItemVariant);
            BETFNMDEProcess."Ready to Post" := true;
        end;

        if BETFNMDEProcess."Ready to Post" then begin
            BETFNScanCheckMgt.ControlScan(BETFNMDEProcess.Barcode, BETFNMDEProcess."Is Cancel", BETFNMDEProcess.Quantity, BETFNScanCheckHeader);
            FillLastScannedFields(BETFNMDEProcess);
            BETFNMDEProcess.Quantity := GetInitQuantity();
            BETFNMDEProcess."Ready to Post" := false;
            BETFNMDEProcess."Scan Input" := '';
            BETFNMDEProcess.Barcode := '';
            BETFNMDEProcess."Is Cancel" := false;
            ClearItemFields(BETFNMDEProcess);
            exit(true);
        end;
        exit(false);
    end;

    /// <summary>
    /// Process scanned input from mde put away from receipt.                                                                                                                
    /// </summary>
    /// <param name="BETFNMDEProcess">MDE Buffer Table</param>
    /// <returns>true if scanned input could be processed, false if scanned input could not be processed</returns>
    procedure ProcessInputPutAwayWhseReceipt(var BETFNMDEProcess: Record "BET FN MDE Process"): Boolean
    var
        Bin: Record Bin;
        ItemVariant: Record "Item Variant";
        BETFNMDEGeneralMgt: Codeunit "BET FN MDE General Mgt";
        HasError: Boolean;
        IsHandled: Boolean;
        BETFNMDEScannedValue: Enum "BET FN MDE Scanned Value";

    begin
        HasError := false;
        IsHandled := false;
        OnBeforeProcessInputPutAwayWhseReceipt(BETFNMDEProcess, HasError, IsHandled);
        if IsHandled then
            exit(not HasError);
        // Reihenfolge immer
        // 1. Barcode
        // 2. Stellplatz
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
                    //1. Barcode
                    if BETFNMDEScannedValue <> BETFNMDEScannedValue::EAN then
                        RaiseTextError(BETFNMDEGeneralMgt.GetScanEANFirstError());

                    if BETFNMDEGeneralMgt.GetItemVariantFromItemReferenceBarcode(BETFNMDEProcess."Scan Input", ItemVariant) then begin
                        BETFNMDEProcess.Barcode := BETFNMDEProcess."Scan Input";
                        BETFNMDEProcess."Item No." := ItemVariant."Item No.";
                        BETFNMDEProcess."Variant Code" := ItemVariant.Code;
                        FillFieldsFromItemVariant(BETFNMDEProcess, ItemVariant);
                        // When a put-away document is selected, suggest the bin from the document
                        // (Place line). Fall back to SetFirstCurrentBin (zone-group based) only
                        // when no document is active.
                        if BETFNMDEProcess."Source Document No." <> '' then
                            SetBinSuggestionFromPutAwayDoc(BETFNMDEProcess)
                        else
                            SetFirstCurrentBin(BETFNMDEProcess);
                        BETFNMDEProcess.Quantity := GetInitQuantity();
                        BETFNMDEProcess."Ready to Post" := false;
                        BETFNMDEProcess."Scan Input" := '';
                        BETFNMDEProcess."Bin Code" := '';
                        BETFNMDEProcess."Scan State" := 1;
                        if not BETFNMDEProcess.IsTemporary() then
                            BETFNMDEProcess.Modify();
                        OnProcessInputPutAwayWhseReceiptOnAfterProcessScanState0(BETFNMDEProcess, BETFNMDEScannedValue);

                        exit(true);
                    end else
                        RaiseTextError(BETFNMDEGeneralMgt.GetNoVariantForEANError(BETFNMDEProcess."Scan Input"));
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
                        if BETFNMDEProcess.Barcode = '' then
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
        BETFNMDEGeneralMgt: Codeunit "BET FN MDE General Mgt";
        HasError: Boolean;
        IsHandled: Boolean;
        BETFNMDEScannedValue: Enum "BET FN MDE Scanned Value";
        ErrorText: Text;
    begin
        OnBeforeProcessInputFreeTake(TempBETFNMDEProcess, HasError, IsHandled);
        if IsHandled then
            exit(not HasError);
        // Reihenfolge freie Entnahme

        // 1. Zielstellplatz (Transport)
        // 2. Quellstellplatz
        // 3. EAN (Barcode, Menge kann vorher mit gegeben werden)
        BETFNMDEScannedValue := BETFNMDEGeneralMgt.WhatIsScanned(TempBETFNMDEProcess."Scan Input");

        if not BETFNMDEGeneralMgt.CheckLocationMDEBuffer(TempBETFNMDEProcess, ErrorText) then
            RaiseTextError(ErrorText);

        case TempBETFNMDEProcess."Scan State" of
            0:
                begin
#pragma warning disable AL0432
                    OnProcessInputFreeTakeOnBeforeProcessScanState0(TempBETFNMDEProcess, BETFNMDEScannedValue, HasError, IsHandled);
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
                    OnProcessInputFreeTakeOnAfterProcessScanState0(TempBETFNMDEProcess, BETFNMDEScannedValue, HasError, IsHandled);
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
                    OnProcessInputFreeTakeOnBeforeProcessScanState1(TempBETFNMDEProcess, BETFNMDEScannedValue, HasError, IsHandled);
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
                            ProcessEANScanFreeTake(TempBETFNMDEProcess, BETFNMDEScannedValue, ItemVariant);
                        else
                            RaiseTextError(BETFNMDEGeneralMgt.GetMissingSourceBinErr());
                    end;

#pragma warning disable AL0432
                    OnProcessInputFreeTakeOnAfterProcessScanState1(TempBETFNMDEProcess, BETFNMDEScannedValue, HasError, IsHandled);
                    OnProcessInputFreeTakeOnAfterProcScanState1(TempBETFNMDEProcess, BETFNMDEScannedValue, HasError, IsHandled);
#pragma warning restore AL0432
                    OnProcessInputFreeTakeOnAfterProcScanSt1(TempBETFNMDEProcess, BETFNMDEScannedValue, HasError, IsHandled);

                    if IsHandled then
                        exit(not HasError);
                end;

            2:
                begin
#pragma warning disable AL0432
                    OnProcessInputFreeTakeOnBeforeProcessScanState2(TempBETFNMDEProcess, BETFNMDEScannedValue, HasError, IsHandled);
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
                            ProcessEANScanFreeTake(TempBETFNMDEProcess, BETFNMDEScannedValue, ItemVariant);
                        else
                            RaiseTextError(BETFNMDEGeneralMgt.GetMissingSourceBinErr());
                    end;

#pragma warning disable AL0432
                    OnProcessInputFreeTakeOnAfterProcessScanState2(TempBETFNMDEProcess, BETFNMDEScannedValue, HasError, IsHandled);
                    OnProcessInputFreeTakeOnAfterProcScanState2(TempBETFNMDEProcess, BETFNMDEScannedValue, HasError, IsHandled);
#pragma warning restore AL0432
                    OnProcessInputFreeTakeOnAfterProcScanSt2(TempBETFNMDEProcess, BETFNMDEScannedValue, HasError, IsHandled);

                    if IsHandled then
                        exit(not HasError);
                end;
        end;

        if TempBETFNMDEProcess."Ready to Post" then begin
            if TempBETFNMDEProcess."Is Cancel" then
                BETFNMDEGeneralMgt.CheckMDEProcessForCancel(TempBETFNMDEProcess);
            RegisterBinMovement(TempBETFNMDEProcess);
            TempBETFNMDEProcess."Is Cancel" := false;
            TempBETFNMDEProcess.Barcode := '';
            //nach Buchung sollen Stellplätze stehen bleiben!
            //  BETFNMDEProcess."Bin Code" := '';
            //  BETFNMDEProcess."Bin Scanned Descr." := '';
            //  BETFNMDEProcess."Transfer Bin Code" := ;
            //  BETFNMDEProcess."Transfer Bin Scanned Descr." := '';
            TempBETFNMDEProcess.Quantity := GetInitQuantity();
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
    local procedure ProcessEANScanFreeTake(var TempBETFNMDEProcess: Record "BET FN MDE Process" temporary; BETFNMDEScannedValue: Enum "BET FN MDE Scanned Value"; var ItemVariant: Record "Item Variant")
    var
        BETFNMDEGeneralMgt: Codeunit "BET FN MDE General Mgt";
        IsHandled: Boolean;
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
        if TempBETFNMDEProcess.Quantity = 0 then
            RaiseTextError(BETFNMDEGeneralMgt.GetMissingQuantityErr());

        if BETFNMDEGeneralMgt.GetItemVariantFromItemReferenceBarcode(TempBETFNMDEProcess."Scan Input", ItemVariant) then begin

            TempBETFNMDEProcess.Barcode := TempBETFNMDEProcess."Scan Input";
            TempBETFNMDEProcess."Item No." := ItemVariant."Item No.";
            TempBETFNMDEProcess."Variant Code" := ItemVariant.Code;
            FillFieldsFromItemVariant(TempBETFNMDEProcess, ItemVariant);
            TempBETFNMDEProcess."Ready to Post" := true;
            TempBETFNMDEProcess."Scan State" := 1;
        end else
            RaiseTextError(BETFNMDEGeneralMgt.GetNoVariantForEANError(TempBETFNMDEProcess."Scan Input"));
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
        OnAfterClearMDEProcessFieldsAfterBinScan(TempBETFNMDEProcess);
    end;

    /// <summary>
    /// Process scan input MDE FreePutAway.
    /// </summary>
    /// <param name="TempBETFNMDEProcess">MDE Buffer Table</param>
    /// <returns>true, if scan input could be processed, otherwise false.</returns>
    procedure ProcessInputFreePutAway(var TempBETFNMDEProcess: Record "BET FN MDE Process" temporary): Boolean
    var
        BETFNMDEGeneralMgt: Codeunit "BET FN MDE General Mgt";
        HasError: Boolean;
        IsHandled: Boolean;
        BETFNMDEScannedValue: Enum "BET FN MDE Scanned Value";
        ErrorText: Text;
    begin
        // Reihenfolge freie Einlagerung
        // 1. Quellstellplatz (Transport)
        // 2. EAN
        // 3. Zielstellplatz
        OnBeforeProcessInputFreePutAway(TempBETFNMDEProcess, HasError, IsHandled);
        if IsHandled then
            exit(not HasError);

        BETFNMDEScannedValue := BETFNMDEGeneralMgt.WhatIsScanned(TempBETFNMDEProcess."Scan Input");
        if not BETFNMDEGeneralMgt.CheckLocationMDEBuffer(TempBETFNMDEProcess, ErrorText) then
            RaiseTextError(ErrorText);

        case TempBETFNMDEProcess."Scan State" of
            //Quellstellplatz
            0:
                begin
#pragma warning disable AL0432
                    OnProcessInputFreePutAwayOnBeforeProcessScanState0(TempBETFNMDEProcess, BETFNMDEScannedValue, HasError, IsHandled);
                    OnProcessInputFreePutAwayOnBeforeProcScanState0(TempBETFNMDEProcess, BETFNMDEScannedValue, HasError, IsHandled);
#pragma warning restore AL0432
                    OnProcessInputFreePutAwayOnBeforeProcScanSt0(TempBETFNMDEProcess, BETFNMDEScannedValue, HasError, IsHandled);

                    if IsHandled then
                        exit(not HasError);

                    ProcessSourceBinScanFreePutAway(TempBETFNMDEProcess, BETFNMDEScannedValue);
                    TempBETFNMDEProcess."Scan State" := 1;

#pragma warning disable AL0432
                    OnProcessInputFreePutAwayOnAfterProcessScanState0(TempBETFNMDEProcess, BETFNMDEScannedValue, HasError, IsHandled);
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
                    OnProcessInputFreePutAwayOnBeforeProcessScanState1(TempBETFNMDEProcess, BETFNMDEScannedValue, HasError, IsHandled);
                    OnProcessInputFreePutAwayOnBeforeProcScanState1(TempBETFNMDEProcess, BETFNMDEScannedValue, HasError, IsHandled);
#pragma warning restore AL0432
                    OnProcessInputFreePutAwayOnBeforeProcScanSt1(TempBETFNMDEProcess, BETFNMDEScannedValue, HasError, IsHandled);

                    if IsHandled then
                        exit(not HasError);

                    ProcessEANScanFreePutAway(TempBETFNMDEProcess, BETFNMDEScannedValue);
                    TempBETFNMDEProcess."Scan State" := 2;

#pragma warning disable AL0432
                    OnProcessInputFreePutAwayOnAfterProcessScanState1(TempBETFNMDEProcess, BETFNMDEScannedValue, HasError, IsHandled);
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
                    OnProcessInputFreePutAwayOnBeforeProcessScanState2(TempBETFNMDEProcess, BETFNMDEScannedValue, HasError, IsHandled);
                    OnProcessInputFreePutAwayOnBeforeProcScanState2(TempBETFNMDEProcess, BETFNMDEScannedValue, HasError, IsHandled);
#pragma warning restore AL0432
                    OnProcessInputFreePutAwayOnBeforeProcessScanSt2(TempBETFNMDEProcess, BETFNMDEScannedValue, HasError, IsHandled);
                    if IsHandled then
                        exit(not HasError);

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
                    OnProcessInputFreePutAwayOnAfterProcessScanState2(TempBETFNMDEProcess, BETFNMDEScannedValue, HasError, IsHandled);
                    OnProcessInputFreePutAwayOnAfterProcScanState2(TempBETFNMDEProcess, BETFNMDEScannedValue, HasError, IsHandled);
#pragma warning restore AL0432
                    OnProcessInputFreePutAwayOnAfterProcScanSt2(TempBETFNMDEProcess, BETFNMDEScannedValue, HasError, IsHandled);

                    if IsHandled then
                        exit(not HasError);
                end;
        end;

        if TempBETFNMDEProcess."Ready to Post" then begin
            if TempBETFNMDEProcess."Is Cancel" then
                BETFNMDEGeneralMgt.CheckMDEProcessForCancel(TempBETFNMDEProcess);

            RegisterBinMovement(TempBETFNMDEProcess);
            TempBETFNMDEProcess."Is Cancel" := false;
            TempBETFNMDEProcess.Barcode := '';
            //nach Buchung soll nur die Quelle stehen bleiben!
            TempBETFNMDEProcess."Bin Code" := '';
            TempBETFNMDEProcess."Bin Scanned Descr." := '';
            TempBETFNMDEProcess."Scan Input" := '';
            TempBETFNMDEProcess.Quantity := GetInitQuantity();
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
        BETFNMDEGeneralMgt: Codeunit "BET FN MDE General Mgt";
        IsHandled: Boolean;
    begin
        OnBeforeProcessEANScanFreePutAway(TempBETFNMDEProcess, BETFNMDEScannedValue, IsHandled);
        if IsHandled then
            exit;
        if BETFNMDEScannedValue <> BETFNMDEScannedValue::EAN then
            RaiseTextError(BETFNMDEGeneralMgt.GetScanEANFirstError());

        if TempBETFNMDEProcess."Transfer Bin Code" = '' then
            RaiseTextError(BETFNMDEGeneralMgt.GetMissingSourceBinErr());

        if TempBETFNMDEProcess.Quantity = 0 then
            RaiseTextError(BETFNMDEGeneralMgt.GetMissingQuantityErr());

        if BETFNMDEGeneralMgt.GetItemVariantFromItemReferenceBarcode(TempBETFNMDEProcess."Scan Input", ItemVariant) then begin
            TempBETFNMDEProcess.Barcode := TempBETFNMDEProcess."Scan Input";
            TempBETFNMDEProcess."Item No." := ItemVariant."Item No.";
            TempBETFNMDEProcess."Variant Code" := ItemVariant.Code;
            FillFieldsFromItemVariant(TempBETFNMDEProcess, ItemVariant);
            SetFirstCurrentBin(TempBETFNMDEProcess);
            TempBETFNMDEProcess."Ready to Post" := false;
        end else
            RaiseTextError(BETFNMDEGeneralMgt.GetNoVariantForEANError(TempBETFNMDEProcess."Scan Input"));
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
        if TempBETFNMDEProcess.Barcode = '' then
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
        BETFNMDEGeneralMgt: Codeunit "BET FN MDE General Mgt";
        BETFNMDEPickWhseMgt: Codeunit "BET FN MDE Pick Whse Mgt";
        IsHandled: Boolean;
        BETFNMDEScannedValue: Enum "BET FN MDE Scanned Value";
        WrongBinErr: Label 'Scanned bin %1 is not the expected bin for picking. Please scan the correct bin %2.', Comment = '%1: Scanned bin (Input), %2: Expected bin (Field ''Next Bin Code For Pick'')';
        ErrorText: Text;
    begin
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

        BETFNMDEScannedValue := BETFNMDEGeneralMgt.WhatIsScanned(BETFNMDEProcess."Scan Input");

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
                if BETFNMDEGeneralMgt.GetItemVariantFromItemReferenceBarcode(BETFNMDEProcess."Scan Input", ItemVariant) then begin
                    if BETFNMDEProcess."Bin Code" = '' then
                        RaiseTextError(BETFNMDEGeneralMgt.GetMissingSourceBinErr());
                    if BETFNMDEProcess.Quantity = 0 then
                        RaiseTextError(BETFNMDEGeneralMgt.GetMissingQuantityErr());
                    BETFNMDEProcess.Barcode := BETFNMDEProcess."Scan Input";
                    BETFNMDEProcess."Item No." := ItemVariant."Item No.";
                    BETFNMDEProcess."Variant Code" := ItemVariant.Code;
                    FillFieldsFromItemVariant(BETFNMDEProcess, ItemVariant);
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
        Item: Record Item;
        ItemVariant: Record "Item Variant";
        CurrentWarehouseActivityLine: Record "Warehouse Activity Line";
        BETFNMDEGeneralMgt: Codeunit "BET FN MDE General Mgt";
        BETFNMDEMultiPickWhseMgt: Codeunit "BET FN MDE Multi Pick Whse Mgt";
        BETFNMDEPickWhseMgt: Codeunit "BET FN MDE Pick Whse Mgt";
        IsHandled, ExitValue : Boolean;
        MissingBinErr: Label 'Please scan bin first.';
        MissingGTINErr: Label 'Please scan GTIN first.';
        MissingQtyErr: Label 'Please insert Quantity.';
        SystemErr: Label 'System error';
        WrongBarcodeErr: Label 'Wrong barcode.';
        WrongContErr: Label 'Wrong container no. scanned.';
        WrongBinErr: Label 'Scanned bin %1 is not the expected bin for picking. Please scan the correct bin %2.', Comment = '%1: Scanned bin (Input), %2: Expected bin (Field ''Next Bin Code For Pick'')';
    begin
        IsHandled := false;
        OnBeforeProcessInputMultiPicking(BETFNMDEProcess, IsHandled, ExitValue);
        if IsHandled then
            exit(ExitValue);

        // Reihenfolge immer
        // 1. Stellplatz
        // 2. EAN
        // 2. Container / Behälter

        if BETFNMDEProcess."Is Stock Out" then begin
            BETFNMDEPickWhseMgt.HandleStockOut(BETFNMDEProcess);
            exit(true);
        end;

        //1. BIn
        if Bin.Get(CopyStr(BETFNMDEProcess."Location Code", 1, MaxStrLen(Bin."Location Code")), BETFNMDEProcess."Scan Input") then begin
            if (BETFNMDEProcess."Scan Input" <> BETFNMDEProcess."Next Bin Code For Pick") then
                Error(WrongBinErr, BETFNMDEProcess."Scan Input", BETFNMDEProcess."Next Bin Code For Pick");
            BETFNMDEProcess."Bin Code" := Bin.Code;
            BETFNMDEProcess."Container No." := '';
            BETFNMDEProcess.Barcode := '';
            if BETFNMDEProcess.Quantity = 0 then
                BETFNMDEProcess.Quantity := GetInitQuantity();
            BETFNMDEProcess."Ready to Post" := false;
            if not BETFNMDEProcess.IsTemporary() then
                BETFNMDEProcess.Modify();
            exit(true);
        end;

        //2. EAN
        if BETFNMDEGeneralMgt.GetItemVariantFromItemReferenceBarcode(BETFNMDEProcess."Scan Input", ItemVariant) then begin
            if BETFNMDEProcess."Bin Code" = '' then
                Error(MissingBinErr);
            if BETFNMDEProcess.Quantity = 0 then
                Error(MissingQtyErr);
            if not BETFNMDEMultiPickWhseMgt.FindCurrentActivityLine(BETFNMDEProcess, CurrentWarehouseActivityLine) then
                Error(SystemErr);
            if CurrentWarehouseActivityLine."Item No." <> ItemVariant."Item No." then
                Error(WrongBarcodeErr);
            if CurrentWarehouseActivityLine."Variant Code" <> ItemVariant.Code then
                Error(WrongBarcodeErr);

            BETFNMDEProcess.Barcode := BETFNMDEProcess."Scan Input";
            BETFNMDEProcess."Item No." := ItemVariant."Item No.";
            Item.Get(ItemVariant."Item No.");
            BETFNMDEProcess."Variant Code" := ItemVariant.Code;
            FillFieldsFromItemVariant(BETFNMDEProcess, ItemVariant);
            BETFNMDEProcess."Container No." := '';
            BETFNMDEProcess."Ready to Post" := false;
            if not BETFNMDEProcess.IsTemporary() then
                BETFNMDEProcess.Modify();
            exit(true);
        end;


        if BETFNMDEProcess."Bin Code" = '' then
            Error(MissingBinErr);
        if BETFNMDEProcess.Barcode = '' then
            Error(MissingGTINErr);

        //3.Container
        if BETFNMDEMultiPickWhseMgt.FindContainerNoFromBarCode(BETFNPickingCarriageLine, BETFNMDEProcess."Scan Input") then begin
            if BETFNMDEProcess.Barcode = '' then
                Error(MissingGTINErr);
            // Prüfung OB KLT zur aktuelle Warehouse Activity Line gehört
            if not BETFNMDEMultiPickWhseMgt.FindCurrentActivityLine(BETFNMDEProcess, CurrentWarehouseActivityLine) then
                Error(SystemErr);
            if CurrentWarehouseActivityLine."BET FN Picking Container No" <> BETFNPickingCarriageLine.Barcode then
                Error(WrongContErr);

            BETFNMDEProcess."Container No." := CopyStr(BETFNPickingCarriageLine.Barcode, 1, MaxStrLen(BETFNMDEProcess."Container No."));
            BETFNMDEProcess."Ready to Post" := true;
            if not BETFNMDEProcess.IsTemporary() then
                BETFNMDEProcess.Modify();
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
            BETFNMDEProcess."Container No." := '';
            if BETFNMDEProcess."Picking Complete" then begin
                BETFNMDEProcess."Source Document No." := '';
                BETFNMDEProcess."Source Document Type" := Enum::"Warehouse Activity Type"::" ";
                BETFNMDEProcess."Source Table" := 0;
                BETFNMDEProcess."Location Code" := '';
                BETFNMDEProcess."Whse. Shipment No." := '';
            end;
            ClearItemFields(BETFNMDEProcess);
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
        Item: Record Item;
        ItemVariant: Record "Item Variant";
        BETFNMDEGeneralMgt: Codeunit "BET FN MDE General Mgt";
        BETFNMDEMultiPickWhseMgt: Codeunit "BET FN MDE Multi Pick Whse Mgt";
        BETFNMDEPickWhseMgt: Codeunit "BET FN MDE Pick Whse Mgt";
        IsHandled, ExitValue : Boolean;
        ContNotExistingErr: Label 'Container does not exist for current picking document.';
        MissingBinErr: Label 'Please scan bin first.';
        MissingContNoErr: Label 'Please scan container no.';
        MissingGTINErr: Label 'Please scan GTIN first.';
        MissingQtyErr: Label 'Please insert quantity.';
        WrongBinErr: Label 'Scanned bin %1 is not the expected bin for picking. Please scan the correct bin %2.', Comment = '%1: Scanned bin (Input), %2: Expected bin (Field ''Next Bin Code For Pick'')';
        ErrorText: Text;
    begin
        //Behälter könnte entfallen, da es für solche Wagen nur ein Behälter existiert
        //copy from ProcessInputMultiPicking
        // Reihenfolge immer
        // 1. Container / Behälter (Am Anfang, zur Kontrolle, es existiert nur ein Behälter)
        // 2. Stellplatz
        // 3. EAN
        IsHandled := false;
        OnBeforeProcessInputOneItemPicking(BETFNMDEProcess, IsHandled, ExitValue);
        if IsHandled then
            exit(ExitValue);

        //Behälter könnte entfallen, da es für solche Wagen nur ein Behälter existiert

        if BETFNMDEProcess."Is Stock Out" then begin
            BETFNMDEPickWhseMgt.HandleStockOut(BETFNMDEProcess);
            exit(true);
        end;

        //1.Container
        if BETFNMDEProcess."Container No." = '' then
            if BETFNMDEMultiPickWhseMgt.FindContainerNoFromBarCode(BETFNPickingCarriageLine, BETFNMDEProcess."Scan Input") then begin
                if BETFNMDEProcess.Quantity = 0 then
                    BETFNMDEProcess.Quantity := GetInitQuantity();
                BETFNMDEProcess."Container No." := CopyStr(BETFNPickingCarriageLine.Barcode, 1, MaxStrLen(BETFNMDEProcess."Container No."));
                //Es gibt in diesem Prozess nur einen Barcode, und der muss am Anfang einmal gescannt werden
                if BETFNMDEProcess."Next Container No. For Pick" <> BETFNMDEProcess."Container No." then
                    Error(ContNotExistingErr);

                BETFNMDEProcess."Ready to Post" := false;
                if not BETFNMDEProcess.IsTemporary() then
                    BETFNMDEProcess.Modify();
                exit(true);
            end;

        //2. BIn
        if Bin.Get(CopyStr(BETFNMDEProcess."Location Code", 1, MaxStrLen(Bin."Location Code")), BETFNMDEProcess."Scan Input") then begin
            if (BETFNMDEProcess."Scan Input" <> BETFNMDEProcess."Next Bin Code For Pick") then
                Error(WrongBinErr, BETFNMDEProcess."Scan Input", BETFNMDEProcess."Next Bin Code For Pick");
            if BETFNMDEProcess."Container No." = '' then
                Error(MissingContNoErr);
            BETFNMDEProcess."Bin Code" := Bin.Code;
            BETFNMDEProcess.Barcode := '';
            if BETFNMDEProcess.Quantity = 0 then
                BETFNMDEProcess.Quantity := GetInitQuantity();
            BETFNMDEProcess."Ready to Post" := false;
            if not BETFNMDEProcess.IsTemporary() then
                BETFNMDEProcess.Modify();
            exit(true);
        end;

        //3. EAN
        if BETFNMDEGeneralMgt.GetItemVariantFromItemReferenceBarcode(BETFNMDEProcess."Scan Input", ItemVariant) then begin
            if BETFNMDEProcess."Container No." = '' then
                Error(MissingContNoErr);
            if BETFNMDEProcess."Bin Code" = '' then
                Error(MissingBinErr);
            if BETFNMDEProcess.Quantity = 0 then
                Error(MissingQtyErr);

            BETFNMDEProcess.Barcode := BETFNMDEProcess."Scan Input";
            BETFNMDEProcess."Item No." := ItemVariant."Item No.";
            Item.Get(ItemVariant."Item No.");
            BETFNMDEProcess."Variant Code" := ItemVariant.Code;
            FillFieldsFromItemVariant(BETFNMDEProcess, ItemVariant);
            //COntainer Nummer stehen lassen MDEProcess_PT."Container No." := '';
            BETFNMDEProcess."Ready to Post" := true;
            if not BETFNMDEPickWhseMgt.CheckBarcodeInWhsActLine(BETFNMDEProcess, true, ErrorText) then
                RaiseTextError(ErrorText);

            if not BETFNMDEProcess.IsTemporary() then
                BETFNMDEProcess.Modify();
        end;

        OnBeforeErrorsComes(BETFNMDEProcess);

        if BETFNMDEProcess."Container No." = '' then
            Error(MissingContNoErr);
        if BETFNMDEProcess."Bin Code" = '' then
            Error(MissingBinErr);
        if BETFNMDEProcess.Barcode = '' then
            Error(MissingGTINErr);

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
            //Behälter stehen lassen, da nur einer existiert MDEProcess_PT."Container No." := '';
            if BETFNMDEProcess."Picking Complete" then begin
                BETFNMDEProcess."Source Document No." := '';
                BETFNMDEProcess."Source Document Type" := Enum::"Warehouse Activity Type"::" ";
                BETFNMDEProcess."Source Table" := 0;
                BETFNMDEProcess."Location Code" := '';
                BETFNMDEProcess."Whse. Shipment No." := '';
            end;
            ClearItemFields(BETFNMDEProcess);
            exit(true);
        end;

        exit(false);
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
        BETFNMDEPickWhseMgt: Codeunit "BET FN MDE Pick Whse Mgt";
        PutAwayFinishedMsg: Label 'Put-away finished.';
        NoPutAwayLinesErr: Label 'No put-away lines found in document "%1" for Item No. "%2", Variant Code "%3".', Comment = '%1 = document no., %2 = item no., %3 = variant code';
    begin
        WarehouseActivityHeader.Get(WarehouseActivityHeader.Type::"Put-away", BETFNMDEProcess."Source Document No.");
        BETFNMDEPickWhseMgt.FillPutAwayQtyToHandleForDocumentLine(WarehouseActivityHeader, BETFNMDEProcess);

        WarehouseActivityLine.SetRange("Activity Type", WarehouseActivityHeader.Type);
        WarehouseActivityLine.SetRange("No.", WarehouseActivityHeader."No.");
        WarehouseActivityLine.SetRange("Item No.", BETFNMDEProcess."Item No.");
        WarehouseActivityLine.SetRange("Variant Code", BETFNMDEProcess."Variant Code");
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

        ItemVariant.SetLoadFields("BET FN Colour", "BET FN Size Run", "BET FN Size");
        if ItemVariant.Get(WarehouseActivityLine."Item No.", WarehouseActivityLine."Variant Code") then begin
            ItemVariant.CalcFields("BET FN Colour Description");
            Item.SetLoadFields(Description);
            if Item.Get(ItemVariant."Item No.") then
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
    begin
        BETFNMDEGeneralMgt.CheckMDEProcessContainer(BETFNMDEProcess);

        WarehouseActivityHeader.Get(BETFNMDEProcess."Source Document Type", BETFNMDEProcess."Source Document No.");
        if WarehouseActivityHeader."Location Code" <> BETFNMDEProcess."Location Code" then
            Error(WrongLocCodeErr, WarehouseActivityHeader."No.", WarehouseActivityHeader."Location Code");

        //Bewegungsmengen setzen
        BETFNMDEPickWhseMgt.FillQuantityToHandleOnWhseActivityDoc(WarehouseActivityHeader, BETFNMDEProcess, false);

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
        WarehouseJnlLnFuncs.FillVariantFieldsOnWhseJnlLine(WarehouseJournalLine, ItemVariant);

        if FromBin.Code <> '' then begin
            WarehouseJournalLine.Validate("From Zone Code", FromBin."Zone Code");
            WarehouseJournalLine.Validate("From Bin Code", FromBin.Code);
        end;

        if ToBin.Code <> '' then begin
            WarehouseJournalLine.Validate("To Zone Code", ToBin."Zone Code");
            WarehouseJournalLine.Validate("To Bin Code", ToBin.Code);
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
        ItemVariant.Get(TempBETFNMDEProcess."Item No.", TempBETFNMDEProcess."Variant Code");
        ItemVariant.CalcFields("BET FN Colour Description");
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
                end;
            TempBETFNMDEProcess."Process Type"::"One Item Picking":
                begin
                    LastText := OneItemLastTextLbl;
                    FillLastTextArray[1] := TempBETFNMDEProcess."Las Container No. For Pick";
                    FillLastTextArray[2] := TempBETFNMDEProcess."Last Bin Scanned Descr.";
                    FillLastTextArray[3] := TempBETFNMDEProcess."Last Barcode Scanned";
                    ;
                    FillLastTextArray[4] := Format(TempBETFNMDEProcess."Last Quantity Scanned");
                end;
            TempBETFNMDEProcess."Process Type"::"Multi Picking":
                begin
                    LastText := MultiLastTextLbl;
                    FillLastTextArray[1] := TempBETFNMDEProcess."Last Bin Scanned Descr.";
                    FillLastTextArray[2] := TempBETFNMDEProcess."Last Barcode Scanned";
                    FillLastTextArray[3] := TempBETFNMDEProcess."Las Container No. For Pick";
                    FillLastTextArray[4] := Format(TempBETFNMDEProcess."Last Quantity Scanned");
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
        if (BETFNMDEProcess."Item No." = '') or (BETFNMDEProcess."Variant Code" = '') then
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

    [Obsolete('35713 - Replaced by OnProcessInputFreeTakeOnBeforeProcScanState0 - Parameter var is missing', '25.2')]
    [IntegrationEvent(false, false)]
    local procedure OnProcessInputFreeTakeOnBeforeProcessScanState0(var TempBETFNMDEProcess: Record "BET FN MDE Process" temporary; BETFNMDEScannedValue: Enum "BET FN MDE Scanned Value"; HasError: Boolean; IsHandled: Boolean)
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

    [Obsolete('35713 - Replaced by OnProcessInputFreeTakeOnAfterProcScanState0 - Parameter var is missing', '25.2')]
    [IntegrationEvent(false, false)]
    local procedure OnProcessInputFreeTakeOnAfterProcessScanState0(var TempBETFNMDEProcess: Record "BET FN MDE Process" temporary; BETFNMDEScannedValue: Enum "BET FN MDE Scanned Value"; HasError: Boolean; IsHandled: Boolean)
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

    [Obsolete('35713 - Replaced by OnProcessInputFreeTakeOnBeforeProcScanState1 - Parameter var is missing', '25.2')]
    [IntegrationEvent(false, false)]
    local procedure OnProcessInputFreeTakeOnBeforeProcessScanState1(var TempBETFNMDEProcess: Record "BET FN MDE Process" temporary; BETFNMDEScannedValue: Enum "BET FN MDE Scanned Value"; HasError: Boolean; IsHandled: Boolean)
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

    [Obsolete('35713 - Replaced by OnProcessInputFreeTakeOnAfterProcScanState1 - Parameter var is missing', '25.2')]
    [IntegrationEvent(false, false)]
    local procedure OnProcessInputFreeTakeOnAfterProcessScanState1(var TempBETFNMDEProcess: Record "BET FN MDE Process" temporary; BETFNMDEScannedValue: Enum "BET FN MDE Scanned Value"; HasError: Boolean; IsHandled: Boolean)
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

    [Obsolete('35713 - Replaced by OnProcessInputFreeTakeOnBeforeProcScanState2 - Parameter var is missing', '25.2')]
    [IntegrationEvent(false, false)]
    local procedure OnProcessInputFreeTakeOnBeforeProcessScanState2(var TempBETFNMDEProcess: Record "BET FN MDE Process" temporary; BETFNMDEScannedValue: Enum "BET FN MDE Scanned Value"; HasError: Boolean; IsHandled: Boolean)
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

    [Obsolete('35713 - Replaced by OnProcessInputFreeTakeOnAfterProcScanState2 - Parameter var is missing', '25.2')]
    [IntegrationEvent(false, false)]
    local procedure OnProcessInputFreeTakeOnAfterProcessScanState2(var TempBETFNMDEProcess: Record "BET FN MDE Process" temporary; BETFNMDEScannedValue: Enum "BET FN MDE Scanned Value"; HasError: Boolean; IsHandled: Boolean)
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

    [Obsolete('35713 - Replaced by OnProcessInputFreePutAwayOnBeforeProcScanState0 - Parameter var is missing', '25.2')]
    [IntegrationEvent(false, false)]
    local procedure OnProcessInputFreePutAwayOnBeforeProcessScanState0(var TempBETFNMDEProcess: Record "BET FN MDE Process" temporary; BETFNMDEScannedValue: Enum "BET FN MDE Scanned Value"; HasError: Boolean; IsHandled: Boolean)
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

    [Obsolete('35713 - Replaced by OnProcessInputFreePutAwayOnAfterProcScanState0 - Parameter var is missing', '25.2')]
    [IntegrationEvent(false, false)]
    local procedure OnProcessInputFreePutAwayOnAfterProcessScanState0(var TempBETFNMDEProcess: Record "BET FN MDE Process" temporary; BETFNMDEScannedValue: Enum "BET FN MDE Scanned Value"; HasError: Boolean; IsHandled: Boolean)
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

    [Obsolete('35713 - Replaced by OnProcessInputFreePutAwayOnBeforeProcScanState1 - Parameter var is missing', '25.2')]
    [IntegrationEvent(false, false)]
    local procedure OnProcessInputFreePutAwayOnBeforeProcessScanState1(var TempBETFNMDEProcess: Record "BET FN MDE Process" temporary; BETFNMDEScannedValue: Enum "BET FN MDE Scanned Value"; HasError: Boolean; IsHandled: Boolean)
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

    [Obsolete('35713 - Replaced by OnProcessInputFreePutAwayOnAfterProcScanState1 - Parameter var is missing', '25.2')]
    [IntegrationEvent(false, false)]
    local procedure OnProcessInputFreePutAwayOnAfterProcessScanState1(var TempBETFNMDEProcess: Record "BET FN MDE Process" temporary; BETFNMDEScannedValue: Enum "BET FN MDE Scanned Value"; HasError: Boolean; IsHandled: Boolean)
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

    [Obsolete('35713 - Replaced by OnProcessInputFreePutAwayOnBeforeProcScanState2 - Parameter var is missing', '25.2')]
    [IntegrationEvent(false, false)]
    local procedure OnProcessInputFreePutAwayOnBeforeProcessScanState2(var TempBETFNMDEProcess: Record "BET FN MDE Process" temporary; BETFNMDEScannedValue: Enum "BET FN MDE Scanned Value"; HasError: Boolean; IsHandled: Boolean)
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


    [Obsolete('35713 - Replaced by OnProcessInputFreePutAwayOnAfterProcScanState2 - Parameter var is missing', '25.2')]
    [IntegrationEvent(false, false)]
    local procedure OnProcessInputFreePutAwayOnAfterProcessScanState2(var TempBETFNMDEProcess: Record "BET FN MDE Process" temporary; BETFNMDEScannedValue: Enum "BET FN MDE Scanned Value"; HasError: Boolean; IsHandled: Boolean)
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