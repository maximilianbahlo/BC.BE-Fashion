/// <summary>
/// [package]
/// Modules: 
/// </summary>
codeunit 5407507 "BET FN General Scan Mgt"
{
    Access = Public;
    Permissions = tabledata "BET FN Identification Card" = r,
                      tabledata "BET FN Package Header" = rim,
                      tabledata "BET FN Package Line" = rmid,
                      tabledata "BET FN Shipping Unit" = r,
                      tabledata "Item" = r,
                      tabledata "Item Reference" = r,
                      tabledata "Reservation Entry" = r,
                      tabledata "Sales Header" = r,
                      tabledata "Warehouse Shipment Header" = r,
                      tabledata "Warehouse Shipment Line" = rm;

    var
        IsManualPackage_G: Boolean;
        ShippingUnit_G: Code[20];
        WarehouseActivityNo_G: Code[20];

    procedure CreatePackageHeader(WhsShipHeader_PT: Record "Warehouse Shipment Header"; PackageNo_P: Code[20]): Code[20]
    var
        PackageHeader_LT: Record "BET FN Package Header";
    begin
        PackageHeader_LT.Init();
        if PackageNo_P <> '' then
            PackageHeader_LT."No." := PackageNo_P
        else
            PackageHeader_LT."No." := '';
        PackageHeader_LT.Validate("Shipment No.", WhsShipHeader_PT."No.");
        if ShippingUnit_G <> '' then
            PackageHeader_LT.Validate("Shipping Unit", CopyStr(ShippingUnit_G, 1, MaxStrLen(PackageHeader_LT."Shipping Unit")));
        if WarehouseActivityNo_G <> '' then
            PackageHeader_LT."Warehouse Activity No." := WarehouseActivityNo_G;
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
        ItemReference: Record "Item Reference";
        WhsShipHeader_LT: Record "Warehouse Shipment Header";
        WhsShipLine_LT: Record "Warehouse Shipment Line";
        DecimalBuffer_L: Decimal;
        MaxQtyForWhsShipLine_L: Decimal;
        EanDoesNotExistErr: Label 'GTIN %1 does not exist.', Comment = '%1';
        EanDoesNotExistInWhsShipmentErr: Label 'GTIN %1 does not exist in whs. shipment %2.', Comment = '%1 %2';
        QuantityLessThanOneErr: Label 'Quantity is less than 1.', Comment = '%1';
        ScanValueTooHighErr: Label 'The scanned quantity exceeds the expected amount by %1 units.', Comment = '%1';
        WhsShipmentDoesNotExistErr: Label 'Whs.Shipment %1 does not exist.', Comment = '%1';
    begin
        PackageHeader_PT.TestField("No.");
        PackageHeader_PT.TestField("Shipment No.");

        if Quantity_P <= 0 then
            Error(QuantityLessThanOneErr);

        ItemReference.Reset();
        ItemReference.BETFNSetGTINReferenceTypeFilter();
        ItemReference.SetRange("Reference No.", EAN_P);

        if not ItemReference.FindFirst() then
            Error(EanDoesNotExistErr, EAN_P);

        ItemReference.TestField("Item No.");
        ItemReference.TestField("Variant Code");
        ItemReference.TestField("BET FN Size Run");
        ItemReference.TestField("BET FN Size");
        ItemReference.TestField("BET FN Colour");

        WhsShipHeader_LT.Reset();
        if not WhsShipHeader_LT.Get(PackageHeader_PT."Shipment No.") then
            Error(WhsShipmentDoesNotExistErr, PackageHeader_PT."Shipment No.");

        DecimalBuffer_L := Quantity_P;

        WhsShipLine_LT.Reset();
        WhsShipLine_LT.SetRange("No.", WhsShipHeader_LT."No.");
        WhsShipLine_LT.SetRange("Item No.", ItemReference."Item No.");
        WhsShipLine_LT.SetRange("Variant Code", ItemReference."Variant Code");

        if WhsShipLine_LT.FindSet(false) then begin
            repeat
                //ACHTUNG: doppelte Varianten in Beleg prüfen!!!
                WhsShipLine_LT.CalcFields("BET FN Quantity In Package");
                MaxQtyForWhsShipLine_L := WhsShipLine_LT."Qty. Outstanding (Base)" - WhsShipLine_LT."BET FN Quantity In Package";

                if MaxQtyForWhsShipLine_L > 0 then
                    if MaxQtyForWhsShipLine_L >= DecimalBuffer_L then begin
                        CreatePackageLineGTIN(PackageHeader_PT, WhsShipLine_LT, ItemReference, DecimalBuffer_L);
                        DecimalBuffer_L := 0;
                    end else begin
                        //Scannmenge aufteilen
                        CreatePackageLineGTIN(PackageHeader_PT, WhsShipLine_LT, ItemReference, MaxQtyForWhsShipLine_L);
                        DecimalBuffer_L := DecimalBuffer_L - MaxQtyForWhsShipLine_L;
                    end;
            until (WhsShipLine_LT.Next() = 0) or (DecimalBuffer_L = 0);

            if DecimalBuffer_L > 0 then
                Error(ScanValueTooHighErr, DecimalBuffer_L);

        end else
            Error(EanDoesNotExistInWhsShipmentErr, EAN_P, PackageHeader_PT."Shipment No.");
    end;

    internal procedure ScanIdentNoToPackage(PackageHeader_PT: Record "BET FN Package Header"; IdentificationCard: Record "BET FN Identification Card"; Quantity_P: Decimal)
    var
        WhsShipHeader_LT: Record "Warehouse Shipment Header";
        WhsShipLine_LT: Record "Warehouse Shipment Line";
        DecimalBuffer_L: Decimal;
        MaxQtyForWhsShipLine_L: Decimal;
        IdentDoesNotExistInWhsShipmentErr: Label 'Ident No. %1 does not exist in whs. shipment %2.', Comment = '%1 %2';
        QuantityLessThanOneErr: Label 'Quantity is less than 1.', Comment = '%1';
        ScanValueTooHighErr: Label 'Scan qty. is by %1 units too high.', Comment = '%1';
        WhsShipmentDoesNotExistErr: Label 'Whs.Shipment %1 does not exist.', Comment = '%1';
    begin
        PackageHeader_PT.TestField("No.");
        PackageHeader_PT.TestField("Shipment No.");

        if Quantity_P <= 0 then
            Error(QuantityLessThanOneErr);

        IdentificationCard.TestField("Item No.");
        IdentificationCard.TestField("Variant Code");
        IdentificationCard.TestField("Size Run");
        IdentificationCard.TestField(Size);
        IdentificationCard.TestField(Colour);

        WhsShipHeader_LT.Reset();
        if not WhsShipHeader_LT.Get(PackageHeader_PT."Shipment No.") then
            Error(WhsShipmentDoesNotExistErr, PackageHeader_PT."Shipment No.");

        DecimalBuffer_L := Quantity_P;

        WhsShipLine_LT.Reset();
        WhsShipLine_LT.SetRange("No.", WhsShipHeader_LT."No.");
        WhsShipLine_LT.SetRange("Item No.", IdentificationCard."Item No.");
        WhsShipLine_LT.SetRange("Variant Code", IdentificationCard."Variant Code");

        if WhsShipLine_LT.FindSet(false) then begin
            repeat
                // doppelte Varianten in Beleg prüfen
                WhsShipLine_LT.CalcFields("BET FN Quantity In Package");
                MaxQtyForWhsShipLine_L := WhsShipLine_LT."Qty. Outstanding (Base)" - WhsShipLine_LT."BET FN Quantity In Package";

                if MaxQtyForWhsShipLine_L > 0 then
                    if MaxQtyForWhsShipLine_L >= DecimalBuffer_L then begin
                        CreatePackageLine(PackageHeader_PT, WhsShipLine_LT, IdentificationCard, DecimalBuffer_L);
                        DecimalBuffer_L := 0;
                    end else begin
                        //Scannmenge aufteilen
                        CreatePackageLine(PackageHeader_PT, WhsShipLine_LT, IdentificationCard, MaxQtyForWhsShipLine_L);
                        DecimalBuffer_L := DecimalBuffer_L - MaxQtyForWhsShipLine_L;
                    end;
            until (WhsShipLine_LT.Next() = 0) or (DecimalBuffer_L = 0);

            if DecimalBuffer_L > 0 then
                Error(ScanValueTooHighErr, DecimalBuffer_L);

        end else
            Error(IdentDoesNotExistInWhsShipmentErr, IdentificationCard."No.", PackageHeader_PT."Shipment No.");

    end;

    procedure ScanRefNoToPackage(PackageHeader_PT: Record "BET FN Package Header"; ItemReference: Record "Item Reference"; Quantity_P: Decimal)
    var
        WhsShipHeader_LT: Record "Warehouse Shipment Header";
        WhsShipLine_LT: Record "Warehouse Shipment Line";
        DecimalBuffer_L: Decimal;
        MaxQtyForWhsShipLine_L: Decimal;
        RefDoesNotExistInWhsShipmentErr: Label 'Reference No. %1 does not exist in whs. shipment %2.', Comment = '%1 %2';
        QuantityLessThanOneErr: Label 'Quantity is less than 1.', Comment = '%1';
        ScanValueTooHighErr: Label 'Scan qty. is by %1 units to high.', Comment = '%1';
        WhsShipmentDoesNotExistErr: Label 'Whs.Shipment %1 does not exist.', Comment = '%1';
    begin
        PackageHeader_PT.TestField("No.");
        PackageHeader_PT.TestField("Shipment No.");

        if Quantity_P <= 0 then
            Error(QuantityLessThanOneErr);

        ItemReference.TestField("Item No.");
        ItemReference.TestField("Variant Code");

        WhsShipHeader_LT.Reset();
        if not WhsShipHeader_LT.Get(PackageHeader_PT."Shipment No.") then
            Error(WhsShipmentDoesNotExistErr, PackageHeader_PT."Shipment No.");

        DecimalBuffer_L := Quantity_P;

        WhsShipLine_LT.Reset();
        WhsShipLine_LT.SetRange("No.", WhsShipHeader_LT."No.");
        WhsShipLine_LT.SetRange("Item No.", ItemReference."Item No.");
        WhsShipLine_LT.SetRange("Variant Code", ItemReference."Variant Code");

        if WhsShipLine_LT.FindSet(false) then begin
            repeat
                //ACHTUNG: doppelte Varianten in Beleg prüfen!!!
                WhsShipLine_LT.CalcFields("BET FN Quantity In Package");
                MaxQtyForWhsShipLine_L := WhsShipLine_LT."Qty. Outstanding (Base)" - WhsShipLine_LT."BET FN Quantity In Package";

                if MaxQtyForWhsShipLine_L > 0 then
                    if MaxQtyForWhsShipLine_L >= DecimalBuffer_L then begin
                        CreatePackageLine(PackageHeader_PT, WhsShipLine_LT, ItemReference, DecimalBuffer_L);
                        DecimalBuffer_L := 0;
                    end else begin
                        //Scannmenge aufteilen
                        CreatePackageLine(PackageHeader_PT, WhsShipLine_LT, ItemReference, MaxQtyForWhsShipLine_L);
                        DecimalBuffer_L := DecimalBuffer_L - MaxQtyForWhsShipLine_L;
                    end;
            until (WhsShipLine_LT.Next() = 0) or (DecimalBuffer_L = 0);

            if DecimalBuffer_L > 0 then
                Error(ScanValueTooHighErr, DecimalBuffer_L);

        end else
            Error(RefDoesNotExistInWhsShipmentErr, ItemReference."Reference No.", PackageHeader_PT."Shipment No.");
    end;

    procedure ScannEANRetourePackage(PackageHeader_PT: Record "BET FN Package Header"; EAN_P: Code[20]; Quantity_P: Decimal)
    var
        ItemReference: Record "Item Reference";
        PackageLine_LT: Record "BET FN Package Line";
        WhsShipHeader_LT: Record "Warehouse Shipment Header";
        DecimalBuffer_L: Decimal;
        MaxQtyForWhsShipLine_L: Decimal;
        EANDoesNotExistErr: Label 'GTIN %1 does not exist.', Comment = '%1';
        EANDoesNotExistInWHSShipmentErr: Label 'GTIN %1 does not exist in whs. shipment %2.', Comment = '%1 %2';
        QuantityZeroErr: Label 'Quantity is less than 1.';
        ScanQtyTooHighErr: Label 'The scanned quantity exceeds the expected amount by %1 units.', Comment = '%1';
        WHSShipmentDoesNotExistErr: Label 'Whs.Shipment %1 does not exist.', Comment = '%1';
    begin
        PackageHeader_PT.TestField("No.");
        PackageHeader_PT.TestField("Shipment No.");

        if Quantity_P <= 0 then
            Error(QuantityZeroErr);

        ItemReference.Reset();
        ItemReference.BETFNSetGTINReferenceTypeFilter();
        ItemReference.SetRange("Reference No.", EAN_P);

        if not ItemReference.FindFirst() then
            Error(EANDoesNotExistErr, EAN_P);

        ItemReference.TestField("Item No.");
        ItemReference.TestField("Variant Code");
        ItemReference.TestField("BET FN Size Run");
        ItemReference.TestField("BET FN Size");
        ItemReference.TestField("BET FN Colour");

        WhsShipHeader_LT.Reset();
        if not WhsShipHeader_LT.Get(PackageHeader_PT."Shipment No.") then
            Error(WHSShipmentDoesNotExistErr, PackageHeader_PT."Shipment No.");


        DecimalBuffer_L := Quantity_P;

        PackageLine_LT.Reset();
        PackageLine_LT.SetRange("Document No.", PackageHeader_PT."No.");
        PackageLine_LT.SetRange("Item No.", ItemReference."Item No.");
        PackageLine_LT.SetRange("Variant Code", ItemReference."Variant Code");
        PackageLine_LT.SetRange("Size Run", ItemReference."BET FN Size Run");
        PackageLine_LT.SetRange(Size, ItemReference."BET FN Size");
        PackageLine_LT.SetRange(Colour, ItemReference."BET FN Colour");

        if PackageLine_LT.FindSet(true) then begin
            repeat
                MaxQtyForWhsShipLine_L := PackageLine_LT.Quantity;

                if MaxQtyForWhsShipLine_L > 0 then
                    if MaxQtyForWhsShipLine_L > DecimalBuffer_L then begin
                        PackageLine_LT.Quantity := PackageLine_LT.Quantity - DecimalBuffer_L;
                        PackageLine_LT.Modify();
                        DecimalBuffer_L := 0;
                    end else begin
                        //Scannmenge aufteilen
                        DecimalBuffer_L := DecimalBuffer_L - MaxQtyForWhsShipLine_L;
                        PackageLine_LT.Delete(true);
                    end;
            until (PackageLine_LT.Next() = 0) or (DecimalBuffer_L = 0);

            if DecimalBuffer_L > 0 then
                Error(ScanQtyTooHighErr, DecimalBuffer_L);

        end else
            Error(EANDoesNotExistInWHSShipmentErr, EAN_P, PackageHeader_PT."No.");
    end;

    procedure ScanReferenceRetourePackage(PackageHeader_PT: Record "BET FN Package Header"; ItemReference_PT: Record "Item Reference"; Quantity_P: Decimal)
    var
        PackageLine_LT: Record "BET FN Package Line";
        WhsShipHeader_LT: Record "Warehouse Shipment Header";
        DecimalBuffer_L: Decimal;
        MaxQtyForWhsShipLine_L: Decimal;
        EANDoesNotExistInWHSShipmentErr: Label 'GTIN %1 does not exist in whs. shipment %2.', Comment = '%1 %2';
        QuantityZeroErr: Label 'Quantity is less than 1.';
        ScanQtyTooHighErr: Label 'The scanned quantity exceeds the expected amount by %1 units.', Comment = '%1';
        WHSShipmentDoesNotExistErr: Label 'Whs.Shipment %1 does not exist.', Comment = '%1';
    begin
        PackageHeader_PT.TestField("No.");
        PackageHeader_PT.TestField("Shipment No.");

        if Quantity_P <= 0 then
            Error(QuantityZeroErr);

        ItemReference_PT.TestField("Item No.");
        ItemReference_PT.TestField("Variant Code");
        ItemReference_PT.TestField("Reference No.");

        WhsShipHeader_LT.Reset();
        if not WhsShipHeader_LT.Get(PackageHeader_PT."Shipment No.") then
            Error(WHSShipmentDoesNotExistErr, PackageHeader_PT."Shipment No.");

        DecimalBuffer_L := Quantity_P;

        PackageLine_LT.Reset();
        PackageLine_LT.SetRange("Document No.", PackageHeader_PT."No.");
        PackageLine_LT.SetRange("Item No.", ItemReference_PT."Item No.");
        PackageLine_LT.SetRange("Variant Code", ItemReference_PT."Variant Code");
        if PackageLine_LT.FindSet(true) then begin
            repeat
                MaxQtyForWhsShipLine_L := PackageLine_LT.Quantity;

                if MaxQtyForWhsShipLine_L > 0 then
                    if MaxQtyForWhsShipLine_L > DecimalBuffer_L then begin
                        PackageLine_LT.Quantity := PackageLine_LT.Quantity - DecimalBuffer_L;
                        PackageLine_LT.Modify();
                        DecimalBuffer_L := 0;
                    end else begin
                        //Scannmenge aufteilen
                        DecimalBuffer_L := DecimalBuffer_L - MaxQtyForWhsShipLine_L;
                        PackageLine_LT.Delete(true);
                    end;
            until (PackageLine_LT.Next() = 0) or (DecimalBuffer_L = 0);

            if DecimalBuffer_L > 0 then
                Error(ScanQtyTooHighErr, DecimalBuffer_L);

        end else
            Error(EANDoesNotExistInWHSShipmentErr, ItemReference_PT."Reference No.", PackageHeader_PT."No.");
    end;

    procedure ScannIdentRetourePackage(PackageHeader_PT: Record "BET FN Package Header"; IdentificationCard_PT: Record "BET FN Identification Card"; Quantity_P: Decimal)
    var
        PackageLine_LT: Record "BET FN Package Line";
        WhsShipHeader_LT: Record "Warehouse Shipment Header";
        DecimalBuffer_L: Decimal;
        MaxQtyForWhsShipLine_L: Decimal;
        EANDoesNotExistInWHSShipmentErr: Label 'Ident no. %1 does not exist in whs. shipment %2.', Comment = '%1 %2';
        QuantityZeroErr: Label 'Quantity is less than 1.';
        ScanQtyTooHighErr: Label 'The scanned quantity exceeds the expected amount by %1 units.', Comment = '%1';
        WHSShipmentDoesNotExistErr: Label 'Whs.Shipment %1 does not exist.', Comment = '%1';
    begin
        PackageHeader_PT.TestField("No.");
        PackageHeader_PT.TestField("Shipment No.");

        if Quantity_P <= 0 then
            Error(QuantityZeroErr);

        IdentificationCard_PT.TestField("Item No.");
        IdentificationCard_PT.TestField("Variant Code");
        IdentificationCard_PT.TestField("Size Run");
        IdentificationCard_PT.TestField(Size);
        IdentificationCard_PT.TestField(Colour);

        WhsShipHeader_LT.Reset();
        if not WhsShipHeader_LT.Get(PackageHeader_PT."Shipment No.") then
            Error(WHSShipmentDoesNotExistErr, PackageHeader_PT."Shipment No.");

        DecimalBuffer_L := Quantity_P;

        PackageLine_LT.Reset();
        PackageLine_LT.SetRange("Document No.", PackageHeader_PT."No.");
        PackageLine_LT.SetRange("Item No.", IdentificationCard_PT."Item No.");
        PackageLine_LT.SetRange("Variant Code", IdentificationCard_PT."Variant Code");
        PackageLine_LT.SetRange("Size Run", IdentificationCard_PT."Size Run");
        PackageLine_LT.SetRange(Size, IdentificationCard_PT.Size);
        PackageLine_LT.SetRange(Colour, IdentificationCard_PT.Colour);
        case IdentificationCard_PT."Ident Numbers Type Enum" of
            IdentificationCard_PT."Ident Numbers Type Enum"::"Single Ident":
                PackageLine_LT.SetRange("Serial No.", IdentificationCard_PT."No.");
            IdentificationCard_PT."Ident Numbers Type Enum"::"Group Ident":
                PackageLine_LT.SetRange("Lot No.", IdentificationCard_PT."No.");
        end;
        PackageLine_LT.ReadIsolation := PackageLine_LT.ReadIsolation::UpdLock;

        if PackageLine_LT.FindFirst() then begin
            MaxQtyForWhsShipLine_L := PackageLine_LT.Quantity;

            if MaxQtyForWhsShipLine_L > 0 then
                if MaxQtyForWhsShipLine_L > DecimalBuffer_L then begin
                    PackageLine_LT.Quantity := PackageLine_LT.Quantity - DecimalBuffer_L;
                    PackageLine_LT.Modify();
                    DecimalBuffer_L := 0;
                end else begin
                    //Scannmenge aufteilen
                    DecimalBuffer_L := DecimalBuffer_L - MaxQtyForWhsShipLine_L;
                    PackageLine_LT.Delete(true);
                end;

            if DecimalBuffer_L > 0 then
                Error(ScanQtyTooHighErr, DecimalBuffer_L);

        end else
            Error(EANDoesNotExistInWHSShipmentErr, IdentificationCard_PT."No.", PackageHeader_PT."No.");
    end;

    [Obsolete('38558: replaced by CreatePackageLineGTIN with Item Reference parameter, switch to the new procedure immediately', '26.3')]
#pragma warning disable AL0432    
    procedure CreatePackageLine(PackageHeader_PT: Record "BET FN Package Header"; WhsShipLine_PT: Record "Warehouse Shipment Line"; EAN_PT: Record "BET FN EAN"; Quantity_P: Decimal)
#pragma warning restore AL0432
    var
        PackageLine_LT: Record "BET FN Package Line";
        WhsShipHeader_LT: Record "Warehouse Shipment Header";
        NextLineNo_L: Integer;
    begin
        WhsShipHeader_LT.Get(PackageHeader_PT."Shipment No.");
        PackageLine_LT.Reset();
        PackageLine_LT.SetRange("Document No.", PackageHeader_PT."No.");
        PackageLine_LT.ReadIsolation := PackageLine_LT.ReadIsolation::UpdLock;

        if PackageLine_LT.FindLast() then
            NextLineNo_L := PackageLine_LT."Line No.";

        PackageLine_LT.Init();
        PackageLine_LT."Document No." := PackageHeader_PT."No.";
        PackageLine_LT."Line No." := NextLineNo_L + 10000;
        PackageLine_LT.Insert(true);

        PackageLine_LT."Shipment No." := WhsShipLine_PT."No.";
        PackageLine_LT."Shipment Line No." := WhsShipLine_PT."Line No.";
        PackageLine_LT."EAN-Code" := EAN_PT.Code;
        PackageLine_LT."Identification Nos Type Enum" := PackageLine_LT."Identification Nos Type Enum"::GTIN;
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
#pragma warning disable AL0432        
        OnBeforeModifyPackageLine(PackageLine_LT, WhsShipHeader_LT, WhsShipLine_PT, EAN_PT, Quantity_P, NextLineNo_L);
#pragma warning restore AL0432
        PackageLine_LT.Modify();
    end;

    procedure CreatePackageLineGTIN(BETFNPackageHeader: Record "BET FN Package Header"; WarehouseShipmentLine: Record "Warehouse Shipment Line"; ItemReference: Record "Item Reference"; Quantity: Decimal)
    var
        BETFNPackageLine: Record "BET FN Package Line";
        WarehouseShipmentHeader: Record "Warehouse Shipment Header";
        NextLineNo: Integer;
    begin
        WarehouseShipmentHeader.Get(BETFNPackageHeader."Shipment No.");
        BETFNPackageLine.Reset();
        BETFNPackageLine.SetRange("Document No.", BETFNPackageHeader."No.");
        BETFNPackageLine.ReadIsolation := BETFNPackageLine.ReadIsolation::UpdLock;

        if BETFNPackageLine.FindLast() then
            NextLineNo := BETFNPackageLine."Line No.";

        BETFNPackageLine.Init();
        BETFNPackageLine."Document No." := BETFNPackageHeader."No.";
        BETFNPackageLine."Line No." := NextLineNo + 10000;
        BETFNPackageLine.Insert(true);

        BETFNPackageLine."Shipment No." := WarehouseShipmentLine."No.";
        BETFNPackageLine."Shipment Line No." := WarehouseShipmentLine."Line No.";
        BETFNPackageLine."GTIN Code" := ItemReference."Reference No.";
        BETFNPackageLine."Identification Nos Type Enum" := BETFNPackageLine."Identification Nos Type Enum"::GTIN;
        BETFNPackageLine."Item No." := WarehouseShipmentLine."Item No.";
        BETFNPackageLine."Item No. 2" := WarehouseShipmentLine."BET FN Item No 2";
        BETFNPackageLine."Size Run" := WarehouseShipmentLine."BET FN Size Run";
        BETFNPackageLine.Colour := WarehouseShipmentLine."BET FN Colour";
        BETFNPackageLine.Size := WarehouseShipmentLine."BET FN Size";
        BETFNPackageLine."Variant Code" := WarehouseShipmentLine."Variant Code";
        BETFNPackageLine."Sequence Size" := WarehouseShipmentLine."BET FN Size Sequence";
        BETFNPackageLine.Quantity := Quantity;
        BETFNPackageLine."Source Type" := WarehouseShipmentLine."Source Type";
        BETFNPackageLine."Source Subtype" := WarehouseShipmentLine."Source Subtype";
        BETFNPackageLine."Source No." := WarehouseShipmentLine."Source No.";
        BETFNPackageLine."Source Line No." := WarehouseShipmentLine."Source Line No.";
        BETFNPackageLine."Source Document" := WarehouseShipmentLine."Source Document";
        BETFNPackageLine."Manual Packageline" := IsManualPackage_G;
        BETFNPackageLine."Location Code" := WarehouseShipmentLine."Location Code";
        OnBeforeModifyPackageLineGTIN(BETFNPackageLine, WarehouseShipmentHeader, WarehouseShipmentLine, ItemReference, Quantity, NextLineNo);
        BETFNPackageLine.Modify();
    end;

    procedure CreatePackageLine(PackageHeader_PT: Record "BET FN Package Header"; WhsShipLine_PT: Record "Warehouse Shipment Line"; IdentificationCard: Record "BET FN Identification Card"; Quantity_P: Decimal)
    var
        PackageLine_LT: Record "BET FN Package Line";
        WhsShipHeader_LT: Record "Warehouse Shipment Header";
        NextLineNo_L: Integer;
    begin
        WhsShipHeader_LT.Get(PackageHeader_PT."Shipment No.");
        PackageLine_LT.Reset();
        PackageLine_LT.SetRange("Document No.", PackageHeader_PT."No.");
        PackageLine_LT.ReadIsolation := PackageLine_LT.ReadIsolation::UpdLock;

        if PackageLine_LT.FindLast() then
            NextLineNo_L := PackageLine_LT."Line No.";

        PackageLine_LT.Init();
        PackageLine_LT."Document No." := PackageHeader_PT."No.";
        PackageLine_LT."Line No." := NextLineNo_L + 10000;
        PackageLine_LT.Insert(true);

        PackageLine_LT."Shipment No." := WhsShipLine_PT."No.";
        PackageLine_LT."Shipment Line No." := WhsShipLine_PT."Line No.";
        //PackageLine_LT."EAN-Code" := EAN_PT.Code;
        PackageLine_LT."Identification Nos Type Enum" := IdentificationCard."Ident Numbers Type Enum";
        case IdentificationCard."Ident Numbers Type Enum" of
            IdentificationCard."Ident Numbers Type Enum"::"Single Ident":
                PackageLine_LT."Serial No." := IdentificationCard."No.";
            IdentificationCard."Ident Numbers Type Enum"::"Group Ident":
                PackageLine_LT."Lot No." := IdentificationCard."No.";
        end;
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
        OnBeforeModifyPackageLineIdenNo(PackageLine_LT, WhsShipHeader_LT, WhsShipLine_PT, IdentificationCard, Quantity_P, NextLineNo_L);
        PackageLine_LT.Modify();
    end;

    procedure CreatePackageLine(PackageHeader_PT: Record "BET FN Package Header"; WhsShipLine_PT: Record "Warehouse Shipment Line"; ItemReference: Record "Item Reference"; Quantity_P: Decimal)
    var
        PackageLine_LT: Record "BET FN Package Line";
        WhsShipHeader_LT: Record "Warehouse Shipment Header";
        Item: Record Item;
        NextLineNo_L: Integer;
    begin
        WhsShipHeader_LT.Get(PackageHeader_PT."Shipment No.");
        Item.Get(ItemReference."Item No.");
        PackageLine_LT.Reset();
        PackageLine_LT.SetRange("Document No.", PackageHeader_PT."No.");
        PackageLine_LT.ReadIsolation := PackageLine_LT.ReadIsolation::UpdLock;

        if PackageLine_LT.FindLast() then
            NextLineNo_L := PackageLine_LT."Line No.";

        PackageLine_LT.Init();
        PackageLine_LT."Document No." := PackageHeader_PT."No.";
        PackageLine_LT."Line No." := NextLineNo_L + 10000;
        PackageLine_LT.Insert(true);

        PackageLine_LT."Shipment No." := WhsShipLine_PT."No.";
        PackageLine_LT."Shipment Line No." := WhsShipLine_PT."Line No.";
        //PackageLine_LT."EAN-Code" := EAN_PT.Code;
        PackageLine_LT."Identification Nos Type Enum" := Item."BET FN Ident Nos Type Enum";
        PackageLine_LT."Reference No." := ItemReference."Reference No.";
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
        OnBeforeModifyPackageLineRefNo(PackageLine_LT, WhsShipHeader_LT, WhsShipLine_PT, ItemReference, Quantity_P, NextLineNo_L);
        PackageLine_LT.Modify();
    end;

    procedure GetCustNoForWhsShip(WhsShipHeader_PT: Record "Warehouse Shipment Header"; var CustNo_P: Code[20]; var InCompany_P: Text[30])
    var
        SalesHeader_LT: Record "Sales Header";
        IsHandled: Boolean;
    begin
        IsHandled := false;
        OnBeforeGetCustNoForWhsShip(WhsShipHeader_PT, CustNo_P, InCompany_P, IsHandled);
        if IsHandled then
            exit;

        if not SalesHeader_LT.Get(Enum::"Sales Document Type".FromInteger(WhsShipHeader_PT."BET FN Source Subtype"), WhsShipHeader_PT."BET FN Source No") then
            exit;
        if SalesHeader_LT."BET FN IC Drop Shipping" then begin
            CustNo_P := SalesHeader_LT."BET FN Final Customer No.";
            InCompany_P := SalesHeader_LT."BET FN ICDS Company Name";
        end else begin
            CustNo_P := SalesHeader_LT."Sell-to Customer No.";
            InCompany_P := CopyStr(CompanyName(), 1, 30);
        end;
    end;

    procedure ReleasePackage(var PackageHeader_PT: Record "BET FN Package Header")
    var
        PackageLine_LT: Record "BET FN Package Line";
        WhsShipHead_LT: Record "Warehouse Shipment Header";
        WhsShipLine_LT: Record "Warehouse Shipment Line";
    begin
        PackageLine_LT.Reset();
        PackageLine_LT.SetRange("Document No.", PackageHeader_PT."No.");
        PackageLine_LT.FindSet(false);

        repeat
            WhsShipHead_LT.Get(PackageLine_LT."Shipment No.");
            WhsShipHead_LT.TestField(WhsShipHead_LT.Status, WhsShipHead_LT.Status::Released);

            WhsShipLine_LT.ReadIsolation := WhsShipLine_LT.ReadIsolation::UpdLock;
            WhsShipLine_LT.Get(PackageLine_LT."Shipment No.", PackageLine_LT."Shipment Line No.");
            WhsShipLine_LT.Validate("Qty. to Ship", WhsShipLine_LT."Qty. to Ship" + PackageLine_LT.Quantity);
            WhsShipLine_LT.Modify();
        until PackageLine_LT.Next() = 0;
    end;

    procedure PropposalQtyManualPackage(WarehouseShipmentHeader_PT: Record "Warehouse Shipment Header"; AskConfirm_P: Boolean)
    var
        WarehouseShipmentLine_LT: Record "Warehouse Shipment Line";
        DialogMgt_LC: Codeunit "BET FN Dialog Mgt";
        ConfirmManagement: Codeunit "Confirm Management";
        ProposalManualPackageTxt: Label 'Proposal manual package';
        ProposeNotPickedQtyQst: Label 'Would you like to propose the not picked qty. for a manual package for whs. shipment %1?', Comment = '%1';
    begin
        if AskConfirm_P then
            if not ConfirmManagement.GetResponse(StrSubstNo(ProposeNotPickedQtyQst, WarehouseShipmentHeader_PT."No."), false) then
                exit;
        WarehouseShipmentLine_LT.Reset();
        WarehouseShipmentLine_LT.SetRange("No.", WarehouseShipmentHeader_PT."No.");
        if WarehouseShipmentLine_LT.FindSet(true) then begin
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
        ItemReference: Record "Item Reference";
        Item: Record Item;
        IdentificationCard: Record "BET FN Identification Card";
        PackageHeader_LT: Record "BET FN Package Header";
        ReservationEntry_LT: Record "Reservation Entry";
        WarehouseShipmentLine_LT: Record "Warehouse Shipment Line";
        ConfirmManagement: Codeunit "Confirm Management";
        PackageNo_L: Code[20];
        IdentNoLoop_L: Integer;
        CreateManualPackageQst: Label 'Wouly you like to create a manual package for whs. shipment %1?', Comment = '%1';
        NoQuantitiesExistErr: Label 'No quantitites for manuel packages exists.';
        PackageCreatedMsg: Label 'Package %1 created.', Comment = '%1';
    begin
        if AskConfirm_P then
            if not ConfirmManagement.GetResponse(StrSubstNo(CreateManualPackageQst, WarehouseShipmentHeader_PT."No."), false) then
                exit;

        WarehouseShipmentLine_LT.Reset();
        WarehouseShipmentLine_LT.SetRange("No.", WarehouseShipmentHeader_PT."No.");
        WarehouseShipmentLine_LT.SetFilter("BET FN Quantity For Manual Pkg", '>%1', 0);
        if WarehouseShipmentLine_LT.FindSet(true) then begin

            IsManualPackage_G := true;
            PackageNo_L := CreatePackageHeader(WarehouseShipmentHeader_PT, '');
            PackageHeader_LT.Get(PackageNo_L);

            repeat
                WarehouseShipmentLine_LT.TestField("BET FN GTIN Code");
                Item.Get(WarehouseShipmentLine_LT."Item No.");
                case Item."BET FN Ident Nos Type Enum" of
                    Item."BET FN Ident Nos Type Enum"::GTIN:
                        begin
                            ItemReference.Reset();
                            ItemReference.BETFNSetGTINReferenceTypeFilter();
                            ItemReference.SetRange("Reference No.", WarehouseShipmentLine_LT."BET FN GTIN Code");
                            ItemReference.FindFirst();  // must exist
                            CreatePackageLineGTIN(PackageHeader_LT, WarehouseShipmentLine_LT, ItemReference, WarehouseShipmentLine_LT."BET FN Quantity For Manual Pkg");
                        end;
                    Item."BET FN Ident Nos Type Enum"::"Group Ident", Item."BET FN Ident Nos Type Enum"::"Single Ident":
                        begin
                            ReservationEntry_LT.Reset();
                            ReservationEntry_LT.SetRange("Source Type", WarehouseShipmentLine_LT."Source Type");  //39
                            ReservationEntry_LT.SetRange("Source ID", WarehouseShipmentLine_LT."Source No.");
                            ReservationEntry_LT.SetRange("Source Ref. No.", WarehouseShipmentLine_LT."Source Line No.");
                            ReservationEntry_LT.SetRange("Reservation Status", ReservationEntry_LT."Reservation Status"::Surplus);
                            for IdentNoLoop_L := 1 to WarehouseShipmentLine_LT."BET FN Quantity For Manual Pkg" do begin
                                if IdentNoLoop_L = 1 then
                                    ReservationEntry_LT.FindSet(false)
                                else
                                    ReservationEntry_LT.Next();
                                if Item."BET FN Ident Nos Type Enum" = Item."BET FN Ident Nos Type Enum"::"Single Ident" then
                                    IdentificationCard.Get(CopyStr(ReservationEntry_LT."Serial No.", 1, MaxStrLen(IdentificationCard."No.")))
                                else
                                    IdentificationCard.Get(CopyStr(ReservationEntry_LT."Lot No.", 1, MaxStrLen(IdentificationCard."No.")));
                                CreatePackageLine(PackageHeader_LT, WarehouseShipmentLine_LT, IdentificationCard, 1);
                            end;
                        end;
                end;

                WarehouseShipmentLine_LT.Validate("BET FN Quantity For Manual Pkg", 0);
                WarehouseShipmentLine_LT.Modify();
            until WarehouseShipmentLine_LT.Next() = 0;
        end else
            Error(NoQuantitiesExistErr);

        if PrintPackageLabel_P then
            PackageHeader_LT.PrintDefaultLabel(PackageHeader_LT, false);

        Commit(); // persist the created package before showing the confirmation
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
        WarehouseActivityNo_G := WarehouseActivityNo_P;
    end;

    [IntegrationEvent(false, false)]
    local procedure OnAfterFillAddionalFieldsPackageHeader(WarehouseShipmentHeader_LT: Record "Warehouse Shipment Header"; var PackageHeader_PT: Record "BET FN Package Header")
    begin
    end;

    [Obsolete('38558: replaced by OnBeforeModifyPackageLineGTIN, switch to the new event immediately', '26.3')]
    [IntegrationEvent(false, false)]
#pragma warning disable AL0432    
    local procedure OnBeforeModifyPackageLine(var BETFNPackageLine: Record "BET FN Package Line"; WarehouseShipmentHeader: Record "Warehouse Shipment Header"; WarehouseShipmentLine: Record "Warehouse Shipment Line"; BETFNEAN: Record "BET FN EAN"; Quantity: Decimal; var NextLineNo: Integer)
#pragma warning restore AL0432
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnBeforeModifyPackageLineGTIN(var BETFNPackageLine: Record "BET FN Package Line"; WarehouseShipmentHeader: Record "Warehouse Shipment Header"; WarehouseShipmentLine: Record "Warehouse Shipment Line"; ItemReference: Record "Item Reference"; Quantity: Decimal; var NextLineNo: Integer)
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnBeforeModifyPackageLineIdenNo(PackageLine_LT: Record "BET FN Package Line"; WhsShipHeader_LT: Record "Warehouse Shipment Header"; WhsShipLine_PT: Record "Warehouse Shipment Line"; IdentificationCard: Record "BET FN Identification Card"; Quantity_P: Decimal; NextLineNo_L: Integer)
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnBeforeModifyPackageLineRefNo(PackageLine_LT: Record "BET FN Package Line"; WhsShipHeader_LT: Record "Warehouse Shipment Header"; WhsShipLine_PT: Record "Warehouse Shipment Line"; ItemReference: Record "Item Reference"; Quantity_P: Decimal; NextLineNo_L: Integer)
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnBeforeGetCustNoForWhsShip(WhsShipHeader_PT: Record "Warehouse Shipment Header"; var CustNo_P: Code[20]; var InCompany_P: Text[30]; var IsHandled: Boolean)
    begin
    end;
}

