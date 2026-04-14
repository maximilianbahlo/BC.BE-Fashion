/// <summary>
/// [warehouse-shipment] [transfer-customer] [innercompany-posting]
/// Modules: 
/// </summary>
codeunit 5079445 "BET FN Whse Post Shpt Funcs"
{
    Access = Public;
    Permissions = tabledata "BET FN EDI Export Handler" = r,
                      tabledata "BET FN Fashion Setup" = r,
                      tabledata "BET FN Package Header" = r,
                      tabledata "BET FN Package Header Archive" = r,
                      tabledata "BET FN Package Line" = r,
                      tabledata "Event Subscription" = r,
                      tabledata "Item" = r,
                      tabledata "Location" = r,
                      tabledata "Posted Whse. Shipment Header" = r,
                      tabledata "Sales Header" = rmi,
                      tabledata "Sales Invoice Header" = r,
                      tabledata "Sales Line" = r,
                      tabledata "Sales Shipment Header" = r,
                      tabledata "Sales Shipment Line" = r,
                      tabledata "Warehouse Journal Line" = r,
                      tabledata "Warehouse Setup" = r,
                      tabledata "Warehouse Shipment Header" = rm,
                      tabledata "Warehouse Shipment Line" = rmd;

    var
        BETFNWhsePostShptFlags: Codeunit "BET FN Whse Post Shpt Flags";

    /// <summary>
    /// CheckBeforePosting.
    /// </summary>
    /// <param name="WarehouseShipmentLine_PT">VAR Record "Warehouse Shipment Line".</param>

    procedure CheckBeforePosting(var WarehouseShipmentLine_PT: Record "Warehouse Shipment Line")
    var
        FashionSetup_LT: Record "BET FN Fashion Setup";
        WhseShptHeader_LT: Record "Warehouse Shipment Header";
        CustomerBlockReasonMgt_LC: Codeunit "BET FN Customer Block Rsn Mgt";
        BETFNLabelPrintJobMgt: Codeunit "BET FN Label Print Job Mgt";
        BETFNPrepaymentFashionMgt: Codeunit "BET FN Prepayment Fashion Mgt";
        WhseShipmentMustBeReleasedBeforePrintingErr: Label 'Warehouse Shipment ''%1'' must be released before posting.', Comment = '%1';
    begin
        // Fashion checks before warehouse shipment posting
        WhseShptHeader_LT.Get(WarehouseShipmentLine_PT."No.");
        FashionSetup_LT.Get();

        // unit test: CheckWhseShipmentStatus()
        if FashionSetup_LT."Check Whse. Ship. Status" and (WhseShptHeader_LT.Status = WhseShptHeader_LT.Status::Open) then
            Error(WhseShipmentMustBeReleasedBeforePrintingErr, WarehouseShipmentLine_PT."No.");

        if FashionSetup_LT."Check Whse. Ship Ship. Agent" then
            WhseShptHeader_LT.TestField("Shipping Agent Code");

        // [customer-block] WA-Sperre für Debitor prüfen
        CustomerBlockReasonMgt_LC.CheckCustomerBlockedOnBeforePostWhseShpt(WhseShptHeader_LT);

        // [package] Restmenge vs. Paketmenge prüfen
        CheckQty_FN(WhseShptHeader_LT);

        BETFNPrepaymentFashionMgt.CheckPrepaymentNecessaryOnWhsePosting(WhseShptHeader_LT);

        // [label-print-job] Prüfen, ob Etikettendruckauftrag erstellt wurde
        BETFNLabelPrintJobMgt.CheckPrintJobWhsShipment(WhseShptHeader_LT);

        // [customer credit limit]
        CheckIsBlocked(WhseShptHeader_LT);

        OnAfterCheckBeforePosting(WhseShptHeader_LT);
    end;

    /// <summary>
    /// Prüfen, ob Menge im Paket kleiner als Restmenge ist.
    /// [package]
    /// </summary>
    /// <param name="WhsShipHeader_PT"></param>
    procedure CheckQty_FN(WhsShipHeader_PT: Record "Warehouse Shipment Header")
    var
        PackageLine_LT: Record "BET FN Package Line";
        ConfirmManagement: Codeunit "Confirm Management";
        CancelledByUserErr: Label 'Cancelled by User.';
        QuantityWhseShipmentQst: Label 'Attention: Quantity in Warehouse Shipment %1, Quantity in Package %2. Post anyway?', Comment = '%1 %2';
    begin
        WhsShipHeader_PT.CalcFields("BET FN Total Quantity Outstd");
        PackageLine_LT.Reset();
        PackageLine_LT.SetCurrentKey("Shipment No.");
        PackageLine_LT.SetRange("Shipment No.", WhsShipHeader_PT."No.");
        if PackageLine_LT.IsEmpty() then
            exit;

        PackageLine_LT.CalcSums(Quantity);

        if GuiAllowed then
            if PackageLine_LT.Quantity < WhsShipHeader_PT."BET FN Total Quantity Outstd" then
                if not ConfirmManagement.GetResponse(StrSubstNo(QuantityWhseShipmentQst, WhsShipHeader_PT."BET FN Total Quantity Outstd", PackageLine_LT.Quantity), false) then
                    Error(CancelledByUserErr);
    end;

    /// <summary>
    /// aus CU 5763.
    /// </summary>
    /// <param name="WhseShpmtLine_PT"></param>
    procedure PreparePosting_FN(var WhseShpmtLine_PT: Record "Warehouse Shipment Line")
    var
        BETFNPackageLine: Record "BET FN Package Line";
        Location: Record Location;
        WarehouseShipmentHeader: Record "Warehouse Shipment Header";
        WarehouseShipmentLine: Record "Warehouse Shipment Line";
        BETFNWarehouseFrtCstMgt: Codeunit "BET FN Warehouse Frt Cst Mgt";
        IsHandled: Boolean;
        PostWhseFromPackage_L: Boolean;
        ValidateQtyToShip: Boolean;
    begin
        // - "Zu liefern" mit 0 o. Paketmenge initialisieren
        // - Frachtkosten berechnen
        WarehouseShipmentHeader.Get(WhseShpmtLine_PT."No.");
        WarehouseShipmentHeader.Validate("Posting Date", WorkDate());
        WarehouseShipmentHeader.Modify();

        Location.Get(WarehouseShipmentHeader."Location Code");
        OnBeforePreparePosting(WarehouseShipmentHeader, WhseShpmtLine_PT, IsHandled);
        if IsHandled then
            exit;

        PostWhseFromPackage_L := BETFNPackageLine.PackageLinesExistingForWhseDoc(WarehouseShipmentHeader."No.");

        if PostWhseFromPackage_L then begin
#pragma warning disable AL0432
            OnPreparePostingFNOnBeforeSetQtyToShipFromPackageToWhseShip(WarehouseShipmentLine, Location, IsHandled);
#pragma warning restore AL0432
            OnPreparePostingFNOnBeforeSetQtyToShipFromPkgToWhseShip(WarehouseShipmentLine, Location, IsHandled);
            if IsHandled then
                exit;


            // "Zu liefern" auf 0 setzen
            WarehouseShipmentLine.Reset();
            WarehouseShipmentLine.SetRange("No.", WhseShpmtLine_PT."No.");
            WarehouseShipmentLine.FindSet(true);
            repeat
                CheckPackageQuantityIsQtyPicked(WarehouseShipmentLine, Location, ValidateQtyToShip);
                if ValidateQtyToShip then begin
                    WarehouseShipmentLine.Validate("Qty. to Ship", 0);
                    WarehouseShipmentLine.Modify();
                end;
            until WarehouseShipmentLine.Next() = 0;

            // "Zu liefern" aus Paketzeilen holen
            // wenn im Projekt die Anforderung besteht, gewisse Pakete nicht in die zu liefern Mengen zu übernehmen, dann ist die Schleife anzupassen, so dass über die Paketköpfe gelaufen wird
            WarehouseShipmentLine.Reset();
            WarehouseShipmentLine.SetRange("No.", WhseShpmtLine_PT."No.");
            WarehouseShipmentLine.FindSet(true);
            repeat

                if ValidateQtyToShip then begin
                    BETFNPackageLine.Reset();
                    BETFNPackageLine.SetCurrentKey("Shipment No.", "Shipment Line No.");
                    BETFNPackageLine.SetRange("Shipment No.", WarehouseShipmentLine."No.");
                    BETFNPackageLine.SetRange("Shipment Line No.", WarehouseShipmentLine."Line No.");
                    BETFNPackageLine.CalcSums(Quantity);
                    WarehouseShipmentLine.Validate("Qty. to Ship", BETFNPackageLine.Quantity);
                    WarehouseShipmentLine.Modify();
                end;
            until WarehouseShipmentLine.Next() = 0;
        end;

        // [freight-costs] Frachkosten berechnen
        Clear(BETFNWarehouseFrtCstMgt);
        BETFNWarehouseFrtCstMgt.CalculateFreightFromWhseDocument(Database::"Warehouse Shipment Header", WarehouseShipmentHeader."No.");
    end;

    /// <summary>
    ///Fill fashion fields inPosted Whse. Ship. Header CreatePostedShptHeader()
    /// </summary>
    /// <param name="PostedWhseShipmentHeader_PT"></param>
    /// <param name="WhseShptHeader_PT"></param>
    procedure FillFNFieldsInCreatePostedShptHeader(var PostedWhseShipmentHeader_PT: Record "Posted Whse. Shipment Header"; WhseShptHeader_PT: Record "Warehouse Shipment Header")
    begin
        PostedWhseShipmentHeader_PT."BET FN Allocation Document No" := WhseShptHeader_PT."BET FN Allocation Document No";
        PostedWhseShipmentHeader_PT."BET FN Source Type" := WhseShptHeader_PT."BET FN Source Type";
        PostedWhseShipmentHeader_PT."BET FN Source Subtype" := WhseShptHeader_PT."BET FN Source Subtype";
        PostedWhseShipmentHeader_PT."BET FN Source No" := WhseShptHeader_PT."BET FN Source No";
        PostedWhseShipmentHeader_PT."BET FN Source Document" := WhseShptHeader_PT."BET FN Source Document";
        PostedWhseShipmentHeader_PT."BET FN Destination Type" := WhseShptHeader_PT."BET FN Destination Type";
        PostedWhseShipmentHeader_PT."BET FN Destination No" := WhseShptHeader_PT."BET FN Destination No";
        PostedWhseShipmentHeader_PT."BET FN Bill-to Customer No." := WhseShptHeader_PT."BET FN Bill-to Customer No.";
        PostedWhseShipmentHeader_PT."BET FN Payment Terms Code" := WhseShptHeader_PT."BET FN Payment Terms Code";
        PostedWhseShipmentHeader_PT."BET FN Payment Method Code" := WhseShptHeader_PT."BET FN Payment Method Code";
        PostedWhseShipmentHeader_PT."BET FN Currency Code" := WhseShptHeader_PT."BET FN Currency Code";
        PostedWhseShipmentHeader_PT."BET FN Picking List Printed" := WhseShptHeader_PT."BET FN Picking List Printed";
        PostedWhseShipmentHeader_PT."BET FN First Print D Pickg Lt" := WhseShptHeader_PT."BET FN First Print D Pickg Lt";
        PostedWhseShipmentHeader_PT."BET FN No Printed" := WhseShptHeader_PT."BET FN No Printed";
        PostedWhseShipmentHeader_PT."BET FN Ship To Code" := WhseShptHeader_PT."BET FN Ship To Code";
        PostedWhseShipmentHeader_PT."BET FN Ship To Name" := WhseShptHeader_PT."BET FN Ship To Name";
        PostedWhseShipmentHeader_PT."BET FN Ship To Name 2" := WhseShptHeader_PT."BET FN Ship To Name 2";
        PostedWhseShipmentHeader_PT."BET FN Ship To Address" := WhseShptHeader_PT."BET FN Ship To Address";
        PostedWhseShipmentHeader_PT."BET FN Ship To Address 2" := WhseShptHeader_PT."BET FN Ship To Address 2";
        PostedWhseShipmentHeader_PT."BET FN Ship To City" := WhseShptHeader_PT."BET FN Ship To City";
        PostedWhseShipmentHeader_PT."BET FN Ship To Contact" := WhseShptHeader_PT."BET FN Ship To Contact";
        PostedWhseShipmentHeader_PT."BET FN Ship To Posting Code" := WhseShptHeader_PT."BET FN Ship To Posting Code";
        PostedWhseShipmentHeader_PT."BET FN Ship To County" := WhseShptHeader_PT."BET FN Ship To County";
        PostedWhseShipmentHeader_PT."BET FN Ship To Cntry Rgn Code" := WhseShptHeader_PT."BET FN Ship To Cntry Rgn Code";
        // [prepayment]
        PostedWhseShipmentHeader_PT."BET FN Prepayment Necessary" := WhseShptHeader_PT."BET FN Prepayment Necessary";
        PostedWhseShipmentHeader_PT."BET FN Prepayment Invoice Pstd" := WhseShptHeader_PT."BET FN Prepayment Invoice Pstd";
        PostedWhseShipmentHeader_PT."BET FN Prepayment Cr Memo Pstd" := WhseShptHeader_PT."BET FN Prepayment Cr Memo Pstd";
        PostedWhseShipmentHeader_PT."BET FN Advance Prepayments" := WhseShptHeader_PT."BET FN Advance Prepayments";
        PostedWhseShipmentHeader_PT."BET FN Advance Prepayments Frm" := WhseShptHeader_PT."BET FN Advance Prepayments Frm";
        PostedWhseShipmentHeader_PT."BET FN Advance Prepayments At" := WhseShptHeader_PT."BET FN Advance Prepayments At";

        // [shipping-label]
        PostedWhseShipmentHeader_PT."BET FN Last Tracking ID No." := WhseShptHeader_PT."BET FN Last Tracking ID No.";

        // [pmde]
        PostedWhseShipmentHeader_PT."BET FN Picking Type" := WhseShptHeader_PT."BET FN Picking Type";

        #region [shadow-stock]
#pragma warning disable AL0432
        PostedWhseShipmentHeader_PT."BET FN Shadow Loc Customer" := WhseShptHeader_PT."BET FN Shadow Loc Customer";
        PostedWhseShipmentHeader_PT."BET FN Shadow Location Code" := WhseShptHeader_PT."BET FN Shadow Location Code";
#pragma warning restore AL0432        
        #endregion [shadow-stock]

        // [receiving-address]
        PostedWhseShipmentHeader_PT."BET FN Receiving Location Code" := WhseShptHeader_PT."BET FN Receiving Location Code";
        PostedWhseShipmentHeader_PT."BET FN Receiving Name" := WhseShptHeader_PT."BET FN Receiving Name";
        PostedWhseShipmentHeader_PT."BET FN Receiving Name 2" := WhseShptHeader_PT."BET FN Receiving Name 2";
        PostedWhseShipmentHeader_PT."BET FN Receiving Address" := WhseShptHeader_PT."BET FN Receiving Address";
        PostedWhseShipmentHeader_PT."BET FN Receiving Address 2" := WhseShptHeader_PT."BET FN Receiving Address 2";
        PostedWhseShipmentHeader_PT."BET FN Receiving City" := WhseShptHeader_PT."BET FN Receiving City";
        PostedWhseShipmentHeader_PT."BET FN Receiving Contact" := WhseShptHeader_PT."BET FN Receiving Contact";
        PostedWhseShipmentHeader_PT."BET FN Receiving Post Code" := WhseShptHeader_PT."BET FN Receiving Post Code";
        PostedWhseShipmentHeader_PT."BET FN Receiving County" := WhseShptHeader_PT."BET FN Receiving County";
        PostedWhseShipmentHeader_PT."BET FN Rec. Country/Region" := WhseShptHeader_PT."BET FN Rec. Country/Region";

        // [multi-channel]
        PostedWhseShipmentHeader_PT."BET FN In-house Collection" := WhseShptHeader_PT."BET FN In-house Collection";
    end;

    /// <summary>
    /// AfterPostWhseShipment_FN.
    /// </summary>
    /// <param name="WarehouseShipmentHeader_PT">VAR Record "Warehouse Shipment Header".</param>
    procedure AfterPostWhseShipment_FN(var WarehouseShipmentHeader_PT: Record "Warehouse Shipment Header")
    var
        PostedWhseShpmtHeader_LT: Record "Posted Whse. Shipment Header";
        ICPostingMgt_LC: Codeunit "BET FN Intercompany Post Mgt";
    begin
        // FN-Funktionalität nach WA-Buchung

        // [intercompany]
        if WarehouseShipmentHeader_PT."BET FN Source Type" = Database::"Sales Line" then
            if WarehouseShipmentHeader_PT."Shipping No." <> '' then
                ICPostingMgt_LC.CallCreateSalesShpmtTrans(WarehouseShipmentHeader_PT."Shipping No.", false)
            else
                ICPostingMgt_LC.CallCreateSalesShpmtTrans(WarehouseShipmentHeader_PT."Last Shipping No.", false);

        if WarehouseShipmentHeader_PT."Last Shipping No." <> '' then
            PostedWhseShpmtHeader_LT.Get(WarehouseShipmentHeader_PT."Last Shipping No.")
        else
            PostedWhseShpmtHeader_LT.Get(WarehouseShipmentHeader_PT."Shipping No.");

        // [package] Pakete archivieren
        ArchivePackages(WarehouseShipmentHeader_PT);

        // [edi] EDI Exportposten erstellen
        CheckDESADV_FN(PostedWhseShpmtHeader_LT);

        OnAfterPostWhseShipment_FN(PostedWhseShpmtHeader_LT);
    end;

    /// <summary>
    /// Pakete archivieren
    /// </summary>
    /// <param name="WarehouseShipmentHeader_PT"></param>
    local procedure ArchivePackages(WarehouseShipmentHeader_PT: Record "Warehouse Shipment Header")
    var
        PackageHeader_LT: Record "BET FN Package Header";
        PackageHeaderArchiv_LT: Record "BET FN Package Header Archive";
    begin
        PackageHeader_LT.Reset();
        PackageHeader_LT.SetCurrentKey("Shipment No.");
        PackageHeader_LT.SetRange("Shipment No.", WarehouseShipmentHeader_PT."No.");
        OnBeforeFindPackageHeadersToArchive(PackageHeader_LT);
        if PackageHeader_LT.FindSet() then
            repeat
                Clear(PackageHeaderArchiv_LT);
                if WarehouseShipmentHeader_PT."Last Shipping No." <> '' then
                    PackageHeader_LT."Posted Ship. No." := WarehouseShipmentHeader_PT."Last Shipping No."
                else
                    PackageHeader_LT."Posted Ship. No." := WarehouseShipmentHeader_PT."Shipping No.";
                PackageHeaderArchiv_LT.ArchivePackage(PackageHeader_LT);
            until PackageHeader_LT.Next() = 0;
    end;

    /// <summary>
    /// OUT DESADV, OUT PRICAT Export
    /// </summary>
    /// <param name="PostedWhseShpmtHeader_PT"></param>
    local procedure CheckDESADV_FN(PostedWhseShpmtHeader_PT: Record "Posted Whse. Shipment Header")
    var
        EDIExportHandler_LT: Record "BET FN EDI Export Handler";
        EDIExportMgt_LC: Codeunit "BET FN EDI Export Mgt";
    begin
        //EDIExportMgt_LC.CreateEdiExportHandlerEntry(Database::"Posted Whse. Shipment Header", 0, PostedWhseShpmtHeader_PT."No.",
        //                                            EDIExportHandler_LT."EDI Document Type"::"OUT DESADV",
        //                                            EDIExportHandler_LT, EDIExportHandler_LT.Status::Create, false, 3); //3: Whse. Shipment Post

        // the message types DESADV and PRICAT do not use the last parameter
        EDIExportMgt_LC.CreateEdiExportHandlerEntryEx(Database::"Posted Whse. Shipment Header", 0, PostedWhseShpmtHeader_PT."No.",
                                                      EDIExportHandler_LT."EDI Document Type"::"OUT DESADV",
                                                      EDIExportHandler_LT, EDIExportHandler_LT.Status::Create, false, Enum::"BET FN EDI OUT Processing Type"::" ");

        //EDIExportMgt_LC.CreateEdiExportHandlerEntry(Database::"Posted Whse. Shipment Header", 0, PostedWhseShpmtHeader_PT."No.",
        //                                            EDIExportHandler_LT."EDI Document Type"::"OUT PRICAT",
        //                                            EDIExportHandler_LT, EDIExportHandler_LT.Status::Create, false, 3); //3: Whse. Shipment Post

        EDIExportMgt_LC.CreateEdiExportHandlerEntryEx(Database::"Posted Whse. Shipment Header", 0, PostedWhseShpmtHeader_PT."No.",
                                                    EDIExportHandler_LT."EDI Document Type"::"OUT PRICAT",
                                                    EDIExportHandler_LT, EDIExportHandler_LT.Status::Create, false, Enum::"BET FN EDI OUT Processing Type"::" "); //3: Whse. Shipment Post
    end;

    /// <summary>
    /// Check Package quantity equals picked quantity
    /// </summary>
    /// <param name="WarehouseShipmentLine"></param>
    local procedure CheckPackageQuantityIsQtyPicked(var WarehouseShipmentLine: Record "Warehouse Shipment Line"; Location: Record Location; var ValidateQtyToShip: Boolean)
    var
        BETFNPackageLine: Record "BET FN Package Line";
        IsHandled: Boolean;
        PackageQtyErr: Label 'Quantity in Package Lines must equal %1 in Warehouse Shipment "%2", Line No. "%3"', Comment = '%1 Fieldcaption Qty. Picked, %2 is whse. shipment no, %3 is Line no.';
    begin
        OnBeforeCheckPackageQuantityIsQtyToShip(WarehouseShipmentLine, IsHandled);
        if IsHandled then
            exit;

        if WarehouseShipmentLine."Location Code" = '' then
            exit;

        ValidateQtyToShip := not Location."Require Pick";

        if not Location."Require Pick" then
            exit;

        WarehouseShipmentLine.TestField("Location Code", Location.Code);

        BETFNPackageLine.Reset();
        BETFNPackageLine.SetCurrentKey("Shipment No.", "Shipment Line No.");
        BETFNPackageLine.SetRange("Shipment No.", WarehouseShipmentLine."No.");
        BETFNPackageLine.SetRange("Shipment Line No.", WarehouseShipmentLine."Line No.");
        BETFNPackageLine.CalcSums(Quantity);

        if BETFNPackageLine.Quantity <> WarehouseShipmentLine."Qty. Picked" then
            Error(PackageQtyErr, WarehouseShipmentLine.FieldCaption("Qty. Picked")
                               , WarehouseShipmentLine."No."
                               , WarehouseShipmentLine."Line No.");


        OnAfterCheckPackageQuantityIsQtyToShip(WarehouseShipmentLine);
    end;

    /// <summary>
    /// FillFNFieldsInPostedWhseShptLine.
    /// </summary>
    /// <param name="PostedWhseShptLine_PT">VAR Record "Posted Whse. Shipment Line".</param>
    /// <param name="WhseShptLine_PT">Record "Warehouse Shipment Line".</param>
    procedure FillFNFieldsInPostedWhseShptLine(var PostedWhseShptLine_PT: Record "Posted Whse. Shipment Line"; WhseShptLine_PT: Record "Warehouse Shipment Line")
    begin
        PostedWhseShptLine_PT."BET FN Unit Price" := WhseShptLine_PT."BET FN Unit Price";
        PostedWhseShptLine_PT."BET FN Line Discount Pctg" := WhseShptLine_PT."BET FN Line Discount Pctg";
        PostedWhseShptLine_PT."BET FN Amount" := WhseShptLine_PT."BET FN Amount Quantity To Ship";
        PostedWhseShptLine_PT."BET FN Amount LCY" := WhseShptLine_PT."BET FN Amount LCY Qty To Shp";
        PostedWhseShptLine_PT."BET FN Bill-to Customer No." := WhseShptLine_PT."BET FN Bill-to Customer No.";
    end;

    /// <summary>
    /// Delete warehouse shipment lines (optional keine WA Teillieferung).
    /// </summary>
    /// <param name="WhseShptHeaderParam_PT"></param>
    procedure DeleteWhseShptLines(var WhseShptHeaderParam_PT: Record "Warehouse Shipment Header")
    var
        FashionSetup_LT: Record "BET FN Fashion Setup";
        WhsShpLineDelete_LT: Record "Warehouse Shipment Line";
    begin
        FashionSetup_LT.Get();
        WhsShpLineDelete_LT.Reset();
        WhsShpLineDelete_LT.SetRange("No.", WhseShptHeaderParam_PT."No.");
        WhsShpLineDelete_LT.SetRange("Source No.", '');
        if not WhsShpLineDelete_LT.IsEmpty() then
            WhsShpLineDelete_LT.DeleteAll();
        if FashionSetup_LT."Complete Whse. Shipment" then begin
            WhsShpLineDelete_LT.SetRange("Source No.");
            WhsShpLineDelete_LT.SetRange("Qty. to Ship", 0);
            if not WhsShpLineDelete_LT.IsEmpty() then
                WhsShpLineDelete_LT.DeleteAll();
        end;
    end;

    /// <summary>
    /// // Set DeleteWhseShptLine
    /// </summary>
    /// <param name="WhseShptLine_PT"></param>
    /// <param name="DeleteWhseShptLine_P"></param>
    procedure SetDeleteWhseShptLine(WhseShptLine_PT: Record "Warehouse Shipment Line"; var DeleteWhseShptLine_P: Boolean)
    var
        FashionSetup_LT: Record "BET FN Fashion Setup";
    begin
        if DeleteWhseShptLine_P then
            exit;

        FashionSetup_LT.Get();
        if FashionSetup_LT."Complete Whse. Shipment" then
            DeleteWhseShptLine_P := true;
    end;

    /// <summary>
    /// FillWhseShpmtLineFields.
    /// </summary>
    /// <param name="WarehouseShipmentLine_PT">VAR Record "Warehouse Shipment Line".</param>
    procedure FillWhseShpmtLineFields(var WarehouseShipmentLine_PT: Record "Warehouse Shipment Line")
    var
        SalesLine_LT: Record "Sales Line";
        WhseShptLineFunctions_LC: Codeunit "BET FN Warehouse Shpt Ln Funcs";
    begin
        if (WarehouseShipmentLine_PT."Destination Type" = WarehouseShipmentLine_PT."Destination Type"::Customer) then begin
            SalesLine_LT.Get(WarehouseShipmentLine_PT."Source Subtype", WarehouseShipmentLine_PT."Source No.", WarehouseShipmentLine_PT."Source Line No.");
            WhseShptLineFunctions_LC.FillWhseShpmtLineFields_FN(WarehouseShipmentLine_PT, SalesLine_LT);
        end;
    end;

    /// <summary>
    /// Option wird durch FN nicht unterstützt.
    /// </summary>
    procedure BETFNShowErrorForWhseSetup()
    var
        WarehouseSetup_LT: Record "Warehouse Setup";
        OptionNotSupportedErr: Label 'Option ''%1'' for ''%2'' in ''%3'' is not supported. Please change the setup to .%4''.', Comment = '%1 %2 %3 %4';
    begin
        Error(OptionNotSupportedErr, Format(WarehouseSetup_LT."Shipment Posting Policy"::"Posting errors are not processed"),
                        WarehouseSetup_LT.FieldCaption("Shipment Posting Policy"),
                        WarehouseSetup_LT.TableCaption(),
                        Format(WarehouseSetup_LT."Shipment Posting Policy"::"Stop and show the first posting error"));
    end;

    /// <summary>
    /// Fill FN fields on warehouse journal line.
    /// </summary>
    /// <param name="WhseJnlLine"></param>
    /// <param name="PostedWhseShptLine"></param>
    procedure FillFNFieldsOnWarehouseJournalLine(var WhseJnlLine: Record "Warehouse Journal Line"; PostedWhseShptLine: Record "Posted Whse. Shipment Line")
    var
        Item_LT: Record Item;
    begin
        WhseJnlLine."BET FN GTIN" := PostedWhseShptLine."BET FN GTIN Code";
        WhseJnlLine."BET FN Size Run" := PostedWhseShptLine."BET FN Size Run";
        WhseJnlLine."BET FN Size" := PostedWhseShptLine."BET FN Size";
        WhseJnlLine."BET FN Colour" := PostedWhseShptLine."BET FN Colour";
        WhseJnlLine."BET FN Item Category Code" := PostedWhseShptLine."BET FN Item Category Code";
        Item_LT.Get(PostedWhseShptLine."Item No.");
        WhseJnlLine."BET FN Vendor Item No 50" := Item_LT."Vendor Item No.";
        WhseJnlLine."BET FN Item No 2" := Item_LT."No. 2";
    end;

    /// <summary>
    /// Fill FN fields on warehouse journal line when undoing posted transfer shipment line.
    /// </summary>
    /// <param name="WarehouseJournalLine"></param>
    /// <param name="WarehouseEntry"></param>
    procedure FillFNFieldsOnWhseJnlLineFromUndoTransShpt(var WarehouseJournalLine: Record "Warehouse Journal Line"; WarehouseEntry: Record "Warehouse Entry")
    begin
        WarehouseJournalLine."BET FN GTIN" := WarehouseEntry."BET FN GTIN Code";
        WarehouseJournalLine."BET FN Size Run" := WarehouseEntry."BET FN Size Run";
        WarehouseJournalLine."BET FN Size" := WarehouseEntry."BET FN Size";
        WarehouseJournalLine."BET FN Colour" := WarehouseEntry."BET FN Colour";
        WarehouseJournalLine."BET FN Item Category Code" := WarehouseEntry."BET FN Item Category Code";
        WarehouseJournalLine."BET FN Vendor Item No 50" := WarehouseEntry."BET FN Vendor Item No 50";
        WarehouseJournalLine."BET FN Item No 2" := WarehouseEntry."BET FN Item No 2";
    end;

    /// <summary>
    /// Handler that decides if the whse entries will be posted.
    /// </summary>
    /// <param name="PostedWhseShipmentLine"></param>
    /// <param name="TempTrackingSpecification"></param>
    /// <param name="IsHandled"></param>
    procedure CheckIfPostWhseJnlLine(var PostedWhseShipmentLine: Record "Posted Whse. Shipment Line"; var TempTrackingSpecification: Record "Tracking Specification" temporary; var IsHandled: Boolean)
    var
        BETFNTransferCustomerMgt: Codeunit "BET FN Transfer Customer Mgt";
        BETFNWarehouseJnlLnBuf: Codeunit "BET FN Warehouse Jnl Ln Buf";
    begin
        if (not BETFNTransferCustomerMgt.CheckPostWhseJnlForTransferCustomer(PostedWhseShipmentLine)) then
            // [transfer-customer] [innercompany-posting] Keine Buchung von Lagerplatzposten für Umlagerungsdebitoren + Innercompany (Uml. per Rechnung). Buchung der Posten erfolgt aus VK-Rechnung.
            IsHandled := true
        else
            // Nachgelagerte Lagerplatzpostenbuchung
            BETFNWarehouseJnlLnBuf.FashionWhsePostingForWhseShipment_FN(PostedWhseShipmentLine, TempTrackingSpecification, IsHandled);
    end;

    /// <summary>
    /// ShowErrorForWrongPostingCodeunit.
    /// </summary>
    [Obsolete('#39631 Pending removal - only in BETFNFeatureKeyMgt will be checked(27.6)', '27.4')]
    procedure ShowErrorForWrongPostingCodeunit()
    var
        BETFNFashionSetup: Record "BET FN Fashion Setup";
        WrongCodeunitErr: Label 'Please use the BE-terna Fashion posting codeunit.';
    begin
        if not BETFNFashionSetup.Get() then
            exit;

        if BETFNFashionSetup."Use FN Whse. Posting CODs" then
            Error(WrongCodeunitErr);
    end;

    /// <summary>
    /// Warehouse Journal Bin Posting: register Whse Jnl Line.
    /// </summary>
    procedure RegisterWhseJnlLines()
    var
        TempWarehouseJournalLine: Record "Warehouse Journal Line" temporary;
        BETFNWarehouseJnlLnBuf: Codeunit "BET FN Warehouse Jnl Ln Buf";
        WhseJnlRegisterLine: Codeunit "Whse. Jnl.-Register Line";
    begin
        BETFNWarehouseJnlLnBuf.GetWhseJnlLinesFromBuffer_FN(TempWarehouseJournalLine);
        TempWarehouseJournalLine.Reset();
        if TempWarehouseJournalLine.FindSet() then begin
            repeat
                Clear(WhseJnlRegisterLine);
                WhseJnlRegisterLine.RegisterWhseJnlLine(TempWarehouseJournalLine);
            until TempWarehouseJournalLine.Next() = 0;
            BETFNWarehouseJnlLnBuf.ClearBuffer();
        end;
    end;

    /// <summary>
    /// Create and post sales invoices.
    /// </summary>
    /// <param name="ShippingNo"></param>
    procedure CreateSalesInvoice(ShippingNo: Code[20])
    var
        PostedWhseShipmentHeader: Record "Posted Whse. Shipment Header";
        SalesHeader: Record "Sales Header";
    begin
        PostedWhseShipmentHeader.Get(ShippingNo);
        if PostedWhseShipmentHeader."BET FN Source Subtype" <> SalesHeader."Document Type"::Order.AsInteger() then
            exit;
        SalesHeader.Get(Enum::"Sales Document Type".FromInteger(PostedWhseShipmentHeader."BET FN Source Subtype"), PostedWhseShipmentHeader."BET FN Source No");
        // [transfer-customer] A sales invoice from whse shipment is never created for transfer customers.
        if BETFNWhsePostShptFlags.GetCreateInvoice() and (not SalesHeader."BET FN Transfer Customer") then
            CreateInvoiceFromPstdWhseSh(PostedWhseShipmentHeader."No.");
    end;

    local procedure CreateInvoiceFromPstdWhseSh(PostedWhseShipmentHeaderNo: Code[20])
    var
        SalesHeader: Record "Sales Header";
        TempSalesHeaderCreated: Record "Sales Header" temporary;
        SalesShipmentHeader: Record "Sales Shipment Header";
        SalesShipmentLine: Record "Sales Shipment Line";
        BETFNSalesGetShptFuncs: Codeunit "BET FN Sales Get Shpt Funcs";
        SalesGetShipment: Codeunit "Sales-Get Shipment";
        GetPostedSourceDocument: Query "BET FN Get Posted Source Doc";
        HeaderInserted: Boolean;
    begin
        // Change function for creating sales invoices so that this is consistent with codeunit 64 for collective invoices
        Clear(GetPostedSourceDocument);
        GetPostedSourceDocument.SetRange(NoFilter, PostedWhseShipmentHeaderNo);
        GetPostedSourceDocument.SetRange(Destination_TypeFilter, Enum::"Warehouse Destination Type"::Customer);
        GetPostedSourceDocument.SetRange(Posted_Source_DocumentFilter, Enum::"Warehouse Shipment Posted Source Document"::"Posted Shipment");
        if GetPostedSourceDocument.Open() then
            while GetPostedSourceDocument.Read() do begin
                SalesShipmentHeader.Get(GetPostedSourceDocument.Posted_Source_No);
                Clear(BETFNSalesGetShptFuncs);
                if not BETFNSalesGetShptFuncs.CheckSalesHeaderInFieldsWithSalesShpHeader_FN(0,
                                                                                      SalesHeader,  //wird für Typ 0 nicht verwendet
                                                                                      SalesShipmentHeader,
                                                                                      TempSalesHeaderCreated)
                then begin
                    Clear(SalesHeader);
                    SalesHeader.Init();
                    SalesHeader."Document Type" := SalesHeader."Document Type"::Invoice;
                    SalesHeader.Insert(true);

                    SalesHeader."Document Date" := WorkDate();
                    SalesHeader."Posting Date" := WorkDate();
                    SalesHeader.Validate("Sell-to Customer No.", SalesShipmentHeader."Sell-to Customer No.");

                    if SalesHeader."Bill-to Customer No." <> SalesShipmentHeader."Bill-to Customer No." then
                        SalesHeader.Validate("Bill-to Customer No.", SalesShipmentHeader."Bill-to Customer No.");

                    SalesHeader.Modify();
                    BETFNSalesGetShptFuncs.FillSalesHeaderInvFieldsFromSaleShpHeader_FN(SalesHeader, SalesShipmentHeader);

                    HeaderInserted := true;
                    TempSalesHeaderCreated.Init();
                    TempSalesHeaderCreated.TransferFields(SalesHeader);
                    TempSalesHeaderCreated.Insert();
                end else
                    SalesHeader.Get(TempSalesHeaderCreated."Document Type", TempSalesHeaderCreated."No.");

                SalesShipmentLine.Reset();
                SalesShipmentLine.SetRange("Document No.", SalesShipmentHeader."No.");
                SalesShipmentLine.SetRange("Bill-to Customer No.", SalesHeader."Bill-to Customer No.");
                SalesShipmentLine.SetRange("BET FN Complete In Invoice", false);
                SalesShipmentLine.SetRange("Currency Code", SalesHeader."Currency Code");
                if SalesShipmentLine.FindFirst() then begin
                    if not HeaderInserted then begin
                        SalesHeader.Insert(true);
                        SalesHeader.Validate("Document Date");
                        SalesHeader.Modify();
                        HeaderInserted := true;
                    end;
                    SalesGetShipment.SetSalesHeader(SalesHeader);
                    SalesGetShipment.CreateInvLines(SalesShipmentLine);
                end;
            end;

        if HeaderInserted then
            this.BETFNWhsePostShptFlags.SetTempSalesInvoiceToPost(TempSalesHeaderCreated);
    end;

    /// <summary>
    /// PostSalesInvoice.
    /// </summary>
    procedure PostSalesInvoice()
    var
        TempSalesHeaderInvoice: Record "Sales Header" temporary;
        SalesHeader: Record "Sales Header";
        SalesHeaderToPost: Record "Sales Header";
        SalesHeaderFunctions: Codeunit "BET FN Sales Header Functions";
        PrintPostedInvoice, IsHandled : Boolean;
    begin
        BETFNWhsePostShptFlags.GetSalesInvoiceToPost(TempSalesHeaderInvoice);
        // Posting sales invoice
        TempSalesHeaderInvoice.Reset();
        if TempSalesHeaderInvoice.FindSet() then begin
            Commit();  // Commit is necessary before posting the invoice, as the delivery note (sales shipment) has already been printed (delivery note should also be printed beforehand!)
            repeat
                SalesHeader.Get(TempSalesHeaderInvoice."Document Type", TempSalesHeaderInvoice."No.");
                if not SalesHeader."BET FN Need Freight Cost Check" then begin  // If freight costs need to be checked, then don't post!

                    Clear(SalesHeaderToPost);
                    SalesHeaderToPost.SetRange("Document Type", SalesHeader."Document Type");
                    SalesHeaderToPost.SetRange("No.", SalesHeader."No.");

                    IsHandled := false;
                    PrintPostedInvoice := true;
                    OnBeforePostMarkedDocuments(SalesHeaderToPost, PrintPostedInvoice, IsHandled);

                    if not IsHandled then
                        SalesHeaderFunctions.PostMarkedDocuments_FN(SalesHeaderToPost,
                                                                    PrintPostedInvoice,    //Print
                                                                    false                  //askConfirm
                                                                    );
                end;
            until TempSalesHeaderInvoice.Next() = 0;
        end;
    end;

    /// <summary>
    /// Print posted whse shipment and posted sales invoice.
    /// </summary>
    /// <param name="ShippingNo"></param>
    procedure PrintDocuments(ShippingNo: Code[20])
    var
        TempSalesHeaderInvoice: Record "Sales Header" temporary;
        SalesInvoiceHeader: Record "Sales Invoice Header";
        PostedWhseShipmentHeader: Record "Posted Whse. Shipment Header";
        BETFNWarehousePstdShptFN: Report "BET FN Warehouse Pstd Shpt FN";
    begin
        if BETFNWhsePostShptFlags.GetPrintDocuments() then begin
            Commit();

            if PostedWhseShipmentHeader.Get(ShippingNo) then begin
                PostedWhseShipmentHeader.SetRecFilter();
                BETFNWarehousePstdShptFN.SetTableView(PostedWhseShipmentHeader);
                BETFNWarehousePstdShptFN.UseRequestPage(false);
                BETFNWarehousePstdShptFN.RunModal();
            end;
            BETFNWhsePostShptFlags.GetSalesInvoiceToPost(TempSalesHeaderInvoice);
            if TempSalesHeaderInvoice.FindSet() then
                repeat
                    SalesInvoiceHeader."No." := TempSalesHeaderInvoice."No.";
                    SalesInvoiceHeader.SetRecFilter();
                    SalesInvoiceHeader.PrintRecords(false);
                until TempSalesHeaderInvoice.Next() = 0;
        end;
    end;

    /// <summary>
    /// OverwriteExternalDocNo.
    /// </summary>
    /// <param name="SalesHeader">VAR Record "Sales Header".</param>
    procedure OverwriteExternalDocNo(var SalesHeader: Record "Sales Header")
    var
        BETFNFashionSetup: Record "BET FN Fashion Setup";
        BETFNHelpersSetup: Codeunit "BET FN Helpers - Setup";
    begin
        BETFNHelpersSetup.GetFashionSetup(BETFNFashionSetup);
        if not BETFNFashionSetup."Overwrite ExtDocNo on SlsHdr" then
            SalesHeader."External Document No." := BETFNWhsePostShptFlags.GetExternalDocumentNo();
    end;

    /// <summary>
    /// CheckNumberOfWhseShipmentLines.
    /// </summary>
    /// <param name="WarehouseShipmentLine">VAR Record "Warehouse Shipment Line".</param>
    procedure CheckNumberOfWhseShipmentLines(var WarehouseShipmentLine: Record "Warehouse Shipment Line")
    var
        SalesLine: Record "Sales Line";
        MoreThanOneXForOneYFoundErr: Label 'More than one %1 for one %2 found.', Comment = '%1 %2';
    begin
        if WarehouseShipmentLine.Find('-') and (WarehouseShipmentLine.Next() = 1) then
            Error(MoreThanOneXForOneYFoundErr, WarehouseShipmentLine.TableCaption(), SalesLine.TableCaption());
    end;

    /// <summary>
    /// Posts a warehouse receipt with the cronus posting codeunit, the feature for doing this must be activated. Commits are always suppressed and an instance of the
    /// manual subscriber Codeunit "BET FN C5763WhsePostShipManEH" is bound.
    /// </summary>
    /// <param name="WarehouseShipmentLine">the warehouse shipment lines to post</param>
    /// <param name="CreateInvoice">create invoices after posting the shipments (Fashion functionality)</param>
    /// <param name="Invoice">call the posting codeunits with the invoice option (cronus functionality)</param>
    /// <param name="Print">start printing after the post (there will be a commit before the printing starts)</param>
    /// <param name="CallResultMessage">call the function GetResultMessage of the posting codeunit after posting</param>
    procedure PostWarehouseShipmentWithCronusCodeunit(var WarehouseShipmentLine: Record "Warehouse Shipment Line"; CreateInvoice: Boolean; Invoice: Boolean; Print: Boolean; CallResultMessage: Boolean)
    var
        WhsePostShipment: Codeunit "Whse.-Post Shipment";
        BETFNFeatureKeyMgt: Codeunit "BET FN Feature Key Mig";
        BETFNC5763WhsePostShipManEH: Codeunit "BET FN C5763WhsePostShipManEH";
        FeatureIsNoEnabledErr: Label 'The BE-Fashion feature for using the cronus whse. shipment posting codeunit is not enabled.';
    begin
        if not BETFNFeatureKeyMgt.IsCronusWhseShipmentPostingEnabled() then
            Error(FeatureIsNoEnabledErr);

        Clear(WhsePostShipment);
        WhsePostShipment.SetPostingSettings(Invoice);
        WhsePostShipment.SetSuppressCommit(true);
        BETFNWhsePostShptFlags.ClearBufferAndFlags();
        BETFNWhsePostShptFlags.SetCreateInvoice(CreateInvoice);
        BETFNWhsePostShptFlags.SetPrintDocuments(Print);
        Clear(BETFNC5763WhsePostShipManEH);
        BETFNC5763WhsePostShipManEH.SetWarehouseShipmentHeaderNo(WarehouseShipmentLine."No.");
        BindSubscription(BETFNC5763WhsePostShipManEH);
        WhsePostShipment.Run(WarehouseShipmentLine);
        UnbindSubscription(BETFNC5763WhsePostShipManEH);
        BETFNWhsePostShptFlags.ClearBufferAndFlags();

        if CallResultMessage then
            WhsePostShipment.GetResultMessage();
    end;

    /// <summary>
    /// Posts a direct transfer with the Fashion Codeunit "BET FN TransfOrd Without Trans" if this is set in Fashion setup.
    /// </summary>
    /// <param name="WarehouseShipmentHeader">the warehouse shipent to post</param>
    /// <param name="TransHeader">the transfer order to post</param>
    /// <param name="CounterSourceDocOK">the counter of the posted source documents of the warehouse shipment, this is increased if the function calls the posting codeunit for the transfer order</param>
    /// <returns>true if the posting codeunit for the transfer header was called, false otherwise</returns>
    procedure PostDirectTransfer(WarehouseShipmentHeader: Record "Warehouse Shipment Header"; var TransHeader: Record "Transfer Header"; var CounterSourceDocOK: Integer): Boolean
    var
        BETFNFashionSetup: Record "BET FN Fashion Setup";
        BETFNHelpersSetup: Codeunit "BET FN Helpers - Setup";
        BETFNTransfOrdWithoutTrans: Codeunit "BET FN TransfOrd Without Trans";
        BETFNFeatureKeyMgt: Codeunit "BET FN Feature Key Mig";
    begin
        if not BETFNFeatureKeyMgt.IsCronusWhseShipmentPostingEnabled() then
            exit(false);

        if TransHeader."In-Transit Code" <> '' then
            exit(false);

        BETFNHelpersSetup.GetFashionSetup(BETFNFashionSetup);

        if not BETFNFashionSetup."Post direct Transfer with FN" then
            exit(false);

        Clear(BETFNTransfOrdWithoutTrans);
        BETFNTransfOrdWithoutTrans.SetWhseShptHeader(WarehouseShipmentHeader);
        BETFNTransfOrdWithoutTrans.SetHideValidationDialog(true);
        BETFNTransfOrdWithoutTrans.Run(TransHeader);

        CounterSourceDocOK += 1;

        exit(true);
    end;

    procedure CheckManualFNWhseShpmtSubscriberPresent()
    var
        BETFNFashionSetup: Record "BET FN Fashion Setup";
        EventSubscription: Record "Event Subscription";
        MissingManualEventSubscriberErr: Label 'There must be a manual BE-terna Fashion event subscriber active for the warehouse shipment posting codeunit.';
    begin
        BETFNFashionSetup.Get();
        if BETFNFashionSetup."Skip manual whse event test" then
            exit;

        EventSubscription.Reset();
        EventSubscription.SetRange("Publisher Object Type", EventSubscription."Publisher Object Type"::Codeunit);
        EventSubscription.SetRange("Publisher Object ID", Codeunit::"Whse.-Post Shipment");
        EventSubscription.SetRange("Subscriber Codeunit ID", Codeunit::"BET FN C5763WhsePostShipManEH");
        EventSubscription.SetRange(Active, true);
        EventSubscription.SetFilter("Active Manual Instances", '<>%1', 0);

        if EventSubscription.IsEmpty() then
            Error(MissingManualEventSubscriberErr);
    end;

    /// <summary>
    /// CheckIsBlocked.
    /// </summary>
    /// <param name="WhseShptHeader_PT">VAR Record "Warehouse Shipment Header".</param>
    procedure CheckIsBlocked(var WarehouseShipmentHeader: Record "Warehouse Shipment Header")
    var
        WhseShptHeader_PT: Record "Warehouse Shipment Header";
        ErrorMessage: Text;
        WhseShipmentCannotBeReleasedErr: Label 'Warehouse Shipment %1 can not be released. Credit Limit of Customer %2 will be exceed.', Comment = '%1: Number %2: Customer name';
    begin
        // Prüfen ob durch Kreditlimit gesperrt
        if WarehouseShipmentHeader."BET FN Blocked" then begin
            ErrorMessage := 'BET FN Blocked:' + StrSubstNo(WhseShipmentCannotBeReleasedErr, WhseShptHeader_PT."No.", WhseShptHeader_PT."BET FN Customer Name");
            Error(ErrorMessage);
        end;
    end;

    procedure LookupItemNo2_FN(var PostedWhsShptLine: Record "Posted Whse. Shipment Line")
    var
        Item_LT: Record Item;
    begin
        Item_LT.Reset();
        Item_LT.Get(PostedWhsShptLine."Item No.");
        if Page.RunModal(0, Item_LT) = Action::LookupOK then;
    end;


    [IntegrationEvent(false, false)]
    local procedure OnBeforeCheckPackageQuantityIsQtyToShip(var WarehouseShipmentLine: Record "Warehouse Shipment Line"; var IsHandled: Boolean)
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnAfterCheckPackageQuantityIsQtyToShip(var WarehouseShipmentLine: Record "Warehouse Shipment Line")
    begin
    end;

    [Obsolete('35713 - Replaced by OnPreparePostingFNOnBeforeSetQtyToShipFromPkgToWhseShip - Parameter var is missing', '25.2')]
    [IntegrationEvent(false, false)]
    local procedure OnPreparePostingFNOnBeforeSetQtyToShipFromPackageToWhseShip(var WarehouseShipmentLine: Record "Warehouse Shipment Line"; var Location: Record Location; IsHandled: Boolean)
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnPreparePostingFNOnBeforeSetQtyToShipFromPkgToWhseShip(var WarehouseShipmentLine: Record "Warehouse Shipment Line"; var Location: Record Location; var IsHandled: Boolean)
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnAfterPostWhseShipment_FN(var PostedWhseShipmentHeader: Record "Posted Whse. Shipment Header")
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnAfterCheckBeforePosting(WarehouseShipmentHeader: Record "Warehouse Shipment Header")
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnBeforePreparePosting(var WarehouseShipmentHeader: Record "Warehouse Shipment Header"; var WarehouseShipmentLine: Record "Warehouse Shipment Line"; var IsHandled: Boolean)
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnBeforeFindPackageHeadersToArchive(var PackageHeader: Record "BET FN Package Header")
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnBeforePostMarkedDocuments(var SalesHeaderToPost: Record "Sales Header"; var PrintPostedInvoice: Boolean; var IsHandled: Boolean)
    begin
    end;
}

