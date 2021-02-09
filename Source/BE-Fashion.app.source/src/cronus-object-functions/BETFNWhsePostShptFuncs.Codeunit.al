/// <summary>
/// [cronus-object-functions]
/// Modules: 
/// </summary>
codeunit 5079445 "BET FN Whse Post Shpt Funcs"
{
    // beterna SKe 10.05.2019 - erstellt.


    trigger OnRun()
    begin
    end;

    [Scope('OnPrem')]
    procedure CheckBeforePosting(var WarehouseShipmentLine_PT: Record "Warehouse Shipment Line")
    var
        WhseShptHeader_LT: Record "Warehouse Shipment Header";
        FashionSetup_LT: Record "BET FN Fashion Setup";
        CustomerBlockReasonMgt_LC: Codeunit "BET FN Customer Block Rsn Mgt";
        WhseShipmentMustBeReleasedBeforePrintingErr: Label 'Warehouse Shipment ''%1'' must be released before posting.', Comment = '%1';
    begin
        // beterna SKe 10.05.2019
        // FN-Prüfungen vor WA-Buchung
        WhseShptHeader_LT.Get(WarehouseShipmentLine_PT."No.");
        FashionSetup_LT.Get();
        if FashionSetup_LT."Check Whse. Ship. Status" and (WhseShptHeader_LT.Status = WhseShptHeader_LT.Status::Open) then
            Error(WhseShipmentMustBeReleasedBeforePrintingErr, WarehouseShipmentLine_PT."No.");
        if FashionSetup_LT."Check Whse. Ship Ship. Agent" then
            WhseShptHeader_LT.TestField("Shipping Agent Code");

        // WA-Sperre für Debitor prüfen
        CustomerBlockReasonMgt_LC.CheckCustomerBlockedOnBeforePostWhseShpt(WhseShptHeader_LT);

        // Restmenge vs. Paketmenge prüfen
        CheckQty_FN(WhseShptHeader_LT);

        // Prüfen, ob Etikettendruckauftrag erstellt wurde
        CheckPrintJobWhsShipment(WhseShptHeader_LT);
    end;

    [Scope('OnPrem')]
    procedure CheckQty_FN(WhsShipHeader_PT: Record "Warehouse Shipment Header")
    var
        PackageLine_LT: Record "BET FN Package Line";
        QuantityWhseShipmentQst: Label 'Attention: Quantity in Warehouse Shipment %1, Quantity in Package %2. Post anyway?', Comment = '%1 %2';
        CancelledByUserErr: Label 'Cancelled by User.';
    begin
        // beterna SKe 10.05.2019 aus CU 5763
        // Prüfen, ob Menge im Paket kleiner als Restmenge ist
        WhsShipHeader_PT.CalcFields("BET FN Total Quantity Outstd");
        PackageLine_LT.Reset();
        PackageLine_LT.SetCurrentKey("Shipment No.");
        PackageLine_LT.SetRange("Shipment No.", WhsShipHeader_PT."No.");
        if PackageLine_LT.IsEmpty() then
            exit;

        PackageLine_LT.CalcSums(Quantity);

        if PackageLine_LT.Quantity < WhsShipHeader_PT."BET FN Total Quantity Outstd" then
            if not Confirm(StrSubstNo(QuantityWhseShipmentQst, WhsShipHeader_PT."BET FN Total Quantity Outstd", PackageLine_LT.Quantity)) then
                Error(CancelledByUserErr);
    end;

    [Scope('OnPrem')]
    procedure PreparePosting_FN(var WhseShpmtLine_PT: Record "Warehouse Shipment Line")
    var
        WhseShpmtHeader_LT: Record "Warehouse Shipment Header";
        WhsShipLine_LT: Record "Warehouse Shipment Line";
        PackageLine_LT: Record "BET FN Package Line";
        WhseFreightCostMgt_LC: Codeunit "BET FN Warehouse Frt Cst Mgt";
        PostWhseFromPackage_L: Boolean;
    begin
        // beterna SKe 10.05.2019 aus CU 5763
        // - "Zu liefern" mit 0 o. Paketmenge initialisieren
        // - Frachtkosten berechnen
        WhseShpmtHeader_LT.Get(WhseShpmtLine_PT."No.");
        WhseShpmtHeader_LT.Validate("Posting Date", WorkDate());
        WhseShpmtHeader_LT.Modify();

        PostWhseFromPackage_L := PackageLine_LT.PackageLinesExistingForWhseDoc(WhseShpmtHeader_LT."No.");

        if PostWhseFromPackage_L then begin
            // "Zu liefern" auf 0 setzen
            WhsShipLine_LT.Reset();
            WhsShipLine_LT.SetRange("No.", WhseShpmtLine_PT."No.");
            WhsShipLine_LT.FindSet(true, false);
            repeat
                WhsShipLine_LT.Validate("Qty. to Ship", 0);
                WhsShipLine_LT.Modify();
            until WhsShipLine_LT.Next() = 0;

            // "Zu liefern" aus Paketzeilen holen
            // wenn im Projekt die Anforderung besteht, gewisse Pakete nicht in die zu liefern Mengen zu übernehmen, dann ist die Schleife anzupassen, so dass über die Paketköpfe gelaufen wird
            WhsShipLine_LT.Reset();
            WhsShipLine_LT.SetRange("No.", WhseShpmtLine_PT."No.");
            WhsShipLine_LT.FindSet(true, false);
            repeat
                PackageLine_LT.Reset();
                PackageLine_LT.SetCurrentKey("Shipment No.", "Shipment Line No.");
                PackageLine_LT.SetRange("Shipment No.", WhsShipLine_LT."No.");
                PackageLine_LT.SetRange("Shipment Line No.", WhsShipLine_LT."Line No.");
                PackageLine_LT.CalcSums(Quantity);
                WhsShipLine_LT.Validate("Qty. to Ship", PackageLine_LT.Quantity);
                WhsShipLine_LT.Modify();
            until WhsShipLine_LT.Next() = 0;
        end;

        // Frachkosten berechnen
        Clear(WhseFreightCostMgt_LC);
        WhseFreightCostMgt_LC.CalculateFreightFromWhseDocument(Database::"Warehouse Shipment Header", WhseShpmtHeader_LT."No."); // BEDAV SF 01.03.16
    end;

    [Scope('OnPrem')]
    procedure FillFNFieldsInCreatePostedShptHeader(var PostedWhseShipmentHeader_PT: Record "Posted Whse. Shipment Header"; WhseShptHeader_PT: Record "Warehouse Shipment Header")
    begin
        // beterna SKe 10.05.2019
        // FN-Felder füllen in Posted Whse. Ship. Header CreatePostedShptHeader()
        PostedWhseShipmentHeader_PT."BET FN Allocation Document No" := WhseShptHeader_PT."BET FN Allocation Document No";
        PostedWhseShipmentHeader_PT."BET FN Source Type" := WhseShptHeader_PT."BET FN Source Type";
        PostedWhseShipmentHeader_PT."BET FN Source Subtype" := WhseShptHeader_PT."BET FN Source Subtype";
        PostedWhseShipmentHeader_PT."BET FN Source No" := WhseShptHeader_PT."BET FN Source No";
        PostedWhseShipmentHeader_PT."BET FN Source Document" := WhseShptHeader_PT."BET FN Source Document";
        PostedWhseShipmentHeader_PT."BET FN Destination Type" := WhseShptHeader_PT."BET FN Destination Type";
        PostedWhseShipmentHeader_PT."BET FN Destination No" := WhseShptHeader_PT."BET FN Destination No";
        PostedWhseShipmentHeader_PT."BET FN Payment Terms Code" := WhseShptHeader_PT."BET FN Payment Terms Code";
        PostedWhseShipmentHeader_PT."BET FN Payment Method Code" := WhseShptHeader_PT."BET FN Payment Method Code";
        PostedWhseShipmentHeader_PT."BET FN Currency Code" := WhseShptHeader_PT."BET FN Currency Code";
        PostedWhseShipmentHeader_PT."BET FN Picking List Printed" := WhseShptHeader_PT."BET FN Picking List Printed";
        PostedWhseShipmentHeader_PT."BET FN First Print D Pickg Lt" := WhseShptHeader_PT."BET FN First Print D Pickg Lt";
        PostedWhseShipmentHeader_PT."BET FN No Printed" := WhseShptHeader_PT."BET FN No Printed";
        PostedWhseShipmentHeader_PT."BET FN Ship To Code" := WhseShptHeader_PT."BET FN Ship To Code";  // BEDAV USC 19.09.14

        // BEDAV LT 30.10.14...
        PostedWhseShipmentHeader_PT."BET FN Ship To Name" := WhseShptHeader_PT."BET FN Ship To Name";
        PostedWhseShipmentHeader_PT."BET FN Ship To Name 2" := WhseShptHeader_PT."BET FN Ship To Name 2";
        PostedWhseShipmentHeader_PT."BET FN Ship To Address" := WhseShptHeader_PT."BET FN Ship To Address";
        PostedWhseShipmentHeader_PT."BET FN Ship To Address 2" := WhseShptHeader_PT."BET FN Ship To Address 2";
        PostedWhseShipmentHeader_PT."BET FN Ship To City" := WhseShptHeader_PT."BET FN Ship To City";
        PostedWhseShipmentHeader_PT."BET FN Ship To Contact" := WhseShptHeader_PT."BET FN Ship To Contact";
        PostedWhseShipmentHeader_PT."BET FN Ship To Posting Code" := WhseShptHeader_PT."BET FN Ship To Posting Code";
        PostedWhseShipmentHeader_PT."BET FN Ship To County" := WhseShptHeader_PT."BET FN Ship To County";
        PostedWhseShipmentHeader_PT."BET FN Ship To Cntry Rgn Code" := WhseShptHeader_PT."BET FN Ship To Cntry Rgn Code";
        // ...BEDAV LT 30.10.14

        // BEDAV SF 15.03.16...
        // FN Prepayment
        PostedWhseShipmentHeader_PT."BET FN Prepayment Necessary" := WhseShptHeader_PT."BET FN Prepayment Necessary";
        PostedWhseShipmentHeader_PT."BET FN Prepayment Invoice Pstd" := WhseShptHeader_PT."BET FN Prepayment Invoice Pstd";
        PostedWhseShipmentHeader_PT."BET FN Prepayment Cr Memo Pstd" := WhseShptHeader_PT."BET FN Prepayment Cr Memo Pstd";
        PostedWhseShipmentHeader_PT."BET FN Advance Prepayments" := WhseShptHeader_PT."BET FN Advance Prepayments";
        PostedWhseShipmentHeader_PT."BET FN Advance Prepayments Frm" := WhseShptHeader_PT."BET FN Advance Prepayments Frm";
        PostedWhseShipmentHeader_PT."BET FN Advance Prepayments At" := WhseShptHeader_PT."BET FN Advance Prepayments At";
        // ...BEDAV SF 15.03.16

        // FN SAL
        PostedWhseShipmentHeader_PT."BET FN Last Tracking ID" := WhseShptHeader_PT."BET FN Last Tracking ID";

        // [pmde]
        PostedWhseShipmentHeader_PT."BET FN Picking Type" := WhseShptHeader_PT."BET FN Picking Type"; //beterna SFI 09.04.20
    end;

    [Scope('OnPrem')]
    procedure AfterPostWhseShipment_FN(var WarehouseShipmentHeader_PT: Record "Warehouse Shipment Header")
    var
        PostedWhseShpmtHeader_LT: Record "Posted Whse. Shipment Header";
        ICPostingMgt_LC: Codeunit "BET FN Intercompany Post Mgt";
        WebshopMgt_LC: Codeunit "BET FN WS Mgt";
    begin
        // beterna SKe 10.05.2019
        // FN-Funktionalität nach WA-Buchung

        //  IF CreateInvoice_G then begin
        //    PostedWhseShpmtHeader_LT.Get(WhseShptHeader."Shipping No.");
        //    CreateInvoiceFromPstdWhseSh_FN(PostedWhseShpmtHeader_LT);
        //  END

        // [intercompany]
        if WarehouseShipmentHeader_PT."BET FN Source Type" = Database::"Sales Line" then  // BEDAV CLI 05.10.15 Ticket #544
            ICPostingMgt_LC.CallCreateSalesShpmtTrans(WarehouseShipmentHeader_PT."Shipping No.", false);

        // [be-commerce] Webshop Historie
        if WarehouseShipmentHeader_PT."Last Shipping No." <> '' then
            PostedWhseShpmtHeader_LT.Get(WarehouseShipmentHeader_PT."Last Shipping No.")
        else
            PostedWhseShpmtHeader_LT.Get(WarehouseShipmentHeader_PT."Shipping No.");
        WebshopMgt_LC.InsertHistoricalWhseShipmentHeader(PostedWhseShpmtHeader_LT);

        // [package] Pakete archivieren
        ArchivePackages(WarehouseShipmentHeader_PT);

        // [edi] EDI Exportposten erstellen
        CheckDESADV_FN(PostedWhseShpmtHeader_LT);
    end;

    local procedure ArchivePackages(WarehouseShipmentHeader_PT: Record "Warehouse Shipment Header")
    var
        PackageHeader_LT: Record "BET FN Package Header";
        PackageHeaderArchiv_LT: Record "BET FN Package Header Archive";
    begin
        // beterna SKe 10.05.2019
        // Pakete archivieren
        PackageHeader_LT.Reset();
        PackageHeader_LT.SetCurrentKey("Shipment No.");
        PackageHeader_LT.SetRange("Shipment No.", WarehouseShipmentHeader_PT."No.");
        if PackageHeader_LT.FindSet() then
            repeat
                Clear(PackageHeaderArchiv_LT);
                PackageHeader_LT."Posted Ship. No." := WarehouseShipmentHeader_PT."Shipping No.";  // BEDAV LT 30.10.14
                PackageHeaderArchiv_LT.ArchivePackage(PackageHeader_LT);
            until PackageHeader_LT.Next() = 0;
    end;

    local procedure CheckDESADV_FN(PostedWhseShpmtHeader_PT: Record "Posted Whse. Shipment Header")
    var
        EDIExportHandler_LT: Record "BET FN EDI Export Handler";
        EDIExportMgt_LC: Codeunit "BET FN EDI Export Mgt";
    begin
        // Fashion BEDAV BL 11.04.2016
        // OUT DESADV, OUT PRICAT Export
        EDIExportMgt_LC.CreateEdiExportHandlerEntry(Database::"Posted Whse. Shipment Header", 0, PostedWhseShpmtHeader_PT."No.",
                                                    EDIExportHandler_LT."EDI Document Type"::"OUT DESADV",
                                                    EDIExportHandler_LT, EDIExportHandler_LT.Status::Create, false, 3); //3: Whse. Shipment Post

        EDIExportMgt_LC.CreateEdiExportHandlerEntry(Database::"Posted Whse. Shipment Header", 0, PostedWhseShpmtHeader_PT."No.",
                                                    EDIExportHandler_LT."EDI Document Type"::"OUT PRICAT",
                                                    EDIExportHandler_LT, EDIExportHandler_LT.Status::Create, false, 3); //3: Whse. Shipment Post
    end;

    local procedure CheckPrintJobWhsShipment(WarehouseShipmentHeader_PT: Record "Warehouse Shipment Header")
    var
        Location_LT: Record Location;
        LabelPrintJobMgt_LC: Codeunit "BET FN Label Print Job Mgt";
        DocNotFoundQst: Label 'No label print job found for warehouse shipment %1. Should the warehouse shipment be posted?', Comment = '%1';
        DocNotFoundErr: Label 'No label print job found for warehouse shipment %1.', Comment = '%1';
    begin
        Location_LT.Reset();
        Location_LT.Get(WarehouseShipmentHeader_PT."Location Code");
        if not Location_LT."BET FN Chk PJ Exist Whse Shpt" then
            exit;

        if not LabelPrintJobMgt_LC.CheckIfPrintJobExists(Database::"Warehouse Shipment Header", 0, WarehouseShipmentHeader_PT."No.") then
            if not Confirm(DocNotFoundQst, false, WarehouseShipmentHeader_PT."No.") then
                Error(DocNotFoundErr, WarehouseShipmentHeader_PT."No.");
    end;
}

