/// <summary>
/// [cronus-object-functions]
/// Modules: 
/// </summary>
codeunit 5079405 "BET FN Transfer Header Funcs"
{

    var
        BETFNHelpersGeneral: Codeunit "BET FN Helpers General";


    /// <summary>
    /// CheckDirectTransferWithFN.
    /// </summary>
    /// <param name="TransferHeader_PT">Record "Transfer Header".</param>
    [Obsolete('moved to codeunit "BET FN Trans Ord Post Shpt Fct"', '22.0')]
    procedure CheckDirectTransferWithFN(TransferHeader_PT: Record "Transfer Header")
    var
        FashionSetup_LT: Record "BET FN Fashion Setup";
        DirectTransferErr: Label 'Direct Transfer must be posted using COD "TransferOrder-Without Transfer".';
    begin
        // beterna SKe 25.07.2019
        // Direct transfer must not be booked via COD 5704/5705 if it is to be booked via FN functionality
        // Instead, codeunit "TransferOrder-Without Transfer" must be used
        if not TransferHeader_PT."Direct Transfer" then
            exit;

        FashionSetup_LT.Get();
        if FashionSetup_LT."Post direct Transfer with FN" then
            Error(DirectTransferErr);
    end;

    /// <summary>
    /// FillFNFieldsOnInitRecord.
    /// </summary>
    /// <param name="TransferHeader_PT">VAR Record "Transfer Header".</param>
    procedure FillFNFieldsOnInitRecord(var TransferHeader_PT: Record "Transfer Header")
    var
        FashionSetup_LT: Record "BET FN Fashion Setup";
        BETFNHelpersSetup_LC: Codeunit "BET FN Helpers - Setup";
    begin
        // beterna SKe 26.07.2019
        // FN Felder füllen bei InitRecord() auf Transfer Header
        // Erstellt durch
        TransferHeader_PT."BET FN Creation From User" := BETFNHelpersGeneral.ReturnUserId();
        TransferHeader_PT."BET FN Creation Date" := WorkDate();
        TransferHeader_PT."BET FN Creation Time" := Time();
        // Geschäftsbuchungsgruppe Umlagerung
        BETFNHelpersSetup_LC.GetFashionSetup(FashionSetup_LT);
        TransferHeader_PT."BET FN General Bus Post Gr" := FashionSetup_LT."Gen. Bus. Posting Group Tr."; // BEDAV CZ 22.04.15
    end;

    /// <summary>
    /// CheckDirectTransfer.
    /// </summary>
    /// <param name="TransferHeader_PT">VAR Record "Transfer Header".</param>
    procedure CheckDirectTransfer(var TransferHeader_PT: Record "Transfer Header")
    var
        FashionSetup_LT: Record "BET FN Fashion Setup";
        InventorySetup_LT: Record "Inventory Setup";
        Location_LT: Record Location;
        IsHandled: Boolean;
    begin
        // "Direkte Umlagerung" automatisch setzen, wenn kein Transitlagerort angegeben ist
        if (TransferHeader_PT."Transfer-from Code" = '') or (TransferHeader_PT."Transfer-to Code" = '') then
            exit;

        if TransferHeader_PT."In-Transit Code" <> '' then
            exit;

        // Prüfe Bedingungen für Direct Transfer
        Location_LT.Get(TransferHeader_PT."Transfer-from Code");
        if Location_LT."Require Pick" or Location_LT."Require Shipment" then begin
            // Analog zur Prüfung im "OnValidate" des Felds "Direct Shipment"
            InventorySetup_LT.Get();
            if InventorySetup_LT."Direct Transfer Posting" <> InventorySetup_LT."Direct Transfer Posting"::"Direct Transfer" then
                exit;
        end;

        Location_LT.Get(TransferHeader_PT."Transfer-to Code");
        if Location_LT."Require Put-away" or Location_LT."Require Receive" then begin
            // Analog zur Prüfung im "OnValidate" des Felds "Direct Shipment"
            InventorySetup_LT.Get();
            if InventorySetup_LT."Direct Transfer Posting" <> InventorySetup_LT."Direct Transfer Posting"::"Direct Transfer" then
                exit;
        end;

        FashionSetup_LT.Get();
        IsHandled := false;
        OnCheckDirectTransferOnBeforeCheckFNDirTransfer(TransferHeader_PT, FashionSetup_LT, IsHandled);
        if IsHandled then
            exit;
        if FashionSetup_LT."Post direct Transfer with FN" then
            TransferHeader_PT.Validate("Direct Transfer", true);
    end;

    /// <summary>
    /// DisableDirectTransfer.
    /// </summary>
    /// <param name="TransferHeader_PT">VAR Record "Transfer Header".</param>
    procedure DisableDirectTransfer(var TransferHeader_PT: Record "Transfer Header")
    begin
        // beterna SKe 25.07.2019
        // "Direkte Umlagerung" deaktivieren, wenn ein Transitlagerort angegeben ist
        if TransferHeader_PT."In-Transit Code" <> '' then
            TransferHeader_PT.Validate("Direct Transfer", false);
    end;

    /// <summary>
    /// UpdateGenBusPostingGroupInLines.
    /// </summary>
    /// <param name="TransferLine_PT">VAR Record "Transfer Line".</param>
    /// <param name="TransferHeader_PT">Record "Transfer Header".</param>
    /// <param name="FieldID_P">Integer.</param>
    procedure UpdateGenBusPostingGroupInLines(var TransferLine_PT: Record "Transfer Line"; TransferHeader_PT: Record "Transfer Header"; FieldID_P: Integer)
    begin
        // beterna SKe 26.07.2019
        // Geschäftsbuchungsgruppe auf Zeilen aktualisieren
        // Ursprünglich: BEDAV CZ 22.04.15
        case FieldID_P of
            TransferHeader_PT.FieldNo(TransferHeader_PT."BET FN General Bus Post Gr"):
                TransferLine_PT.Validate("BET FN General Bus Post Gr", TransferHeader_PT."BET FN General Bus Post Gr");
        end;
    end;

    /// <summary>
    /// CopyFromTransHeaderToTransShipHeader.
    /// </summary>
    /// <param name="TransferShipmentHeader">VAR Record "Transfer Shipment Header".</param>
    /// <param name="TransferHeader">Record "Transfer Header".</param>
    procedure CopyFromTransHeaderToTransShipHeader(var TransferShipmentHeader: Record "Transfer Shipment Header"; TransferHeader: Record "Transfer Header")
    begin
        TransferShipmentHeader."BET FN Source Type" := TransferHeader."BET FN Source Type";
        TransferShipmentHeader."BET FN Source Type2" := TransferHeader."BET FN Source Type2";
        TransferShipmentHeader."BET FN Source Subtype" := TransferHeader."BET FN Source Subtype";
        TransferShipmentHeader."BET FN Source No" := TransferHeader."BET FN Source No";

        TransferShipmentHeader."BET FN General Bus Post Gr" := TransferHeader."BET FN General Bus Post Gr";
        TransferShipmentHeader."BET FN Transfer-from Company" := TransferHeader."BET FN Transfer-from Company";
        TransferShipmentHeader."BET FN Transfer-to Company" := TransferHeader."BET FN Transfer-to Company";
        TransferShipmentHeader."Direct Transfer" := TransferHeader."Direct Transfer";
        TransferShipmentHeader."BET FN Return Reason Code" := TransferHeader."BET FN Return Reason Code";
    end;

    /// <summary>
    /// CopyFromTransHeaderToTransRecHeader.
    /// </summary>
    /// <param name="TransferReceiptHeader">VAR Record "Transfer Receipt Header".</param>
    /// <param name="TransferHeader">Record "Transfer Header".</param>
    procedure CopyFromTransHeaderToTransRecHeader(var TransferReceiptHeader: Record "Transfer Receipt Header"; TransferHeader: Record "Transfer Header")
    begin
        TransferReceiptHeader."BET FN Source Type" := TransferHeader."BET FN Source Type";
        TransferReceiptHeader."BET FN Source Type2" := TransferHeader."BET FN Source Type2";
        TransferReceiptHeader."BET FN Source Subtype" := TransferHeader."BET FN Source Subtype";
        TransferReceiptHeader."BET FN Source No" := TransferHeader."BET FN Source No";

        TransferReceiptHeader."BET FN General Bus Post Gr" := TransferHeader."BET FN General Bus Post Gr";
        TransferReceiptHeader."BET FN Transfer-from Company" := TransferHeader."BET FN Transfer-from Company";
        TransferReceiptHeader."BET FN Transfer-to Company" := TransferHeader."BET FN Transfer-to Company";
        TransferReceiptHeader."Direct Transfer" := TransferHeader."Direct Transfer";
        TransferReceiptHeader."BET FN Return Reason Code" := TransferHeader."BET FN Return Reason Code";

    end;

    /// <summary>
    /// GetLastScannInformation_FN.
    /// </summary>
    /// <param name="TransferHeader_PT">Record "Transfer Header".</param>
    /// <param name="EAN_P">Code[20].</param>
    /// <param name="LastScanItemNo_P">VAR Code[20].</param>
    /// <param name="LastScanItemDescription_P">VAR Text[50].</param>
    /// <param name="LastScanSize_P">VAR Code[10].</param>
    /// <param name="LastScanColour_P">VAR Code[35].</param>
    /// <param name="LastScanColourText_P">VAR Text[50].</param>
    /// <param name="LastEAN_P">VAR Code[20].</param>
    /// <param name="QtyScannedLastSKU_P">VAR Decimal.</param>
    /// <param name="QtyTotalScanned_P">VAR Decimal.</param>
    procedure GetLastScannInformation_FN(TransferHeader_PT: Record "Transfer Header"; EAN_P: Code[20]; var LastScanItemNo_P: Code[20]; var LastScanItemDescription_P: Text[50]; var LastScanSize_P: Code[10]; var LastScanColour_P: Code[35]; var LastScanColourText_P: Text[50]; var LastEAN_P: Code[20]; var QtyScannedLastSKU_P: Decimal; var QtyTotalScanned_P: Decimal)
    var
        ColoursAssigned_LT: Record "BET FN Colours Assigned";
        EAN_LT: Record "BET FN EAN";
        IdentCard_LT: Record "BET FN Identification Card";
        ItemVariant_LT: Record "Item Variant";
        Item_LT: Record Item;
        TransferLine_LT: Record "Transfer Line";
        BarcodeScanMgt_LC: Codeunit "BET FN Barcode Scan Mgt";
        VariantCode_L: Code[10];
        ItemNo_L: Code[20];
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
            Database::"BET FN EAN":
                begin
                    EAN_LT.Get(EAN_P);
                    LastScanItemNo_P := EAN_LT."Item No.";
                    LastScanItemDescription_P := CopyStr(EAN_LT.Description, 1, MaxStrLen(LastScanItemDescription_P));
                    LastScanSize_P := EAN_LT.Size;
                    LastScanColour_P := EAN_LT."Colour Code";  // BEDAV USC 26.10.15 anstatt "Vendor Colour"
                    LastEAN_P := EAN_LT.Code;
                end;
            Database::"BET FN Identification Card":
                begin
                    IdentCard_LT.Get(EAN_P);
                    LastScanItemNo_P := IdentCard_LT."Item No.";
                    LastScanItemDescription_P := CopyStr(IdentCard_LT.Description, 1, MaxStrLen(LastScanItemDescription_P));
                    LastScanSize_P := IdentCard_LT.Size;
                    LastScanColour_P := IdentCard_LT.Colour;  // BEDAV USC 26.10.15 anstatt "Vendor Colour"
                    LastEAN_P := IdentCard_LT."No.";
                end;
            Database::"Item Reference",
            Database::"Item Identifier":
                if ItemVariant_LT.Get(ItemNo_L, VariantCode_L) then begin
                    Item_LT.Get(ItemNo_L);
                    LastScanItemNo_P := ItemVariant_LT."Item No.";
                    LastScanItemDescription_P := CopyStr(Item_LT.Description, 1, MaxStrLen(LastScanItemDescription_P));
                    LastScanSize_P := ItemVariant_LT."BET FN Size";
                    LastScanColour_P := ItemVariant_LT."BET FN Colour";
                    LastEAN_P := EAN_P;
                end;
        end;

        //ColoursAssigned_LT.Get(EAN_LT."Item No.",EAN_LT."Colour Code");  // BEDAV USC 26.10.15 anstatt "Vendor Colour"
        ColoursAssigned_LT.Get(LastScanItemNo_P, LastScanColour_P);
        // ..beterna DAN 28.09.17
        LastScanColourText_P := ColoursAssigned_LT."Colour Description";

        TransferLine_LT.Reset();
        TransferLine_LT.SetRange("Document No.", TransferHeader_PT."No.");
        TransferLine_LT.SetRange("BET FN EAN Code", EAN_LT.Code);
        TransferLine_LT.CalcSums(Quantity);
        QtyScannedLastSKU_P := TransferLine_LT.Quantity;

        TransferLine_LT.SetRange("BET FN EAN Code");
        TransferLine_LT.CalcSums(Quantity);
        QtyTotalScanned_P := TransferLine_LT.Quantity;
    end;

    /// <summary>
    /// GetCompletlyInventory_FN.
    /// </summary>
    /// <param name="TransferHeader_PT">Record "Transfer Header".</param>
    /// <param name="Confirm_P">Boolean.</param>
    procedure GetCompletlyInventory_FN(TransferHeader_PT: Record "Transfer Header"; Confirm_P: Boolean)
    var
        Item_LT: Record Item;
        TransferLine_LT: Record "Transfer Line";
        ConfirmManagement: Codeunit "Confirm Management";
        InventoryPerLocation_LQ: Query "BET FN Inventory Per Location";
        Window_L: Dialog;
        NextLineNo_L: Integer;
        CalculateInventoryLbl: Label 'Calculate Inventory';
        CancelledByUserErr: Label 'Canceled by User.';
        FinishedMsg: Label 'Finished.';
        LinesAreAlreadyExistingErr: Label 'Lines are already existing.';
        PasteCompleteInventoryToTransferOrderQst: Label 'Do you want to paste the complete inventory of the location %1 to a transfer order? \Continue.', Comment = '%1';
    begin
        // beterna CLI 02.08.2019 aus TAB5740 Transfer Header
        // BEDAV SF 27.04.15
        TransferHeader_PT.TestField("Transfer-from Code");

        TransferLine_LT.Reset();
        TransferLine_LT.SetRange("Document No.", TransferHeader_PT."No.");
        if not TransferLine_LT.IsEmpty() then
            Error(LinesAreAlreadyExistingErr);

        if Confirm_P then
            if not ConfirmManagement.GetResponse(StrSubstNo(PasteCompleteInventoryToTransferOrderQst, TransferHeader_PT."Transfer-from Code"), true) then
                Error(CancelledByUserErr);
        Clear(InventoryPerLocation_LQ);
        // beterna CLI 20.05.20 #1238...
        // statt:
        // InventoryPerLocation_LQ.SetRange(Location_Filter,TransferHeader_PT."Transfer-from Code");
        // InventoryPerLocation_LQ.SetRange(Type_Filter,Item_LT.Type::Inventory);  // beterna CLI 12.11.2018 #1238
        InventoryPerLocation_LQ.SetFilter(LocationCode, TransferHeader_PT."Transfer-from Code");
        InventoryPerLocation_LQ.SetRange(Type, Item_LT.Type::Inventory);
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

    /// <summary>
    /// GetAvailableQuantityWithItemFilter_FN.
    /// </summary>
    /// <param name="TransferHeader_PT">Record "Transfer Header".</param>
    procedure GetAvailableQuantityWithItemFilter_FN(TransferHeader_PT: Record "Transfer Header")
    var
        Item_LT: Record Item;
        ItemVariant_LT: Record "Item Variant";
        TransferLine_LT: Record "Transfer Line";
        SetItemFilter_LR: Report "BET FN Set Item Filter";
        AvailabilityCalcMgt_LC: Codeunit "BET FN Availability Calc Mgt";
        DialogMgt_LC: Codeunit "BET FN Dialog Mgt";
        ConfirmManagement: Codeunit "Confirm Management";
        AvailQty_L: Decimal;
        NextLineNo_L: Integer;
        CalculateInventoryLbl: Label 'Calculate Inventory';
        CancelledByUserErr: Label 'Canceled by User.';
        EnterMinOneFilterErr: Label 'Please, give minimum one Filter.';
        FinishedMsg: Label 'Finished.';
        LinesExistErr: Label 'There are already lines existing.';
        PasteInventoryIntoTransferOrderQst: Label 'Do you want to paste the complete inventory of the location %1 into a transfer order? \Continue.', Comment = '%1';
    begin
        // beterna CLI 02.08.2019 aus TAB5740 Transfer Header
        // BEDAV SF 27.04.15
        TransferHeader_PT.TestField("Transfer-from Code");

        TransferLine_LT.Reset();
        TransferLine_LT.SetRange("Document No.", TransferHeader_PT."No.");
        if not TransferLine_LT.IsEmpty() then
            Error(LinesExistErr);

        if not ConfirmManagement.GetResponse(StrSubstNo(PasteInventoryIntoTransferOrderQst, TransferHeader_PT."Transfer-from Code"), true) then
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

    /// <summary>
    /// InsertTransferLineFromItemNo2_FN.
    /// </summary>
    /// <param name="ItemNo2_P">Code[20].</param>
    /// <param name="TransferHeader_PT">Record "Transfer Header".</param>
    /// <param name="OpenMatrix_P">Boolean.</param>
    /// <param name="ItemNo_P">Code[20].</param>
    procedure InsertTransferLineFromItemNo2_FN(var ItemNo2_P: Code[20]; TransferHeader_PT: Record "Transfer Header"; OpenMatrix_P: Boolean; ItemNo_P: Code[20])
    var
        Item_LT: Record Item;
        TransferLine_LT: Record "Transfer Line";
        TransferLineFunctions_LC: Codeunit "BET FN Transfer Line Functions";
        TransferLineMatrix_LP: Page "BET FN Transfer Line Matrix";
        NextLineNo_L: Integer;
    begin
        // beterna CLI 02.08.2019 aus TAB5740 Transfer Header
        // BEDAV SF 27.04.15


        TransferHeader_PT.TestField(Status, TransferHeader_PT.Status::Open);


        if ItemNo_P <> '' then
            Item_LT.Get(ItemNo_P)
        else begin
            Item_LT.Reset();
            Item_LT.SetCurrentKey("No. 2");
            Item_LT.SetRange("No. 2", ItemNo2_P);

            if Item_LT.IsEmpty() then begin
                if not Item_LT.Get(ItemNo2_P) then
                    exit;
            end else
                Item_LT.FindFirst();
        end;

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

    /// <summary>
    /// CheckIfShouldDeleteTransferOrder.
    /// </summary>
    /// <param name="TransferLine">VAR Record "Transfer Line".</param>
    /// <param name="ShouldDelete">VAR Boolean.</param>
    /// <param name="IsHandled">VAR Boolean.</param>
    procedure CheckIfShouldDeleteTransferOrder(var TransferLine: Record "Transfer Line"; var ShouldDelete: Boolean; var IsHandled: Boolean)
    var
        FashionSetup_LT: Record "BET FN Fashion Setup";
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

    /// <summary>
    /// DrillDownSourceNo.
    /// </summary>
    /// <param name="SourceNo">Code[20].</param>
    /// <param name="SourceType">Enum "BET FN Trans Order Source Type".</param>
    procedure DrillDownSourceNo(SourceNo: Code[20]; SourceType: Enum "BET FN Trans Order Source Type")
    var
        BETFNItemRequestHeader: Record "BET FN Item Request Header";
        IsHandled: Boolean;
    begin
        case SourceType of
            SourceType::"Item Request":
                begin
                    BETFNItemRequestHeader.Reset();
                    BETFNItemRequestHeader.SetRange("No.", SourceNo);
                    Page.Run(0, BETFNItemRequestHeader);
                end;
            else begin
                IsHandled := false;
                OnElseDrillDownSourceNo(SourceNo, SourceType, IsHandled);
                if IsHandled then
                    exit;
            end;
        end;
    end;

    #region error handling
    /// <summary>
    /// OpenTransferRoutes.
    /// </summary>
    /// <param name="ReceivedErr">ErrorInfo.</param>
    procedure OpenTransferRoutes(ReceivedErr: ErrorInfo)
    var
        TransferRoutes: Page "Transfer Routes";
    begin
        TransferRoutes.Run();
    end;
    #endregion error handling

    [IntegrationEvent(false, false)]
    local procedure OnElseDrillDownSourceNo(SourceNo: Code[20]; SourceType: Enum "BET FN Trans Order Source Type"; var IsHandled: Boolean)
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnCheckDirectTransferOnBeforeCheckFNDirTransfer(var TransferHeader: Record "Transfer Header"; BETFNFashionSetup: Record "BET FN Fashion Setup"; var IsHandeled: Boolean)
    begin
    end;
}

