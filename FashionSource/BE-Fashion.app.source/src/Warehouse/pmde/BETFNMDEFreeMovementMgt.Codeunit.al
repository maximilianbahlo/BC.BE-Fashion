/// <summary>
/// Provides functionality for MDE Free Movement.
/// 
/// Modules: [pmde]
/// </summary>
codeunit 5407669 "BET FN MDE Free Movement Mgt"
{
    Access = Public;

    var
        TempLastFreePutAwayScanResult: Record "BET FN MDE Process" temporary;
        TempLastFreeTakeScanResult: Record "BET FN MDE Process" temporary;
        TempPendingFreePutAwayScanResult: Record "BET FN MDE Process" temporary;
        BETFNMDEGeneralMgt: Codeunit "BET FN MDE General Mgt";
        LastFreePutAwayScanValue: Code[50];
        LastFreeTakeScanValue: Code[50];
        PendingFreePutAwayScanValue: Code[50];
        ChooseLocationLbl: Label 'Choose Location';

    /// <summary>
    /// Initialize MDE Buffer Table for Free Putaway.
    /// </summary>
    /// <param name="BETFNMDEProcess">MDE Buffer Table</param>
    procedure InitMDEProcessForFreePutAway(var BETFNMDEProcess: Record "BET FN MDE Process")
    begin
        ClearFreePutAwayPendingScan(BETFNMDEProcess);
        Clear(TempLastFreePutAwayScanResult);
        LastFreePutAwayScanValue := '';
        BETFNMDEProcess."Scan State" := 0;
        BETFNMDEProcess."Is Cancel" := false;
        BETFNMDEProcess."Transfer Bin Code" := '';
        BETFNMDEProcess."Transfer Bin Scanned Descr." := '';
        BETFNMDEProcess."Last Item No. Scanned" := '';
        BETFNMDEProcess."Last Item Variant Scanned" := '';
        BETFNMDEProcess."Last Item Description Scanned" := '';
        BETFNMDEProcess."Last Barcode Scanned" := '';
        BETFNMDEProcess."Last Bin Scanned" := '';
        BETFNMDEProcess."Last Bin Scanned Descr." := '';
        BETFNMDEProcess."Last Quantity Scanned" := 0;
        BETFNMDEProcess."Last Scan Text" := '';
        BETFNMDEProcess."Process Type" := BETFNMDEProcess."Process Type"::"Free Put-away";
    end;

    /// <summary>
    /// Initialize MDE Buffer Table for Free Take.
    /// </summary>
    /// <param name="BETFNMDEProcess">MDE Buffer Table</param>
    procedure InitMDEProcessForFreeTake(var BETFNMDEProcess: Record "BET FN MDE Process")
    begin
        ClearFreeMovementItemState(BETFNMDEProcess);
        Clear(TempLastFreeTakeScanResult);
        LastFreeTakeScanValue := '';
        BETFNMDEProcess."Scan State" := 0;
        BETFNMDEProcess."Is Cancel" := false;
        BETFNMDEProcess."Bin Code" := '';
        BETFNMDEProcess."Bin Scanned Descr." := '';
        BETFNMDEProcess."Transfer Bin Code" := '';
        BETFNMDEProcess."Transfer Bin Scanned Descr." := '';
        BETFNMDEProcess."Last Item No. Scanned" := '';
        BETFNMDEProcess."Last Item Variant Scanned" := '';
        BETFNMDEProcess."Last Item Description Scanned" := '';
        BETFNMDEProcess."Last Barcode Scanned" := '';
        BETFNMDEProcess."Last Bin Scanned" := '';
        BETFNMDEProcess."Last Bin Scanned Descr." := '';
        BETFNMDEProcess."Last Quantity Scanned" := 0;
        BETFNMDEProcess."Last Scan Text" := '';
        BETFNMDEProcess."Process Type" := BETFNMDEProcess."Process Type"::"Free Take";
    end;

    #region FreeTake

    /// <summary>
    /// Handle Scan Input MDE Scan Page Free Take.
    /// </summary>
    /// <param name="TempBETFNMDEProcess">MDE Buffer Table</param>
    /// <param name="Value">Scanned Value</param>
    /// <param name="ErrorText">Error Text</param>
    /// <returns>true if scan sucessful processed, false if scan not successful processed.</returns>
    procedure HandleScanFieldValidateFreeTake(var TempBETFNMDEProcess: Record "BET FN MDE Process" temporary; Value: Text; var ErrorText: Text): Boolean
    var
        Location: Record Location;
        LengthErr: Label 'Free take in location %1 from bin %2 to bin %3 requires a scan of 1 to 50 characters. Scan the complete location, bin or item identity.', Comment = '%1 = location, %2 = source bin, %3 = target bin';
    begin
        Clear(ErrorText);
        if (Value = '') or (StrLen(Value) > MaxStrLen(LastFreeTakeScanValue)) then begin
            ErrorText := StrSubstNo(LengthErr, TempBETFNMDEProcess."Location Code", TempBETFNMDEProcess."Bin Code", TempBETFNMDEProcess."Transfer Bin Code");
            ClearFreeMovementItemState(TempBETFNMDEProcess);
            exit(false);
        end;

        if TempBETFNMDEProcess."Location Code" = '' then begin
            if StrLen(Value) <= MaxStrLen(Location.Code) then
                if Location.Get(CopyStr(Value, 1, MaxStrLen(Location.Code))) then begin
                    InitMDEProcessForFreeTake(TempBETFNMDEProcess);
                    exit(ScanLocation(TempBETFNMDEProcess, Value, ErrorText));
                end;
            exit(BETFNMDEGeneralMgt.CheckLocationMDEBuffer(TempBETFNMDEProcess, ErrorText));
        end;

        exit(ScanEANOrBin(TempBETFNMDEProcess, Value, ErrorText));
    end;

    #endregion FreeTake

    #region FreePutAway

    /// <summary>
    /// Handle validate of scan field on Free PutAway MDE Page.
    /// </summary>
    /// <param name="TempBETFNMDEProcess">MDE Buffer Table</param>
    /// <param name="Value">Scanned Value</param>
    /// <param name="ErrorText">Error Text</param>
    /// <returns>true, if scanned value was succesfully processed, false if not.</returns>
    procedure HandleScanFieldValidateFreePutAway(var TempBETFNMDEProcess: Record "BET FN MDE Process" temporary; Value: Text; var ErrorText: Text): Boolean
    var
        Location: Record Location;
        LengthErr: Label 'Free put-away in location %1 from bin %2 requires a scan of 1 to 50 characters. Scan the complete location, bin or existing item identity.', Comment = '%1 = location, %2 = source bin';
    begin
        Clear(ErrorText);
        if (Value = '') or (StrLen(Value) > MaxStrLen(PendingFreePutAwayScanValue)) then begin
            ErrorText := StrSubstNo(LengthErr, TempBETFNMDEProcess."Location Code", TempBETFNMDEProcess."Transfer Bin Code");
            ClearFreePutAwayPendingScan(TempBETFNMDEProcess);
            exit(false);
        end;

        if TempBETFNMDEProcess."Location Code" = '' then begin
            if StrLen(Value) <= MaxStrLen(Location.Code) then
                if Location.Get(CopyStr(Value, 1, MaxStrLen(Location.Code))) then begin
                    InitMDEProcessForFreePutAway(TempBETFNMDEProcess);
                    exit(ScanLocation(TempBETFNMDEProcess, Value, ErrorText));
                end;
            exit(BETFNMDEGeneralMgt.CheckLocationMDEBuffer(TempBETFNMDEProcess, ErrorText));
        end;

        exit(ScanEANOrBin(TempBETFNMDEProcess, Value, ErrorText));
    end;

    #endregion

    /// <summary>
    /// Process scan of an EAN or bin.
    /// </summary>
    /// <param name="TempBETFNMDEProcess">MDE Buffer Table</param>
    /// <param name="Value">Scanned Value</param>
    /// <param name="ErrorText">Error Text</param>
    /// <returns>true, if scanned value could be processed, false if not.</returns>
    procedure ScanEANOrBin(var TempBETFNMDEProcess: Record "BET FN MDE Process" temporary; Value: Text; var ErrorText: Text): Boolean
    var
        TempProcessBeforeScan: Record "BET FN MDE Process" temporary;
        TempScanResult: Record "BET FN MDE Process" temporary;
        BETFNMDEPostDocuments: Codeunit "BET FN MDE Post Documents";
        BETFNMDEScannedValue: Enum "BET FN MDE Scanned Value";
        ScanCode: Code[50];
        KnownIdentity: Boolean;
        WasCancel: Boolean;
        ScanErr: Label 'Free take in location %1 from bin %2 to bin %3 cannot process scan %4 in the current step. Scan the requested bin or existing item identity.', Comment = '%1 = location, %2 = source bin, %3 = target bin, %4 = scan';
        CancelErr: Label 'Free take in location %1 from bin %2 to bin %3 can cancel only the last successful complete scan. Scan that identity again or turn off cancellation.', Comment = '%1 = location, %2 = source bin, %3 = target bin';
        FreePutAwayScanErr: Label 'Free put-away in location %1 from bin %2 cannot process scan %3 in the current step. Scan the requested bin or existing item identity.', Comment = '%1 = location, %2 = source bin, %3 = scan';
        FreePutAwayContextErr: Label 'Free put-away in location %1 from bin %2 has no matching prepared identity for item %3. Scan the item identity again before the target bin.', Comment = '%1 = location, %2 = source bin, %3 = item';
        FreePutAwayCancelErr: Label 'Free put-away in location %1 from bin %2 can cancel only the last successful complete scan. Scan that identity and target bin again or turn off cancellation.', Comment = '%1 = location, %2 = source bin';
    begin
        if not BETFNMDEGeneralMgt.CheckLocationMDEBuffer(TempBETFNMDEProcess, ErrorText) then
            exit(false);

        case TempBETFNMDEProcess."Process Type" of
            TempBETFNMDEProcess."Process Type"::"Free Take":
                begin
                    Clear(ErrorText);
                    if (Value = '') or (StrLen(Value) > MaxStrLen(ScanCode)) or
                       not (TempBETFNMDEProcess."Scan State" in [0, 1, 2]) then begin
                        ErrorText := StrSubstNo(ScanErr, TempBETFNMDEProcess."Location Code", TempBETFNMDEProcess."Bin Code", TempBETFNMDEProcess."Transfer Bin Code", Value);
                        ClearFreeMovementItemState(TempBETFNMDEProcess);
                        exit(false);
                    end;
                    ScanCode := CopyStr(Value, 1, MaxStrLen(ScanCode));
                    if StrLen(Value) <= MaxStrLen(TempBETFNMDEProcess."Scan Input") then
                        BETFNMDEScannedValue := BETFNMDEGeneralMgt.WhatIsScanned(ScanCode);
                    if (TempBETFNMDEProcess."Scan State" in [1, 2]) and (TempBETFNMDEProcess."Bin Code" = '') then
                        if not (BETFNMDEScannedValue in [BETFNMDEScannedValue::Bin, BETFNMDEScannedValue::Location]) then begin
                            ErrorText := BETFNMDEGeneralMgt.GetMissingSourceBinErr();
                            ClearFreeMovementItemState(TempBETFNMDEProcess);
                            exit(false);
                        end;
                    if TempBETFNMDEProcess."Scan State" in [1, 2] then
                        if BETFNMDEScannedValue <> BETFNMDEScannedValue::Bin then
                            if not BETFNMDEGeneralMgt.ResolveFreeTakeItemScan(Value, TempBETFNMDEProcess, TempScanResult, KnownIdentity, ErrorText) then
                                if KnownIdentity or (BETFNMDEScannedValue <> BETFNMDEScannedValue::Location) then begin
                                    ClearFreeMovementItemState(TempBETFNMDEProcess);
                                    exit(false);
                                end;
                    if TempScanResult."Item No." = '' then begin
                        if BETFNMDEScannedValue = BETFNMDEScannedValue::Location then begin
                            InitMDEProcessForFreeTake(TempBETFNMDEProcess);
                            exit(ScanLocation(TempBETFNMDEProcess, Value, ErrorText));
                        end;
                        if BETFNMDEScannedValue <> BETFNMDEScannedValue::Bin then
                            if not ((TempBETFNMDEProcess."Scan State" = 0) and (BETFNMDEScannedValue = BETFNMDEScannedValue::EAN)) then begin
                                if StrLen(Value) <= MaxStrLen(TempBETFNMDEProcess."Scan Input") then
                                    ErrorText := BETFNMDEGeneralMgt.GetScanValueNotValid(Value)
                                else
                                    ErrorText := StrSubstNo(ScanErr, TempBETFNMDEProcess."Location Code", TempBETFNMDEProcess."Bin Code", TempBETFNMDEProcess."Transfer Bin Code", Value);
                                ClearFreeMovementItemState(TempBETFNMDEProcess);
                                exit(false);
                            end;
                        TempBETFNMDEProcess."Scan Input" := CopyStr(Value, 1, MaxStrLen(TempBETFNMDEProcess."Scan Input"));
                    end else begin
                        WasCancel := TempBETFNMDEProcess."Is Cancel";
                        if WasCancel then
                            if (LastFreeTakeScanValue <> ScanCode) or (TempLastFreeTakeScanResult."Item No." = '') then begin
                                ErrorText := StrSubstNo(CancelErr, TempBETFNMDEProcess."Location Code", TempBETFNMDEProcess."Bin Code", TempBETFNMDEProcess."Transfer Bin Code");
                                ClearFreeMovementItemState(TempBETFNMDEProcess);
                                exit(false);
                            end;
                        BETFNMDEPostDocuments.SetFreeTakeScanResult(TempScanResult, TempLastFreeTakeScanResult);
                        TempBETFNMDEProcess."Scan Input" := '';
                    end;
                end;
            TempBETFNMDEProcess."Process Type"::"Free Put-away": begin
                Clear(ErrorText);
                if (Value = '') or (StrLen(Value) > MaxStrLen(ScanCode)) or
                   not (TempBETFNMDEProcess."Scan State" in [0, 1, 2]) then begin
                    ErrorText := StrSubstNo(FreePutAwayScanErr, TempBETFNMDEProcess."Location Code", TempBETFNMDEProcess."Transfer Bin Code", Value);
                    ClearFreePutAwayPendingScan(TempBETFNMDEProcess);
                    exit(false);
                end;
                ScanCode := CopyStr(Value, 1, MaxStrLen(ScanCode));
                if StrLen(Value) <= MaxStrLen(TempBETFNMDEProcess."Scan Input") then
                    BETFNMDEScannedValue := BETFNMDEGeneralMgt.WhatIsScanned(ScanCode);
                if TempBETFNMDEProcess."Scan State" in [1, 2] then
                    if BETFNMDEScannedValue <> BETFNMDEScannedValue::Bin then
                        if not BETFNMDEGeneralMgt.ResolveFreePutAwayItemScan(Value, TempBETFNMDEProcess, TempScanResult, KnownIdentity, ErrorText) then
                            if KnownIdentity or (BETFNMDEScannedValue <> BETFNMDEScannedValue::Location) then begin
                                ClearFreePutAwayPendingScan(TempBETFNMDEProcess);
                                exit(false);
                            end;
                if TempScanResult."Item No." = '' then begin
                    if BETFNMDEScannedValue = BETFNMDEScannedValue::Location then begin
                        InitMDEProcessForFreePutAway(TempBETFNMDEProcess);
                        exit(ScanLocation(TempBETFNMDEProcess, Value, ErrorText));
                    end;
                    if not (BETFNMDEScannedValue in [BETFNMDEScannedValue::Bin, BETFNMDEScannedValue::EAN]) then begin
                        if StrLen(Value) <= MaxStrLen(TempBETFNMDEProcess."Scan Input") then
                            ErrorText := BETFNMDEGeneralMgt.GetScanValueNotValid(Value)
                        else
                            ErrorText := StrSubstNo(FreePutAwayScanErr, TempBETFNMDEProcess."Location Code", TempBETFNMDEProcess."Transfer Bin Code", Value);
                        ClearFreePutAwayPendingScan(TempBETFNMDEProcess);
                        exit(false);
                    end;
                    TempBETFNMDEProcess."Scan Input" := CopyStr(Value, 1, MaxStrLen(TempBETFNMDEProcess."Scan Input"));
                    WasCancel := TempBETFNMDEProcess."Is Cancel";
                    if TempBETFNMDEProcess."Scan State" = 2 then begin
                        if (TempPendingFreePutAwayScanResult."Item No." = '') or
                           (TempPendingFreePutAwayScanResult."Item No." <> TempBETFNMDEProcess."Item No.") or
                           (TempPendingFreePutAwayScanResult."Variant Code" <> TempBETFNMDEProcess."Variant Code") or
                           (TempPendingFreePutAwayScanResult."Serial No." <> TempBETFNMDEProcess."Serial No.") or
                           (TempPendingFreePutAwayScanResult."Lot No." <> TempBETFNMDEProcess."Lot No.") or
                           (TempPendingFreePutAwayScanResult."Location Code" <> TempBETFNMDEProcess."Location Code") or
                           (TempPendingFreePutAwayScanResult."Transfer Bin Code" <> TempBETFNMDEProcess."Transfer Bin Code") then begin
                            ErrorText := StrSubstNo(FreePutAwayContextErr, TempBETFNMDEProcess."Location Code", TempBETFNMDEProcess."Transfer Bin Code", TempBETFNMDEProcess."Item No.");
                            ClearFreePutAwayPendingScan(TempBETFNMDEProcess);
                            exit(false);
                        end;
                        if WasCancel then
                            if (PendingFreePutAwayScanValue <> LastFreePutAwayScanValue) or (TempLastFreePutAwayScanResult."Item No." = '') then begin
                                ErrorText := StrSubstNo(FreePutAwayCancelErr, TempBETFNMDEProcess."Location Code", TempBETFNMDEProcess."Transfer Bin Code");
                                ClearFreePutAwayPendingScan(TempBETFNMDEProcess);
                                exit(false);
                            end;
                    end;
                end else
                    TempBETFNMDEProcess."Scan Input" := '';
                BETFNMDEPostDocuments.SetFreePutAwayScanResult(TempScanResult, TempLastFreePutAwayScanResult);
            end;
            else
                TempBETFNMDEProcess."Scan Input" := CopyStr(Value, 1, MaxStrLen(TempBETFNMDEProcess."Scan Input"));
        end;
        if TempBETFNMDEProcess."Process Type" in [TempBETFNMDEProcess."Process Type"::"Free Take", TempBETFNMDEProcess."Process Type"::"Free Put-away"] then
            TempProcessBeforeScan := TempBETFNMDEProcess;
        if not BETFNMDEPostDocuments.Run(TempBETFNMDEProcess) then begin
            ErrorText := GetLastErrorText();
            if TempProcessBeforeScan."Process Type" = TempProcessBeforeScan."Process Type"::"Free Put-away" then begin
                TempBETFNMDEProcess := TempProcessBeforeScan;
                if ErrorText = '' then
                    ErrorText := StrSubstNo(FreePutAwayScanErr, TempBETFNMDEProcess."Location Code", TempBETFNMDEProcess."Transfer Bin Code", Value);
                if (TempProcessBeforeScan."Scan State" = 2) and (BETFNMDEScannedValue = BETFNMDEScannedValue::Bin) then begin
                    TempBETFNMDEProcess."Ready to Post" := false;
                    TempBETFNMDEProcess."Scan Input" := '';
                end else
                    ClearFreePutAwayPendingScan(TempBETFNMDEProcess);
            end;
            if TempProcessBeforeScan."Process Type" = TempProcessBeforeScan."Process Type"::"Free Take" then begin
                TempBETFNMDEProcess := TempProcessBeforeScan;
                if ErrorText = '' then
                    ErrorText := StrSubstNo(ScanErr, TempBETFNMDEProcess."Location Code", TempBETFNMDEProcess."Bin Code", TempBETFNMDEProcess."Transfer Bin Code", Value);
                ClearFreeMovementItemState(TempBETFNMDEProcess);
                if TempBETFNMDEProcess."Transfer Bin Code" = '' then
                    TempBETFNMDEProcess."Scan State" := 0
                else
                    if TempBETFNMDEProcess."Bin Code" = '' then
                        TempBETFNMDEProcess."Scan State" := 1
                    else
                        TempBETFNMDEProcess."Scan State" := 2;
            end;
            exit(false);
        end;

        if TempBETFNMDEProcess."Process Type" = TempBETFNMDEProcess."Process Type"::"Free Put-away" then
            if TempScanResult."Item No." <> '' then begin
                TempPendingFreePutAwayScanResult := TempScanResult;
                PendingFreePutAwayScanValue := ScanCode;
            end else
                if (TempProcessBeforeScan."Scan State" = 2) and (TempBETFNMDEProcess."Scan State" = 1) and
                   (TempBETFNMDEProcess."Item No." = '') and (TempPendingFreePutAwayScanResult."Item No." <> '') then begin
                    if WasCancel then begin
                        TempLastFreePutAwayScanResult.Quantity -= TempBETFNMDEProcess."Last Quantity Scanned";
                        if TempLastFreePutAwayScanResult.Quantity <= 0 then begin
                            Clear(TempLastFreePutAwayScanResult);
                            LastFreePutAwayScanValue := '';
                        end;
                    end else begin
                        TempLastFreePutAwayScanResult := TempPendingFreePutAwayScanResult;
                        TempLastFreePutAwayScanResult."Bin Code" := CopyStr(ScanCode, 1, MaxStrLen(TempLastFreePutAwayScanResult."Bin Code"));
                        TempLastFreePutAwayScanResult.Quantity := TempBETFNMDEProcess."Last Quantity Scanned";
                        LastFreePutAwayScanValue := PendingFreePutAwayScanValue;
                    end;
                    Clear(TempPendingFreePutAwayScanResult);
                    PendingFreePutAwayScanValue := '';
                end;
        if TempBETFNMDEProcess."Process Type" = TempBETFNMDEProcess."Process Type"::"Free Take" then
            if TempScanResult."Item No." <> '' then
                if WasCancel then begin
                    TempLastFreeTakeScanResult.Quantity -= TempBETFNMDEProcess."Last Quantity Scanned";
                    if TempLastFreeTakeScanResult.Quantity <= 0 then begin
                        Clear(TempLastFreeTakeScanResult);
                        LastFreeTakeScanValue := '';
                    end;
                end else begin
                    TempLastFreeTakeScanResult := TempScanResult;
                    TempLastFreeTakeScanResult.Quantity := TempBETFNMDEProcess."Last Quantity Scanned";
                    LastFreeTakeScanValue := ScanCode;
                end;
        exit(true);
    end;

    local procedure ClearFreeMovementItemState(var MDEProcess: Record "BET FN MDE Process")
    begin
        MDEProcess."Ready to Post" := false;
        MDEProcess."Scan Input" := '';
        MDEProcess.Barcode := '';
        MDEProcess."Item No." := '';
        MDEProcess."Variant Code" := '';
        MDEProcess."Item Descr." := '';
        MDEProcess.Colour := '';
        MDEProcess."Colour Description" := '';
        MDEProcess."Size Run" := '';
        MDEProcess.Size := '';
        MDEProcess."Serial No." := '';
        MDEProcess."Lot No." := '';
        MDEProcess.GTIN := '';
    end;

    local procedure ClearFreePutAwayPendingScan(var MDEProcess: Record "BET FN MDE Process")
    begin
        ClearFreeMovementItemState(MDEProcess);
        Clear(TempPendingFreePutAwayScanResult);
        PendingFreePutAwayScanValue := '';
        MDEProcess."Bin Code" := '';
        MDEProcess."Bin Scanned Descr." := '';
        MDEProcess."First Bin Text" := '';
        MDEProcess."First Bin allready ass." := '';
        MDEProcess."First Bin allready ass. Desc." := '';
        MDEProcess."First Bin allready ass. Qty" := 0;
        if MDEProcess."Transfer Bin Code" = '' then
            MDEProcess."Scan State" := 0
        else
            MDEProcess."Scan State" := 1;
    end;

    /// <summary>
    /// Process scan of an location.
    /// </summary>
    /// <param name="TempBETFNMDEProcess">MDE Buffer Table</param>
    /// <param name="Value">Scanned Value</param>
    /// <param name="ErrorText">Error Text</param>
    /// <returns>true, if scanned value could be processed, false if not.</returns>
    procedure ScanLocation(var TempBETFNMDEProcess: Record "BET FN MDE Process" temporary; Value: Text; var ErrorText: Text): Boolean
    var
        WarehouseEmployee: Record "Warehouse Employee";
    begin
        if not BETFNMDEGeneralMgt.LookupWarehouseEmployee(WarehouseEmployee, Value) then begin
            ErrorText := BETFNMDEGeneralMgt.GetNoValidLocationError();
            exit(false);
        end;

        if not TryTestLocationPostingAllowed(WarehouseEmployee."Location Code") then begin
            ErrorText := GetLastErrorText();
            exit(false);
        end;

        if TempBETFNMDEProcess."Process Type" = TempBETFNMDEProcess."Process Type"::"Free Take" then
            if TempBETFNMDEProcess."Location Code" <> WarehouseEmployee."Location Code" then
                InitMDEProcessForFreeTake(TempBETFNMDEProcess);
        if TempBETFNMDEProcess."Process Type" = TempBETFNMDEProcess."Process Type"::"Free Put-away" then
            if TempBETFNMDEProcess."Location Code" <> WarehouseEmployee."Location Code" then
                InitMDEProcessForFreePutAway(TempBETFNMDEProcess);
        TempBETFNMDEProcess."Location Code" := WarehouseEmployee."Location Code";
        if TempBETFNMDEProcess."Process Type" in [TempBETFNMDEProcess."Process Type"::"Free Take", TempBETFNMDEProcess."Process Type"::"Free Put-away"] then
            Clear(ErrorText);
        exit(true);
    end;

    [TryFunction]
    local procedure TryTestLocationPostingAllowed(LocationCode: Code[10])
    begin
        BETFNMDEGeneralMgt.TestLocationPostingAllowed(LocationCode);
    end;

    #region Label&Messages

    /// <summary>
    /// Returns Label Free Take Caption.
    /// </summary>
    /// <returns>Label Free Take Caption</returns>
    procedure GetFreeTakeCaption(): Text
    var
        FreeTakeTxt: Label 'Free Take';
    begin
        exit(FreeTakeTxt);
    end;

    /// <summary>
    /// Returns Label Free Putaway Caption.
    /// </summary>
    /// <returns>Label Free Putaway Caption</returns>
    procedure GetFreePutAwayCaption(): Text
    var
        FreePutAwayTxt: Label 'Free Put Away';
    begin
        exit(FreePutAwayTxt);
    end;

    /// <summary>
    /// Returns the caption for choosing a location.
    /// </summary>
    /// <returns>The caption for choosing a location.</returns>
    internal procedure GetChooseLocationCaption(): Text
    begin
        exit(ChooseLocationLbl);
    end;

    /// <summary>
    /// Returns Put Box Label for Free Take depending on scan state.
    /// </summary>
    /// <param name="TempBETFNMDEProcess">MDE Buffer Table</param>
    /// <returns>Put Box Label</returns>
    procedure GetPutBoxLabelFreeTake(var TempBETFNMDEProcess: Record "BET FN MDE Process" temporary): Text
    var
        ScanBarcodeOrSourceBinLbl: Label 'Scan GTIN or Source Bin';
    begin
        case true of
            TempBETFNMDEProcess."Location Code" = '':
                exit(BETFNMDEGeneralMgt.GetScanLocationLabel());
            TempBETFNMDEProcess."Transfer Bin Code" = '':
                exit(BETFNMDEGeneralMgt.GetScanTargetBinLabel());
            TempBETFNMDEProcess."Bin Code" = '':
                exit(BETFNMDEGeneralMgt.GetScanSourceBinLabel());
            else
                exit(ScanBarcodeOrSourceBinLbl);
        end
    end;

    /// <summary>
    /// Returns Put Box Label for Free Put Away depending on scan state.
    /// </summary>
    /// <param name="TempBETFNMDEProcess">MDE Buffer Table</param>
    /// <returns>PutBox label.</returns>
    procedure GetPutBoxLabelFreePutAway(var TempBETFNMDEProcess: Record "BET FN MDE Process" temporary): Text
    begin
        case true of
            TempBETFNMDEProcess."Location Code" = '':
                exit(BETFNMDEGeneralMgt.GetScanLocationLabel());
            TempBETFNMDEProcess."Transfer Bin Code" = '':
                exit(BETFNMDEGeneralMgt.GetScanSourceBinLabel());
            (TempBETFNMDEProcess."Item No." = '') and (TempBETFNMDEProcess.Barcode = ''):
                exit(BETFNMDEGeneralMgt.GetScanEANLabel());
            else
                exit(BETFNMDEGeneralMgt.GetScanTargetBinLabel());
        end;
    end;

    #endregion Label&Messages
}

