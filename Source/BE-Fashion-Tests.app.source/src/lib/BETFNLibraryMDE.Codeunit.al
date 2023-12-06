codeunit 92047 "BET FN Library MDE"
{
    var
        LibraryWarehouse: Codeunit "Library - Warehouse";
        LibraryRandom: Codeunit "Library - Random";
        BETFNMDEPutAwayMgt: Codeunit "BET FN MDE Put Away Mgt";
        PutAwayIsInitialized: Boolean;
        CreatedZones: Dictionary of [Code[10], Code[20]];
        ErrorText: Text;

    #region Setup Test Data 

    procedure GetBinMandatoryLocationForMDE(): Record Location
    var
        Location: Record Location;
    begin
        LibraryWarehouse.CreateLocationWMS(Location, true, false, false, true, true);
        Location."Directed Put-away and Pick" := true;
        Location.Modify();

        CreateZonesForMDELocation(Location);
        CreateAndSetBins(Location, CreatedZones);

        Location.Modify();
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

    local procedure CreateAndSetBins(var Location: Record Location; LocationZones: Dictionary of [Code[10], Code[20]])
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
        Zone.Get(LocationCode, CreatedZones.Get('Picking'));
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
            BETFNMDEPutAwayMgt.HandleScanFieldValidate(TempBETFNMDEProcess, PostedWhseReceiptLine."BET FN EAN Code", ErrorText);
            if ErrorText <> '' then
                Error(ErrorText);
            Commit();
            BETFNMDEPutAwayMgt.HandleScanFieldValidate(TempBETFNMDEProcess, TargetBinCode, ErrorText);
            if ErrorText <> '' then
                Error(ErrorText);
        end;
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

    #endregion Initialize MDE Process

    #region Getter / Setter

    procedure GetCreatedZones(): Dictionary of [Code[10], Code[20]]
    begin
        exit(CreatedZones);
    end;

    #endregion Getter / Setter
}