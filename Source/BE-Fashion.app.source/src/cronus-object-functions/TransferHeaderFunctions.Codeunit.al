codeunit 5079405 "Transfer Header Functions"
{
    // beterna USC 01.02.2018 - Objekt angelegt
    //                            - Auslagerung aus T5744
    //                              BEDAV CZ 22.04.15 Geschäftsbuchungsgruppe
    //                              BEDAV SF 30.05.16 Source Felder auf Köpfe
    //                            - Auslagerung aus T5746
    //                              BEDAV CZ 22.04.15 Geschäftsbuchungsgruppe
    //                              BEDAV SF 30.05.16 Source Felder auf Köpfe
    // 
    // beterna CLI 24.07.2019 - Code-Isolierung: FN-Code aus COD5704 und COD5705 ausgelagert
    //                            - BEDAV TJ 13.02.17 Innercompany Umlagerungen, die über VK- und EK-Rechnung gehen müssen
    // beterna CLI 02.08.2019 - Code-Isolierung: FN-Funktionen aus TAB5740 "Transfer Header" ausgelagert:
    //                                                   - GetLastScannInformation_FN
    //                                                   - GetCompletlyInventory_FN
    //                                                   - GetAvailableQuantityWithItemFilter_FN
    //                                                   - InsertTransferLineFromItemNo2_FN


    trigger OnRun()
    begin
    end;

    [Scope('OnPrem')]
    procedure CheckAndPostAsSalesShipment(var TransferHeader_PT: Record "Transfer Header")
    var
        InnercompanyPostingMgt_LC: Codeunit "Innercompany Posting Mgt.";
        PostAsSales_L: Boolean;
        Inbound_L: Boolean;
    begin
        // beterna CLI 24.07.19
        // Innercompany Umlagerung mit Rechnung/Gutschrift statt Umlagerungs-Artikelposten. Aus COD5704 Fkt. OnRun().
        // Ursprünglich: BEDAV TJ 13.02.17
        PostAsSales_L := InnercompanyPostingMgt_LC.IsSalesNeeded(TransferHeader_PT, Inbound_L, 0);   //0 = Shipment
        if PostAsSales_L then begin
            TransferHeader_PT.Validate("Post as Sales", PostAsSales_L);
            TransferHeader_PT.Modify();
            InnercompanyPostingMgt_LC.PostTransferAsInvoiceFromTransferDocument(TransferHeader_PT, Inbound_L, 0);   //0 = Shipment
        end;
    end;

    [Scope('OnPrem')]
    procedure CheckAndPostAsSalesReceipt(var TransferHeader_PT: Record "Transfer Header")
    var
        InnercompanyPostingMgt_LC: Codeunit "Innercompany Posting Mgt.";
        PostAsSales_L: Boolean;
        Inbound_L: Boolean;
    begin
        // beterna CLI 24.07.19
        // Innercompany Umlagerung mit Rechnung/Gutschrift statt Umlagerungs-Artikelposten. Aus COD5705 Fkt. OnRun().
        // Ursprünglich: BEDAV TJ 13.02.17
        PostAsSales_L := InnercompanyPostingMgt_LC.IsSalesNeeded(TransferHeader_PT, Inbound_L, 1);   //1 = Receipt
        if PostAsSales_L then begin
            TransferHeader_PT.Validate("Post as Sales", PostAsSales_L);
            TransferHeader_PT.Modify();
            InnercompanyPostingMgt_LC.PostTransferAsInvoiceFromTransferDocument(TransferHeader_PT, Inbound_L, 1);   //1 = Receipt
        end;
    end;

    [Scope('OnPrem')]
    procedure CheckPostItemShipment(var TransferShipmentHeader_PT: Record "Transfer Shipment Header"; var IsHandled_P: Boolean)
    var
        TransferHeader_LT: Record "Transfer Header";
    begin
        // beterna CLI 24.07.19
        // Bei Umlagerung mit Rechnung/Gutschrift darf keine Artikelbuchung erfolgen
        if TransferHeader_LT.Get(TransferShipmentHeader_PT."Transfer Order No.") then
            if TransferHeader_LT."Post as Sales" then
                IsHandled_P := true;
    end;

    [Scope('OnPrem')]
    procedure CheckPostItemReceipt(var TransferReceiptHeader_PT: Record "Transfer Receipt Header"; var IsHandled_P: Boolean)
    var
        TransferHeader_LT: Record "Transfer Header";
    begin
        // beterna CLI 24.07.19
        // Bei Umlagerung mit Rechnung/Gutschrift darf keine Artikelbuchung erfolgen
        if TransferHeader_LT.Get(TransferReceiptHeader_PT."Transfer Order No.") then
            if TransferHeader_LT."Post as Sales" then
                IsHandled_P := true;
    end;

    [Scope('OnPrem')]
    procedure CheckDirectTransferWithFN(TransferHeader_PT: Record "Transfer Header")
    var
        FashionSetup_LT: Record "Fashion Setup";
        DirectTransferErr: Label 'Direct Transfer must be posted using COD "TransferOrder-Without Transfer".';
    begin
        // beterna SKe 25.07.2019
        // Direkte Umlagerung darf nicht über COD 5704/5705 gebucht werden, wenn über FN-Funktionalität gebucht werden soll
        // Stattdessen muss COD "TransferOrder-Without Transfer" verwendet werden
        if not TransferHeader_PT."Direct Transfer" then
            exit;

        FashionSetup_LT.Get();
        if FashionSetup_LT."Post direct Transfer with FN" then
            Error(DirectTransferErr);
    end;

    [Scope('OnPrem')]
    procedure FillFNFieldsOnInitRecord(var TransferHeader_PT: Record "Transfer Header")
    var
        FashionSetup_LT: Record "Fashion Setup";
        FashionSetupMgt_LC: Codeunit "Fashion Setup Mgt.";
    begin
        // beterna SKe 26.07.2019
        // FN Felder füllen bei InitRecord() auf Transfer Header
        with TransferHeader_PT do begin
            // Erstellt durch
            "Creation From User" := UserId();
            "Creation Date" := WorkDate();
            "Creation Time" := Time();

            // Geschäftsbuchungsgruppe Umlagerung
            FashionSetupMgt_LC.GetFashionSetup(FashionSetup_LT);
            "Gen. Bus. Posting Group" := FashionSetup_LT."Gen. Bus. Posting Group Tr."; // BEDAV CZ 22.04.15

        end;
    end;

    [Scope('OnPrem')]
    procedure CheckDirectTransfer(var TransferHeader_PT: Record "Transfer Header")
    var
        FashionSetup_LT: Record "Fashion Setup";
        Location_LT: Record Location;
    begin
        // "Direkte Umlagerung" automatisch setzen, wenn kein Transitlagerort angegeben ist
        if (TransferHeader_PT."Transfer-from Code" = '') or (TransferHeader_PT."Transfer-to Code" = '') then
            exit;

        if TransferHeader_PT."In-Transit Code" <> '' then
            exit;

        //Prüfe Bedingungen für Direct Transfer
        Location_LT.Get(TransferHeader_PT."Transfer-from Code");
        if Location_LT."Require Pick" or Location_LT."Require Shipment" then
            exit;
        Location_LT.Get(TransferHeader_PT."Transfer-to Code");
        if Location_LT."Require Put-away" or Location_LT."Require Receive" then
            exit;

        FashionSetup_LT.Get();
        if FashionSetup_LT."Post direct Transfer with FN" then
            TransferHeader_PT.Validate("Direct Transfer", true);
    end;

    [Scope('OnPrem')]
    procedure DisableDirectTransfer(var TransferHeader_PT: Record "Transfer Header")
    begin
        // beterna SKe 25.07.2019
        // "Direkte Umlagerung" deaktivieren, wenn ein Transitlagerort angegeben ist
        if TransferHeader_PT."In-Transit Code" <> '' then
            TransferHeader_PT.Validate("Direct Transfer", false);
    end;

    [Scope('OnPrem')]
    procedure UpdateGenBusPostingGroupInLines(var TransferLine_PT: Record "Transfer Line"; TransferHeader_PT: Record "Transfer Header"; FieldID_P: Integer)
    begin
        // beterna SKe 26.07.2019
        // Geschäftsbuchungsgruppe auf Zeilen aktualisieren
        // Ursprünglich: BEDAV CZ 22.04.15
        with TransferHeader_PT do
            case FieldID_P of
                FieldNo("Gen. Bus. Posting Group"):
                    TransferLine_PT.Validate("Gen. Bus. Posting Group", TransferHeader_PT."Gen. Bus. Posting Group");
            end;
    end;

    [Scope('OnPrem')]
    procedure CopyFromTransHeaderToTransShipHeader(var TransferShipmentHeader_PT: Record "Transfer Shipment Header"; TransferHeader_PT: Record "Transfer Header")
    begin
        // beterna USC 01.02.2018
        // FN Feldübertragungen auf Geb. Umlag.-Ausgang
        // beterna USC 28.11.17 TransferHeader ergänzt (#1041)
        with TransferShipmentHeader_PT do begin
            "Gen. Bus. Posting Group" := TransferHeader_PT."Gen. Bus. Posting Group";  // BEDAV CZ 22.04.15
                                                                                       // BEDAV SF 30.05.16...
            "Source Type" := TransferHeader_PT."Source Type";
            "Source Subtype" := TransferHeader_PT."Source Subtype";
            "Source No." := TransferHeader_PT."Source No.";
            // ...BEDAV SF 30.05.16
        end;
    end;

    [Scope('OnPrem')]
    procedure CopyFromTransHeaderToTransRecHeader(var TransferReceiptHeader_PT: Record "Transfer Receipt Header"; TransferHeader_PT: Record "Transfer Header")
    begin
        // beterna USC 01.02.2018
        // FN Feldübertragungen auf Geb. Umlag.-Eingang
        with TransferReceiptHeader_PT do begin
            "Gen. Bus. Posting Group" := TransferHeader_PT."Gen. Bus. Posting Group";  // BEDAV CZ 22.04.15
                                                                                       //BEDAV SF 30.05.16...
            "Source Type" := TransferHeader_PT."Source Type";
            "Source Subtype" := TransferHeader_PT."Source Subtype";
            "Source No." := TransferHeader_PT."Source No.";
            //...BEDAV SF 30.05.16
        end;
    end;

    [Scope('OnPrem')]
    procedure GetLastScannInformation_FN(TransferHeader_PT: Record "Transfer Header"; EAN_P: Code[20]; var LastScanItemNo_P: Code[20]; var LastScanItemDescription_P: Text[50]; var LastScanSize_P: Code[10]; var LastScanColour_P: Code[35]; var LastScanColourText_P: Text[50]; var LastEAN_P: Code[20]; var QtyScannedLastSKU_P: Decimal; var QtyTotalScanned_P: Decimal)
    var
        EAN_LT: Record EAN;
        ColoursAssigned_LT: Record "Colours Assigned";
        TransferLine_LT: Record "Transfer Line";
        IdentCard_LT: Record "Ident Card";
        BarcodeScanMgt_LC: Codeunit "Barcode Scan Mgt.";
        ItemNo_L: Code[20];
        VariantCode_L: Code[10];
        SourceTable_L: Integer;
    begin
        // beterna CLI 02.08.2019 aus TAB5740 Transfer Header
        // Aufruf in Transfer Belegen wo gescannt werden kann
        // BEDAV USC 27.10.15 LastScanColour_P Code10 => Code35
        // beterna DAN 28.09.17..
        SourceTable_L := BarcodeScanMgt_LC.CheckBarcode(EAN_P, ItemNo_L, VariantCode_L);
        if SourceTable_L = 0 then
            exit;

        case SourceTable_L of
            Database::EAN:
                begin
                    EAN_LT.Get(EAN_P);
                    LastScanItemNo_P := EAN_LT."Item No.";
                    LastScanItemDescription_P := EAN_LT.Description;
                    LastScanSize_P := EAN_LT.Size;
                    LastScanColour_P := EAN_LT."Colour Code";  // BEDAV USC 26.10.15 anstatt "Vendor Colour"
                    LastEAN_P := EAN_LT.Code;
                end;
            Database::"Ident Card":
                begin
                    IdentCard_LT.Get(EAN_P);
                    LastScanItemNo_P := IdentCard_LT."Item No.";
                    LastScanItemDescription_P := IdentCard_LT.Description;
                    LastScanSize_P := IdentCard_LT.Size;
                    LastScanColour_P := IdentCard_LT.Colour;  // BEDAV USC 26.10.15 anstatt "Vendor Colour"
                    LastEAN_P := IdentCard_LT."No.";
                end;
        end;

        //ColoursAssigned_LT.GET(EAN_LT."Item No.",EAN_LT."Colour Code");  // BEDAV USC 26.10.15 anstatt "Vendor Colour"
        ColoursAssigned_LT.Get(LastScanItemNo_P, LastScanColour_P);
        // ..beterna DAN 28.09.17
        LastScanColourText_P := ColoursAssigned_LT."Colour Description";

        TransferLine_LT.Reset();
        TransferLine_LT.SetRange("Document No.", TransferHeader_PT."No.");
        TransferLine_LT.SetRange("EAN-Code", EAN_LT.Code);
        TransferLine_LT.CalcSums(Quantity);
        QtyScannedLastSKU_P := TransferLine_LT.Quantity;

        TransferLine_LT.SetRange("EAN-Code");
        TransferLine_LT.CalcSums(Quantity);
        QtyTotalScanned_P := TransferLine_LT.Quantity;
    end;

    [Scope('OnPrem')]
    procedure GetCompletlyInventory_FN(TransferHeader_PT: Record "Transfer Header"; Confirm_P: Boolean)
    var
        TransferLine_LT: Record "Transfer Line";
        Item_LT: Record Item;
        InventoryPerLocation_LQ: Query "Inventory per Location";
        NextLineNo_L: Integer;
        Window_L: Dialog;
        LinesAreAlreadyExistingErr: Label 'Lines are already existing.';
        CalculateInventoryLbl: Label 'Calculate Inventory';
        PasteCompleteInventoryToTransferOrderQst: Label 'Do you want to paste the complete inventory of the location %1 to a transfer order? \ Continue.', Comment = '%1';
        CancelledByUserErr: Label 'Canceled by User.';
        FinishedMsg: Label 'Finished.';
    begin
        // beterna CLI 02.08.2019 aus TAB5740 Transfer Header
        // BEDAV SF 27.04.15
        TransferHeader_PT.TestField("Transfer-from Code");

        TransferLine_LT.Reset();
        TransferLine_LT.SetRange("Document No.", TransferHeader_PT."No.");
        if not TransferLine_LT.IsEmpty() then
            Error(LinesAreAlreadyExistingErr);

        if Confirm_P then
            if not Confirm(PasteCompleteInventoryToTransferOrderQst, true, TransferHeader_PT."Transfer-from Code") then
                Error(CancelledByUserErr);
        Clear(InventoryPerLocation_LQ);
        // beterna CLI 20.05.20 #1238...
        // statt:
        // InventoryPerLocation_LQ.SETRANGE(Location_Filter,TransferHeader_PT."Transfer-from Code");
        // InventoryPerLocation_LQ.SETRANGE(Type_Filter,Item_LT.Type::Inventory);  // beterna CLI 12.11.2018 #1238
        InventoryPerLocation_LQ.SETFILTER(LocationCode,TransferHeader_PT."Transfer-from Code");
        InventoryPerLocation_LQ.SETRANGE(Type,Item_LT.Type::Inventory);
        // ...beterna CLI 20.05.20
        InventoryPerLocation_LQ.Open();
        NextLineNo_L := 10000;

        if GuiAllowed() then
            Window_L.Open(CalculateInventoryLbl);

        while InventoryPerLocation_LQ.Read() do begin
            if InventoryPerLocation_LQ.InventoryQty_Sum > 0 then begin
                TransferLine_LT.Init();
                TransferLine_LT."Document No." := TransferHeader_PT."No.";
                TransferLine_LT."Line No." := NextLineNo_L;
                TransferLine_LT.Validate("Item No.", InventoryPerLocation_LQ.ItemNo);
                TransferLine_LT.Validate("Variant Code", InventoryPerLocation_LQ.VariantCode);
                TransferLine_LT.Validate(Quantity, InventoryPerLocation_LQ.InventoryQty_Sum);
                TransferLine_LT.Insert(true);
            end;

            NextLineNo_L += 10000;
        end;

        if GuiAllowed() then
            Window_L.Close();

        if Confirm_P then
            Message(FinishedMsg);
    end;

    [Scope('OnPrem')]
    procedure GetAvailableQuantityWithItemFilter_FN(TransferHeader_PT: Record "Transfer Header")
    var
        TransferLine_LT: Record "Transfer Line";
        Item_LT: Record Item;
        ItemVariant_LT: Record "Item Variant";
        SetItemFilter_LR: Report "Set Item Filter";
        AvailabilityCalcMgt_LC: Codeunit "Availability Calc. Mgt.";
        DialogMgt_LC: Codeunit "Dialog Mgt.";
        AvailQty_L: Decimal;
        NextLineNo_L: Integer;
        LinesExistErr: Label 'There are already lines existing.';
        CalculateInventoryLbl: Label 'Calculate Inventory';
        PasteInventoryIntoTransferOrderQst: Label 'Do you want to paste the complete inventory of the location %1 into a transfer order? \ Continue.', Comment = '%1';
        CancelledByUserErr: Label 'Canceled by User.';
        FinishedMsg: Label 'Finished.';
        EnterMinOneFilterErr: Label 'Please, give minimum one Filter.';
    begin
        // beterna CLI 02.08.2019 aus TAB5740 Transfer Header
        // BEDAV SF 27.04.15
        TransferHeader_PT.TestField("Transfer-from Code");

        TransferLine_LT.Reset();
        TransferLine_LT.SetRange("Document No.", TransferHeader_PT."No.");
        if not TransferLine_LT.IsEmpty() then
            Error(LinesExistErr);

        if not Confirm(PasteInventoryIntoTransferOrderQst, true, TransferHeader_PT."Transfer-from Code") then
            Error(CancelledByUserErr);

        NextLineNo_L := 10000;

        Clear(SetItemFilter_LR);
        SetItemFilter_LR.RunModal();
        SetItemFilter_LR.GetItemFilters(Item_LT);
        if Item_LT.GetFilters() = '' then
            Error(EnterMinOneFilterErr);

        Item_LT.FindSet();

        Clear(DialogMgt_LC);
        DialogMgt_LC.OpenDialog(Item_LT.Count(), CalculateInventoryLbl);
        repeat
            DialogMgt_LC.UpdateDialog(50);
            ItemVariant_LT.Reset();
            ItemVariant_LT.SetRange("Item No.", Item_LT."No.");
            if ItemVariant_LT.FindSet() then
                repeat
                    Clear(AvailabilityCalcMgt_LC);
                    AvailQty_L := AvailabilityCalcMgt_LC.GetVariantAvailability(ItemVariant_LT, WorkDate(), TransferHeader_PT."Transfer-from Code");
                    if AvailQty_L > 0 then begin
                        TransferLine_LT.Init();
                        TransferLine_LT."Document No." := TransferHeader_PT."No.";
                        TransferLine_LT."Line No." := NextLineNo_L;
                        TransferLine_LT.Validate("Item No.", ItemVariant_LT."Item No.");
                        TransferLine_LT.Validate("Variant Code", ItemVariant_LT.Code);
                        TransferLine_LT.Validate(Quantity, AvailQty_L);
                        TransferLine_LT.Insert(true);

                        NextLineNo_L += 10000;
                    end;
                until ItemVariant_LT.Next() = 0;
        until Item_LT.Next() = 0;
        DialogMgt_LC.CloseDialog();

        Message(FinishedMsg);
    end;

    [Scope('OnPrem')]
    procedure InsertTransferLineFromItemNo2_FN(var ItemNo_P: Code[20]; TransferHeader_PT: Record "Transfer Header"; OpenMatrix_P: Boolean)
    var
        TransferLine_LT: Record "Transfer Line";
        Item_LT: Record Item;
        TransferLineFunctions_LC: Codeunit "Transfer Line Functions";
        TransferLineMatrix_LP: Page "Transfer Line Matrix";
        NextLineNo_L: Integer;
    begin
        // beterna CLI 02.08.2019 aus TAB5740 Transfer Header
        // BEDAV SF 27.04.15
        if ItemNo_P = '' then
            exit;

        TransferHeader_PT.TestField(Status, TransferHeader_PT.Status::Open);

        Item_LT.Reset();
        Item_LT.SetCurrentKey("No. 2");
        Item_LT.SetRange("No. 2", ItemNo_P);

        if Item_LT.IsEmpty() then
            if not Item_LT.Get(ItemNo_P) then
                exit
        else
            Item_LT.FindFirst();

        ItemNo_P := '';

        TransferLine_LT.Reset();

        TransferLine_LT.SetCurrentKey("Document No.", "Line No.");
        TransferLine_LT.SetRange("Document No.", TransferHeader_PT."No.");
        if TransferLine_LT.FindLast() then
            NextLineNo_L := TransferLine_LT."Line No." + 10000
        else
            NextLineNo_L := 10000;

        TransferLine_LT.Init();
        TransferLine_LT."Document No." := TransferHeader_PT."No.";
        TransferLine_LT."Line No." := NextLineNo_L;
        TransferLine_LT.Insert(true);

        TransferLine_LT.Validate("Item No.", Item_LT."No.");
        // beterna CLI 02.08.19...
        // TransferLine_LT.GetSingleFashionAttributes_FN(TransferLine_LT);
        TransferLineFunctions_LC.GetSingleFashionAttributes_FN(TransferLine_LT);
        // ...beterna CLI 02.08.19
        TransferLine_LT.Modify();

        if OpenMatrix_P then begin
            Commit();
            TransferLineMatrix_LP.SetTransferLine(TransferLine_LT);
            TransferLineMatrix_LP.RunModal();
        end;
    end;

    procedure OnBeforeShouldDeleteOneTransferOrder_FN(var TransferLine: Record "Transfer Line"; var ShouldDelete: Boolean; var IsHandled: Boolean)
    var
        FashionSetup_LT: Record "Fashion Setup";
    begin
        FashionSetup_LT.Get();
        IsHandled := true;

        if TransferLine.Find('-') then
            repeat
                if FashionSetup_LT."Complete Transfer Order" then begin //BEterna TK #1143 28.05.18 BEGIN ergänzt
                    if (TransferLine."Quantity Shipped" <> TransferLine."Quantity Received") or
                       (TransferLine."Qty. Shipped (Base)" <> TransferLine."Qty. Received (Base)")
                    then begin
                        ShouldDelete := false;
                        exit;
                    end;
                end else //BEterna TK #1143 28.05.18 END ergänzt
                    if (TransferLine.Quantity <> TransferLine."Quantity Shipped") or
                       (TransferLine.Quantity <> TransferLine."Quantity Received") or
                       (TransferLine."Quantity (Base)" <> TransferLine."Qty. Shipped (Base)") or
                       (TransferLine."Quantity (Base)" <> TransferLine."Qty. Received (Base)") or
                       (TransferLine."Quantity Shipped" <> TransferLine."Quantity Received") or
                       (TransferLine."Qty. Shipped (Base)" <> TransferLine."Qty. Received (Base)")
                    then begin
                        ShouldDelete := false;
                        exit;
                    end;
            until TransferLine.Next() = 0;

        ShouldDelete := true;
    end;
}

