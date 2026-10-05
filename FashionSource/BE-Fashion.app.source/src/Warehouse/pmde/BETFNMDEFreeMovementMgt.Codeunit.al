/// <summary>
/// Provides functionality for MDE Free Movement.
/// 
/// Modules: [pmde]
/// </summary>
codeunit 5407669 "BET FN MDE Free Movement Mgt"
{
    Access = Public;

    var
        BETFNMDEGeneralMgt: Codeunit "BET FN MDE General Mgt";
        ChooseLocationLbl: Label 'Choose Location';

    /// <summary>
    /// Initialize MDE Buffer Table for Free Putaway.
    /// </summary>
    /// <param name="BETFNMDEProcess">MDE Buffer Table</param>
    procedure InitMDEProcessForFreePutAway(var BETFNMDEProcess: Record "BET FN MDE Process")
    begin
        //Steuerung TEMP extern
        BETFNMDEProcess."Process Type" := BETFNMDEProcess."Process Type"::"Free Put-away";
    end;

    /// <summary>
    /// Initialize MDE Buffer Table for Free Take.
    /// </summary>
    /// <param name="BETFNMDEProcess">MDE Buffer Table</param>
    procedure InitMDEProcessForFreeTake(var BETFNMDEProcess: Record "BET FN MDE Process")
    begin
        //Steuerung TEMP extern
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
        BETFNMDEScannedValue: Enum "BET FN MDE Scanned Value";
    begin
        if not BETFNMDEGeneralMgt.CheckScanValueFormat(Value, ErrorText) then
            exit(false);

        if (TempBETFNMDEProcess."Location Code" = '') and Location.Get(CopyStr(Value, 1, MaxStrLen(Location.Code))) then begin
            InitMDEProcessForFreeTake(TempBETFNMDEProcess);
            exit(ScanLocation(TempBETFNMDEProcess, Value, ErrorText));
        end;

        BETFNMDEScannedValue := BETFNMDEGeneralMgt.WhatIsScanned(CopyStr(Value, 1, 50));
        if not (BETFNMDEScannedValue in [BETFNMDEScannedValue::Bin
                                        , BETFNMDEScannedValue::EAN
                                        , BETFNMDEScannedValue::Location
                                        ])
        then begin
            ErrorText := BETFNMDEGeneralMgt.GetScanValueNotValid(Value);
            exit(false);
        end;

        case BETFNMDEScannedValue of
            BETFNMDEScannedValue::Location:
                begin
                    InitMDEProcessForFreeTake(TempBETFNMDEProcess);
                    exit(ScanLocation(TempBETFNMDEProcess, Value, ErrorText));
                end;
            BETFNMDEScannedValue::Bin, BETFNMDEScannedValue::EAN:
                exit(ScanEANOrBin(TempBETFNMDEProcess, Value, ErrorText));

        end;

        exit(true);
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
        BETFNMDEScannedValue: Enum "BET FN MDE Scanned Value";
    begin
        if not BETFNMDEGeneralMgt.CheckScanValueFormat(Value, ErrorText) then
            exit(false);

        if (TempBETFNMDEProcess."Location Code" = '') and Location.Get(CopyStr(Value, 1, MaxStrLen(Location.Code))) then begin
            InitMDEProcessForFreePutAway(TempBETFNMDEProcess);
            exit(ScanLocation(TempBETFNMDEProcess, Value, ErrorText));
        end;

        BETFNMDEScannedValue := BETFNMDEGeneralMgt.WhatIsScanned(CopyStr(Value, 1, 50));

        case BETFNMDEScannedValue of
            BETFNMDEScannedValue::Location:
                begin
                    InitMDEProcessForFreePutAway(TempBETFNMDEProcess);
                    exit(ScanLocation(TempBETFNMDEProcess, Value, ErrorText));
                end;
            BETFNMDEScannedValue::Bin, BETFNMDEScannedValue::EAN:
                exit(ScanEANOrBin(TempBETFNMDEProcess, Value, ErrorText));
            else begin
                ErrorText := BETFNMDEGeneralMgt.GetScanValueNotValid(Value);
                exit(false);
            end;
        end;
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
        BETFNMDEPostDocuments: Codeunit "BET FN MDE Post Documents";
    begin
        if not BETFNMDEGeneralMgt.CheckLocationMDEBuffer(TempBETFNMDEProcess, ErrorText) then
            exit(false);

        TempBETFNMDEProcess."Scan Input" := CopyStr(Value, 1, MaxStrLen(TempBETFNMDEProcess."Scan Input"));
        if not BETFNMDEPostDocuments.Run(TempBETFNMDEProcess) then begin
            ErrorText := GetLastErrorText();
            exit(false);
        end;

        exit(true);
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

        TempBETFNMDEProcess."Location Code" := WarehouseEmployee."Location Code";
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
            TempBETFNMDEProcess.Barcode = '':
                exit(BETFNMDEGeneralMgt.GetScanEANLabel());
            else
                exit(BETFNMDEGeneralMgt.GetScanTargetBinLabel());
        end;
    end;

    #endregion Label&Messages
}

