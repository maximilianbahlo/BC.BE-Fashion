/// <summary>
/// [pmde]
/// Modules:
/// </summary>
codeunit 5407667 "BET FN MDE Whse Rcpt Procs Mgt"
{
    Access = Public;
    Permissions = tabledata "BET FN Scan Check Header" = r,
        tabledata "Warehouse Receipt Header" = r;

    /// <summary>
    /// InitMDEProcessForReceipt.
    /// </summary>
    /// <param name="MDEProcess_PT">VAR Record "BET FN MDE Process".</param>
    procedure InitMDEProcessForReceipt(var MDEProcess_PT: Record "BET FN MDE Process")
    begin
        //Steuerung TEMP extern
        MDEProcess_PT."Process Type" := MDEProcess_PT."Process Type"::"Scan Whse. Receipt";
        MDEProcess_PT.Quantity := GetInitQuantity();
    end;


    /// <summary>
    /// ShowWhsereceiptStatistic.
    /// </summary>
    /// <param name="MDEProcess_PTT">Temporary VAR Record "BET FN MDE Process".</param>
    procedure ShowWhsereceiptStatistic(var MDEProcess_PTT: Record "BET FN MDE Process" temporary)
    var
        ScanCheckHeader_LT: Record "BET FN Scan Check Header";
        ScanCheckLine_LT: Record "BET FN Scan Check Line";
        WarehouseReceiptHeader_LT: Record "Warehouse Receipt Header";
        ScanCheckMgt_LC: Codeunit "BET FN Scan Check Mgt";
        MDEWhseRecScanStat_LP: Page "BET FN MDE Whse Rec Scan Stat";
    begin
        if not WarehouseReceiptHeader_LT.Get(MDEProcess_PTT."Whse. Receipt No.") then
            exit;
        ScanCheckHeader_LT.Get(ScanCheckMgt_LC.CreateScanDocument(WarehouseReceiptHeader_LT, false));
        Clear(ScanCheckLine_LT);
        ScanCheckLine_LT.SetRange("Document No.", ScanCheckHeader_LT."Document No.");
        ScanCheckLine_LT.SetRange("Scan Line Type", ScanCheckLine_LT."Scan Line Type"::SKU);
        MDEWhseRecScanStat_LP.SetTableView(ScanCheckLine_LT);
        //Page.RunModal(0,ScanCheckLine_LT);
        MDEWhseRecScanStat_LP.RunModal();
    end;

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

    /// <summary>
    /// GetWhseReceiptCaption.
    /// </summary>
    /// <returns>Return value of type Text.</returns>
    procedure GetWhseReceiptCaption(): Text
    begin
        exit(WhseRecTxt);
    end;

    var
        ChooseLocationErr: Label 'Select Location.';
        ChooseWhseReceiptErr: Label 'Warehouse Receipt must be specified.';
        ScanValueIsNotValidErr: Label 'Invalid value scanned.';
        EnterWhseReceiptMsg: Label 'Enter Warehouse Receipt';
        EnterBarcodeMsg: Label 'Enter Barcode';
        WhseRecTxt: Label 'Scan Warehouse Receipt';

    /// <summary>
    /// Validates and handles a scanned value for warehouse receipt flow.
    /// </summary>
    /// <param name="TempBETFNMDEProcess">Temporary MDE process state used during scanning.</param>
    /// <param name="WarehouseReceiptHeader">Current warehouse receipt header selected for processing.</param>
    /// <param name="ScanCheckHeader">Current scan check header context.</param>
    /// <param name="Value">Scanned input value.</param>
    /// <param name="ErrorText">Error message returned when validation or processing fails.</param>
    /// <returns>True if the scanned value was processed successfully; otherwise false.</returns>
    procedure HandleScanFieldValidateReceipt(var TempBETFNMDEProcess: Record "BET FN MDE Process" temporary; var WarehouseReceiptHeader: Record "Warehouse Receipt Header"; var ScanCheckHeader: Record "BET FN Scan Check Header"; Value: Text; var ErrorText: Text): Boolean
    var
        WarehouseEmployee: Record "Warehouse Employee";
        WhseReceiptHeaderLookup: Record "Warehouse Receipt Header";
        TempScanResult: Record "BET FN MDE Process" temporary;
        BETFNMDEGeneralMgt: Codeunit "BET FN MDE General Mgt";
        BETFNMDEScannedValue: Enum "BET FN MDE Scanned Value";
        IsHandled: Boolean;
        KnownIdentity: Boolean;
        Result: Boolean;
    begin
        IsHandled := false;
        OnBeforeHandleScanFieldValidateReceipt(TempBETFNMDEProcess, WarehouseReceiptHeader, ScanCheckHeader, Value, ErrorText, IsHandled, Result);
        if IsHandled then
            exit(Result);

        Clear(ErrorText);
        if (TempBETFNMDEProcess."Location Code" <> '') and (TempBETFNMDEProcess."Whse. Receipt No." <> '') then begin
            Result := BETFNMDEGeneralMgt.ResolveReceiptItemScan(Value, TempBETFNMDEProcess, TempScanResult, KnownIdentity, ErrorText);
            if not Result then
                if KnownIdentity or (StrLen(Value) > 20) then
                    exit(false);
        end;

        if TempScanResult."Item No." <> '' then
            BETFNMDEScannedValue := BETFNMDEScannedValue::EAN
        else begin
            if StrLen(Value) > 20 then begin
                ErrorText := ScanValueIsNotValidErr;
                exit(false);
            end;
            BETFNMDEScannedValue := BETFNMDEGeneralMgt.WhatIsScanned(CopyStr(Value, 1, 50));
        end;
        Clear(ErrorText);

        if (TempBETFNMDEProcess."Location Code" = '') and (BETFNMDEScannedValue <> BETFNMDEScannedValue::Location) then
            if BETFNMDEGeneralMgt.LookupWarehouseEmployee(WarehouseEmployee, Value) then
                BETFNMDEScannedValue := BETFNMDEScannedValue::Location;

        if (TempBETFNMDEProcess."Location Code" <> '') and (WarehouseReceiptHeader."No." = '') and (BETFNMDEScannedValue <> BETFNMDEScannedValue::"Whse. Receipt") then
            if BETFNMDEGeneralMgt.LookUpWhseReceiptHeader(WhseReceiptHeaderLookup, Value, CopyStr(TempBETFNMDEProcess."Location Code", 1, 10)) then
                BETFNMDEScannedValue := BETFNMDEScannedValue::"Whse. Receipt";

        if not (BETFNMDEScannedValue in [BETFNMDEScannedValue::EAN, BETFNMDEScannedValue::Location, BETFNMDEScannedValue::Quantity, BETFNMDEScannedValue::"Whse. Receipt"]) then begin
            ErrorText := ScanValueIsNotValidErr;
            exit(false);
        end;

        case BETFNMDEScannedValue of
            BETFNMDEScannedValue::Location:
                Result := ScanLocationForReceipt(TempBETFNMDEProcess, WarehouseReceiptHeader, ScanCheckHeader, Value, ErrorText);
            BETFNMDEScannedValue::"Whse. Receipt":
                Result := ScanWhseReceiptForReceipt(TempBETFNMDEProcess, WarehouseReceiptHeader, Value, ErrorText);
            BETFNMDEScannedValue::Quantity:
                begin
                    if WarehouseReceiptHeader."No." = '' then begin
                        if TempBETFNMDEProcess."Location Code" = '' then
                            ErrorText := ChooseLocationErr
                        else
                            ErrorText := ChooseWhseReceiptErr;
                        exit(false);
                    end;
                    ScanQuantityForReceipt(TempBETFNMDEProcess, Value);
                    Result := true;
                end;
            BETFNMDEScannedValue::EAN:
                Result := ScanEANForReceipt(TempBETFNMDEProcess, TempScanResult, Value, ErrorText);
        end;

        OnAfterHandleScanFieldValidateReceipt(TempBETFNMDEProcess, WarehouseReceiptHeader, ScanCheckHeader, Value, ErrorText, Result);
        exit(Result);
    end;

    /// <summary>
    /// Applies a scanned location or warehouse employee value.
    /// </summary>
    /// <param name="TempBETFNMDEProcess">Temporary MDE process state to update.</param>
    /// <param name="WarehouseReceiptHeader">Warehouse receipt header to clear when location changes.</param>
    /// <param name="ScanCheckHeader">Scan check header to clear when location changes.</param>
    /// <param name="Value">Scanned location or employee value.</param>
    /// <param name="ErrorText">Error message returned when no location can be resolved.</param>
    /// <returns>True if a valid location was applied; otherwise false.</returns>
    local procedure ScanLocationForReceipt(var TempBETFNMDEProcess: Record "BET FN MDE Process" temporary; var WarehouseReceiptHeader: Record "Warehouse Receipt Header"; var ScanCheckHeader: Record "BET FN Scan Check Header"; Value: Text; var ErrorText: Text): Boolean
    var
        WarehouseEmployee: Record "Warehouse Employee";
        BETFNMDEGeneralMgt: Codeunit "BET FN MDE General Mgt";
        IsHandled: Boolean;
        Result: Boolean;
    begin
        IsHandled := false;
        OnBeforeScanLocationForReceipt(TempBETFNMDEProcess, WarehouseReceiptHeader, ScanCheckHeader, Value, ErrorText, IsHandled, Result);
        if IsHandled then
            exit(Result);

        if not BETFNMDEGeneralMgt.LookupWarehouseEmployee(WarehouseEmployee, Value) then begin
            ErrorText := ChooseLocationErr;
            exit(false);
        end;
        TempBETFNMDEProcess."Location Code" := WarehouseEmployee."Location Code";
        TempBETFNMDEProcess."Whse. Receipt No." := '';
        Clear(WarehouseReceiptHeader);
        Clear(ScanCheckHeader);

        OnAfterScanLocationForReceipt(TempBETFNMDEProcess, WarehouseReceiptHeader, ScanCheckHeader, Value);
        exit(true);
    end;

    /// <summary>
    /// Applies a scanned warehouse receipt value.
    /// </summary>
    /// <param name="TempBETFNMDEProcess">Temporary MDE process state to update.</param>
    /// <param name="WarehouseReceiptHeader">Warehouse receipt header to resolve from the scanned value.</param>
    /// <param name="Value">Scanned warehouse receipt value.</param>
    /// <param name="ErrorText">Error message returned when no warehouse receipt can be resolved.</param>
    /// <returns>True if a valid warehouse receipt was applied; otherwise false.</returns>
    local procedure ScanWhseReceiptForReceipt(var TempBETFNMDEProcess: Record "BET FN MDE Process" temporary; var WarehouseReceiptHeader: Record "Warehouse Receipt Header"; Value: Text; var ErrorText: Text): Boolean
    var
        BETFNMDEGeneralMgt: Codeunit "BET FN MDE General Mgt";
        IsHandled: Boolean;
        Result: Boolean;
    begin
        IsHandled := false;
        OnBeforeScanWhseReceiptForReceipt(TempBETFNMDEProcess, WarehouseReceiptHeader, Value, ErrorText, IsHandled, Result);
        if IsHandled then
            exit(Result);

        TempBETFNMDEProcess.TestField("Location Code");
        if not BETFNMDEGeneralMgt.LookUpWhseReceiptHeader(WarehouseReceiptHeader, Value, CopyStr(TempBETFNMDEProcess."Location Code", 1, 10)) then begin
            ErrorText := ChooseWhseReceiptErr;
            exit(false);
        end;
        TempBETFNMDEProcess."Whse. Receipt No." := WarehouseReceiptHeader."No.";
        InitMDEProcessForReceipt(TempBETFNMDEProcess);

        OnAfterScanWhseReceiptForReceipt(TempBETFNMDEProcess, WarehouseReceiptHeader, Value);
        exit(true);
    end;

    /// <summary>
    /// Applies a scanned quantity value.
    /// </summary>
    /// <param name="TempBETFNMDEProcess">Temporary MDE process state to update.</param>
    /// <param name="Value">Scanned quantity value.</param>
    local procedure ScanQuantityForReceipt(var TempBETFNMDEProcess: Record "BET FN MDE Process" temporary; Value: Text)
    var
        IsHandled: Boolean;
    begin
        IsHandled := false;
        OnBeforeScanQuantityForReceipt(TempBETFNMDEProcess, Value, IsHandled);
        if IsHandled then
            exit;

        Evaluate(TempBETFNMDEProcess.Quantity, Value);

        OnAfterScanQuantityForReceipt(TempBETFNMDEProcess, Value);
    end;

    /// <summary>
    /// Posts the scanned barcode for the current warehouse receipt.
    /// </summary>
    /// <param name="TempBETFNMDEProcess">Temporary MDE process state used for posting.</param>
    /// <param name="TempScanResult">Resolved item, variant and tracking identity.</param>
    /// <param name="Value">Scanned barcode value.</param>
    /// <param name="ErrorText">Error message returned when posting fails.</param>
    /// <returns>True if the barcode was posted successfully; otherwise false.</returns>
    local procedure ScanEANForReceipt(var TempBETFNMDEProcess: Record "BET FN MDE Process" temporary; TempScanResult: Record "BET FN MDE Process" temporary; Value: Text; var ErrorText: Text): Boolean
    var
        BETFNMDEPostDocuments: Codeunit "BET FN MDE Post Documents";
        IsHandled: Boolean;
        Result: Boolean;
    begin
        IsHandled := false;
        OnBeforeScanEANForReceipt(TempBETFNMDEProcess, Value, ErrorText, IsHandled, Result);
        if IsHandled then
            exit(Result);

        if TempBETFNMDEProcess."Location Code" = '' then begin
            ErrorText := ChooseLocationErr;
            exit(false);
        end;
        if TempBETFNMDEProcess."Whse. Receipt No." = '' then begin
            ErrorText := ChooseWhseReceiptErr;
            exit(false);
        end;
        TempBETFNMDEProcess."Scan Input" := '';
        if TempScanResult."Item No." <> '' then
            BETFNMDEPostDocuments.SetReceiptScanResult(TempScanResult)
        else
            TempBETFNMDEProcess."Scan Input" := CopyStr(Value, 1, MaxStrLen(TempBETFNMDEProcess."Scan Input"));
        if not BETFNMDEPostDocuments.Run(TempBETFNMDEProcess) then begin
            ErrorText := GetLastErrorText();
            exit(false);
        end;

        OnAfterScanEANForReceipt(TempBETFNMDEProcess, Value);
        exit(true);
    end;

    /// <summary>
    /// Lets the user select a location.
    /// </summary>
    /// <param name="TempBETFNMDEProcess">Temporary MDE process state to update.</param>
    /// <param name="WarehouseReceiptHeader">Warehouse receipt header to clear when location changes.</param>
    /// <param name="ScanCheckHeader">Scan check header to clear when location changes.</param>
    /// <returns>True if a location was selected; otherwise false.</returns>
    procedure SelectLocationForReceipt(var TempBETFNMDEProcess: Record "BET FN MDE Process" temporary; var WarehouseReceiptHeader: Record "Warehouse Receipt Header"; var ScanCheckHeader: Record "BET FN Scan Check Header"): Boolean
    var
        WarehouseEmployee: Record "Warehouse Employee";
        BETFNMDEGeneralMgt: Codeunit "BET FN MDE General Mgt";
    begin
        if not BETFNMDEGeneralMgt.LookupWarehouseEmployee(WarehouseEmployee, '') then
            exit(false);
        TempBETFNMDEProcess."Location Code" := WarehouseEmployee."Location Code";
        TempBETFNMDEProcess."Whse. Receipt No." := '';
        Clear(WarehouseReceiptHeader);
        Clear(ScanCheckHeader);
        InitMDEProcessForReceipt(TempBETFNMDEProcess);
        exit(true);
    end;

    /// <summary>
    /// Lets the user select a warehouse receipt for the current location.
    /// </summary>
    /// <param name="TempBETFNMDEProcess">Temporary MDE process state to update.</param>
    /// <param name="WarehouseReceiptHeader">Warehouse receipt header selected by lookup.</param>
    procedure SelectWhseReceiptForReceipt(var TempBETFNMDEProcess: Record "BET FN MDE Process" temporary; var WarehouseReceiptHeader: Record "Warehouse Receipt Header")
    var
        BETFNMDEGeneralMgt: Codeunit "BET FN MDE General Mgt";
    begin
        Clear(WarehouseReceiptHeader);
        TempBETFNMDEProcess."Whse. Receipt No." := '';
        if BETFNMDEGeneralMgt.LookUpWhseReceiptHeader(WarehouseReceiptHeader, '', CopyStr(TempBETFNMDEProcess."Location Code", 1, 10)) then begin
            TempBETFNMDEProcess."Whse. Receipt No." := WarehouseReceiptHeader."No.";
            TempBETFNMDEProcess."Bin Code" := WarehouseReceiptHeader."Bin Code";
            InitMDEProcessForReceipt(TempBETFNMDEProcess);
        end;
    end;

    /// <summary>
    /// Returns the prompt text for the scan input box.
    /// </summary>
    /// <param name="WarehouseReceiptHeader">Current warehouse receipt header context.</param>
    /// <returns>Prompt for warehouse receipt scan or barcode scan depending on current state.</returns>
    procedure GetPutBoxCaptionReceipt(var WarehouseReceiptHeader: Record "Warehouse Receipt Header"): Text
    begin
        if WarehouseReceiptHeader."No." = '' then
            exit(EnterWhseReceiptMsg);
        exit(EnterBarcodeMsg);
    end;

    [IntegrationEvent(false, false)]
    local procedure OnBeforeHandleScanFieldValidateReceipt(var TempBETFNMDEProcess: Record "BET FN MDE Process" temporary; var WarehouseReceiptHeader: Record "Warehouse Receipt Header"; var ScanCheckHeader: Record "BET FN Scan Check Header"; Value: Text; var ErrorText: Text; var IsHandled: Boolean; var Result: Boolean)
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnAfterHandleScanFieldValidateReceipt(var TempBETFNMDEProcess: Record "BET FN MDE Process" temporary; var WarehouseReceiptHeader: Record "Warehouse Receipt Header"; var ScanCheckHeader: Record "BET FN Scan Check Header"; Value: Text; var ErrorText: Text; var Result: Boolean)
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnBeforeScanLocationForReceipt(var TempBETFNMDEProcess: Record "BET FN MDE Process" temporary; var WarehouseReceiptHeader: Record "Warehouse Receipt Header"; var ScanCheckHeader: Record "BET FN Scan Check Header"; Value: Text; var ErrorText: Text; var IsHandled: Boolean; var Result: Boolean)
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnAfterScanLocationForReceipt(var TempBETFNMDEProcess: Record "BET FN MDE Process" temporary; var WarehouseReceiptHeader: Record "Warehouse Receipt Header"; var ScanCheckHeader: Record "BET FN Scan Check Header"; Value: Text)
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnBeforeScanWhseReceiptForReceipt(var TempBETFNMDEProcess: Record "BET FN MDE Process" temporary; var WarehouseReceiptHeader: Record "Warehouse Receipt Header"; Value: Text; var ErrorText: Text; var IsHandled: Boolean; var Result: Boolean)
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnAfterScanWhseReceiptForReceipt(var TempBETFNMDEProcess: Record "BET FN MDE Process" temporary; var WarehouseReceiptHeader: Record "Warehouse Receipt Header"; Value: Text)
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnBeforeScanQuantityForReceipt(var TempBETFNMDEProcess: Record "BET FN MDE Process" temporary; Value: Text; var IsHandled: Boolean)
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnAfterScanQuantityForReceipt(var TempBETFNMDEProcess: Record "BET FN MDE Process" temporary; Value: Text)
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnBeforeScanEANForReceipt(var TempBETFNMDEProcess: Record "BET FN MDE Process" temporary; Value: Text; var ErrorText: Text; var IsHandled: Boolean; var Result: Boolean)
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnAfterScanEANForReceipt(var TempBETFNMDEProcess: Record "BET FN MDE Process" temporary; Value: Text)
    begin
    end;
}
