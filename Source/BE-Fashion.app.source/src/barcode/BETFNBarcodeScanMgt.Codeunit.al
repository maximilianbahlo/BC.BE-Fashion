/// <summary>
/// [barcode]
/// Modules: 
/// </summary>
codeunit 5079472 "BET FN Barcode Scan Mgt"
{
    // BEDAV USC 11.06.13 Funktion InsertPriceMgtDetailLineFromScanfield übernommen
    // BEDAV USC 17.07.14 alle Find()-Aufrufe korrigiert
    // BEDAV USC 16.03.15 Fkt. InsertEANFromBarcodeToItemJournalLine
    // BEDAV SF 29.03.15  FKT. InsertEANFromBarcodeToINVRecording
    // BEDAV SF 20.05.16 new fkt. GenerateEANBarcodeFromString,GenerateDocumentBarcodeFromString Allgmeine Fkt.
    // beterna DAN 27.09.17 #1011 Erweiterung Scanfunktionalität um Identnummern
    // beterna DAN 29.09.17 #1011 Beschränkung auf bestimmte Belege für Scan im Einkauf aufgehoben
    // beterna KWE 08.05.19 - Code-Isolierung: Barcode-Generierung ersetzt
    // beterna CLI 23.05.19 Upgrade BC140RTM: - Variablen auf neue Objekt-IDs gesetzt


    trigger OnRun()
    begin
    end;

    var
        OpenMatrix_G: Boolean;

    [Scope('OnPrem')]
    procedure InsertEANFromBarcodeToSalesLine(var Barcode_P: Code[20]; SalesHeader_PT: Record "Sales Header"; IsCancel_P: Boolean; ReturnReason_P: Code[10])
    var
        SalesLine_LT: Record "Sales Line";
        IdentCard_LT: Record "BET FN Identification Card";
        IdentNoMgt_LC: Codeunit "BET FN Identification No Mgt";
        SlsLineMatrix_LP: Page "BET FN Sales Line Matrix 2";
        SourceTable_L: Integer;
        ItemNo_L: Code[20];
        VariantCode_L: Code[10];
        NextLineNo_L: Integer;
        CancellationNotPossibleErr: Label 'Cancelation not possible.';
        NoMasterDataFoundErr: Label 'No master data found for barcode %1.', Comment = '%1';
    begin
        SalesHeader_PT.TestStatusOpen();

        // beterna DAN 27.09.17..
        SourceTable_L := CheckBarcode(Barcode_P, ItemNo_L, VariantCode_L);
        if SourceTable_L = 0 then
            Error(NoMasterDataFoundErr, Barcode_P);
        //EAN_LT.Get(Barcode_P);
        // ..beterna DAN 27.09.17

        SalesLine_LT.Reset();
        SalesLine_LT.SetRange("Document Type", SalesHeader_PT."Document Type");
        SalesLine_LT.SetRange("Document No.", SalesHeader_PT."No.");
        // beterna DAN 27.09.17..
        SalesLine_LT.SetRange(Type, SalesLine_LT.Type::Item);
        SalesLine_LT.SetRange("No.", ItemNo_L);
        SalesLine_LT.SetRange("Variant Code", VariantCode_L);
        //SalesLine_LT.SetRange("EAN-Code",EAN_LT.Code);
        // ..beterna DAN 27.09.17
        SalesLine_LT.SetRange("Return Reason Code", ReturnReason_P);

        case SalesHeader_PT."Document Type" of
            SalesHeader_PT."Document Type"::Invoice:
                begin
                    SalesLine_LT.SetRange("Shipment No.", '');
                    SalesLine_LT.SetRange("Shipment Line No.", 0);
                end;
            SalesHeader_PT."Document Type"::"Credit Memo":
                begin
                    SalesLine_LT.SetRange("Return Receipt No.", '');
                    SalesLine_LT.SetRange("Return Receipt Line No.", 0);
                end;
        end;

        SalesLine_LT.LockTable();
        if SalesLine_LT.Find('-') then begin
            if not IsCancel_P then begin
                if not OpenMatrix_G then
                    SalesLine_LT.Validate(Quantity, SalesLine_LT.Quantity + 1);
            end else begin
                // beterna DAN 27.09.17..
                if (SourceTable_L = Database::"BET FN Identification Card") then begin
                    IdentCard_LT.Get(Barcode_P);
                    IdentNoMgt_LC.ReduceReservationEntry(SalesLine_LT, IdentCard_LT);
                end;
                // ..beterna DAN 27.09.17
                if SalesLine_LT.Quantity > 0 then
                    SalesLine_LT.Validate(Quantity, SalesLine_LT.Quantity - 1)
                else
                    Error(CancellationNotPossibleErr);
            end;
            SalesLine_LT.Modify();

            if SalesLine_LT.Quantity = 0 then
                SalesLine_LT.Delete(true);

            if (SalesLine_LT."No." <> '') and OpenMatrix_G then begin
                Commit();
                IF SlsLineMatrix_LP.SetSalesLine(SalesLine_LT, false, true) THEN
                    SlsLineMatrix_LP.RunModal();
            end;
        end else begin
            if IsCancel_P then
                Error(CancellationNotPossibleErr);

            SalesLine_LT.Reset();
            SalesLine_LT.SetRange("Document Type", SalesHeader_PT."Document Type");
            SalesLine_LT.SetRange("Document No.", SalesHeader_PT."No.");
            SalesLine_LT.LockTable();
            if SalesLine_LT.Find('+') then
                NextLineNo_L := SalesLine_LT."Line No." + 10000
            else
                NextLineNo_L := 10000;

            SalesLine_LT.Init();
            SalesLine_LT."Document Type" := SalesHeader_PT."Document Type";
            SalesLine_LT."Document No." := SalesHeader_PT."No.";
            SalesLine_LT."Line No." := NextLineNo_L;

            SalesLine_LT.Validate(Type, SalesLine_LT.Type::Item);
            // beterna DAN 27.09.17..
            SalesLine_LT.Validate("No.", ItemNo_L);
            SalesLine_LT.Validate("Variant Code", VariantCode_L);
            if SourceTable_L = Database::"BET FN EAN" then
                SalesLine_LT."BET FN EAN Code" := Barcode_P;
            //SalesLine_LT.Validate("EAN-Code",EAN_LT.Code);
            // ..beterna DAN 27.09.17
            if not OpenMatrix_G then
                SalesLine_LT.Validate(Quantity, 1);

            if ReturnReason_P <> '' then
                SalesLine_LT.Validate("Return Reason Code", ReturnReason_P);
            SalesLine_LT.Insert(true);

            if OpenMatrix_G then begin
                Commit();
                IF SlsLineMatrix_LP.SetSalesLine(SalesLine_LT, false, true) then
                    SlsLineMatrix_LP.RunModal();
            end;
        end;

        // beterna DAN 27.09.17..
        if not OpenMatrix_G and (SourceTable_L = Database::"BET FN Identification Card") then begin
            if (SalesLine_LT.Quantity <> 0) and not IsCancel_P then begin
                IdentCard_LT.Get(Barcode_P);
                IdentNoMgt_LC.InsertReservationEntry(SalesLine_LT, IdentCard_LT, 1);
            end;
        end;
        // ..beterna DAN 27.09.17

        Barcode_P := '';
    end;

    [Scope('OnPrem')]
    procedure InsertSalesLineFromScanfield(var Barcode_P: Code[20]; SalesHeader_PT: Record "Sales Header"; IsCancel_P: Boolean; ReturnReason_P: Code[10])
    begin
        if Barcode_P = '' then
            exit;

        SalesHeader_PT.TestStatusOpen();

        InsertEANFromBarcodeToSalesLine(Barcode_P, SalesHeader_PT, IsCancel_P, ReturnReason_P);
    end;

    [Scope('OnPrem')]
    procedure InsertEANFromBarcodeToTransLine(var Barcode_P: Code[20]; TransferHeader_PT: Record "Transfer Header"; IsCancel_P: Boolean)
    var
        TransferLine_LT: Record "Transfer Line";
        IdentCard_LT: Record "BET FN Identification Card";
        IdentNoMgt_LC: Codeunit "BET FN Identification No Mgt";
        NextLineNo_L: Integer;
        SourceTable_L: Integer;
        ItemNo_L: Code[20];
        VariantCode_L: Code[10];
        NoMasterDataFoundErr: Label 'No master data found for barcode %1.', Comment = '%1';
        CancellationNotPossibleErr: Label 'Cancelation not possible.';
    begin
        TransferHeader_PT.TestField(Status, TransferHeader_PT.Status::Open);

        // beterna DAN 27.09.17..
        SourceTable_L := CheckBarcode(Barcode_P, ItemNo_L, VariantCode_L);
        if SourceTable_L = 0 then
            Error(NoMasterDataFoundErr, Barcode_P);
        //EAN_LT.Get(Barcode_P);
        // ..beterna DAN 27.09.17

        TransferLine_LT.Reset();
        TransferLine_LT.SetRange("Document No.", TransferHeader_PT."No.");
        // beterna DAN 27.09.17..
        TransferLine_LT.SetRange("Item No.", ItemNo_L);
        TransferLine_LT.SetRange("Variant Code", VariantCode_L);
        //TransferLine_LT.SetRange("EAN-Code",EAN_LT.Code);
        // ..beterna DAN 27.09.17
        TransferLine_LT.LockTable();
        if TransferLine_LT.Find('-') then begin
            if not IsCancel_P then begin
                TransferLine_LT.Validate(Quantity, TransferLine_LT.Quantity + 1);
            end else begin
                // beterna DAN 27.09.17..
                if (SourceTable_L = Database::"BET FN Identification Card") then begin
                    IdentCard_LT.Get(Barcode_P);
                    IdentNoMgt_LC.ReduceReservationEntry(TransferLine_LT, IdentCard_LT);
                end;
                // ..beterna DAN 27.09.17
                if TransferLine_LT.Quantity > 0 then
                    TransferLine_LT.Validate(Quantity, TransferLine_LT.Quantity - 1)
                else
                    Error(CancellationNotPossibleErr);
            end;
            TransferLine_LT.Modify();

            if TransferLine_LT.Quantity = 0 then
                TransferLine_LT.Delete(true);
        end else begin
            if IsCancel_P then
                Error(CancellationNotPossibleErr);

            TransferLine_LT.Reset();
            TransferLine_LT.SetRange("Document No.", TransferHeader_PT."No.");
            TransferLine_LT.LockTable();
            if TransferLine_LT.Find('+') then
                NextLineNo_L := TransferLine_LT."Line No." + 10000
            else
                NextLineNo_L := 10000;

            TransferLine_LT.Init();
            TransferLine_LT."Document No." := TransferHeader_PT."No.";
            TransferLine_LT."Line No." := NextLineNo_L;
            TransferLine_LT.Insert(true);

            // beterna DAN 27.09.17..
            TransferLine_LT.Validate("Item No.", ItemNo_L);
            TransferLine_LT.Validate("Variant Code", VariantCode_L);
            if SourceTable_L = Database::"BET FN EAN" then
                TransferLine_LT."BET FN EAN Code" := Barcode_P;
            //TransferLine_LT.Validate("EAN-Code",EAN_LT.Code);
            // ..beterna DAN 27.09.17
            TransferLine_LT.Validate(Quantity, 1);
            TransferLine_LT.Modify();
        end;

        // beterna DAN 27.09.17..
        if SourceTable_L = Database::"BET FN Identification Card" then begin
            if (TransferLine_LT.Quantity <> 0) and not IsCancel_P then begin
                IdentCard_LT.Get(Barcode_P);
                IdentNoMgt_LC.InsertReservationEntry(TransferLine_LT, IdentCard_LT, 1);
            end;
        end;
        // ..beterna DAN 27.09.17

        Barcode_P := '';
    end;

    [Scope('OnPrem')]
    procedure InsertTransLineFromScanfield(var Barcode_P: Code[20]; TransferHeader_PT: Record "Transfer Header"; IsCancel_P: Boolean)
    begin
        // beterna DAN 27.09.17..
        if Barcode_P = '' then
            exit;
        // ..beterna DAN 27.09.17

        TransferHeader_PT.TestField(Status, TransferHeader_PT.Status::Open);

        InsertEANFromBarcodeToTransLine(Barcode_P, TransferHeader_PT, IsCancel_P);
    end;

    [Scope('OnPrem')]
    procedure InsertEANFromBarcodeToPurch(var Barcode_P: Code[20]; PurchHeader_PT: Record "Purchase Header"; IsCancel_P: Boolean; ReturnReason_P: Code[10])
    var
        PurchaseLine_LT: Record "Purchase Line";
        IdentCard_LT: Record "BET FN Identification Card";
        IdentNoMgt_LC: Codeunit "BET FN Identification No Mgt";
        NextLineNo_L: Integer;
        SourceTable_L: Integer;
        ItemNo_L: Code[20];
        VariantCode_L: Code[10];
        CancellationNotPossibleErr: Label 'Cancelation not possible.';
        NoMasterDataFoundErr: Label 'No master data found for barcode %1.', Comment = '%1';
    begin
        PurchHeader_PT.TestStatusOpen();

        // beterna DAN 27.09.17..
        SourceTable_L := CheckBarcode(Barcode_P, ItemNo_L, VariantCode_L);
        if SourceTable_L = 0 then
            Error(NoMasterDataFoundErr, Barcode_P);
        //EAN_LT.Get(Barcode_P);
        // ..beterna DAN 27.09.17

        PurchaseLine_LT.Reset();
        PurchaseLine_LT.SetRange("Document Type", PurchHeader_PT."Document Type");
        PurchaseLine_LT.SetRange("Document No.", PurchHeader_PT."No.");
        // beterna DAN 27.09.17..
        PurchaseLine_LT.SetRange(Type, PurchaseLine_LT.Type::Item);
        PurchaseLine_LT.SetRange("No.", ItemNo_L);
        PurchaseLine_LT.SetRange("Variant Code", VariantCode_L);
        //PurchaseLine_LT.SetRange("EAN-Code",EAN_LT.Code);
        // ..beterna DAN 27.09.17
        PurchaseLine_LT.SetRange("Return Reason Code", ReturnReason_P);

        case PurchHeader_PT."Document Type" of
            PurchHeader_PT."Document Type"::Invoice:
                begin
                    PurchaseLine_LT.SetRange("Receipt No.", '');
                    PurchaseLine_LT.SetRange("Receipt Line No.", 0);
                end;
            PurchHeader_PT."Document Type"::"Credit Memo":
                begin
                    PurchaseLine_LT.SetRange("Return Shipment No.", '');
                    PurchaseLine_LT.SetRange("Return Shipment Line No.", 0);
                end;
        end;

        PurchaseLine_LT.LockTable();
        if PurchaseLine_LT.Find('-') then begin
            if not IsCancel_P then begin
                PurchaseLine_LT.Validate(Quantity, PurchaseLine_LT.Quantity + 1);
            end else begin
                // beterna DAN 27.09.17..
                if (SourceTable_L = Database::"BET FN Identification Card") then begin
                    IdentCard_LT.Get(Barcode_P);
                    IdentNoMgt_LC.ReduceReservationEntry(PurchaseLine_LT, IdentCard_LT);
                end;
                // ..beterna DAN 27.09.17
                if PurchaseLine_LT.Quantity > 0 then
                    PurchaseLine_LT.Validate(Quantity, PurchaseLine_LT.Quantity - 1)
                else
                    Error(CancellationNotPossibleErr);
            end;
            PurchaseLine_LT.Modify();

            if PurchaseLine_LT.Quantity = 0 then
                PurchaseLine_LT.Delete(true);
        end else begin
            if IsCancel_P then
                Error(CancellationNotPossibleErr);

            PurchaseLine_LT.Reset();
            PurchaseLine_LT.SetRange("Document Type", PurchHeader_PT."Document Type");
            PurchaseLine_LT.SetRange("Document No.", PurchHeader_PT."No.");
            PurchaseLine_LT.LockTable();
            if PurchaseLine_LT.Find('+') then
                NextLineNo_L := PurchaseLine_LT."Line No." + 10000
            else
                NextLineNo_L := 10000;

            PurchaseLine_LT.Init();
            PurchaseLine_LT."Document Type" := PurchHeader_PT."Document Type";
            PurchaseLine_LT."Document No." := PurchHeader_PT."No.";
            PurchaseLine_LT."Line No." := NextLineNo_L;
            PurchaseLine_LT.Insert(true);

            PurchaseLine_LT.Validate(Type, PurchaseLine_LT.Type::Item);
            // beterna DAN 27.09.17..
            PurchaseLine_LT.Validate("No.", ItemNo_L);
            PurchaseLine_LT.Validate("Variant Code", VariantCode_L);
            if SourceTable_L = Database::"BET FN EAN" then
                PurchaseLine_LT."BET FN EAN Code" := Barcode_P;
            //PurchaseLine_LT.Validate("EAN-Code",EAN_LT.Code);
            // ..beterna DAN 27.09.17
            PurchaseLine_LT.Validate(Quantity, 1);

            if ReturnReason_P <> '' then
                PurchaseLine_LT.Validate("Return Reason Code", ReturnReason_P);
            PurchaseLine_LT.Modify();
        end;

        // beterna DAN 27.09.17..
        if (SourceTable_L = Database::"BET FN Identification Card") then begin
            if (PurchaseLine_LT.Quantity <> 0) and not IsCancel_P then begin
                IdentCard_LT.Get(Barcode_P);
                IdentNoMgt_LC.InsertReservationEntry(PurchaseLine_LT, IdentCard_LT, 1);
            end;
        end;
        // ..beterna DAN 27.09.17

        Barcode_P := '';
    end;

    [Scope('OnPrem')]
    procedure InsertPurchLineFromScanfield(var Barcode_P: Code[20]; PurchHeader_PT: Record "Purchase Header"; IsCancel_P: Boolean; ReturnReason_P: Code[10])
    begin
        // beterna DAN 29.09.17 Beschränkung auf Belege aufgehoben..
        //if not (PurchHeader_PT."Document Type" IN [PurchHeader_PT."Document Type"::"Return Order",PurchHeader_PT."Document Type"::"Credit Memo"]) THEN
        //  exit;
        if Barcode_P = '' then
            exit;
        // ..beterna DAN 29.09.17

        PurchHeader_PT.TestStatusOpen();

        InsertEANFromBarcodeToPurch(Barcode_P, PurchHeader_PT, IsCancel_P, ReturnReason_P);
    end;

    [Scope('OnPrem')]
    procedure InsertPriceMgtDetailLineFromScanfield(var PriceManagement_PT: Record "BET FN Price Mgt Header"; var Barcode_P: Code[30])
    var
        EAN_LT: Record "BET FN EAN";
        PriceManagementLine_LT: Record "BET FN Price Mgt Line";
        PriceManagementLine2_LT: Record "BET FN Price Mgt Line";
        PriceManagementDetailLine_LT: Record "BET FN Price Mgt Detail Line";
        Item_LT: Record Item;
        CreatePriceManagementLines_LR: Report "BET FN Create Price Mgt Lns";
        PriceManagementMgt_LC: Codeunit "BET FN Price Mgt";
        EANCodeDoesNotExistErr: Label 'The EAN Code %1 does not exist.', Comment = '%1';
        ItemWithVariantAlreadyExistErr: Label 'The Item %1 with Variant %2 does already exist in document %3.', Comment = '%1, %2, %3';
    begin
        PriceManagement_PT.TestField(Status, PriceManagement_PT.Status::Open);

        case StrLen(Barcode_P) of
            StrLen(Barcode_P):
                begin

                    // Prüfe ob EAN-Code existiert
                    if not EAN_LT.Get(Barcode_P) then begin
                        Error(EANCodeDoesNotExistErr, Barcode_P);
                    end;

                    // Prüfe ob Artikel enthalten
                    PriceManagementLine_LT.Reset();
                    PriceManagementLine_LT.SetRange("Document No.", PriceManagement_PT."No.");
                    PriceManagementLine_LT.SetRange("Item No.", EAN_LT."Item No.");
                    if not PriceManagementLine_LT.FindFirst() then begin
                        Item_LT.Reset();
                        Item_LT.SetRange("No.", EAN_LT."Item No.");
                        Clear(CreatePriceManagementLines_LR);
                        PriceManagement_PT.SetRecFilter();
                        CreatePriceManagementLines_LR.SetTableView(PriceManagement_PT);
                        CreatePriceManagementLines_LR.SetTableView(Item_LT);
                        CreatePriceManagementLines_LR.UseRequestPage(false);
                        CreatePriceManagementLines_LR.HideDialog(true);
                        CreatePriceManagementLines_LR.RunModal();
                        CreatePriceManagementLines_LR.SetReductionLine(PriceManagementLine_LT);
                    end;

                    // Prüfe ob Variante enthalten
                    PriceManagementDetailLine_LT.Reset();
                    PriceManagementDetailLine_LT.SetRange("Document No.", PriceManagement_PT."No.");
                    PriceManagementDetailLine_LT.SetRange("Line No.", PriceManagementLine_LT."Line No.");
                    PriceManagementDetailLine_LT.SetRange("Item No.", EAN_LT."Item No.");
                    PriceManagementDetailLine_LT.SetRange("Variant Code", EAN_LT."Variant Code");
                    if PriceManagementDetailLine_LT.IsEmpty() then begin
                        Clear(PriceManagementMgt_LC);
                        PriceManagementMgt_LC.SetHideDialog(true);
                        Item_LT.Reset();
                        Item_LT.Get(EAN_LT."Item No.");
                        Item_LT.SetRange("Variant Filter", EAN_LT."Variant Code");
                        PriceManagementMgt_LC.InsertDetailLines(PriceManagementLine_LT, Item_LT);

                        if not PriceManagementLine_LT."Perform Reduction" then begin
                            PriceManagementLine2_LT.Get(PriceManagementLine_LT."Document No.", PriceManagementLine_LT."Line No.");
                            PriceManagementLine2_LT."Perform Reduction" := true;
                            PriceManagementLine2_LT.Modify();
                        end;

                    end else begin
                        Message(StrSubstNo(ItemWithVariantAlreadyExistErr, EAN_LT."Item No.", EAN_LT."Variant Code", PriceManagement_PT."No."));
                    end;
                end;
            else begin
                    
                end;
        end;

        Barcode_P := '';
    end;

    [Scope('OnPrem')]
    procedure InsertEANFromBarcodeToItemJournalLine(var Barcode_P: Code[20]; IsCancel_P: Boolean; LocationCode_P: Code[10]; PostingDate_P: Date; DocumentNo_P: Code[20]; EntryType_P: Integer; ItemJournalLine_PT: Record "Item Journal Line")
    var
        ItemJournalLine_LT: Record "Item Journal Line";
        IdentCard_LT: Record "BET FN Identification Card";
        IdentNoMgt_LC: Codeunit "BET FN Identification No Mgt";
        NextLineNo_L: Integer;
        SourceTable_L: Integer;
        ItemNo_L: Code[20];
        VariantCode_L: Code[10];
        CancellationNotPossibleErr: Label 'Cancelation not possible.';
        NoMasterDataFoundErr: Label 'No master data found for barcode %1.', Comment = '%1';
    begin
        // BEDAV USC 16.03.15
        // beterna DAN 27.09.17..
        SourceTable_L := CheckBarcode(Barcode_P, ItemNo_L, VariantCode_L);
        if SourceTable_L = 0 then
            Error(NoMasterDataFoundErr, Barcode_P);
        //EAN_LT.Get(Barcode_P);
        // ..beterna DAN 27.09.17

        ItemJournalLine_LT.Reset();
        ItemJournalLine_LT.SetRange("Journal Template Name", ItemJournalLine_PT."Journal Template Name");
        ItemJournalLine_LT.SetRange("Journal Batch Name", ItemJournalLine_PT."Journal Batch Name");
        // beterna DAN 27.09.17..
        ItemJournalLine_LT.SetRange("Item No.", ItemNo_L);
        ItemJournalLine_LT.SetRange("Variant Code", VariantCode_L);
        //ItemJournalLine_LT.SetRange("Item No.",EAN_LT."Item No.");
        //ItemJournalLine_LT.SetRange("Variant Code",EAN_LT."Variant Code");
        // ..beterna DAN 27.09.17
        ItemJournalLine_LT.SetRange("Posting Date", PostingDate_P);
        ItemJournalLine_LT.SetRange("Entry Type", EntryType_P);
        ItemJournalLine_LT.SetRange("Document No.", DocumentNo_P);
        ItemJournalLine_LT.SetRange("Location Code", LocationCode_P);

        ItemJournalLine_LT.LockTable();
        if ItemJournalLine_LT.Find('-') then begin
            if not IsCancel_P then begin
                ItemJournalLine_LT.Validate(Quantity, ItemJournalLine_LT.Quantity + 1);
            end else begin
                // beterna DAN 27.09.17..
                if (SourceTable_L = Database::"BET FN Identification Card") then begin
                    IdentCard_LT.Get(Barcode_P);
                    IdentNoMgt_LC.ReduceReservationEntry(ItemJournalLine_LT, IdentCard_LT);
                end;
                // ..beterna DAN 27.09.17
                if ItemJournalLine_LT.Quantity > 0 then
                    ItemJournalLine_LT.Validate(Quantity, ItemJournalLine_LT.Quantity - 1)
                else
                    Error(CancellationNotPossibleErr);
            end;
            ItemJournalLine_LT.Modify();

            if ItemJournalLine_LT.Quantity = 0 then
                ItemJournalLine_LT.Delete(true);
        end else begin
            if IsCancel_P then
                Error(CancellationNotPossibleErr);

            ItemJournalLine_LT.Reset();
            ItemJournalLine_LT.SetRange("Journal Template Name", ItemJournalLine_PT."Journal Template Name");
            ItemJournalLine_LT.SetRange("Journal Batch Name", ItemJournalLine_PT."Journal Batch Name");
            ItemJournalLine_LT.LockTable();
            if ItemJournalLine_LT.Find('+') then
                NextLineNo_L := ItemJournalLine_LT."Line No." + 10000
            else
                NextLineNo_L := 10000;

            ItemJournalLine_LT.Init();
            ItemJournalLine_LT."Journal Template Name" := ItemJournalLine_PT."Journal Template Name";
            ItemJournalLine_LT."Journal Batch Name" := ItemJournalLine_PT."Journal Batch Name";
            ItemJournalLine_LT."Line No." := NextLineNo_L;
            ItemJournalLine_LT.Insert(true);

            ItemJournalLine_LT.Validate("Document No.", DocumentNo_P);
            ItemJournalLine_LT.Validate("Posting Date", PostingDate_P);
            ItemJournalLine_LT.Validate("Entry Type", EntryType_P);
            // beterna DAN 27.09.17..
            ItemJournalLine_LT.Validate("Item No.", ItemNo_L);
            ItemJournalLine_LT.Validate("Variant Code", VariantCode_L);
            if SourceTable_L = Database::"BET FN EAN" then
                ItemJournalLine_LT."BET FN EAN Code" := Barcode_P;
            //ItemJournalLine_LT.Validate("Item No.",EAN_LT."Item No.");
            //ItemJournalLine_LT.Validate("Variant Code",EAN_LT."Variant Code");
            // ..beterna DAN 27.09.17
            //ItemJournalLine_LT.Validate("EAN-Code",EAN_LT.Code);
            ItemJournalLine_LT.Validate("Location Code", LocationCode_P);
            ItemJournalLine_LT.Validate(Quantity, 1);
            ItemJournalLine_LT.Modify();
        end;

        // beterna DAN 27.09.17..
        if SourceTable_L = Database::"BET FN Identification Card" then begin
            if (ItemJournalLine_LT.Quantity <> 0) and not IsCancel_P then begin
                IdentCard_LT.Get(Barcode_P);
                IdentNoMgt_LC.InsertReservationEntry(ItemJournalLine_LT, IdentCard_LT, 1);
            end;
        end;
        // ..beterna DAN 27.09.17

        Barcode_P := '';
    end;

    [Scope('OnPrem')]
    procedure SetOpenMatrix(OpenMatrix_P: Boolean)
    begin
        OpenMatrix_G := OpenMatrix_P;
    end;

    [Scope('OnPrem')]
    procedure InsertEANFromBarcodeToINVRecording(var Barcode_P: Code[20]; PhysInvtRecordingHeader_PT: Record "Phys. Invt. Record Header"; IsCancel_P: Boolean; ReturnReason_P: Code[10]; Factor_P: Integer)
    var
        PhysInvtRecordingLine_LT: Record "Phys. Invt. Record Line";
        UserSetup_LT: Record "User Setup";
        IdentCard_LT: Record "BET FN Identification Card";
        NextLineNo_L: Integer;
        SourceTable_L: Integer;
        ItemNo_L: Code[20];
        VariantCode_L: Code[10];
        CancellationNotPossibleErr: Label 'Cancelation not possible.';
        NoMasterDataFoundErr: Label 'No master data found for barcode %1.', Comment = '%1';
    begin
        //beterna DAN 07.11.17 Funktion für Identnummern und besseres Handling Storno überarbeitet

        //BEDAV SF 29.03.15
        PhysInvtRecordingHeader_PT.TestField(Status, PhysInvtRecordingHeader_PT.Status::Open);
        // beterna DAN 27.09.17..
        SourceTable_L := CheckBarcode(Barcode_P, ItemNo_L, VariantCode_L);
        if SourceTable_L = 0 then
            Error(NoMasterDataFoundErr, Barcode_P);
        if SourceTable_L = Database::"BET FN Identification Card" then
            IdentCard_LT.Get(Barcode_P);
        //EAN_LT.Get(Barcode_P);
        // ..beterna DAN 27.09.17

        if Factor_P <> 1 then begin
            UserSetup_LT.Get(UserId());
            //TODOUserSetup_LT.TestField("Inv. Change Scan Qty. allowed",TRUE);
        end;

        //Prüfung das nicht mehr stoniert als gescannt wird!
        PhysInvtRecordingLine_LT.Reset();
        PhysInvtRecordingLine_LT.SetRange("Order No.", PhysInvtRecordingHeader_PT."Order No.");
        PhysInvtRecordingLine_LT.SetRange("Recording No.", PhysInvtRecordingHeader_PT."Recording No.");
        PhysInvtRecordingLine_LT.SetRange("Item No.", ItemNo_L);
        PhysInvtRecordingLine_LT.SetRange("Variant Code", VariantCode_L);
        if SourceTable_L = Database::"BET FN Identification Card" then begin
            if IdentCard_LT."Ident Numbers Type" = IdentCard_LT."Ident Numbers Type"::"Single Ident" then
                PhysInvtRecordingLine_LT.SetRange("Serial No.", Barcode_P)
            else
                PhysInvtRecordingLine_LT.SetRange("Lot No.", Barcode_P);
        end;
        PhysInvtRecordingLine_LT.LockTable();
        if PhysInvtRecordingLine_LT.Find('-') then begin
            if not IsCancel_P then begin
                PhysInvtRecordingLine_LT.Validate(Quantity, PhysInvtRecordingLine_LT.Quantity + Factor_P);
            end else begin
                if PhysInvtRecordingLine_LT.Quantity >= Factor_P then
                    PhysInvtRecordingLine_LT.Validate(Quantity, PhysInvtRecordingLine_LT.Quantity - Factor_P)
                else
                    Error(CancellationNotPossibleErr);
            end;
            PhysInvtRecordingLine_LT.Modify();

            if PhysInvtRecordingLine_LT.Quantity = 0 then
                PhysInvtRecordingLine_LT.Delete(true);
        end else begin
            if IsCancel_P then
                Error(CancellationNotPossibleErr);

            PhysInvtRecordingLine_LT.Reset();
            PhysInvtRecordingLine_LT.SetRange("Order No.", PhysInvtRecordingHeader_PT."Order No.");
            PhysInvtRecordingLine_LT.SetRange("Recording No.", PhysInvtRecordingHeader_PT."Recording No.");
            if PhysInvtRecordingLine_LT.FindLast() then
                NextLineNo_L := PhysInvtRecordingLine_LT."Line No." + 10000
            else
                NextLineNo_L := 10000;

            PhysInvtRecordingLine_LT.Init();
            PhysInvtRecordingLine_LT."Order No." := PhysInvtRecordingHeader_PT."Order No.";
            PhysInvtRecordingLine_LT."Recording No." := PhysInvtRecordingHeader_PT."Recording No.";
            PhysInvtRecordingLine_LT."Line No." := NextLineNo_L;
            PhysInvtRecordingLine_LT.Validate("Item No.", ItemNo_L);
            PhysInvtRecordingLine_LT.Validate("Variant Code", VariantCode_L);
            if SourceTable_L = Database::"BET FN Identification Card" then begin
                if IdentCard_LT."Ident Numbers Type" = IdentCard_LT."Ident Numbers Type"::"Single Ident" then
                    PhysInvtRecordingLine_LT.Validate("Serial No.", Barcode_P)
                else
                    PhysInvtRecordingLine_LT.Validate("Lot No.", Barcode_P);
            end;

            if SourceTable_L = Database::"BET FN EAN" then
                PhysInvtRecordingLine_LT."BET FN EAN Code" := Barcode_P;

            PhysInvtRecordingLine_LT.Validate(Quantity, Factor_P);
            PhysInvtRecordingLine_LT.Insert(true);
        end;

        Barcode_P := '';
    end;

    [Scope('OnPrem')]
    procedure GenerateEANBarcodeFromString(var TempBlob_PC: Codeunit "Temp Blob"; Barcode_P: Code[20]; IncludeLabel_P: Boolean; Width_P: Integer; Height_P: Integer)
    var
        BarcodeManagement_LC: Codeunit "BET FN Barcode Mgt";
    begin
        //BEDAV SF 20.05.16 Ticket 681  //Allgemein gültige Funktion
        if Barcode_P <> '' then begin
            BarcodeManagement_LC.EncodeEAN13(Barcode_P, IncludeLabel_P, 5, TempBlob_PC);
        end
    end;

    [Scope('OnPrem')]
    procedure GenerateDocumentBarcodeFromString(var TempBlob_PC: Codeunit "Temp Blob"; Barcode_P: Code[20]; IncludeLabel_P: Boolean; Width_P: Integer; Height_P: Integer)
    var
        BarcodeManagement_LC: Codeunit "BET FN Barcode Mgt";
    begin
        //BEDAV SF 20.05.16 Ticket 681  //Allgemein gültige Funktion
        if Barcode_P <> '' then begin
            BarcodeManagement_LC.EncodeCode39(Barcode_P, IncludeLabel_P, 5, TempBlob_PC);
        end;
    end;

    [Scope('OnPrem')]
    procedure Generate128BarcodeFromStringToTempBlob(var TempBlob_PC: Codeunit "Temp Blob"; BarCodeString_P: Text; IncludeLabel_P: Boolean; Width_P: Integer; Height_P: Integer)
    var
        BarcodeManagement_LC: Codeunit "BET FN Barcode Mgt";
    begin
        if BarCodeString_P <> '' then begin
            BarcodeManagement_LC.EncodeCode128(BarCodeString_P, IncludeLabel_P, 5, TempBlob_PC);
        end;
    end;

    [Scope('OnPrem')]
    procedure CheckBarcode(Barcode_P: Code[20]; var ItemNo_P: Code[20]; var VariantCode_P: Code[10]): Integer
    var
        EAN_LT: Record "BET FN EAN";
        IdentCard_LT: Record "BET FN Identification Card";
    begin
        ItemNo_P := '';
        VariantCode_P := '';

        if Barcode_P = '' then
            exit(0);

        if EAN_LT.Get(Barcode_P) then begin
            ItemNo_P := EAN_LT."Item No.";
            VariantCode_P := EAN_LT."Variant Code";
            exit(Database::"BET FN EAN");
        end;

        if IdentCard_LT.Get(Barcode_P) then begin
            ItemNo_P := IdentCard_LT."Item No.";
            VariantCode_P := IdentCard_LT."Variant Code";
            exit(Database::"BET FN Identification Card");
        end;

        exit(0);
    end;

    [Scope('OnPrem')]
    procedure CreateBarcode_128b(SourceText_P: Text[30]) Barcode_R: Text[30]
    var
        i_L: Integer;
        CurrentChar_L: Char;
        StartChar_L: Char;
        StopChar_L: Char;
        ChecksumChartemp_L: Char;
        ChecksumChar_L: Char;
        Checksum_L: Integer;
        ChecksumVar_L: Integer;
    begin
        StartChar_L := 'š';
        StopChar_L := 'œ';
        Checksum_L := 104;

        while StrLen(SourceText_P) < 9 do
            SourceText_P := '0' + SourceText_P;

        for i_L := 1 to StrLen(SourceText_P) do begin
            CurrentChar_L := SourceText_P[i_L];
            Checksum_L := Checksum_L + (i_L * (CurrentChar_L - 32));
        end;
        ChecksumChartemp_L := Checksum_L mod 103;

        SourceText_P := ConvertStr(SourceText_P, ' ', '€');

        case true of
            ChecksumChartemp_L = 0:
                ChecksumChar_L := 176;
            (ChecksumChartemp_L > 0) and (ChecksumChartemp_L < 95):
                ChecksumChar_L := ChecksumChartemp_L + 32;
            (ChecksumChartemp_L >= 95) and (ChecksumChartemp_L <= 101):
                ChecksumChar_L := ChecksumChartemp_L + 105;
            (ChecksumChartemp_L = 102):
                ChecksumChar_L := 213;
            (ChecksumChartemp_L >= 103) and (ChecksumChartemp_L <= 106):
                ChecksumChar_L := ChecksumChartemp_L + 114;
        end;

        ChecksumVar_L := ChecksumChar_L;

        Barcode_R := StrSubstNo('%1%2%3%4', StartChar_L, SourceText_P, ChecksumChar_L, StopChar_L);
        exit(Barcode_R);
    end;

    [Scope('OnPrem')]
    procedure CreateBarcode2_128b(SourceText_P: Text[30]) Barcode_R: Text[30]
    var
        barcodevorb_L: Text[30];
    begin
        //Barcode := StrSubstNo('%1%2%3%4',StartChar,SourceText,ChecksumChar,StopChar);
        barcodevorb_L := SourceText_P;

        while StrLen(barcodevorb_L) < 13 do begin
            barcodevorb_L := '0' + barcodevorb_L;
        end;

        Barcode_R := barcodevorb_L;

        exit(Barcode_R);
    end;
}

