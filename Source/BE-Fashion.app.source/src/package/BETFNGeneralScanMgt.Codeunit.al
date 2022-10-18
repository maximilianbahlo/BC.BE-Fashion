/// <summary>
/// [package]
/// Modules: 
/// </summary>
codeunit 5407507 "BET FN General Scan Mgt"
{
    // Fashion Scan
    // 
    // BEDAV USC 04.11.15 Anpassung an neues Farbdatenmodell


    trigger OnRun()
    begin
    end;

    var
        IsManualPackage_G: Boolean;
        ShippingUnit_G: Code[20];
        WarehouseActivityNo_G: Code[20];

    procedure CreatePackageHeader(WhsShipHeader_PT: Record "Warehouse Shipment Header"; PackageNo_P: Code[20]): Code[20]
    var
        PackageHeader_LT: Record "BET FN Package Header";
    begin
        //WhsShipHeader_PT.TestField(Status,WhsShipHeader_PT.Status::Released);

        PackageHeader_LT.LockTable();
        PackageHeader_LT.Init();
        if PackageNo_P <> '' then
            PackageHeader_LT."No." := PackageNo_P
        else
            PackageHeader_LT."No." := '';
        PackageHeader_LT.Validate("Shipment No.", WhsShipHeader_PT."No.");
        if ShippingUnit_G <> '' then
            PackageHeader_LT.Validate("Shipping Unit", ShippingUnit_G);
        // beterna SFI 16.04.20...
        if WarehouseActivityNo_G <> '' then
            PackageHeader_LT."Warehouse Activity No." := WarehouseActivityNo_G;
        // ... beterna SFI 16.04.20
        FillAddionalFieldsPackageHeader(PackageHeader_LT, WhsShipHeader_PT."No.");
        PackageHeader_LT.Insert(true);

        exit(PackageHeader_LT."No.");
    end;

    procedure FillAddionalFieldsPackageHeader(var PackageHeader_PT: Record "BET FN Package Header"; WhsShipmentNo_P: Code[20])
    var
        WarehouseShipmentHeader_LT: Record "Warehouse Shipment Header";
    begin
        WarehouseShipmentHeader_LT.Get(WhsShipmentNo_P);

        PackageHeader_PT."Shipment Date" := WarehouseShipmentHeader_LT."Shipment Date";
        PackageHeader_PT."Ship-to Code" := WarehouseShipmentHeader_LT."BET FN Ship To Code";
        PackageHeader_PT."Ship-to Name" := WarehouseShipmentHeader_LT."BET FN Ship To Name";
        PackageHeader_PT."Ship-to Name 2" := WarehouseShipmentHeader_LT."BET FN Ship To Name 2";
        PackageHeader_PT."Ship-to Address" := WarehouseShipmentHeader_LT."BET FN Ship To Address";
        PackageHeader_PT."Ship-to Address 2" := WarehouseShipmentHeader_LT."BET FN Ship To Address 2";
        PackageHeader_PT."Ship-to City" := WarehouseShipmentHeader_LT."BET FN Ship To City";
        PackageHeader_PT."Ship-to Contact" := WarehouseShipmentHeader_LT."BET FN Ship To Contact";
        PackageHeader_PT."Ship-to Post Code" := WarehouseShipmentHeader_LT."BET FN Ship To Posting Code";
        PackageHeader_PT."Ship-to County" := WarehouseShipmentHeader_LT."BET FN Ship To County";
        PackageHeader_PT."Ship-to Country/Region Code" := WarehouseShipmentHeader_LT."BET FN Ship To Cntry Rgn Code";
        PackageHeader_PT."Destination No." := WarehouseShipmentHeader_LT."BET FN Destination No";
        PackageHeader_PT."Shipping Agent Code" := WarehouseShipmentHeader_LT."Shipping Agent Code";
        PackageHeader_PT."Shipping Agent Service Code" := WarehouseShipmentHeader_LT."Shipping Agent Service Code";
        PackageHeader_PT."Manual Package" := IsManualPackage_G;

        PackageHeader_PT."BET FN Receiving Location Code" := WarehouseShipmentHeader_LT."BET FN Receiving Location Code";
        PackageHeader_PT."BET FN Receiving Name" := WarehouseShipmentHeader_LT."BET FN Receiving Name";
        PackageHeader_PT."BET FN Receiving Name 2" := WarehouseShipmentHeader_LT."BET FN Receiving Name 2";
        PackageHeader_PT."BET FN Receiving Address" := WarehouseShipmentHeader_LT."BET FN Receiving Address";
        PackageHeader_PT."BET FN Receiving Address 2" := WarehouseShipmentHeader_LT."BET FN Receiving Address 2";
        PackageHeader_PT."BET FN Receiving City" := WarehouseShipmentHeader_LT."BET FN Receiving City";
        PackageHeader_PT."BET FN Receiving Contact" := WarehouseShipmentHeader_LT."BET FN Receiving Contact";
        PackageHeader_PT."BET FN Receiving Post Code" := WarehouseShipmentHeader_LT."BET FN Receiving Post Code";
        PackageHeader_PT."BET FN Receiving County" := WarehouseShipmentHeader_LT."BET FN Receiving County";
        PackageHeader_PT."BET FN Rec. Country/Region" := WarehouseShipmentHeader_LT."BET FN Rec. Country/Region";

        OnAfterFillAddionalFieldsPackageHeader(WarehouseShipmentHeader_LT, PackageHeader_PT);
    end;

    procedure ScannEANToPackage(PackageHeader_PT: Record "BET FN Package Header"; EAN_P: Code[20]; Quantity_P: Decimal)
    var
        EAN_LT: Record "BET FN EAN";
        WhsShipHeader_LT: Record "Warehouse Shipment Header";
        WhsShipLine_LT: Record "Warehouse Shipment Line";
        MaxQtyForWhsShipLine_L: Decimal;
        DecimalBuffer_L: Decimal;
        EanDoesNotExistErr: Label 'EAN %1 does not exist.', Comment = '%1';
        WhsShipmentDoesNotExistErr: Label 'Whs.Shipment %1 does not exist.', Comment = '%1';
        EanDoesNotExistInWhsShipmentErr: Label 'EAN %1 does not exist in whs. shipment %2.', Comment = '%1 %2';
        QuantityLessThanOneErr: Label 'Quantity is less than 1.', Comment = '%1';
        ScanValueTooHighErr: Label 'Scannmenge um %1 Einheiten zu hoch.', Comment = '%1';
    begin
        PackageHeader_PT.TestField("No.");
        PackageHeader_PT.TestField("Shipment No.");

        if Quantity_P <= 0 then
            Error(QuantityLessThanOneErr);

        EAN_LT.Reset();
        if not EAN_LT.Get(EAN_P) then
            Error(EanDoesNotExistErr, EAN_P);

        EAN_LT.TestField("Item No.");
        EAN_LT.TestField("Variant Code");
        EAN_LT.TestField("Size Run");
        EAN_LT.TestField(Size);
        EAN_LT.TestField("Colour Code");  // BEDAV USC 04.11.15

        WhsShipHeader_LT.Reset();
        if not WhsShipHeader_LT.Get(PackageHeader_PT."Shipment No.") then
            Error(WhsShipmentDoesNotExistErr, PackageHeader_PT."Shipment No.");

        //WhsShipHeader_LT.TestField(Status,WhsShipHeader_LT.Status::Released);

        DecimalBuffer_L := Quantity_P;

        WhsShipLine_LT.Reset();
        WhsShipLine_LT.SetRange("No.", WhsShipHeader_LT."No.");
        WhsShipLine_LT.SetRange("Item No.", EAN_LT."Item No.");
        WhsShipLine_LT.SetRange("Variant Code", EAN_LT."Variant Code");
        WhsShipLine_LT.LockTable();
        if WhsShipLine_LT.Find('-') then begin
            repeat
                //ACHTUNG: doppelte Varianten in Beleg prüfen!!!
                WhsShipLine_LT.CalcFields("BET FN Quantity In Package");
                MaxQtyForWhsShipLine_L := WhsShipLine_LT."Qty. Outstanding (Base)" - WhsShipLine_LT."BET FN Quantity In Package";

                if MaxQtyForWhsShipLine_L > 0 then begin
                    if MaxQtyForWhsShipLine_L >= DecimalBuffer_L then begin
                        CreatePackageLine(PackageHeader_PT, WhsShipLine_LT, EAN_LT, DecimalBuffer_L);
                        DecimalBuffer_L := 0;
                    end else begin
                        //Scannmenge aufteilen
                        CreatePackageLine(PackageHeader_PT, WhsShipLine_LT, EAN_LT, MaxQtyForWhsShipLine_L);
                        DecimalBuffer_L := DecimalBuffer_L - MaxQtyForWhsShipLine_L;
                    end;
                end;
            until (WhsShipLine_LT.Next() = 0) or (DecimalBuffer_L = 0);

            if DecimalBuffer_L > 0 then
                Error(ScanValueTooHighErr, DecimalBuffer_L);

        end else begin
            Error(EanDoesNotExistInWhsShipmentErr, EAN_P, PackageHeader_PT."Shipment No.");
        end;
    end;

    procedure ScannEANRetourePackage(PackageHeader_PT: Record "BET FN Package Header"; EAN_P: Code[20]; Quantity_P: Decimal)
    var
        EAN_LT: Record "BET FN EAN";
        WhsShipHeader_LT: Record "Warehouse Shipment Header";
        PackageLine_LT: Record "BET FN Package Line";
        MaxQtyForWhsShipLine_L: Decimal;
        DecimalBuffer_L: Decimal;
        EANDoesNotExistErr: Label 'EAN %1 does not exits.', Comment = '%1';
        WHSShipmentDoesNotExistErr: Label 'Whs.Shipment %1 does not exits.', Comment = '%1';
        EANDoesNotExistInWHSShipmentErr: Label 'EAN %1 does not exits in whs. shipment %2.', Comment = '%1 %2';
        QuantityZeroErr: Label 'Quantity is less than 1.';
        ScanQtyTooHighErr: Label 'Scannmenge um %1 Einheiten zu hoch.', Comment = '%1';
    begin
        PackageHeader_PT.TestField("No.");
        PackageHeader_PT.TestField("Shipment No.");

        if Quantity_P <= 0 then
            Error(QuantityZeroErr);

        EAN_LT.Reset();
        if not EAN_LT.Get(EAN_P) then
            Error(EANDoesNotExistErr, EAN_P);

        EAN_LT.TestField("Item No.");
        EAN_LT.TestField("Variant Code");
        EAN_LT.TestField("Size Run");
        EAN_LT.TestField(Size);
        EAN_LT.TestField("Colour Code");  // BEDAV USC 04.11.15

        WhsShipHeader_LT.Reset();
        if not WhsShipHeader_LT.Get(PackageHeader_PT."Shipment No.") then
            Error(WHSShipmentDoesNotExistErr, PackageHeader_PT."Shipment No.");

        //WhsShipHeader_LT.TestField(Status,WhsShipHeader_LT.Status::Released);

        DecimalBuffer_L := Quantity_P;

        PackageLine_LT.Reset();
        PackageLine_LT.SetRange("Document No.", PackageHeader_PT."No.");
        PackageLine_LT.SetRange("Item No.", EAN_LT."Item No.");
        PackageLine_LT.SetRange("Variant Code", EAN_LT."Variant Code");
        PackageLine_LT.SetRange("Size Run", EAN_LT."Size Run");
        PackageLine_LT.SetRange(Size, EAN_LT.Size);
        PackageLine_LT.SetRange(Colour, EAN_LT."Colour Code");  // BEDAV USC 04.11.15
        PackageLine_LT.LockTable();
        if PackageLine_LT.FindSet(true, false) then begin
            repeat
                MaxQtyForWhsShipLine_L := PackageLine_LT.Quantity;

                if MaxQtyForWhsShipLine_L > 0 then begin
                    if MaxQtyForWhsShipLine_L > DecimalBuffer_L then begin
                        PackageLine_LT.Quantity := PackageLine_LT.Quantity - DecimalBuffer_L;
                        PackageLine_LT.Modify();
                        DecimalBuffer_L := 0;
                    end else begin
                        //Scannmenge aufteilen
                        DecimalBuffer_L := DecimalBuffer_L - MaxQtyForWhsShipLine_L;
                        PackageLine_LT.Delete(true);
                    end;
                end;
            until (PackageLine_LT.Next() = 0) or (DecimalBuffer_L = 0);

            if DecimalBuffer_L > 0 then
                Error(ScanQtyTooHighErr, DecimalBuffer_L);

        end else begin
            Error(EANDoesNotExistInWHSShipmentErr, EAN_P, PackageHeader_PT."No.");
        end;
    end;

    procedure CreatePackageLine(PackageHeader_PT: Record "BET FN Package Header"; WhsShipLine_PT: Record "Warehouse Shipment Line"; EAN_PT: Record "BET FN EAN"; Quantity_P: Decimal)
    var
        PackageLine_LT: Record "BET FN Package Line";
        WhsShipHeader_LT: Record "Warehouse Shipment Header";
        NextLineNo_L: Integer;
    begin
        WhsShipHeader_LT.Get(PackageHeader_PT."Shipment No.");
        PackageLine_LT.Reset();
        PackageLine_LT.SetRange("Document No.", PackageHeader_PT."No.");
        PackageLine_LT.LockTable();
        if PackageLine_LT.FindLast() then
            NextLineNo_L := PackageLine_LT."Line No.";

        PackageLine_LT.Init();
        PackageLine_LT."Document No." := PackageHeader_PT."No.";
        PackageLine_LT."Line No." := NextLineNo_L + 10000;
        PackageLine_LT.Insert(true);

        PackageLine_LT."Shipment No." := WhsShipLine_PT."No.";
        PackageLine_LT."Shipment Line No." := WhsShipLine_PT."Line No.";
        PackageLine_LT."EAN-Code" := EAN_PT.Code;
        PackageLine_LT."Item No." := WhsShipLine_PT."Item No.";
        PackageLine_LT."Item No. 2" := WhsShipLine_PT."BET FN Item No 2";
        PackageLine_LT."Size Run" := WhsShipLine_PT."BET FN Size Run";
        PackageLine_LT.Colour := WhsShipLine_PT."BET FN Colour";
        PackageLine_LT.Size := WhsShipLine_PT."BET FN Size";
        PackageLine_LT."Variant Code" := WhsShipLine_PT."Variant Code";
        PackageLine_LT."Sequence Size" := WhsShipLine_PT."BET FN Size Sequence";
        PackageLine_LT.Quantity := Quantity_P;
        PackageLine_LT."Source Type" := WhsShipLine_PT."Source Type";
        PackageLine_LT."Source Subtype" := WhsShipLine_PT."Source Subtype";
        PackageLine_LT."Source No." := WhsShipLine_PT."Source No.";
        PackageLine_LT."Source Line No." := WhsShipLine_PT."Source Line No.";
        PackageLine_LT."Source Document" := WhsShipLine_PT."Source Document";
        PackageLine_LT."Manual Packageline" := IsManualPackage_G;
        PackageLine_LT."Location Code" := WhsShipLine_PT."Location Code";

        PackageLine_LT.Modify();
    end;

    procedure GetCustNoForWhsShip(WhsShipHeader_PT: Record "Warehouse Shipment Header"; var CustNo_P: Code[20]; var InCompany_P: Text[30])
    var
        SalesHeader_LT: Record "Sales Header";
    begin
        SalesHeader_LT.Get(WhsShipHeader_PT."BET FN Source Subtype", WhsShipHeader_PT."BET FN Source No");
        //if SalesHeader_LT."IC Sales Source No." = '' then begin
        CustNo_P := SalesHeader_LT."Sell-to Customer No.";
        InCompany_P := CompanyName();
        /*
        end else begin
          SalesHeader_LT.TestField("IC Source Company");
          Clear(SalesHeaderIC_LT);
          SalesHeaderIC_LT.ChangeCompany(SalesHeader_LT."IC Source Company");
          SalesHeaderIC_LT.Get(SalesHeader_LT."IC Source Subtype",SalesHeader_LT."IC Sales Source No.");
          CustNo_P := SalesHeaderIC_LT."Sell-to Customer No.";
          InCompany_P := SalesHeader_LT."IC Source Company";
        end;
         */

    end;

    procedure ReleasePackage(var PackageHeader_PT: Record "BET FN Package Header")
    var
        WhsShipHead_LT: Record "Warehouse Shipment Header";
        WhsShipLine_LT: Record "Warehouse Shipment Line";
        PackageLine_LT: Record "BET FN Package Line";
    begin
        PackageLine_LT.Reset();
        PackageLine_LT.SetRange("Document No.", PackageHeader_PT."No.");
        PackageLine_LT.Find('-');
        repeat
            WhsShipHead_LT.Get(PackageLine_LT."Shipment No.");
            WhsShipHead_LT.TestField(WhsShipHead_LT.Status, WhsShipHead_LT.Status::Released);

            WhsShipLine_LT.LockTable();
            WhsShipLine_LT.Get(PackageLine_LT."Shipment No.", PackageLine_LT."Shipment Line No.");
            WhsShipLine_LT.Validate("Qty. to Ship", WhsShipLine_LT."Qty. to Ship" + PackageLine_LT.Quantity);
            WhsShipLine_LT.Modify();
        until PackageLine_LT.Next() = 0;
    end;

    procedure ArchivePackage(PackageHeader_PT: Record "BET FN Package Header")
    var
        PackageLine_LT: Record "BET FN Package Line";
        PackageLineArchive_LT: Record "BET FN Package Line Archive";
        PackageHeaderArchiv_LT: Record "BET FN Package Header Archive";
    begin
        PackageLine_LT.Reset();
        PackageLine_LT.SetRange("Document No.", PackageHeader_PT."No.");
        if PackageLine_LT.Find('-') then begin
            repeat
                PackageLineArchive_LT.Init();
                PackageLineArchive_LT.TransferFields(PackageLine_LT);

                PackageLineArchive_LT."Archived at Time" := Time();
                PackageLineArchive_LT."Archived at Date" := WorkDate();
                PackageLineArchive_LT."Archived from user" := UserId();
                PackageLineArchive_LT.Insert();

                PackageLine_LT.Delete(true);
            until PackageLine_LT.Next() = 0;
        end;

        PackageHeaderArchiv_LT.Init();
        PackageHeaderArchiv_LT.TransferFields(PackageHeader_PT);
        PackageHeaderArchiv_LT."Archived at Time" := Time();
        PackageHeaderArchiv_LT."Archived at Date" := WorkDate();
        PackageHeaderArchiv_LT."Archived from user" := UserId();
        PackageHeaderArchiv_LT.Insert();

        PackageHeader_PT.Delete(true);
    end;

    procedure PropposalQtyManualPackage(WarehouseShipmentHeader_PT: Record "Warehouse Shipment Header"; AskConfirm_P: Boolean)
    var
        WarehouseShipmentLine_LT: Record "Warehouse Shipment Line";
        DialogMgt_LC: Codeunit "BET FN Dialog Mgt";
        ProposalManualPackageTxt: Label 'Proposal manual package';
        ProposeNotPickedQtyQst: Label 'Would you like to propose the not picked qty. for a manual package for whs. shipment %1?', Comment = '%1';
    begin
        if AskConfirm_P then begin
            if not Confirm(StrSubstNo(ProposeNotPickedQtyQst, WarehouseShipmentHeader_PT."No.")) then
                exit;
        end;
        WarehouseShipmentLine_LT.Reset();
        WarehouseShipmentLine_LT.SetRange("No.", WarehouseShipmentHeader_PT."No.");
        if WarehouseShipmentLine_LT.FindSet(true, false) then begin
            DialogMgt_LC.OpenDialog(WarehouseShipmentLine_LT.Count(), ProposalManualPackageTxt);
            repeat
                DialogMgt_LC.UpdateDialog(1);
                WarehouseShipmentLine_LT.CalcFields("BET FN Quantity In Package");
                WarehouseShipmentLine_LT.Validate("BET FN Quantity For Manual Pkg", WarehouseShipmentLine_LT."Qty. Outstanding" - WarehouseShipmentLine_LT."BET FN Quantity In Package");
                WarehouseShipmentLine_LT.Modify();
            until WarehouseShipmentLine_LT.Next() = 0;
            DialogMgt_LC.CloseDialog();
        end;
    end;

    procedure CheckQtyManualPackage(WarehouseShipmentLine_PT: Record "Warehouse Shipment Line")
    var
        MaxQuantityAllowedIsErr: Label 'Max. quantity allowed is %1.', Comment = '%1';
    begin
        WarehouseShipmentLine_PT.CalcFields("BET FN Quantity In Package");
        if WarehouseShipmentLine_PT."BET FN Quantity For Manual Pkg" > WarehouseShipmentLine_PT."Qty. Outstanding" - WarehouseShipmentLine_PT."BET FN Quantity In Package" then
            Error(MaxQuantityAllowedIsErr, WarehouseShipmentLine_PT."Qty. Outstanding" - WarehouseShipmentLine_PT."BET FN Quantity In Package");
    end;

    procedure CreateManualPackage(WarehouseShipmentHeader_PT: Record "Warehouse Shipment Header"; AskConfirm_P: Boolean; PrintPackageLabel_P: Boolean)
    var
        WarehouseShipmentLine_LT: Record "Warehouse Shipment Line";
        PackageHeader_LT: Record "BET FN Package Header";
        EAN_LT: Record "BET FN EAN";
        PackageNo_L: Code[20];
        PackageCreatedMsg: Label 'Package %1 created.', Comment = '%1';
        NoQuantitiesExistErr: Label 'No quantitites for manuel packages exists.';
        CreateManualPackageQst: Label 'Wouly you like to create a manual package for whs. shipment %1?', Comment = '%1';
    begin
        if AskConfirm_P then begin
            if not Confirm(StrSubstNo(CreateManualPackageQst, WarehouseShipmentHeader_PT."No.")) then
                exit;
        end;

        WarehouseShipmentLine_LT.Reset();
        WarehouseShipmentLine_LT.SetRange("No.", WarehouseShipmentHeader_PT."No.");
        WarehouseShipmentLine_LT.SetFilter("BET FN Quantity For Manual Pkg", '>%1', 0);
        if WarehouseShipmentLine_LT.FindSet(true, false) then begin

            IsManualPackage_G := true;
            PackageNo_L := CreatePackageHeader(WarehouseShipmentHeader_PT, '');
            PackageHeader_LT.Get(PackageNo_L);

            repeat
                WarehouseShipmentLine_LT.TestField("BET FN EAN Code");
                EAN_LT.Get(WarehouseShipmentLine_LT."BET FN EAN Code");

                CreatePackageLine(PackageHeader_LT, WarehouseShipmentLine_LT, EAN_LT, WarehouseShipmentLine_LT."BET FN Quantity For Manual Pkg");
                WarehouseShipmentLine_LT.Validate("BET FN Quantity For Manual Pkg", 0);
                WarehouseShipmentLine_LT.Modify();
            until WarehouseShipmentLine_LT.Next() = 0;
        end else
            Error(NoQuantitiesExistErr);

        if PrintPackageLabel_P then
            PackageHeader_LT.PrintDefaultLabel(PackageHeader_LT, false);

        Commit();
        if AskConfirm_P then
            Message(PackageCreatedMsg, PackageHeader_LT."No.");
    end;

    procedure UpdatePackageTypeOnPackage(var PackageHeader_PT: Record "BET FN Package Header")
    var
        ShippingUnit_LT: Record "BET FN Shipping Unit";
        CancelledFromUserErr: Label 'Canceled from user.';
    begin
        PackageHeader_PT.TestField("No.");

        ShippingUnit_LT.Reset();
        if not (Page.RunModal(0, ShippingUnit_LT) = Action::LookupOK) then
            Error(CancelledFromUserErr);

        if PackageHeader_PT."Shipping Unit" <> ShippingUnit_LT.Code then begin
            PackageHeader_PT.Validate("Shipping Unit", ShippingUnit_LT.Code);
            PackageHeader_PT.Modify();
        end;

        PackageHeader_PT.PrintDefaultLabel(PackageHeader_PT, false)
    end;

    procedure SetShippingUnit(ShippingUnit_P: Code[20])
    begin
        ShippingUnit_G := ShippingUnit_P;
    end;

    procedure SetPickingDocument(WarehouseActivityNo_P: Code[20])
    begin
        // beterna SFI 16.04.20 @PMDE
        WarehouseActivityNo_G := WarehouseActivityNo_P;
    end;

    [IntegrationEvent(false, false)]
    local procedure OnAfterFillAddionalFieldsPackageHeader(WarehouseShipmentHeader_LT: Record "Warehouse Shipment Header"; var PackageHeader_PT: Record "BET FN Package Header")
    begin
    end;
}

