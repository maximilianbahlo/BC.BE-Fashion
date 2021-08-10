/// <summary>
/// [pmde]
/// Modules:
/// </summary>
codeunit 5407671 "BET FN MDE Post Documents"
{
    // Storno in Kommissionierung ist aktuell nicht in Bestandteil, sind als Funktionen bereits vorhanden!
    // beterna SFI 22.06.20 nicht WA Lagerplatz anzeigen

    TableNo = "BET FN MDE Process";

    trigger OnRun()
    begin
        ProcessInput(Rec);
    end;

    #region Process

    procedure ProcessInput(var MDEProcess_PT: Record "BET FN MDE Process"): Boolean
    var
        TypeInProgressErr: Label 'Art %1 in Bearbeitung.', Comment = '%1';
    begin
        //Fall Unterscheidungen
        //0 Wareneingang erfassen
        //1. Einlagerung WE
        //1.1 Einlagerung WE mit Einlagerung (NAV Standard) --> OFFEN!
        //1.2 Einlagerung WE ohne Einlagerung (nicht Nav Standard)

        //2. Freie Entnahme
        //3. Freie Einlagerung
        //4. Kommissionierung
        //5. Multi Kommissionierung
        //6. Ein Artikel Komissionierung (Copy von Multi Komm, da aber nur mit einem Behälter gescannt wird, kann somit dann die Scan Reihenfolge geändert werden (ohne Behälter vielleicht)
        //7. Inventur --> offen
        //8. Korrekturbeleg --> offen
        case MDEProcess_PT.Type of
            //0. WE Erfassen
            MDEProcess_PT.Type::"Scan Whse. Receipt":
                ProcessInputWhseReceipt(MDEProcess_PT);
            //1. Einlagerung
            MDEProcess_PT.Type::"Put-away from Receipt":
                ProcessInputPutAwayWhseReceipt(MDEProcess_PT);
            //2. Freie Entnahme
            MDEProcess_PT.Type::"Free Take":
                ProcessInputFreeTake(MDEProcess_PT);
            //3. Freie Einlagerung
            MDEProcess_PT.Type::"Free Put-away":
                ProcessInputFreePutAway(MDEProcess_PT);
            //4. Kommissionierung
            MDEProcess_PT.Type::Picking:
                ProcessInputPicking(MDEProcess_PT);
            //5. Multi Kommissionierung
            MDEProcess_PT.Type::"Multi Picking":
                ProcessInputMultiPicking(MDEProcess_PT);
            //6. Ein Artikel Kommissionierung
            MDEProcess_PT.Type::"One Item Picking":
                ProcessInputOneItemPicking(MDEProcess_PT);
            else
                Error(StrSubstNo(TypeInProgressErr, Format(MDEProcess_PT.Type)));
        end;
    end;


    procedure ProcessInputWhseReceipt(var MDEProcess_PT: Record "BET FN MDE Process"): Boolean
    var
        Item_LT: Record Item;
        ItemVariant_LT: Record "Item Variant";
        ScanCheckHeader_LT: Record "BET FN Scan Check Header";
        WarehouseReceiptHeader_LT: Record "Warehouse Receipt Header";
        MDEGeneralMgt: Codeunit "BET FN MDE General Mgt";
        ScanCheckMgt_LC: Codeunit "BET FN Scan Check Mgt";
        MissingLocationErr: Label 'Bitte Lagerort angeben.';
        MissingWhseRecNoErr: Label 'Bitte Wareneingang angeben.';
        MissingQtyErr: Label 'Please insert Quantity.';
        MissingScanCheckHeaderErr: Label 'Scann Header nicht gefunden.';
    begin
        // Reihenfolge immer
        // 1. Barcode

        if MDEGeneralMgt.GetItemVariantFromItemReferenceBarcode(MDEProcess_PT."Scan Input", ItemVariant_LT) then begin
            if MDEProcess_PT."Location Code" = '' then
                Error(MissingLocationErr);
            if MDEProcess_PT.Quantity = 0 then
                Error(MissingQtyErr);

            if MDEProcess_PT."Whse. Receipt No." = '' then
                Error(MissingWhseRecNoErr);

            WarehouseReceiptHeader_LT.Get(MDEProcess_PT."Whse. Receipt No.");

            if not ScanCheckHeader_LT.Get(ScanCheckMgt_LC.CreateScanDocument(WarehouseReceiptHeader_LT, false)) then
                Error(MissingScanCheckHeaderErr);

            Item_LT.Get(ItemVariant_LT."Item No.");
            MDEProcess_PT.Barcode := MDEProcess_PT."Scan Input";
            MDEProcess_PT."Item No." := ItemVariant_LT."Item No.";
            MDEProcess_PT."Variant Code" := ItemVariant_LT.Code;
            FillFieldsFromItemVariant(MDEProcess_PT, ItemVariant_LT);
            MDEProcess_PT."Ready to Post" := true;
        end;

        if MDEProcess_PT."Ready to Post" then begin

            ScanCheckMgt_LC.ControlScan(MDEProcess_PT.Barcode, MDEProcess_PT."Is Cancel", MDEProcess_PT.Quantity, ScanCheckHeader_LT);
            FillLastScannedFields(MDEProcess_PT);
            MDEProcess_PT.Quantity := GetInitQuantity();
            MDEProcess_PT."Ready to Post" := false;
            MDEProcess_PT."Scan Input" := '';
            MDEProcess_PT.Barcode := '';
            MDEProcess_PT."Is Cancel" := false;
            ClearItemFields(MDEProcess_PT);
            exit(true);

        end;


        exit(false);
    end;


    procedure ProcessInputPutAwayWhseReceipt(var MDEProcess_PT: Record "BET FN MDE Process"): Boolean
    var
        Bin_LT: Record Bin;
        ItemVariant_LT: Record "Item Variant";
        Location_LT: Record Location;
        MDEGeneralMgt_LC: Codeunit "BET FN MDE General Mgt";
        MissingQtyErr: Label 'Please insert Quantity.';
        MissingEANErr: Label 'Please Scan EAN first.';
        VariantType_L: Option Service,Product;
    begin
        // Reihenfolge immer
        // 1. Barcode
        // 2. Stellplatz

        //1. Barcode
        if MDEGeneralMgt_LC.GetItemVariantFromItemReferenceBarcode(MDEProcess_PT."Scan Input", ItemVariant_LT) then begin
            MDEProcess_PT.Barcode := MDEProcess_PT."Scan Input";
            MDEProcess_PT."Item No." := ItemVariant_LT."Item No.";
            MDEProcess_PT."Variant Code" := ItemVariant_LT.Code;
            FillFieldsFromItemVariant(MDEProcess_PT, ItemVariant_LT);
            SetFirstCurrentBin(MDEProcess_PT);
            MDEProcess_PT.Quantity := GetInitQuantity();
            MDEProcess_PT."Ready to Post" := false;
            MDEProcess_PT."Scan Input" := '';
            MDEProcess_PT."Bin Code" := '';
            if not MDEProcess_PT.IsTemporary() then
                MDEProcess_PT.Modify();
            exit(true);
        end;

        //2. Stellplatz
        if Bin_LT.Get(MDEProcess_PT."Location Code", MDEProcess_PT."Scan Input") then begin
            if MDEProcess_PT.Barcode = '' then
                Error(MissingEANErr);
            if MDEProcess_PT.Quantity = 0 then
                Error(MissingQtyErr);

            MDEProcess_PT."Bin Code" := Bin_LT.Code;
            MDEProcess_PT."Ready to Post" := false;
            MDEProcess_PT."Scan Input" := '';

            //Sperrkennzeichen prüfen
            CheckBlockValues(MDEProcess_PT, Bin_LT);

            MDEProcess_PT."Ready to Post" := true;

            if not MDEProcess_PT.IsTemporary() then
                MDEProcess_PT.Modify();
        end;

        if MDEProcess_PT."Ready to Post" then begin
            if MDEProcess_PT."Is Cancel" then
                MDEGeneralMgt_LC.CheckMDEProcessForCancel(MDEProcess_PT);
            RegisterBinMovement(MDEProcess_PT);
            MDEProcess_PT."Is Cancel" := false;
            MDEProcess_PT."Bin Code" := '';
            MDEProcess_PT.Barcode := '';
            MDEProcess_PT.Quantity := GetInitQuantity();
            ClearItemFields(MDEProcess_PT);
            exit(true);

        end;

        exit(false);
    end;


    procedure ProcessInputFreeTake(var MDEProcess_PT: Record "BET FN MDE Process"): Boolean
    var
        BEWarehouseSetup_LT: Record "BET FN BE Warehouse Setup";
        Bin_LT: Record Bin;
        ItemVariant_LT: Record "Item Variant";
        Location_LT: Record Location;
        MDEGeneralMgt_LC: Codeunit "BET FN MDE General Mgt";
        BinWasScan_L: Boolean;
        MissingQtyErr: Label 'Please insert Quantity.';
        MissingBinErr: Label 'Please Scan Bin first.';
        MissingTargetBinErr: Label 'Please Scan Target Bin first.';
        VariantType_L: Option Service,Product;
    begin
        // Reihenfolge freie Entnahme

        // 1. Zielstellplatz (Transport)
        // 2. Quellstellplatz
        // 3. EAN (Barcode, Menge kann vorher mit gegeben werden)
        if Bin_LT.Get(MDEProcess_PT."Location Code", MDEProcess_PT."Scan Input") then begin
            if MDEProcess_PT."Transfer Bin Code" = '' then begin
                //1. Ziel
                MDEProcess_PT."Transfer Bin Code" := Bin_LT.Code;
                MDEProcess_PT."Transfer Bin Scanned Descr." := Bin_LT.Description;
                MDEProcess_PT."Bin Code" := '';
                MDEProcess_PT."Bin Scanned Descr." := '';
            end else begin
                //2. Quelle
                MDEProcess_PT."Bin Code" := Bin_LT.Code;
                MDEProcess_PT."Bin Scanned Descr." := Bin_LT.Description;
            end;
            MDEProcess_PT.Barcode := '';
            MDEProcess_PT.Quantity := GetInitQuantity();
            MDEProcess_PT."Ready to Post" := false;
            MDEProcess_PT."Scan Input" := '';

            //Sperrkennzeichen prüfen
            CheckBlockValues(MDEProcess_PT, Bin_LT);
            BinWasScan_L := true;
            if not MDEProcess_PT.IsTemporary() then
                MDEProcess_PT.Modify();
            exit(true);
        end;

        Location_LT.Get(MDEProcess_PT."Location Code");
        if not BinWasScan_L then begin
            if MDEGeneralMgt_LC.GetItemVariantFromItemReferenceBarcode(MDEProcess_PT."Scan Input", ItemVariant_LT) then begin
                if MDEProcess_PT."Transfer Bin Code" = '' then
                    Error(MissingTargetBinErr);
                if MDEProcess_PT."Bin Code" = '' then
                    Error(MissingBinErr);
                if MDEProcess_PT.Quantity = 0 then
                    Error(MissingQtyErr);
                MDEProcess_PT.Barcode := MDEProcess_PT."Scan Input";
                MDEProcess_PT."Item No." := ItemVariant_LT."Item No.";
                MDEProcess_PT."Variant Code" := ItemVariant_LT.Code;
                FillFieldsFromItemVariant(MDEProcess_PT, ItemVariant_LT);
                MDEProcess_PT."Ready to Post" := true;
            end;
        end;

        if MDEProcess_PT."Ready to Post" then begin
            if MDEProcess_PT."Is Cancel" then
                MDEGeneralMgt_LC.CheckMDEProcessForCancel(MDEProcess_PT);
            RegisterBinMovement(MDEProcess_PT);
            MDEProcess_PT."Is Cancel" := false;
            MDEProcess_PT.Barcode := '';
            //nach Buchung sollen Stellplätze stehen bleiben!
            //  MDEProcess_PT."Bin Code" := '';
            //  MDEProcess_PT."Bin Scanned Descr." := '';
            //  MDEProcess_PT."Transfer Bin Code" := ;
            //  MDEProcess_PT."Transfer Bin Scanned Descr." := '';
            MDEProcess_PT.Quantity := GetInitQuantity();
            ClearItemFields(MDEProcess_PT);
            exit(true);
        end;
        exit(false);
    end;


    procedure ProcessInputFreePutAway(var MDEProcess_PT: Record "BET FN MDE Process"): Boolean
    var
        BEWarehouseSetup_LT: Record "BET FN BE Warehouse Setup";
        Bin_LT: Record Bin;
        ItemVariant_LT: Record "Item Variant";
        Location_LT: Record Location;
        MDEGeneralMgt_LC: Codeunit "BET FN MDE General Mgt";
        BinWasScan_L: Boolean;
        MissingQtyErr: Label 'Please insert Quantity.';
        MissingBinErr: Label 'Please Scan Bin first.';
        MissingEANErr: Label 'Please Scan EAN first.';
        VariantType_L: Option Service,Product;
    begin
        // Reihenfolge freie Einlagerung
        // 1. Quellstellplatz (Transport)
        // 2. EAN
        // 3. Zielstellplatz
        if Bin_LT.Get(MDEProcess_PT."Location Code", MDEProcess_PT."Scan Input") then begin
            if MDEProcess_PT."Transfer Bin Code" = '' then begin
                //1. Quelle
                MDEProcess_PT."Transfer Bin Code" := Bin_LT.Code;
                MDEProcess_PT."Transfer Bin Scanned Descr." := Bin_LT.Description;
                MDEProcess_PT."Bin Code" := '';
                MDEProcess_PT."Bin Scanned Descr." := '';
                MDEProcess_PT.Quantity := GetInitQuantity();
                MDEProcess_PT."Ready to Post" := false;
                MDEProcess_PT."Scan Input" := '';

                //Sperrkennzeichen prüfen
                CheckBlockValues(MDEProcess_PT, Bin_LT);
                if not MDEProcess_PT.IsTemporary() then
                    MDEProcess_PT.Modify();
                exit(true);
            end else begin
                //3. Quelle
                if MDEProcess_PT.Barcode = '' then
                    Error(MissingEANErr);
                MDEProcess_PT."Bin Code" := Bin_LT.Code;
                MDEProcess_PT."Bin Scanned Descr." := Bin_LT.Description;
                MDEProcess_PT."Ready to Post" := true;
                //Sperrkennzeichen prüfen
                CheckBlockValues(MDEProcess_PT, Bin_LT);
                //letzter Schritt, kein Modify notwendig!
            end;
            BinWasScan_L := true;
        end;

        //2. EAN
        Location_LT.Get(MDEProcess_PT."Location Code");
        if not BinWasScan_L then begin
            if MDEGeneralMgt_LC.GetItemVariantFromItemReferenceBarcode(MDEProcess_PT."Scan Input", ItemVariant_LT) then begin
                if MDEProcess_PT."Transfer Bin Code" = '' then
                    Error(MissingBinErr);
                if MDEProcess_PT.Quantity = 0 then
                    Error(MissingQtyErr);
                MDEProcess_PT.Barcode := MDEProcess_PT."Scan Input";
                MDEProcess_PT."Item No." := ItemVariant_LT."Item No.";
                MDEProcess_PT."Variant Code" := ItemVariant_LT.Code;
                FillFieldsFromItemVariant(MDEProcess_PT, ItemVariant_LT);
                SetFirstCurrentBin(MDEProcess_PT);
                MDEProcess_PT."Ready to Post" := false;
                if not MDEProcess_PT.IsTemporary() then
                    MDEProcess_PT.Modify();
            end;
        end;

        if MDEProcess_PT."Ready to Post" then begin
            if MDEProcess_PT."Is Cancel" then
                MDEGeneralMgt_LC.CheckMDEProcessForCancel(MDEProcess_PT);
            RegisterBinMovement(MDEProcess_PT);
            MDEProcess_PT."Is Cancel" := false;
            MDEProcess_PT.Barcode := '';
            //nach Buchung soll nur die Quelle stehen bleiben!
            MDEProcess_PT."Bin Code" := '';
            MDEProcess_PT."Bin Scanned Descr." := '';
            MDEProcess_PT."Scan Input" := '';
            MDEProcess_PT.Quantity := GetInitQuantity();
            ClearItemFields(MDEProcess_PT);
            exit(true);
        end;
        exit(false);
    end;


    procedure ProcessInputPicking(var MDEProcess_PT: Record "BET FN MDE Process"): Boolean
    var
        Bin_LT: Record Bin;
        ItemVariant_LT: Record "Item Variant";
        MDEGeneralMgt_LC: Codeunit "BET FN MDE General Mgt";
        MDEPickWhseMgt_LC: Codeunit "BET FN MDE Pick Whse Mgt";
        MissingQtyErr: Label 'Please insert Quantity.';
        MissingBinErr: Label 'Please Scan Bin first.';
        ErrorText_L: Text;
    begin
        // Reihenfolge immer

        // 1. Stellplatz
        // 1.1 Leermeldung
        // 2. Barcode

        if MDEProcess_PT."Is Stock Out" then begin
            MDEPickWhseMgt_LC.HandleStockOut(MDEProcess_PT);
            exit;
        end;

        if Bin_LT.Get(MDEProcess_PT."Location Code", MDEProcess_PT."Scan Input") then begin
            MDEProcess_PT."Bin Code" := Bin_LT.Code;
            MDEProcess_PT.Barcode := '';
            MDEProcess_PT.Quantity := GetInitQuantity();
            MDEProcess_PT."Ready to Post" := false;
            MDEProcess_PT."Scan Input" := '';
            //Sperrkennzeichen
            CheckBlockValues(MDEProcess_PT, Bin_LT);
            if not MDEProcess_PT.IsTemporary() then
                MDEProcess_PT.Modify();
            exit(true);
        end;

        if MDEGeneralMgt_LC.GetItemVariantFromItemReferenceBarcode(MDEProcess_PT."Scan Input", ItemVariant_LT) then begin
            if MDEProcess_PT."Bin Code" = '' then
                Error(MissingBinErr);
            if MDEProcess_PT.Quantity = 0 then
                Error(MissingQtyErr);
            MDEProcess_PT.Barcode := MDEProcess_PT."Scan Input";
            MDEProcess_PT."Item No." := ItemVariant_LT."Item No.";
            MDEProcess_PT."Variant Code" := ItemVariant_LT.Code;
            FillFieldsFromItemVariant(MDEProcess_PT, ItemVariant_LT);
            if not MDEPickWhseMgt_LC.CheckBarcodeInWhsActLine(MDEProcess_PT, true, ErrorText_L) then
                Error(ErrorText_L);
            MDEProcess_PT."Ready to Post" := true;
        end;

        if MDEProcess_PT."Ready to Post" then begin
            if MDEProcess_PT."Is Cancel" then
                RegisterCancelScanForPicking(MDEProcess_PT)
            else
                PrepareAndRegisterBinMovementForPicking(MDEProcess_PT);
            MDEProcess_PT.Quantity := GetInitQuantity();
            MDEProcess_PT."Ready to Post" := false;
            MDEProcess_PT."Scan Input" := '';
            //nach EAN Scan soll gescanner Stellplatz stehen bleiben, wenn der NEXT aber neu ist, muss der Lagerplatz auch raus
            if (MDEProcess_PT."Bin Code" <> '') and (MDEProcess_PT."Bin Code" <> MDEProcess_PT."Next Bin Code For Pick") then begin
                MDEProcess_PT."Bin Code" := '';
                MDEProcess_PT."Bin Scanned Descr." := '';
            end;

            MDEProcess_PT.Barcode := '';
            if MDEProcess_PT."Picking Complete" then begin
                MDEProcess_PT."Source Document No." := '';
                MDEProcess_PT."Source Document Type" := 0;
                MDEProcess_PT."Source Table" := 0;
                MDEProcess_PT."Curr. Package to Pick in" := '';
                MDEProcess_PT."Location Code" := '';
                MDEProcess_PT."Whse. Shipment No." := '';
                ClearItemFields(MDEProcess_PT);
            end;
            ClearItemFields(MDEProcess_PT);
            exit(true);
        end;


        exit(false);
    end;


    procedure ProcessInputMultiPicking(var MDEProcess_PT: Record "BET FN MDE Process"): Boolean
    var
        Bin_LT: Record Bin;
        Item_LT: Record Item;
        ItemVariant_LT: Record "Item Variant";
        Location_LT: Record Location;
        PickingCarriageLine_LT: Record "BET FN Picking Carriage Line";
        CurrentWarehouseActivityLine_LT: Record "Warehouse Activity Line";
        MDEGeneralMgt_LC: Codeunit "BET FN MDE General Mgt";
        MDEMulitPickWhseMgt_LC: Codeunit "BET FN MDE Multi Pick Whse Mgt";
        MDEPickWhseMgt_LC: Codeunit "BET FN MDE Pick Whse Mgt";
        // BinBlockedForPickErr: Label 'Bin %1 is block for picking.';
        MissingQtyErr: Label 'Please insert Quantity.';
        MissingBinErr: Label 'Please Scan Bin first.';
        MissingEANErr: Label 'Please Scan EAN first.';
        SystemErr: Label 'system error';
        WrongBarcodeErr: Label 'Wrong Barcode.';
        WrongContErr: Label 'Wrong Container No. scanned.';
        VariantType_L: Option Service,Product;
    begin
        // Reihenfolge immer
        // 1. Stellplatz
        // 2. EAN
        // 2. Container / Behälter

        if MDEProcess_PT."Is Stock Out" then begin
            MDEPickWhseMgt_LC.HandleStockOut(MDEProcess_PT);
            exit(true);
        end;

        //1. BIn
        if Bin_LT.Get(MDEProcess_PT."Location Code", MDEProcess_PT."Scan Input") then begin
            MDEProcess_PT."Bin Code" := Bin_LT.Code;
            MDEProcess_PT."Container No." := '';
            MDEProcess_PT.Barcode := '';
            if MDEProcess_PT.Quantity = 0 then
                MDEProcess_PT.Quantity := GetInitQuantity();
            MDEProcess_PT."Ready to Post" := false;
            if not MDEProcess_PT.IsTemporary() then
                MDEProcess_PT.Modify();
            exit(true);
        end;

        //2. EAN
        if MDEGeneralMgt_LC.GetItemVariantFromItemReferenceBarcode(MDEProcess_PT."Scan Input", ItemVariant_LT) then begin
            if MDEProcess_PT."Bin Code" = '' then
                Error(MissingBinErr);
            if MDEProcess_PT.Quantity = 0 then
                Error(MissingQtyErr);
            if not MDEMulitPickWhseMgt_LC.FindCurrentActivityLine(MDEProcess_PT, CurrentWarehouseActivityLine_LT) then
                Error(SystemErr);
            if CurrentWarehouseActivityLine_LT."Item No." <> ItemVariant_LT."Item No." then
                Error(WrongBarcodeErr);
            if CurrentWarehouseActivityLine_LT."Variant Code" <> ItemVariant_LT.Code then
                Error(WrongBarcodeErr);

            MDEProcess_PT.Barcode := MDEProcess_PT."Scan Input";
            MDEProcess_PT."Item No." := ItemVariant_LT."Item No.";
            Item_LT.Get(ItemVariant_LT."Item No.");
            MDEProcess_PT."Variant Code" := ItemVariant_LT.Code;
            FillFieldsFromItemVariant(MDEProcess_PT, ItemVariant_LT);
            MDEProcess_PT."Container No." := '';
            MDEProcess_PT."Ready to Post" := false;
            if not MDEProcess_PT.IsTemporary() then
                MDEProcess_PT.Modify();
            exit(true);
        end;


        if MDEProcess_PT."Bin Code" = '' then
            Error(MissingBinErr);
        if MDEProcess_PT.Barcode = '' then
            Error(MissingEANErr);

        //3.Container
        if MDEMulitPickWhseMgt_LC.FindContainerNoFromBarCode(PickingCarriageLine_LT, MDEProcess_PT."Scan Input") then begin
            if MDEProcess_PT.Barcode = '' then
                Error(MissingEANErr);
            // Prüfung OB KLT zur aktuelle Warehouse Activity Line gehört
            if not MDEMulitPickWhseMgt_LC.FindCurrentActivityLine(MDEProcess_PT, CurrentWarehouseActivityLine_LT) then
                Error(SystemErr);
            if CurrentWarehouseActivityLine_LT."BET FN Picking Container No" <> PickingCarriageLine_LT.Barcode then
                Error(WrongContErr);

            MDEProcess_PT."Container No." := PickingCarriageLine_LT.Barcode;
            MDEProcess_PT."Ready to Post" := true;
            if not MDEProcess_PT.IsTemporary() then
                MDEProcess_PT.Modify();
        end;

        if MDEProcess_PT."Ready to Post" then begin
            if MDEProcess_PT."Is Cancel" then
                RegisterCancelScanForPicking(MDEProcess_PT)
            else
                PrepareAndRegisterBinMovementForPicking(MDEProcess_PT);
            MDEProcess_PT.Quantity := GetInitQuantity();
            MDEProcess_PT."Ready to Post" := false;
            MDEProcess_PT."Scan Input" := '';
            //nach EAN Scan soll gescanner Stellplatz stehen bleiben, wenn der NEXT aber neu ist, muss der Lagerplatz auch raus
            if (MDEProcess_PT."Bin Code" <> '') and (MDEProcess_PT."Bin Code" <> MDEProcess_PT."Next Bin Code For Pick") then begin
                MDEProcess_PT."Bin Code" := '';
                MDEProcess_PT."Bin Scanned Descr." := '';
            end;
            MDEProcess_PT.Barcode := '';
            MDEProcess_PT."Container No." := '';
            if MDEProcess_PT."Picking Complete" then begin
                MDEProcess_PT."Source Document No." := '';
                MDEProcess_PT."Source Document Type" := 0;
                MDEProcess_PT."Source Table" := 0;
                MDEProcess_PT."Location Code" := '';
                MDEProcess_PT."Whse. Shipment No." := '';
            end;
            ClearItemFields(MDEProcess_PT);
            exit(true);
        end;

        exit(false);
    end;


    procedure ProcessInputOneItemPicking(var MDEProcess_PT: Record "BET FN MDE Process"): Boolean
    var
        Bin_LT: Record Bin;
        Item_LT: Record Item;
        ItemVariant_LT: Record "Item Variant";
        Location_LT: Record Location;
        PickingCarriageLine_LT: Record "BET FN Picking Carriage Line";
        MDEGeneralMgt_LC: Codeunit "BET FN MDE General Mgt";
        MDEMultiPickWhseMgt_LC: Codeunit "BET FN MDE Multi Pick Whse Mgt";
        MDEPickWhseMgt_LC: Codeunit "BET FN MDE Pick Whse Mgt";
        // BinBlockedForPickErr: Label 'Bin %1 is block for picking.';
        ContNotExistingErr: Label 'Container doesnt exists to current Picking Document.';
        MissingQtyErr: Label 'Please insert Quantity.';
        MissingBinErr: Label 'Please Scan Bin first.';
        MissingContNoErr: Label 'Please scan Container No.';
        MissingEANErr: Label 'Please Scan EAN first.';
        VariantType_L: Option Service,Product;
        ErrorText_L: Text;
    begin
        //Behälter könnte entfallen, da es für solche Wagen nur ein Behälter existiert
        //copy from ProcessInputMultiPicking
        // Reihenfolge immer
        // 1. Container / Behälter (Am Anfang, zur Kontrolle, es existiert nur ein Behälter)
        // 2. Stellplatz
        // 3. EAN
        //
        if MDEProcess_PT."Is Stock Out" then begin
            MDEPickWhseMgt_LC.HandleStockOut(MDEProcess_PT);
            exit(true);
        end;

        //1.Container
        if MDEProcess_PT."Container No." = '' then begin
            if MDEMultiPickWhseMgt_LC.FindContainerNoFromBarCode(PickingCarriageLine_LT, MDEProcess_PT."Scan Input") then begin
                if MDEProcess_PT.Quantity = 0 then
                    MDEProcess_PT.Quantity := GetInitQuantity();
                MDEProcess_PT."Container No." := PickingCarriageLine_LT.Barcode;
                //Es gibt in diesem Prozess nur einen Barcode, und der muss am Anfang einmal gescannt werden
                if MDEProcess_PT."Next Container No. For Pick" <> MDEProcess_PT."Container No." then
                    Error(ContNotExistingErr);

                MDEProcess_PT."Ready to Post" := false;
                if not MDEProcess_PT.IsTemporary() then
                    MDEProcess_PT.Modify();
                exit(true);
            end;
        end;

        //2. BIn
        if Bin_LT.Get(MDEProcess_PT."Location Code", MDEProcess_PT."Scan Input") then begin
            if MDEProcess_PT."Container No." = '' then
                Error(MissingContNoErr);
            MDEProcess_PT."Bin Code" := Bin_LT.Code;
            MDEProcess_PT.Barcode := '';
            if MDEProcess_PT.Quantity = 0 then
                MDEProcess_PT.Quantity := GetInitQuantity();
            MDEProcess_PT."Ready to Post" := false;
            if not MDEProcess_PT.IsTemporary() then
                MDEProcess_PT.Modify();
            exit(true);
        end;

        //3. EAN
        if MDEGeneralMgt_LC.GetItemVariantFromItemReferenceBarcode(MDEProcess_PT."Scan Input", ItemVariant_LT) then begin
            if MDEProcess_PT."Container No." = '' then
                Error(MissingContNoErr);
            if MDEProcess_PT."Bin Code" = '' then
                Error(MissingBinErr);
            if MDEProcess_PT.Quantity = 0 then
                Error(MissingQtyErr);

            MDEProcess_PT.Barcode := MDEProcess_PT."Scan Input";
            MDEProcess_PT."Item No." := ItemVariant_LT."Item No.";
            Item_LT.Get(ItemVariant_LT."Item No.");
            MDEProcess_PT."Variant Code" := ItemVariant_LT.Code;
            FillFieldsFromItemVariant(MDEProcess_PT, ItemVariant_LT);
            //COntainer Nummer stehen lassen MDEProcess_PT."Container No." := '';
            MDEProcess_PT."Ready to Post" := true;
            if not MDEPickWhseMgt_LC.CheckBarcodeInWhsActLine(MDEProcess_PT, true, ErrorText_L) then
                Error(ErrorText_L);

            if not MDEProcess_PT.IsTemporary() then
                MDEProcess_PT.Modify();
        end;

        if MDEProcess_PT."Container No." = '' then
            Error(MissingContNoErr);
        if MDEProcess_PT."Bin Code" = '' then
            Error(MissingBinErr);
        if MDEProcess_PT.Barcode = '' then
            Error(MissingEANErr);

        if MDEProcess_PT."Ready to Post" then begin
            if MDEProcess_PT."Is Cancel" then
                RegisterCancelScanForPicking(MDEProcess_PT)
            else
                PrepareAndRegisterBinMovementForPicking(MDEProcess_PT);
            MDEProcess_PT.Quantity := GetInitQuantity();
            MDEProcess_PT."Ready to Post" := false;
            MDEProcess_PT."Scan Input" := '';
            //nach EAN Scan soll gescanner Stellplatz stehen bleiben, wenn der NEXT aber neu ist, muss der Lagerplatz auch raus
            if (MDEProcess_PT."Bin Code" <> '') and (MDEProcess_PT."Bin Code" <> MDEProcess_PT."Next Bin Code For Pick") then begin
                MDEProcess_PT."Bin Code" := '';
                MDEProcess_PT."Bin Scanned Descr." := '';
            end;
            MDEProcess_PT.Barcode := '';
            //Behälter stehen lassen, da nur einer existiert MDEProcess_PT."Container No." := '';
            if MDEProcess_PT."Picking Complete" then begin
                MDEProcess_PT."Source Document No." := '';
                MDEProcess_PT."Source Document Type" := 0;
                MDEProcess_PT."Source Table" := 0;
                MDEProcess_PT."Location Code" := '';
                MDEProcess_PT."Whse. Shipment No." := '';
            end;
            ClearItemFields(MDEProcess_PT);
            exit(true);
        end;

        exit(false);
    end;

    #endregion Process

    #region Register

    procedure RegisterBinMovement(var MDEProcess_PTT: Record "BET FN MDE Process" temporary)
    var
        FromBin_LT: Record Bin;
        ToBin_LT: Record Bin;
        BinContent_LT: Record "Bin Content";
        Location_LT: Record Location;
        WarehouseJournalLine_LT: Record "Warehouse Journal Line";
        MDEGeneralMgt_LC: Codeunit "BET FN MDE General Mgt";
        WhseJnlRegister_LC: Codeunit "Whse. Jnl.-Register Line";
        InventoryBuffer_L: Decimal;
        MissingInvErr: Label 'Insufficient Inventory on  Bin "%1", Location Code "%2" for Item No. "%3", Variant Code "%4"', Comment = '%1 %2 %3 %4';
        InternalErr: Label 'internal error';
    begin
        MDEGeneralMgt_LC.CheckMDEProcessContainer(MDEProcess_PTT);

        Location_LT.Get(MDEProcess_PTT."Location Code");
        Location_LT.TestField("Bin Mandatory");


        case MDEProcess_PTT.Type of
            MDEProcess_PTT.Type::"Free Put-away":
                begin
                    MDEProcess_PTT.TestField("Transfer Bin Code");
                    if MDEProcess_PTT."Is Cancel" then begin
                        FromBin_LT.Get(Location_LT.Code, MDEProcess_PTT."Bin Code");
                        ToBin_LT.Get(Location_LT.Code, MDEProcess_PTT."Transfer Bin Code");
                    end else begin
                        FromBin_LT.Get(Location_LT.Code, MDEProcess_PTT."Transfer Bin Code");
                        ToBin_LT.Get(Location_LT.Code, MDEProcess_PTT."Bin Code");
                    end;
                end;
            MDEProcess_PTT.Type::"Free Take":
                begin
                    MDEProcess_PTT.TestField("Transfer Bin Code");
                    if MDEProcess_PTT."Is Cancel" then begin
                        FromBin_LT.Get(Location_LT.Code, MDEProcess_PTT."Transfer Bin Code");
                        ToBin_LT.Get(Location_LT.Code, MDEProcess_PTT."Bin Code");
                    end else begin
                        FromBin_LT.Get(Location_LT.Code, MDEProcess_PTT."Bin Code");
                        ToBin_LT.Get(Location_LT.Code, MDEProcess_PTT."Transfer Bin Code");
                    end;
                end;
            MDEProcess_PTT.Type::"Put-away from Receipt":
                begin
                    Location_LT.TestField("Receipt Bin Code");
                    if MDEProcess_PTT."Is Cancel" then begin
                        FromBin_LT.Get(Location_LT.Code, MDEProcess_PTT."Bin Code");
                        ToBin_LT.Get(Location_LT.Code, Location_LT."Receipt Bin Code");
                    end else begin
                        FromBin_LT.Get(Location_LT.Code, Location_LT."Receipt Bin Code");
                        ToBin_LT.Get(Location_LT.Code, MDEProcess_PTT."Bin Code");
                    end;
                end;
            MDEProcess_PTT.Type::Picking:
                begin
                    Error('FN: Separate Funktion, da KommZeilen gebucht werden')
                end;

            MDEProcess_PTT.Type::Removal:
                begin
                    Error('Noch nicht umgesetzt!');
                    //      Location_LT.TestField("Removal Bin Code");
                    //      if MDEProcess_PTT."Is Cancel" then begin
                    //        FromBin_LT.Get(Location_LT.Code,Location_LT."Removal Bin Code");
                    //        ToBin_LT.Get(Location_LT.Code,MDEProcess_PTT."Bin Code");
                    //      end else begin
                    //        FromBin_LT.Get(Location_LT.Code,MDEProcess_PTT."Bin Code");
                    //        ToBin_LT.Get(Location_LT.Code,Location_LT."Removal Bin Code");
                    //      end;
                end;
            else
                Error(InternalErr);
        end;

        BinContent_LT.Reset();
        BinContent_LT.SetRange("Location Code", Location_LT.Code);
        BinContent_LT.SetRange("Bin Code", FromBin_LT.Code);
        BinContent_LT.SetRange("Item No.", MDEProcess_PTT."Item No.");
        BinContent_LT.SetRange("Variant Code", MDEProcess_PTT."Variant Code");

        if not BinContent_LT.FindFirst() then
            Error(MissingInvErr, FromBin_LT.Code, Location_LT.Code, MDEProcess_PTT."Item No.", MDEProcess_PTT."Variant Code");

        InventoryBuffer_L := MDEGeneralMgt_LC.GetAvailabilityBinContent(BinContent_LT);

        if InventoryBuffer_L < MDEProcess_PTT.Quantity then
            Error(MissingInvErr, FromBin_LT.Code, Location_LT.Code, MDEProcess_PTT."Item No.", MDEProcess_PTT."Variant Code");

        //Warehouse Journal Line füllen
        FillWarehouseJournalLineFromMDEProcess(WarehouseJournalLine_LT, MDEProcess_PTT, FromBin_LT.Code, ToBin_LT.Code);

        WarehouseJournalLine_LT.Validate("Entry Type", WarehouseJournalLine_LT."Entry Type"::Movement);

        WhseJnlRegister_LC.Run(WarehouseJournalLine_LT);
        FillLastScannedFields(MDEProcess_PTT);
    end;

    local procedure RegisterBinMovementForPicking(WarehouseActivityHeader_PT: Record "Warehouse Activity Header"; var MDEProcess_PTT: Record "BET FN MDE Process" temporary)
    var
        WarehouseActivityLine_LT: Record "Warehouse Activity Line";
        WMSMgt_LC: Codeunit "WMS Management";
    begin
        WarehouseActivityLine_LT.Reset();
        WarehouseActivityLine_LT.SetRange("Activity Type", WarehouseActivityHeader_PT.Type);
        WarehouseActivityLine_LT.SetRange("No.", WarehouseActivityHeader_PT."No.");
        //nur die Zeilen anfassen, die gescannt wurden?
        WarehouseActivityLine_LT.SetRange("Item No.", MDEProcess_PTT."Item No.");
        WarehouseActivityLine_LT.SetRange("Variant Code", MDEProcess_PTT."Variant Code");

        //Es benötigt immer die Take und Place Zeile die nicht mit einander verbunden sind / wird vorher im Prepare abgehandelt
        // if MDEProcess_PTT."Next Source Document Line No." <> 0 then begin
        //  MDEProcess_PTT.TestField(Type,MDEProcess_PTT.Type::"Multi Picking");
        //  WarehouseActivityLine_LT.SetRange("Line No.",MDEProcess_PTT."Next Source Document Line No.");
        // end;

        WarehouseActivityLine_LT.FindSet(true, false);
        WarehouseActivityLine_LT.FilterGroup(3);
        WarehouseActivityLine_LT.SetRange(Breakbulk);
        WarehouseActivityLine_LT.FilterGroup(0);

        WMSMgt_LC.CheckBalanceQtyToHandle(WarehouseActivityLine_LT);
        RegisterPickingDocumentLines(WarehouseActivityLine_LT, true);
    end;


    procedure PrepareAndRegisterBinMovementForPicking(var MDEProcess_PTT: Record "BET FN MDE Process" temporary)
    var
        PackageHeader_LT: Record "BET FN Package Header";
        WarehouseActivityHeader_LT: Record "Warehouse Activity Header";
        GeneralScanMgt_LC: Codeunit "BET FN General Scan Mgt";
        MDEGeneralMgt_LC: Codeunit "BET FN MDE General Mgt";
        MDEPickWhseMgt_LC: Codeunit "BET FN MDE Pick Whse Mgt";
        WrongLocCodeErr: Label 'Location Code %1 from the Picking Document %2 must be the same as in scan process.', Comment = '%1 %2';
    begin
        MDEGeneralMgt_LC.CheckMDEProcessContainer(MDEProcess_PTT);

        WarehouseActivityHeader_LT.Get(MDEProcess_PTT."Source Document Type", MDEProcess_PTT."Source Document No.");
        if WarehouseActivityHeader_LT."Location Code" <> MDEProcess_PTT."Location Code" then
            Error(WrongLocCodeErr, WarehouseActivityHeader_LT."No.", WarehouseActivityHeader_LT."Location Code");

        //Bewegungsmengen setzen
        MDEPickWhseMgt_LC.FillQuantityToHandleOnWhseActivityDoc(WarehouseActivityHeader_LT, MDEProcess_PTT, false);

        // Paketzeile erstellen
        //Wird in FillQuantityToHandle gemacht, da dort genau klar ist, für welchen WA gepackt wird (Bei Ein Artikel Aufträgen mit einer Wanne Wichtig!!!)
        // PackageHeader_LT.Get(MDEProcess_PTT."Curr. Package to Pick in");
        // GeneralScanMgt_LC.ScannEANToPackage(PackageHeader_LT,MDEProcess_PTT.Barcode,MDEProcess_PTT.Quantity);

        //Registrieren
        RegisterBinMovementForPicking(WarehouseActivityHeader_LT, MDEProcess_PTT);

        //nächsten Stellplatz/Artikel
        MDEPickWhseMgt_LC.WriteNextItemToPickOnMDEProcessContainer(MDEProcess_PTT);

        //letzte gescannt Zeilen schreiben
        FillLastScannedFields(MDEProcess_PTT);

        //Prüfen, ob Komm. beleg vollständig abgearbeitet
        MDEProcess_PTT."Picking Complete" := MDEPickWhseMgt_LC.CheckPickingComplete(WarehouseActivityHeader_LT);

        //ggf. Mengen von Kommi. Zone auf WA Zone umbuchen
        if MDEProcess_PTT."Picking Complete" then begin
            MDEPickWhseMgt_LC.CompletePicking(WarehouseActivityHeader_LT);
        end;
    end;


    procedure RegisterPickingDocumentLines(var WarehouseActivityLine_PT: Record "Warehouse Activity Line"; ShowHideDialog_P: Boolean): Boolean
    var
        WhseActivityRegister_LC: Codeunit "Whse.-Activity-Register";
    begin
        WhseActivityRegister_LC.ShowHideDialog(ShowHideDialog_P);
        WhseActivityRegister_LC.SetSuppressCommit(true);
        WhseActivityRegister_LC.Run(WarehouseActivityLine_PT);

        if GetLastErrorText <> '' then
            exit(false);

        exit(true);
    end;

    #endregion Register

    #region Cancel Register Picking (Nicht umgesetzt)

    local procedure RegisterCancelScanForPicking(var MDEProcess_PTT: Record "BET FN MDE Process" temporary)
    var
        EAN_LT: Record "BET FN EAN";
        ItemVariant_LT: Record "Item Variant";
        Location_LT: Record Location;
        WarehouseActivityHeader_LT: Record "Warehouse Activity Header";
        WarehouseJournalLine_LT: Record "Warehouse Journal Line";
        WarehouseShipmentLine_LT: Record "Warehouse Shipment Line";
        MDEGeneralMgt_LC: Codeunit "BET FN MDE General Mgt";
        WrongLocCodeErr: Label 'Location Code %1 from the Picking Document %2 must be the same as in scan process.', Comment = '%1 %2';
        VariantType_L: Option Service,Product;
    begin
        Error('Aktuell nicht entwickelt');
        // MDEGeneralMgt_LC.CheckMDEProcessForCancel(MDEProcess_PTT);
        //
        // WarehouseActivityHeader_LT.Get(MDEProcess_PTT."Source Document Type",MDEProcess_PTT."Source Document No.");
        // if WarehouseActivityHeader_LT."Location Code" <> MDEProcess_PTT."Location Code" then
        //  Error(Text01_L,WarehouseActivityHeader_LT."No.",WarehouseActivityHeader_LT."Location Code");
        //
        // //Stellplatzbuchung
        // RegisterBinMovementForCancelScan(MDEProcess_PTT);
        //
        // //Kommissionierbeleg neue Zeile
        // MDEGeneralMgt_LC.GetItemVariantFromBarcode(MDEProcess_PTT.Barcode,ItemVariant_LT);
        // //EAN_LT.Get(MDEProcess_PTT.Barcode);
        // GetShipmentLineForStornoScan(MDEProcess_PTT,WarehouseShipmentLine_LT);  //WA Zeile aus Reg. Beleg finden für Variante/Stellplatz
        //
        // CreatePick_Line(WarehouseActivityHeader_LT,WarehouseShipmentLine_LT,ItemVariant_LT,MDEProcess_PTT.Quantity,MDEProcess_PTT."Location Code"); //neue Kommi.zeile erstellen
        // BinProposalAfterCancelScan(WarehouseActivityHeader_LT,WarehouseShipmentLine_LT,MDEProcess_PTT); //Stellplatz für neue Zeile ermitteln
        //
        // ClearNextForPickFieldsOnMDEProcessContainer(MDEProcess_PTT);
        // WriteNextItemToPickOnMDEProcessContainer(MDEProcess_PTT);
        // MDEProcess_PTT."Is Cancel" := false;
    end;

    local procedure RegisterBinMovementForCancelScan(var MDEProcess_PTT: Record "BET FN MDE Process" temporary)
    var
        TargetBinForPicking_LT: Record Bin;
        Location_LT: Record Location;
        WarehouseJournalLine_LT: Record "Warehouse Journal Line";
        WhseJnlRegisterLine_LC: Codeunit "Whse. Jnl.-Register Line";
    begin
        //Stellplatzumlagerung bei Storno Scan
        Error('Aktuell nicht Entwickelt');
        // Location_LT.Get(MDEProcess_PTT."Location Code");
        // Location_LT.TestField("Shipment Bin Code");
        // TargetBinForPicking_LT.Get(Location_LT.Code,Location_LT."Shipment Bin Code");
        //
        // WarehouseJournalLine_LT.Init();
        // MDELogisticMgt_LC.FillWarehouseJournalLineFromMDEProcess(WarehouseJournalLine_LT,MDEProcess_PTT,TargetBinForPicking_LT.Code,MDEProcess_PTT."Bin Code");
        // WarehouseJournalLine_LT.Validate("Entry Type",WarehouseJournalLine_LT."Entry Type"::Movement);
        // WhseJnlRegisterLine_LC.Run(WarehouseJournalLine_LT);
    end;

    local procedure GetShipmentLineForStornoScan(var MDEProcess_PTT: Record "BET FN MDE Process" temporary; var WarehouseShipmentLine_PT: Record "Warehouse Shipment Line")
    // var
    // ItemVariant_LT: Record "Item Variant";
    // RegisteredWhseActivityHdr_LT: Record "Registered Whse. Activity Hdr.";
    // RegisteredWhseActivityLine_LT: Record "Registered Whse. Activity Line";
    // SkipLoop_L: Boolean;
    // Text01_L: Label 'Cancel can''t be processed.';
    // VariantType_L: Option Service,Product;
    begin
        //Warenausgangszeile aus reg. Beleg für Storno ermitteln #PIII
        Error('Aktuell nicht Entwickelt');
        // SkipLoop_L := false;
        // MDEProcess_PTT.TestField("Source Table", Database::"Warehouse Activity Header");
        //
        // MDELogisticMgt_LC.GetItemVariantFromBarcode(MDEProcess_PTT.Barcode,ItemVariant_LT); //beterna DS MG 12.04.18  #HFMG120418_1
        // //statt:EAN_LT.Get(MDEProcess_PTT.Barcode);
        //
        // RegisteredWhseActivityHdr_LT.Reset();
        // RegisteredWhseActivityHdr_LT.SetCurrentKey("Whse. Activity No.");
        // RegisteredWhseActivityHdr_LT.SetRange("Whse. Activity No.",MDEProcess_PTT."Source Document No.");
        // RegisteredWhseActivityHdr_LT.FindLast();
        //
        // RegisteredWhseActivityLine_LT.Reset();
        // RegisteredWhseActivityLine_LT.SetCurrentKey("Whse. Document Type","Item No.","Variant Code","Bin Code");
        // RegisteredWhseActivityLine_LT.SetRange("Whse. Document Type",RegisteredWhseActivityLine_LT."Whse. Document Type"::Shipment);
        // RegisteredWhseActivityLine_LT.SetRange("Item No.",ItemVariant_LT."Item No.");
        // RegisteredWhseActivityLine_LT.SetRange("Variant Code",ItemVariant_LT.Code);
        // RegisteredWhseActivityLine_LT.SetRange("Bin Code",MDEProcess_PTT."Bin Code");
        // RegisteredWhseActivityLine_LT.SetFilter(Quantity,'>=%1',MDEProcess_PTT.Quantity);
        // RegisteredWhseActivityLine_LT.FindSet(TRUE,false);
        //
        // repeat
        //  if (RegisteredWhseActivityLine_LT.Quantity - RegisteredWhseActivityLine_LT."Canceled Quantity") >= MDEProcess_PTT.Quantity then begin
        //    WarehouseShipmentLine_PT.Get(RegisteredWhseActivityLine_LT."Whse. Document No.",RegisteredWhseActivityLine_LT."Whse. Document Line No.");
        //    RegisteredWhseActivityLine_LT."Canceled Quantity" += MDEProcess_PTT.Quantity;
        //    RegisteredWhseActivityLine_LT.Canceled := true;
        //    RegisteredWhseActivityLine_LT.Modify();
        //    SkipLoop_L := true;
        //  end;
        // until (RegisteredWhseActivityLine_LT.Next() = 0) OR (SkipLoop_L);
        //
        // if not SkipLoop_L then
        //  Error(Text01_L);
    end;

    #endregion Cancel Register Picking (Nicht umgesetzt)

    #region Fill

    procedure FillWarehouseJournalLineFromMDEProcess(var WarehouseJournalLine_PT: Record "Warehouse Journal Line"; var MDEProcess_PTT: Record "BET FN MDE Process" temporary; FromBinCode_P: Code[20]; ToBinCode_P: Code[20])
    var
        BEWarehouseSetup_LT: Record "BET FN BE Warehouse Setup";
        FromBin_LT: Record Bin;
        ToBin_LT: Record Bin;
        Location_LT: Record Location;
    begin
        //Warehouse Journal Line aus MDE Process Container füllen. Entry Type muss außerhalb gefüllt werden
        BEWarehouseSetup_LT.Get();
        BEWarehouseSetup_LT.TestField("MDE Whse. J. Template");
        BEWarehouseSetup_LT.TestField("MDE Whse. J. Batch Name");

        Location_LT.Get(MDEProcess_PTT."Location Code");

        if FromBinCode_P <> '' then
            FromBin_LT.Get(Location_LT.Code, FromBinCode_P);

        if ToBinCode_P <> '' then
            ToBin_LT.Get(Location_LT.Code, ToBinCode_P);

        WarehouseJournalLine_PT.Init();
        WarehouseJournalLine_PT.Validate("Journal Template Name", BEWarehouseSetup_LT."MDE Whse. J. Template");
        WarehouseJournalLine_PT.Validate("Journal Batch Name", BEWarehouseSetup_LT."MDE Whse. J. Batch Name");
        WarehouseJournalLine_PT.Validate("Location Code", Location_LT.Code);
        WarehouseJournalLine_PT.Validate("Item No.", MDEProcess_PTT."Item No.");
        WarehouseJournalLine_PT.Validate("Variant Code", MDEProcess_PTT."Variant Code");


        if FromBin_LT.Code <> '' then begin
            WarehouseJournalLine_PT.Validate("From Zone Code", FromBin_LT."Zone Code");
            WarehouseJournalLine_PT.Validate("From Bin Code", FromBin_LT.Code);
        end;

        if ToBin_LT.Code <> '' then begin
            WarehouseJournalLine_PT.Validate("To Zone Code", ToBin_LT."Zone Code");
            WarehouseJournalLine_PT.Validate("To Bin Code", ToBin_LT.Code);
        end;

        WarehouseJournalLine_PT.Validate(Quantity, MDEProcess_PTT.Quantity);
    end;

    procedure FillWarehouseJournalLineFromBinContent(BinContent_PT: Record "Bin Content"; var WarehouseJournalLine_PT: Record "Warehouse Journal Line"; FromBinCode_P: Code[20]; ToBinCode_P: Code[20])
    var
        BEWarehouseSetup_LT: Record "BET FN BE Warehouse Setup";
        FromBin_LT: Record Bin;
        ToBin_LT: Record Bin;
        Location_LT: Record Location;
    begin
        //Warehouse Journal Line aus Bin Content füllen. Entry Type muss außerhalb gefüllt werden
        BEWarehouseSetup_LT.Get();
        BEWarehouseSetup_LT.TestField("MDE Whse. J. Template");
        BEWarehouseSetup_LT.TestField("MDE Whse. J. Batch Name");

        Location_LT.Get(BinContent_PT."Location Code");

        if FromBinCode_P <> '' then
            FromBin_LT.Get(Location_LT.Code, FromBinCode_P);

        if ToBinCode_P <> '' then
            ToBin_LT.Get(Location_LT.Code, ToBinCode_P);

        WarehouseJournalLine_PT.Init();
        WarehouseJournalLine_PT.Validate("Journal Template Name", BEWarehouseSetup_LT."MDE Whse. J. Template");
        WarehouseJournalLine_PT.Validate("Journal Batch Name", BEWarehouseSetup_LT."MDE Whse. J. Batch Name");
        WarehouseJournalLine_PT.Validate("Item No.", BinContent_PT."Item No.");
        WarehouseJournalLine_PT.Validate("Variant Code", BinContent_PT."Variant Code");
        WarehouseJournalLine_PT.Validate("Location Code", Location_LT.Code);

        if FromBin_LT.Code <> '' then begin
            WarehouseJournalLine_PT.Validate("From Zone Code", FromBin_LT."Zone Code");
            WarehouseJournalLine_PT.Validate("From Bin Code", FromBin_LT.Code);
        end;

        if ToBin_LT.Code <> '' then begin
            WarehouseJournalLine_PT.Validate("To Zone Code", ToBin_LT."Zone Code");
            WarehouseJournalLine_PT.Validate("To Bin Code", ToBin_LT.Code);
        end;
        BinContent_PT.CalcFields(Quantity);
        WarehouseJournalLine_PT.Validate(Quantity, BinContent_PT.Quantity);
    end;

    local procedure FillFieldsFromItemVariant(var MDEProcess_PTT: Record "BET FN MDE Process"; ItemVariant_LT: Record "Item Variant")
    var
        Item_LT: Record Item;
    begin
        Item_LT.Get(ItemVariant_LT."Item No.");
        MDEProcess_PTT."Item Description" := Item_LT.Description;
        MDEProcess_PTT.Colour := ItemVariant_LT."BET FN Colour";
        ItemVariant_LT.CalcFields("BET FN Colour Description");
        MDEProcess_PTT."Colour Description" := ItemVariant_LT."BET FN Colour Description";
        MDEProcess_PTT."Size Run" := ItemVariant_LT."BET FN Size Run";
        MDEProcess_PTT.Size := ItemVariant_LT."BET FN Size";
        MDEProcess_PTT."Item No. 2" := Item_LT."No. 2";
    end;

    procedure FillLastScannedFields(var MDEProcess_PTT: Record "BET FN MDE Process" temporary)
    var
        Bin_LT: Record Bin;
        MLTOnBin_LT: Record Bin;
        BinContent_LT: Record "Bin Content";
        Item_LT: Record Item;
        ItemVariant_LT: Record "Item Variant";
        Location_LT: Record Location;
        ScanCheckHeader_LT: Record "BET FN Scan Check Header";
        ScanCheckLine_LT: Record "BET FN Scan Check Line";
        WarehouseReceiptHeader_LT: Record "Warehouse Receipt Header";
        MDEGeneralMgt_LC: Codeunit "BET FN MDE General Mgt";
        ScanCheckMgt_LC: Codeunit "BET FN Scan Check Mgt";
        ScanWhsReceiptLastText3Lbl: Label '%1 | %2 (Outst.: %3)', Comment = '%1 %2 %3';
        FreeTakeLastTextLbl: Label '%1 | %2 | %3', Comment = '%1 %2 %3';
        LastTextLbl: Label '%1 | %2 | %3', Comment = '%1 %2 %3';
        PickLastTextLbl: Label '%1 | %2 | %3', Comment = '%1 %2 %3';
        MultiLastTextLbl: Label '%1 | %2 | %3 | %4', Comment = '%1 %2 %3 %4';
        OneItemLastTextLbl: Label '%1 | %2 | %3 | %4', Comment = '%1 %2 %3 %4';
        LastText2Lbl: Label '%1 | %2 | %3 | %4 | %5 | %6', Comment = '%1 %2 %3 %4 %5 %6';
        LastText3Lbl: Label '%1 | %2 | %3 | %4 | %5 | %6', Comment = '%1 %2 %3 %4 %5 %6';
        ScanWhsReceiptLastTextLbl: Label '%1 Quantity %2', Comment = '%1 %2';
        ScanWhsReceiptLastTextCancelLbl: Label '%1 Quantity -%2', Comment = '%1 %2';
        FillLastText2Array_L: array[6] of Text;
        FillLastText3Array_L: array[6] of Text;
        FillLastTextArray_L: array[6] of Text;
        LastText2_L: Text;
        LastText3_L: Text;
        LastText_L: Text;
    begin
        Item_LT.Get(MDEProcess_PTT."Item No.");
        Location_LT.Get(MDEProcess_PTT."Location Code");
        ItemVariant_LT.Get(MDEProcess_PTT."Item No.", MDEProcess_PTT."Variant Code");
        ItemVariant_LT.CalcFields("BET FN Colour Description");
        MDEProcess_PTT."Last Item No. Scanned" := MDEProcess_PTT."Item No.";
        MDEProcess_PTT."Last Item Variant Scanned" := MDEProcess_PTT."Variant Code";
        MDEProcess_PTT."Last Item Description Scanned" := Item_LT.Description;
        MDEProcess_PTT."Last Barcode Scanned" := MDEProcess_PTT.Barcode;
        MDEProcess_PTT."Last Bin Scanned" := MDEProcess_PTT."Bin Code";
        MDEProcess_PTT."Las Container No. For Pick" := MDEProcess_PTT."Container No.";

        Location_LT.get(MDEProcess_PTT."Location Code");
        if Location_LT."Directed Put-away and Pick" then
            Bin_LT.Get(MDEProcess_PTT."Location Code", MDEProcess_PTT."Last Bin Scanned");

        MDEProcess_PTT."Last Bin Scanned Descr." := Bin_LT.Description;

        MDEProcess_PTT."Last Quantity Scanned" := MDEProcess_PTT.Quantity;

        Clear(LastText_L);
        Clear(LastText2_L);
        Clear(LastText3_L);

        Clear(FillLastTextArray_L);
        Clear(FillLastText2Array_L);
        Clear(FillLastText3Array_L);

        //Standard, Abweichungen können je Prozess definiert werden
        //Konstanten %1, %2, %3, %4 mit Werten befüllen
        FillLastTextArray_L[1] := MDEProcess_PTT."Last Barcode Scanned";
        FillLastTextArray_L[2] := Format(MDEProcess_PTT."Last Quantity Scanned");
        FillLastTextArray_L[3] := MDEProcess_PTT."Last Bin Scanned Descr.";
        FillLastTextArray_L[4] := '';

        case MDEProcess_PTT.Type of
            MDEProcess_PTT.Type::"Free Take":
                begin
                    LastText_L := FreeTakeLastTextLbl;
                    FillLastTextArray_L[1] := MDEProcess_PTT."Last Bin Scanned Descr.";
                    FillLastTextArray_L[2] := Format(MDEProcess_PTT."Last Quantity Scanned");
                    FillLastTextArray_L[3] := MDEProcess_PTT."Last Barcode Scanned";
                    FillLastTextArray_L[4] := '';
                end;
            MDEProcess_PTT.Type::Picking:
                begin
                    LastText_L := PickLastTextLbl;
                    FillLastTextArray_L[1] := MDEProcess_PTT."Last Bin Scanned Descr.";
                    FillLastTextArray_L[2] := Format(MDEProcess_PTT."Last Quantity Scanned");
                    FillLastTextArray_L[3] := MDEProcess_PTT."Last Barcode Scanned";
                    FillLastTextArray_L[4] := '';
                end;
            MDEProcess_PTT.Type::"One Item Picking":
                begin
                    LastText_L := OneItemLastTextLbl;
                    FillLastTextArray_L[1] := MDEProcess_PTT."Las Container No. For Pick";
                    FillLastTextArray_L[2] := MDEProcess_PTT."Last Bin Scanned Descr.";
                    FillLastTextArray_L[3] := MDEProcess_PTT."Last Barcode Scanned";
                    ;
                    FillLastTextArray_L[4] := Format(MDEProcess_PTT."Last Quantity Scanned");
                end;
            MDEProcess_PTT.Type::"Multi Picking":
                begin
                    LastText_L := MultiLastTextLbl;
                    FillLastTextArray_L[1] := MDEProcess_PTT."Last Bin Scanned Descr.";
                    FillLastTextArray_L[2] := MDEProcess_PTT."Last Barcode Scanned";
                    FillLastTextArray_L[3] := MDEProcess_PTT."Las Container No. For Pick";
                    FillLastTextArray_L[4] := Format(MDEProcess_PTT."Last Quantity Scanned");
                end;
            MDEProcess_PTT.Type::"Scan Whse. Receipt":
                begin
                    //Scan Last 1
                    if MDEProcess_PTT."Is Cancel" then begin
                        LastText_L := ScanWhsReceiptLastTextCancelLbl;
                    end else begin
                        LastText_L := ScanWhsReceiptLastTextLbl;
                    end;

                    FillLastTextArray_L[1] := MDEProcess_PTT."Last Barcode Scanned";
                    FillLastTextArray_L[2] := Format(MDEProcess_PTT."Last Quantity Scanned");
                    FillLastTextArray_L[3] := '';
                    FillLastTextArray_L[4] := '';

                    //Scan Last 2
                    LastText2_L := LastText2Lbl;
                    FillLastText2Array_L[1] := MDEProcess_PTT."Last Item Description Scanned";
                    FillLastText2Array_L[2] := Format(MDEProcess_PTT."Last Quantity Scanned");
                    FillLastText2Array_L[3] := ItemVariant_LT."BET FN Colour";
                    FillLastText2Array_L[4] := ItemVariant_LT."BET FN Colour Description";
                    FillLastText2Array_L[5] := ItemVariant_LT."BET FN Size Run";
                    FillLastText2Array_L[6] := ItemVariant_LT."BET FN Size";

                    //Scan Last 3
                    WarehouseReceiptHeader_LT.Get(MDEProcess_PTT."Whse. Receipt No.");
                    ScanCheckHeader_LT.Get(ScanCheckMgt_LC.CreateScanDocument(WarehouseReceiptHeader_LT, false));

                    Clear(ScanCheckLine_LT);
                    ScanCheckLine_LT.SetRange("Document No.", ScanCheckHeader_LT."Document No.");
                    ScanCheckLine_LT.SetRange("Item No.", MDEProcess_PTT."Last Item No. Scanned");
                    ScanCheckLine_LT.SetRange("Variant Code", MDEProcess_PTT."Last Item Variant Scanned");
                    if ScanCheckLine_LT.FindFirst() then begin
                        LastText3_L := ScanWhsReceiptLastText3Lbl;
                        FillLastText3Array_L[1] := Format(ScanCheckLine_LT."Qty. Recorded");
                        FillLastText3Array_L[2] := Format(ScanCheckLine_LT."Qty. Expected");
                        FillLastText3Array_L[3] := Format(ScanCheckLine_LT."Qty. Expected" - ScanCheckLine_LT."Qty. Recorded");
                        FillLastText3Array_L[4] := '';
                        FillLastText3Array_L[5] := '';
                        FillLastText3Array_L[6] := '';
                    end;
                end;
            else begin
                    LastText_L := LastTextLbl;
                    LastText2_L := LastText2Lbl;
                    LastText3_L := LastText3Lbl;
                end;
        end;

        //Last Scan Text 1
        MDEProcess_PTT."Last Scan Text" := StrSubstNo(LastText_L,
                                                      FillLastTextArray_L[1],
                                                      FillLastTextArray_L[2],
                                                      FillLastTextArray_L[3],
                                                      FillLastTextArray_L[4]
                                                      );
        if LastText2_L <> '' then begin
            MDEProcess_PTT."Last Scan Text 2" := StrSubstNo(LastText2_L,
                                                          FillLastText2Array_L[1],
                                                          FillLastText2Array_L[2],
                                                          FillLastText2Array_L[3],
                                                          FillLastText2Array_L[4],
                                                          FillLastText2Array_L[5],
                                                          FillLastText2Array_L[6]
                                                          );
        end;

        if LastText3_L <> '' then begin
            //Aktuell nicht verwendet
            MDEProcess_PTT."Last Scan Text 3" := StrSubstNo(LastText3_L,
                                                          FillLastText3Array_L[1],
                                                          FillLastText3Array_L[2],
                                                          FillLastText3Array_L[3],
                                                          FillLastText3Array_L[4],
                                                          FillLastText3Array_L[5],
                                                          FillLastText3Array_L[6]
                                                          );
        end;

        case MDEProcess_PTT.Type of
            MDEProcess_PTT.Type::"Free Take", MDEProcess_PTT.Type::Picking, MDEProcess_PTT.Type::"Multi Picking":
                begin
                    MDEProcess_PTT."Inventory From Bin" := MDEGeneralMgt_LC.GetVariantAvailabilityOnBin(MDEProcess_PTT."Last Item No. Scanned",
                                                                                        MDEProcess_PTT."Last Item Variant Scanned",
                                                                                        Location_LT.Code,
                                                                                        MDEProcess_PTT."Last Bin Scanned");

                    MDEProcess_PTT."Inventory To Bin" := MDEGeneralMgt_LC.GetVariantAvailabilityOnBin(MDEProcess_PTT."Last Item No. Scanned",
                                                                                      MDEProcess_PTT."Last Item Variant Scanned",
                                                                                      Location_LT.Code,
                                                                                      MDEProcess_PTT."Transfer Bin Code");


                end;
            MDEProcess_PTT.Type::"Put-away from Receipt":
                begin
                    MDEProcess_PTT."Inventory From Bin" := MDEGeneralMgt_LC.GetVariantAvailabilityOnBin(MDEProcess_PTT."Last Item No. Scanned",
                                                                                        MDEProcess_PTT."Last Item Variant Scanned",
                                                                                        Location_LT.Code,
                                                                                        Location_LT."Receipt Bin Code");

                    MDEProcess_PTT."Inventory To Bin" := MDEGeneralMgt_LC.GetVariantAvailabilityOnBin(MDEProcess_PTT."Last Item No. Scanned",
                                                                                        MDEProcess_PTT."Last Item Variant Scanned",
                                                                                        Location_LT.Code,
                                                                                        MDEProcess_PTT."Last Bin Scanned");

                end;
            MDEProcess_PTT.Type::"Free Put-away":
                begin
                    MDEProcess_PTT."Inventory From Bin" := MDEGeneralMgt_LC.GetVariantAvailabilityOnBin(MDEProcess_PTT."Last Item No. Scanned",
                                                                                        MDEProcess_PTT."Last Item Variant Scanned",
                                                                                        Location_LT.Code,
                                                                                        MDEProcess_PTT."Transfer Bin Code");

                    MDEProcess_PTT."Inventory To Bin" := MDEGeneralMgt_LC.GetVariantAvailabilityOnBin(MDEProcess_PTT."Last Item No. Scanned",
                                                                                        MDEProcess_PTT."Last Item Variant Scanned",
                                                                                        Location_LT.Code,
                                                                                        MDEProcess_PTT."Last Bin Scanned");
                end;
        end;
    end;

    #endregion Fill

    #region Helper

    local procedure GetInitQuantity(): Decimal
    begin
        exit(1);
        //Durch Einrichtung Steuerbar?
        /*
        if not KeyDataMgtDS_LC.IsBeternaUser then begin
          Exit(0);
        end else begin
          Exit(1);
        end;
        */

    end;

    local procedure SetFirstCurrentBin(var MDEProcess_PTT: Record "BET FN MDE Process")
    var
        BinContent_LT: Record "Bin Content";
        Location_LT: Record Location;
        ZoneGroup_LT: Record "BET FN Zone Group";
        MoreBinsTxt: Label ' (%1 more bins)', Comment = '%1';
        QtyOnBinTxt: Label 'lies %1 times on %2', Comment = '%1 %2';
        ZoneFilter_L: Text;
    begin
        if (MDEProcess_PTT."Item No." = '') or (MDEProcess_PTT."Variant Code" = '') then
            exit;
        if not Location_LT.Get(MDEProcess_PTT."Location Code") then
            exit;

        if Location_LT."BET FN Allocation Zone Group" = '' then
            exit;
        ZoneFilter_L := ZoneGroup_LT.GetZoneFilter(Location_LT."BET FN Allocation Zone Group", '');

        BinContent_LT.Reset();
        BinContent_LT.SetCurrentKey("Location Code", "Item No.", "Variant Code", "Warehouse Class Code", Fixed, "Bin Ranking");
        BinContent_LT.SetRange("Location Code", Location_LT.Code);
        BinContent_LT.SetFilter("Zone Code", ZoneFilter_L);
        BinContent_LT.SetRange("Item No.", MDEProcess_PTT."Item No.");
        BinContent_LT.SetRange("Variant Code", MDEProcess_PTT."Variant Code");
        BinContent_LT.SetFilter("Block Movement", '<>%1&<>%2', BinContent_LT."Block Movement"::All, BinContent_LT."Block Movement"::Outbound);
        BinContent_LT.SetFilter("Bin Code", '<>%1', Location_LT."Shipment Bin Code");//beterna SFI 22.06.20 nicht WA Lagerplatz anzeigen
        if BinContent_LT.FindSet() then begin
            MDEProcess_PTT."First Bin allready ass." := BinContent_LT."Bin Code";
            BinContent_LT.CalcFields("BET FN Bin Description");
            MDEProcess_PTT."First Bin allready ass. Desc." := BinContent_LT."BET FN Bin Description";
            BinContent_LT.CalcFields(Quantity);
            MDEProcess_PTT."First Bin allready ass. Qty" := BinContent_LT.Quantity;
            MDEProcess_PTT."First Bin Text" := StrSubstNo(QtyOnBinTxt, Format(BinContent_LT.Quantity), BinContent_LT."BET FN Bin Description");

            if BinContent_LT.Count > 1 then
                MDEProcess_PTT."First Bin Text" := MDEProcess_PTT."First Bin Text" + StrSubstNo(MoreBinsTxt, Format(BinContent_LT.Count - 1));

        end else begin
            MDEProcess_PTT."First Bin allready ass." := '';
            MDEProcess_PTT."First Bin allready ass. Desc." := '';
            MDEProcess_PTT."First Bin allready ass. Qty" := 0;
            MDEProcess_PTT."First Bin Text" := '';
        end;
    end;

    local procedure ClearItemFields(var MDEProcess_PTT: Record "BET FN MDE Process")
    begin
        MDEProcess_PTT."Item No." := '';
        MDEProcess_PTT."Variant Code" := '';
        MDEProcess_PTT."Item Description" := '';
        MDEProcess_PTT.Colour := '';
        MDEProcess_PTT."Colour Description" := '';
        MDEProcess_PTT."Size Run" := '';
        MDEProcess_PTT.Size := '';
        MDEProcess_PTT."First Bin Text" := '';
        MDEProcess_PTT."Item No. 2" := '';
    end;

    local procedure CheckBlockValues(MDEProcess_PT: Record "BET FN MDE Process"; Bin_PT: Record Bin)
    var
        BinBlockedTakingErr: Label 'Bin %1 blocked for taking', Comment = '%1';
        BinBlockedTransferErr: Label 'Bin %1 blocked for to-bin transfer', Comment = '%1';
        BinBlockedPickingErr: Label 'Bin %1 is block for picking.', Comment = '%1';
    begin
        //Sperrkennzeichen prüfen
        case MDEProcess_PT.Type of
            //Einlagerung
            MDEProcess_PT.Type::"Free Put-away", MDEProcess_PT.Type::"Put-away from Receipt":
                begin
                    if (Bin_PT."Block Movement" in [Bin_PT."Block Movement"::All, Bin_PT."Block Movement"::Inbound]) then
                        Error(BinBlockedTransferErr, Bin_PT.Code);

                end;
            //Entnahme
            MDEProcess_PT.Type::"Free Take", MDEProcess_PT.Type::Removal:
                begin
                    if (Bin_PT."Block Movement" in [Bin_PT."Block Movement"::All, Bin_PT."Block Movement"::Outbound]) then
                        Error(BinBlockedTakingErr, Bin_PT.Code);
                end;

            //Kommissionieren
            MDEProcess_PT.Type::Picking, MDEProcess_PT.Type::"Multi Picking":
                begin
                    if (Bin_PT."Block Movement" in [Bin_PT."Block Movement"::All, Bin_PT."Block Movement"::Outbound]) then
                        Error(BinBlockedPickingErr, Bin_PT.Code);
                end;
        end;
    end;

    #endregion Helper
}

