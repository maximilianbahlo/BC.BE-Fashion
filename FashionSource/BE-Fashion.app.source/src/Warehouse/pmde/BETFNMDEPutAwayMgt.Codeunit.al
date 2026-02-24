/// <summary>
/// Provides functionality for MDE Put Away processes.
/// 
/// Modules: [pmde]
/// </summary>
codeunit 5407668 "BET FN MDE Put Away Mgt"
{
    Access = Public;
    Permissions = tabledata "Warehouse Employee" = r,
                  tabledata Location = r,
                  tabledata "Warehouse Activity Header" = r;

    var
        BETFNMDEGeneralMgt: Codeunit "BET FN MDE General Mgt";

    #region Init Scans

    /// <summary>
    /// Initialize MDE Buffer Table for Put Away From Receipt.
    /// </summary>
    /// <param name="BETFNMDEProcess">MDE Buffer Table</param>

    procedure InitMDEProcessForPutAwayFromReceipt(var BETFNMDEProcess: Record "BET FN MDE Process")
    begin
        //Steuerung TEMP extern
        BETFNMDEProcess."Process Type" := BETFNMDEProcess."Process Type"::"Put-away from Receipt";
    end;

    /// <summary>
    /// Handle Scan Input MDE Scan Page Put Away From Receipt.
    /// </summary>
    /// <param name="TempBETFNMDEProcess">MDE Buffer Table</param>
    /// <param name="Value">Scanned Value</param>
    /// <param name="ErrorText">Error Text</param>
    /// <returns>true if scan sucessful processed, false if scan not successful processed.</returns>

    procedure HandleScanFieldValidate(var TempBETFNMDEProcess: Record "BET FN MDE Process" temporary; Value: Text; var ErrorText: Text) NoError: Boolean
    var
        IsHandled: Boolean;
        BETFNMDEScannedValue: Enum "BET FN MDE Scanned Value";
    begin
        OnBeforeHandleScanFieldValidate(TempBETFNMDEProcess, Value, ErrorText, NoError, IsHandled);
        if IsHandled then
            exit(NoError);

        if not BETFNMDEGeneralMgt.CheckScanValueFormat(Value, ErrorText) then
            exit(false);

        BETFNMDEScannedValue := BETFNMDEGeneralMgt.WhatIsScanned(CopyStr(Value, 1, 50));
        if not (BETFNMDEScannedValue in [BETFNMDEScannedValue::Bin, BETFNMDEScannedValue::EAN,
            BETFNMDEScannedValue::Location]) then begin

            ErrorText := BETFNMDEGeneralMgt.GetScanValueNotValid(Value);
            exit(false);
        end;

        case BETFNMDEScannedValue of
            BETFNMDEScannedValue::Bin, BETFNMDEScannedValue::EAN:
                exit(ScanEANAndBin(TempBETFNMDEProcess, Value, ErrorText));
            BETFNMDEScannedValue::Location:
                exit(ScanLocation(TempBETFNMDEProcess, Value, ErrorText));
        end;

        exit(true);
    end;

    /// <summary>
    /// Process Location Scan MDE 
    /// </summary>
    /// <param name="TempBETFNMDEProcess"></param>
    /// <param name="Value"></param>
    /// <param name="ErrorText"></param>
    /// <returns>true, if location selected, false if no location selected</returns>
    procedure ScanLocation(var TempBETFNMDEProcess: Record "BET FN MDE Process" temporary; Value: Text; var ErrorText: Text): Boolean
    var
        Location: Record Location;
        WarehouseEmployee: Record "Warehouse Employee";
    begin
        if not BETFNMDEGeneralMgt.LookupWarehouseEmpoyee(WarehouseEmployee, Value) then begin
            ErrorText := BETFNMDEGeneralMgt.GetNoValidLocationError();
            exit(false);
        end;

        TempBETFNMDEProcess."Location Code" := WarehouseEmployee."Location Code";

        // Check if Put-away Worksheet is not used, then show put-away document selection
        if not Location.Get(WarehouseEmployee."Location Code") then
            exit(true);

        if not Location."Use Put-away Worksheet" then
            if not LookUpPutAwayHeader(TempBETFNMDEProcess, ErrorText) then
                exit(false);

        InitMDEProcessForPutAwayFromReceipt(TempBETFNMDEProcess);
        exit(true);
    end;

    /// <summary>
    /// 
    /// </summary>
    /// <param name="TempBETFNMDEProcess"></param>
    /// <param name="Value"></param>
    /// <param name="ErrorText"></param>
    /// <returns></returns>
    procedure ScanEANAndBin(var TempBETFNMDEProcess: Record "BET FN MDE Process" temporary; Value: Text; var ErrorText: Text): Boolean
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

    #endregion Init Scans

    #region Get Captions

    /// <summary>
    /// Gets the Put Away caption.
    /// </summary>
    /// <returns></returns>
    procedure GetPutAwayCaption(): Text
    var
        PutAwayTxt: Label 'Put Away Whse. Receipt';
    begin
        exit(PutAwayTxt);
    end;

    /// <summary>
    /// returns MDE Put Box Caption depending on Scan State
    /// </summary>
    /// <param name="TempBETFNMDEProcess"></param>
    /// <returns>PutBox Label</returns>
    procedure GetPutBoxCaption(var TempBETFNMDEProcess: Record "BET FN MDE Process" temporary): Text
    begin
        if TempBETFNMDEProcess.Barcode = '' then
            exit(BETFNMDEGeneralMgt.GetScanEANLabel())
        else
            exit(BETFNMDEGeneralMgt.GetScanBinLabel());
    end;

    [IntegrationEvent(false, false)]
    local procedure OnBeforeHandleScanFieldValidate(var TempBETFNMDEProcess: Record "BET FN MDE Process" temporary; Value: Text; var ErrorText: Text; var NoError: Boolean; var IsHandled: Boolean)
    begin
    end;

    #endregion Get Captions

    #region Put-Away Document Selection

    /// <summary>
    /// Displays a list of available put-away documents for the location and allows selection.
    /// </summary>
    /// <param name="TempBETFNMDEProcess">MDE Buffer Table</param>
    /// <param name="ErrorText">Error Text</param>
    /// <returns>true if a document was selected, false if cancelled or no documents available</returns>
    local procedure LookUpPutAwayHeader(var TempBETFNMDEProcess: Record "BET FN MDE Process" temporary; var ErrorText: Text): Boolean
    var
        WarehouseActivityHeader: Record "Warehouse Activity Header";
        BETFNMDEWarehouseActivLt: Page "BET FN MDE Warehouse Activ Lt";
        NoPutAwayDocFoundErr: Label 'No put-away documents found for location %1.', Comment = '%1 = Location Code';
    begin
        WarehouseActivityHeader.SetRange(Type, WarehouseActivityHeader.Type::"Put-away");
        WarehouseActivityHeader.SetRange("Location Code", TempBETFNMDEProcess."Location Code");

        if not WarehouseActivityHeader.FindFirst() then begin
            ErrorText := StrSubstNo(NoPutAwayDocFoundErr, TempBETFNMDEProcess."Location Code");
            exit(false);
        end;

        BETFNMDEWarehouseActivLt.SetTableView(WarehouseActivityHeader);
        BETFNMDEWarehouseActivLt.LookupMode(true);

        if BETFNMDEWarehouseActivLt.RunModal() = Action::LookupOK then begin
            BETFNMDEWarehouseActivLt.GetRecord(WarehouseActivityHeader);
            TempBETFNMDEProcess."Source Document No." := WarehouseActivityHeader."No.";
            exit(true);
        end;

        exit(false);
    end;

    #endregion Put-Away Document Selection
}

