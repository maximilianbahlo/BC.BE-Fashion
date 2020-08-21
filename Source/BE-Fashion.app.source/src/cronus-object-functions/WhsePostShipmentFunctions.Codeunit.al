codeunit 5079445 "Whse.-Post Shipment Functions"
{
    // beterna SKe 10.05.2019 - erstellt.


    trigger OnRun()
    begin
    end;

    [Scope('OnPrem')]
    procedure CheckBeforePosting(var WarehouseShipmentLine_PT: Record "Warehouse Shipment Line")
    var
        WhseShptHeader_LT: Record "Warehouse Shipment Header";
        FashionSetup_LT: Record "Fashion Setup";
        CustomerBlockReasonMgt_LC: Codeunit "Customer Block Reason Mgt.";
        LabelPrintJobMgt_LC: Codeunit "Label Print Job Mgt.";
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
        PackageLine_LT: Record "Package Line";
        QuantityWhseShipmentQst: Label 'Attention: Quantity in Warehouse Shipment %1, Quantity in Package %2. Post anyway?', Comment = '%1 %2';
        CancelledByUserErr: Label 'Cancelled by User.';
    begin
        // beterna SKe 10.05.2019 aus CU 5763
        // Prüfen, ob Menge im Paket kleiner als Restmenge ist
        WhsShipHeader_PT.CalcFields("Total Quantity Outstanding");
        PackageLine_LT.Reset();
        PackageLine_LT.SetCurrentKey("Shipment No.");
        PackageLine_LT.SetRange("Shipment No.", WhsShipHeader_PT."No.");
        if PackageLine_LT.IsEmpty() then
            exit;

        PackageLine_LT.CalcSums(Quantity);

        if PackageLine_LT.Quantity < WhsShipHeader_PT."Total Quantity Outstanding" then
            if not Confirm(StrSubstNo(QuantityWhseShipmentQst, WhsShipHeader_PT."Total Quantity Outstanding", PackageLine_LT.Quantity)) then
                Error(CancelledByUserErr);
    end;

    [Scope('OnPrem')]
    procedure PreparePosting_FN(var WhseShpmtLine_PT: Record "Warehouse Shipment Line")
    var
        WhseShpmtHeader_LT: Record "Warehouse Shipment Header";
        WhsShipLine_LT: Record "Warehouse Shipment Line";
        PackageLine_LT: Record "Package Line";
        WhseFreightCostMgt_LC: Codeunit "Whse. Freight Cost Mgt.";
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
        PostedWhseShipmentHeader_PT."Allocation Document No." := WhseShptHeader_PT."Allocation Document No.";
        PostedWhseShipmentHeader_PT."Source Type" := WhseShptHeader_PT."Source Type";
        PostedWhseShipmentHeader_PT."Source Subtype" := WhseShptHeader_PT."Source Subtype";
        PostedWhseShipmentHeader_PT."Source No." := WhseShptHeader_PT."Source No.";
        PostedWhseShipmentHeader_PT."Source Document" := WhseShptHeader_PT."Source Document";
        PostedWhseShipmentHeader_PT."Destination Type" := WhseShptHeader_PT."Destination Type";
        PostedWhseShipmentHeader_PT."Destination No." := WhseShptHeader_PT."Destination No.";
        PostedWhseShipmentHeader_PT."Payment Terms Code" := WhseShptHeader_PT."Payment Terms Code";
        PostedWhseShipmentHeader_PT."Payment Method Code" := WhseShptHeader_PT."Payment Method Code";
        PostedWhseShipmentHeader_PT."Currency Code" := WhseShptHeader_PT."Currency Code";
        PostedWhseShipmentHeader_PT."Pickinglist Printed" := WhseShptHeader_PT."Pickinglist Printed";
        PostedWhseShipmentHeader_PT."First Printdate Pickinglist" := WhseShptHeader_PT."First Printdate Pickinglist";
        PostedWhseShipmentHeader_PT."No. Printed" := WhseShptHeader_PT."No. Printed";
        PostedWhseShipmentHeader_PT."Ship-to Code" := WhseShptHeader_PT."Ship-to Code";  // BEDAV USC 19.09.14

        // BEDAV LT 30.10.14...
        PostedWhseShipmentHeader_PT."Ship-to Name" := WhseShptHeader_PT."Ship-to Name";
        PostedWhseShipmentHeader_PT."Ship-to Name 2" := WhseShptHeader_PT."Ship-to Name 2";
        PostedWhseShipmentHeader_PT."Ship-to Address" := WhseShptHeader_PT."Ship-to Address";
        PostedWhseShipmentHeader_PT."Ship-to Address 2" := WhseShptHeader_PT."Ship-to Address 2";
        PostedWhseShipmentHeader_PT."Ship-to City" := WhseShptHeader_PT."Ship-to City";
        PostedWhseShipmentHeader_PT."Ship-to Contact" := WhseShptHeader_PT."Ship-to Contact";
        PostedWhseShipmentHeader_PT."Ship-to Post Code" := WhseShptHeader_PT."Ship-to Post Code";
        PostedWhseShipmentHeader_PT."Ship-to County" := WhseShptHeader_PT."Ship-to County";
        PostedWhseShipmentHeader_PT."Ship-to Country/Region Code" := WhseShptHeader_PT."Ship-to Country/Region Code";
        // ...BEDAV LT 30.10.14

        // BEDAV SF 15.03.16...
        // FN Prepayment
        PostedWhseShipmentHeader_PT."Prepayment Necessary" := WhseShptHeader_PT."Prepayment Necessary";
        PostedWhseShipmentHeader_PT."Prepayment Invoice Posted" := WhseShptHeader_PT."Prepayment Invoice Posted";
        PostedWhseShipmentHeader_PT."Prepayment Cr. Memo Posted" := WhseShptHeader_PT."Prepayment Cr. Memo Posted";
        PostedWhseShipmentHeader_PT."Advance Prepayments" := WhseShptHeader_PT."Advance Prepayments";
        PostedWhseShipmentHeader_PT."Advance Prepayments from" := WhseShptHeader_PT."Advance Prepayments from";
        PostedWhseShipmentHeader_PT."Advance Prepayments at" := WhseShptHeader_PT."Advance Prepayments at";
        // ...BEDAV SF 15.03.16

        // FN SAL
        PostedWhseShipmentHeader_PT."Last Tracking ID" := WhseShptHeader_PT."Last Tracking ID";
    end;

    [Scope('OnPrem')]
    procedure AfterPostWhseShipment_FN(var WarehouseShipmentHeader_PT: Record "Warehouse Shipment Header")
    var
        PostedWhseShpmtHeader_LT: Record "Posted Whse. Shipment Header";
        ICPostingMgt_LC: Codeunit "IC Posting Mgt.";
        WhseFreightCostMgt_LC: Codeunit "Whse. Freight Cost Mgt.";
        WebshopMgt_LC: Codeunit "Webshop Mgt.";
    begin
        // beterna SKe 10.05.2019
        // FN-Funktionalität nach WA-Buchung

        // Geb. WA Nebenkosten
        WhseFreightCostMgt_LC.CreatePostedWhseAdditionalCosts(WarehouseShipmentHeader_PT."No.", WarehouseShipmentHeader_PT."Shipping No."); // BEDAV SF 26.02.16

        //  IF CreateInvoice_G THEN BEGIN
        //    PostedWhseShpmtHeader_LT.GET(WhseShptHeader."Shipping No.");
        //    CreateInvoiceFromPstdWhseSh_FN(PostedWhseShpmtHeader_LT);
        //  END

        // FN IC
        if WarehouseShipmentHeader_PT."Source Type" = Database::"Sales Line" then  // BEDAV CLI 05.10.15 Ticket #544
            ICPostingMgt_LC.CallCreateSalesShpmtTrans(WarehouseShipmentHeader_PT."Shipping No.", false);

        // Webshop Historie
        if WarehouseShipmentHeader_PT."Last Shipping No." <> '' then
            PostedWhseShpmtHeader_LT.Get(WarehouseShipmentHeader_PT."Last Shipping No.")
        else
            PostedWhseShpmtHeader_LT.Get(WarehouseShipmentHeader_PT."Shipping No.");
        WebshopMgt_LC.InsertHistoricalWhseShipmentHeader(PostedWhseShpmtHeader_LT);

        // Pakete archivieren
        ArchivePackages(WarehouseShipmentHeader_PT);

        // EDI Exportposten erstellen
        CheckDESADV_FN(PostedWhseShpmtHeader_LT);
    end;

    local procedure ArchivePackages(WarehouseShipmentHeader_PT: Record "Warehouse Shipment Header")
    var
        PackageHeader_LT: Record "Package Header";
        PackageHeaderArchiv_LT: Record "Package Header Archive";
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
        EDIExportHandler_LT: Record "EDI Export Handler";
        EDIExportMgt_LC: Codeunit "EDI Export Mgt.";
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
        LabelPrintJobMgt_LC: Codeunit "Label Print Job Mgt.";
        Location_LT: Record Location;
        DocNotFoundQst: Label 'No label print job found for warehouse shipment %1. Should the warehouse shipment be posted?';
        DocNotFoundErr: Label 'No label print job found for warehouse shipment %1.';
    begin
        Location_LT.Reset();
        Location_LT.Get(WarehouseShipmentHeader_PT."Location Code");
        if not Location_LT."Check Printjob Exists Whs.Shp." then
            exit;

        if not LabelPrintJobMgt_LC.CheckIfPrintJobExists(Database::"Warehouse Shipment Header", 0, WarehouseShipmentHeader_PT."No.") then
            if not Confirm(DocNotFoundQst, false, WarehouseShipmentHeader_PT."No.") then
                Error(DocNotFoundErr, WarehouseShipmentHeader_PT."No.");
    end;
}

