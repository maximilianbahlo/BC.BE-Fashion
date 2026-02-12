namespace BeTerna.Fashion.Test.Warehouse;

using Microsoft.Warehouse.History;
using Microsoft.Warehouse.Structure;
using Microsoft.Inventory.Location;
using Microsoft.Warehouse.Activity;
using Microsoft.Warehouse.Document;
/// <summary>
/// This codeunit provides a library for MDE related functionality.
/// 
/// [FEATURE] [mde]
/// </summary>
codeunit 92047 "BET FN Library MDE"
{
    Access = Public;

    var
        BinMandatoryMDELocation: Record Location;
        LibraryWarehouse: Codeunit "Library - Warehouse";
        BETFNLibraryWarehouse: Codeunit "BET FN Library - Warehouse";
        LibraryRandom: Codeunit "Library - Random";
        BETFNMDEPutAwayMgt: Codeunit "BET FN MDE Put Away Mgt";
        BETFNMDEPickWhseMgt: Codeunit "BET FN MDE Pick Whse Mgt";
        PutAwayIsInitialized: Boolean;
        CreatedZones: Dictionary of [Code[10], Code[10]];
        ErrorText: Text;
        BinMandatoryMDELocationInitialized: Boolean;

    #region Setup Test Data 

    procedure GetBinMandatoryLocationForMDE(): Record Location
    var
        Location: Record Location;
        BETFNZoneGroup: Record "BET FN Zone Group";
    begin
        if BinMandatoryMDELocationInitialized then
            exit(BinMandatoryMDELocation);

        LibraryWarehouse.CreateLocationWMS(Location, true, false, false, true, true);
        Location."Directed Put-away and Pick" := true;
        Location.Modify();

        CreateZonesForMDELocation(Location);
        CreateAndSetBins(Location, CreatedZones);

        BETFNZoneGroup := BETFNLibraryWarehouse.CreateZoneGroup();
        BETFNLibraryWarehouse.AssignZone2Group(BETFNZoneGroup, Location.Code, CreatedZones.Get('Picking'));

        Location.Validate("BET FN Allocation Zone Group", BETFNZoneGroup.Code);
        Location.Modify();
        BinMandatoryMDELocation.Get(Location.Code);
        BinMandatoryMDELocationInitialized := true;
        exit(Location);
    end;

    local procedure CreateZonesForMDELocation(Location: Record Location)
    var
        BinType: Record "Bin Type";
        Zone: Record Zone;
        BinTypeBuffer: Code[10];
    begin
        //Receipt Zone
        BinTypeBuffer := LibraryWarehouse.SelectBinType(true, false, false, false);

        if BinTypeBuffer = '' then
            LibraryWarehouse.CreateBinType(BinType, true, false, false, false)
        else
            BinType.Get(BinTypeBuffer);

        LibraryWarehouse.CreateZone(Zone, '', Location.Code, BinType.Code, '', '', 0, false);

        CreatedZones.Add('Receipt', Zone.Code);

        Clear(BinTypeBuffer);
        Clear(BinType);
        Clear(Zone);

        // Picking Zone
        BinTypeBuffer := LibraryWarehouse.SelectBinType(false, false, true, true);

        if BinTypeBuffer = '' then
            LibraryWarehouse.CreateBinType(BinType, false, false, true, true)
        else
            BinType.Get(BinTypeBuffer);

        LibraryWarehouse.CreateZone(Zone, '', Location.Code, BinType.Code, '', '', 0, false);

        CreatedZones.Add('Picking', Zone.Code);

        Clear(BinTypeBuffer);
        Clear(BinType);
        Clear(Zone);

        // Shipment Zone
        BinTypeBuffer := LibraryWarehouse.SelectBinType(false, true, false, false);

        if BinTypeBuffer = '' then
            LibraryWarehouse.CreateBinType(BinType, false, true, false, false)
        else
            BinType.Get(BinTypeBuffer);

        LibraryWarehouse.CreateZone(Zone, '', Location.Code, BinType.Code, '', '', 0, false);

        CreatedZones.Add('Shipment', Zone.Code);

        Clear(BinTypeBuffer);
        Clear(BinType);
        Clear(Zone);

        // Adjustment Bin
        BinTypeBuffer := LibraryWarehouse.SelectBinType(false, false, false, false);

        if BinTypeBuffer = '' then
            LibraryWarehouse.CreateBinType(BinType, false, false, false, false)
        else
            BinType.Get(BinTypeBuffer);

        LibraryWarehouse.CreateZone(Zone, '', Location.Code, BinType.Code, '', '', 0, false);

        CreatedZones.Add('Adjustment', Zone.Code);

        Clear(BinType);
        Clear(Zone);
    end;

    local procedure CreateAndSetBins(var Location: Record Location; LocationZones: Dictionary of [Code[10], Code[10]])
    var
        Bin: Record Bin;
        Zone: Record Zone;
    begin
        // Receipt Bin
        Zone.Get(Location.Code, LocationZones.Get('Receipt'));
        LibraryWarehouse.CreateBin(Bin, Location.Code, CreateRandomBinCode(), Zone.Code, Zone."Bin Type Code");
        Location.Validate("Receipt Bin Code", Bin.Code);

        Clear(Bin);

        // Shipment Bin
        Zone.Get(Location.Code, LocationZones.Get('Shipment'));
        LibraryWarehouse.CreateBin(Bin, Location.Code, CreateRandomBinCode(), Zone.Code, Zone."Bin Type Code");
        Location.Validate("Shipment Bin Code", Bin.Code);

        Clear(Bin);

        // Adjustment Bin
        Zone.Get(Location.Code, LocationZones.Get('Adjustment'));
        LibraryWarehouse.CreateBin(Bin, Location.Code, CreateRandomBinCode(), Zone.Code, Zone."Bin Type Code");
        Location.Validate("Adjustment Bin Code", Bin.Code);

        Clear(Bin);
    end;

    procedure CreatePickingBin(LocationCode: Code[10]): Record Bin
    var
        Zone: Record Zone;
    begin
        if CreatedZones.ContainsKey('Picking') then
            Zone.Get(LocationCode, CreatedZones.Get('Picking'))
        else begin
            Zone.Reset();
            Zone.SetRange("Location Code", LocationCode);
            Zone.SetRange("Bin Type Code", LibraryWarehouse.SelectBinType(false, false, true, true));
            Zone.FindFirst();
        end;
        exit(CreatePickingBin(LocationCode, Zone));
    end;

    procedure CreatePickingBin(LocationCode: Code[10]; Zone: Record Zone): Record Bin
    var
        Bin: Record Bin;
    begin
        LibraryWarehouse.CreateBin(Bin, LocationCode, CreateRandomBinCode(), Zone.Code, Zone."Bin Type Code");
        exit(Bin);
    end;

    procedure CreateRandomBinCode(): Code[20]
    var
        BETFNBEWarehouseSetup: Record "BET FN BE Warehouse Setup";
        BinCodeBuffer: Code[20];
    begin
        BETFNBEWarehouseSetup.Get();
        BinCodeBuffer := CopyStr(LibraryRandom.RandText(BETFNBEWarehouseSetup."Field Length Bin Level 1"
                                                + BETFNBEWarehouseSetup."Field Length Bin Level 2"
                                                + BETFNBEWarehouseSetup."Field Length Bin Level 3"
                                                + BETFNBEWarehouseSetup."Field Length Bin Level 4"
                                                + BETFNBEWarehouseSetup."Field Length Bin Level 5"
                                                + BETFNBEWarehouseSetup."Field Length Bin Level 6"), 1, MaxStrLen(BinCodeBuffer));
        exit(BinCodeBuffer);
    end;

    #endregion Setup Test Data

    #region MDE Processing Helper

    procedure ProcessPutAway(PostedWhseReceiptHeader: Record "Posted Whse. Receipt Header"; TargetBinCode: Code[20])
    var
        PostedWhseReceiptLine: Record "Posted Whse. Receipt Line";
        TempBETFNMDEProcess: Record "BET FN MDE Process" temporary;
    begin
        InitializeMDEPutAway(PostedWhseReceiptHeader."Location Code", TempBETFNMDEProcess);

        PostedWhseReceiptLine.Reset();
        PostedWhseReceiptLine.SetRange("No.", PostedWhseReceiptHeader."No.");
        PostedWhseReceiptLine.FindSet(false);

        repeat
            ProcessPutAway(PostedWhseReceiptLine, TempBETFNMDEProcess, TargetBinCode);
        until PostedWhseReceiptLine.Next() = 0;
    end;

    procedure ProcessPutAway(PostedWhseReceiptLine: Record "Posted Whse. Receipt Line"; var TempBETFNMDEProcess: Record "BET FN MDE Process" temporary; TargetBinCode: Code[20])
    var
        I: Integer;
    begin
        PutAwayIsInitialized := PostedWhseReceiptLine."Location Code" = TempBETFNMDEProcess."Location Code";
        InitializeMDEPutAway(PostedWhseReceiptLine."Location Code", TempBETFNMDEProcess);

        for I := 1 to PostedWhseReceiptLine.Quantity do begin
            Commit();
            BETFNMDEPutAwayMgt.HandleScanFieldValidate(TempBETFNMDEProcess, PostedWhseReceiptLine."BET FN GTIN Code", ErrorText);
            if ErrorText <> '' then
                Error(ErrorText);
            Commit();
            BETFNMDEPutAwayMgt.HandleScanFieldValidate(TempBETFNMDEProcess, TargetBinCode, ErrorText);
            if ErrorText <> '' then
                Error(ErrorText);
        end;
    end;

    procedure ProcessMDEPickingSingleOrder(WarehouseActivityHeader: Record "Warehouse Activity Header")
    var
        WarehouseActivityLine: Record "Warehouse Activity Line";
        TempWarehouseActivityLine: Record "Warehouse Activity Line" temporary;
        TempBETFNMDEProcess: Record "BET FN MDE Process" temporary;
        PickPackNo: Code[5];
    begin
        Clear(TempBETFNMDEProcess);

        InitiMDESingleOrderPicking(WarehouseActivityHeader, WarehouseActivityLine, TempBETFNMDEProcess);
        PickPackNo := GetPickingPackageCode();

        BETFNMDEPickWhseMgt.GetNextWhseActivityLineForPicking(TempBETFNMDEProcess, TempWarehouseActivityLine);
        ScanValueSingleOrderPicking(TempBETFNMDEProcess, WarehouseActivityHeader, WarehouseActivityLine, PickPackNo);

        repeat
            case true of
                TempBETFNMDEProcess."Bin Code" = '':
                    ScanValueSingleOrderPicking(TempBETFNMDEProcess, WarehouseActivityHeader, WarehouseActivityLine, TempWarehouseActivityLine."Bin Code");
                else
                    ScanValueSingleOrderPicking(TempBETFNMDEProcess, WarehouseActivityHeader, WarehouseActivityLine, TempWarehouseActivityLine."BET FN GTIN Code");
            end;

            if (not TempBETFNMDEProcess."Picking Complete") then
                BETFNMDEPickWhseMgt.GetNextWhseActivityLineForPicking(TempBETFNMDEProcess, TempWarehouseActivityLine);
        until TempBETFNMDEProcess."Picking Complete";


    end;
    #endregion MDE Processing Helper

    #region Initialize MDE Process
    procedure InitializeMDEPutAway(LocationCode: Code[10]; var TempBETFNMDEProcess: Record "BET FN MDE Process" temporary)
    var
        BETFNBEWarehouseSetup: Record "BET FN BE Warehouse Setup";
    begin
        if PutAwayIsInitialized then
            exit;

        BETFNBEWarehouseSetup.Get();
        BETFNBEWarehouseSetup."MDE Disable Sound Feedback" := true;
        BETFNBEWarehouseSetup.Modify();

        TempBETFNMDEProcess."Location Code" := LocationCode;
        BETFNMDEPutAwayMgt.InitMDEProcessForPutAwayFromReceipt(TempBETFNMDEProcess);

        Clear(ErrorText);

        PutAwayIsInitialized := true;
    end;

    procedure InitiMDESingleOrderPicking(var WarehouseActivityHeader: Record "Warehouse Activity Header"; var WarehouseActivityLine: Record "Warehouse Activity Line"; var TempBETFNMDEProcess: Record "BET FN MDE Process" temporary)
    begin
        WarehouseActivityHeader.Validate("Assigned User ID", UserId);
        WarehouseActivityHeader.Modify();

        if not BETFNMDEPickWhseMgt.GetWarehouseActivityLine(WarehouseActivityHeader, WarehouseActivityLine, ErrorText) then
            error(ErrorText);

        BETFNMDEPickWhseMgt.InitMDEProcessFromPick(TempBETFNMDEProcess, WarehouseActivityHeader, WarehouseActivityLine."Whse. Document No.");

    end;

    #endregion Initialize MDE Process

    #region Getter / Setter

    procedure GetCreatedZones(): Dictionary of [Code[10], Code[10]]
    begin
        exit(CreatedZones);
    end;

    #endregion Getter / Setter

    #region Picking Helper
    procedure CreatePickingDoc(WarehouseShipmentHeader: Record "Warehouse Shipment Header"): Record "Warehouse Activity Header"
    var
        WarehouseShipmentLine: Record "Warehouse Shipment Line";
        WhseShipmentCreatePick: Report "Whse.-Shipment - Create Pick";
    begin
        WarehouseShipmentHeader.TestField(Status, WarehouseShipmentHeader.Status::Released);
        WarehouseShipmentLine.Reset();
        WarehouseShipmentLine.SetRange("No.", WarehouseShipmentHeader."No.");
        WarehouseShipmentLine.SetFilter(Quantity, '>0');
        WarehouseShipmentLine.SetRange("Completely Picked", false);
        if WarehouseShipmentLine.Find('-') then begin
            WhseShipmentCreatePick.Initialize('', "Whse. Activity Sorting Method"::"Bin Ranking", false, true, false);
            WhseShipmentCreatePick.SetWhseShipmentLine(WarehouseShipmentLine, WarehouseShipmentHeader);
            WhseShipmentCreatePick.SetHideValidationDialog(true);
            WhseShipmentCreatePick.UseRequestPage(false);
            WhseShipmentCreatePick.RunModal();
            WhseShipmentCreatePick.GetResultMessage();
            Clear(WhseShipmentCreatePick);
        end;

        exit(GetLastPickDoc(WarehouseShipmentHeader));
    end;

    procedure GetLastPickDoc(var WarehouseShipmentHeader: Record "Warehouse Shipment Header") WarehouseActivityHeader: Record "Warehouse Activity Header"
    var
        WarehouseActivityLine: Record "Warehouse Activity Line";
    begin
        WarehouseActivityLine.Reset();
        WarehouseActivityLine.SetCurrentKey("Activity Type", "No.", "Whse. Document Type", "Whse. Document No.", "Whse. Document Line No.");

        WarehouseActivityLine.SetRange("Activity Type", "Warehouse Activity Type"::Pick);
        WarehouseActivityLine.SetRange("Whse. Document Type", "Warehouse ACtivity Document Type"::Shipment);
        WarehouseActivityLine.SetRange("Whse. Document No.", WarehouseShipmentHeader."No.");

        if WarehouseActivityLine.FindLast() then
            WarehouseActivityHeader.Get(WarehouseActivityLine."Activity Type", WarehouseActivityLine."No.")
        else
            Clear(WarehouseActivityHeader);

        exit(WarehouseActivityHeader);

    end;

    procedure GetPickingPackageCode(): Code[5]
    var
        PickPackBuffer: Code[5];
    begin
        PickPackBuffer := 'PAK' + Format(LibraryRandom.RandIntInRange(0, 99));
        exit(PickPackBuffer);
    end;

    local procedure ScanValueSingleOrderPicking(var TempBETFNMDEProcess: Record "BET FN MDE Process" temporary; var WarehouseActivityHeader: Record "Warehouse Activity Header"; var WarehouseActivityLine: Record "Warehouse Activity Line"; Value: Text[50])
    begin
        if not BETFNMDEPickWhseMgt.HandleScanFieldValidatePickWhseActivity(TempBETFNMDEProcess
                                                                        , WarehouseActivityHeader
                                                                        , WarehouseActivityLine
                                                                        , Value
                                                                        , ErrorText)
        then
            Error(ErrorText);

        Commit();
    end;
    #endregion Picking Helper

    #region Setups
    procedure MDESingleOrderPickingSetup()
    var
        BETFNBEWarehouseSetup: Record "BET FN BE Warehouse Setup";
    begin
        // No Multi Order Picking in Single Order Picking Test!!
        BETFNBEWarehouseSetup.Get();
        BETFNBEWarehouseSetup."Mulit Order Max.No.Of.Pos.Whse" := 0;
        BETFNBEWarehouseSetup."Mulit Order Max.No.Of.Qty.Whse" := 0;
        BETFNBEWarehouseSetup.Modify();
    end;
    #endregion Setups
}