/// <summary>
/// Provides functionality for MDE Put Away processes.
/// 
/// Modules: [pmde]
/// </summary>
codeunit 5407668 "BET FN MDE Put Away Mgt"
{
    Access = Public;
    Permissions = tabledata Location = r,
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
        ClearPutAwayItemState(BETFNMDEProcess);
        //Steuerung TEMP extern
        BETFNMDEProcess."Process Type" := BETFNMDEProcess."Process Type"::"Put-away from Receipt";
        BETFNMDEProcess."Picking Complete" := false;
        if BETFNMDEProcess."Source Document No." <> '' then begin
            BETFNMDEProcess."Source Table" := Database::"Warehouse Activity Header";
            BETFNMDEProcess."Source Document Type" := Enum::"Warehouse Activity Type"::"Put-away";
        end else begin
            BETFNMDEProcess."Source Table" := 0;
            BETFNMDEProcess."Source Document Type" := Enum::"Warehouse Activity Type"::" ";
        end;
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
        ScanLengthErr: Label 'Put-away %1 in location %2 requires a scan of 1 to 50 characters. Scan the complete item identity, reference or bin.', Comment = '%1 = document, %2 = location';
    begin
        OnBeforeHandleScanFieldValidate(TempBETFNMDEProcess, Value, ErrorText, NoError, IsHandled);
        if IsHandled then
            exit(NoError);

        Clear(ErrorText);
        if (Value = '') or (StrLen(Value) > 50) then begin
            ErrorText := StrSubstNo(ScanLengthErr, TempBETFNMDEProcess."Source Document No.", TempBETFNMDEProcess."Location Code");
            exit(false);
        end;

        if NeedsPutAwayDocSelection(TempBETFNMDEProcess) then begin
            if StrLen(Value) > MaxStrLen(TempBETFNMDEProcess."Source Document No.") then begin
                ErrorText := BETFNMDEGeneralMgt.GetScanValueNotValid(Value);
                exit(false);
            end;
            exit(ScanPutAwayDocument(TempBETFNMDEProcess, Value, ErrorText));
        end;

        // If no location is set yet, treat any scan as a location scan.
        // WhatIsScanned checks Bin before Location, so a location code that also
        // exists as a bin code would be misidentified as Bin and fail CheckLocationMDEBuffer.
        if TempBETFNMDEProcess."Location Code" = '' then
            exit(ScanLocation(TempBETFNMDEProcess, Value, ErrorText));

        if TempBETFNMDEProcess."Scan State" = 0 then
            exit(ScanEANAndBin(TempBETFNMDEProcess, Value, ErrorText));
        if StrLen(Value) > MaxStrLen(TempBETFNMDEProcess."Scan Input") then begin
            ErrorText := BETFNMDEGeneralMgt.GetScanValueNotValid(Value);
            exit(false);
        end;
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
        NotAssignedToLocationErr: Label 'User is not set up as a warehouse employee for location %1.', Comment = '%1 = Location Code';
        NoWarehouseEmployeeErr: Label 'No warehouse employee record found for the current user.';
        LocNotExistingErr: Label 'Location %1 doesn''t exist.', Comment = '%1 = Location Code';
    begin
        ErrorText := '';
        if (Value = '') and (TempBETFNMDEProcess."Location Code" <> '') then begin
            if not Location.Get(CopyStr(TempBETFNMDEProcess."Location Code", 1, MaxStrLen(Location.Code))) then begin
                ErrorText := StrSubstNo(LocNotExistingErr, TempBETFNMDEProcess."Location Code");
                exit(false);
            end;
            if not Location."Use Put-away Worksheet" then
                if not LookUpPutAwayHeader(TempBETFNMDEProcess, ErrorText) then
                    exit(false);
            InitMDEProcessForPutAwayFromReceipt(TempBETFNMDEProcess);
            WriteNextItemToPutAwayOnMDEProcessContainer(TempBETFNMDEProcess);
            exit(true);
        end;

        if not BETFNMDEGeneralMgt.LookupWarehouseEmployee(WarehouseEmployee, Value) then begin
            if Value <> '' then
                ErrorText := StrSubstNo(NotAssignedToLocationErr, CopyStr(Value, 1, 10))
            else begin
                WarehouseEmployee.SetRange("User ID", UserId());
                if WarehouseEmployee.IsEmpty() then
                    ErrorText := NoWarehouseEmployeeErr;
            end;

            exit(false);
        end;

        if TempBETFNMDEProcess."Location Code" <> WarehouseEmployee."Location Code" then begin
            TempBETFNMDEProcess."Source Document No." := '';
            ClearPutAwayItemState(TempBETFNMDEProcess);
        end;
        TempBETFNMDEProcess."Location Code" := WarehouseEmployee."Location Code";

        // Check if Put-away Worksheet is not used, then show put-away document selection
        if not Location.Get(WarehouseEmployee."Location Code") then
            exit(true);

        if not Location."Use Put-away Worksheet" then
            if not LookUpPutAwayHeader(TempBETFNMDEProcess, ErrorText) then
                exit(false);

        InitMDEProcessForPutAwayFromReceipt(TempBETFNMDEProcess);
        WriteNextItemToPutAwayOnMDEProcessContainer(TempBETFNMDEProcess);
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
        TempScanResult: Record "BET FN MDE Process" temporary;
        BETFNMDEPostDocuments: Codeunit "BET FN MDE Post Documents";
        ScanStateBefore: Integer;
        KnownIdentity: Boolean;
        BETFNMDEScannedValue: Enum "BET FN MDE Scanned Value";
    begin
        if not BETFNMDEGeneralMgt.CheckLocationMDEBuffer(TempBETFNMDEProcess, ErrorText) then
            exit(false);

        ScanStateBefore := TempBETFNMDEProcess."Scan State";
        if ScanStateBefore = 0 then begin
            if not BETFNMDEGeneralMgt.ResolvePutAwayItemScan(Value, TempBETFNMDEProcess, TempScanResult, KnownIdentity, ErrorText) then begin
                if not KnownIdentity then
                    if StrLen(Value) <= MaxStrLen(TempBETFNMDEProcess."Bin Code") then begin
                        BETFNMDEScannedValue := BETFNMDEGeneralMgt.WhatIsScanned(CopyStr(Value, 1, 50));
                        case BETFNMDEScannedValue of
                            BETFNMDEScannedValue::Bin:
                                ErrorText := BETFNMDEGeneralMgt.GetScanEANFirstError();
                            BETFNMDEScannedValue::Location:
                                if StrLen(Value) <= MaxStrLen(TempBETFNMDEProcess."Location Code") then
                                    exit(ScanLocation(TempBETFNMDEProcess, Value, ErrorText));
                        end;
                    end;
                exit(false);
            end;
            BETFNMDEPostDocuments.SetPutAwayScanResult(TempScanResult);
            TempBETFNMDEProcess."Scan Input" := '';
        end else begin
            if (Value = '') or (StrLen(Value) > MaxStrLen(TempBETFNMDEProcess."Scan Input")) then begin
                ErrorText := BETFNMDEGeneralMgt.GetScanValueNotValid(Value);
                exit(false);
            end;
            TempBETFNMDEProcess."Scan Input" := CopyStr(Value, 1, MaxStrLen(TempBETFNMDEProcess."Scan Input"));
        end;
        if not BETFNMDEPostDocuments.Run(TempBETFNMDEProcess) then begin
            ErrorText := GetLastErrorText();
            ClearPutAwayItemState(TempBETFNMDEProcess);
            exit(false);
        end;

        case ScanStateBefore of
            0: // EAN scanned → now expect bin
                TempBETFNMDEProcess."Scan State" := 1;
            1: // Bin scanned + posted → back to EAN
                begin
                    TempBETFNMDEProcess."Scan State" := 0;
                    TempBETFNMDEProcess.Barcode := '';
                end;
        end;
        exit(true);
    end;

    local procedure ClearPutAwayItemState(var MDEProcess: Record "BET FN MDE Process")
    begin
        MDEProcess."Scan State" := 0;
        MDEProcess."Ready to Post" := false;
        MDEProcess."Is Cancel" := false;
        MDEProcess."Scan Input" := '';
        MDEProcess.Barcode := '';
        MDEProcess."Bin Code" := '';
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
        MDEProcess."First Bin Text" := '';
        MDEProcess."First Bin allready ass." := '';
        MDEProcess."First Bin allready ass. Desc." := '';
        MDEProcess."First Bin allready ass. Qty" := 0;
        MDEProcess."Item No. 2" := '';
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
    var
        ScanPutAwayDocLbl: Label 'Select Put-Away Document';
    begin
        if TempBETFNMDEProcess."Location Code" = '' then
            exit(BETFNMDEGeneralMgt.GetScanLocationLabel());
        if NeedsPutAwayDocSelection(TempBETFNMDEProcess) then
            exit(ScanPutAwayDocLbl);
        if TempBETFNMDEProcess."Scan State" = 1 then
            exit(BETFNMDEGeneralMgt.GetScanBinLabel());
        exit(BETFNMDEGeneralMgt.GetScanEANLabel());
    end;

    /// <summary>
    /// Returns true when location is set but requires a put-away document to be selected
    /// (i.e. "Use Put-away Worksheet" = false and no document chosen yet).
    /// </summary>
    /// <param name="TempBETFNMDEProcess">MDE Buffer Table</param>
    /// <returns>true if put-away document selection is still required</returns>
    procedure NeedsPutAwayDocSelection(var TempBETFNMDEProcess: Record "BET FN MDE Process" temporary): Boolean
    var
        Location: Record Location;
    begin
        if TempBETFNMDEProcess."Location Code" = '' then
            exit(false);
        if not Location.Get(CopyStr(TempBETFNMDEProcess."Location Code", 1, MaxStrLen(Location.Code))) then
            exit(false);
        if Location."Use Put-away Worksheet" then
            exit(false);
        exit(TempBETFNMDEProcess."Source Document No." = '');
    end;

    /// <summary>
    /// Returns true when the location uses "Use Put-away Worksheet".
    /// </summary>
    /// <param name="TempBETFNMDEProcess">MDE Buffer Table</param>
    /// <returns>true if location has Put-away Worksheet active</returns>
    procedure UsesPutAwayWorksheet(var TempBETFNMDEProcess: Record "BET FN MDE Process" temporary): Boolean
    var
        Location: Record Location;
    begin
        if TempBETFNMDEProcess."Location Code" = '' then
            exit(false);
        if not Location.Get(CopyStr(TempBETFNMDEProcess."Location Code", 1, MaxStrLen(Location.Code))) then
            exit(false);
        exit(Location."Use Put-away Worksheet");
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

    /// <summary>
    /// Handles scan input when a put-away document needs to be selected.
    /// If the scanned value matches a put-away document number it is selected directly;
    /// otherwise the selection list is opened.
    /// </summary>
    /// <param name="TempBETFNMDEProcess">MDE Buffer Table</param>
    /// <param name="Value">Scanned value</param>
    /// <param name="ErrorText">Error Text</param>
    /// <returns>true if a document was selected</returns>
    local procedure ScanPutAwayDocument(var TempBETFNMDEProcess: Record "BET FN MDE Process" temporary; Value: Text; var ErrorText: Text): Boolean
    var
        WarehouseActivityHeader: Record "Warehouse Activity Header";
    begin
        // If the scanned value matches a document number, select it directly; otherwise open the selection list.
        WarehouseActivityHeader.SetLoadFields("Location Code");
        if WarehouseActivityHeader.Get(WarehouseActivityHeader.Type::"Put-away", CopyStr(Value, 1, MaxStrLen(WarehouseActivityHeader."No."))) and
           (WarehouseActivityHeader."Location Code" = TempBETFNMDEProcess."Location Code")
        then begin
            TempBETFNMDEProcess."Source Document No." := WarehouseActivityHeader."No.";
            InitMDEProcessForPutAwayFromReceipt(TempBETFNMDEProcess);
            WriteNextItemToPutAwayOnMDEProcessContainer(TempBETFNMDEProcess);
            exit(true);
        end;

        if LookUpPutAwayHeader(TempBETFNMDEProcess, ErrorText) then begin
            InitMDEProcessForPutAwayFromReceipt(TempBETFNMDEProcess);
            WriteNextItemToPutAwayOnMDEProcessContainer(TempBETFNMDEProcess);
            exit(true);
        end;
        // Lookup cancelled: keep ErrorText unchanged (empty) so the caller can decide on feedback.
        exit(false);
    end;

    local procedure WriteNextItemToPutAwayOnMDEProcessContainer(var TempBETFNMDEProcess: Record "BET FN MDE Process" temporary)
    var
        BETFNMDEPostDocuments: Codeunit "BET FN MDE Post Documents";
    begin
        BETFNMDEPostDocuments.WriteNextItemToPutAwayOnMDEProcessContainer(TempBETFNMDEProcess);
    end;

    #endregion Put-Away Document Selection
}

