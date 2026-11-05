/// <summary>
/// [pmde]
/// Modules:
/// </summary>
codeunit 5407677 "BET FN MDE One ItemPickWhseMgt"
{
    Access = Public;
    Permissions = tabledata "BET FN BE Warehouse Setup" = r,
        tabledata "BET FN Picking Carriage Header" = m,
        tabledata "Warehouse Activity Header" = rm,
        tabledata "Warehouse Shipment Header" = m,
        tabledata "Warehouse Shipment Line" = r;

    var
        BETFNMDEGeneralMgt: Codeunit "BET FN MDE General Mgt";
        BETFNMDEMultiPickWhseMgt: Codeunit "BET FN MDE Multi Pick Whse Mgt";

    /// <summary>
    /// InitMDEProcessFromOneItemPicking.
    /// </summary>
    /// <param name="MDEProcess_PT">VAR Record "BET FN MDE Process".</param>
    /// <param name="PickingCarriageHeader_PT">VAR Record "BET FN Picking Carriage Header".</param>
    /// <param name="WarehouseActivityHeader_PT">VAR Record "Warehouse Activity Header".</param>
    /// <param name="ErrorText">VAR Text.</param>
    /// <returns>Return value of type Boolean.</returns>
    procedure InitMDEProcessFromOneItemPicking(var MDEProcess_PT: Record "BET FN MDE Process"; var PickingCarriageHeader_PT: Record "BET FN Picking Carriage Header"; var WarehouseActivityHeader_PT: Record "Warehouse Activity Header"; var ErrorText: Text): Boolean
    var
        MDEMultiPickWhseMgt_LC: Codeunit "BET FN MDE Multi Pick Whse Mgt";
        MDEPickWhseMgt_LC: Codeunit "BET FN MDE Pick Whse Mgt";
        PickCarrStatus2Err: Label 'Picking Carriage %1 is in Status %2 and can not used.', Comment = '%1 %2';
        PickingCarriageTestFieldErr: Label '%1 must be %2', Comment = '%1 Fieldname, %2 expected value';
        WhseDocAssigned2Err: Label '%1 %2 was assigned User %3.', Comment = '%1 %2 %3';
    begin
        MDEPickWhseMgt_LC.ClearPickingIdentity(MDEProcess_PT);
        MDEProcess_PT."Container No." := '';
        MDEProcess_PT."Bin Code" := '';
        MDEProcess_PT."Next Source Document Line No." := 0;
        //Steuerung TEMP extern

        MDEProcess_PT."Source Table" := Database::"Warehouse Activity Header";
        MDEProcess_PT."Source Document Type" := WarehouseActivityHeader_PT.Type::Pick;
        MDEProcess_PT."Process Type" := MDEProcess_PT."Process Type"::"One Item Picking";

        MDEProcess_PT."Source Document No." := WarehouseActivityHeader_PT."No.";

        if PickingCarriageHeader_PT."No." = '' then
            exit;

        if PickingCarriageHeader_PT.Status in [PickingCarriageHeader_PT.Status::"Picking Complete", PickingCarriageHeader_PT.Status::Pack] then begin
            ErrorText := StrSubstNo(PickCarrStatus2Err, PickingCarriageHeader_PT."No.", Format(PickingCarriageHeader_PT.Status));
            exit(false);
        end;

        if PickingCarriageHeader_PT.Type <> PickingCarriageHeader_PT.Type::"One Item Order" then begin
            ErrorText := StrSubstNo(PickingCarriageTestFieldErr, PickingCarriageHeader_PT.FieldCaption(Type), PickingCarriageHeader_PT.Type::"One Item Order");
            exit(false);
        end;
        PickingCarriageHeader_PT.CalcFields("No. Of Container");

        if PickingCarriageHeader_PT."No. Of Container" <> 1 then begin
            ErrorText := StrSubstNo(PickingCarriageTestFieldErr, PickingCarriageHeader_PT.FieldCaption("No. Of Container"), 1);
            exit(false);
        end;

        MDEProcess_PT."Picking Carriage No." := PickingCarriageHeader_PT."No.";
        PickingCarriageHeader_PT.TestField("Location Code");
        MDEProcess_PT."Location Code" := PickingCarriageHeader_PT."Location Code";

        OnInitMDEProcessFromOneItemPicking(MDEProcess_PT, PickingCarriageHeader_PT, WarehouseActivityHeader_PT, ErrorText);

        case PickingCarriageHeader_PT.Status of
            PickingCarriageHeader_PT.Status::Open:
                begin
                    // alte Pakete löschen
                    MDEMultiPickWhseMgt_LC.DeletePackagesForPickingCarriage(PickingCarriageHeader_PT);
                    // Kommissionierung erstellen
                    if WarehouseActivityHeader_PT."No." = '' then begin
                        MDEProcess_PT."Source Document No." := MDEMultiPickWhseMgt_LC.CollectWhseShipmentsForMultiPicking(PickingCarriageHeader_PT, CopyStr(MDEProcess_PT."Location Code", 1, 10));
                        WarehouseActivityHeader_PT.Get(WarehouseActivityHeader_PT.Type::Pick, MDEProcess_PT."Source Document No.");
                    end;

                    PickingCarriageHeader_PT."User-ID Picking" := CopyStr(UserId(), 1, MaxStrLen(PickingCarriageHeader_PT."User-ID Picking"));
                    PickingCarriageHeader_PT.Modify();
                end;
            PickingCarriageHeader_PT.Status::Picking:
                begin
                    MDEProcess_PT."Source Document No." := MDEMultiPickWhseMgt_LC.FindWhseActivitityPerPickingCarriage(WarehouseActivityHeader_PT, PickingCarriageHeader_PT);
                    WarehouseActivityHeader_PT.Get(WarehouseActivityHeader_PT.Type::Pick, MDEProcess_PT."Source Document No.");
                end;
            else begin
                ErrorText := StrSubstNo(PickCarrStatus2Err, PickingCarriageHeader_PT."No.", Format(PickingCarriageHeader_PT.Status));
                exit(false);
            end;
        end;

        //Zueghöriger Benutzer schreiben / aktualisieren
        if WarehouseActivityHeader_PT."Assigned User ID" <> UserId() then begin
            if WarehouseActivityHeader_PT."Assigned User ID" <> '' then
                Error(WhseDocAssigned2Err, WarehouseActivityHeader_PT.TableCaption(), WarehouseActivityHeader_PT."No.", UserId());
            WarehouseActivityHeader_PT.Validate("Assigned User ID", CopyStr(UserId(), 1, 50));
            WarehouseActivityHeader_PT.Modify();
        end;
        //prüfen ob jedem WA auch ein Container zugewiesen wurde? Wenn die Multi Order manuell erstellt wurde und nicht über die automatische findung
        MDEMultiPickWhseMgt_LC.CheckAllPickLinesHasAContainerNo(WarehouseActivityHeader_PT, PickingCarriageHeader_PT, false, true); //only Check, ShowError
        //nächste Komm Zeile
        MDEPickWhseMgt_LC.WriteNextItemToPickOnMDEProcessContainer(MDEProcess_PT);
        Commit(); // persist the updated MDE process container before continuing
        exit(true);
    end;

    #region Calc One Order

    /// <summary>
    /// CheckAndCalculatePickingTypInWhseShipment.
    /// </summary>
    /// <param name="WarehouseShipmentHeader_PT">VAR Record "Warehouse Shipment Header".</param>
    procedure CheckAndCalculatePickingTypInWhseShipment(var WarehouseShipmentHeader_PT: Record "Warehouse Shipment Header")
    var
        BEWarehouseSetup_LT: Record "BET FN BE Warehouse Setup";
        WarehouseShipmentLine_LT: Record "Warehouse Shipment Line";
        IsOneItemOrder_L: Boolean;
        NoOfSumQuantity_L: Decimal;
        NoOfLines_L: Integer;
    begin
        //WA prüfen ob ggfs. als Ein Artikel Auftrag durch geht.
        if not BEWarehouseSetup_LT.Get() then
            exit;

        if not BEWarehouseSetup_LT."Activate One Item Orders" then
            exit;

        if BEWarehouseSetup_LT."No. of. Order per Pick" <= 0 then
            exit;

        WarehouseShipmentLine_LT.Reset();
        WarehouseShipmentLine_LT.SetRange("No.", WarehouseShipmentHeader_PT."No.");
        NoOfLines_L := WarehouseShipmentLine_LT.Count();
        WarehouseShipmentLine_LT.CalcSums("Qty. Outstanding");
        NoOfSumQuantity_L := WarehouseShipmentLine_LT."Qty. Outstanding";

        IsOneItemOrder_L := (NoOfLines_L <= 1) and
                          (NoOfSumQuantity_L <= 1);

        OnAfterCalcIsOneItemOrder(WarehouseShipmentHeader_PT, IsOneItemOrder_L);

        if IsOneItemOrder_L then
            if WarehouseShipmentHeader_PT."BET FN Picking Type" <> WarehouseShipmentHeader_PT."BET FN Picking Type"::"One Item Order" then begin
                //prüfung ob  Kom existiert, sollte nicht Fehlschlagen da ein WA nicht zurück gesetzt werden kann, wenn Komm Zeilen existieren
                //Und bei WA erstellen existieren auch keine Komm Zeilen
                //nur wichtig, wenn das Kennzeichen manuell umgestellt wird
                WarehouseShipmentHeader_PT.Validate("BET FN Picking Type", WarehouseShipmentHeader_PT."BET FN Picking Type"::"One Item Order");
                WarehouseShipmentHeader_PT.Modify();
            end;
    end;

    #endregion Calc One Order

    #region Scan
    /// <summary>
    /// Handle Scan Field Validate Picking One Item Order
    /// </summary>
    /// <param name="TempBETFNMDEProcess"></param>
    /// <param name="WarehouseActivityHeader"></param>
    /// <param name="BETFNPickingCarriageHeader"></param>
    /// <param name="Value"></param>
    /// <param name="ErrorText"></param>
    /// <returns></returns>
    procedure HandleScanFieldValidatePickingWhseActivity(var TempBETFNMDEProcess: Record "BET FN MDE Process" temporary
                                                        ; var WarehouseActivityHeader: Record "Warehouse Activity Header"
                                                        ; var BETFNPickingCarriageHeader: Record "BET FN Picking Carriage Header"
#pragma warning disable AA0150
                                                        ; var Value: Text[50]
#pragma warning restore AA0150
                                                        ; var ErrorText: Text): Boolean
    var
        BETFNMDEScannedValue: Enum "BET FN MDE Scanned Value";
    begin
        Clear(ErrorText);
        BETFNMDEScannedValue := BETFNMDEGeneralMgt.WhatIsScanned(Value);

        case BETFNMDEScannedValue of
            "BET FN MDE Scanned Value"::"Picking Trolley":
                exit(ScanPickingCarriage(TempBETFNMDEProcess, Value, BETFNPickingCarriageHeader, WarehouseActivityHeader, ErrorText));
            else
                exit(CallMDEPostDocument(TempBETFNMDEProcess, Value, BETFNMDEScannedValue, ErrorText));
        end;

    end;

    /// <summary>
    /// Handle Picking Carriage Scan.
    /// </summary>
    /// <param name="TempBETFNMDEProcess">BET FN MDE Process Buffer</param>
    /// <param name="Value">Value</param>
    /// <param name="BETFNPickingCarriageHeader">BET FN Picking Carriage Header</param>
    /// <param name="WarehouseActivityHeader">Warehouse Activity Header</param>
    /// <param name="ErrorText">Error text returned when the scan fails.</param>
    /// <returns>True when the picking carriage scan succeeds.</returns>
    local procedure ScanPickingCarriage(var TempBETFNMDEProcess: Record "BET FN MDE Process" temporary; Value: Text; var BETFNPickingCarriageHeader: Record "BET FN Picking Carriage Header"; var WarehouseActivityHeader: Record "Warehouse Activity Header"; var ErrorText: Text): Boolean
    begin
        if not BETFNMDEMultiPickWhseMgt.LookupPickingCarriage(BETFNPickingCarriageHeader, Value, 1) then begin
            ErrorText := BETFNMDEGeneralMgt.GetNoPickingCarriageSelectedMessage();
            exit(false);
        end;
        exit(InitMDEProcessFromOneItemPicking(TempBETFNMDEProcess, BETFNPickingCarriageHeader, WarehouseActivityHeader, ErrorText));
    end;

    /// <summary>
    /// Run BET FN MDE Post Document for Single Item Picking
    /// </summary>
    /// <param name="TempBETFNMDEProcess">BET FN MDE Process Buffer</param>
    /// <param name="Value">Scanned Value</param>
    /// <param name="BETFNMDEScannedValue">Classification of the complete scan.</param>
    /// <param name="ErrorText">Error Text</param>
    /// <returns></returns>
    local procedure CallMDEPostDocument(var TempBETFNMDEProcess: Record "BET FN MDE Process" temporary; Value: Text[50]; BETFNMDEScannedValue: Enum "BET FN MDE Scanned Value"; var ErrorText: Text): Boolean
    var
        TempBeforeScan: Record "BET FN MDE Process" temporary;
        TempScanResult: Record "BET FN MDE Process" temporary;
        BETFNMDEPostDocuments: Codeunit "BET FN MDE Post Documents";
        BETFNMDEPickWhseMgt: Codeunit "BET FN MDE Pick Whse Mgt";
        KnownIdentity: Boolean;
    begin
        TempBeforeScan := TempBETFNMDEProcess;
        BETFNMDEPickWhseMgt.ClearPickingIdentity(TempBETFNMDEProcess);
        if BETFNMDEScannedValue in [BETFNMDEScannedValue::Bin, BETFNMDEScannedValue::Container] then
            TempBETFNMDEProcess."Scan Input" := CopyStr(Value, 1, MaxStrLen(TempBETFNMDEProcess."Scan Input"))
        else begin
            if not BETFNMDEGeneralMgt.ResolvePickingItemScan(Value, TempBETFNMDEProcess, TempScanResult, KnownIdentity, ErrorText) then
                exit(false);
            TempScanResult."Next Container No. For Pick" := TempBETFNMDEProcess."Next Container No. For Pick";
            BETFNMDEPostDocuments.SetPickingScanResult(TempScanResult);
        end;
        ClearLastError();
        if not BETFNMDEPostDocuments.Run(TempBETFNMDEProcess) then begin
            ErrorText := GetLastErrorText();
            TempBETFNMDEProcess := TempBeforeScan;
            BETFNMDEPickWhseMgt.ClearPickingIdentity(TempBETFNMDEProcess);
            exit(false);
        end;
        Clear(ErrorText);
        exit(true);
    end;
    #endregion Scan

    #region Labels & Messages
    /// <summary>
    /// Get Label for Scanfield depending on Scan State
    /// GetScanFieldLabel.
    /// </summary>
    /// <param name="TempBETFNMDEProcess">Temporary VAR Record "BET FN MDE Process".</param>
    /// <returns>Return value of type Text.</returns>
    procedure GetScanFieldLabel(var TempBETFNMDEProcess: Record "BET FN MDE Process" temporary): Text
    begin

        case true of
            (TempBETFNMDEProcess."Picking Carriage No." = ''):
                exit(BETFNMDEGeneralMgt.GetScanPickingCarriageLabel());
            (TempBETFNMDEProcess."Container No." = ''):
                exit(BETFNMDEGeneralMgt.GetPutBoxLabelRegisterContainer());
            (TempBETFNMDEProcess."Bin Code" = ''):
                exit(BETFNMDEGeneralMgt.GetScanBinLabel());
            (TempBETFNMDEProcess.Barcode = ''):
                exit(BETFNMDEGeneralMgt.GetScanEANLabel());


        end;
    end;

    #endregion Labels & Messages

    [IntegrationEvent(false, false)]
    local procedure OnInitMDEProcessFromOneItemPicking(var MDEProcess: Record "BET FN MDE Process"; var PickingCarriageHeader: Record "BET FN Picking Carriage Header"; var WarehouseActivityHeader: Record "Warehouse Activity Header"; var ErrorText: Text)
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnAfterCalcIsOneItemOrder(var WarehouseShipmentHeader_PT: Record "Warehouse Shipment Header"; var IsOneItemOrder_L: Boolean)
    begin
    end;

}

