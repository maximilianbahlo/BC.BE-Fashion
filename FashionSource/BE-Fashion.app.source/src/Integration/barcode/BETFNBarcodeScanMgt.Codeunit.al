/// <summary>
/// [barcode]
/// Modules: 
/// </summary>
codeunit 5079472 "BET FN Barcode Scan Mgt"
{
    Access = Public;
    Permissions = tabledata "BET FN Identification Card" = r,
        tabledata "BET FN Price Mgt Detail Line" = r,
        tabledata "BET FN Price Mgt Line" = rm,
        tabledata "BET FN Whse. Receipt P. Header" = r,
        tabledata "Item" = r,
        tabledata "Item Identifier" = r,
        tabledata "Item Journal Line" = rmid,
        tabledata "Item Reference" = r,
        tabledata "Phys. Invt. Record Line" = rmid,
        tabledata "Purchase Line" = rmid,
        tabledata "Sales Line" = rmid,
        tabledata "Transfer Line" = rmid;

    var
        OpenMatrix_G: Boolean;
        MissingBarcodeScanSourceErr: Label 'The scan for barcode %1 was handled by an OnBeforeCheckBarcodeEx subscriber without returning a scan source. Update the subscriber to return BarcodeScanSource when setting IsHandled to true.', Comment = '%1 = Scanned barcode';

    procedure InsertEANFromBarcodeToSalesLine(var Barcode_P: Code[20]; SalesHeader_PT: Record "Sales Header"; IsCancel_P: Boolean; ReturnReason_P: Code[10])
    var
        SalesLine: Record "Sales Line";
    begin
        InsertEANFromBarcodeToSalesLine(Barcode_P, SalesHeader_PT, IsCancel_P, ReturnReason_P, SalesLine);
    end;

    /// <summary>Processes the scan and returns the affected sales line, including its key if deleted.</summary>
    /// <param name="Barcode_P">The scanned barcode, cleared after processing.</param>
    /// <param name="SalesHeader_PT">The sales document receiving the scan.</param>
    /// <param name="IsCancel_P">Whether to cancel a previous scan.</param>
    /// <param name="ReturnReason_P">The return reason for the sales line.</param>
    /// <param name="SalesLine_PT">The affected sales line.</param>
    procedure InsertEANFromBarcodeToSalesLine(var Barcode_P: Code[20]; SalesHeader_PT: Record "Sales Header"; IsCancel_P: Boolean; ReturnReason_P: Code[10]; var SalesLine_PT: Record "Sales Line")
    var
        IdentCard_LT: Record "BET FN Identification Card";
        IdentNoMgt_LC: Codeunit "BET FN Identification No Mgt";
        SlsLineMatrix_LP: Page "BET FN Sales Line Matrix 2";
        VariantCode_L: Code[10];
        ItemNo_L: Code[20];
        NextLineNo_L: Integer;
        BETFNBarcodeScanSource: Enum "BET FN Barcode Scan Source";
        CancellationNotPossibleErr: Label 'Cancelation not possible.';
        NoMasterDataFoundErr: Label 'No master data found for barcode %1.', Comment = '%1';
        IsHandled: Boolean;
    begin
        Clear(SalesLine_PT);
        SalesHeader_PT.TestStatusOpen();

        IsHandled := false;
        OnBeforeCheckBarcodeEx(Barcode_P, ItemNo_L, VariantCode_L, IsHandled, BETFNBarcodeScanSource);
        if IsHandled then
            if BETFNBarcodeScanSource = BETFNBarcodeScanSource::" " then
                Error(MissingBarcodeScanSourceErr, Barcode_P);
        if not IsHandled then
            OnBeforeCheckBarcode(Barcode_P, ItemNo_L, VariantCode_L, IsHandled);
        if not IsHandled then begin
            BETFNBarcodeScanSource := CheckBarcodeEx(Barcode_P, ItemNo_L, VariantCode_L);
            if BETFNBarcodeScanSource = BETFNBarcodeScanSource::" " then
                Error(NoMasterDataFoundErr, Barcode_P);
        end;

        SalesLine_PT.Reset();
        SalesLine_PT.SetCurrentKey("Document No.", Type, "No.");
        SalesLine_PT.SetRange("Document Type", SalesHeader_PT."Document Type");
        SalesLine_PT.SetRange("Document No.", SalesHeader_PT."No.");
        SalesLine_PT.SetRange(Type, SalesLine_PT.Type::Item);
        SalesLine_PT.SetRange("No.", ItemNo_L);
        SalesLine_PT.SetRange("Variant Code", VariantCode_L);
        SalesLine_PT.SetRange("Return Reason Code", ReturnReason_P);

        case SalesHeader_PT."Document Type" of
            SalesHeader_PT."Document Type"::Invoice:
                begin
                    SalesLine_PT.SetRange("Shipment No.", '');
                    SalesLine_PT.SetRange("Shipment Line No.", 0);
                end;
            SalesHeader_PT."Document Type"::"Credit Memo":
                begin
                    SalesLine_PT.SetRange("Return Receipt No.", '');
                    SalesLine_PT.SetRange("Return Receipt Line No.", 0);
                end;
        end;
        OnAfterFilterSalesLine(SalesLine_PT, SalesHeader_PT, Barcode_P, ItemNo_L, VariantCode_L, ReturnReason_P);
        SalesLine_PT.ReadIsolation(SalesLine_PT.ReadIsolation::UpdLock);

        if SalesLine_PT.FindFirst() then begin
            if not IsCancel_P then begin
                if not OpenMatrix_G then
                    SalesLine_PT.Validate(Quantity, SalesLine_PT.Quantity + 1);
            end else begin
                if (BETFNBarcodeScanSource = BETFNBarcodeScanSource::"Identification Card") then begin
                    IdentCard_LT.Get(Barcode_P);
                    IdentNoMgt_LC.ReduceReservationEntry(SalesLine_PT, IdentCard_LT);
                end;
                if SalesLine_PT.Quantity > 0 then
                    SalesLine_PT.Validate(Quantity, SalesLine_PT.Quantity - 1)
                else
                    Error(CancellationNotPossibleErr);
            end;
            SalesLine_PT.Modify();

            if SalesLine_PT.Quantity = 0 then
                SalesLine_PT.Delete(true);

            if (SalesLine_PT."No." <> '') and OpenMatrix_G then begin
                Commit(); // preserve sales line before opening matrix
                if SlsLineMatrix_LP.SetSalesLine(SalesLine_PT, false, true) then
                    SlsLineMatrix_LP.RunModal();
            end;
            OnAfterUpdatedSalesLine(SalesLine_PT, SalesHeader_PT, Barcode_P, ItemNo_L, VariantCode_L, ReturnReason_P);
        end else begin
            if IsCancel_P then
                Error(CancellationNotPossibleErr);

            SalesLine_PT.Reset();
            SalesLine_PT.SetCurrentKey("Document No.", "Line No.", "Document Type");
            SalesLine_PT.SetRange("Document Type", SalesHeader_PT."Document Type");
            SalesLine_PT.SetRange("Document No.", SalesHeader_PT."No.");

            SalesLine_PT.ReadIsolation(SalesLine_PT.ReadIsolation::UpdLock);

            if SalesLine_PT.FindLast() then
                NextLineNo_L := SalesLine_PT."Line No." + 10000
            else
                NextLineNo_L := 10000;

            SalesLine_PT.Init();
            SalesLine_PT."Document Type" := SalesHeader_PT."Document Type";
            SalesLine_PT."Document No." := SalesHeader_PT."No.";
            SalesLine_PT."Line No." := NextLineNo_L;

            SalesLine_PT.Validate(Type, SalesLine_PT.Type::Item);
            SalesLine_PT.Validate("No.", ItemNo_L);
            SalesLine_PT.Validate("Variant Code", VariantCode_L);

            if BETFNBarcodeScanSource = BETFNBarcodeScanSource::GTIN then
                SalesLine_PT."BET FN GTIN Code" := Barcode_P;

            if not OpenMatrix_G then
                SalesLine_PT.Validate(Quantity, 1);

            if ReturnReason_P <> '' then
                SalesLine_PT.Validate("Return Reason Code", ReturnReason_P);

            SalesLine_PT.Insert(true);

            OnAfterInsertedSalesLine(SalesLine_PT, SalesHeader_PT, Barcode_P, ItemNo_L, VariantCode_L, ReturnReason_P);

            if OpenMatrix_G then begin
                Commit(); // preserve sales line before opening matrix
                if SlsLineMatrix_LP.SetSalesLine(SalesLine_PT, false, true) then
                    SlsLineMatrix_LP.RunModal();
            end;
        end;

        if not OpenMatrix_G and (BETFNBarcodeScanSource = BETFNBarcodeScanSource::"Identification Card") then
            if (SalesLine_PT.Quantity <> 0) and not IsCancel_P then begin
                IdentCard_LT.Get(Barcode_P);
                IdentNoMgt_LC.InsertReservationEntry(SalesLine_PT, IdentCard_LT, 1);
            end;

        OnAfterEANFromBarcodeToSalesLine(SalesLine_PT, SalesHeader_PT, Barcode_P, ItemNo_L, VariantCode_L, ReturnReason_P);
        Barcode_P := '';
    end;

    procedure InsertSalesLineFromScanfield(var Barcode_P: Code[20]; SalesHeader_PT: Record "Sales Header"; IsCancel_P: Boolean; ReturnReason_P: Code[10])
    var
        SalesLine: Record "Sales Line";
    begin
        InsertSalesLineFromScanfield(Barcode_P, SalesHeader_PT, IsCancel_P, ReturnReason_P, SalesLine);
    end;

    /// <summary>Processes a nonempty scan and returns the affected sales line.</summary>
    /// <param name="Barcode_P">The scanned barcode, cleared after processing.</param>
    /// <param name="SalesHeader_PT">The sales document receiving the scan.</param>
    /// <param name="IsCancel_P">Whether to cancel a previous scan.</param>
    /// <param name="ReturnReason_P">The return reason for the sales line.</param>
    /// <param name="SalesLine">The affected sales line, or an empty record for an empty scan.</param>
    procedure InsertSalesLineFromScanfield(var Barcode_P: Code[20]; SalesHeader_PT: Record "Sales Header"; IsCancel_P: Boolean; ReturnReason_P: Code[10]; var SalesLine: Record "Sales Line")
    begin
        Clear(SalesLine);
        if Barcode_P = '' then
            exit;

        SalesHeader_PT.TestStatusOpen();

        InsertEANFromBarcodeToSalesLine(Barcode_P, SalesHeader_PT, IsCancel_P, ReturnReason_P, SalesLine);
    end;

    /// <summary>
    /// Processes a sales scan using an extensible temporary buffer. The working barcode is cleared by successful line processing.
    /// </summary>
    /// <param name="SalesHeader">The document to scan into.</param>
    /// <param name="TempSalesScanBuffer">The scan input, options and project fields to pass through processing.</param>
    /// <param name="SalesLine">The affected sales line, or an empty record for an empty scan.</param>
    procedure ProcessSalesScan(SalesHeader: Record "Sales Header"; var TempSalesScanBuffer: Record "BET FN Scan Document Buffer"; var SalesLine: Record "Sales Line")
    var
        BarcodeScanMgt: Codeunit "BET FN Barcode Scan Mgt";
    begin
        OnBeforeProcessSalesScan(SalesHeader, TempSalesScanBuffer);
        if TempSalesScanBuffer.Barcode = '' then begin
            Clear(SalesLine);
            exit;
        end;

        BarcodeScanMgt.SetOpenMatrix(TempSalesScanBuffer."Open Matrix");
        BarcodeScanMgt.InsertSalesLineFromScanfield(TempSalesScanBuffer.Barcode, SalesHeader, TempSalesScanBuffer.Cancel, TempSalesScanBuffer."Return Reason Code", SalesLine);
        OnAfterProcessSalesScan(SalesHeader, TempSalesScanBuffer);
    end;

    procedure InsertEANFromBarcodeToTransLine(var Barcode_P: Code[20]; TransferHeader_PT: Record "Transfer Header"; IsCancel_P: Boolean)
    var
        TransferLine: Record "Transfer Line";
    begin
        InsertEANFromBarcodeToTransLine(Barcode_P, TransferHeader_PT, IsCancel_P, TransferLine);
    end;

    /// <summary>Processes the scan and returns the affected transfer line, including its key if deleted.</summary>
    /// <param name="Barcode_P">The scanned barcode, cleared after processing.</param>
    /// <param name="TransferHeader_PT">The transfer document receiving the scan.</param>
    /// <param name="IsCancel_P">Whether to cancel a previous scan.</param>
    /// <param name="TransferLine_LT">The affected transfer line.</param>
    procedure InsertEANFromBarcodeToTransLine(var Barcode_P: Code[20]; TransferHeader_PT: Record "Transfer Header"; IsCancel_P: Boolean; var TransferLine_LT: Record "Transfer Line")
    var
        IdentCard_LT: Record "BET FN Identification Card";
        IdentNoMgt_LC: Codeunit "BET FN Identification No Mgt";
        BETFNPullBackMgt_LC: Codeunit "BET FN Pull Back Mgt.";
        VariantCode_L: Code[10];
        ItemNo_L: Code[20];
        NextLineNo_L: Integer;
        BETFNBarcodeScanSource: Enum "BET FN Barcode Scan Source";
        CancellationNotPossibleErr: Label 'Cancelation not possible.';
        NoMasterDataFoundErr: Label 'No master data found for barcode %1.', Comment = '%1';
        IsHandled: Boolean;
    begin
        Clear(TransferLine_LT);
        TransferHeader_PT.TestField(Status, TransferHeader_PT.Status::Open);

        IsHandled := false;
        OnBeforeCheckBarcodeEx(Barcode_P, ItemNo_L, VariantCode_L, IsHandled, BETFNBarcodeScanSource);
        if IsHandled then
            if BETFNBarcodeScanSource = BETFNBarcodeScanSource::" " then
                Error(MissingBarcodeScanSourceErr, Barcode_P);
        if not IsHandled then
            OnBeforeCheckBarcode(Barcode_P, ItemNo_L, VariantCode_L, IsHandled);
        if not IsHandled then begin
            BETFNBarcodeScanSource := CheckBarcodeEx(Barcode_P, ItemNo_L, VariantCode_L);

            if BETFNBarcodeScanSource = BETFNBarcodeScanSource::" " then
                Error(NoMasterDataFoundErr, Barcode_P);
            //EAN_LT.Get(Barcode_P);
        end;

        BETFNPullBackMgt_LC.CheckPullBackTransferScan(TransferHeader_PT, ItemNo_L, VariantCode_L, IsCancel_P);

        TransferLine_LT.Reset();
        TransferLine_LT.SetRange("Document No.", TransferHeader_PT."No.");
        TransferLine_LT.SetRange("Item No.", ItemNo_L);
        TransferLine_LT.SetRange("Variant Code", VariantCode_L);
        //TransferLine_LT.SetRange("EAN-Code",EAN_LT.Code);

        OnAfterFilterTransferLine(TransferLine_LT, TransferHeader_PT, Barcode_P, ItemNo_L, VariantCode_L);

        TransferLine_LT.ReadIsolation(TransferLine_LT.ReadIsolation::UpdLock);

        if TransferLine_LT.FindFirst() then begin
            IsHandled := false;
            OnBeforeValidateQuantity(TransferHeader_PT, TransferLine_LT, Barcode_P, IsCancel_P, ItemNo_L, VariantCode_L, IsHandled);
            if not IsHandled then
                if not IsCancel_P then
                    TransferLine_LT.Validate(Quantity, TransferLine_LT.Quantity + 1)
                else begin
                    if (BETFNBarcodeScanSource = BETFNBarcodeScanSource::"Identification Card") then begin
                        IdentCard_LT.Get(Barcode_P);
                        IdentNoMgt_LC.ReduceReservationEntry(TransferLine_LT, IdentCard_LT);
                    end;
                    if TransferLine_LT.Quantity > 0 then
                        TransferLine_LT.Validate(Quantity, TransferLine_LT.Quantity - 1)
                    else
                        Error(CancellationNotPossibleErr);
                end;

            OnBeforeUpdateTransferLine(TransferLine_LT, TransferHeader_PT, Barcode_P, ItemNo_L, VariantCode_L, false);

            if TransferLine_LT.Quantity <> 0 then
                TransferLine_LT.Modify()
            else
                TransferLine_LT.Delete(true);
        end else begin
            IsHandled := false;
            OnBeforeInsertNewTransferLine(TransferHeader_PT, TransferLine_LT, Barcode_P, IsCancel_P, ItemNo_L, VariantCode_L, IsHandled);
            if not IsHandled then begin
                if IsCancel_P then
                    Error(CancellationNotPossibleErr);

                TransferLine_LT.Reset();
                TransferLine_LT.SetRange("Document No.", TransferHeader_PT."No.");
                TransferLine_LT.ReadIsolation(TransferLine_LT.ReadIsolation::UpdLock);

                if TransferLine_LT.FindLast() then
                    NextLineNo_L := TransferLine_LT."Line No." + 10000
                else
                    NextLineNo_L := 10000;

                TransferLine_LT.Init();
                TransferLine_LT."Document No." := TransferHeader_PT."No.";
                TransferLine_LT."Line No." := NextLineNo_L;
                TransferLine_LT.Insert(true);
                TransferLine_LT.Validate("Item No.", ItemNo_L);
                TransferLine_LT.Validate("Variant Code", VariantCode_L);

                if BETFNBarcodeScanSource = BETFNBarcodeScanSource::GTIN then
                    TransferLine_LT."BET FN GTIN Code" := Barcode_P;

                TransferLine_LT.Validate(Quantity, 1);

                OnBeforeUpdateTransferLine(TransferLine_LT, TransferHeader_PT, Barcode_P, ItemNo_L, VariantCode_L, true);

                TransferLine_LT.Modify();
            end;
        end;

        if BETFNBarcodeScanSource = BETFNBarcodeScanSource::"Identification Card" then
            if (TransferLine_LT.Quantity <> 0) and not IsCancel_P then begin
                IdentCard_LT.Get(Barcode_P);
                IdentNoMgt_LC.InsertReservationEntry(TransferLine_LT, IdentCard_LT, 1);
            end;

        Barcode_P := '';
        OnAfterInsertEANFromBarcodeToTransLine(TransferHeader_PT, TransferLine_LT, IsCancel_P);
    end;

    procedure InsertTransLineFromScanfield(var Barcode_P: Code[20]; TransferHeader_PT: Record "Transfer Header"; IsCancel_P: Boolean)
    var
        TransferLine: Record "Transfer Line";
    begin
        InsertTransLineFromScanfield(Barcode_P, TransferHeader_PT, IsCancel_P, TransferLine);
    end;

    /// <summary>Processes a nonempty scan and returns the affected transfer line.</summary>
    /// <param name="Barcode_P">The scanned barcode, cleared after processing.</param>
    /// <param name="TransferHeader_PT">The transfer document receiving the scan.</param>
    /// <param name="IsCancel_P">Whether to cancel a previous scan.</param>
    /// <param name="TransferLine">The affected transfer line, or an empty record for an empty scan.</param>
    procedure InsertTransLineFromScanfield(var Barcode_P: Code[20]; TransferHeader_PT: Record "Transfer Header"; IsCancel_P: Boolean; var TransferLine: Record "Transfer Line")
    begin
        Clear(TransferLine);
        if Barcode_P = '' then
            exit;

        TransferHeader_PT.TestField(Status, TransferHeader_PT.Status::Open);

        InsertEANFromBarcodeToTransLine(Barcode_P, TransferHeader_PT, IsCancel_P, TransferLine);
    end;

    procedure InsertEANFromBarcodeToPurch(var Barcode_P: Code[20]; PurchHeader_PT: Record "Purchase Header"; IsCancel_P: Boolean; ReturnReason_P: Code[10])
    var
        IdentCard_LT: Record "BET FN Identification Card";
        PurchaseLine_LT: Record "Purchase Line";
        IdentNoMgt_LC: Codeunit "BET FN Identification No Mgt";
        VariantCode_L: Code[10];
        ItemNo_L: Code[20];
        NextLineNo_L: Integer;
        BETFNBarcodeScanSource: Enum "BET FN Barcode Scan Source";
        CancellationNotPossibleErr: Label 'Cancelation not possible.';
        NoMasterDataFoundErr: Label 'No master data found for barcode %1.', Comment = '%1';
        IsHandled: Boolean;
    begin
        PurchHeader_PT.TestStatusOpen();

        IsHandled := false;
        OnBeforeCheckBarcodeEx(Barcode_P, ItemNo_L, VariantCode_L, IsHandled, BETFNBarcodeScanSource);
        if IsHandled then
            if BETFNBarcodeScanSource = BETFNBarcodeScanSource::" " then
                Error(MissingBarcodeScanSourceErr, Barcode_P);
        if not IsHandled then
            OnBeforeCheckBarcode(Barcode_P, ItemNo_L, VariantCode_L, IsHandled);
        if not IsHandled then begin
            BETFNBarcodeScanSource := CheckBarcodeEx(Barcode_P, ItemNo_L, VariantCode_L);

            if BETFNBarcodeScanSource = BETFNBarcodeScanSource::" " then
                Error(NoMasterDataFoundErr, Barcode_P);
        end;

        PurchaseLine_LT.Reset();
        PurchaseLine_LT.SetCurrentKey("Document No.", Type, "No.", "Variant Code", "Location Code", "Expected Receipt Date", "Direct Unit Cost", "Line Discount %");
        PurchaseLine_LT.SetRange("Document Type", PurchHeader_PT."Document Type");
        PurchaseLine_LT.SetRange("Document No.", PurchHeader_PT."No.");
        PurchaseLine_LT.SetRange(Type, PurchaseLine_LT.Type::Item);
        PurchaseLine_LT.SetRange("No.", ItemNo_L);
        PurchaseLine_LT.SetRange("Variant Code", VariantCode_L);
        //PurchaseLine_LT.SetRange("EAN-Code",EAN_LT.Code);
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

        OnAfterFilterPurchaseLine(PurchaseLine_LT, PurchHeader_PT, Barcode_P, ItemNo_L, VariantCode_L, ReturnReason_P);

        PurchaseLine_LT.ReadIsolation(PurchaseLine_LT.ReadIsolation::UpdLock);
        if PurchaseLine_LT.FindFirst() then begin
            if not IsCancel_P then
                PurchaseLine_LT.Validate(Quantity, PurchaseLine_LT.Quantity + 1)
            else begin
                if (BETFNBarcodeScanSource = BETFNBarcodeScanSource::"Identification Card") then begin
                    IdentCard_LT.Get(Barcode_P);
                    IdentNoMgt_LC.ReduceReservationEntry(PurchaseLine_LT, IdentCard_LT);
                end;
                if PurchaseLine_LT.Quantity > 0 then
                    PurchaseLine_LT.Validate(Quantity, PurchaseLine_LT.Quantity - 1)
                else
                    Error(CancellationNotPossibleErr);
            end;

            OnBeforeUpdatePurchaseLine(PurchaseLine_LT, PurchHeader_PT, Barcode_P, ItemNo_L, VariantCode_L, ReturnReason_P, false);

            if PurchaseLine_LT.Quantity <> 0 then
                PurchaseLine_LT.Modify()
            else
                PurchaseLine_LT.Delete(true);
        end else begin
            if IsCancel_P then
                Error(CancellationNotPossibleErr);

            PurchaseLine_LT.Reset();
            PurchaseLine_LT.SetCurrentKey("Document No.", "Line No.", "Document Type");
            PurchaseLine_LT.SetRange("Document Type", PurchHeader_PT."Document Type");
            PurchaseLine_LT.SetRange("Document No.", PurchHeader_PT."No.");
            PurchaseLine_LT.ReadIsolation(PurchaseLine_LT.ReadIsolation::UpdLock);

            if PurchaseLine_LT.FindLast() then
                NextLineNo_L := PurchaseLine_LT."Line No." + 10000
            else
                NextLineNo_L := 10000;

            PurchaseLine_LT.Init();
            PurchaseLine_LT."Document Type" := PurchHeader_PT."Document Type";
            PurchaseLine_LT."Document No." := PurchHeader_PT."No.";
            PurchaseLine_LT."Line No." := NextLineNo_L;
            PurchaseLine_LT.Insert(true);

            PurchaseLine_LT.Validate(Type, PurchaseLine_LT.Type::Item);
            PurchaseLine_LT.Validate("No.", ItemNo_L);
            PurchaseLine_LT.Validate("Variant Code", VariantCode_L);
            if BETFNBarcodeScanSource = BETFNBarcodeScanSource::GTIN then
                PurchaseLine_LT."BET FN GTIN Code" := Barcode_P;
            //PurchaseLine_LT.Validate("EAN-Code",EAN_LT.Code);
            PurchaseLine_LT.Validate(Quantity, 1);

            if ReturnReason_P <> '' then
                PurchaseLine_LT.Validate("Return Reason Code", ReturnReason_P);

            OnBeforeUpdatePurchaseLine(PurchaseLine_LT, PurchHeader_PT, Barcode_P, ItemNo_L, VariantCode_L, ReturnReason_P, true);

            PurchaseLine_LT.Modify();
        end;

        if (BETFNBarcodeScanSource = BETFNBarcodeScanSource::"Identification Card") then
            if (PurchaseLine_LT.Quantity <> 0) and not IsCancel_P then begin
                IdentCard_LT.Get(Barcode_P);
                IdentNoMgt_LC.InsertReservationEntry(PurchaseLine_LT, IdentCard_LT, 1);
            end;

        OnAfterInsertEANFromBarcodeToPurch(PurchaseLine_LT, PurchHeader_PT, Barcode_P, ItemNo_L, VariantCode_L, ReturnReason_P);

        Barcode_P := '';
    end;

    procedure InsertPurchLineFromScanfield(var Barcode_P: Code[20]; PurchHeader_PT: Record "Purchase Header"; IsCancel_P: Boolean; ReturnReason_P: Code[10])
    begin
        //if not (PurchHeader_PT."Document Type" IN [PurchHeader_PT."Document Type"::"Return Order",PurchHeader_PT."Document Type"::"Credit Memo"]) then
        //  exit;
        if Barcode_P = '' then
            exit;

        PurchHeader_PT.TestStatusOpen();

        InsertEANFromBarcodeToPurch(Barcode_P, PurchHeader_PT, IsCancel_P, ReturnReason_P);
    end;

    procedure InsertPriceMgtDetailLineFromScanfield(var PriceManagement_PT: Record "BET FN Price Mgt Header"; var Barcode_P: Code[30])
    var
        ItemReference: Record "Item Reference";
        PriceManagementDetailLine_LT: Record "BET FN Price Mgt Detail Line";
        PriceManagementLine2_LT: Record "BET FN Price Mgt Line";
        PriceManagementLine_LT: Record "BET FN Price Mgt Line";
        Item_LT: Record Item;
        CreatePriceManagementLines_LR: Report "BET FN Create Price Mgt Lns";
        PriceManagementMgt_LC: Codeunit "BET FN Price Mgt";
        EANCodeDoesNotExistErr: Label 'The GTIN %1 does not exist.', Comment = '%1';
        ItemWithVariantAlreadyExistErr: Label 'The Item %1 with Variant %2 does already exist in document %3.', Comment = '%1, %2, %3';
    begin
        PriceManagement_PT.TestField(Status, PriceManagement_PT.Status::Open);

        // Prüfe ob GTIN-Code existiert
        ItemReference.Reset();
        ItemReference.BETFNSetGTINReferenceTypeFilter();
        ItemReference.SetRange("Reference No.", Barcode_P);

        if not ItemReference.FindFirst() then
            Error(EANCodeDoesNotExistErr, Barcode_P);

        // Prüfe ob Artikel enthalten
        PriceManagementLine_LT.Reset();
        PriceManagementLine_LT.SetRange("Document No.", PriceManagement_PT."No.");
        PriceManagementLine_LT.SetRange("Item No.", ItemReference."Item No.");

        if not PriceManagementLine_LT.FindFirst() then begin
            Item_LT.Reset();
            Item_LT.SetRange("No.", ItemReference."Item No.");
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
        PriceManagementDetailLine_LT.SetRange("Item No.", ItemReference."Item No.");
        PriceManagementDetailLine_LT.SetRange("Variant Code", ItemReference."Variant Code");

        if PriceManagementDetailLine_LT.IsEmpty() then begin
            Clear(PriceManagementMgt_LC);
            PriceManagementMgt_LC.SetHideDialog(true);
            Item_LT.Reset();
            Item_LT.Get(ItemReference."Item No.");
            Item_LT.SetRange("Variant Filter", ItemReference."Variant Code");
            PriceManagementMgt_LC.InsertDetailLines(PriceManagementLine_LT, Item_LT);

            if not PriceManagementLine_LT."Perform Reduction" then begin
                PriceManagementLine2_LT.Get(PriceManagementLine_LT."Document No.", PriceManagementLine_LT."Line No.");
                PriceManagementLine2_LT."Perform Reduction" := true;
                PriceManagementLine2_LT.Modify();
            end;

        end else
            Message(StrSubstNo(ItemWithVariantAlreadyExistErr, ItemReference."Item No.", ItemReference."Variant Code", PriceManagement_PT."No."));

        Barcode_P := '';
    end;

    procedure InsertEANFromBarcodeToItemJournalLine(var Barcode_P: Code[20]; IsCancel_P: Boolean; LocationCode_P: Code[10]; PostingDate_P: Date; DocumentNo_P: Code[20]; EntryType_P: Integer; ItemJournalLine_PT: Record "Item Journal Line")
    var
        IdentCard_LT: Record "BET FN Identification Card";
        ItemJournalLine_LT: Record "Item Journal Line";
        IdentNoMgt_LC: Codeunit "BET FN Identification No Mgt";
        VariantCode_L: Code[10];
        ItemNo_L: Code[20];
        NextLineNo_L: Integer;
        BETFNBarcodeScanSource: Enum "BET FN Barcode Scan Source";
        CancellationNotPossibleErr: Label 'Cancelation not possible.';
        NoMasterDataFoundErr: Label 'No master data found for barcode %1.', Comment = '%1';
        IsHandled: Boolean;
    begin
        IsHandled := false;
        OnBeforeCheckBarcodeEx(Barcode_P, ItemNo_L, VariantCode_L, IsHandled, BETFNBarcodeScanSource);
        if IsHandled then
            if BETFNBarcodeScanSource = BETFNBarcodeScanSource::" " then
                Error(MissingBarcodeScanSourceErr, Barcode_P);
        if not IsHandled then
            OnBeforeCheckBarcode(Barcode_P, ItemNo_L, VariantCode_L, IsHandled);
        if not IsHandled then begin
            BETFNBarcodeScanSource := CheckBarcodeEx(Barcode_P, ItemNo_L, VariantCode_L);

            if BETFNBarcodeScanSource = BETFNBarcodeScanSource::" " then
                Error(NoMasterDataFoundErr, Barcode_P);
            //EAN_LT.Get(Barcode_P);
        end;

        ItemJournalLine_LT.Reset();
        ItemJournalLine_LT.SetRange("Journal Template Name", ItemJournalLine_PT."Journal Template Name");
        ItemJournalLine_LT.SetRange("Journal Batch Name", ItemJournalLine_PT."Journal Batch Name");
        ItemJournalLine_LT.SetRange("Item No.", ItemNo_L);
        ItemJournalLine_LT.SetRange("Variant Code", VariantCode_L);
        //ItemJournalLine_LT.SetRange("Item No.",EAN_LT."Item No.");
        //ItemJournalLine_LT.SetRange("Variant Code",EAN_LT."Variant Code");
        ItemJournalLine_LT.SetRange("Posting Date", PostingDate_P);
        ItemJournalLine_LT.SetRange("Entry Type", EntryType_P);
        ItemJournalLine_LT.SetRange("Document No.", DocumentNo_P);
        ItemJournalLine_LT.SetRange("Location Code", LocationCode_P);

        OnAfterFilterItemJournalLine(ItemJournalLine_LT, ItemJournalLine_PT, Barcode_P, ItemNo_L, VariantCode_L, LocationCode_P, PostingDate_P, DocumentNo_P, EntryType_P);

        ItemJournalLine_LT.ReadIsolation(ItemJournalLine_LT.ReadIsolation::UpdLock);

        if ItemJournalLine_LT.FindFirst() then begin
            if not IsCancel_P then
                ItemJournalLine_LT.Validate(Quantity, ItemJournalLine_LT.Quantity + 1)
            else begin
                if (BETFNBarcodeScanSource = BETFNBarcodeScanSource::"Identification Card") then begin
                    IdentCard_LT.Get(Barcode_P);
                    IdentNoMgt_LC.ReduceReservationEntry(ItemJournalLine_LT, IdentCard_LT);
                end;
                if ItemJournalLine_LT.Quantity > 0 then
                    ItemJournalLine_LT.Validate(Quantity, ItemJournalLine_LT.Quantity - 1)
                else
                    Error(CancellationNotPossibleErr);
            end;

            OnBeforeUpdateItemJournalLine(ItemJournalLine_LT, ItemJournalLine_PT, Barcode_P, ItemNo_L, VariantCode_L, LocationCode_P, PostingDate_P, DocumentNo_P, EntryType_P, false);

            if ItemJournalLine_LT.Quantity <> 0 then
                ItemJournalLine_LT.Modify()
            else
                ItemJournalLine_LT.Delete(true);
        end else begin
            if IsCancel_P then
                Error(CancellationNotPossibleErr);

            ItemJournalLine_LT.Reset();
            ItemJournalLine_LT.SetRange("Journal Template Name", ItemJournalLine_PT."Journal Template Name");
            ItemJournalLine_LT.SetRange("Journal Batch Name", ItemJournalLine_PT."Journal Batch Name");
            ItemJournalLine_LT.ReadIsolation(ItemJournalLine_LT.ReadIsolation::UpdLock);

            if ItemJournalLine_LT.FindLast() then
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
            ItemJournalLine_LT.Validate("Item No.", ItemNo_L);
            ItemJournalLine_LT.Validate("Variant Code", VariantCode_L);

            if BETFNBarcodeScanSource = BETFNBarcodeScanSource::GTIN then
                ItemJournalLine_LT."BET FN GTIN Code" := Barcode_P;

            ItemJournalLine_LT.Validate("Location Code", LocationCode_P);
            ItemJournalLine_LT.Validate(Quantity, 1);

            OnBeforeUpdateItemJournalLine(ItemJournalLine_LT, ItemJournalLine_PT, Barcode_P, ItemNo_L, VariantCode_L, LocationCode_P, PostingDate_P, DocumentNo_P, EntryType_P, true);

            ItemJournalLine_LT.Modify();
        end;

        if BETFNBarcodeScanSource = BETFNBarcodeScanSource::"Identification Card" then
            if (ItemJournalLine_LT.Quantity <> 0) and not IsCancel_P then begin
                IdentCard_LT.Get(Barcode_P);
                IdentNoMgt_LC.InsertReservationEntry(ItemJournalLine_LT, IdentCard_LT, 1);
            end;

        Barcode_P := '';
    end;

    procedure SetOpenMatrix(OpenMatrix_P: Boolean)
    begin
        OpenMatrix_G := OpenMatrix_P;
    end;

    procedure InsertEANFromBarcodeToINVRecording(var Barcode_P: Code[20]; PhysInvtRecordingHeader_PT: Record "Phys. Invt. Record Header"; IsCancel_P: Boolean; ReturnReason_P: Code[10]; Factor_P: Integer)
    var
        IdentCard_LT: Record "BET FN Identification Card";
        PhysInvtRecordingLine_LT: Record "Phys. Invt. Record Line";
        VariantCode_L: Code[10];
        ItemNo_L: Code[20];
        NextLineNo_L: Integer;
        BETFNBarcodeScanSource: Enum "BET FN Barcode Scan Source";
        CancellationNotPossibleErr: Label 'Cancelation not possible.';
        NoMasterDataFoundErr: Label 'No master data found for barcode %1.', Comment = '%1';
        IsHandled: Boolean;
    begin
        PhysInvtRecordingHeader_PT.TestField(Status, PhysInvtRecordingHeader_PT.Status::Open);

        IsHandled := false;
        OnBeforeCheckBarcodeEx(Barcode_P, ItemNo_L, VariantCode_L, IsHandled, BETFNBarcodeScanSource);
        if IsHandled then
            if BETFNBarcodeScanSource = BETFNBarcodeScanSource::" " then
                Error(MissingBarcodeScanSourceErr, Barcode_P);
        if not IsHandled then
            OnBeforeCheckBarcode(Barcode_P, ItemNo_L, VariantCode_L, IsHandled);
        if not IsHandled then begin
            BETFNBarcodeScanSource := CheckBarcodeEx(Barcode_P, ItemNo_L, VariantCode_L);
            if BETFNBarcodeScanSource = BETFNBarcodeScanSource::" " then
                Error(NoMasterDataFoundErr, Barcode_P);
        end;

        if BETFNBarcodeScanSource = BETFNBarcodeScanSource::"Identification Card" then
            IdentCard_LT.Get(Barcode_P);

        //Prüfung das nicht mehr stoniert als gescannt wird!
        PhysInvtRecordingLine_LT.Reset();
        PhysInvtRecordingLine_LT.SetRange("Order No.", PhysInvtRecordingHeader_PT."Order No.");
        PhysInvtRecordingLine_LT.SetRange("Recording No.", PhysInvtRecordingHeader_PT."Recording No.");
        PhysInvtRecordingLine_LT.SetRange("Item No.", ItemNo_L);
        PhysInvtRecordingLine_LT.SetRange("Variant Code", VariantCode_L);

        if BETFNBarcodeScanSource = BETFNBarcodeScanSource::"Identification Card" then
            if IdentCard_LT."Ident Numbers Type Enum" = IdentCard_LT."Ident Numbers Type Enum"::"Single Ident" then
                PhysInvtRecordingLine_LT.SetRange("Serial No.", Barcode_P)
            else
                PhysInvtRecordingLine_LT.SetRange("Lot No.", Barcode_P);

        OnAfterFilterPhysInvtRecordLine(PhysInvtRecordingLine_LT, PhysInvtRecordingHeader_PT, Barcode_P, ItemNo_L, VariantCode_L, ReturnReason_P);

        PhysInvtRecordingLine_LT.ReadIsolation(PhysInvtRecordingLine_LT.ReadIsolation::UpdLock);

        if PhysInvtRecordingLine_LT.FindFirst() then begin
            if not IsCancel_P then
                PhysInvtRecordingLine_LT.Validate(Quantity, PhysInvtRecordingLine_LT.Quantity + Factor_P)
            else
                if PhysInvtRecordingLine_LT.Quantity >= Factor_P then
                    PhysInvtRecordingLine_LT.Validate(Quantity, PhysInvtRecordingLine_LT.Quantity - Factor_P)
                else
                    Error(CancellationNotPossibleErr);

            OnBeforeUpdatePhysInvtRecordLine(PhysInvtRecordingLine_LT, PhysInvtRecordingHeader_PT, Barcode_P, ItemNo_L, VariantCode_L, ReturnReason_P, false);

            if PhysInvtRecordingLine_LT.Quantity <> 0 then
                PhysInvtRecordingLine_LT.Modify()
            else
                PhysInvtRecordingLine_LT.Delete(true);
        end else begin
            if IsCancel_P then
                Error(CancellationNotPossibleErr);

            PhysInvtRecordingLine_LT.Reset();
            PhysInvtRecordingLine_LT.SetRange("Order No.", PhysInvtRecordingHeader_PT."Order No.");
            PhysInvtRecordingLine_LT.SetRange("Recording No.", PhysInvtRecordingHeader_PT."Recording No.");
            PhysInvtRecordingLine_LT.ReadIsolation(PhysInvtRecordingLine_LT.ReadIsolation::UpdLock);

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

            if BETFNBarcodeScanSource = BETFNBarcodeScanSource::"Identification Card" then
                if IdentCard_LT."Ident Numbers Type Enum" = IdentCard_LT."Ident Numbers Type Enum"::"Single Ident" then
                    PhysInvtRecordingLine_LT.Validate("Serial No.", Barcode_P)
                else
                    PhysInvtRecordingLine_LT.Validate("Lot No.", Barcode_P);

            if BETFNBarcodeScanSource = BETFNBarcodeScanSource::GTIN then
                PhysInvtRecordingLine_LT."BET FN GTIN Code" := Barcode_P;

            PhysInvtRecordingLine_LT.Validate(Quantity, Factor_P);

            OnBeforeUpdatePhysInvtRecordLine(PhysInvtRecordingLine_LT, PhysInvtRecordingHeader_PT, Barcode_P, ItemNo_L, VariantCode_L, ReturnReason_P, true);

            PhysInvtRecordingLine_LT.Insert(true);
        end;

        Barcode_P := '';
    end;

    procedure CheckBarcodeEx(Barcode: Code[50]; var ItemNo: Code[20]; var VariantCode: Code[10]): Enum "BET FN Barcode Scan Source"
    var
        BETFNIdentificationCard: Record "BET FN Identification Card";
        ItemReference: Record "Item Reference";
        ItemIdentifier: Record "Item Identifier";
        BETFNWhseReceiptPHeader: Record "BET FN Whse. Receipt P. Header";
        Result: Enum "BET FN Barcode Scan Source";
        IsHandled: Boolean;
    begin
        ItemNo := '';
        VariantCode := '';

        if Barcode = '' then
            exit("BET FN Barcode Scan Source"::" ");

        ItemReference.Reset();
        ItemReference.BETFNSetGTINReferenceTypeFilter();
        ItemReference.SetRange("Reference No.", Barcode);

        if ItemReference.FindFirst() then begin
            ItemNo := ItemReference."Item No.";
            VariantCode := ItemReference."Variant Code";

            exit("BET FN Barcode Scan Source"::GTIN);
        end;

        if BETFNIdentificationCard.Get(CopyStr(Barcode, 1, MaxStrLen(BETFNIdentificationCard."No."))) then begin
            ItemNo := BETFNIdentificationCard."Item No.";
            VariantCode := BETFNIdentificationCard."Variant Code";

            exit("BET FN Barcode Scan Source"::"Identification Card");
        end;

        ItemReference.Reset();
        ItemReference.SetCurrentKey("Reference No.", "Reference Type", "Reference Type No.");
        ItemReference.SetRange("Reference No.", Barcode);
        ItemReference.SetRange("Reference Type", ItemReference."Reference Type"::"Bar Code");

        if ItemReference.FindSet() and (ItemReference.Next() = 0) then begin
            ItemNo := ItemReference."Item No.";
            VariantCode := ItemReference."Variant Code";

            exit("BET FN Barcode Scan Source"::"Item Reference")
        end;

        if ItemIdentifier.Get(CopyStr(Barcode, 1, MaxStrLen(ItemIdentifier.Code))) then begin
            ItemNo := ItemIdentifier."Item No.";
            VariantCode := ItemIdentifier."Variant Code";

            exit("BET FN Barcode Scan Source"::"Item Identifier");
        end;

        if BETFNWhseReceiptPHeader.Get(CopyStr(Barcode, 1, MaxStrLen(BETFNWhseReceiptPHeader."No."))) then
            exit("BET FN Barcode Scan Source"::"Warehouse Receipt Package Header");

        IsHandled := false;
        OnAfterCheckBarcodeEx(Barcode, ItemNo, VariantCode, Result, IsHandled);

        if IsHandled then
            exit(Result);

        exit("BET FN Barcode Scan Source"::" ");
    end;

    internal procedure ProcessItemJournalScan(var ItemJournalLine: Record "Item Journal Line"; LocationCode: Code[10]; PostingDate: Date; DocumentNo: Code[20]; EntryType: Option; var TempScanDocumentBuffer: Record "BET FN Scan Document Buffer")
    begin
        TempScanDocumentBuffer.Barcode := CopyStr(TempScanDocumentBuffer."Scan Input", 1, MaxStrLen(TempScanDocumentBuffer.Barcode));
        OnBeforeProcessItemJournalScan(ItemJournalLine, TempScanDocumentBuffer);
        if HandleItemJournalBarcodeScan(TempScanDocumentBuffer.Barcode, TempScanDocumentBuffer.Cancel, LocationCode, PostingDate, DocumentNo, EntryType, ItemJournalLine,
            TempScanDocumentBuffer."Last Item No.", TempScanDocumentBuffer."Last Item Description", TempScanDocumentBuffer."Last Size",
            TempScanDocumentBuffer."Last Colour", TempScanDocumentBuffer."Last Colour Text", TempScanDocumentBuffer."Last Barcode",
            TempScanDocumentBuffer."Last Variant Quantity", TempScanDocumentBuffer."Total Quantity")
        then
            OnAfterProcessItemJournalScan(ItemJournalLine, TempScanDocumentBuffer);
    end;

    procedure HandleBarcodeScan(Barcode: Code[50]; Cancel: Boolean; LocationCode: Code[10]; PostingDate: Date; DocumentNo: Code[20]; EntryType: Option; var ItemJnlLine: Record "Item Journal Line"; var LastScanItemNo: Code[20]; var LastScanItemDescription: Text[50]; var LastScanSize: Code[10]; var LastScanColour: Code[35]; var LastScanColourText: Text[50]; var LastEAN: Code[50]; var QtyScannedLastSKU: Decimal; var QtyTotalScanned: Decimal)
    begin
        HandleItemJournalBarcodeScan(Barcode, Cancel, LocationCode, PostingDate, DocumentNo, EntryType, ItemJnlLine,
            LastScanItemNo, LastScanItemDescription, LastScanSize, LastScanColour, LastScanColourText, LastEAN, QtyScannedLastSKU, QtyTotalScanned);
    end;

    local procedure HandleItemJournalBarcodeScan(Barcode: Code[50]; Cancel: Boolean; LocationCode: Code[10]; PostingDate: Date; DocumentNo: Code[20]; EntryType: Option; var ItemJnlLine: Record "Item Journal Line"; var LastScanItemNo: Code[20]; var LastScanItemDescription: Text[50]; var LastScanSize: Code[10]; var LastScanColour: Code[35]; var LastScanColourText: Text[50]; var LastEAN: Code[50]; var QtyScannedLastSKU: Decimal; var QtyTotalScanned: Decimal): Boolean
    var
        ColoursAssigned_LT: Record "BET FN Colours Assigned";
        IdentCard_LT: Record "BET FN Identification Card";
        ItemJournalLine_LT: Record "Item Journal Line";
        ItemVariant: Record "Item Variant";
        VariantCode_L: Code[10];
        Barcode_L: Code[20];
        ItemNo_L: Code[20];
        BETFNBarcodeScanSource: Enum "BET FN Barcode Scan Source";
    begin
        Clear(LastScanItemNo);
        Clear(LastScanItemDescription);
        Clear(LastScanSize);
        Clear(LastScanColour);
        Clear(LastScanColourText);
        Clear(LastEAN);

        if Barcode = '' then
            exit(false);

        if LocationCode = '' then
            exit(false);

        if PostingDate = 0D then
            exit(false);

        if DocumentNo = '' then
            exit(false);

        Clear(ItemJournalLine_LT);

        Barcode_L := CopyStr(Barcode, 1, MaxStrLen(Barcode_L));
        InsertEANFromBarcodeToItemJournalLine(Barcode_L, Cancel, LocationCode, PostingDate, DocumentNo, EntryType, ItemJnlLine);

        BETFNBarcodeScanSource := CheckBarcodeEx(Barcode_L, ItemNo_L, VariantCode_L);
        if BETFNBarcodeScanSource = BETFNBarcodeScanSource::" " then
            exit(true);

        case BETFNBarcodeScanSource of
            BETFNBarcodeScanSource::GTIN, BETFNBarcodeScanSource::"Item Identifier", BETFNBarcodeScanSource::"Item Reference":
                begin
                    ItemVariant.Get(ItemNo_L, VariantCode_L);
                    LastScanItemNo := ItemNo_L;
                    LastScanItemDescription := CopyStr(ItemVariant.Description, 1, MaxStrLen(LastScanItemDescription));
                    LastScanSize := ItemVariant."BET FN Size";
                    LastScanColour := ItemVariant."BET FN Colour";
                    LastEAN := Barcode_L;
                end;
            BETFNBarcodeScanSource::"Identification Card":
                begin
                    IdentCard_LT.Get(Barcode_L);
                    LastScanItemNo := IdentCard_LT."Item No.";
                    LastScanItemDescription := CopyStr(IdentCard_LT.Description, 1, MaxStrLen(LastScanItemDescription));
                    LastScanSize := IdentCard_LT.Size;
                    LastScanColour := IdentCard_LT.Colour;
                    LastEAN := IdentCard_LT."No.";
                end;
        end;

        ColoursAssigned_LT.Get(LastScanItemNo, LastScanColour);
        LastScanColourText := ColoursAssigned_LT."Colour Description";

        ItemJournalLine_LT.Reset();
        ItemJournalLine_LT.SetRange("Journal Template Name", ItemJnlLine."Journal Template Name");
        ItemJournalLine_LT.SetRange("Journal Batch Name", ItemJnlLine."Journal Batch Name");
        ItemJournalLine_LT.SetRange("Document No.", DocumentNo);
        ItemJournalLine_LT.SetRange("Location Code", LocationCode);
        ItemJournalLine_LT.SetRange("Posting Date", PostingDate);
        ItemJournalLine_LT.SetRange("Item No.", ItemNo_L);
        ItemJournalLine_LT.SetRange("Variant Code", VariantCode_L);
        ItemJournalLine_LT.CalcSums(Quantity);
        QtyScannedLastSKU := ItemJournalLine_LT.Quantity;
        ItemJournalLine_LT.SetRange("Item No.");
        ItemJournalLine_LT.SetRange("Variant Code");
        ItemJournalLine_LT.CalcSums(Quantity);
        QtyTotalScanned := ItemJournalLine_LT.Quantity;
        exit(true);
    end;

    [IntegrationEvent(false, false)]
    local procedure OnAfterInsertEANFromBarcodeToTransLine(TransferHeader: Record "Transfer Header"; var TransferLine: Record "Transfer Line"; IsCancel: Boolean)
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnBeforeCheckBarcode(var Barcode: Code[20]; var ItemNo: Code[20]; var VariantCode: Code[10]; var IsHandled: Boolean)
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnBeforeCheckBarcodeEx(var Barcode: Code[20]; var ItemNo: Code[20]; var VariantCode: Code[10]; var IsHandled: Boolean; var BarcodeScanSource: Enum "BET FN Barcode Scan Source")
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnAfterFilterSalesLine(var SalesLine: Record "Sales Line"; var SalesHeader: Record "Sales Header"; var Barcode: Code[20]; var ItemNo: Code[20]; VariantCode: Code[10]; var ReturnReason: Code[10])
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnAfterUpdatedSalesLine(var SalesLine: Record "Sales Line"; var SalesHeader: Record "Sales Header"; var Barcode: Code[20]; var ItemNo: Code[20]; var VariantCode: Code[10]; var ReturnReason: Code[10])
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnAfterInsertedSalesLine(var SalesLine: Record "Sales Line"; var SalesHeader: Record "Sales Header"; var Barcode: Code[20]; var ItemNo: Code[20]; var VariantCode: Code[10]; var ReturnReason: Code[10])
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnAfterEANFromBarcodeToSalesLine(var SalesLine: Record "Sales Line"; var SalesHeader: Record "Sales Header"; var Barcode: Code[20]; var ItemNo: Code[20]; var VariantCode: Code[10]; var ReturnReason: Code[10])
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnAfterFilterTransferLine(var TransferLine: Record "Transfer Line"; var TransferHeader: Record "Transfer Header"; var Barcode: Code[20]; ItemNo: Code[20]; VariantCode: Code[10])
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnBeforeUpdateTransferLine(var TransferLine: Record "Transfer Line"; var TransferHeader: Record "Transfer Header"; var Barcode: Code[20]; ItemNo: Code[20]; VariantCode: Code[10]; FromInsert: Boolean)
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnAfterFilterPurchaseLine(var PurchaseLine: Record "Purchase Line"; var PurchaseHeader: Record "Purchase Header"; var Barcode: Code[20]; ItemNo: Code[20]; VariantCode: Code[10]; var ReturnReason: Code[10])
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnBeforeUpdatePurchaseLine(var PurchaseLine: Record "Purchase Line"; var PurchaseHeader: Record "Purchase Header"; var Barcode: Code[20]; ItemNo: Code[20]; VariantCode: Code[10]; var ReturnReason: Code[10]; FromInsert: Boolean)
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnAfterInsertEANFromBarcodeToPurch(var PurchaseLine: Record "Purchase Line"; var PurchaseHeader: Record "Purchase Header"; var Barcode: Code[20]; ItemNo: Code[20]; VariantCode: Code[10]; ReturnReason: Code[10])
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnAfterFilterItemJournalLine(var ItemJournalLine: Record "Item Journal Line"; var ItemJournalLine_PT: Record "Item Journal Line"; var Barcode: Code[20]; ItemNo: Code[20]; VariantCode: Code[10]; LocationCode: Code[10]; PostingDate: Date; DocumentNo: Code[20]; EntryType: Integer)
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnBeforeUpdateItemJournalLine(var ItemJournalLine: Record "Item Journal Line"; var ItemJournalLine_PT: Record "Item Journal Line"; var Barcode: Code[20]; ItemNo: Code[20]; VariantCode: Code[10]; LocationCode: Code[10]; PostingDate: Date; DocumentNo: Code[20]; EntryType: Integer; FromInsert: Boolean)
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnAfterFilterPhysInvtRecordLine(var PhysInvtRecordLine: Record "Phys. Invt. Record Line"; var PhysInvtRecordHeader: Record "Phys. Invt. Record Header"; var Barcode: Code[20]; ItemNo: Code[20]; VariantCode: Code[10]; ReturnReason: Code[10])
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnBeforeUpdatePhysInvtRecordLine(var PhysInvtRecordLine: Record "Phys. Invt. Record Line"; PhysInvtRecordHeader: Record "Phys. Invt. Record Header"; var Barcode: Code[20]; ItemNo: Code[20]; VariantCode: Code[10]; ReturnReason: Code[10]; FromInsert: Boolean)
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnAfterCheckBarcodeEx(Barcode: Code[50]; var ItemNo: Code[20]; var VariantCode: Code[10]; var Result: Enum "BET FN Barcode Scan Source"; var IsHandled: Boolean)
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnBeforeValidateQuantity(var TransferHeader_PT: Record "Transfer Header"; var TransferLine_LT: Record "Transfer Line"; var Barcode_P: Code[20]; IsCancel_P: Boolean; ItemNo_L: Code[20]; VariantCode_L: Code[10]; var IsHandled: Boolean)
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnBeforeInsertNewTransferLine(var TransferHeader_PT: Record "Transfer Header"; var TransferLine_LT: Record "Transfer Line"; var Barcode_P: Code[20]; IsCancel_P: Boolean; ItemNo_L: Code[20]; VariantCode_L: Code[10]; var IsHandled: Boolean)
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnBeforeProcessSalesScan(SalesHeader: Record "Sales Header"; var TempSalesScanBuffer: Record "BET FN Scan Document Buffer")
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnAfterProcessSalesScan(SalesHeader: Record "Sales Header"; var TempSalesScanBuffer: Record "BET FN Scan Document Buffer")
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnBeforeProcessItemJournalScan(ItemJournalLine: Record "Item Journal Line"; var TempScanDocumentBuffer: Record "BET FN Scan Document Buffer")
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnAfterProcessItemJournalScan(ItemJournalLine: Record "Item Journal Line"; var TempScanDocumentBuffer: Record "BET FN Scan Document Buffer")
    begin
    end;
}

