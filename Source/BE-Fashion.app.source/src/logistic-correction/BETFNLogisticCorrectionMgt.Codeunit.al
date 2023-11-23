/// <summary>
/// [logistic-correction]
/// Modules: 
/// </summary>
codeunit 5407653 "BET FN Logistic Correction Mgt"
{


    procedure InsertEANFromBarcodeToLogisticCorrDocumentline(var Barcode_P: Code[20]; IsCancel_P: Boolean; LogisticCorrectionHeader_PT: Record "BET FN Logistic Correction Hdr")
    var
        EAN_LT: Record "BET FN EAN";
        LogisticCorrectionLine_LT: Record "BET FN Logistic Correction Ln";
        NextLineNo_L: Integer;
        CancellationNotPossibleErr: Label 'Cancellation not possible.';
    begin
        EAN_LT.Get(Barcode_P);

        LogisticCorrectionHeader_PT.TestField("Location Code");
        LogisticCorrectionHeader_PT.TestField("Posting Date");
        LogisticCorrectionHeader_PT.TestField("Gen. Bus. Posting Group");

        case LogisticCorrectionHeader_PT."Entry Type" of
            LogisticCorrectionHeader_PT."Entry Type"::"Negative Adjmt.":
                LogisticCorrectionHeader_PT.TestField("Reason Code");
        end;

        LogisticCorrectionLine_LT.Reset();
        LogisticCorrectionLine_LT.SetRange("Document No.", LogisticCorrectionHeader_PT."No.");
        LogisticCorrectionLine_LT.SetRange("Item No.", EAN_LT."Item No.");
        LogisticCorrectionLine_LT.SetRange("Variant Code", EAN_LT."Variant Code");
        LogisticCorrectionLine_LT.SetRange("Posting Date", LogisticCorrectionHeader_PT."Posting Date");
        LogisticCorrectionLine_LT.SetRange("Entry Type", LogisticCorrectionHeader_PT."Entry Type");
        LogisticCorrectionLine_LT.SetRange("Location Code", LogisticCorrectionHeader_PT."Location Code");
        LogisticCorrectionLine_LT.SetRange("Reason Code", LogisticCorrectionHeader_PT."Reason Code");
        LogisticCorrectionLine_LT.SetRange("Gen. Bus. Posting Group", LogisticCorrectionHeader_PT."Gen. Bus. Posting Group");

        LogisticCorrectionLine_LT.LockTable();
        if LogisticCorrectionLine_LT.Find('-') then begin
            if not IsCancel_P then
                LogisticCorrectionLine_LT.Validate(Quantity, LogisticCorrectionLine_LT.Quantity + 1)
            else
                if LogisticCorrectionLine_LT.Quantity > 0 then
                    LogisticCorrectionLine_LT.Validate(Quantity, LogisticCorrectionLine_LT.Quantity - 1)
                else
                    Error(CancellationNotPossibleErr);
            LogisticCorrectionLine_LT.Modify();

            if LogisticCorrectionLine_LT.Quantity = 0 then
                LogisticCorrectionLine_LT.Delete(true);
        end else begin
            if IsCancel_P then
                Error(CancellationNotPossibleErr);

            LogisticCorrectionLine_LT.Reset();
            LogisticCorrectionLine_LT.SetRange("Document No.", LogisticCorrectionHeader_PT."No.");
            LogisticCorrectionLine_LT.LockTable();
            if LogisticCorrectionLine_LT.Find('+') then
                NextLineNo_L := LogisticCorrectionLine_LT."Line No." + 10000
            else
                NextLineNo_L := 10000;

            LogisticCorrectionLine_LT.Init();
            LogisticCorrectionLine_LT."Document No." := LogisticCorrectionHeader_PT."No.";
            LogisticCorrectionLine_LT."Line No." := NextLineNo_L;
            LogisticCorrectionLine_LT.Insert(true);

            LogisticCorrectionLine_LT.Validate("Item No.", EAN_LT."Item No.");
            LogisticCorrectionLine_LT.Validate("Variant Code", EAN_LT."Variant Code");
            LogisticCorrectionLine_LT.Validate(Quantity, 1);
            LogisticCorrectionLine_LT.Modify();
        end;

        Barcode_P := '';
    end;

    [Obsolete('Pending removal - replaced by procedure GetLastScanInfo with ColourCode Code[35]', '21.5')]
    procedure GetLastScanInformation(LogisticCorrectionHeader_PT: Record "BET FN Logistic Correction Hdr"; EAN_P: Code[20]; var LastScanItemNo_P: Code[20]; var LastScanItemDescription_P: Text[50]; var LastScanSize_P: Code[10]; var LastScanColour_P: Code[10]; var LastScanColourText_P: Text[50]; var LastEAN_P: Code[20]; var QtyScannedLastSKU_P: Decimal; var QtyTotalScanned_P: Decimal)
    var
        ColoursAssigned_LT: Record "BET FN Colours Assigned";
        EAN_LT: Record "BET FN EAN";
        LogisticCorrectionLine_LT: Record "BET FN Logistic Correction Ln";
    begin
        EAN_LT.Get(EAN_P);
        LastScanItemNo_P := EAN_LT."Item No.";
        LastScanItemDescription_P := EAN_LT.Description;
        LastScanSize_P := EAN_LT.Size;
        LastScanColour_P := EAN_LT."Vendor Colour";
        LastEAN_P := EAN_LT.Code;
        ColoursAssigned_LT.Get(EAN_LT."Item No.", EAN_LT."Vendor Colour");
        LastScanColourText_P := ColoursAssigned_LT."Colour Description";

        LogisticCorrectionLine_LT.Reset();
        LogisticCorrectionLine_LT.SetRange("Document No.", LogisticCorrectionHeader_PT."No.");
        LogisticCorrectionLine_LT.SetRange("EAN-Code", EAN_LT.Code);
        LogisticCorrectionLine_LT.CalcSums(Quantity);
        QtyScannedLastSKU_P := LogisticCorrectionLine_LT.Quantity;

        LogisticCorrectionLine_LT.SetRange("EAN-Code");
        LogisticCorrectionLine_LT.CalcSums(Quantity);
        QtyTotalScanned_P := LogisticCorrectionLine_LT.Quantity;
    end;

    procedure GetLastScanInfo(LogisticCorrectionHeader_PT: Record "BET FN Logistic Correction Hdr"; EAN_P: Code[20]; var LastScanItemNo_P: Code[20]; var LastScanItemDescription_P: Text[50]; var LastScanSize_P: Code[10]; var LastScanColour_P: Code[35]; var LastScanColourText_P: Text[50]; var LastEAN_P: Code[20]; var QtyScannedLastSKU_P: Decimal; var QtyTotalScanned_P: Decimal)
    var
        ColoursAssigned_LT: Record "BET FN Colours Assigned";
        EAN_LT: Record "BET FN EAN";
        LogisticCorrectionLine_LT: Record "BET FN Logistic Correction Ln";
    begin
        EAN_LT.Get(EAN_P);
        LastScanItemNo_P := EAN_LT."Item No.";
        LastScanItemDescription_P := EAN_LT.Description;
        LastScanSize_P := EAN_LT.Size;
        LastScanColour_P := EAN_LT."Colour Code";
        LastEAN_P := EAN_LT.Code;
        ColoursAssigned_LT.Get(EAN_LT."Item No.", EAN_LT."Colour Code");
        LastScanColourText_P := ColoursAssigned_LT."Colour Description";

        LogisticCorrectionLine_LT.Reset();
        LogisticCorrectionLine_LT.SetRange("Document No.", LogisticCorrectionHeader_PT."No.");
        LogisticCorrectionLine_LT.SetRange("EAN-Code", EAN_LT.Code);
        LogisticCorrectionLine_LT.CalcSums(Quantity);
        QtyScannedLastSKU_P := LogisticCorrectionLine_LT.Quantity;

        LogisticCorrectionLine_LT.SetRange("EAN-Code");
        LogisticCorrectionLine_LT.CalcSums(Quantity);
        QtyTotalScanned_P := LogisticCorrectionLine_LT.Quantity;
    end;

    procedure GetCompletlyInventory(LogisticCorrectionHeader_PT: Record "BET FN Logistic Correction Hdr"; Confirm_P: Boolean)
    var
        LogisticCorrectionLine_LT: Record "BET FN Logistic Correction Ln";
        Item_LT: Record Item;
        ConfirmManagement: Codeunit "Confirm Management";
        InventoryPerLocation_LQ: Query "BET FN Inventory Per Location";
        Window_L: Dialog;
        NextLineNo_L: Integer;
        CalculateInventoryTxt: Label 'Calculate Inventory';
        CancelledByUserErr: Label 'Cancelled by User.';
        FinishedTxt: Label 'Finished.';
        LinesAlreadyExistErr: Label 'There are already lines existing.';
        PasteToTransferOrderQst: Label 'Do you want to paste the completly inventory of the Location %1 in to a  transfer order? Continue.', Comment = '%1';
    begin
        LogisticCorrectionHeader_PT.TestField("Location Code");
        LogisticCorrectionHeader_PT.TestField("Gen. Bus. Posting Group");
        if LogisticCorrectionHeader_PT."Entry Type" = LogisticCorrectionHeader_PT."Entry Type"::"Negative Adjmt." then
            LogisticCorrectionHeader_PT.TestField("Reason Code");

        LogisticCorrectionHeader_PT.TestField("Posting Date");

        LogisticCorrectionLine_LT.Reset();
        LogisticCorrectionLine_LT.SetRange("Document No.", LogisticCorrectionHeader_PT."No.");
        if not LogisticCorrectionLine_LT.IsEmpty() then
            Error(LinesAlreadyExistErr);

        if Confirm_P then
            if not ConfirmManagement.GetResponse(StrSubstNo(PasteToTransferOrderQst, LogisticCorrectionHeader_PT."Location Code"), true) then
                Error(CancelledByUserErr);
        // beterna CLI 20.05.20 #1238...
        // statt:
        // InventoryPerLocation_LQ.SetRange(Location_Filter,LogisticCorrectionHeader_PT."Location Code");
        InventoryPerLocation_LQ.SetRange(LocationCode, LogisticCorrectionHeader_PT."Location Code");
        InventoryPerLocation_LQ.SetRange(Type, Item_LT.Type::Inventory);
        // ...beterna CLI 20.05.20
        InventoryPerLocation_LQ.Open();
        NextLineNo_L := 10000;

        if GuiAllowed() then
            Window_L.Open(CalculateInventoryTxt);

        while InventoryPerLocation_LQ.Read() do begin
            if InventoryPerLocation_LQ.InventoryQty_Sum > 0 then begin
                LogisticCorrectionLine_LT.Init();
                LogisticCorrectionLine_LT."Document No." := LogisticCorrectionHeader_PT."No.";
                LogisticCorrectionLine_LT."Line No." := NextLineNo_L;
                LogisticCorrectionLine_LT.Validate("Item No.", InventoryPerLocation_LQ.ItemNo);
                LogisticCorrectionLine_LT.Validate("Variant Code", InventoryPerLocation_LQ.VariantCode);
                LogisticCorrectionLine_LT.Validate(Quantity, InventoryPerLocation_LQ.InventoryQty_Sum);
                LogisticCorrectionLine_LT.Insert(true);
            end;

            NextLineNo_L += 10000;
        end;


        if GuiAllowed() then
            Window_L.Close();

        if Confirm_P then
            Message(FinishedTxt);
    end;

    #region [pmde]

    procedure CreateLogisticCorrectionHeader(var LogisticCorrectionHeader_PT: Record "BET FN Logistic Correction Hdr"; LocationCode_P: Code[10]; EntryType_P: Option "Positive Adjmt.","Negative Adjmt."; PostingDate_P: Date; ReasonCode_P: Code[10]; GenBusPostingGroup_P: Code[20]; SourceType_P: Integer; SourceSubtype_P: Integer; SourceNo_P: Code[20])
    begin
        // beterna THK 05.05.20
        LogisticCorrectionHeader_PT.Reset();
        Clear(LogisticCorrectionHeader_PT);
        LogisticCorrectionHeader_PT.Init();
        LogisticCorrectionHeader_PT."No." := '';
        LogisticCorrectionHeader_PT.Insert(true);

        LogisticCorrectionHeader_PT."Location Code" := LocationCode_P;
        LogisticCorrectionHeader_PT."Entry Type" := EntryType_P;
        if PostingDate_P <> 0D then
            LogisticCorrectionHeader_PT."Posting Date" := PostingDate_P;
        if ReasonCode_P <> '' then
            LogisticCorrectionHeader_PT."Reason Code" := ReasonCode_P;
        if GenBusPostingGroup_P <> '' then
            LogisticCorrectionHeader_PT."Gen. Bus. Posting Group" := GenBusPostingGroup_P;

        LogisticCorrectionHeader_PT."Source Type" := SourceType_P;
        LogisticCorrectionHeader_PT."Source Subtype" := SourceSubtype_P;
        LogisticCorrectionHeader_PT."Source No." := SourceNo_P;
        LogisticCorrectionHeader_PT.Modify();
    end;

    procedure CreateLogisticCorrectionLine(LogisticCorrectionHeader_PT: Record "BET FN Logistic Correction Hdr"; var LogisticCorrectionLine_PT: Record "BET FN Logistic Correction Ln"; var NextLineNo_P: Integer; LocationCode_P: Code[10]; BinCode_P: Code[20]; EntryType_P: Option "Positive Adjmt.","Negative Adjmt."; ReasonCode_P: Code[10]; GenBusPostingGroup_P: Code[20]; ItemNo_P: Code[20]; VariantCode_P: Code[10]; Quantity_P: Decimal; SourceType_P: Integer; SourceSubtype_P: Integer; SourceNo_P: Code[20]; SourceLineNo_P: Integer)
    begin
        // beterna THK 05.05.20
        LogisticCorrectionLine_PT.Reset();
        Clear(LogisticCorrectionLine_PT);
        LogisticCorrectionLine_PT.Init();
        LogisticCorrectionLine_PT."Document No." := LogisticCorrectionHeader_PT."No.";
        NextLineNo_P += 10000;
        LogisticCorrectionLine_PT."Line No." := NextLineNo_P;
        LogisticCorrectionLine_PT.Insert(true);

        if LocationCode_P <> '' then
            LogisticCorrectionLine_PT.Validate("Location Code", LocationCode_P);
        if BinCode_P <> '' then
            LogisticCorrectionLine_PT.Validate("Bin Code", BinCode_P);

        LogisticCorrectionLine_PT."Entry Type" := EntryType_P;
        if ReasonCode_P <> '' then
            LogisticCorrectionLine_PT."Reason Code" := ReasonCode_P;
        if GenBusPostingGroup_P <> '' then
            LogisticCorrectionLine_PT."Gen. Bus. Posting Group" := GenBusPostingGroup_P;

        LogisticCorrectionLine_PT.Validate("Item No.", ItemNo_P);
        LogisticCorrectionLine_PT.Validate("Variant Code", VariantCode_P);
        LogisticCorrectionLine_PT.Validate(Quantity, Quantity_P);

        LogisticCorrectionLine_PT."Source Type" := SourceType_P;
        LogisticCorrectionLine_PT."Source Subtype" := SourceSubtype_P;
        LogisticCorrectionLine_PT."Source No." := SourceNo_P;
        LogisticCorrectionLine_PT."Source Line No." := SourceLineNo_P;
        LogisticCorrectionLine_PT.Modify();
    end;

    #endregion [pmde]
}

