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
codeunit 92047 MDEScenario
{
    Access = Public;

    var
        BinMandatoryMDELocation: Record Location;
        WarehouseHelperLib: Codeunit "WarehouseHelper";
        BETFNMDEPickWhseMgt: Codeunit "BET FN MDE Pick Whse Mgt";
        PutAwayIsInitialized: Boolean;
        CreatedZones: Dictionary of [Code[10], Code[10]];
        BinMandatoryMDELocationInitialized: Boolean;

    #region Setup Test Data 

    procedure GetBinMandatoryLocationForMDE(): Record Location
    var
        Location: Record Location;
    begin
        if BinMandatoryMDELocationInitialized then
            exit(BinMandatoryMDELocation);

        WarehouseHelperLib.SetupBinMandatoryMDELocation(Location, CreatedZones);
        BinMandatoryMDELocation.Get(Location.Code);
        BinMandatoryMDELocationInitialized := true;
        exit(Location);
    end;

    procedure CreatePickingBin(LocationCode: Code[10]): Record Bin
    begin
        exit(WarehouseHelperLib.CreateMDEPickingBin(LocationCode, CreatedZones));
    end;

    procedure CreatePickingBin(LocationCode: Code[10]; Zone: Record Zone): Record Bin
    begin
        exit(WarehouseHelperLib.CreateMDEPickingBin(LocationCode, Zone));
    end;

    procedure CreateRandomBinCode(): Code[20]
    begin
        exit(WarehouseHelperLib.CreateMDERandomBinCode());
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
            WarehouseHelperLib.ScanPutAwayValueOrError(TempBETFNMDEProcess, PostedWhseReceiptLine."BET FN GTIN Code", true);
            WarehouseHelperLib.ScanPutAwayValueOrError(TempBETFNMDEProcess, TargetBinCode, true);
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

        WarehouseHelperLib.InitiMDESingleOrderPickingProcess(WarehouseActivityHeader, WarehouseActivityLine, TempBETFNMDEProcess);
        PickPackNo := GetPickingPackageCode();

        BETFNMDEPickWhseMgt.GetNextWhseActivityLineForPicking(TempBETFNMDEProcess, TempWarehouseActivityLine);
        WarehouseHelperLib.ScanValueSingleOrderPicking(TempBETFNMDEProcess, WarehouseActivityHeader, WarehouseActivityLine, PickPackNo, true);

        repeat
            case true of
                TempBETFNMDEProcess."Bin Code" = '':
                    WarehouseHelperLib.ScanValueSingleOrderPicking(TempBETFNMDEProcess, WarehouseActivityHeader, WarehouseActivityLine, TempWarehouseActivityLine."Bin Code", true);
                else
                    WarehouseHelperLib.ScanValueSingleOrderPicking(TempBETFNMDEProcess, WarehouseActivityHeader, WarehouseActivityLine, TempWarehouseActivityLine."BET FN GTIN Code", true);
            end;

            if (not TempBETFNMDEProcess."Picking Complete") then
                BETFNMDEPickWhseMgt.GetNextWhseActivityLineForPicking(TempBETFNMDEProcess, TempWarehouseActivityLine);
        until TempBETFNMDEProcess."Picking Complete";


    end;
    #endregion MDE Processing Helper

    #region Initialize MDE Process
    procedure InitializeMDEPutAway(LocationCode: Code[10]; var TempBETFNMDEProcess: Record "BET FN MDE Process" temporary)
    begin
        if PutAwayIsInitialized then
            exit;

        WarehouseHelperLib.InitMDEPutAwayProcess(LocationCode, TempBETFNMDEProcess);

        PutAwayIsInitialized := true;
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
    begin
        exit(WarehouseHelperLib.CreatePickingDoc(WarehouseShipmentHeader));
    end;

    procedure GetLastPickDoc(var WarehouseShipmentHeader: Record "Warehouse Shipment Header") WarehouseActivityHeader: Record "Warehouse Activity Header"
    begin
        exit(WarehouseHelperLib.GetLastPickDocFromShipment(WarehouseShipmentHeader));
    end;

    procedure GetPickingPackageCode(): Code[5]
    begin
        exit(WarehouseHelperLib.GetPickingPackageCode());
    end;
    #endregion Picking Helper

    #region Setups
    procedure MDESingleOrderPickingSetup()
    begin
        WarehouseHelperLib.SetupMDESingleOrderPickingLimits();
    end;
    #endregion Setups
}
