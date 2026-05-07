/// <summary>
/// [freight-document]
/// Modules: 
/// </summary>
codeunit 5407716 "BET FN Freight Document Mgt"
{
    Access = Public;
    Permissions = tabledata "BET FN Freight Doc Ln Arch" = r,
                      tabledata "BET FN Freight Document Header" = m,
                      tabledata "BET FN Freight Document Line" = rid,
                      tabledata "BET FN Package Header" = r,
                      tabledata "BET FN Package Header Archive" = r,
                      tabledata "Posted Whse. Shipment Header" = r,
                      tabledata "Warehouse Shipment Header" = rid;

    procedure GetSourceDocuments(FreightDocumentHeader_PT: Record "BET FN Freight Document Header")
    var
        FreightDocumentLine_LT: Record "BET FN Freight Document Line";
        ConfirmManagement: Codeunit "Confirm Management";
        Selection_L: Integer;
        CancelledByUserErr: Label 'Canceled by User.';
        ChooseOptionTxt: Label 'Choose an option.';
        DeleteLinesQst: Label 'There are existing lines.\Continue and Delete Lines?';
        NoOptionChosenErr: Label 'You have not chosen an option.';
        SourceDocumentsAddedTxt: Label 'Source Documents were added.';
        SourceDocumentsTxt: Label 'Package,Posted Package,Warhouse Shipment,Posted Whse. Shipment';
        UndefinedOptionErr: Label 'Undefined option.';
        IsHandled: Boolean;
    begin
        //Alle Dokumente
        FreightDocumentHeader_PT.TestField("Printed by user", '');
        FreightDocumentHeader_PT.TestField("Shipping Agent Code");
        FreightDocumentHeader_PT.TestField("Shipment Date Filter");

        if ExistsFreightDocumentLines(FreightDocumentHeader_PT) then begin
            if not ConfirmManagement.GetResponse(DeleteLinesQst, false) then
                Error(CancelledByUserErr);

            FreightDocumentLine_LT.Reset();
            FreightDocumentLine_LT.SetRange("Document No.", FreightDocumentHeader_PT."No.");
            if not FreightDocumentLine_LT.IsEmpty() then
                FreightDocumentLine_LT.DeleteAll(true);
        end;
        OnBeforeSelection(FreightDocumentHeader_PT, Selection_L, IsHandled);
        if not IsHandled then
            Selection_L := StrMenu(SourceDocumentsTxt, 1, ChooseOptionTxt);
        if Selection_L = 0 then
            Error(NoOptionChosenErr);


        //Auswahl Herkunftsbelege
        case Selection_L of
            1:
                GetPackageDocuments(FreightDocumentHeader_PT);
            2:
                GetPostedPackageDocuments(FreightDocumentHeader_PT);
            3:
                GetWarehouseShipmentDocuments(FreightDocumentHeader_PT);
            4:
                GetPostedWhseShipmentDocuments(FreightDocumentHeader_PT);
            else
                Error(UndefinedOptionErr);
        end;

        Message(SourceDocumentsAddedTxt);
    end;

    local procedure GetPackageDocuments(FreightDocumentHeader_PT: Record "BET FN Freight Document Header")
    var
        PackageHeader_LT: Record "BET FN Package Header";
        DialogMgt_LC: Codeunit "BET FN Dialog Mgt";
        NextLineNo_L: Integer;
        PackagesAddedTxt: Label 'Adding Packages.';
    begin
        //Pakete
        PackageHeader_LT.Reset();
        PackageHeader_LT.SetRange("Shipping Agent Code", FreightDocumentHeader_PT."Shipping Agent Code");
        if FreightDocumentHeader_PT."Shipping Agent Service Code" <> '' then
            PackageHeader_LT.SetRange("Shipping Agent Service Code", FreightDocumentHeader_PT."Shipping Agent Service Code");

        if FreightDocumentHeader_PT."Customer No." <> '' then
            PackageHeader_LT.SetRange("Destination No.", FreightDocumentHeader_PT."Customer No.");

        PackageHeader_LT.SetFilter("Shipment Date", FreightDocumentHeader_PT."Shipment Date Filter");
        OnGetPackageDocumentsOnAfterPackageHeaderSetFilter(FreightDocumentHeader_PT, PackageHeader_LT);
        NextLineNo_L := 10000;
        if PackageHeader_LT.FindSet(true) then begin
            Clear(DialogMgt_LC);
            DialogMgt_LC.OpenDialog(PackageHeader_LT.Count(), PackagesAddedTxt);
            repeat
                DialogMgt_LC.UpdateDialog(0);
                GetPackageDocument(FreightDocumentHeader_PT, PackageHeader_LT, false, NextLineNo_L);
            until PackageHeader_LT.Next() = 0;
            DialogMgt_LC.CloseDialog();
        end;
    end;

    local procedure GetPackageDocument(FreightDocumentHeader_PT: Record "BET FN Freight Document Header"; PackageHeader_PT: Record "BET FN Package Header"; SingleCall_P: Boolean; var NextLineNo_P: Integer)
    var
        DocumentNotAddedErr: Label 'Document was not added.\It already exists in a packing list.';
        ShipmentDateFromPackageNotEqualToDateFilterErr: Label 'Shipment Date (%1) from Package is not equal to Date Filter (%2) from Freight List Document.', Comment = '%1 %2';
    begin
        //Paket
        PackageHeader_PT.TestField("No.");
        PackageHeader_PT.TestField("Shipping Agent Code", FreightDocumentHeader_PT."Shipping Agent Code");
        if FreightDocumentHeader_PT."Shipping Agent Service Code" <> '' then
            PackageHeader_PT.TestField("Shipping Agent Service Code", FreightDocumentHeader_PT."Shipping Agent Service Code");

        if FreightDocumentHeader_PT."Customer No." <> '' then
            PackageHeader_PT.TestField("Destination No.", FreightDocumentHeader_PT."Customer No.");

        PackageHeader_PT.SetFilter("Shipment Date", FreightDocumentHeader_PT."Shipment Date Filter");
        if PackageHeader_PT.IsEmpty() then
            Error(ShipmentDateFromPackageNotEqualToDateFilterErr, PackageHeader_PT."Shipment Date", FreightDocumentHeader_PT."Shipment Date Filter");

        PackageHeader_PT.CalcFields(Quantity);
        if not ExitsSourceDocumentInFreightDocument(Database::"BET FN Package Header", 0, PackageHeader_PT."No.") and
           not ExitsSourceDocumentInFreightDocumentArchive(Database::"BET FN Package Header", 0, PackageHeader_PT."No.")
        then begin
            InsertSourceDocument(FreightDocumentHeader_PT,
                                 1,
                                 Database::"BET FN Package Header",
                                 0,
                                 PackageHeader_PT."No.",
                                 PackageHeader_PT."Destination No.",
                                 PackageHeader_PT.Weight, //Gewicht
                                 PackageHeader_PT.Quantity,
                                 PackageHeader_PT."Shipment Date",
                                 PackageHeader_PT."Shipment No.",
                                 NextLineNo_P
                                 );

            exit;
        end;

        if SingleCall_P then
            Error(DocumentNotAddedErr);
    end;

    local procedure GetPostedPackageDocuments(FreightDocumentHeader_PT: Record "BET FN Freight Document Header")
    var
        PackageHeaderArchive_LT: Record "BET FN Package Header Archive";
        DialogMgt_LC: Codeunit "BET FN Dialog Mgt";
        NextLineNo_L: Integer;
        PostedPackagesAddedTxt: Label 'Adding Posted Packages.';
    begin
        //geb. Pakete
        PackageHeaderArchive_LT.Reset();
        PackageHeaderArchive_LT.SetRange("Shipping Agent Code", FreightDocumentHeader_PT."Shipping Agent Code");
        if FreightDocumentHeader_PT."Shipping Agent Service Code" <> '' then
            PackageHeaderArchive_LT.SetRange("Shipping Agent Service Code", FreightDocumentHeader_PT."Shipping Agent Service Code");

        if FreightDocumentHeader_PT."Customer No." <> '' then
            PackageHeaderArchive_LT.SetRange("Destination No.", FreightDocumentHeader_PT."Customer No.");

        PackageHeaderArchive_LT.SetFilter("Shipment Date", FreightDocumentHeader_PT."Shipment Date Filter");
        OnGetPostedPackageDocumentsOnAfterPackageHeaderSetFilter(FreightDocumentHeader_PT, PackageHeaderArchive_LT);
        NextLineNo_L := 10000;
        if PackageHeaderArchive_LT.FindSet(true) then begin
            Clear(DialogMgt_LC);
            DialogMgt_LC.OpenDialog(PackageHeaderArchive_LT.Count(), PostedPackagesAddedTxt);
            repeat
                DialogMgt_LC.UpdateDialog(0);
                GetPostedPackageDocument(FreightDocumentHeader_PT, PackageHeaderArchive_LT, false, NextLineNo_L);
            until PackageHeaderArchive_LT.Next() = 0;
            DialogMgt_LC.CloseDialog();
        end;
    end;

    local procedure GetPostedPackageDocument(FreightDocumentHeader_PT: Record "BET FN Freight Document Header"; PackageHeaderArchive_PT: Record "BET FN Package Header Archive"; SingleCall_P: Boolean; var NextLineNo_P: Integer)
    var
        IsHandled: Boolean;
        DocumentNotAddedErr: Label 'Document was not added.\It already exists in a packing list.';
        ShipmentDateNotEqualToDateFilterErr: Label 'Shipment Date (%1) from Posted Package is not equal to Date Filter (%2) from Freight List Document.', Comment = '%1 %2';
    begin
        //geb. Paket
        PackageHeaderArchive_PT.TestField("No.");
        PackageHeaderArchive_PT.TestField("Shipping Agent Code", FreightDocumentHeader_PT."Shipping Agent Code");
        if FreightDocumentHeader_PT."Shipping Agent Service Code" <> '' then
            PackageHeaderArchive_PT.TestField("Shipping Agent Service Code", FreightDocumentHeader_PT."Shipping Agent Service Code");

        if FreightDocumentHeader_PT."Customer No." <> '' then
            PackageHeaderArchive_PT.TestField("Destination No.", FreightDocumentHeader_PT."Customer No.");

        PackageHeaderArchive_PT.SetFilter("Shipment Date", FreightDocumentHeader_PT."Shipment Date Filter");
        OnBeforeCheckPackageHeaderArchive(PackageHeaderArchive_PT, FreightDocumentHeader_PT, SingleCall_P, NextLineNo_P);
        if PackageHeaderArchive_PT.IsEmpty() then
            Error(ShipmentDateNotEqualToDateFilterErr, PackageHeaderArchive_PT."Shipment Date", FreightDocumentHeader_PT."Shipment Date Filter");

        PackageHeaderArchive_PT.CalcFields(Quantity);
        if not ExitsSourceDocumentInFreightDocument(Database::"BET FN Package Header Archive", 0, PackageHeaderArchive_PT."No.") and
           not ExitsSourceDocumentInFreightDocumentArchive(Database::"BET FN Package Header Archive", 0, PackageHeaderArchive_PT."No.")
        then begin
            OnBeforeInsertSourceDocument(FreightDocumentHeader_PT, PackageHeaderArchive_PT, NextLineNo_P, IsHandled);
            if IsHandled then
                exit;
            InsertSourceDocument(FreightDocumentHeader_PT,
                                  2,
                                  Database::"BET FN Package Header Archive",
                                  0,
                                  PackageHeaderArchive_PT."No.",
                                  PackageHeaderArchive_PT."Destination No.",
                                  PackageHeaderArchive_PT.Weight, //Gewicht
                                  PackageHeaderArchive_PT.Quantity,
                                  PackageHeaderArchive_PT."Shipment Date",
                                  PackageHeaderArchive_PT."Posted Ship. No.",
                                  NextLineNo_P
                                  );
            exit;
        end;

        if SingleCall_P then
            Error(DocumentNotAddedErr);
    end;

    local procedure GetWarehouseShipmentDocuments(FreightDocumentHeader_PT: Record "BET FN Freight Document Header")
    var
        WarehouseShipmentHeader_LT: Record "Warehouse Shipment Header";
        DialogMgt_LC: Codeunit "BET FN Dialog Mgt";
        NextLineNo_L: Integer;
        WHSShipmentsAddedTxt: Label 'Adding Warehouse Shipments.';
    begin
        //Warenausgänge
        WarehouseShipmentHeader_LT.Reset();
        WarehouseShipmentHeader_LT.SetRange("Shipping Agent Code", FreightDocumentHeader_PT."Shipping Agent Code");
        if FreightDocumentHeader_PT."Shipping Agent Service Code" <> '' then
            WarehouseShipmentHeader_LT.SetRange("Shipping Agent Service Code", FreightDocumentHeader_PT."Shipping Agent Service Code");

        if FreightDocumentHeader_PT."Customer No." <> '' then
            WarehouseShipmentHeader_LT.SetRange("BET FN Destination No", FreightDocumentHeader_PT."Customer No.");

        WarehouseShipmentHeader_LT.SetFilter("Shipment Date", FreightDocumentHeader_PT."Shipment Date Filter");
        OnGetWhseShipmentDocumentsOnAfterPackageHeaderSetFilter(FreightDocumentHeader_PT, WarehouseShipmentHeader_LT);
        NextLineNo_L := 10000;
        if WarehouseShipmentHeader_LT.FindSet(true) then begin
            Clear(DialogMgt_LC);
            DialogMgt_LC.OpenDialog(WarehouseShipmentHeader_LT.Count(), WHSShipmentsAddedTxt);
            repeat
                DialogMgt_LC.UpdateDialog(0);
                GetWarehouseShipmentDocument(FreightDocumentHeader_PT, WarehouseShipmentHeader_LT, false, NextLineNo_L);

            until WarehouseShipmentHeader_LT.Next() = 0;
            DialogMgt_LC.CloseDialog();
        end;
    end;

    local procedure GetWarehouseShipmentDocument(FreightDocumentHeader_PT: Record "BET FN Freight Document Header"; WarehouseShipmentHeader_PT: Record "Warehouse Shipment Header"; SingleCall_P: Boolean; var NextLineNo_P: Integer)
    var
        DocumentNotAddedErr: Label 'Document was not added.\It already exists in a packing list.';
        ShipmentDateNotEqualToDateFilterErr: Label 'Shipment Date (%1) from Whse. Shipment is not equal to Date Filter (%2) from Freight List Document.', Comment = '%1 %2';
    begin
        //Warenausgang
        WarehouseShipmentHeader_PT.TestField("No.");
        WarehouseShipmentHeader_PT.TestField("Shipping Agent Code", FreightDocumentHeader_PT."Shipping Agent Code");
        if FreightDocumentHeader_PT."Shipping Agent Service Code" <> '' then
            WarehouseShipmentHeader_PT.TestField("Shipping Agent Service Code", FreightDocumentHeader_PT."Shipping Agent Service Code");

        if FreightDocumentHeader_PT."Customer No." <> '' then
            WarehouseShipmentHeader_PT.TestField("BET FN Destination No", FreightDocumentHeader_PT."Customer No.");

        WarehouseShipmentHeader_PT.SetFilter("Shipment Date", FreightDocumentHeader_PT."Shipment Date Filter");
        if WarehouseShipmentHeader_PT.IsEmpty() then
            Error(ShipmentDateNotEqualToDateFilterErr, WarehouseShipmentHeader_PT."Shipment Date", FreightDocumentHeader_PT."Shipment Date Filter");

        WarehouseShipmentHeader_PT.CalcFields("BET FN Total Quantity");
        if not ExitsSourceDocumentInFreightDocument(Database::"Warehouse Shipment Header", 0, WarehouseShipmentHeader_PT."No.") and
           not ExitsSourceDocumentInFreightDocumentArchive(Database::"Warehouse Shipment Header", 0, WarehouseShipmentHeader_PT."No.")
        then begin
            InsertSourceDocument(FreightDocumentHeader_PT,
                                 3,
                                 Database::"Warehouse Shipment Header",
                                 0,
                                 WarehouseShipmentHeader_PT."No.",
                                 WarehouseShipmentHeader_PT."BET FN Destination No",
                                 0, //Gewicht
                                 WarehouseShipmentHeader_PT."BET FN Total Quantity",
                                 WarehouseShipmentHeader_PT."Shipment Date",
                                 WarehouseShipmentHeader_PT."No.",
                                 NextLineNo_P
                                 );
            exit;
        end;

        if SingleCall_P then
            Error(DocumentNotAddedErr);
    end;

    local procedure GetPostedWhseShipmentDocuments(FreightDocumentHeader_PT: Record "BET FN Freight Document Header")
    var
        PostedWhseShipmentHeader_LT: Record "Posted Whse. Shipment Header";
        DialogMgt_LC: Codeunit "BET FN Dialog Mgt";
        NextLineNo_L: Integer;
        PostedWHSShipmentsAddedTxt: Label 'Adding Posted Warehouse Shipments.';
    begin
        //geb. Warenausgang
        PostedWhseShipmentHeader_LT.Reset();
        PostedWhseShipmentHeader_LT.SetRange("Shipping Agent Code", FreightDocumentHeader_PT."Shipping Agent Code");
        if FreightDocumentHeader_PT."Shipping Agent Service Code" <> '' then
            PostedWhseShipmentHeader_LT.SetRange("Shipping Agent Service Code", FreightDocumentHeader_PT."Shipping Agent Service Code");

        if FreightDocumentHeader_PT."Customer No." <> '' then
            PostedWhseShipmentHeader_LT.SetRange("BET FN Destination No", FreightDocumentHeader_PT."Customer No.");

        PostedWhseShipmentHeader_LT.SetFilter("Shipment Date", FreightDocumentHeader_PT."Shipment Date Filter");
        OnGetPostedWhseShipmentDocumentsOnAfterPackageHeaderSetFilter(FreightDocumentHeader_PT, PostedWhseShipmentHeader_LT);
        NextLineNo_L := 10000;
        if PostedWhseShipmentHeader_LT.FindSet(true) then begin
            Clear(DialogMgt_LC);
            DialogMgt_LC.OpenDialog(PostedWhseShipmentHeader_LT.Count(), PostedWHSShipmentsAddedTxt);
            repeat
                DialogMgt_LC.UpdateDialog(0);
                GetPostedWhseShipmentDocument(FreightDocumentHeader_PT, PostedWhseShipmentHeader_LT, false, NextLineNo_L);
            until PostedWhseShipmentHeader_LT.Next() = 0;
            DialogMgt_LC.CloseDialog();
        end;
    end;

    local procedure GetPostedWhseShipmentDocument(FreightDocumentHeader_PT: Record "BET FN Freight Document Header"; PostedWhseShipmentHeader_PT: Record "Posted Whse. Shipment Header"; SingleCall_P: Boolean; var NextLineNo_P: Integer)
    var
        DocumentNotAddedErr: Label 'Document was not added.\It already exists in a packing list.';
        ShipmentDateNotEqualToDateFilterErr: Label 'Shipment Date (%1) from posted Whse. Shipment is not equal to Date Filter (%2) from Freight List Document.', Comment = '%1 %2';
    begin
        //geb. Warenausgänge
        PostedWhseShipmentHeader_PT.TestField("No.");
        PostedWhseShipmentHeader_PT.TestField("Shipping Agent Code", FreightDocumentHeader_PT."Shipping Agent Code");
        if FreightDocumentHeader_PT."Shipping Agent Service Code" <> '' then
            PostedWhseShipmentHeader_PT.TestField("Shipping Agent Service Code", FreightDocumentHeader_PT."Shipping Agent Service Code");

        if FreightDocumentHeader_PT."Customer No." <> '' then
            PostedWhseShipmentHeader_PT.TestField("BET FN Destination No", FreightDocumentHeader_PT."Customer No.");

        PostedWhseShipmentHeader_PT.SetFilter("Shipment Date", FreightDocumentHeader_PT."Shipment Date Filter");
        if PostedWhseShipmentHeader_PT.IsEmpty() then
            Error(ShipmentDateNotEqualToDateFilterErr, PostedWhseShipmentHeader_PT."Shipment Date", FreightDocumentHeader_PT."Shipment Date Filter");

        PostedWhseShipmentHeader_PT.CalcFields("BET FN Total Quantity");
        if not ExitsSourceDocumentInFreightDocument(Database::"Posted Whse. Shipment Header", 0, PostedWhseShipmentHeader_PT."No.") and
           not ExitsSourceDocumentInFreightDocumentArchive(Database::"Posted Whse. Shipment Header", 0, PostedWhseShipmentHeader_PT."No.")
        then begin
            InsertSourceDocument(FreightDocumentHeader_PT,
                                 4,
                                 Database::"Posted Whse. Shipment Header",
                                 0,
                                 PostedWhseShipmentHeader_PT."No.",
                                 PostedWhseShipmentHeader_PT."BET FN Destination No",
                                 0, //Gewicht
                                 PostedWhseShipmentHeader_PT."BET FN Total Quantity",
                                 PostedWhseShipmentHeader_PT."Shipment Date",
                                 PostedWhseShipmentHeader_PT."No.",
                                 NextLineNo_P
                                 );
            exit;
        end;

        if SingleCall_P then
            Error(DocumentNotAddedErr);
    end;

    procedure ReleaseDocument(var FreightDocumentHeader_PT: Record "BET FN Freight Document Header"; Confirm_P: Boolean)
    var
        ConfirmManagement: Codeunit "Confirm Management";
        CancelledByUserErr: Label 'Canceled by User.';
        NothingToReleaseErr: Label 'There is nothing to release.';
        ReleaseDocumentQst: Label 'Do you want to release the Documentt %1?\Continue?', Comment = '%1';
    begin
        if FreightDocumentHeader_PT.Status = FreightDocumentHeader_PT.Status::Released then
            exit;

        if not ExistsFreightDocumentLines(FreightDocumentHeader_PT) then begin
            if not Confirm_P then
                exit;
            Error(NothingToReleaseErr);
        end;

        if Confirm_P then
            if not ConfirmManagement.GetResponse(StrSubstNo(ReleaseDocumentQst, FreightDocumentHeader_PT."No."), true) then
                Error(CancelledByUserErr);

        CheckAssignedLogisticDocumentCompletely(FreightDocumentHeader_PT);

        //Prüfung, wenn Pakete, oder geb. Pakete, das diese zusammen gehören
        FreightDocumentHeader_PT.Validate(Status, FreightDocumentHeader_PT.Status::Released);
        FreightDocumentHeader_PT.Modify();
    end;

    procedure UnReleaseDocument(var FreightDocumentHeader_PT: Record "BET FN Freight Document Header"; Confirm_P: Boolean)
    var
        ConfirmManagement: Codeunit "Confirm Management";
        CancelledByUserErr: Label 'Canceled by User.';
        UnreleaseDocumentQst: Label 'Do you want to reopen the Document %1?\Continue?', Comment = '%1';
    begin
        if FreightDocumentHeader_PT.Status = FreightDocumentHeader_PT.Status::Open then
            exit;

        FreightDocumentHeader_PT.TestField("Printed by user", '');
        if Confirm_P then
            if not ConfirmManagement.GetResponse(StrSubstNo(UnreleaseDocumentQst, FreightDocumentHeader_PT."No."), true) then
                Error(CancelledByUserErr);

        FreightDocumentHeader_PT.Validate(Status, FreightDocumentHeader_PT.Status::Open);
        FreightDocumentHeader_PT.Modify();
    end;

    procedure InsertFreightDocumentLineFromScanfield(FreightDocumentHeader_PT: Record "BET FN Freight Document Header"; Barcode_P: Code[20]; Cancel_P: Boolean)
    var
        FreightDocumentLine_LT: Record "BET FN Freight Document Line";
        PackageHeader_LT: Record "BET FN Package Header";
        PackageHeaderArchive_LT: Record "BET FN Package Header Archive";
        PostedWhseShipmentHeader_LT: Record "Posted Whse. Shipment Header";
        WarehouseShipmentHeader_LT: Record "Warehouse Shipment Header";
        NextLineNo_L: Integer;
        UnknownBarcodeErr: Label 'Unknown Barcode.';
        Type_L: Option " ",Package,"Posted Package",Warehouse,"Posted Warehouse";
        IsHandled: Boolean;
    begin
        //Cancel_P vorgesehen, nicht umgesetzt
        if Barcode_P = '' then
            exit;
        FreightDocumentHeader_PT.TestField(Status, FreightDocumentHeader_PT.Status::Open);

        FreightDocumentLine_LT.Reset();
        FreightDocumentLine_LT.SetRange("Document No.", FreightDocumentHeader_PT."No.");
        if FreightDocumentLine_LT.FindLast() then;
        NextLineNo_L := FreightDocumentLine_LT."Line No." + 10000;

        IsHandled := false;
        OnInsertFreightDocumentLineFromScanfieldBeforeGetDocument(FreightDocumentHeader_PT, Barcode_P, NextLineNo_L, Cancel_P, IsHandled);
        if IsHandled then
            exit;

        case true of
            PackageHeader_LT.Get(Barcode_P):
                begin
                    Type_L := Type_L::Package;
                    CheckIsTypAllowed(FreightDocumentHeader_PT, Type_L, true);
                    GetPackageDocument(FreightDocumentHeader_PT, PackageHeader_LT, true, NextLineNo_L);
                end;
            PackageHeaderArchive_LT.Get(Barcode_P):
                begin
                    Type_L := Type_L::"Posted Package";
                    CheckIsTypAllowed(FreightDocumentHeader_PT, Type_L, true);
                    GetPostedPackageDocument(FreightDocumentHeader_PT, PackageHeaderArchive_LT, true, NextLineNo_L);
                end;
            WarehouseShipmentHeader_LT.Get(Barcode_P):
                begin
                    Type_L := Type_L::Warehouse;
                    CheckIsTypAllowed(FreightDocumentHeader_PT, Type_L, true);
                    GetWarehouseShipmentDocument(FreightDocumentHeader_PT, WarehouseShipmentHeader_LT, true, NextLineNo_L);
                end;
            PostedWhseShipmentHeader_LT.Get(Barcode_P):
                begin
                    Type_L := Type_L::"Posted Warehouse";
                    CheckIsTypAllowed(FreightDocumentHeader_PT, Type_L, true);
                    GetPostedWhseShipmentDocument(FreightDocumentHeader_PT, PostedWhseShipmentHeader_LT, true, NextLineNo_L);
                end;
            else
                Error(UnknownBarcodeErr);
        end;
    end;

    local procedure InsertSourceDocument(FreightDocumentHeader_PT: Record "BET FN Freight Document Header"; Type_P: Option " ",Package,"Posted Package",Warehouse,"Posted Warehouse"; SourceType_P: Integer; SourceSubtype_P: Integer; SourceNo_P: Code[20]; DestinationNo_P: Code[20]; Weight_P: Decimal; Quantity_P: Decimal; ShipmentDate_P: Date; LogisticDocument_P: Code[20]; var NextLine_P: Integer)
    var
        FreightDocumentLine_LT: Record "BET FN Freight Document Line";
    begin

        FreightDocumentLine_LT.Init();
        FreightDocumentLine_LT."Document No." := FreightDocumentHeader_PT."No.";
        FreightDocumentLine_LT."Line No." := NextLine_P;
        FreightDocumentLine_LT.Type := Type_P;
        FreightDocumentLine_LT."Source Type" := SourceType_P;
        FreightDocumentLine_LT."Source Subtype" := SourceSubtype_P;
        FreightDocumentLine_LT."Source No." := SourceNo_P;
        FreightDocumentLine_LT.Weight := Weight_P;
        FreightDocumentLine_LT."Destination No." := DestinationNo_P;
        FreightDocumentLine_LT.Quantity := Quantity_P;
        FreightDocumentLine_LT."Shipment Date" := ShipmentDate_P;
        FreightDocumentLine_LT."Logistic Document" := LogisticDocument_P;

        OnInsertDOurceDocumentOnBeforeInsertFreightDocumentLine(FreightDocumentLine_LT);

        FreightDocumentLine_LT.Insert();
        NextLine_P += 1000;
    end;

    local procedure ExitsSourceDocumentInFreightDocument(SourceType_P: Integer; SourceSubtype_P: Integer; SourceNo_P: Code[20]): Boolean
    var
        FreightDocumentLine_LT: Record "BET FN Freight Document Line";
    begin
        FreightDocumentLine_LT.Reset();
        FreightDocumentLine_LT.SetCurrentKey("Source Type", "Source Subtype", "Source No.");
        FreightDocumentLine_LT.SetRange("Source Type", SourceType_P);
        FreightDocumentLine_LT.SetRange("Source Subtype", SourceSubtype_P);
        FreightDocumentLine_LT.SetRange("Source No.", SourceNo_P);
        exit(not FreightDocumentLine_LT.IsEmpty());
    end;

    local procedure ExitsSourceDocumentInFreightDocumentArchive(SourceType_P: Integer; SourceSubtype_P: Integer; SourceNo_P: Code[20]): Boolean
    var
        FreightDocumentLineArchive_LT: Record "BET FN Freight Doc Ln Arch";
    begin
        FreightDocumentLineArchive_LT.Reset();
        FreightDocumentLineArchive_LT.SetCurrentKey("Source Type", "Source Subtype", "Source No.");
        FreightDocumentLineArchive_LT.SetRange("Source Type", SourceType_P);
        FreightDocumentLineArchive_LT.SetRange("Source Subtype", SourceSubtype_P);
        FreightDocumentLineArchive_LT.SetRange("Source No.", SourceNo_P);
        exit(not FreightDocumentLineArchive_LT.IsEmpty());
    end;

    procedure ExistsFreightDocumentLines(FreightDocumentHeader_PT: Record "BET FN Freight Document Header"): Boolean
    var
        FreightDocumentLine_LT: Record "BET FN Freight Document Line";
    begin
        FreightDocumentLine_LT.Reset();
        FreightDocumentLine_LT.SetRange("Document No.", FreightDocumentHeader_PT."No.");
        exit(not FreightDocumentLine_LT.IsEmpty());
    end;

    procedure OpenSourceDocument(FreightDocumentLine_PT: Record "BET FN Freight Document Line")
    var
        PackageHeader_LT: Record "BET FN Package Header";
        PackageHeaderArchive_LT: Record "BET FN Package Header Archive";
        PostedWhseShipmentHeader_LT: Record "Posted Whse. Shipment Header";
        WarehouseShipmentHeader_LT: Record "Warehouse Shipment Header";
        Package_LP: Page "BET FN Package";
        PackageArchive_LP: Page "BET FN Package Archive";
        PostedWhseShipment_LP: Page "Posted Whse. Shipment";
        WarehouseShipment_LP: Page "Warehouse Shipment";
    begin
        case FreightDocumentLine_PT.Type of
            FreightDocumentLine_PT.Type::Package:
                begin
                    PackageHeader_LT.Get(FreightDocumentLine_PT."Source No.");
                    Package_LP.SetRecord(PackageHeader_LT);
                    Package_LP.RunModal();
                end;

            FreightDocumentLine_PT.Type::"Posted Package":
                begin
                    PackageHeaderArchive_LT.Get(FreightDocumentLine_PT."Source No.");
                    PackageArchive_LP.SetRecord(PackageHeaderArchive_LT);
                    PackageArchive_LP.RunModal();
                end;

            FreightDocumentLine_PT.Type::Warehouse:
                begin
                    WarehouseShipmentHeader_LT.Get(FreightDocumentLine_PT."Source No.");
                    WarehouseShipment_LP.SetRecord(WarehouseShipmentHeader_LT);
                    WarehouseShipment_LP.RunModal();
                end;

            FreightDocumentLine_PT.Type::"Posted Warehouse":
                begin
                    PostedWhseShipmentHeader_LT.Get(FreightDocumentLine_PT."Source No.");
                    PostedWhseShipment_LP.SetRecord(PostedWhseShipmentHeader_LT);
                    PostedWhseShipment_LP.RunModal();
                end;
        end;
    end;

    procedure OpenLogisticDocument(FreightDocumentLine_PT: Record "BET FN Freight Document Line")
    var
        PackageHeader_LT: Record "BET FN Package Header";
        PackageHeaderArchive_LT: Record "BET FN Package Header Archive";
        PostedWhseShipmentHeader_LT: Record "Posted Whse. Shipment Header";
        WarehouseShipmentHeader_LT: Record "Warehouse Shipment Header";
        PostedWhseShipment_LP: Page "Posted Whse. Shipment";
        WarehouseShipment_LP: Page "Warehouse Shipment";
    begin
        case FreightDocumentLine_PT.Type of
            FreightDocumentLine_PT.Type::Package:
                begin
                    PackageHeader_LT.Get(FreightDocumentLine_PT."Source No.");
                    WarehouseShipmentHeader_LT.Get(FreightDocumentLine_PT."Logistic Document");
                    WarehouseShipment_LP.SetRecord(WarehouseShipmentHeader_LT);
                    WarehouseShipment_LP.RunModal();
                end;

            FreightDocumentLine_PT.Type::"Posted Package":
                begin
                    PackageHeaderArchive_LT.Get(FreightDocumentLine_PT."Source No.");
                    PostedWhseShipmentHeader_LT.Get(FreightDocumentLine_PT."Logistic Document");
                    PostedWhseShipment_LP.SetRecord(PostedWhseShipmentHeader_LT);
                    PostedWhseShipment_LP.RunModal();
                end;

            FreightDocumentLine_PT.Type::Warehouse:
                begin
                    WarehouseShipmentHeader_LT.Get(FreightDocumentLine_PT."Source No.");
                    WarehouseShipment_LP.SetRecord(WarehouseShipmentHeader_LT);
                    WarehouseShipment_LP.RunModal();
                end;

            FreightDocumentLine_PT.Type::"Posted Warehouse":
                begin
                    PostedWhseShipmentHeader_LT.Get(FreightDocumentLine_PT."Source No.");
                    PostedWhseShipment_LP.SetRecord(PostedWhseShipmentHeader_LT);
                    PostedWhseShipment_LP.RunModal();
                end;
        end;
    end;

    procedure OpenSourceDocumentArchive(FreightDocumentLineArchive_PT: Record "BET FN Freight Doc Ln Arch")
    var
        PackageHeader_LT: Record "BET FN Package Header";
        PackageHeaderArchive_LT: Record "BET FN Package Header Archive";
        PostedWhseShipmentHeader_LT: Record "Posted Whse. Shipment Header";
        WarehouseShipmentHeader_LT: Record "Warehouse Shipment Header";
        Package_LP: Page "BET FN Package";
        PackageArchive_LP: Page "BET FN Package Archive";
        PostedWhseShipment_LP: Page "Posted Whse. Shipment";
        WarehouseShipment_LP: Page "Warehouse Shipment";
    begin
        case FreightDocumentLineArchive_PT.Type of
            FreightDocumentLineArchive_PT.Type::Package:
                if PackageHeader_LT.Get(FreightDocumentLineArchive_PT."Source No.") then begin
                    Package_LP.SetRecord(PackageHeader_LT);
                    Package_LP.RunModal();
                end else begin
                    PackageHeaderArchive_LT.Get(FreightDocumentLineArchive_PT."Source No.");
                    PackageArchive_LP.SetRecord(PackageHeaderArchive_LT);
                    PackageArchive_LP.RunModal();
                end;

            FreightDocumentLineArchive_PT.Type::"Posted Package":
                begin
                    PackageHeaderArchive_LT.Get(FreightDocumentLineArchive_PT."Source No.");
                    PackageArchive_LP.SetRecord(PackageHeaderArchive_LT);
                    PackageArchive_LP.RunModal();
                end;

            FreightDocumentLineArchive_PT.Type::Warehouse:
                if WarehouseShipmentHeader_LT.Get(FreightDocumentLineArchive_PT."Source No.") then begin
                    WarehouseShipment_LP.SetRecord(WarehouseShipmentHeader_LT);
                    WarehouseShipment_LP.RunModal();
                end else begin
                    PostedWhseShipmentHeader_LT.Get(FreightDocumentLineArchive_PT."Posted Logistic Document");
                    PostedWhseShipment_LP.SetRecord(PostedWhseShipmentHeader_LT);
                    PostedWhseShipment_LP.RunModal();
                end;

            FreightDocumentLineArchive_PT.Type::"Posted Warehouse":
                begin
                    PostedWhseShipmentHeader_LT.Get(FreightDocumentLineArchive_PT."Source No.");
                    PostedWhseShipment_LP.SetRecord(PostedWhseShipmentHeader_LT);
                    PostedWhseShipment_LP.RunModal();
                end;
        end;
    end;

    procedure OpenLogisticDocumentArchive(FreightDocumentLineArchive_PT: Record "BET FN Freight Doc Ln Arch")
    var
        PackageHeader_LT: Record "BET FN Package Header";
        PackageHeaderArchive_LT: Record "BET FN Package Header Archive";
        PostedWhseShipmentHeader_LT: Record "Posted Whse. Shipment Header";
        WarehouseShipmentHeader_LT: Record "Warehouse Shipment Header";
        PostedWhseShipment_LP: Page "Posted Whse. Shipment";
        WarehouseShipment_LP: Page "Warehouse Shipment";
    begin
        case FreightDocumentLineArchive_PT.Type of
            FreightDocumentLineArchive_PT.Type::Package:
                if PackageHeader_LT.Get(FreightDocumentLineArchive_PT."Source No.") then begin
                    WarehouseShipmentHeader_LT.Get(FreightDocumentLineArchive_PT."Logistic Document");
                    WarehouseShipment_LP.SetRecord(WarehouseShipmentHeader_LT);
                    WarehouseShipment_LP.RunModal();
                end else begin
                    PackageHeaderArchive_LT.Get(FreightDocumentLineArchive_PT."Source No.");
                    PostedWhseShipmentHeader_LT.Get(FreightDocumentLineArchive_PT."Posted Logistic Document");
                    PostedWhseShipment_LP.SetRecord(PostedWhseShipmentHeader_LT);
                    PostedWhseShipment_LP.RunModal();
                end;

            FreightDocumentLineArchive_PT.Type::"Posted Package":
                begin
                    PackageHeaderArchive_LT.Get(FreightDocumentLineArchive_PT."Source No.");
                    PostedWhseShipmentHeader_LT.Get(FreightDocumentLineArchive_PT."Logistic Document");
                    PostedWhseShipment_LP.SetRecord(PostedWhseShipmentHeader_LT);
                    PostedWhseShipment_LP.RunModal();
                end;

            FreightDocumentLineArchive_PT.Type::Warehouse:
                if WarehouseShipmentHeader_LT.Get(FreightDocumentLineArchive_PT."Source No.") then begin
                    WarehouseShipment_LP.SetRecord(WarehouseShipmentHeader_LT);
                    WarehouseShipment_LP.RunModal();
                end else begin
                    PostedWhseShipmentHeader_LT.Get(FreightDocumentLineArchive_PT."Posted Logistic Document");
                    PostedWhseShipment_LP.SetRecord(PostedWhseShipmentHeader_LT);
                    PostedWhseShipment_LP.RunModal();
                end;

            FreightDocumentLineArchive_PT.Type::"Posted Warehouse":
                begin
                    PostedWhseShipmentHeader_LT.Get(FreightDocumentLineArchive_PT."Source No.");
                    PostedWhseShipment_LP.SetRecord(PostedWhseShipmentHeader_LT);
                    PostedWhseShipment_LP.RunModal();
                end;
        end;
    end;

    local procedure CheckAssignedLogisticDocumentCompletely(FreightDocumentHeader_PT: Record "BET FN Freight Document Header")
    var
        CheckFreightDocumentLine_LT: Record "BET FN Freight Document Line";
        FreightDocumentLine_LT: Record "BET FN Freight Document Line";
        PackageHeader_LT: Record "BET FN Package Header";
        PackageHeaderArchive_LT: Record "BET FN Package Header Archive";
        TempWarehouseShipmentHeader_LTT: Record "Warehouse Shipment Header" temporary;
        NotEveryPackageAddedToPostedWHSShipmentErr: Label 'Not all packages of posted warehouse shipment %1 were added to a packing list.\\Packing list: %2 packages \Posted warehouse shipment: %3 packages.', Comment = '%1 %2 %3';
        NotEveryPackageAddedToWHSShipmentErr: Label 'Not all packages of warehouse shipment %1 were added to a packing list.\\Packing list: %2 packages \Warehouse shipment: %3 packages.', Comment = '%1 %2 %3';
        ProgrammingErrorErr: Label 'Programming Error';
    begin
        //Prüfen, das alle vom Typ Pakete oder geb. Pakete enthaltene WA's/ geb. WA's auch alle Pakete in der Liste sind.
        FreightDocumentLine_LT.Reset();
        FreightDocumentLine_LT.SetRange("Document No.", FreightDocumentHeader_PT."No.");
        FreightDocumentLine_LT.SetFilter(Type, '%1|%2', FreightDocumentLine_LT.Type::Package, FreightDocumentLine_LT.Type::"Posted Package");
        if FreightDocumentLine_LT.IsEmpty() then
            exit;

        //Welche WA's sind betroffen / sammeln
        TempWarehouseShipmentHeader_LTT.Reset();
        TempWarehouseShipmentHeader_LTT.DeleteAll();
        if not TempWarehouseShipmentHeader_LTT.IsTemporary() then
            Error(ProgrammingErrorErr);

        FreightDocumentLine_LT.FindSet(false);
        repeat
            if not TempWarehouseShipmentHeader_LTT.Get(FreightDocumentLine_LT."Logistic Document") then begin
                TempWarehouseShipmentHeader_LTT.Init();
                TempWarehouseShipmentHeader_LTT."No." := FreightDocumentLine_LT."Logistic Document";
                TempWarehouseShipmentHeader_LTT."Create Posted Header" := FreightDocumentLine_LT.Type = FreightDocumentLine_LT.Type::"Posted Package";
                TempWarehouseShipmentHeader_LTT.Insert();
            end;
        until FreightDocumentLine_LT.Next() = 0;


        //Zu einem WA / geb. WA alle Pakete vorhanden im Beleg
        TempWarehouseShipmentHeader_LTT.Reset();
        TempWarehouseShipmentHeader_LTT.FindSet();
        repeat
            //Ladelistenzeile pro WA
            CheckFreightDocumentLine_LT.Reset();
            CheckFreightDocumentLine_LT.SetRange("Document No.", FreightDocumentHeader_PT."No.");
            CheckFreightDocumentLine_LT.SetRange("Logistic Document", TempWarehouseShipmentHeader_LTT."No.");

            if TempWarehouseShipmentHeader_LTT."Create Posted Header" then begin
                //geb Pakete zu einem WA
                PackageHeaderArchive_LT.Reset();
                PackageHeaderArchive_LT.SetCurrentKey("Posted Ship. No.");
                PackageHeaderArchive_LT.SetRange("Posted Ship. No.", TempWarehouseShipmentHeader_LTT."No.");

                if PackageHeaderArchive_LT.Count() <> CheckFreightDocumentLine_LT.Count() then
                    Error(NotEveryPackageAddedToPostedWHSShipmentErr, TempWarehouseShipmentHeader_LTT."No.", CheckFreightDocumentLine_LT.Count(), PackageHeaderArchive_LT.Count());
            end else begin
                //Pakete zu einem WA
                PackageHeader_LT.Reset();
                PackageHeader_LT.SetCurrentKey("Shipment No.");
                PackageHeader_LT.SetRange("Shipment No.", TempWarehouseShipmentHeader_LTT."No.");

                if PackageHeader_LT.Count() <> CheckFreightDocumentLine_LT.Count() then
                    Error(NotEveryPackageAddedToWHSShipmentErr, TempWarehouseShipmentHeader_LTT."No.", CheckFreightDocumentLine_LT.Count(), PackageHeader_LT.Count());
            end;
        until TempWarehouseShipmentHeader_LTT.Next() = 0;
    end;

    local procedure CheckIsTypAllowed(FreightDocumentHeader_PT: Record "BET FN Freight Document Header"; Type_P: Option " ",Package,"Posted Package",Warehouse,"Posted Warehouse"; ShowError_P: Boolean): Boolean
    var
        FreightDocumentLine_LT: Record "BET FN Freight Document Line";
        TypeIsNotAllowedErr: Label 'Type %1 is not allowed. \There are lines of type %2 in the document.', Comment = '%1 %2';
        TypeCap_L: Text;
    begin
        if not ExistsFreightDocumentLines(FreightDocumentHeader_PT) then
            exit(true);

        FreightDocumentLine_LT.Reset();
        FreightDocumentLine_LT.SetRange("Document No.", FreightDocumentHeader_PT."No.");
        FreightDocumentLine_LT.SetFilter(Type, '<>%1', Type_P);
        if FreightDocumentLine_LT.IsEmpty() then
            exit(true);

        if ShowError_P then begin
            FreightDocumentLine_LT.FindFirst();
            case Type_P of
                Type_P::Package:
                    TypeCap_L := Format(FreightDocumentLine_LT.Type::Package);
                Type_P::"Posted Package":
                    TypeCap_L := Format(FreightDocumentLine_LT.Type::"Posted Package");
                Type_P::"Posted Warehouse":
                    TypeCap_L := Format(FreightDocumentLine_LT.Type::"Posted Warehouse");
                Type_P::Warehouse:
                    TypeCap_L := Format(FreightDocumentLine_LT.Type::Warehouse);
            end;
            Error(TypeIsNotAllowedErr, TypeCap_L, Format(FreightDocumentLine_LT.Type));
        end;


        exit(false);
    end;

    [IntegrationEvent(false, false)]
    local procedure OnInsertDOurceDocumentOnBeforeInsertFreightDocumentLine(var BETFNFreightDocumentLine: Record "BET FN Freight Document Line")
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnGetPostedPackageDocumentsOnAfterPackageHeaderSetFilter(var BETFNFreightDocumentHeader: Record "BET FN Freight Document Header"; var BETFNPackageHeaderArchive: Record "BET FN Package Header Archive")
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnGetPackageDocumentsOnAfterPackageHeaderSetFilter(var BETFNFreightDocumentHeader: Record "BET FN Freight Document Header"; var BETFNPackageHeader: Record "BET FN Package Header")
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnGetWhseShipmentDocumentsOnAfterPackageHeaderSetFilter(var BETFNFreightDocumentHeader: Record "BET FN Freight Document Header"; var WarehouseShipmentHeader: Record "Warehouse Shipment Header")
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnGetPostedWhseShipmentDocumentsOnAfterPackageHeaderSetFilter(var BETFNFreightDocumentHeader: Record "BET FN Freight Document Header"; var PostedWhseShipmentHeader: Record "Posted Whse. Shipment Header")
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnBeforeSelection(var BETFNFreightDocumentHeader: Record "BET FN Freight Document Header"; var Selection: Integer; var IsHandled: Boolean)
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnBeforeCheckPackageHeaderArchive(var BETFNPackageHeaderArchive: Record "BET FN Package Header Archive"; var BETFNFreightDocumentHeader: Record "BET FN Freight Document Header"; SingleCall: Boolean; var NextLineNo: Integer)
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnBeforeInsertSourceDocument(var BETFNFreightDocumentHeader: Record "BET FN Freight Document Header"; var BETFNPackageHeaderArchive: Record "BET FN Package Header Archive"; var NextLineNo_P: Integer; var IsHandled: Boolean)
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnInsertFreightDocumentLineFromScanfieldBeforeGetDocument(FreightDocumentHeader_PT: Record "BET FN Freight Document Header"; Barcode_P: Code[20]; var NextLineNo_L: Integer; Cancel_P: Boolean; var IsHandled: Boolean)
    begin
    end;
}

