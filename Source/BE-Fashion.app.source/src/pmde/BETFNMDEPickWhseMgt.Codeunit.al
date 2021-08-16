/// <summary>
/// [pmde]
/// Modules:
/// </summary>
codeunit 5407670 "BET FN MDE Pick Whse Mgt"
{
    // TODO


    trigger OnRun()
    var
        Location_LT: Record Location;
    begin
        Location_LT.Get('03');
        Location_LT."Require Pick" := true;
        Location_LT."Require Put-away" := true;
        Location_LT."Use Put-away Worksheet" := true;
        Location_LT.Modify();
    end;

    #region Init

    procedure InitMDEProcessFromPick(var MDEProcess_PT: Record "BET FN MDE Process"; WarehouseActivityHeader_PT: Record "Warehouse Activity Header"; WarehouseDocumentNo_P: Code[20])
    var
        PackageHeader_LT: Record "BET FN Package Header";
    begin
        //Steuerung TEMP extern
        MDEProcess_PT."Source Table" := Database::"Warehouse Activity Header";
        MDEProcess_PT."Source Document Type" := WarehouseActivityHeader_PT.Type;
        MDEProcess_PT."Source Document No." := WarehouseActivityHeader_PT."No.";
        MDEProcess_PT."Location Code" := WarehouseActivityHeader_PT."Location Code";
        MDEProcess_PT.Type := MDEProcess_PT.Type::Picking;
        MDEProcess_PT."Whse. Shipment No." := WarehouseActivityHeader_PT."BET FN Whse Document No";
        FindOpenPackageForWhseShipment(WarehouseDocumentNo_P, PackageHeader_LT);
        MDEProcess_PT."Curr. Package to Pick in" := PackageHeader_LT."No.";
        WriteNextItemToPickOnMDEProcessContainer(MDEProcess_PT);
    end;


    procedure GetWhseActPickCaption(): Text
    var
        PickingTxt: Label 'Picking';
    begin
        exit(PickingTxt);
    end;

    #endregion Init

    #region Scan

    procedure WriteNextItemToPickOnMDEProcessContainer(var MDEProcess_PTT: Record "BET FN MDE Process" temporary)
    var
        WarehouseActivityHeader_LT: Record "Warehouse Activity Header";
        TempWarehouseActivityLine_LTT: Record "Warehouse Activity Line" temporary;
    begin
        //Artikel/Stellplatzinformation der aktuellen Lageraktivitätszeile auf MDE Container
        if MDEProcess_PTT."Source Table" <> Database::"Warehouse Activity Header" then
            exit;

        ClearNextForPickFieldsOnMDEProcessContainer(MDEProcess_PTT);

        if WarehouseActivityHeader_LT.Get(MDEProcess_PTT."Source Document Type", MDEProcess_PTT."Source Document No.") then begin

            if WarehouseActivityHeader_LT.Type <> WarehouseActivityHeader_LT.Type::Pick then
                exit;

            if GetNextWhseActivityLineForPicking(MDEProcess_PTT, TempWarehouseActivityLine_LTT) then
                FillNextForPickFieldsMDEProcessFromWhseActivityLine(MDEProcess_PTT, TempWarehouseActivityLine_LTT);

        end;
    end;

    local procedure WriteBinProposalToWarehouseActivityLine(var MDEProcess_PTT: Record "BET FN MDE Process" temporary; var WarehouseActivityLine_PTT: Record "Warehouse Activity Line" temporary; Location_PT: Record Location)
    var
        ItemVariant_LT: Record "Item Variant";
        TempSplitWarehouseActivityLine_LTT: Record "Warehouse Activity Line" temporary;
        WhseActivityLineToModify_LT: Record "Warehouse Activity Line";
        TempProcessedWhseActivityLine_LTT: Record "Warehouse Activity Line" temporary;
        WarehouseActivityLine_LT: Record "Warehouse Activity Line";
        TempBinContent_LTT: Record "Bin Content" temporary;
        MDEGeneralMgt_LC: Codeunit "BET FN MDE General Mgt";
        AvailQtyBin_L: Decimal;
        OutstandingQty_L: Decimal;
        QtyToPick_L: Decimal;
        NextLineNo_L: Integer;
        BinToPickBuffer_L: Code[20];
        InventoryNotZero_L: Boolean;
        SkipLoop_L: Boolean;
    begin
        ItemVariant_LT.Get(WarehouseActivityLine_PTT."Item No.", WarehouseActivityLine_PTT."Variant Code");

        MDEGeneralMgt_LC.GetBinsWithAvailForVariant(ItemVariant_LT."Item No.", ItemVariant_LT.Code, Location_PT.Code, TempBinContent_LTT);  //Stellplätze mit (verfügbaren?) Bestand Variante holen

        //tmp Tabelle kommt rein, je SKU wird zusammengefasst
        //1 Einzelauftrag N KOmZeilen = eine Komzeile (Da SKU Zusammengefasst wird)
        //2 Multi Order eine KOmZeile = eine Komzeile
        //3 Ein Artikel Aufträge N KommZeilen = eine KomZeile (Da SKU Zusammengefasst wird)

        SetWarehouseActitvityLineFilter(MDEProcess_PTT, WarehouseActivityLine_PTT, WarehouseActivityLine_LT);

        WarehouseActivityLine_LT.ModifyAll("Zone Code", '');
        WarehouseActivityLine_LT.ModifyAll("Bin Code", '');
        WarehouseActivityLine_LT.SetRange("Bin Code", '');

        TempBinContent_LTT.Reset();
        TempBinContent_LTT.SetCurrentKey("Location Code", "Item No.", "Variant Code", "Warehouse Class Code", Fixed, "Bin Ranking");
        TempBinContent_LTT.SetRange("Item No.", WarehouseActivityLine_PTT."Item No.");
        TempBinContent_LTT.SetRange("Variant Code", WarehouseActivityLine_PTT."Variant Code");
        TempBinContent_LTT.SetRange("Location Code", WarehouseActivityLine_PTT."Location Code");
        TempBinContent_LTT.SetAscending("Bin Ranking", false);//Laut Definition am Lagerplatz muss die mit der höchsten Prio angezeigt werden
        if TempBinContent_LTT.Find('-') then begin
            if TempBinContent_LTT."Min. Qty." > 0 then begin
                WarehouseActivityLine_LT.FindSet();
                repeat
                    WhseActivityLineToModify_LT.Get(WarehouseActivityLine_LT."Activity Type", WarehouseActivityLine_LT."No.",
                                                    WarehouseActivityLine_LT."Line No.");

                    WhseActivityLineToModify_LT.Validate("Zone Code", TempBinContent_LTT."Zone Code");
                    WhseActivityLineToModify_LT.Validate("Bin Code", TempBinContent_LTT."Bin Code");

                    //Menge auf Stellplatz reicht aus:
                    if TempBinContent_LTT."Min. Qty." >= WarehouseActivityLine_LT."Qty. Outstanding" then begin

                        TempBinContent_LTT."Min. Qty." := TempBinContent_LTT."Min. Qty." -
                                                           WarehouseActivityLine_LT."Qty. Outstanding"; //Inventory ist hier
                                                                                                        //Verfügbarkeit
                        TempBinContent_LTT.Modify();

                        WhseActivityLineToModify_LT.Modify();
                    end else begin
                        //Menge auf Stellplatz reicht nicht aus
                        OutstandingQty_L := WarehouseActivityLine_LT."Qty. Outstanding" - TempBinContent_LTT."Min. Qty.";

                        WhseActivityLineToModify_LT.Validate(Quantity, TempBinContent_LTT."Min. Qty.");
                        WhseActivityLineToModify_LT.Modify();

                        NextLineNo_L := WarehouseActivityLine_LT."Line No." + 1;

                        TempBinContent_LTT."Min. Qty." := 0;
                        TempBinContent_LTT.Modify();
                        //Neue Zeile erstellen, wird dann im nächsten Schleifendurchlauf bearbeitet
                        WriteSplitPickingLine(WarehouseActivityLine_LT, OutstandingQty_L, NextLineNo_L);
                    end;
                until WarehouseActivityLine_LT.Next() = 0;
            end;
        end;
    end;


    procedure WriteSplitPickingLine(SourceWarehouseActivityLine_PT: Record "Warehouse Activity Line"; QuantityToPick_P: Decimal; NextLineNo_P: Integer)
    var
        NewWarehouseActivityLine_LT: Record "Warehouse Activity Line";
    begin
        //bei Leermeldung
        //Reicht der Bestand eines einzelnen Stellplatzes nicht aus muss die Kommissionierzeile gesplittet werden, damit die Variante aus
        //mehreren Stellplätzen gepickt werden kann
        //Aufruf in Fkt. WriteBinProposalToPickingDoc

        NewWarehouseActivityLine_LT.Init();
        NewWarehouseActivityLine_LT.TransferFields(SourceWarehouseActivityLine_PT);

        NewWarehouseActivityLine_LT."Zone Code" := '';
        NewWarehouseActivityLine_LT."Bin Code" := '';

        NewWarehouseActivityLine_LT."Line No." := NextLineNo_P;
        NewWarehouseActivityLine_LT.Insert(true);

        NewWarehouseActivityLine_LT.Validate(Quantity, QuantityToPick_P);
        NewWarehouseActivityLine_LT.Modify();
    end;

    #endregion Scan

    #region Package

    procedure FindOpenPackageForWhseShipment(WarehouseShipmentNo_P: Code[20]; var PackageHeader_PT: Record "BET FN Package Header"): Boolean
    begin
        Clear(PackageHeader_PT);
        if WarehouseShipmentNo_P = '' then
            exit(false);
        PackageHeader_PT.Reset();
        PackageHeader_PT.SetCurrentKey("Shipment No.");
        PackageHeader_PT.SetRange("Shipment No.", WarehouseShipmentNo_P);
        PackageHeader_PT.SetRange(Status, PackageHeader_PT.Status::Open);
        if PackageHeader_PT.FindFirst() then
            exit(true);

        exit(false);
    end;


    procedure CreatePackageForWhseShipment(WarehouseShipmentNo_P: Code[20]; WarehouseActivityNo_P: Code[20]; PackageNo_P: Code[20]; ShippingUnit_P: Code[10]): Code[20]
    var
        ScanMgt_LC: Codeunit "BET FN General Scan Mgt";
        WarehouseShipmentHeader_LT: Record "Warehouse Shipment Header";
        BEWarehouseSetup_LT: Record "BET FN BE Warehouse Setup";
    begin
        //Aktuell ist ShippingUnit_P am MDE nicht gefüllt, da nicht klar ist, wie es passieren kann (bzw. viele Wege dort hin führen können)
        WarehouseShipmentHeader_LT.Get(WarehouseShipmentNo_P);
        if ShippingUnit_P = '' then begin
            BEWarehouseSetup_LT.Get();
            BEWarehouseSetup_LT.TestField("MDE Default Shipping Unit");//Im Versand kann diese geändert werden, oder es kommt beim Start der Kommissionierung eine Versandart mit
            ShippingUnit_P := BEWarehouseSetup_LT."MDE Default Shipping Unit";
        end;
        ScanMgt_LC.SetShippingUnit(ShippingUnit_P);//Einrichtung und später umpacken, beim Umpacken kann es nochmal geändert werden
        ScanMgt_LC.SetPickingDocument(WarehouseActivityNo_P);
        exit(ScanMgt_LC.CreatePackageHeader(WarehouseShipmentHeader_LT, PackageNo_P));
    end;


    procedure ClosePackage(var MDEProcess_PTT: Record "BET FN MDE Process" temporary)
    var
        PackageHeader_LT: Record "BET FN Package Header";
        GeneralScanMgt_LC: Codeunit "BET FN General Scan Mgt";
    begin
        if MDEProcess_PTT."Curr. Package to Pick in" = '' then
            exit;
        PackageHeader_LT.Get(MDEProcess_PTT."Curr. Package to Pick in");
        PackageHeader_LT.Status := PackageHeader_LT.Status::Released;
        PackageHeader_LT.Modify();
        MDEProcess_PTT."Curr. Package to Pick in" := '';
    end;

    #endregion Package

    #region Fehlmengenbehandlung

    procedure HandleStockOut(var MDEProcess_PTT: Record "BET FN MDE Process" temporary)
    var
        BinContent_LT: Record "Bin Content";
        Location_LT: Record Location;
        WarehouseActivityHeader_LT: Record "Warehouse Activity Header";
        TempWarehouseActivityLine_LTT: Record "Warehouse Activity Line" temporary;
        NextBinNotScannedErr: Label 'Scan Bin for "Stock-Out" process';
        TypeNotValidErr: Label 'Stock-out handling is only allowed in picking process.';
    begin
        if not (MDEProcess_PTT.Type in [MDEProcess_PTT.Type::Picking, MDEProcess_PTT.Type::"One Item Picking", MDEProcess_PTT.Type::"Multi Picking"]) then
            Error(TypeNotValidErr);

        WarehouseActivityHeader_LT.Get(MDEProcess_PTT."Source Document Type", MDEProcess_PTT."Source Document No.");
        if WarehouseActivityHeader_LT.Type <> WarehouseActivityHeader_LT.Type::Pick then
            Error(TypeNotValidErr);

        Location_LT.Get(MDEProcess_PTT."Location Code");

        if MDEProcess_PTT."Next Bin Code For Pick" <> MDEProcess_PTT."Bin Code" then
            Error(NextBinNotScannedErr);
        //Bestand der Artikelvariante auf dem Stellplatz ausbuchen
        BinContent_LT.Reset();
        BinContent_LT.SetRange("Location Code", MDEProcess_PTT."Location Code");
        BinContent_LT.SetRange("Item No.", MDEProcess_PTT."Next Item No For Pick");
        BinContent_LT.SetRange("Variant Code", MDEProcess_PTT."Next Variant For Pick");
        BinContent_LT.SetRange("Bin Code", MDEProcess_PTT."Next Bin Code For Pick");
        if BinContent_LT.FindSet then
            //Buchen
            MoveBinContentToAdjustmentBin(BinContent_LT);

        //Aktuelle Kommi. Zeile holen
        GetNextWhseActivityLineForPicking(MDEProcess_PTT, TempWarehouseActivityLine_LTT);

        //neuen Stellplatz mit Bestand zuweisen / ermitteln
        WriteBinProposalToWarehouseActivityLine(MDEProcess_PTT, TempWarehouseActivityLine_LTT, Location_LT);

        //MDE Prozess Container mit dem nächsten zu scannenden Artikel/Stellplatz f. Anzeige MDE füllen
        WriteNextItemToPickOnMDEProcessContainer(MDEProcess_PTT);
        MDEProcess_PTT."Is Stock Out" := false;
        //nach EAN Scan soll gescanner Stellplatz stehen bleiben, wenn der NEXT aber neu ist, muss der Lagerplatz auch raus
        if (MDEProcess_PTT."Bin Code" <> '') and (MDEProcess_PTT."Bin Code" <> MDEProcess_PTT."Next Bin Code For Pick") then begin
            MDEProcess_PTT."Bin Code" := '';
            MDEProcess_PTT."Bin Scanned Descr." := '';
            MDEProcess_PTT.Barcode := '';
        end;
    end;


    procedure MoveBinContentToAdjustmentBin(var BinContent_PT: Record "Bin Content")
    var
        Location_LT: Record Location;
        WarehouseJournalLine_LT: Record "Warehouse Journal Line";
        MDEPostDocuments_LC: Codeunit "BET FN MDE Post Documents";
        WhseJnlRegisterLine_LC: Codeunit "Whse. Jnl.-Register Line";
    begin
        //Artikelvariante von Stellplatz auf Ausgleich Stellplatz buchen
        Clear(WarehouseJournalLine_LT);

        Location_LT.Get(BinContent_PT."Location Code");
        Location_LT.TestField("Adjustment Bin Code");

        MDEPostDocuments_LC.FillWarehouseJournalLineFromBinContent(BinContent_PT, WarehouseJournalLine_LT, BinContent_PT."Bin Code", Location_LT."Adjustment Bin Code");
        WarehouseJournalLine_LT.Validate("Entry Type", WarehouseJournalLine_LT."Entry Type"::Movement);
        WarehouseJournalLine_LT."Whse. Document No." := 'Stock-Out';
        WarehouseJournalLine_LT."User ID" := UserId;
        WhseJnlRegisterLine_LC.Run(WarehouseJournalLine_LT);
    end;

    #endregion Fehlmengenbehandlung

    #region Fill MDE

    local procedure ResetQuantityToHandleInPickingDocument(WarehouseActivityHeader_PT: Record "Warehouse Activity Header"; MDEProcess_PTT: Record "BET FN MDE Process" temporary)
    var
        WarehouseActivityLine_LT: Record "Warehouse Activity Line";
    begin
        WarehouseActivityLine_LT.Reset();
        WarehouseActivityLine_LT.SetCurrentKey("Item No.", "Bin Code", "Location Code", "Action Type", "Variant Code", "Unit of Measure Code", "Breakbulk No.", "Activity Type", "Lot No.", "Serial No.", "Original Breakbulk", "Assemble to Order", "ATO Component");
        WarehouseActivityLine_LT.SetRange("Activity Type", WarehouseActivityHeader_PT.Type);
        WarehouseActivityLine_LT.SetRange("No.", WarehouseActivityHeader_PT."No.");
        //komplett vorm buchen auf 0 setzen
        //WarehouseActivityLine_LT.SetRange("Item No.",MDEProcess_PTT."Item No.");
        //WarehouseActivityLine_LT.SetRange("Variant Code",MDEProcess_PTT."Variant Code");
        if WarehouseActivityLine_LT.FindSet(true, false) then begin
            repeat
                if WarehouseActivityLine_LT."Qty. to Handle" <> 0 then begin
                    WarehouseActivityLine_LT.Validate("Qty. to Handle", 0);
                    WarehouseActivityLine_LT.Modify(true);
                end;
            until WarehouseActivityLine_LT.Next() = 0;
        end;
    end;


    procedure FillQuantityToHandleOnWhseActivityDoc(WarehouseActivityHeader_PT: Record "Warehouse Activity Header"; var MDEProcess_PTT: Record "BET FN MDE Process" temporary; CheckMDEProcess_P: Boolean)
    var
        ItemVariant_LT: Record "Item Variant";
        WarehouseActivityLine_LT: Record "Warehouse Activity Line";
        MDEGeneralMgt_LC: Codeunit "BET FN MDE General Mgt";
    begin
        if CheckMDEProcess_P then
            MDEGeneralMgt_LC.CheckMDEProcessContainer(MDEProcess_PTT);

        ResetQuantityToHandleInPickingDocument(WarehouseActivityHeader_PT, MDEProcess_PTT);

        //Menge zu verarbeiten f. Entnahme setzen
        SetQuantityToHandle(WarehouseActivityHeader_PT, MDEProcess_PTT, 1);

        //Menge zu verarbeiten für zugang setzen
        SetQuantityToHandle(WarehouseActivityHeader_PT, MDEProcess_PTT, 2);
    end;

    local procedure SetQuantityToHandle(WarehouseActivityHeader_PT: Record "Warehouse Activity Header"; MDEProcess_PTT: Record "BET FN MDE Process" temporary; Type_P: Option " ",Take,Place)
    var
        WarehouseActivityLine_LT: Record "Warehouse Activity Line";
        TakeWarehouseActivityLine_LT: Record "Warehouse Activity Line";
        PackageHeader_LT: Record "BET FN Package Header";
        GeneralScanMgt_LC: Codeunit "BET FN General Scan Mgt";
        OpenQtyToHandle_L: Decimal;
        MissingQtyOutstandingErr: Label 'Insuffient Oustanding Qty. in Warehouse Activity Document"%1" for Item No. "%2", Variantcode "%3"', Comment = '%1 %2 %3';
    begin
        OpenQtyToHandle_L := MDEProcess_PTT.Quantity;

        WarehouseActivityLine_LT.Reset();
        WarehouseActivityLine_LT.SetCurrentKey("Item No.", "Bin Code", "Location Code", "Action Type", "Variant Code", "Unit of Measure Code", "Breakbulk No.", "Activity Type", "Lot No.", "Serial No.", "Original Breakbulk", "Assemble to Order", "ATO Component");
        WarehouseActivityLine_LT.SetRange("Activity Type", WarehouseActivityHeader_PT.Type);
        WarehouseActivityLine_LT.SetRange("No.", WarehouseActivityHeader_PT."No.");

        case Type_P of
            Type_P::" ":
                Error('Falscher Aufruf');
            Type_P::Take:
                begin
                    if MDEProcess_PTT."Next Source Document Line No." <> 0 then begin
                        MDEProcess_PTT.TestField(Type, MDEProcess_PTT.Type::"Multi Picking"); //im Multi Bereich muss je Zeile unterschiede werden
                        WarehouseActivityLine_LT.SetRange("Line No.", MDEProcess_PTT."Next Source Document Line No.");
                    end;
                    WarehouseActivityLine_LT.SetRange("Bin Code", MDEProcess_PTT."Bin Code");
                    WarehouseActivityLine_LT.SetRange("Action Type", WarehouseActivityLine_LT."Action Type"::Take);
                end;
            Type_P::Place:
                begin
                    if MDEProcess_PTT."Next Source Document Line No." <> 0 then begin
                        MDEProcess_PTT.TestField(Type, MDEProcess_PTT.Type::"Multi Picking"); //im Multi Bereich muss je Zeile unterschiede werden
                        TakeWarehouseActivityLine_LT.Get(MDEProcess_PTT."Source Document Type", MDEProcess_PTT."Source Document No.", MDEProcess_PTT."Next Source Document Line No.");
                        //die richtige Place Zeile zum richtigen Beleg holen (Bei Multi wichtig)
                        WarehouseActivityLine_LT.SetRange("Whse. Document Type", TakeWarehouseActivityLine_LT."Whse. Document Type");
                        WarehouseActivityLine_LT.SetRange("Whse. Document No.", TakeWarehouseActivityLine_LT."Whse. Document No.");
                        WarehouseActivityLine_LT.SetRange("Whse. Document Line No.", TakeWarehouseActivityLine_LT."Whse. Document Line No.");
                    end;
                    WarehouseActivityLine_LT.SetRange("Action Type", WarehouseActivityLine_LT."Action Type"::Place);
                end;
        end;

        WarehouseActivityLine_LT.SetRange("Item No.", MDEProcess_PTT."Item No.");
        WarehouseActivityLine_LT.SetRange("Variant Code", MDEProcess_PTT."Variant Code");

        WarehouseActivityLine_LT.FindSet(true, false);//!!muss
        repeat
            if WarehouseActivityLine_LT."Qty. Outstanding" >= OpenQtyToHandle_L then begin
                WarehouseActivityLine_LT.Validate("Qty. to Handle", OpenQtyToHandle_L);
                OpenQtyToHandle_L := 0;

            end else begin
                WarehouseActivityLine_LT.Validate("Qty. to Handle", WarehouseActivityLine_LT."Qty. Outstanding");
                OpenQtyToHandle_L := OpenQtyToHandle_L - WarehouseActivityLine_LT."Qty. Outstanding";
            end;
            case WarehouseActivityLine_LT."Action Type" of
                WarehouseActivityLine_LT."Action Type"::Take:
                    begin
                        // Paketzeile erstellen (genauer!!)...
                        PackageHeader_LT.Get(MDEProcess_PTT."Curr. Package to Pick in");
                        PackageHeader_LT.TestField("Warehouse Activity No.", WarehouseActivityHeader_PT."No.");
                        case WarehouseActivityHeader_PT."BET FN Picking Type" of
                            WarehouseActivityHeader_PT."BET FN Picking Type"::"One Item Order":
                                begin
                                    //Da in ein Container (=Paket) gescannt wird, muss der Wechsel stattfinden
                                    if PackageHeader_LT."Shipment No." <> WarehouseActivityLine_LT."Whse. Document No." then begin
                                        PackageHeader_LT."Shipment No." := WarehouseActivityLine_LT."Whse. Document No.";
                                        PackageHeader_LT.Modify();
                                    end;
                                end;
                            else
                                PackageHeader_LT.TestField("Shipment No.", WarehouseActivityLine_LT."Whse. Document No.");
                        end;

                        //Paket erstellen
                        GeneralScanMgt_LC.ScannEANToPackage(PackageHeader_LT, MDEProcess_PTT.Barcode, WarehouseActivityLine_LT."Qty. to Handle");
                        //...
                    end;
            end;
            WarehouseActivityLine_LT.Modify();
        until (WarehouseActivityLine_LT.Next = 0) or (OpenQtyToHandle_L = 0);

        if OpenQtyToHandle_L <> 0 then
            Error(MissingQtyOutstandingErr, WarehouseActivityHeader_PT."No.", MDEProcess_PTT."Item No.", MDEProcess_PTT."Variant Code");
    end;


    procedure ClearNextForPickFieldsOnMDEProcessContainer(var MDEProcess_PTT: Record "BET FN MDE Process" temporary)
    begin
        MDEProcess_PTT."Next Item No For Pick" := '';
        MDEProcess_PTT."Next Variant For Pick" := '';
        MDEProcess_PTT."Next EAN For Pick" := '';
        MDEProcess_PTT."Next Item Descr. For Pick" := '';
        MDEProcess_PTT."Next Bin Code For Pick" := '';
        MDEProcess_PTT."Next Quantity For Pick" := 0;

        MDEProcess_PTT."Next Scan Information 1" := '';
        MDEProcess_PTT."Next Scan Information 2" := '';
        MDEProcess_PTT."Next Scan Information 3" := '';
        MDEProcess_PTT."Next Scan Information 4" := '';
        MDEProcess_PTT."Next Scan Information 5" := '';
    end;


    procedure FillNextForPickFieldsMDEProcessFromWhseActivityLine(var MDEProcess_PTT: Record "BET FN MDE Process" temporary; WarehouseActivityLine_PTT: Record "Warehouse Activity Line" temporary)
    var
        Bin_LT: Record Bin;
        MLTOnBin_LT: Record Bin;
        ColoursAssigned_LT: Record "BET FN Colours Assigned";
        EAN_LT: Record "BET FN EAN";
        Item_LT: Record Item;
        ItemVariant_LT: Record "Item Variant";
        ServiceItemVariant_LT: Record "Item Variant";
        MDEGeneralMgt_LC: Codeunit "BET FN MDE General Mgt";
        Barcode_L: Code[20];
        OnePlaceHolderTextLbl: Label '%1', Comment = '%1';
        TwoPlaceHolderTextLbl: Label '%1 | %2', Comment = '%1 %2';
        FourPlaceHolderTextLbl: Label '%1 | %2 | %3 | %4', Comment = '%1 %2 %3 %4';
        BarcodeType_L: Option " ",EAN,"Barcode Cross Reference";
        FillNextTextArray1_L: array[5] of Text;
        FillNextTextArray2_L: array[5] of Text;
        FillNextTextArray3_L: array[5] of Text;
        NextText1_L: Text;
        NextText2_L: Text;
        NextText3_L: Text;
    begin
        MDEProcess_PTT."Location Code" := WarehouseActivityLine_PTT."Location Code";
        MDEProcess_PTT."Next Item No For Pick" := WarehouseActivityLine_PTT."Item No.";
        MDEProcess_PTT."Next Variant For Pick" := WarehouseActivityLine_PTT."Variant Code";
        ItemVariant_LT.Get(MDEProcess_PTT."Next Item No For Pick", MDEProcess_PTT."Next Variant For Pick");

        ItemVariant_LT.CalcFields("BET FN Colour Description");
        Item_LT.Get(ItemVariant_LT."Item No.");
        MDEGeneralMgt_LC.GetBarcodeFromItemVariant(ItemVariant_LT, Barcode_L, BarcodeType_L);
        MDEProcess_PTT."Next EAN For Pick" := Barcode_L;
        MDEProcess_PTT."Next Item Descr. For Pick" := CopyStr(Item_LT.Description
                                                    + ' ' + ItemVariant_LT."BET FN Colour"
                                                    + ' ' + ItemVariant_LT."BET FN Colour Description"
                                                    + ' ' + ItemVariant_LT."BET FN Size Run"
                                                    + ' ' + ItemVariant_LT."BET FN Size", 1, MaxStrLen(MDEProcess_PTT."Next Item Descr. For Pick"));
        MDEProcess_PTT."Next Bin Code For Pick" := WarehouseActivityLine_PTT."Bin Code";
        if Bin_LT.Get(MDEProcess_PTT."Location Code", MDEProcess_PTT."Next Bin Code For Pick") then;
        if Bin_LT.Description <> '' then
            MDEProcess_PTT."Next Bin Description For Pick" := Bin_LT.Description
        else
            MDEProcess_PTT."Next Bin Description For Pick" := MDEProcess_PTT."Next Bin Code For Pick";
        MDEProcess_PTT."Next Quantity For Pick" := WarehouseActivityLine_PTT."Qty. Outstanding";

        //für Multi etwas anders darstellen
        if WarehouseActivityLine_PTT."BET FN Colour Description" = '' then begin
            ColoursAssigned_LT.Get(WarehouseActivityLine_PTT."Item No.", WarehouseActivityLine_PTT."BET FN Colour");
            WarehouseActivityLine_PTT."BET FN Colour Description" := ColoursAssigned_LT."Colour Description";
        end;

        Clear(NextText1_L);
        Clear(NextText2_L);
        Clear(NextText3_L);

        Clear(FillNextTextArray1_L);
        Clear(FillNextTextArray2_L);
        Clear(FillNextTextArray2_L);

        //next Scan Info 1
        //Standard, Abweichungen können je Prozess definiert werden
        //Konstanten %1, %2, %3, %4 mit Werten befüllen
        NextText1_L := FourPlaceHolderTextLbl;
        FillNextTextArray1_L[1] := WarehouseActivityLine_PTT."Bin Code";
        FillNextTextArray1_L[2] := WarehouseActivityLine_PTT."BET FN EAN Code";
        FillNextTextArray1_L[3] := WarehouseActivityLine_PTT."BET FN Picking Container No";
        FillNextTextArray1_L[4] := Format(WarehouseActivityLine_PTT."Qty. Outstanding") + 'x';
        FillNextTextArray1_L[5] := '';


        //Next Scan Info 2
        //Standard, Abweichungen können je Prozess definiert werden
        //Konstanten %1, %2, %3, %4 mit Werten befüllen
        NextText2_L := FourPlaceHolderTextLbl;
        FillNextTextArray2_L[1] := WarehouseActivityLine_PTT."Item No.";
        FillNextTextArray2_L[2] := WarehouseActivityLine_PTT."BET FN Colour" + '(' + WarehouseActivityLine_PTT."BET FN Colour Description" + ')';
        FillNextTextArray2_L[3] := WarehouseActivityLine_PTT."BET FN Size Run";
        FillNextTextArray2_L[4] := WarehouseActivityLine_PTT."BET FN Size";
        FillNextTextArray2_L[5] := '';

        //Abweichgungen im Prozess...
        case MDEProcess_PTT.Type of
            MDEProcess_PTT.Type::"One Item Picking":
                begin
                    NextText1_L := FourPlaceHolderTextLbl;
                    FillNextTextArray1_L[1] := WarehouseActivityLine_PTT."BET FN Picking Container No";
                    FillNextTextArray1_L[2] := WarehouseActivityLine_PTT."Bin Code";
                    FillNextTextArray1_L[3] := WarehouseActivityLine_PTT."BET FN EAN Code";
                    FillNextTextArray1_L[4] := Format(WarehouseActivityLine_PTT."Qty. Outstanding") + 'x';
                    FillNextTextArray1_L[5] := '';
                end;

        end;
        //...Abweichgungen im Prozess

        MDEProcess_PTT."Next Scan Information 1" := StrSubstNo(NextText1_L,
                                                              FillNextTextArray1_L[1],
                                                              FillNextTextArray1_L[2],
                                                              FillNextTextArray1_L[3],
                                                              FillNextTextArray1_L[4],
                                                              FillNextTextArray1_L[5]
                                                              );

        MDEProcess_PTT."Next Scan Information 2" := StrSubstNo(NextText2_L,
                                                              FillNextTextArray2_L[1],
                                                              FillNextTextArray2_L[2],
                                                              FillNextTextArray2_L[3],
                                                              FillNextTextArray2_L[4],
                                                              FillNextTextArray2_L[5]
                                                              );


        MDEProcess_PTT."Next Scan Information 3" := StrSubstNo(OnePlaceHolderTextLbl
                                                              , WarehouseActivityLine_PTT.Description);
        MDEProcess_PTT."Next Scan Information 4" := WarehouseActivityLine_PTT."BET FN EAN Code";
        MDEProcess_PTT."Next Scan Information 5" := '';

        if MDEProcess_PTT.Type in [MDEProcess_PTT.Type::"Multi Picking"] then begin
            MDEProcess_PTT."Next Source Document Line No." := WarehouseActivityLine_PTT."Line No.";
            MDEProcess_PTT."Curr. Package to Pick in" := WarehouseActivityLine_PTT."BET FN Picking Container No"; //wird Paket erstellt, um später umpacken im Versand zu vereinfachen
            MDEProcess_PTT."Whse. Shipment No." := WarehouseActivityLine_PTT."Whse. Document No."; //für Multi wichtig
            MDEProcess_PTT."Next Container No. For Pick" := WarehouseActivityLine_PTT."BET FN Picking Container No";
            GetContainerPicture(MDEProcess_PTT);
        end;

        if MDEProcess_PTT.Type in [MDEProcess_PTT.Type::"One Item Picking"] then begin
            MDEProcess_PTT."Curr. Package to Pick in" := WarehouseActivityLine_PTT."BET FN Picking Container No"; //wird Paket erstellt, um später umpacken im Versand zu vereinfachen
            MDEProcess_PTT."Next Container No. For Pick" := WarehouseActivityLine_PTT."BET FN Picking Container No";
            GetContainerPicture(MDEProcess_PTT);
        end;
    end;


    procedure GetNextWhseActivityLineForPicking(var MDEProcess_PTT: Record "BET FN MDE Process" temporary; var WarehouseActivityLine_PTT: Record "Warehouse Activity Line" temporary): Boolean
    var
        WarehouseActivityHeader_LT: Record "Warehouse Activity Header";
        WarehouseActivityLine_LT: Record "Warehouse Activity Line";
    begin
        if not (MDEProcess_PTT.Type in [MDEProcess_PTT.Type::Picking, MDEProcess_PTT.Type::"Multi Picking", MDEProcess_PTT.Type::"One Item Picking"]) then
            exit(false);

        if MDEProcess_PTT."Source Table" <> Database::"Warehouse Activity Header" then
            exit(false);

        WarehouseActivityHeader_LT.Get(MDEProcess_PTT."Source Document Type", MDEProcess_PTT."Source Document No.");
        if WarehouseActivityHeader_LT.Type <> WarehouseActivityHeader_LT.Type::Pick then
            exit(false);

        //Bei EInzel Kommissionierung / und Ein Artikel die EANs je Stellplatz
        Clear(WarehouseActivityLine_PTT);
        WarehouseActivityLine_PTT.Reset();
        WarehouseActivityLine_PTT.DeleteAll();

        WarehouseActivityLine_LT.Reset();
        WarehouseActivityLine_LT.SetCurrentKey("Activity Type", "No.", "Sorting Sequence No.");//Wird im Kommbeleg bereits bestimtm!!
        WarehouseActivityLine_LT.SetAscending("Sorting Sequence No.", false);//Laut Definition am Lagerplatz muss die mit der höchsten Prio angezeigt werden
        WarehouseActivityLine_LT.SetRange("Activity Type", WarehouseActivityHeader_LT.Type);
        WarehouseActivityLine_LT.SetRange("No.", WarehouseActivityHeader_LT."No.");
        WarehouseActivityLine_LT.SetRange("Action Type", WarehouseActivityLine_LT."Action Type"::Take);
        WarehouseActivityLine_LT.SetFilter("Bin Code", '<>%1', '');
        if WarehouseActivityLine_LT.FindFirst() then begin
            if WarehouseActivityHeader_LT."BET FN Picking Type" = WarehouseActivityHeader_LT."BET FN Picking Type"::"Multi Order" then begin
                WarehouseActivityLine_PTT := WarehouseActivityLine_LT;
                exit(true);
            end;
            //SKU auf einem Stellplatz sammeln, damit alle Mengen angezeigt werden können!
            WarehouseActivityLine_LT.SetRange("Item No.", WarehouseActivityLine_LT."Item No.");
            WarehouseActivityLine_LT.SetRange("Variant Code", WarehouseActivityLine_LT."Variant Code");
            WarehouseActivityLine_LT.SetRange("Bin Code", WarehouseActivityLine_LT."Bin Code");
            WarehouseActivityLine_LT.CalcSums(Quantity, "Qty. Outstanding");
            WarehouseActivityLine_PTT := WarehouseActivityLine_LT;
            exit(true);
        end else
            exit(false);
    end;


    procedure CheckBarcodeInWhsActLine(MDEProcess_PTT: Record "BET FN MDE Process"; ShowError_P: Boolean; var ErrorText_P: Text): Boolean
    var
        WarehouseActivityLine_LT: Record "Warehouse Activity Line";
        BarcodeNotInStorageErr: Label 'The Barcode %1 is not in the storage bin %2.', Comment = '%1 %2';
        BarcodeNotInStorageTxt: Label 'The Barcode %1 is not in the storage bin %2.', Comment = '%1 %2';
        WrongBarcodeErr: Label 'The Barcode %1 isn''t assigned to the current Picking Document.', Comment = '%1';
        WrongBarcodeTxt: Label 'The Barcode %1 isn''t assigned to the current Picking Document.', Comment = '%1';
    begin
        //Prüfung ob gescannter Barcode in Whse. Act. Line vorhanden ist,
        //da ansonsten "eine kryptische Fehlermeldung erscheint
        WarehouseActivityLine_LT.Reset();
        WarehouseActivityLine_LT.SetCurrentKey("Activity Type", "No.", "Sorting Sequence No.");//Wird im Kommbeleg bereits bestimtm!!
        WarehouseActivityLine_LT.SetAscending("Sorting Sequence No.", false);//Laut Definition am Lagerplatz muss die mit der höchsten Prio angezeigt werden
        WarehouseActivityLine_LT.SetRange("Activity Type", MDEProcess_PTT."Source Document Type");
        WarehouseActivityLine_LT.SetRange("No.", MDEProcess_PTT."Source Document No.");
        WarehouseActivityLine_LT.SetRange("Action Type", WarehouseActivityLine_LT."Action Type"::Take);

        WarehouseActivityLine_LT.SetRange("Item No.", MDEProcess_PTT."Item No.");
        WarehouseActivityLine_LT.SetRange("Variant Code", MDEProcess_PTT."Variant Code");
        if WarehouseActivityLine_LT.IsEmpty() then begin
            if ShowError_P then
                Error(StrSubstNo(WrongBarcodeErr, MDEProcess_PTT.Barcode));
            ErrorText_P := StrSubstNo(WrongBarcodeTxt, MDEProcess_PTT.Barcode);
            exit(false);
        end;

        WarehouseActivityLine_LT.SetFilter("Bin Code", MDEProcess_PTT."Bin Code");
        if WarehouseActivityLine_LT.IsEmpty() then begin
            if ShowError_P then
                Error(StrSubstNo(BarcodeNotInStorageErr, MDEProcess_PTT.Barcode, MDEProcess_PTT."Bin Code"));
            ErrorText_P := StrSubstNo(BarcodeNotInStorageTxt, MDEProcess_PTT.Barcode, MDEProcess_PTT."Bin Code");
            exit(false);
        end;


        exit(true);
    end;


    procedure GetScanQuantitiesFromWarehouseActivity(WarehouseActivityHeader_PT: Record "Warehouse Activity Header"; var TotalQty_P: Decimal; var ScanQty_P: Decimal)
    var
        GetQtyFromRegWhseActLine_LQ: Query "BET FN GetQtyFrmRegWhseActivLn";
    begin
        if WarehouseActivityHeader_PT."No." = '' then
            exit; //MDE ruft initial mit leer auf oder wenn nix ausgewählt wurde

        WarehouseActivityHeader_PT.TestField("No.");
        WarehouseActivityHeader_PT.CalcFields("BET FN Total Qty Outstd Take");

        Clear(GetQtyFromRegWhseActLine_LQ);
        GetQtyFromRegWhseActLine_LQ.SetRange(Whse_Activity_No, WarehouseActivityHeader_PT."No.");
        GetQtyFromRegWhseActLine_LQ.SetRange(Type, WarehouseActivityHeader_PT.Type);
        if GetQtyFromRegWhseActLine_LQ.Open() then
            GetQtyFromRegWhseActLine_LQ.Read;

        TotalQty_P := WarehouseActivityHeader_PT."BET FN Total Qty Outstd Take" + GetQtyFromRegWhseActLine_LQ.Sum_Quantity;
        ScanQty_P := GetQtyFromRegWhseActLine_LQ.Sum_Quantity;
    end;


    procedure GetNextWarehouseActitvityLine(var MDEProcess_PTT: Record "BET FN MDE Process" temporary)
    var
        TempWarehouseActivityLine_LTT: Record "Warehouse Activity Line" temporary;
        WarehouseActivityLine_LT: Record "Warehouse Activity Line";
        ModifyWarehouseActivityLine_LT: Record "Warehouse Activity Line";
        NextSortNo_L: Integer;
    begin
        //aktuelle Zeile soll übersprungen werden
        //1. Schritt aktuelle Zeile holen

        //1.1 letzte Sortierung holen
        WarehouseActivityLine_LT.Reset();
        WarehouseActivityLine_LT.SetCurrentKey("Activity Type", "No.", "Sorting Sequence No.");
        WarehouseActivityLine_LT.SetRange("Activity Type", MDEProcess_PTT."Source Document Type");
        WarehouseActivityLine_LT.SetRange("No.", MDEProcess_PTT."Source Document No.");
        WarehouseActivityLine_LT.FindFirst;
        //Da die höchste Sortierung die erste Komm Zeile ist, musst die Sequence verkleinert werden
        NextSortNo_L := WarehouseActivityLine_LT."Sorting Sequence No." - 1;

        //1.2. aktuelle Zeile holen
        GetNextWhseActivityLineForPicking(MDEProcess_PTT, TempWarehouseActivityLine_LTT);
        //1.3 es könnten je nach Typ n Zeilen dahinter sein (wenn die SKUs zusammengefasst wurden)
        WarehouseActivityLine_LT.Reset();
        Clear(WarehouseActivityLine_LT);
        SetWarehouseActitvityLineFilter(MDEProcess_PTT, TempWarehouseActivityLine_LTT, WarehouseActivityLine_LT);

        //2. Schritt : Sortierung an letzte Position
        WarehouseActivityLine_LT.SetCurrentKey("Activity Type", "No.", "Line No.");
        WarehouseActivityLine_LT.FindSet();
        repeat
            ModifyWarehouseActivityLine_LT.Get(WarehouseActivityLine_LT."Activity Type", WarehouseActivityLine_LT."No.", WarehouseActivityLine_LT."Line No.");
            ModifyWarehouseActivityLine_LT.Validate("Sorting Sequence No.", NextSortNo_L);
            ModifyWarehouseActivityLine_LT.Modify();
            NextSortNo_L -= 1;
        until WarehouseActivityLine_LT.Next() = 0;

        //3. Schritt: für MDE die neue Zeile mit Standardfunktion holen
        //MDE Prozess Container mit dem nächsten zu scannenden Artikel/Stellplatz f. Anzeige MDE füllen
        WriteNextItemToPickOnMDEProcessContainer(MDEProcess_PTT);
    end;

    local procedure SetWarehouseActitvityLineFilter(MDEProcess_PTT: Record "BET FN MDE Process" temporary; var WarehouseActivityLine_PTT: Record "Warehouse Activity Line" temporary; var WarehouseActivityLine_PT: Record "Warehouse Activity Line")
    begin
        case MDEProcess_PTT.Type of
            MDEProcess_PTT.Type::Picking, MDEProcess_PTT.Type::"One Item Picking":
                begin
                    WarehouseActivityLine_PT.Reset();
                    WarehouseActivityLine_PT.SetCurrentKey("Activity Type", "No.", "Sorting Sequence No.");//Wird im Kommbeleg bereits bestimtm!!
                    WarehouseActivityLine_PT.SetAscending("Sorting Sequence No.", false);//Laut Definition am Lagerplatz muss die mit der höchsten Prio angezeigt werden
                    WarehouseActivityLine_PT.SetRange("Activity Type", WarehouseActivityLine_PTT."Activity Type");
                    WarehouseActivityLine_PT.SetRange("No.", WarehouseActivityLine_PTT."No.");
                    WarehouseActivityLine_PT.SetRange("Action Type", WarehouseActivityLine_PT."Action Type"::Take);
                    WarehouseActivityLine_PT.SetRange("Item No.", WarehouseActivityLine_PTT."Item No.");
                    WarehouseActivityLine_PT.SetRange("Variant Code", WarehouseActivityLine_PTT."Variant Code");
                    WarehouseActivityLine_PT.SetRange("Bin Code", WarehouseActivityLine_PTT."Bin Code");
                end;
            MDEProcess_PTT.Type::"Multi Picking":
                begin
                    //wird genau die Kommissionierzeile kommissioniert!!
                    WarehouseActivityLine_PT.Get(WarehouseActivityLine_PTT."Activity Type", WarehouseActivityLine_PTT."No.", WarehouseActivityLine_PTT."Line No.");
                    WarehouseActivityLine_PT.SetRecFilter;
                end;
        end;
    end;

    #endregion Fill MDE

    #region Picking Complete

    procedure CheckPickingComplete(var WarehouseActivityHeader_PT: Record "Warehouse Activity Header"): Boolean
    var
        WarehouseActivityLine_LT: Record "Warehouse Activity Line";
    begin
        if WarehouseActivityHeader_PT.Type <> WarehouseActivityHeader_PT.Type::Pick then
            exit(false);

        WarehouseActivityLine_LT.Reset();
        WarehouseActivityLine_LT.SetRange("Activity Type", WarehouseActivityHeader_PT.Type);
        WarehouseActivityLine_LT.SetRange("No.", WarehouseActivityHeader_PT."No.");
        exit(WarehouseActivityLine_LT.IsEmpty);
    end;


    procedure CompletePicking(var WarehouseActivityHeader_PT: Record "Warehouse Activity Header")
    var
        Location_LT: Record Location;
        RegisteredWhseActivityHdr_LT: Record "Registered Whse. Activity Hdr.";
        NewWarehouseActivityHeader_LT: Record "Warehouse Activity Header";
        WarehouseActivityLineToReg_LT: Record "Warehouse Activity Line";
        TempWarehouseShipmentHeader_LTT: Record "Warehouse Shipment Header" temporary;
        MDEPickWhseMgt_LC: Codeunit "BET FN MDE Pick Whse Mgt";
        WhseActivityRegister_LC: Codeunit "Whse.-Activity-Register";
        PickFinishedMsg: Label 'Picking finished';
    begin
        //Folge Prozesse Starten
        // WA Buchen?
        Message(PickFinishedMsg);
        Location_LT.Get(WarehouseActivityHeader_PT."Location Code");
        SetPickingCompletePickingCarriage(WarehouseActivityHeader_PT);
        exit;
    end;


    procedure ManuallyCompletePicking(var MDEProcess_PTT: Record "BET FN MDE Process")
    var
        OpenPosExistingQst: Label 'Open Positions exists. Really wan´t to Close Picking?';
        WarehouseActivityHeader_LT: Record "Warehouse Activity Header";
    begin
        // Wenn diese Funktion aufgerufen wird müssen noch offene Positionen existieren, sonst wäre der Abschluss automatisch geschehen.
        if not (MDEProcess_PTT.Type in [MDEProcess_PTT.Type::"Multi Picking", MDEProcess_PTT.Type::"One Item Picking"]) then
            exit;
        if not Confirm(OpenPosExistingQst) then
            exit;
        WarehouseActivityHeader_LT.Get(MDEProcess_PTT."Source Document Type", MDEProcess_PTT."Source Document No.");
        CompletePicking(WarehouseActivityHeader_LT);
    end;

    local procedure SetPickingCompletePickingCarriage(WarehouseActivityHeader_PT: Record "Warehouse Activity Header")
    var
        PickingCarriageHeader_LT: Record "BET FN Picking Carriage Header";
    begin
        if WarehouseActivityHeader_PT."BET FN Picking Carriage No" = '' then
            exit;

        PickingCarriageHeader_LT.Get(WarehouseActivityHeader_PT."BET FN Picking Carriage No");
        PickingCarriageHeader_LT.Status := PickingCarriageHeader_LT.Status::"Picking Complete";
        PickingCarriageHeader_LT.Modify();
    end;

    #endregion Picking Complete

    procedure ShowWarehousePicks(LocationCode_P: Code[10]; UserID_P: Code[50]; Assign_P: Boolean; BETFNPickingType: Enum "BET FN Picking Type")
    var
        TempWarehouseActivityHeader_LTT: Record "Warehouse Activity Header" temporary;
        MDEWarehousePicks_LP: Page "BET FN MDE Warehouse Picks";
        MDEGeneralMgt_LC: Codeunit "BET FN MDE General Mgt";
    begin
        Clear(MDEWarehousePicks_LP);
        MDEGeneralMgt_LC.DrillDownActivityHeader(BETFNPickingType, LocationCode_P, UserID_P, TempWarehouseActivityHeader_LTT);
        TempWarehouseActivityHeader_LTT.SetCurrentKey("BET FN MDE Sorting Sequence");
        MDEWarehousePicks_LP.SetParameters(Assign_P);
        MDEWarehousePicks_LP.SetRecords(TempWarehouseActivityHeader_LTT);
        //MDEWarehousePicks_LP.SetTableView(WarehouseActivityHeader_LTT);
        MDEWarehousePicks_LP.RunModal();
    end;


    procedure AssignWarehousePick(var WarehouseActivityHeader_PT: Record "Warehouse Activity Header"; UserID_P: Code[50])
    var
        WarehouseActivityHeader_LT: Record "Warehouse Activity Header";
    begin

        WarehouseActivityHeader_LT.Reset();
        WarehouseActivityHeader_LT.LockTable();
        if WarehouseActivityHeader_LT.Get(WarehouseActivityHeader_PT.Type, WarehouseActivityHeader_PT."No.") and (WarehouseActivityHeader_LT."Assigned User ID" = '') then begin
            WarehouseActivityHeader_LT.Validate("Assigned User ID", UserID_P);
            WarehouseActivityHeader_LT.Modify();
        end;
        //nach einer aktion löschen
        if WarehouseActivityHeader_PT.IsTemporary() then
            WarehouseActivityHeader_PT.Delete();
    end;


    procedure UnsignWarehousePick(var WarehouseActivityHeader_PT: Record "Warehouse Activity Header"; UserID_P: Code[50])
    var
        WarehouseActivityHeader_LT: Record "Warehouse Activity Header";
    begin
        WarehouseActivityHeader_LT.Reset();
        WarehouseActivityHeader_LT.LockTable();
        if WarehouseActivityHeader_LT.Get(WarehouseActivityHeader_PT.Type, WarehouseActivityHeader_PT."No.") and (WarehouseActivityHeader_LT."Assigned User ID" = UserID_P) then begin
            WarehouseActivityHeader_LT.Validate("Assigned User ID", '');
            WarehouseActivityHeader_LT.Modify();
        end;
        //nach einer aktion löschen
        if WarehouseActivityHeader_PT.IsTemporary() then
            WarehouseActivityHeader_PT.Delete();
    end;


    procedure OpenMDEWarehousePick(LocationCode_P: Code[10]; UserID_P: Code[50]; WhseActivityNo_P: Code[20])
    var
        WarehouseActivityHeader_LT: Record "Warehouse Activity Header";
        MDEPickWhseActivity_LP: Page "BET FN MDE Pick Whse Activity";
        MDEMultiOrderWhseActivity_LP: Page "BET FN MDE Multi Ord WhseActiv";
        MDEOneItemWhseActivities_LP: Page "BET FN MDE One Item WhseActivs";
    begin
        WarehouseActivityHeader_LT.Get(WarehouseActivityHeader_LT.Type::Pick, WhseActivityNo_P);
        case WarehouseActivityHeader_LT."BET FN Picking Type" of
            WarehouseActivityHeader_LT."BET FN Picking Type"::"Single Order":
                begin
                    Clear(MDEPickWhseActivity_LP);
                    MDEPickWhseActivity_LP.SetParameters(LocationCode_P, UserID_P, WhseActivityNo_P, true);
                    MDEPickWhseActivity_LP.Editable(false);
                    MDEPickWhseActivity_LP.RunModal();
                end;

            WarehouseActivityHeader_LT."BET FN Picking Type"::"Multi Order":
                begin
                    Clear(MDEMultiOrderWhseActivity_LP);
                    MDEMultiOrderWhseActivity_LP.SetParameters(LocationCode_P, UserID_P, WhseActivityNo_P, true);
                    MDEMultiOrderWhseActivity_LP.RunModal();
                end;

            WarehouseActivityHeader_LT."BET FN Picking Type"::"One Item Order":
                begin
                    Clear(MDEOneItemWhseActivities_LP);
                    MDEOneItemWhseActivities_LP.SetParameters(LocationCode_P, UserID_P, WhseActivityNo_P, true);
                    MDEOneItemWhseActivities_LP.RunModal();
                end;

        end;
    end;


    procedure CheckOnlyOneWhseDocumentInWhseActHeader(WarehouseActivityHeader_PT: Record "Warehouse Activity Header"): Boolean
    var
        WarehouseActivityLine_LT: Record "Warehouse Activity Line";
    begin
        //!!!
        //Prüfung das nur ein Logistikbeleg IN Kommissionierung ist, damit die Pakete sauber geprüft werden können
        //Sammelkommierionierung weißt die "Pakete" davor schon den WA's zu!
        WarehouseActivityLine_LT.Reset();
        WarehouseActivityLine_LT.SetRange("Activity Type", WarehouseActivityHeader_PT.Type);
        WarehouseActivityLine_LT.SetRange("No.", WarehouseActivityHeader_PT."No.");
        WarehouseActivityLine_LT.SetRange("Action Type", WarehouseActivityLine_LT."Action Type"::Take);
        WarehouseActivityLine_LT.FindFirst;
        WarehouseActivityLine_LT.SetFilter("Whse. Document No.", '<>%1', WarehouseActivityLine_LT."Whse. Document No.");
        exit(WarehouseActivityLine_LT.IsEmpty);
    end;


    procedure ShowWhsePickperBin(var MDEProcess_PT: Record "BET FN MDE Process" temporary)
    var
        WarehouseActivityLine_LT: Record "Warehouse Activity Line";
        MDEWhsePickperBin_LP: Page "BET FN MDE Whse Pick per Bin";
    begin
        WarehouseActivityLine_LT.Reset();
        WarehouseActivityLine_LT.SetCurrentKey("Activity Type", "No.", "Sorting Sequence No.");
        WarehouseActivityLine_LT.SetRange("No.", MDEProcess_PT."Source Document No.");
        WarehouseActivityLine_LT.SetRange("Activity Type", WarehouseActivityLine_LT."Activity Type"::Pick);
        if MDEProcess_PT."Bin Code" <> '' then
            WarehouseActivityLine_LT.SetRange("Bin Code", MDEProcess_PT."Bin Code")
        else
            if MDEProcess_PT."Next Bin Code For Pick" <> '' then
                WarehouseActivityLine_LT.SetRange("Bin Code", MDEProcess_PT."Next Bin Code For Pick")
            else
                WarehouseActivityLine_LT.SetRange("Bin Code", '');
        WarehouseActivityLine_LT.SetFilter("Qty. Outstanding", '<>%1', 0);
        Page.RunModal(Page::"BET FN MDE Whse Pick per Bin", WarehouseActivityLine_LT);
    end;

    local procedure GetContainerPicture(var MDEProcess_PTT: Record "BET FN MDE Process" temporary)
    var
        PickingCarriageLine_LT: Record "BET FN Picking Carriage Line";
    begin
        if MDEProcess_PTT."Next Container No. For Pick" = '' then //bei Einzelauftrag
            exit;
        PickingCarriageLine_LT.Reset();
        PickingCarriageLine_LT.SetRange("Document No.", MDEProcess_PTT."Picking Carriage No.");
        PickingCarriageLine_LT.SetRange(Barcode, MDEProcess_PTT."Next Container No. For Pick");
        PickingCarriageLine_LT.FindFirst;
        PickingCarriageLine_LT.CalcFields(Picture);
        Clear(MDEProcess_PTT."Container Picture");
        if PickingCarriageLine_LT.Picture.HasValue then begin
            MDEProcess_PTT."Next Container Pic. For Pick" := PickingCarriageLine_LT.Picture; //reicht das?
                                                                                             //  if not MDEProcess_GTT.Insert then
                                                                                             //    MDEProcess_GTT.Modify();
        end;
        //MDEProcess_PTT.CALCFIELDS("Next Container Pic. For Pick");
    end;

    #region Statistic

    procedure ShowPackageDetails(PackageNo_P: Code[20])
    var
        PackageHeader_LT: Record "BET FN Package Header";
        MDEPackageStatisticDetail_LP: Page "BET FN MDE Package Stats Dtl";
    begin
        if PackageNo_P = '' then
            exit;

        PackageHeader_LT.Get(PackageNo_P);
        Clear(MDEPackageStatisticDetail_LP);
        MDEPackageStatisticDetail_LP.SetPackageHeader(PackageHeader_LT);
        MDEPackageStatisticDetail_LP.CreateLines(PackageHeader_LT);
        MDEPackageStatisticDetail_LP.RunModal();
    end;


    procedure ShowPackage(PackageNo_P: Code[20])
    var
        MDEPackageStatistic_LP: Page "BET FN MDE Package Statistic";
    begin
        Clear(MDEPackageStatistic_LP);
        MDEPackageStatistic_LP.SetPackage(PackageNo_P);
        MDEPackageStatistic_LP.CalculateValues;
        MDEPackageStatistic_LP.Run;
    end;


    procedure ShowPackages(WarehouseShipmentNo_P: Code[20]; WarehouseActivityNo_P: Code[20])
    var
        PackageHeader_LT: Record "BET FN Package Header";
        MDEPackages_LP: Page "BET FN MDE Packages";
    begin
        if (WarehouseActivityNo_P = '') and (WarehouseShipmentNo_P = '') then
            exit;

        PackageHeader_LT.Reset();
        if WarehouseActivityNo_P <> '' then
            PackageHeader_LT.SetRange("Warehouse Activity No.", WarehouseActivityNo_P);

        if WarehouseShipmentNo_P <> '' then
            PackageHeader_LT.SetRange("Shipment No.", WarehouseShipmentNo_P);

        Clear(MDEPackages_LP);
        MDEPackages_LP.SetTableView(PackageHeader_LT);
        MDEPackages_LP.RunModal();
    end;


    procedure ShowWarehouseShipmentStatistic(WarehouseShipmentNo_P: Code[20])
    var
        WarehouseShipmentHeader_LT: Record "Warehouse Shipment Header";
        MDEWarehouseStatistic_LP: Page "BET FN MDE Warehouse Statistic";
    begin
        Clear(MDEWarehouseStatistic_LP);
        if WarehouseShipmentNo_P = '' then
            exit;

        WarehouseShipmentHeader_LT.Get(WarehouseShipmentNo_P);
        MDEWarehouseStatistic_LP.SetWhsShipNo(WarehouseShipmentHeader_LT);
        MDEWarehouseStatistic_LP.CalculateValues;
        MDEWarehouseStatistic_LP.Run;
    end;


    procedure ShowWarehouseShipmentStatisticDetails(WarehouseShipmentNo_P: Code[20])
    var
        WarehouseShipmentHeader_LT: Record "Warehouse Shipment Header";
        MDEWarehouseStatisticDetail_LP: Page "BET FN MDE Warehouse Stats Dtl";
    begin
        Clear(MDEWarehouseStatisticDetail_LP);
        if WarehouseShipmentNo_P = '' then
            exit;

        WarehouseShipmentHeader_LT.Get(WarehouseShipmentNo_P);
        MDEWarehouseStatisticDetail_LP.SetWhseShipmentHeader(WarehouseShipmentHeader_LT);
        MDEWarehouseStatisticDetail_LP.RunModal();
    end;

    #endregion Statistic
}

