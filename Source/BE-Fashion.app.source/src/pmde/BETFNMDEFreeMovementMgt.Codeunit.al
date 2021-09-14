/// <summary>
/// Provides functionality for MDE Free Movement.
/// 
/// Modules: [pmde]
/// </summary>
codeunit 5407669 "BET FN MDE Free Movement Mgt"
{

    trigger OnRun()
    begin
    end;

    var
        BETFNMDEGeneralMgt: Codeunit "BET FN MDE General Mgt";

    /// <summary>
    /// Initialize MDE Buffer Table for Free Putaway
    /// </summary>
    /// <param name="BETFNMDEProcess">MDE Buffer Table</param>

    procedure InitMDEProcessForFreePutAway(var BETFNMDEProcess: Record "BET FN MDE Process")
    var
        WarehouseActivityHeader: Record "Warehouse Activity Header";
    begin
        //Steuerung TEMP extern
        BETFNMDEProcess.Type := BETFNMDEProcess.Type::"Free Put-away";
    end;

    /// <summary>
    /// Initialize MDE Buffer Table for Free Take
    /// </summary>
    /// <param name="BETFNMDEProcess">MDE Buffer Table</param>

    procedure InitMDEProcessForFreeTake(var BETFNMDEProcess: Record "BET FN MDE Process")
    var
        WarehouseActivityHeader: Record "Warehouse Activity Header";
    begin
        //Steuerung TEMP extern
        BETFNMDEProcess.Type := BETFNMDEProcess.Type::"Free Take";
    end;

    #region FreeTake

    /// <summary>
    /// Handle Scan Input MDE Scan Page Free Take
    /// </summary>
    /// <param name="TempBETFNMDEProcess">MDE Buffer Table</param>
    /// <param name="Value">Scanned Value</param>
    /// <param name="ErrorText">Error Text</param>
    /// <returns>true if scan sucessful processed, false if scan not successful processed.</returns>
    procedure HandleScanFieldValidateFreeTake(var TempBETFNMDEProcess: Record "BET FN MDE Process" temporary; Value: Text; var ErrorText: Text): Boolean
    var
        BETFNMDEScannedValue: Enum "BET FN MDE Scanned Value";
    begin
        if not BETFNMDEGeneralMgt.CheckScanValueFormat(Value, ErrorText) then
            exit(false);

        BETFNMDEScannedValue := BETFNMDEGeneralMgt.WhatIsScanned(Value);
        if not (BETFNMDEScannedValue IN [BETFNMDEScannedValue::Bin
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
                exit(ScanEANAndQuantity(TempBETFNMDEProcess, Value, ErrorText));

        end;

        exit(true);
    end;

    #endregion

    procedure ScanEANAndQuantity(var TempBETFNMDEProcess: Record "BET FN MDE Process" temporary; Value: Text; var ErrorText: Text): Boolean
    var
        BETFNMDEPostDocuments: Codeunit "BET FN MDE Post Documents";
    begin
        if not BETFNMDEGeneralMgt.CheckLocationMDEBuffer(TempBETFNMDEProcess, ErrorText) then
            exit(false);

        TempBETFNMDEProcess."Scan Input" := Value;
        if not BETFNMDEPostDocuments.Run(TempBETFNMDEProcess) then begin
            ErrorText := GetLastErrorText();
            exit(false);
        end;
        exit(true);
    end;

    procedure ScanLocation(var TempBETFNMDEProcess: Record "BET FN MDE Process" temporary; Value: Text; var ErrorText: Text): Boolean
    var
        WarehouseEmployee: Record "Warehouse Employee";
    begin
        if not BETFNMDEGeneralMgt.LookupWarehouseEmpoyee(WarehouseEmployee, Value) then begin
            ErrorText := BETFNMDEGeneralMgt.GetNoValidLocationError();
            exit(false);
        end;

        TempBETFNMDEProcess."Location Code" := WarehouseEmployee."Location Code";
        exit(true);
    end;

    #region Label&Messages

    /// <summary>
    /// Returns Label Free Take Caption
    /// </summary>
    /// <returns>Label Free Take Caption</returns>

    procedure GetFreeTakeCaption(): Text
    var
        FreeTakeTxt: Label 'Free Take';
    begin
        exit(FreeTakeTxt);
    end;

    /// <summary>
    /// Returns Label Put Away Caption
    /// </summary>
    /// <returns>Label Put Away Caption</returns>

    procedure GetFreePutAwayCaption(): Text
    var
        FreePutAwayTxt: Label 'Free Put Away';
    begin
        exit(FreePutAwayTxt);
    end;

    /// <summary>
    /// Returns Put Box Label depending on Scan State
    /// </summary>
    /// <param name="TempBETFNMDEProcess"></param>
    /// <returns>Put Box Label</returns>
    procedure GetPutBoxLabel(var TempBETFNMDEProcess: Record "BET FN MDE Process" temporary): Text
    var
        ScanBarcodeOrSourceBinLbl: Label 'Scan Barcode or Source Bin';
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

    #endregion
}

