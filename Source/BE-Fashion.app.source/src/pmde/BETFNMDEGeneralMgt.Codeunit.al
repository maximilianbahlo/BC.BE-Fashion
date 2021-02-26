/// <summary>
/// [pmde]
/// Modules:
/// </summary>
codeunit 5407666 "BET FN MDE General Mgt"
{
    // Beterna SFI 22.06.20 BIN IS empty, Get Next Bin

    trigger OnRun()
    begin
    end;


    procedure WhatIsScanned(Value_P: Code[20]): Integer
    var
        Bin_LT: Record Bin;
        EAN_LT: Record "BET FN EAN";
        ItemCrossReference_LT: Record "Item Cross Reference";
        ItemReference_LT: Record "Item Reference";
        PackageHeader_LT: Record "BET FN Package Header";
        PickingCarriageHeader_PT: Record "BET FN Picking Carriage Header";
        PickingCarriageLine_LT: Record "BET FN Picking Carriage Line";
        WarehouseActivityHeader_LT: Record "Warehouse Activity Header";
        WarehouseActivityLine_LT: Record "Warehouse Activity Line";
        WarehouseEmployee_LT: Record "Warehouse Employee";
        WarehouseReceiptHeader_LT: Record "Warehouse Receipt Header";
        DecimalBuffer_L: Decimal;
    begin

        // 0 --> kein richtiger Code
        // 1 --> Lageraktivität und WA
        // 2 --> Stellplatz
        // 3 --> EAN
        // 4 --> Lagerort
        // 5 --> Menge
        // 6 --> Paket
        // 7 --> Wareneingang
        // 8--> Kommissionierwaagen (Multi Kom)
        // 9--> Behälternummer (Multi Kom)

        // Lageraktivität
        if (StrLen(Value_P) <= MaxStrLen(WarehouseActivityHeader_LT."No.")) then begin
            Clear(WarehouseActivityHeader_LT);
            WarehouseActivityHeader_LT.SetRange("No.", Value_P);
            if not WarehouseActivityHeader_LT.IsEmpty() then begin
                exit(1);
            end;
        end;

        Clear(WarehouseActivityLine_LT);
        WarehouseActivityLine_LT.SetCurrentKey("Whse. Document No.", "Whse. Document Type", "Activity Type", "Whse. Document Line No.", "Action Type", "Unit of Measure Code", "Original Breakbulk", "Breakbulk No.", "Lot No.", "Serial No.", "Assemble to Order");
        WarehouseActivityLine_LT.SetRange("Whse. Document Type", WarehouseActivityLine_LT."Whse. Document Type"::Shipment);
        WarehouseActivityLine_LT.SetRange("Whse. Document No.", Value_P);
        if not WarehouseActivityLine_LT.IsEmpty() then begin
            exit(1);
        end;

        // Stellplatz
        if (StrLen(Value_P) <= MaxStrLen(Bin_LT.Code)) then begin
            Clear(Bin_LT);
            Bin_LT.SetRange(Code, Value_P);
            if not Bin_LT.IsEmpty() then begin
                exit(2);
            end;
        end;

        // EAN
        if (StrLen(Value_P) <= MaxStrLen(EAN_LT.Code)) then begin
            if EAN_LT.Get(Value_P) then begin
                exit(3);
            end;
        end;

        // Lagerort
        if StrLen(Value_P) <= MaxStrLen(WarehouseEmployee_LT."Location Code") then begin
            if WarehouseEmployee_LT.Get(UserId, Value_P) then begin
                exit(4);
            end;
        end;

        // 8 - Kommissionierwagen
        if (StrLen(Value_P) <= MaxStrLen(PickingCarriageHeader_PT."No.")) then begin
            Clear(PickingCarriageHeader_PT);
            if PickingCarriageHeader_PT.Get(Value_P) then begin
                exit(8);
            end;
        end;

        // 9 --> Behälternummer
        if (StrLen(Value_P) <= MaxStrLen(PickingCarriageLine_LT.Barcode)) then begin
            Clear(PickingCarriageLine_LT);
            PickingCarriageLine_LT.SetCurrentKey(Barcode);
            PickingCarriageLine_LT.SetRange(Barcode, Value_P);
            if PickingCarriageLine_LT.FindSet() then begin
                exit(9);
            end;
        end;


        ItemCrossReference_LT.Reset();
        ItemCrossReference_LT.SetCurrentKey("Cross-Reference Type", "Cross-Reference No.");
        ItemCrossReference_LT.SetRange("Cross-Reference Type", ItemCrossReference_LT."Cross-Reference Type"::"Bar Code");
        ItemCrossReference_LT.SetRange("Cross-Reference No.", Value_P);
        if ItemCrossReference_LT.Count() = 1 then
            exit(3);  //wie EAN behandeln

        ItemReference_LT.Reset();
        ItemReference_LT.SetCurrentKey("Reference Type", "Reference No.");
        ItemReference_LT.SetRange("Reference Type", ItemCrossReference_LT."Cross-Reference Type"::"Bar Code");
        ItemReference_LT.SetRange("Reference No.", Value_P);
        if ItemReference_LT.Count() = 1 then
            exit(3);  //wie EAN behandeln

        if Evaluate(DecimalBuffer_L, Value_P) and
            (DecimalBuffer_L < 99999)
        then
            exit(5);

        if (StrLen(Value_P) <= MaxStrLen(PackageHeader_LT."No.")) then begin
            if PackageHeader_LT.Get(Value_P) then begin
                exit(6);
            end;
        end;

        if (StrLen(Value_P) <= MaxStrLen(WarehouseReceiptHeader_LT."No.")) then begin
            if WarehouseReceiptHeader_LT.Get(Value_P) then begin
                exit(7);
            end;
        end;

        // kein richtiger Code
        exit(0);
    end;

    [Obsolete('Replaced by GetItemReferenceNo().', '17.0')]
    procedure GetItemVariantFromBarcode(Barcode_P: Code[20]; var ItemVariant_PT: Record "Item Variant"): Boolean
    var
        EAN_LT: Record "BET FN EAN";
        ItemCrossReference_LT: Record "Item Cross Reference";
        ItemVariant_LT: Record "Item Variant";
    begin
        if EAN_LT.Get(Barcode_P) then begin
            ItemVariant_PT.Get(EAN_LT."Item No.", EAN_LT."Variant Code");
            exit(true);
        end;

        ItemCrossReference_LT.Reset();
        ItemCrossReference_LT.SetCurrentKey("Cross-Reference Type", "Cross-Reference No.");
        ItemCrossReference_LT.SetRange("Cross-Reference Type", ItemCrossReference_LT."Cross-Reference Type"::"Bar Code");
        ItemCrossReference_LT.SetRange("Cross-Reference No.", Barcode_P);
        if ItemCrossReference_LT.Count = 1 then begin //gescannter Barcode muss eindeutig sein
            ItemCrossReference_LT.FindFirst();
            //beterna DS MG 06.04.18... #277
            ItemVariant_PT.Get(ItemCrossReference_LT."Item No.", ItemCrossReference_LT."Variant Code");
            exit(true);
        end;

        if CopyStr(Barcode_P, 1, 1) = 'P' then begin
            ItemCrossReference_LT.Reset();
            ItemCrossReference_LT.SetCurrentKey("Cross-Reference Type", "Cross-Reference No.");
            ItemCrossReference_LT.SetRange("Cross-Reference Type", ItemCrossReference_LT."Cross-Reference Type"::"Bar Code");
            ItemCrossReference_LT.SetFilter("Cross-Reference No.", '%1', CopyStr(Barcode_P, 1, StrLen(Barcode_P) - 1) + '*');
            if ItemCrossReference_LT.Count = 1 then begin //gescannter Barcode muss eindeutig sein
                ItemCrossReference_LT.FindFirst();
                ItemVariant_PT.Get(ItemCrossReference_LT."Item No.", ItemCrossReference_LT."Variant Code");
                exit(true);
            end;
        end;
        exit(false);
    end;

    procedure GetItemVariantFromItemReferenceBarcode(Barcode_P: Code[20]; var ItemVariant_PT: Record "Item Variant"): Boolean
    var
        EAN_LT: Record "BET FN EAN";
        ItemReference_LT: Record "Item Reference";
        ItemVariant_LT: Record "Item Variant";
    begin
        if EAN_LT.Get(Barcode_P) then begin
            ItemVariant_PT.Get(EAN_LT."Item No.", EAN_LT."Variant Code");
            exit(true);
        end;

        ItemReference_LT.Reset();
        ItemReference_LT.SetCurrentKey("Reference Type", "Reference No.");
        ItemReference_LT.SetRange("Reference Type", ItemReference_LT."Reference Type"::"Bar Code");
        ItemReference_LT.SetRange("Reference No.", Barcode_P);
        if ItemReference_LT.FindFirst() and (ItemReference_LT.Next() = 0) then begin //gescannter Barcode muss eindeutig sein
            ItemVariant_PT.Get(ItemReference_LT."Item No.", ItemReference_LT."Variant Code");
            exit(true);
        end;
        exit(false);
    end;

    [Obsolete('Replaced by GetBarcodeFromItemVariant2().', '17.0')]
    procedure GetBarcodeFromItemVariant(var ItemVariant_PT: Record "Item Variant"; var BarCode_P: Code[20]; var BarcodeType_P: Option " ",EAN,"Barcode Cross Reference")
    var
        EAN_LT: Record "BET FN EAN";
        ItemCrossReference_LT: Record "Item Cross Reference";
    begin
        EAN_LT.Reset();
        EAN_LT.SetCurrentKey("Item No.", "Variant Code", "Unit of Measure Code");
        EAN_LT.SetRange("Item No.", ItemVariant_PT."Item No.");
        EAN_LT.SetRange("Variant Code", ItemVariant_PT.Code);
        if EAN_LT.FindLast() then begin
            BarCode_P := EAN_LT.Code;
            BarcodeType_P := BarcodeType_P::EAN;
            exit;
        end else begin

            ItemCrossReference_LT.Reset();
            ItemCrossReference_LT.SetCurrentKey("Item No.", "Variant Code", "Unit of Measure", "Cross-Reference Type", "Cross-Reference No.", "Discontinue Bar Code");
            ItemCrossReference_LT.SetRange("Item No.", ItemVariant_PT."Item No.");
            ItemCrossReference_LT.SetRange("Variant Code", ItemVariant_PT.Code);
            ItemCrossReference_LT.SetRange("Cross-Reference Type", ItemCrossReference_LT."Cross-Reference Type"::"Bar Code");
            if ItemCrossReference_LT.FindLast() then begin
                BarCode_P := ItemCrossReference_LT."Cross-Reference No.";
                BarcodeType_P := BarcodeType_P::"Barcode Cross Reference";
                exit;
            end;
        end;

        //wenn nichts gefunden wird dann Typ und Barcode zurücksetrzten
        Clear(BarCode_P);
        BarcodeType_P := BarcodeType_P::" ";
    end;

    procedure GetBarcodeFromItemVariant2(var ItemVariant_PT: Record "Item Variant"; var BarCode_P: Code[20]; var BarcodeType_P: Option " ",EAN,"Barcode Item Reference")
    var
        EAN_LT: Record "BET FN EAN";
        ItemReference_LT: Record "Item Reference";
    begin
        EAN_LT.Reset();
        EAN_LT.SetCurrentKey("Item No.", "Variant Code", "Unit of Measure Code");
        EAN_LT.SetRange("Item No.", ItemVariant_PT."Item No.");
        EAN_LT.SetRange("Variant Code", ItemVariant_PT.Code);
        if EAN_LT.FindLast() then begin
            BarCode_P := EAN_LT.Code;
            BarcodeType_P := BarcodeType_P::EAN;
            exit;
        end else begin

            ItemReference_LT.Reset();
            ItemReference_LT.SetCurrentKey("Item No.", "Variant Code", "Unit of Measure", "Reference Type", "Reference No.", "Discontinue Bar Code");
            ItemReference_LT.SetRange("Item No.", ItemVariant_PT."Item No.");
            ItemReference_LT.SetRange("Variant Code", ItemVariant_PT.Code);
            ItemReference_LT.SetRange("Reference Type", ItemReference_LT."Reference Type"::"Bar Code");
            if ItemReference_LT.FindLast() then begin
                BarCode_P := ItemReference_LT."Reference No.";
                BarcodeType_P := BarcodeType_P::"Barcode Item Reference";
                exit;
            end;
        end;

        //wenn nichts gefunden wird dann Typ und Barcode zurücksetrzten
        Clear(BarCode_P);
        BarcodeType_P := BarcodeType_P::" ";
    end;

    #region Lookup

    procedure LookupWarehouseEmpoyee(var WarehouseEmployee_PT: Record "Warehouse Employee"; InputBarcode_P: Text): Boolean
    begin
        if InputBarcode_P <> '' then begin
            if not WarehouseEmployee_PT.Get(UserId, InputBarcode_P) then begin
                exit(false);
            end;
        end else begin
            Clear(WarehouseEmployee_PT);
            WarehouseEmployee_PT.SetRange("User ID", UserId);
            if not (Page.RunModal(0, WarehouseEmployee_PT) = Action::LookupOK) then begin
                exit(false);
            end;
        end;
        exit(true);
    end;


    procedure LookUpActivityHeader(var WarehouseActivityHeader_PT: Record "Warehouse Activity Header"; MDEProcess_PT: Record "BET FN MDE Process"; InputBarcode_P: Text; PickingType_P: Option "Single Order","Multi Order","One Item Order"): Boolean
    var
        WarehouseActivityLine_LT: Record "Warehouse Activity Line";
        TempWarehouseActivityHeader_LTT: Record "Warehouse Activity Header" temporary;
        WarehouseShipmentHeader_LT: Record "Warehouse Shipment Header";
        BEWarehouseSetup_LT: Record "BET FN BE Warehouse Setup";
        DiffPickDocuments_L: Integer;
        NoOfDocumentsAllow_L: Integer;
        DocsCounter_L: Integer;
        EnoughDocs_L: Boolean;
        CurrentLocMsg: Label 'Current Location is %1. Whse. Shipment %2 assigned to Location %3.', Comment = '%1 %2 %3';
    begin
        BEWarehouseSetup_LT.Get();
        NoOfDocumentsAllow_L := 0;
        case PickingType_P of
            PickingType_P::"Single Order":
                NoOfDocumentsAllow_L := BEWarehouseSetup_LT."No.of.Whse. Activity(Single)";
            PickingType_P::"Multi Order":
                NoOfDocumentsAllow_L := BEWarehouseSetup_LT."No.of.Whse. Activity(Multi)";
            PickingType_P::"One Item Order":
                NoOfDocumentsAllow_L := BEWarehouseSetup_LT."No.of.Whse. Activity(Single)";
        end;

        if InputBarcode_P <> '' then begin
            if not WarehouseActivityHeader_PT.Get(WarehouseActivityHeader_PT.Type::Pick, InputBarcode_P) then begin
                if not WarehouseShipmentHeader_LT.Get(InputBarcode_P) then begin
                    exit(false);
                end;
                if MDEProcess_PT."Location Code" <> '' then begin
                    if WarehouseShipmentHeader_LT."Location Code" <> MDEProcess_PT."Location Code" then begin
                        Message(CurrentLocMsg, WarehouseShipmentHeader_LT."No.", WarehouseShipmentHeader_LT."Location Code", MDEProcess_PT."Location Code");
                        exit(false);
                    end;
                end;
                Clear(WarehouseActivityLine_LT);
                WarehouseActivityLine_LT.SetCurrentKey("Whse. Document No.", "Whse. Document Type", "Activity Type", "Whse. Document Line No.", "Action Type", "Unit of Measure Code", "Original Breakbulk", "Breakbulk No.", "Lot No.", "Serial No.", "Assemble to Order");
                WarehouseActivityLine_LT.SetRange("Whse. Document Type", WarehouseActivityLine_LT."Whse. Document Type"::Shipment);
                WarehouseActivityLine_LT.SetRange("Whse. Document No.", InputBarcode_P);
                WarehouseActivityLine_LT.SetRange("Activity Type", WarehouseActivityLine_LT."Activity Type"::Pick);
                if WarehouseActivityLine_LT.IsEmpty() then begin
                    exit(false);
                end;
                WarehouseActivityLine_LT.FindSet();
                //prüfen, ob für einen WA vielleicht mehrer KommBelege existieren, dann auswählen!
                DiffPickDocuments_L := 0;
                repeat
                    if not TempWarehouseActivityHeader_LTT.Get(WarehouseActivityLine_LT."Activity Type", WarehouseActivityLine_LT."No.") then begin
                        TempWarehouseActivityHeader_LTT.Init();
                        TempWarehouseActivityHeader_LTT.Type := WarehouseActivityLine_LT."Activity Type";
                        TempWarehouseActivityHeader_LTT."No." := WarehouseActivityLine_LT."No.";
                        TempWarehouseActivityHeader_LTT.Insert();
                        WarehouseActivityHeader_PT.Get(WarehouseActivityLine_LT."Activity Type", WarehouseActivityLine_LT."No.");
                        WarehouseActivityHeader_PT.Mark := true;
                        DiffPickDocuments_L += 1;
                    end;
                until WarehouseActivityLine_LT.Next() = 0;
                //Auswählen?
                if DiffPickDocuments_L > 1 then begin
                    WarehouseActivityHeader_PT.MarkedOnly();
                    WarehouseActivityHeader_PT.SetCurrentKey("Location Code", "Shipment Date");
                    WarehouseActivityHeader_PT.SetFilter("Assigned User ID", '%1|%2', '', UserId);
                    WarehouseActivityHeader_PT.SetRange(Type, WarehouseActivityHeader_PT.Type::Pick);
                    case PickingType_P of
                        PickingType_P::"Multi Order":
                            WarehouseActivityHeader_PT.SetRange("BET FN Picking Type", WarehouseActivityHeader_PT."BET FN Picking Type"::"Multi Order");
                        PickingType_P::"Single Order":
                            WarehouseActivityHeader_PT.SetRange("BET FN Picking Type", WarehouseActivityHeader_PT."BET FN Picking Type"::"Single Order");
                        PickingType_P::"One Item Order":
                            WarehouseActivityHeader_PT.SetRange("BET FN Picking Type", WarehouseActivityHeader_PT."BET FN Picking Type"::"One Item Order");
                    end;
                    if not (Page.RunModal(Page::"BET FN MDE Warehouse Activ Lt", WarehouseActivityHeader_PT) = Action::LookupOK) then begin
                        Clear(WarehouseActivityHeader_PT);
                        exit(false);
                    end;
                end else begin
                    Clear(WarehouseActivityHeader_PT);
                    WarehouseActivityHeader_PT.Get(WarehouseActivityLine_LT."Activity Type", WarehouseActivityLine_LT."No.");
                end;
            end;
        end else begin
            if MDEProcess_PT."Location Code" <> '' then
                WarehouseActivityHeader_PT.SetRange("Location Code", MDEProcess_PT."Location Code");

            WarehouseActivityHeader_PT.SetCurrentKey("Location Code", "Shipment Date");
            WarehouseActivityHeader_PT.SetRange(Type, WarehouseActivityHeader_PT.Type::Pick);
            case PickingType_P of
                PickingType_P::"Multi Order":
                    WarehouseActivityHeader_PT.SetRange("BET FN Picking Type", WarehouseActivityHeader_PT."BET FN Picking Type"::"Multi Order");
                PickingType_P::"Single Order":
                    WarehouseActivityHeader_PT.SetRange("BET FN Picking Type", WarehouseActivityHeader_PT."BET FN Picking Type"::"Single Order");
                PickingType_P::"One Item Order":
                    WarehouseActivityHeader_PT.SetRange("BET FN Picking Type", WarehouseActivityHeader_PT."BET FN Picking Type"::"One Item Order");
            end;
            // beterna SFI 06.05.20...
            //Temp. Whs Activ Sammeln, bei maximaler Anzahl aufhören
            TempWarehouseActivityHeader_LTT.Reset();
            TempWarehouseActivityHeader_LTT.DeleteAll();
            Clear(DocsCounter_L);
            Clear(EnoughDocs_L);
            TempWarehouseActivityHeader_LTT.SetCurrentKey("BET FN MDE Sorting Sequence");
            //1. mir zugwiesen
            WarehouseActivityHeader_PT.SetRange("Assigned User ID", UserId);
            CollectWhseActivityHeaders(TempWarehouseActivityHeader_LTT, WarehouseActivityHeader_PT, DocsCounter_L, EnoughDocs_L, NoOfDocumentsAllow_L);
            //2. Leer
            WarehouseActivityHeader_PT.SetRange("Assigned User ID", '');
            CollectWhseActivityHeaders(TempWarehouseActivityHeader_LTT, WarehouseActivityHeader_PT, DocsCounter_L, EnoughDocs_L, NoOfDocumentsAllow_L);

            if not (Page.RunModal(Page::"BET FN MDE Warehouse Activ Lt", TempWarehouseActivityHeader_LTT) = Action::LookupOK) then begin
                Clear(WarehouseActivityHeader_PT);
                exit(false);
            end;
            WarehouseActivityHeader_PT.Get(TempWarehouseActivityHeader_LTT.Type, TempWarehouseActivityHeader_LTT."No.");
        end;

        if WarehouseActivityHeader_PT."Assigned User ID" <> UserId then begin
            WarehouseActivityHeader_PT.Validate("Assigned User ID", UserId);
            WarehouseActivityHeader_PT.Modify();
        end;

        exit(true);
    end;


    procedure DrillDownActivityHeader(PickingType_P: Option "Single Order","Multi Order","One Item Order"; Location_P: Code[10]; UserID_P: Text; var WarehouseActivityHeader_PTT: Record "Warehouse Activity Header" temporary): Boolean
    var
        WarehouseActivityHeader_LT: Record "Warehouse Activity Header";
        WarehouseActivityLine_LT: Record "Warehouse Activity Line";
        WarehouseShipmentHeader_LT: Record "Warehouse Shipment Header";
        BEWarehouseSetup_LT: Record "BET FN BE Warehouse Setup";
        DiffPickDocuments_L: Integer;
        NoOfDocumentsAllow_L: Integer;
        DocsCounter_L: Integer;
        EnoughDocs_L: Boolean;
    begin
        BEWarehouseSetup_LT.Get();
        NoOfDocumentsAllow_L := 0;
        case PickingType_P of
            PickingType_P::"Single Order":
                NoOfDocumentsAllow_L := BEWarehouseSetup_LT."No.of.Whse. Activity(Single)";
            PickingType_P::"Multi Order":
                NoOfDocumentsAllow_L := BEWarehouseSetup_LT."No.of.Whse. Activity(Multi)";
            PickingType_P::"One Item Order":
                NoOfDocumentsAllow_L := BEWarehouseSetup_LT."No.of.Whse. Activity(Single)";
        end;

        WarehouseActivityHeader_LT.Reset();
        WarehouseActivityHeader_LT.SetCurrentKey("Location Code", "Shipment Date");
        if Location_P <> '' then
            WarehouseActivityHeader_LT.SetRange("Location Code", Location_P);


        WarehouseActivityHeader_LT.SetRange(Type, WarehouseActivityHeader_LT.Type::Pick);
        case PickingType_P of
            PickingType_P::"Multi Order":
                WarehouseActivityHeader_LT.SetRange("BET FN Picking Type", WarehouseActivityHeader_LT."BET FN Picking Type"::"Multi Order");
            PickingType_P::"Single Order":
                WarehouseActivityHeader_LT.SetRange("BET FN Picking Type", WarehouseActivityHeader_LT."BET FN Picking Type"::"Single Order");
            PickingType_P::"One Item Order":
                WarehouseActivityHeader_LT.SetRange("BET FN Picking Type", WarehouseActivityHeader_LT."BET FN Picking Type"::"One Item Order");
        end;
        // beterna SFI 06.05.20...
        //Temp. Whs Activ Sammeln, bei maximaler Anzahl aufhören
        WarehouseActivityHeader_PTT.Reset();
        WarehouseActivityHeader_PTT.DeleteAll();
        Clear(DocsCounter_L);
        Clear(EnoughDocs_L);

        WarehouseActivityHeader_LT.SetRange("Assigned User ID", UserID_P);
        CollectWhseActivityHeaders(WarehouseActivityHeader_PTT, WarehouseActivityHeader_LT, DocsCounter_L, EnoughDocs_L, NoOfDocumentsAllow_L);

        exit(true);
    end;


    procedure LookUpWhseReceiptHeader(var WarehouseReceiptHeader_PT: Record "Warehouse Receipt Header"; InputBarcode_P: Text; LocationCode_P: Code[10]): Boolean
    var
        MDEWarehouseReceipts_LP: Page "BET FN MDE Warehouse Receipts";
    begin
        if InputBarcode_P <> '' then begin
            if not WarehouseReceiptHeader_PT.Get(InputBarcode_P) then begin
                exit(false);
            end;
        end else begin
            Clear(WarehouseReceiptHeader_PT);
            if LocationCode_P <> '' then
                WarehouseReceiptHeader_PT.SetRange("Location Code", LocationCode_P);
            //  CLEAR(MDEWarehouseReceipts_LP);
            //  MDEWarehouseReceipts_LP.SETTABLEVIEW(WarehouseReceiptHeader_PT);
            //  MDEWarehouseReceipts_LP.EDITABLE(FALSE);
            //  IF MDEWarehouseReceipts_LP.RUNMODAL = Action::LookupOK THEN BEGIN
            if not (Page.RunModal(Page::"BET FN MDE Warehouse Receipts", WarehouseReceiptHeader_PT) = Action::LookupOK) then begin
                Clear(WarehouseReceiptHeader_PT);
                exit(false);
            end;
        end;
        exit(true);
    end;


    procedure CollectWhseActivityHeaders(var WarehouseActivityHeader_PTT: Record "Warehouse Activity Header" temporary; var WarehouseActivityHeader_PT: Record "Warehouse Activity Header"; var DocsCounter_P: Integer; var EnoughDocs_P: Boolean; NoOfDocumentsAllow_P: Integer)
    begin
        // beterna SFI 06.05.20...
        //Temp. Whs Activ Sammeln, bei maximaler Anzahl aufhören
        if EnoughDocs_P then
            exit;
        if WarehouseActivityHeader_PT.FindSet() then begin
            repeat
                DocsCounter_P += 1;
                WarehouseActivityHeader_PTT.Init();
                WarehouseActivityHeader_PTT.TransferFields(WarehouseActivityHeader_PT);
                WarehouseActivityHeader_PTT."BET FN MDE Sorting Sequence" := DocsCounter_P;
                WarehouseActivityHeader_PTT.Insert();

                EnoughDocs_P := DocsCounter_P = NoOfDocumentsAllow_P;
            until (WarehouseActivityHeader_PT.Next() = 0) or EnoughDocs_P;
        end;
        // ... beterna SFI 06.05.20
    end;


    procedure LookUpBin(var LocationCode_P: Code[10]; var Bin_PT: Record Bin; InputBarcode_P: Text): Boolean
    begin
        if InputBarcode_P <> '' then begin
            if LocationCode_P <> '' then begin
                if not Bin_PT.Get(LocationCode_P, InputBarcode_P) then
                    exit(false);
            end else begin
                Bin_PT.Reset();
                Bin_PT.SetRange(Code, InputBarcode_P);
                if not Bin_PT.FindFirst() then
                    exit(false);
            end;
        end else begin
            if LocationCode_P <> '' then
                Bin_PT.SetRange("Location Code", LocationCode_P);

            if not (Page.RunModal(0, Bin_PT) = Action::LookupOK) then begin
                exit(false);
            end;
        end;
        exit(true);
    end;


    procedure LookUpPackage(var PackageHeader_PT: Record "BET FN Package Header"; InputBarcode_P: Text): Boolean
    begin
        if InputBarcode_P <> '' then begin
            if not PackageHeader_PT.Get(InputBarcode_P) then
                exit(false);
        end else begin
            if not (Page.RunModal(0, PackageHeader_PT) = Action::LookupOK) then begin
                exit(false);
            end;
        end;
        exit(true);
    end;

    #endregion Lookup

    #region Helper

    procedure TestLocationPostingAllowed(LocationCode_P: Code[10])
    var
        Location_LT: Record Location;
        // Text001_L: Label 'Location %1 is not released for the Live System.';
        BinsNotMandatoryErr: Label '%1 has activate on Location %2.', Comment = '%1 %2';
    begin
        if LocationCode_P = '' then
            exit;
        if not Location_LT.Get(LocationCode_P) then
            exit;

        if not Location_LT."Bin Mandatory" then
            Error(BinsNotMandatoryErr, Location_LT.FieldCaption("Bin Mandatory"), Location_LT.Code);
        // IF NOT Location_LT."Allow MDE Posting" THEN
        //  ERROR(STRSUBSTNO(Text001_L,Location_LT.Code));
    end;


    procedure LookupNumpad(Value_P: Decimal): Decimal
    var
        Integer_LT: Record "Integer";
        MDENumpad_LP: Page "BET FN MDE Numpad";
    begin
        Integer_LT.Get(1);
        Clear(MDENumpad_LP);
        if Value_P <> 0 then
            MDENumpad_LP.SetInitValue(Value_P);
        MDENumpad_LP.SetRecord(Integer_LT);
        MDENumpad_LP.Editable(false);
        MDENumpad_LP.LookupMode(true);
        if MDENumpad_LP.RunModal() = Action::LookupOK then begin
            exit(MDENumpad_LP.GetValue());
        end else
            exit(Value_P);
    end;


    procedure ShowErrorText(Message_P: Text): Boolean
    var
        MessageState_L: Option ,success,info,warning,danger,primary,default;
    begin
        // ggf. muss / kann hier eine eigene Maske anstatt der Fkt. Error ergänzt werden...
        //GetBEWarehouseSetup(FALSE);
        //IF BEWarehouseSetup_GT."Show Message or Error in Page" THEN
        //  EXIT(ShowMessageOrErrorInPage(Message_P,MessageState_L::warning))
        //ELSE
        Message(Message_P);   // HIER EXTRA FÜR PHONE CLIENT DIE MESSAGE VERWENDET, DA DIE VERARBEITUNG DENNOCH AN DIESER STELLE ANHÄLT!!!
        exit(true);
    end;

    [TryFunction]

    procedure ShowSessionInformation()
    var
        Session_LT: Record Session;
        MDESessionInformation_LP: Page "BET FN MDE Session Information";
    begin
        Clear(Session_LT);
        Session_LT.SetRange("My Session", true);
        Session_LT.FindSet();
        Clear(MDESessionInformation_LP);
        MDESessionInformation_LP.RunModal();
    end;

    [TryFunction]

    procedure SKUInformationShowBinsFromItemVariant(ItemNo_P: Code[20]; VariantCode_P: Code[10])
    var
        MDEBinContents_LP: Page "BET FN MDE Bin Contents";
        Barcode_L: Code[20];
        ItemNo_L: Code[20];
        ItemVariant_L: Code[10];
        Colour_L: Code[10];
        SizeRun_L: Code[10];
        Size_L: Code[10];
        SerialNo_L: Code[20];
    begin
        //GeneralMDE_LC.GetBarcode(Input_P,Barcode_L,ItemNo_L,ItemVariant_L,Colour_L,SizeRun_L,Size_L,SerialNo_L);
        Clear(MDEBinContents_LP);
        MDEBinContents_LP.SetFilterItemVariant(ItemNo_P, VariantCode_P);
        MDEBinContents_LP.RunModal();
    end;

    [TryFunction]

    procedure BinInformationShowSkusFromBin(Location_P: Code[10]; Bin_P: Code[20])
    var
        MDEBinContents_LP: Page "BET FN MDE Bin Content Info";
    begin
        Clear(MDEBinContents_LP);
        MDEBinContents_LP.SetFilterLocation(Location_P);
        MDEBinContents_LP.SetFilterBin(Bin_P);
        MDEBinContents_LP.RunModal();
    end;


    procedure GetAvailabilityBinContent(BinContent_PT: Record "Bin Content"): Decimal
    begin
        BinContent_PT.CalcFields(Quantity);
        BinContent_PT.CalcFields("Pick Qty.");

        exit(BinContent_PT.Quantity - BinContent_PT."Pick Qty.");
    end;


    procedure GetVariantAvailabilityOnBin(LocationCode_P: Code[10]; ItemNo_P: Code[20]; VariantCode_P: Code[10]; BinCode_P: Code[20]): Decimal
    var
        BinContent_LT: Record "Bin Content";
    begin
        BinContent_LT.Reset();
        BinContent_LT.SetRange("Location Code", LocationCode_P);
        BinContent_LT.SetRange("Bin Code", BinCode_P);
        BinContent_LT.SetRange("Item No.", ItemNo_P);
        BinContent_LT.SetRange("Variant Code", VariantCode_P);
        if BinContent_LT.FindLast() then
            exit(GetAvailabilityBinContent(BinContent_LT))
        else
            exit(0);
    end;


    procedure GetBinsWithAvailForVariant(ItemNo_P: Code[20]; VariantCode_P: Code[10]; LocationCode_P: Code[10]; var BinContent_PTT: Record "Bin Content" temporary)
    var
        Location_LT: Record Location;
        BinContent_LT: Record "Bin Content";
        ZoneGroup_LT: Record "BET FN Zone Group";
        ZoneFilter_L: Text;
    begin
        //alle Stellplätze mit Bestand für Variante und Lagerort in temp. Tabelle
        Clear(BinContent_PTT);
        BinContent_PTT.DeleteAll();

        Location_LT.Get(LocationCode_P);

        if not Location_LT."Bin Mandatory" then
            exit;

        Location_LT.TestField("BET FN Allocation Zone Group");
        ZoneFilter_L := ZoneGroup_LT.GetZoneFilter(Location_LT."BET FN Allocation Zone Group", '');

        BinContent_LT.Reset();
        BinContent_LT.SetCurrentKey("Location Code", "Item No.", "Variant Code", "Warehouse Class Code", Fixed, "Bin Ranking");
        BinContent_LT.SetRange("Location Code", Location_LT.Code);
        BinContent_LT.SetFilter("Zone Code", ZoneFilter_L);
        BinContent_LT.SetRange("Item No.", ItemNo_P);
        BinContent_LT.SetRange("Variant Code", VariantCode_P);
        BinContent_LT.SetFilter("Block Movement", '<>%1&<>%2', BinContent_LT."Block Movement"::All, BinContent_LT."Block Movement"::Outbound);
        BinContent_LT.SetFilter("Bin Code", '<>%1', Location_LT."Shipment Bin Code");//Beterna SFI 22.06.20 BIN IS empty, Get Next Bin
        if BinContent_LT.FindSet(false, false) then begin
            repeat
                BinContent_PTT.Init();
                BinContent_PTT.TransferFields(BinContent_LT);
                BinContent_PTT."Min. Qty." := GetAvailabilityBinContent(BinContent_LT);
                if BinContent_PTT."Min. Qty." > 0 then
                    BinContent_PTT.Insert();
            until BinContent_LT.Next() = 0;
        end;
    end;


    procedure GetUserLocation(): Code[10]
    var
        UserSetup_LT: Record "User Setup";
        WarehouseEmployee_LT: Record "Warehouse Employee";
        Location_LT: Record Location;
    begin
        UserSetup_LT.Get(UserId);
        WarehouseEmployee_LT.SetRange("User ID", UserSetup_LT."User ID");
        WarehouseEmployee_LT.SetRange(Default, true);
        WarehouseEmployee_LT.FindFirst;
        Location_LT.Get(WarehouseEmployee_LT."Location Code");
        Location_LT.TestField("Bin Mandatory", true);
        exit(WarehouseEmployee_LT."Location Code");
    end;

    #endregion Helper

    #region Picture

    // #todo muss für AL überarbeitet werden
    // procedure ConvertFashionDocImageToBase64BigText(FashionDocument_PT: Record "Fashion Document"; var BigText_P: BigText; var Width_P: Integer; var Height_P: Integer): Boolean
    // var
    //     FashionDocumentSourceTables_LT: Record "Fashion Document Source Tables";        
    //     TempBlob_LTT: Record TempBlob temporary;
    //     FileManagement_LC: Codeunit "File Management";
    //     DotNet_Image_LC: Codeunit DotNet_Image_FN;
    //     DotNet_Image2_LC: Codeunit DotNet_Image_FN;
    //     DotNet_ImageFormat_LC: Codeunit DotNet_ImageFormat_FN;
    //     DotNet_Graphics_FN_LC: Codeunit DotNet_Graphics_FN;
    //     DotNet_InterpolationMode_LC: Codeunit DotNet_InterpolationMode_FN;
    //     InStream_L: InStream;
    //     OutStream_L: OutStream;
    //     DiskFileName_L: Text;
    //     Width_L: Integer;
    //     Height_L: Integer;
    //     PercentWidth_L: Decimal;
    //     PercentHeight_L: Decimal;
    //     Percent_L: Decimal;
    // begin
    //     // beterna KWE 16.08.17
    //     FashionDocumentSourceTables_LT.Get(FashionDocument_PT."Source Table");
    //     if (not (UpperCase(FashionDocument_PT."File Extension") in ['BMP', 'JPG', 'PNG', 'TIFF', 'ICON'])) then begin
    //         Clear(BigText_P);
    //         exit(false);
    //     end;

    //     case FashionDocument_PT."Storage Type" of
    //         FashionDocument_PT."Storage Type"::Embedded:
    //             begin
    //                 Clear(TempBlob_LTT);
    //                 TempBlob_LTT.Init();
    //                 FashionDocument_PT.CalcFields(Attachment);
    //                 TempBlob_LTT.Blob := FashionDocument_PT.Attachment;
    //             end;
    //         FashionDocument_PT."Storage Type"::"Disk File":
    //             begin
    //                 Clear(TempBlob_LTT);
    //                 TempBlob_LTT.Init();
    //                 if Format(FashionDocument_PT."Storage Pointer"[StrLen(FashionDocument_PT."Storage Pointer")]) = '\' then
    //                     DiskFileName_L := FashionDocument_PT."Storage Pointer" + FashionDocument_PT."File Name"
    //                 else
    //                     DiskFileName_L := FashionDocument_PT."Storage Pointer" + '\' + FashionDocument_PT."File Name";
    //                 if FILE.Exists(DiskFileName_L) then
    //                     FileManagement_LC.BLOBImportFromServerFile(TempBlob_LTT, DiskFileName_L)
    //                 else begin
    //                     Clear(BigText_P);
    //                     exit(false);
    //                 end;
    //             end;
    //         else begin
    //                 Clear(BigText_P);
    //                 exit(false);
    //             end;
    //     end;

    //     Clear(BigText_P);
    //     if TempBlob_LTT.Blob.HasValue then begin
    //         // beterna KWE 10.08.18 NavAddins ersetzt ...
    //         TempBlob_LTT.Blob.CreateInStream(InStream_L);
    //         DotNet_Image_LC.FromStream(InStream_L);
    //         DotNet_Image_LC.GetWidth(Width_L);
    //         DotNet_Image_LC.GetHeight(Height_L);
    //         DotNet_Image_LC.RawFormat(DotNet_ImageFormat_LC);

    //         if (Width_P <> 0) or (Height_P <> 0) then begin
    //             PercentWidth_L := Width_P / Width_L;
    //             PercentHeight_L := Height_P / Height_L;

    //             if PercentHeight_L < PercentWidth_L then
    //                 Percent_L := PercentHeight_L
    //             else
    //                 Percent_L := PercentWidth_L;

    //             Width_P := Round(Width_L * Percent_L, 1, '<');
    //             Height_P := Round(Height_L * Percent_L, 1, '<');

    //             DotNet_Image2_LC.FromBitmap(Width_P, Height_P);
    //             DotNet_Graphics_FN_LC.FromImage(DotNet_Image2_LC);
    //             DotNet_InterpolationMode_LC.SetInterpolationMode(DotNet_InterpolationMode_LC.HighQualityBicubic);
    //             DotNet_Graphics_FN_LC.SetInterpolationMode(DotNet_InterpolationMode_LC);
    //             DotNet_Graphics_FN_LC.DrawImage(DotNet_Image_LC, Width_P, Height_P);
    //             DotNet_Graphics_FN_LC.Dispose();

    //             TempBlob_LTT.Blob.CreateOutStream(OutStream_L);
    //             DotNet_Image2_LC.Save(OutStream_L, DotNet_ImageFormat_LC);
    //             BigText_P.AddText(TempBlob_LTT.ToBase64String());
    //             DotNet_Image_LC.Dispose;
    //             DotNet_Image2_LC.Dispose;

    //         end else begin
    //             BigText_P.AddText(TempBlob_LTT.ToBase64String());
    //             Width_P := Width_L;
    //             Height_P := Height_L;
    //         end;
    //         // ... beterna KWE 10.08.18 NavAddins ersetzt

    //         //  BeFashionEncoder_LDNET := BeFashionEncoder_LDNET.Encoder(); //Cons.
    //         //  MemoryStream_LDNET := MemoryStream_LDNET.MemoryStream(); //Cons.
    //         //
    //         //  TempBlob_LTT.Blob.CREATEINSTREAM(InStream_L);
    //         //  Stream_LDNET := InStream_L;
    //         //  Stream_LDNET.CopyTo(MemoryStream_LDNET);
    //         //  Stream2_LDNET := BeFashionEncoder_LDNET.ConvertImageToBase64(MemoryStream_LDNET,Width_L,Height_L);
    //         //  Width_P := Width_L;
    //         //  Height_P := Height_L;
    //         //
    //         //  BigText_P.READ(Stream2_LDNET);

    //         case UpperCase(FashionDocument_PT."File Extension") of
    //             'BMP':
    //                 BigText_P.AddText('data:image/bmp;base64,', 1);
    //             'JPG':
    //                 BigText_P.AddText('data:image/jpeg;base64,', 1);
    //             'PNG':
    //                 BigText_P.AddText('data:image/png;base64,', 1);
    //             'TIFF':
    //                 BigText_P.AddText('data:image/tiff;base64,', 1);
    //             'ICON':
    //                 BigText_P.AddText('data:image/icon;base64,', 1);
    //         end;

    //         exit(true);
    //     end;
    //     exit(false);
    // end;

    #endregion Picture

    #region Checkl Scan

    procedure CheckMDEProcessForCancel(var SourceMDEProcess_PTT: Record "BET FN MDE Process" temporary)
    var
        InternalErr: Label 'internal error, "Is Cancel" Flag not set';
        CantCancelErr: Label 'Only the last scan can be canceled';
        QtyToCancelToHighErr: Label 'Quantity to cancel is more than original Quantity.';
        CancelNotImplementedErr: Label 'Cancel is not implemented for this process.';
    begin
        //Kennzeichen muss gesetzt sein
        if not SourceMDEProcess_PTT."Is Cancel" then
            Error(InternalErr);

        //Menge für Storno darf nicht höher sein als original Menge
        if SourceMDEProcess_PTT."Last Quantity Scanned" < SourceMDEProcess_PTT.Quantity then
            Error(QtyToCancelToHighErr);

        //es darf nur die zuletzt gescannte EAN storniert werden
        if SourceMDEProcess_PTT."Last Barcode Scanned" <> SourceMDEProcess_PTT.Barcode then
            Error(CantCancelErr);

        if not (SourceMDEProcess_PTT.Type in [SourceMDEProcess_PTT.Type::"Free Put-away",
                                              SourceMDEProcess_PTT.Type::"Free Take",
                                              SourceMDEProcess_PTT.Type::"Put-away from Receipt",
                                              SourceMDEProcess_PTT.Type::Picking,
                                              SourceMDEProcess_PTT.Type::Removal])
        then
            Error(CancelNotImplementedErr);

        SourceMDEProcess_PTT.TestField("Bin Code", SourceMDEProcess_PTT."Last Bin Scanned")
    end;


    procedure CheckMDEProcessContainer(var MDEProcess_PTT: Record "BET FN MDE Process" temporary)
    var
        ItemVariant_LT: Record "Item Variant";
        Bin_LT: Record Bin;
        Location_LT: Record Location;
    begin
        MDEProcess_PTT.TestField("Location Code");
        MDEProcess_PTT.TestField("Bin Code");
        MDEProcess_PTT.TestField(Quantity);
        MDEProcess_PTT.TestField("Item No.");
        MDEProcess_PTT.TestField("Variant Code");

        ItemVariant_LT.Get(MDEProcess_PTT."Item No.", MDEProcess_PTT."Variant Code");
        Location_LT.Get(MDEProcess_PTT."Location Code");
        Bin_LT.Get(MDEProcess_PTT."Location Code", MDEProcess_PTT."Bin Code");
    end;

    #endregion Checkl Scan
}

